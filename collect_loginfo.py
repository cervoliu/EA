import re

def parse_log_file(file_path):
    results = []
    current_entry = {}
    
    # Regular expressions for matching patterns
    func_pattern = r"INFO - Checking function (.+)"
    counts_pattern = r"Counts: ({.+?})"
    runtime_pattern = r"Total runtime: (.+?) sec, Mean runtime: (.+?) sec, Median runtime: (.+?) sec, Min runtime: (.+?) sec, Max runtime: (.+?) sec"
    
    with open(file_path, 'r') as f:
        for line in f:
            # Check for function name
            func_match = re.search(func_pattern, line)
            if func_match:
                if current_entry:
                    results.append(current_entry)
                current_entry = {'function': func_match.group(1)}
                continue
                
            # Check for counts
            counts_match = re.search(counts_pattern, line)
            if counts_match:
                counts_str = counts_match.group(1)
                # Convert string representation of dict to actual dict
                counts_dict = eval(counts_str)
                current_entry['counts'] = counts_dict
                continue
                
            # Check for runtime stats
            runtime_match = re.search(runtime_pattern, line)
            if runtime_match:
                current_entry['runtime'] = {
                    'total': float(runtime_match.group(1)),
                    'mean': float(runtime_match.group(2)),
                    'median': float(runtime_match.group(3)),
                    'min': float(runtime_match.group(4)),
                    'max': float(runtime_match.group(5))
                }
                
    # Add the last entry
    if current_entry:
        results.append(current_entry)
        
    return results

def print_results(results):
    for entry in results:
        print(f"Function: {entry['function']}")
        if 'counts' in entry:
            print("Counts:")
            for k, v in entry['counts'].items():
                print(f"  {k}: {v}")
        if 'runtime' in entry:
            print("Runtime (seconds):")
            for k, v in entry['runtime'].items():
                print(f"  {k}: {v:.2f}")
        print("-" * 50)

# Example usage
if __name__ == "__main__":
    results = parse_log_file("experiment/full-30s/overall.log")
    print_results(results)

# __lo0bits, rand_r, __rshift_D2A, strspn
