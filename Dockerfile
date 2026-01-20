# EA_x86 Docker Image
# This image contains the EA equivalence checker with all dependencies
FROM --platform=linux/amd64 ubuntu:22.04
ARG DEBIAN_FRONTEND=noninteractive

# Create a non-root user
ARG USERNAME=user
ARG USER_UID=1000
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && apt-get update \
    && apt-get install -y sudo \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

# Install system dependencies
RUN apt update && apt upgrade -y && apt install -y \
    build-essential \
    clang \
    curl \
    git \
    libboost-all-dev \
    libgmp-dev \
    libpython3-dev \
    libpython3-stdlib \
    llvm-15 \
    llvm-15-dev \
    python3-pip \
    python3-venv \
    tar \
    ninja-build \
    pkg-config \
    binutils-aarch64-linux-gnu \
    gcc-aarch64-linux-gnu \
    binutils \
    && apt-get clean

# Install build tools in a temporary venv (avoid pip as root warning)
RUN python3 -m venv /opt/build-venv && \
    /opt/build-venv/bin/pip install --upgrade pip && \
    /opt/build-venv/bin/pip install Cython lief cmake meson

# Add build venv to PATH for subsequent RUN commands
ENV PATH="/opt/build-venv/bin:$PATH"

# Install libcapstone >= 5.0.x
RUN cd /tmp && \
    curl -o cap.tgz -L https://github.com/aquynh/capstone/archive/5.0.1.tar.gz && \
    tar xvf cap.tgz && cd capstone-5.0.1/ && CAPSTONE_ARCHS="arm aarch64 riscv x86" ./make.sh && \
    make install && rm -rf /tmp/cap* && \
    ln -s /usr/lib/libcapstone.so.5 /usr/lib/x86_64-linux-gnu/libcapstone.so

# Install libbitwuzla (version 0.7.0 for bitwuzla_simplify_term API)
RUN cd /tmp && \
    for i in 1 2 3 4 5; do \
        git clone https://github.com/bitwuzla/bitwuzla.git && break || sleep 10; \
    done && \
    cd bitwuzla && \
    git checkout 0.7.0 && \
    python3 ./configure.py --shared && \
    cd build && \
    ninja install && \
    find /tmp/bitwuzla/build -name "libcadical*.so*" -exec cp -P {} /usr/local/lib/ \; 2>/dev/null || true && \
    find /tmp/bitwuzla/build -name "libcadical*.so*" -exec cp -P {} /usr/local/lib/x86_64-linux-gnu/ \; 2>/dev/null || true && \
    find /tmp/bitwuzla/deps -name "*.so*" -exec cp -P {} /usr/local/lib/ \; 2>/dev/null || true && \
    ldconfig && \
    rm -rf /tmp/bitwuzla

# Install z3-solver in build venv (needed for Triton build)
RUN /opt/build-venv/bin/pip install z3-solver==4.8.14

# Copy EA_Triton source (exclude build artifacts)
COPY EA_Triton/src /tmp/EA_Triton/src
COPY EA_Triton/CMakeLists.txt /tmp/EA_Triton/
COPY EA_Triton/CMakeModules /tmp/EA_Triton/CMakeModules
COPY EA_Triton/LICENSE.txt /tmp/EA_Triton/
COPY EA_Triton/doc /tmp/EA_Triton/doc

# Build Triton - install to a shared location so user venv can access it
RUN echo "0" > /tmp/EA_Triton/.build_number && \
    PYV=`python3 -c "import sys;print(f'{sys.version_info.major}.{sys.version_info.minor}')"` && \
    mkdir -p /tmp/triton-build && cd /tmp/triton-build && \
    cmake -DLLVM_INTERFACE=ON \
          -DCMAKE_PREFIX_PATH=$(/usr/lib/llvm-15/bin/llvm-config --prefix) \
          -DZ3_INTERFACE=ON \
          -DZ3_INCLUDE_DIRS=/opt/build-venv/lib/python$PYV/site-packages/z3/include/ \
          -DZ3_LIBRARIES=/opt/build-venv/lib/python$PYV/site-packages/z3/lib/libz3.so \
          -DBITWUZLA_INTERFACE=ON \
          -DBITWUZLA_INCLUDE_DIRS=/usr/local/include \
          -DBITWUZLA_LIBRARIES=/usr/local/lib/x86_64-linux-gnu/libbitwuzla.so \
          -DPYTHON_SITE_PACKAGES=/usr/local/lib/python$PYV/dist-packages \
          /tmp/EA_Triton && \
    make -j$(nproc) && \
    make install && \
    rm -rf /tmp/triton-build /tmp/EA_Triton

# Verify Triton installation at system level
RUN PYV=`python3 -c "import sys;print(f'{sys.version_info.major}.{sys.version_info.minor}')"` && \
    PYTHONPATH="/usr/local/lib/python$PYV/dist-packages" python3 -c "from triton import *; ctx=TritonContext(ARCH.X86_64); print('Triton OK')"

# Copy EA_x86 source code to user home
COPY --chown=$USERNAME:$USERNAME EA_x86 /home/$USERNAME/EA_x86

# Copy newlib-bench dataset to user home
COPY --chown=$USERNAME:$USERNAME newlib-bench /home/$USERNAME/newlib-bench

# Switch to non-root user
USER $USERNAME
WORKDIR /home/$USERNAME/EA_x86

# Create user virtual environment and install dependencies
RUN PYV=`python3 -c "import sys;print(f'{sys.version_info.major}.{sys.version_info.minor}')"` && \
    python3 -m venv .venv && \
    .venv/bin/pip install --upgrade pip && \
    .venv/bin/pip install ply capstone keystone-engine func-timeout z3-solver==4.8.14 && \
    cp /usr/local/lib/python$PYV/dist-packages/triton.so .venv/lib/python$PYV/site-packages/

# Set up environment variables
ENV VIRTUAL_ENV="/home/user/EA_x86/.venv"
ENV PATH="/home/user/EA_x86/.venv/bin:$PATH"
ENV PYTHONPATH="/home/user/EA_x86/src/preProcess:/home/user/EA_x86/src/symbolic_engine:/home/user/EA_x86/src/specification"

# Make run scripts executable
RUN chmod +x run.sh run_eq_check.sh run_tc_gen.sh runExperiment.sh 2>/dev/null || true

# Verify installation
RUN python3 -c "from triton import *; ctx=TritonContext(ARCH.X86_64); print('Triton OK')"

# Default command
ENTRYPOINT ["/bin/bash"]
