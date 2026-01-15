
llvm.bin:     file format elf64-x86-64


Disassembly of section .text:

0000000000603000 <testing>:
  603000:	c7 05 76 e0 ff ff 00 	movl   $0x0,-0x1f8a(%rip)        # 601080 <a>
  603007:	00 00 00 
  60300a:	c7 05 6c e2 ff ff 00 	movl   $0x0,-0x1d94(%rip)        # 601280 <b>
  603011:	00 00 00 
  603014:	c7 05 62 e4 ff ff 00 	movl   $0x0,-0x1b9e(%rip)        # 601480 <c>
  60301b:	00 00 00 
  60301e:	c7 05 58 e6 ff ff 00 	movl   $0x0,-0x19a8(%rip)        # 601680 <d>
  603025:	00 00 00 
  603028:	c7 05 4e e8 ff ff 00 	movl   $0x0,-0x17b2(%rip)        # 601880 <e>
  60302f:	00 00 00 
  603032:	c3                   	ret
  603033:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  60303a:	84 00 00 00 00 00 

0000000000603040 <sum1d>:
  603040:	31 c0                	xor    %eax,%eax
  603042:	85 ff                	test   %edi,%edi
  603044:	0f 8e 84 00 00 00    	jle    6030ce <sum1d+0x8e>
  60304a:	8d 0c fd 00 00 00 00 	lea    0x0(,%rdi,8),%ecx
  603051:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603058:	48 ff c0             	inc    %rax
  60305b:	83 f9 01             	cmp    $0x1,%ecx
  60305e:	be 01 00 00 00       	mov    $0x1,%esi
  603063:	48 0f 4f f0          	cmovg  %rax,%rsi
  603067:	31 d2                	xor    %edx,%edx
  603069:	48 89 f0             	mov    %rsi,%rax
  60306c:	48 83 e0 f8          	and    $0xfffffffffffffff8,%rax
  603070:	66 0f ef c0          	pxor   %xmm0,%xmm0
  603074:	66 0f ef c9          	pxor   %xmm1,%xmm1
  603078:	74 24                	je     60309e <sum1d+0x5e>
  60307a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  603080:	66 0f fe 04 95 80 10 	paddd  0x601080(,%rdx,4),%xmm0
  603087:	60 00 
  603089:	66 0f fe 0c 95 90 10 	paddd  0x601090(,%rdx,4),%xmm1
  603090:	60 00 
  603092:	48 83 c2 08          	add    $0x8,%rdx
  603096:	48 39 d0             	cmp    %rdx,%rax
  603099:	75 e5                	jne    603080 <sum1d+0x40>
  60309b:	48 89 c2             	mov    %rax,%rdx
  60309e:	66 0f fe c1          	paddd  %xmm1,%xmm0
  6030a2:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  6030a6:	0f 12 c9             	movhlps %xmm1,%xmm1
  6030a9:	66 0f fe c8          	paddd  %xmm0,%xmm1
  6030ad:	66 0f 38 02 c9       	phaddd %xmm1,%xmm1
  6030b2:	66 0f 7e c8          	movd   %xmm1,%eax
  6030b6:	48 39 d6             	cmp    %rdx,%rsi
  6030b9:	74 13                	je     6030ce <sum1d+0x8e>
  6030bb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  6030c0:	03 04 95 80 10 60 00 	add    0x601080(,%rdx,4),%eax
  6030c7:	48 ff c2             	inc    %rdx
  6030ca:	39 ca                	cmp    %ecx,%edx
  6030cc:	7c f2                	jl     6030c0 <sum1d+0x80>
  6030ce:	c3                   	ret
  6030cf:	90                   	nop

00000000006030d0 <s000>:
  6030d0:	85 ff                	test   %edi,%edi
  6030d2:	0f 8e 8f 00 00 00    	jle    603167 <s000+0x97>
  6030d8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6030df:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  6030e6:	48 ff c1             	inc    %rcx
  6030e9:	83 f8 01             	cmp    $0x1,%eax
  6030ec:	ba 01 00 00 00       	mov    $0x1,%edx
  6030f1:	48 0f 4f d1          	cmovg  %rcx,%rdx
  6030f5:	31 c9                	xor    %ecx,%ecx
  6030f7:	48 89 d6             	mov    %rdx,%rsi
  6030fa:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  6030fe:	74 48                	je     603148 <s000+0x78>
  603100:	66 0f 6f 05 78 eb ff 	movdqa -0x1488(%rip),%xmm0        # 601c80 <e+0x400>
  603107:	ff 
  603108:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60310f:	00 
  603110:	66 0f 6f 0c 8d 90 12 	movdqa 0x601290(,%rcx,4),%xmm1
  603117:	60 00 
  603119:	66 0f 6f 14 8d 80 12 	movdqa 0x601280(,%rcx,4),%xmm2
  603120:	60 00 
  603122:	66 0f fe d0          	paddd  %xmm0,%xmm2
  603126:	66 0f fe c8          	paddd  %xmm0,%xmm1
  60312a:	66 0f 7f 14 8d 80 10 	movdqa %xmm2,0x601080(,%rcx,4)
  603131:	60 00 
  603133:	66 0f 7f 0c 8d 90 10 	movdqa %xmm1,0x601090(,%rcx,4)
  60313a:	60 00 
  60313c:	48 83 c1 08          	add    $0x8,%rcx
  603140:	48 39 ce             	cmp    %rcx,%rsi
  603143:	75 cb                	jne    603110 <s000+0x40>
  603145:	48 89 f1             	mov    %rsi,%rcx
  603148:	48 39 ca             	cmp    %rcx,%rdx
  60314b:	74 1a                	je     603167 <s000+0x97>
  60314d:	0f 1f 00             	nopl   (%rax)
  603150:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  603157:	ff c2                	inc    %edx
  603159:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  603160:	48 ff c1             	inc    %rcx
  603163:	39 c1                	cmp    %eax,%ecx
  603165:	7c e9                	jl     603150 <s000+0x80>
  603167:	31 c0                	xor    %eax,%eax
  603169:	c3                   	ret
  60316a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000603170 <s111>:
  603170:	c1 e7 03             	shl    $0x3,%edi
  603173:	83 ff 02             	cmp    $0x2,%edi
  603176:	b8 01 00 00 00       	mov    $0x1,%eax
  60317b:	7c 20                	jl     60319d <s111+0x2d>
  60317d:	0f 1f 00             	nopl   (%rax)
  603180:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  603187:	03 0c 85 7c 10 60 00 	add    0x60107c(,%rax,4),%ecx
  60318e:	89 0c 85 80 10 60 00 	mov    %ecx,0x601080(,%rax,4)
  603195:	48 83 c0 02          	add    $0x2,%rax
  603199:	39 f8                	cmp    %edi,%eax
  60319b:	7c e3                	jl     603180 <s111+0x10>
  60319d:	31 c0                	xor    %eax,%eax
  60319f:	c3                   	ret

00000000006031a0 <s1111>:
  6031a0:	45 31 c0             	xor    %r8d,%r8d
  6031a3:	85 ff                	test   %edi,%edi
  6031a5:	7e 3f                	jle    6031e6 <s1111+0x46>
  6031a7:	c1 e7 02             	shl    $0x2,%edi
  6031aa:	31 c9                	xor    %ecx,%ecx
  6031ac:	0f 1f 40 00          	nopl   0x0(%rax)
  6031b0:	8b 94 09 80 14 60 00 	mov    0x601480(%rcx,%rcx,1),%edx
  6031b7:	8b b4 09 80 16 60 00 	mov    0x601680(%rcx,%rcx,1),%esi
  6031be:	8d 04 72             	lea    (%rdx,%rsi,2),%eax
  6031c1:	0f af 84 09 80 12 60 	imul   0x601280(%rcx,%rcx,1),%eax
  6031c8:	00 
  6031c9:	01 d6                	add    %edx,%esi
  6031cb:	0f af f2             	imul   %edx,%esi
  6031ce:	01 c6                	add    %eax,%esi
  6031d0:	48 63 c1             	movslq %ecx,%rax
  6031d3:	89 34 85 80 10 60 00 	mov    %esi,0x601080(,%rax,4)
  6031da:	48 83 c1 02          	add    $0x2,%rcx
  6031de:	41 ff c0             	inc    %r8d
  6031e1:	41 39 f8             	cmp    %edi,%r8d
  6031e4:	7c ca                	jl     6031b0 <s1111+0x10>
  6031e6:	31 c0                	xor    %eax,%eax
  6031e8:	c3                   	ret
  6031e9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

00000000006031f0 <s112>:
  6031f0:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  6031f7:	85 c0                	test   %eax,%eax
  6031f9:	7e 41                	jle    60323c <s112+0x4c>
  6031fb:	8d 0c fd fe ff ff ff 	lea    -0x2(,%rdi,8),%ecx
  603202:	48 63 c9             	movslq %ecx,%rcx
  603205:	48 8d 0c 8d 80 10 60 	lea    0x601080(,%rcx,4),%rcx
  60320c:	00 
  60320d:	8d 14 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%edx
  603214:	48 63 d2             	movslq %edx,%rdx
  603217:	48 c1 e2 02          	shl    $0x2,%rdx
  60321b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  603220:	8b b2 80 12 60 00    	mov    0x601280(%rdx),%esi
  603226:	03 31                	add    (%rcx),%esi
  603228:	89 b2 80 10 60 00    	mov    %esi,0x601080(%rdx)
  60322e:	ff c8                	dec    %eax
  603230:	48 83 c1 fc          	add    $0xfffffffffffffffc,%rcx
  603234:	48 83 c2 fc          	add    $0xfffffffffffffffc,%rdx
  603238:	85 c0                	test   %eax,%eax
  60323a:	7f e4                	jg     603220 <s112+0x30>
  60323c:	31 c0                	xor    %eax,%eax
  60323e:	c3                   	ret
  60323f:	90                   	nop

0000000000603240 <s115>:
  603240:	55                   	push   %rbp
  603241:	41 57                	push   %r15
  603243:	41 56                	push   %r14
  603245:	41 55                	push   %r13
  603247:	41 54                	push   %r12
  603249:	53                   	push   %rbx
  60324a:	48 89 7c 24 f0       	mov    %rdi,-0x10(%rsp)
  60324f:	85 ff                	test   %edi,%edi
  603251:	0f 8e 9a 01 00 00    	jle    6033f1 <s115+0x1b1>
  603257:	44 8d 67 fe          	lea    -0x2(%rdi),%r12d
  60325b:	4c 89 64 24 e8       	mov    %r12,-0x18(%rsp)
  603260:	44 8d 77 ff          	lea    -0x1(%rdi),%r14d
  603264:	41 b9 00 20 60 00    	mov    $0x602000,%r9d
  60326a:	89 fe                	mov    %edi,%esi
  60326c:	41 bd 01 00 00 00    	mov    $0x1,%r13d
  603272:	31 d2                	xor    %edx,%edx
  603274:	41 ba 14 20 60 00    	mov    $0x602014,%r10d
  60327a:	45 89 e3             	mov    %r12d,%r11d
  60327d:	0f 1f 00             	nopl   (%rax)
  603280:	48 89 d3             	mov    %rdx,%rbx
  603283:	44 89 dd             	mov    %r11d,%ebp
  603286:	41 0f b6 ce          	movzbl %r14b,%ecx
  60328a:	48 8d 53 01          	lea    0x1(%rbx),%rdx
  60328e:	45 89 e0             	mov    %r12d,%r8d
  603291:	41 29 d8             	sub    %ebx,%r8d
  603294:	4c 89 e0             	mov    %r12,%rax
  603297:	48 29 d8             	sub    %rbx,%rax
  60329a:	41 89 c7             	mov    %eax,%r15d
  60329d:	39 fa                	cmp    %edi,%edx
  60329f:	0f 8d 32 01 00 00    	jge    6033d7 <s115+0x197>
  6032a5:	48 89 4c 24 e0       	mov    %rcx,-0x20(%rsp)
  6032aa:	48 89 54 24 f8       	mov    %rdx,-0x8(%rsp)
  6032af:	49 ff c7             	inc    %r15
  6032b2:	ff c0                	inc    %eax
  6032b4:	48 83 e0 07          	and    $0x7,%rax
  6032b8:	4c 89 fa             	mov    %r15,%rdx
  6032bb:	48 29 c2             	sub    %rax,%rdx
  6032be:	48 8d 0c 9d 80 10 60 	lea    0x601080(,%rbx,4),%rcx
  6032c5:	00 
  6032c6:	4c 89 e8             	mov    %r13,%rax
  6032c9:	0f 84 d1 00 00 00    	je     6033a0 <s115+0x160>
  6032cf:	48 8d 04 9d 84 10 60 	lea    0x601084(,%rbx,4),%rax
  6032d6:	00 
  6032d7:	4a 8d 7c 03 01       	lea    0x1(%rbx,%r8,1),%rdi
  6032dc:	48 8d 3c bd 80 10 60 	lea    0x601080(,%rdi,4),%rdi
  6032e3:	00 
  6032e4:	4c 6b e3 11          	imul   $0x11,%rbx,%r12
  6032e8:	49 ff c4             	inc    %r12
  6032eb:	4d 01 e0             	add    %r12,%r8
  6032ee:	4e 8d 24 a5 00 20 60 	lea    0x602000(,%r12,4),%r12
  6032f5:	00 
  6032f6:	48 39 f9             	cmp    %rdi,%rcx
  6032f9:	0f 96 44 24 df       	setbe  -0x21(%rsp)
  6032fe:	48 39 c8             	cmp    %rcx,%rax
  603301:	0f 96 44 24 de       	setbe  -0x22(%rsp)
  603306:	49 39 fc             	cmp    %rdi,%r12
  603309:	4a 8d 3c 85 00 20 60 	lea    0x602000(,%r8,4),%rdi
  603310:	00 
  603311:	41 0f 96 c0          	setbe  %r8b
  603315:	48 39 f8             	cmp    %rdi,%rax
  603318:	0f 96 c0             	setbe  %al
  60331b:	41 84 c0             	test   %al,%r8b
  60331e:	4c 89 e8             	mov    %r13,%rax
  603321:	0f 85 79 00 00 00    	jne    6033a0 <s115+0x160>
  603327:	8a 44 24 de          	mov    -0x22(%rsp),%al
  60332b:	22 44 24 df          	and    -0x21(%rsp),%al
  60332f:	4c 89 e8             	mov    %r13,%rax
  603332:	75 6c                	jne    6033a0 <s115+0x160>
  603334:	48 ff c5             	inc    %rbp
  603337:	48 8b 44 24 e0       	mov    -0x20(%rsp),%rax
  60333c:	48 83 e0 07          	and    $0x7,%rax
  603340:	48 29 c5             	sub    %rax,%rbp
  603343:	4c 01 ea             	add    %r13,%rdx
  603346:	4c 89 d0             	mov    %r10,%rax
  603349:	bf 94 10 60 00       	mov    $0x601094,%edi
  60334e:	66 90                	xchg   %ax,%ax
  603350:	f3 0f 6f 40 f0       	movdqu -0x10(%rax),%xmm0
  603355:	f3 0f 6f 08          	movdqu (%rax),%xmm1
  603359:	66 0f 6e 14 9d 80 10 	movd   0x601080(,%rbx,4),%xmm2
  603360:	60 00 
  603362:	66 0f 70 d2 00       	pshufd $0x0,%xmm2,%xmm2
  603367:	66 0f 38 40 c2       	pmulld %xmm2,%xmm0
  60336c:	66 0f 38 40 ca       	pmulld %xmm2,%xmm1
  603371:	f3 0f 6f 54 9f f0    	movdqu -0x10(%rdi,%rbx,4),%xmm2
  603377:	f3 0f 6f 1c 9f       	movdqu (%rdi,%rbx,4),%xmm3
  60337c:	66 0f fa d0          	psubd  %xmm0,%xmm2
  603380:	66 0f fa d9          	psubd  %xmm1,%xmm3
  603384:	f3 0f 7f 54 9f f0    	movdqu %xmm2,-0x10(%rdi,%rbx,4)
  60338a:	f3 0f 7f 1c 9f       	movdqu %xmm3,(%rdi,%rbx,4)
  60338f:	48 83 c7 20          	add    $0x20,%rdi
  603393:	48 83 c0 20          	add    $0x20,%rax
  603397:	48 83 c5 f8          	add    $0xfffffffffffffff8,%rbp
  60339b:	75 b3                	jne    603350 <s115+0x110>
  60339d:	48 89 d0             	mov    %rdx,%rax
  6033a0:	4d 01 ef             	add    %r13,%r15
  6033a3:	49 39 c7             	cmp    %rax,%r15
  6033a6:	48 8b 7c 24 f0       	mov    -0x10(%rsp),%rdi
  6033ab:	4c 8b 64 24 e8       	mov    -0x18(%rsp),%r12
  6033b0:	48 8b 54 24 f8       	mov    -0x8(%rsp),%rdx
  6033b5:	74 20                	je     6033d7 <s115+0x197>
  6033b7:	49 8d 1c 81          	lea    (%r9,%rax,4),%rbx
  6033bb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  6033c0:	8b 29                	mov    (%rcx),%ebp
  6033c2:	0f af 2b             	imul   (%rbx),%ebp
  6033c5:	29 2c 85 80 10 60 00 	sub    %ebp,0x601080(,%rax,4)
  6033cc:	48 ff c0             	inc    %rax
  6033cf:	48 83 c3 04          	add    $0x4,%rbx
  6033d3:	39 c6                	cmp    %eax,%esi
  6033d5:	75 e9                	jne    6033c0 <s115+0x180>
  6033d7:	49 ff c5             	inc    %r13
  6033da:	49 83 c2 44          	add    $0x44,%r10
  6033de:	41 ff cb             	dec    %r11d
  6033e1:	41 80 c6 07          	add    $0x7,%r14b
  6033e5:	49 83 c1 40          	add    $0x40,%r9
  6033e9:	39 fa                	cmp    %edi,%edx
  6033eb:	0f 85 8f fe ff ff    	jne    603280 <s115+0x40>
  6033f1:	31 c0                	xor    %eax,%eax
  6033f3:	5b                   	pop    %rbx
  6033f4:	41 5c                	pop    %r12
  6033f6:	41 5d                	pop    %r13
  6033f8:	41 5e                	pop    %r14
  6033fa:	41 5f                	pop    %r15
  6033fc:	5d                   	pop    %rbp
  6033fd:	c3                   	ret
  6033fe:	66 90                	xchg   %ax,%ax

0000000000603400 <s1112>:
  603400:	85 ff                	test   %edi,%edi
  603402:	0f 8e c0 00 00 00    	jle    6034c8 <s1112+0xc8>
  603408:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60340f:	48 63 c8             	movslq %eax,%rcx
  603412:	89 c8                	mov    %ecx,%eax
  603414:	f7 d8                	neg    %eax
  603416:	83 f8 fe             	cmp    $0xfffffffe,%eax
  603419:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  60341e:	0f 4f d0             	cmovg  %eax,%edx
  603421:	8d 04 fa             	lea    (%rdx,%rdi,8),%eax
  603424:	48 ff c0             	inc    %rax
  603427:	48 be f8 ff ff ff 01 	movabs $0x1fffffff8,%rsi
  60342e:	00 00 00 
  603431:	48 89 c7             	mov    %rax,%rdi
  603434:	48 21 f7             	and    %rsi,%rdi
  603437:	31 d2                	xor    %edx,%edx
  603439:	48 21 c6             	and    %rax,%rsi
  60343c:	74 6c                	je     6034aa <s1112+0xaa>
  60343e:	49 89 c8             	mov    %rcx,%r8
  603441:	49 29 f8             	sub    %rdi,%r8
  603444:	48 63 c9             	movslq %ecx,%rcx
  603447:	31 ff                	xor    %edi,%edi
  603449:	48 c1 e1 02          	shl    $0x2,%rcx
  60344d:	66 0f 6f 05 2b e8 ff 	movdqa -0x17d5(%rip),%xmm0        # 601c80 <e+0x400>
  603454:	ff 
  603455:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  60345c:	00 00 00 00 
  603460:	66 0f 70 8c b9 70 12 	pshufd $0x1b,0x601270(%rcx,%rdi,4),%xmm1
  603467:	60 00 1b 
  60346a:	66 0f 70 94 b9 60 12 	pshufd $0x1b,0x601260(%rcx,%rdi,4),%xmm2
  603471:	60 00 1b 
  603474:	66 0f fe c8          	paddd  %xmm0,%xmm1
  603478:	66 0f fe d0          	paddd  %xmm0,%xmm2
  60347c:	66 0f 70 c9 1b       	pshufd $0x1b,%xmm1,%xmm1
  603481:	66 0f 7f 8c b9 70 10 	movdqa %xmm1,0x601070(%rcx,%rdi,4)
  603488:	60 00 
  60348a:	66 0f 70 ca 1b       	pshufd $0x1b,%xmm2,%xmm1
  60348f:	66 0f 7f 8c b9 60 10 	movdqa %xmm1,0x601060(%rcx,%rdi,4)
  603496:	60 00 
  603498:	48 83 c7 f8          	add    $0xfffffffffffffff8,%rdi
  60349c:	48 89 f2             	mov    %rsi,%rdx
  60349f:	48 01 fa             	add    %rdi,%rdx
  6034a2:	75 bc                	jne    603460 <s1112+0x60>
  6034a4:	4c 89 c1             	mov    %r8,%rcx
  6034a7:	48 89 f2             	mov    %rsi,%rdx
  6034aa:	48 39 d0             	cmp    %rdx,%rax
  6034ad:	74 19                	je     6034c8 <s1112+0xc8>
  6034af:	90                   	nop
  6034b0:	8b 04 8d 7c 12 60 00 	mov    0x60127c(,%rcx,4),%eax
  6034b7:	ff c0                	inc    %eax
  6034b9:	89 04 8d 7c 10 60 00 	mov    %eax,0x60107c(,%rcx,4)
  6034c0:	48 8d 49 ff          	lea    -0x1(%rcx),%rcx
  6034c4:	85 c9                	test   %ecx,%ecx
  6034c6:	7f e8                	jg     6034b0 <s1112+0xb0>
  6034c8:	31 c0                	xor    %eax,%eax
  6034ca:	c3                   	ret
  6034cb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

00000000006034d0 <s116>:
  6034d0:	8d 04 fd fb ff ff ff 	lea    -0x5(,%rdi,8),%eax
  6034d7:	85 c0                	test   %eax,%eax
  6034d9:	7e 72                	jle    60354d <s116+0x7d>
  6034db:	8b 15 9f db ff ff    	mov    -0x2461(%rip),%edx        # 601080 <a>
  6034e1:	31 c9                	xor    %ecx,%ecx
  6034e3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  6034ea:	84 00 00 00 00 00 
  6034f0:	8b 34 8d 84 10 60 00 	mov    0x601084(,%rcx,4),%esi
  6034f7:	0f af d6             	imul   %esi,%edx
  6034fa:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  603501:	8b 14 8d 88 10 60 00 	mov    0x601088(,%rcx,4),%edx
  603508:	0f af f2             	imul   %edx,%esi
  60350b:	89 34 8d 84 10 60 00 	mov    %esi,0x601084(,%rcx,4)
  603512:	8b 34 8d 8c 10 60 00 	mov    0x60108c(,%rcx,4),%esi
  603519:	0f af d6             	imul   %esi,%edx
  60351c:	89 14 8d 88 10 60 00 	mov    %edx,0x601088(,%rcx,4)
  603523:	8b 3c 8d 90 10 60 00 	mov    0x601090(,%rcx,4),%edi
  60352a:	0f af f7             	imul   %edi,%esi
  60352d:	89 34 8d 8c 10 60 00 	mov    %esi,0x60108c(,%rcx,4)
  603534:	8b 14 8d 94 10 60 00 	mov    0x601094(,%rcx,4),%edx
  60353b:	0f af fa             	imul   %edx,%edi
  60353e:	89 3c 8d 90 10 60 00 	mov    %edi,0x601090(,%rcx,4)
  603545:	48 8d 49 05          	lea    0x5(%rcx),%rcx
  603549:	39 c1                	cmp    %eax,%ecx
  60354b:	7c a3                	jl     6034f0 <s116+0x20>
  60354d:	31 c0                	xor    %eax,%eax
  60354f:	c3                   	ret

0000000000603550 <s121>:
  603550:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603557:	85 c0                	test   %eax,%eax
  603559:	0f 8e 9e 00 00 00    	jle    6035fd <s121+0xad>
  60355f:	8d 04 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%eax
  603566:	48 83 c8 01          	or     $0x1,%rax
  60356a:	31 d2                	xor    %edx,%edx
  60356c:	48 89 c1             	mov    %rax,%rcx
  60356f:	48 83 c1 f9          	add    $0xfffffffffffffff9,%rcx
  603573:	74 5d                	je     6035d2 <s121+0x82>
  603575:	8d 14 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%edx
  60357c:	48 83 c2 fa          	add    $0xfffffffffffffffa,%rdx
  603580:	31 f6                	xor    %esi,%esi
  603582:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603589:	1f 84 00 00 00 00 00 
  603590:	f3 0f 6f 04 b5 84 10 	movdqu 0x601084(,%rsi,4),%xmm0
  603597:	60 00 
  603599:	f3 0f 6f 0c b5 94 10 	movdqu 0x601094(,%rsi,4),%xmm1
  6035a0:	60 00 
  6035a2:	66 0f fe 04 b5 80 12 	paddd  0x601280(,%rsi,4),%xmm0
  6035a9:	60 00 
  6035ab:	66 0f fe 0c b5 90 12 	paddd  0x601290(,%rsi,4),%xmm1
  6035b2:	60 00 
  6035b4:	66 0f 7f 04 b5 80 10 	movdqa %xmm0,0x601080(,%rsi,4)
  6035bb:	60 00 
  6035bd:	66 0f 7f 0c b5 90 10 	movdqa %xmm1,0x601090(,%rsi,4)
  6035c4:	60 00 
  6035c6:	48 83 c6 08          	add    $0x8,%rsi
  6035ca:	48 39 f2             	cmp    %rsi,%rdx
  6035cd:	75 c1                	jne    603590 <s121+0x40>
  6035cf:	48 89 ca             	mov    %rcx,%rdx
  6035d2:	48 39 d0             	cmp    %rdx,%rax
  6035d5:	74 26                	je     6035fd <s121+0xad>
  6035d7:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  6035de:	66 90                	xchg   %ax,%ax
  6035e0:	8b 0c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%ecx
  6035e7:	03 0c 95 84 10 60 00 	add    0x601084(,%rdx,4),%ecx
  6035ee:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  6035f5:	48 8d 52 01          	lea    0x1(%rdx),%rdx
  6035f9:	39 d0                	cmp    %edx,%eax
  6035fb:	75 e3                	jne    6035e0 <s121+0x90>
  6035fd:	31 c0                	xor    %eax,%eax
  6035ff:	c3                   	ret

0000000000603600 <s122>:
  603600:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603607:	83 f8 02             	cmp    $0x2,%eax
  60360a:	7c 27                	jl     603633 <s122+0x33>
  60360c:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603613:	b9 84 10 60 00       	mov    $0x601084,%ecx
  603618:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60361f:	00 
  603620:	48 98                	cltq
  603622:	8b 14 85 80 12 60 00 	mov    0x601280(,%rax,4),%edx
  603629:	01 11                	add    %edx,(%rcx)
  60362b:	48 83 c1 04          	add    $0x4,%rcx
  60362f:	ff c8                	dec    %eax
  603631:	75 ed                	jne    603620 <s122+0x20>
  603633:	31 c0                	xor    %eax,%eax
  603635:	c3                   	ret
  603636:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  60363d:	00 00 00 

0000000000603640 <s127>:
  603640:	8d 04 bd ff ff ff ff 	lea    -0x1(,%rdi,4),%eax
  603647:	85 c0                	test   %eax,%eax
  603649:	7e 4e                	jle    603699 <s127+0x59>
  60364b:	8d 04 bd ff ff ff ff 	lea    -0x1(,%rdi,4),%eax
  603652:	31 c9                	xor    %ecx,%ecx
  603654:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
  60365b:	00 00 00 00 00 
  603660:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  603667:	8b 34 8d 80 16 60 00 	mov    0x601680(,%rcx,4),%esi
  60366e:	8b 3c 8d 80 14 60 00 	mov    0x601480(,%rcx,4),%edi
  603675:	0f af fe             	imul   %esi,%edi
  603678:	01 d7                	add    %edx,%edi
  60367a:	89 3c cd 80 10 60 00 	mov    %edi,0x601080(,%rcx,8)
  603681:	0f af 34 8d 80 18 60 	imul   0x601880(,%rcx,4),%esi
  603688:	00 
  603689:	01 d6                	add    %edx,%esi
  60368b:	89 34 cd 84 10 60 00 	mov    %esi,0x601084(,%rcx,8)
  603692:	48 ff c1             	inc    %rcx
  603695:	39 c8                	cmp    %ecx,%eax
  603697:	75 c7                	jne    603660 <s127+0x20>
  603699:	31 c0                	xor    %eax,%eax
  60369b:	c3                   	ret
  60369c:	0f 1f 40 00          	nopl   0x0(%rax)

00000000006036a0 <s162>:
  6036a0:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  6036a7:	85 c0                	test   %eax,%eax
  6036a9:	0f 8e c6 00 00 00    	jle    603775 <s162+0xd5>
  6036af:	8d 04 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%eax
  6036b6:	48 83 c8 01          	or     $0x1,%rax
  6036ba:	31 d2                	xor    %edx,%edx
  6036bc:	48 89 c1             	mov    %rax,%rcx
  6036bf:	48 83 c1 f9          	add    $0xfffffffffffffff9,%rcx
  6036c3:	74 79                	je     60373e <s162+0x9e>
  6036c5:	8d 14 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%edx
  6036cc:	48 83 c2 fa          	add    $0xfffffffffffffffa,%rdx
  6036d0:	31 f6                	xor    %esi,%esi
  6036d2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  6036d9:	1f 84 00 00 00 00 00 
  6036e0:	f3 0f 6f 04 b5 84 10 	movdqu 0x601084(,%rsi,4),%xmm0
  6036e7:	60 00 
  6036e9:	f3 0f 6f 0c b5 94 10 	movdqu 0x601094(,%rsi,4),%xmm1
  6036f0:	60 00 
  6036f2:	66 0f 6f 14 b5 80 14 	movdqa 0x601480(,%rsi,4),%xmm2
  6036f9:	60 00 
  6036fb:	66 0f 6f 1c b5 90 14 	movdqa 0x601490(,%rsi,4),%xmm3
  603702:	60 00 
  603704:	66 0f 38 40 14 b5 80 	pmulld 0x601280(,%rsi,4),%xmm2
  60370b:	12 60 00 
  60370e:	66 0f 38 40 1c b5 90 	pmulld 0x601290(,%rsi,4),%xmm3
  603715:	12 60 00 
  603718:	66 0f fe d0          	paddd  %xmm0,%xmm2
  60371c:	66 0f fe d9          	paddd  %xmm1,%xmm3
  603720:	66 0f 7f 14 b5 80 10 	movdqa %xmm2,0x601080(,%rsi,4)
  603727:	60 00 
  603729:	66 0f 7f 1c b5 90 10 	movdqa %xmm3,0x601090(,%rsi,4)
  603730:	60 00 
  603732:	48 83 c6 08          	add    $0x8,%rsi
  603736:	48 39 f2             	cmp    %rsi,%rdx
  603739:	75 a5                	jne    6036e0 <s162+0x40>
  60373b:	48 89 ca             	mov    %rcx,%rdx
  60373e:	48 39 d0             	cmp    %rdx,%rax
  603741:	74 32                	je     603775 <s162+0xd5>
  603743:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  60374a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  603750:	8b 0c 95 80 14 60 00 	mov    0x601480(,%rdx,4),%ecx
  603757:	0f af 0c 95 80 12 60 	imul   0x601280(,%rdx,4),%ecx
  60375e:	00 
  60375f:	03 0c 95 84 10 60 00 	add    0x601084(,%rdx,4),%ecx
  603766:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  60376d:	48 8d 52 01          	lea    0x1(%rdx),%rdx
  603771:	39 d0                	cmp    %edx,%eax
  603773:	75 db                	jne    603750 <s162+0xb0>
  603775:	31 c0                	xor    %eax,%eax
  603777:	c3                   	ret
  603778:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60377f:	00 

0000000000603780 <s173>:
  603780:	41 56                	push   %r14
  603782:	53                   	push   %rbx
  603783:	85 ff                	test   %edi,%edi
  603785:	0f 8e f0 00 00 00    	jle    60387b <s173+0xfb>
  60378b:	8d 04 bd 00 00 00 00 	lea    0x0(,%rdi,4),%eax
  603792:	8d 0c bd ff ff ff ff 	lea    -0x1(,%rdi,4),%ecx
  603799:	48 8d 79 01          	lea    0x1(%rcx),%rdi
  60379d:	31 f6                	xor    %esi,%esi
  60379f:	83 f8 01             	cmp    $0x1,%eax
  6037a2:	ba 01 00 00 00       	mov    $0x1,%edx
  6037a7:	48 0f 4f d7          	cmovg  %rdi,%rdx
  6037ab:	4c 63 c0             	movslq %eax,%r8
  6037ae:	48 0f 4e ce          	cmovle %rsi,%rcx
  6037b2:	48 89 d7             	mov    %rdx,%rdi
  6037b5:	48 83 e7 fc          	and    $0xfffffffffffffffc,%rdi
  6037b9:	0f 84 88 00 00 00    	je     603847 <s173+0xc7>
  6037bf:	4d 8d 0c 08          	lea    (%r8,%rcx,1),%r9
  6037c3:	4e 8d 14 85 80 10 60 	lea    0x601080(,%r8,4),%r10
  6037ca:	00 
  6037cb:	4a 8d 34 8d 80 10 60 	lea    0x601080(,%r9,4),%rsi
  6037d2:	00 
  6037d3:	4c 8d 1c 8d 80 12 60 	lea    0x601280(,%rcx,4),%r11
  6037da:	00 
  6037db:	41 b9 80 12 60 00    	mov    $0x601280,%r9d
  6037e1:	48 8d 1c 8d 80 10 60 	lea    0x601080(,%rcx,4),%rbx
  6037e8:	00 
  6037e9:	41 be 80 10 60 00    	mov    $0x601080,%r14d
  6037ef:	4c 39 ce             	cmp    %r9,%rsi
  6037f2:	41 0f 93 c1          	setae  %r9b
  6037f6:	4d 39 da             	cmp    %r11,%r10
  6037f9:	41 0f 96 c3          	setbe  %r11b
  6037fd:	4c 39 f6             	cmp    %r14,%rsi
  603800:	0f 93 c1             	setae  %cl
  603803:	49 39 da             	cmp    %rbx,%r10
  603806:	0f 96 c3             	setbe  %bl
  603809:	31 f6                	xor    %esi,%esi
  60380b:	84 d9                	test   %bl,%cl
  60380d:	75 38                	jne    603847 <s173+0xc7>
  60380f:	45 20 cb             	and    %r9b,%r11b
  603812:	75 33                	jne    603847 <s173+0xc7>
  603814:	31 c9                	xor    %ecx,%ecx
  603816:	4a 8d 34 85 00 00 00 	lea    0x0(,%r8,4),%rsi
  60381d:	00 
  60381e:	66 90                	xchg   %ax,%ax
  603820:	66 0f 6f 04 8d 80 12 	movdqa 0x601280(,%rcx,4),%xmm0
  603827:	60 00 
  603829:	66 0f fe 04 8d 80 10 	paddd  0x601080(,%rcx,4),%xmm0
  603830:	60 00 
  603832:	66 0f 7f 84 8e 80 10 	movdqa %xmm0,0x601080(%rsi,%rcx,4)
  603839:	60 00 
  60383b:	48 83 c1 04          	add    $0x4,%rcx
  60383f:	48 39 cf             	cmp    %rcx,%rdi
  603842:	75 dc                	jne    603820 <s173+0xa0>
  603844:	48 89 fe             	mov    %rdi,%rsi
  603847:	48 39 f2             	cmp    %rsi,%rdx
  60384a:	74 2f                	je     60387b <s173+0xfb>
  60384c:	49 01 f0             	add    %rsi,%r8
  60384f:	4a 8d 0c 85 80 10 60 	lea    0x601080(,%r8,4),%rcx
  603856:	00 
  603857:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  60385e:	00 00 
  603860:	8b 14 b5 80 12 60 00 	mov    0x601280(,%rsi,4),%edx
  603867:	03 14 b5 80 10 60 00 	add    0x601080(,%rsi,4),%edx
  60386e:	89 11                	mov    %edx,(%rcx)
  603870:	48 ff c6             	inc    %rsi
  603873:	48 83 c1 04          	add    $0x4,%rcx
  603877:	39 c6                	cmp    %eax,%esi
  603879:	7c e5                	jl     603860 <s173+0xe0>
  60387b:	31 c0                	xor    %eax,%eax
  60387d:	5b                   	pop    %rbx
  60387e:	41 5e                	pop    %r14
  603880:	c3                   	ret
  603881:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603888:	0f 1f 84 00 00 00 00 
  60388f:	00 

0000000000603890 <s175>:
  603890:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603897:	85 c0                	test   %eax,%eax
  603899:	0f 8e 9e 00 00 00    	jle    60393d <s175+0xad>
  60389f:	8d 04 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%eax
  6038a6:	48 83 c8 01          	or     $0x1,%rax
  6038aa:	31 d2                	xor    %edx,%edx
  6038ac:	48 89 c1             	mov    %rax,%rcx
  6038af:	48 83 c1 f9          	add    $0xfffffffffffffff9,%rcx
  6038b3:	74 5d                	je     603912 <s175+0x82>
  6038b5:	8d 14 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%edx
  6038bc:	48 83 c2 fa          	add    $0xfffffffffffffffa,%rdx
  6038c0:	31 f6                	xor    %esi,%esi
  6038c2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  6038c9:	1f 84 00 00 00 00 00 
  6038d0:	f3 0f 6f 04 b5 84 10 	movdqu 0x601084(,%rsi,4),%xmm0
  6038d7:	60 00 
  6038d9:	f3 0f 6f 0c b5 94 10 	movdqu 0x601094(,%rsi,4),%xmm1
  6038e0:	60 00 
  6038e2:	66 0f fe 04 b5 80 12 	paddd  0x601280(,%rsi,4),%xmm0
  6038e9:	60 00 
  6038eb:	66 0f fe 0c b5 90 12 	paddd  0x601290(,%rsi,4),%xmm1
  6038f2:	60 00 
  6038f4:	66 0f 7f 04 b5 80 10 	movdqa %xmm0,0x601080(,%rsi,4)
  6038fb:	60 00 
  6038fd:	66 0f 7f 0c b5 90 10 	movdqa %xmm1,0x601090(,%rsi,4)
  603904:	60 00 
  603906:	48 83 c6 08          	add    $0x8,%rsi
  60390a:	48 39 f2             	cmp    %rsi,%rdx
  60390d:	75 c1                	jne    6038d0 <s175+0x40>
  60390f:	48 89 ca             	mov    %rcx,%rdx
  603912:	48 39 d0             	cmp    %rdx,%rax
  603915:	74 26                	je     60393d <s175+0xad>
  603917:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  60391e:	66 90                	xchg   %ax,%ax
  603920:	8b 0c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%ecx
  603927:	03 0c 95 84 10 60 00 	add    0x601084(,%rdx,4),%ecx
  60392e:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  603935:	48 8d 52 01          	lea    0x1(%rdx),%rdx
  603939:	39 d0                	cmp    %edx,%eax
  60393b:	75 e3                	jne    603920 <s175+0x90>
  60393d:	31 c0                	xor    %eax,%eax
  60393f:	c3                   	ret

0000000000603940 <s1221>:
  603940:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603947:	83 f8 05             	cmp    $0x5,%eax
  60394a:	7c 70                	jl     6039bc <s1221+0x7c>
  60394c:	8d 14 fd fb ff ff ff 	lea    -0x5(,%rdi,8),%edx
  603953:	8d 34 fd fc ff ff ff 	lea    -0x4(,%rdi,8),%esi
  60395a:	31 ff                	xor    %edi,%edi
  60395c:	85 f6                	test   %esi,%esi
  60395e:	b9 04 00 00 00       	mov    $0x4,%ecx
  603963:	74 2f                	je     603994 <s1221+0x54>
  603965:	48 8d 4e 04          	lea    0x4(%rsi),%rcx
  603969:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603970:	66 0f 6f 04 bd 90 12 	movdqa 0x601290(,%rdi,4),%xmm0
  603977:	60 00 
  603979:	66 0f fe 04 bd 80 10 	paddd  0x601080(,%rdi,4),%xmm0
  603980:	60 00 
  603982:	66 0f 7f 04 bd 90 10 	movdqa %xmm0,0x601090(,%rdi,4)
  603989:	60 00 
  60398b:	48 83 c7 04          	add    $0x4,%rdi
  60398f:	48 39 fe             	cmp    %rdi,%rsi
  603992:	75 dc                	jne    603970 <s1221+0x30>
  603994:	48 83 c2 05          	add    $0x5,%rdx
  603998:	48 39 ca             	cmp    %rcx,%rdx
  60399b:	74 1f                	je     6039bc <s1221+0x7c>
  60399d:	0f 1f 00             	nopl   (%rax)
  6039a0:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  6039a7:	03 14 8d 70 10 60 00 	add    0x601070(,%rcx,4),%edx
  6039ae:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  6039b5:	48 ff c1             	inc    %rcx
  6039b8:	39 c8                	cmp    %ecx,%eax
  6039ba:	75 e4                	jne    6039a0 <s1221+0x60>
  6039bc:	31 c0                	xor    %eax,%eax
  6039be:	c3                   	ret
  6039bf:	90                   	nop

00000000006039c0 <s243>:
  6039c0:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  6039c7:	85 c0                	test   %eax,%eax
  6039c9:	0f 8e f5 00 00 00    	jle    603ac4 <s243+0x104>
  6039cf:	8d 04 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%eax
  6039d6:	48 83 c8 01          	or     $0x1,%rax
  6039da:	31 d2                	xor    %edx,%edx
  6039dc:	48 89 c1             	mov    %rax,%rcx
  6039df:	48 83 c1 fd          	add    $0xfffffffffffffffd,%rcx
  6039e3:	74 7d                	je     603a62 <s243+0xa2>
  6039e5:	8d 14 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%edx
  6039ec:	be 02 00 00 00       	mov    $0x2,%esi
  6039f1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  6039f8:	0f 1f 84 00 00 00 00 
  6039ff:	00 
  603a00:	66 0f 6f 04 b5 78 16 	movdqa 0x601678(,%rsi,4),%xmm0
  603a07:	60 00 
  603a09:	66 0f 6f 0c b5 78 14 	movdqa 0x601478(,%rsi,4),%xmm1
  603a10:	60 00 
  603a12:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  603a17:	66 0f fe 0c b5 78 12 	paddd  0x601278(,%rsi,4),%xmm1
  603a1e:	60 00 
  603a20:	66 0f 6f 14 b5 78 18 	movdqa 0x601878(,%rsi,4),%xmm2
  603a27:	60 00 
  603a29:	66 0f 38 40 d0       	pmulld %xmm0,%xmm2
  603a2e:	66 0f fe d1          	paddd  %xmm1,%xmm2
  603a32:	66 0f 7f 14 b5 78 12 	movdqa %xmm2,0x601278(,%rsi,4)
  603a39:	60 00 
  603a3b:	f3 0f 6f 0c b5 7c 10 	movdqu 0x60107c(,%rsi,4),%xmm1
  603a42:	60 00 
  603a44:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  603a49:	66 0f fe ca          	paddd  %xmm2,%xmm1
  603a4d:	66 0f 7f 0c b5 78 10 	movdqa %xmm1,0x601078(,%rsi,4)
  603a54:	60 00 
  603a56:	48 83 c6 04          	add    $0x4,%rsi
  603a5a:	48 39 f2             	cmp    %rsi,%rdx
  603a5d:	75 a1                	jne    603a00 <s243+0x40>
  603a5f:	48 89 ca             	mov    %rcx,%rdx
  603a62:	48 39 d0             	cmp    %rdx,%rax
  603a65:	74 5d                	je     603ac4 <s243+0x104>
  603a67:	44 8d 04 fd ff ff ff 	lea    -0x1(,%rdi,8),%r8d
  603a6e:	ff 
  603a6f:	48 8d 0c 95 00 00 00 	lea    0x0(,%rdx,4),%rcx
  603a76:	00 
  603a77:	41 29 d0             	sub    %edx,%r8d
  603a7a:	31 d2                	xor    %edx,%edx
  603a7c:	0f 1f 40 00          	nopl   0x0(%rax)
  603a80:	8b b4 91 80 16 60 00 	mov    0x601680(%rcx,%rdx,4),%esi
  603a87:	8b bc 91 80 14 60 00 	mov    0x601480(%rcx,%rdx,4),%edi
  603a8e:	0f af fe             	imul   %esi,%edi
  603a91:	03 bc 91 80 12 60 00 	add    0x601280(%rcx,%rdx,4),%edi
  603a98:	8b 84 91 80 18 60 00 	mov    0x601880(%rcx,%rdx,4),%eax
  603a9f:	0f af c6             	imul   %esi,%eax
  603aa2:	01 f8                	add    %edi,%eax
  603aa4:	89 84 91 80 12 60 00 	mov    %eax,0x601280(%rcx,%rdx,4)
  603aab:	0f af b4 91 84 10 60 	imul   0x601084(%rcx,%rdx,4),%esi
  603ab2:	00 
  603ab3:	01 c6                	add    %eax,%esi
  603ab5:	89 b4 91 80 10 60 00 	mov    %esi,0x601080(%rcx,%rdx,4)
  603abc:	48 ff c2             	inc    %rdx
  603abf:	41 39 d0             	cmp    %edx,%r8d
  603ac2:	75 bc                	jne    603a80 <s243+0xc0>
  603ac4:	31 c0                	xor    %eax,%eax
  603ac6:	c3                   	ret
  603ac7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  603ace:	00 00 

0000000000603ad0 <s2244>:
  603ad0:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603ad7:	85 c0                	test   %eax,%eax
  603ad9:	0f 8e ed 00 00 00    	jle    603bcc <s2244+0xfc>
  603adf:	8d 04 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%eax
  603ae6:	48 83 c8 01          	or     $0x1,%rax
  603aea:	31 d2                	xor    %edx,%edx
  603aec:	48 89 c1             	mov    %rax,%rcx
  603aef:	48 83 c1 f9          	add    $0xfffffffffffffff9,%rcx
  603af3:	0f 84 85 00 00 00    	je     603b7e <s2244+0xae>
  603af9:	8d 14 fd fe ff ff ff 	lea    -0x2(,%rdi,8),%edx
  603b00:	48 83 c2 fa          	add    $0xfffffffffffffffa,%rdx
  603b04:	31 f6                	xor    %esi,%esi
  603b06:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  603b0d:	00 00 00 
  603b10:	66 0f 6f 04 b5 80 12 	movdqa 0x601280(,%rsi,4),%xmm0
  603b17:	60 00 
  603b19:	66 0f 6f 0c b5 90 12 	movdqa 0x601290(,%rsi,4),%xmm1
  603b20:	60 00 
  603b22:	66 0f 6f 14 b5 90 18 	movdqa 0x601890(,%rsi,4),%xmm2
  603b29:	60 00 
  603b2b:	66 0f 6f 1c b5 80 18 	movdqa 0x601880(,%rsi,4),%xmm3
  603b32:	60 00 
  603b34:	66 0f fe d8          	paddd  %xmm0,%xmm3
  603b38:	66 0f fe d1          	paddd  %xmm1,%xmm2
  603b3c:	f3 0f 7f 1c b5 84 10 	movdqu %xmm3,0x601084(,%rsi,4)
  603b43:	60 00 
  603b45:	f3 0f 7f 14 b5 94 10 	movdqu %xmm2,0x601094(,%rsi,4)
  603b4c:	60 00 
  603b4e:	66 0f fe 04 b5 80 14 	paddd  0x601480(,%rsi,4),%xmm0
  603b55:	60 00 
  603b57:	66 0f fe 0c b5 90 14 	paddd  0x601490(,%rsi,4),%xmm1
  603b5e:	60 00 
  603b60:	66 0f 7f 04 b5 80 10 	movdqa %xmm0,0x601080(,%rsi,4)
  603b67:	60 00 
  603b69:	66 0f 7f 0c b5 90 10 	movdqa %xmm1,0x601090(,%rsi,4)
  603b70:	60 00 
  603b72:	48 83 c6 08          	add    $0x8,%rsi
  603b76:	48 39 f2             	cmp    %rsi,%rdx
  603b79:	75 95                	jne    603b10 <s2244+0x40>
  603b7b:	48 89 ca             	mov    %rcx,%rdx
  603b7e:	48 39 d0             	cmp    %rdx,%rax
  603b81:	74 49                	je     603bcc <s2244+0xfc>
  603b83:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603b8a:	48 8d 0c 95 00 00 00 	lea    0x0(,%rdx,4),%rcx
  603b91:	00 
  603b92:	29 d0                	sub    %edx,%eax
  603b94:	31 d2                	xor    %edx,%edx
  603b96:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  603b9d:	00 00 00 
  603ba0:	8b b4 91 80 12 60 00 	mov    0x601280(%rcx,%rdx,4),%esi
  603ba7:	8b bc 91 80 18 60 00 	mov    0x601880(%rcx,%rdx,4),%edi
  603bae:	01 f7                	add    %esi,%edi
  603bb0:	89 bc 91 84 10 60 00 	mov    %edi,0x601084(%rcx,%rdx,4)
  603bb7:	03 b4 91 80 14 60 00 	add    0x601480(%rcx,%rdx,4),%esi
  603bbe:	89 b4 91 80 10 60 00 	mov    %esi,0x601080(%rcx,%rdx,4)
  603bc5:	48 ff c2             	inc    %rdx
  603bc8:	39 d0                	cmp    %edx,%eax
  603bca:	75 d4                	jne    603ba0 <s2244+0xd0>
  603bcc:	31 c0                	xor    %eax,%eax
  603bce:	c3                   	ret
  603bcf:	90                   	nop

0000000000603bd0 <s251>:
  603bd0:	85 ff                	test   %edi,%edi
  603bd2:	0f 8e bf 00 00 00    	jle    603c97 <s251+0xc7>
  603bd8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603bdf:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  603be6:	48 ff c1             	inc    %rcx
  603be9:	83 f8 01             	cmp    $0x1,%eax
  603bec:	ba 01 00 00 00       	mov    $0x1,%edx
  603bf1:	48 0f 4f d1          	cmovg  %rcx,%rdx
  603bf5:	31 c9                	xor    %ecx,%ecx
  603bf7:	48 89 d6             	mov    %rdx,%rsi
  603bfa:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  603bfe:	74 60                	je     603c60 <s251+0x90>
  603c00:	66 0f 6f 04 8d 80 16 	movdqa 0x601680(,%rcx,4),%xmm0
  603c07:	60 00 
  603c09:	66 0f 6f 0c 8d 90 16 	movdqa 0x601690(,%rcx,4),%xmm1
  603c10:	60 00 
  603c12:	66 0f 38 40 04 8d 80 	pmulld 0x601480(,%rcx,4),%xmm0
  603c19:	14 60 00 
  603c1c:	66 0f 38 40 0c 8d 90 	pmulld 0x601490(,%rcx,4),%xmm1
  603c23:	14 60 00 
  603c26:	66 0f fe 04 8d 80 12 	paddd  0x601280(,%rcx,4),%xmm0
  603c2d:	60 00 
  603c2f:	66 0f fe 0c 8d 90 12 	paddd  0x601290(,%rcx,4),%xmm1
  603c36:	60 00 
  603c38:	66 0f 38 40 c0       	pmulld %xmm0,%xmm0
  603c3d:	66 0f 38 40 c9       	pmulld %xmm1,%xmm1
  603c42:	66 0f 7f 04 8d 80 10 	movdqa %xmm0,0x601080(,%rcx,4)
  603c49:	60 00 
  603c4b:	66 0f 7f 0c 8d 90 10 	movdqa %xmm1,0x601090(,%rcx,4)
  603c52:	60 00 
  603c54:	48 83 c1 08          	add    $0x8,%rcx
  603c58:	48 39 ce             	cmp    %rcx,%rsi
  603c5b:	75 a3                	jne    603c00 <s251+0x30>
  603c5d:	48 89 f1             	mov    %rsi,%rcx
  603c60:	48 39 ca             	cmp    %rcx,%rdx
  603c63:	74 32                	je     603c97 <s251+0xc7>
  603c65:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  603c6c:	00 00 00 00 
  603c70:	8b 14 8d 80 16 60 00 	mov    0x601680(,%rcx,4),%edx
  603c77:	0f af 14 8d 80 14 60 	imul   0x601480(,%rcx,4),%edx
  603c7e:	00 
  603c7f:	03 14 8d 80 12 60 00 	add    0x601280(,%rcx,4),%edx
  603c86:	0f af d2             	imul   %edx,%edx
  603c89:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  603c90:	48 ff c1             	inc    %rcx
  603c93:	39 c1                	cmp    %eax,%ecx
  603c95:	7c d9                	jl     603c70 <s251+0xa0>
  603c97:	31 c0                	xor    %eax,%eax
  603c99:	c3                   	ret
  603c9a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000603ca0 <s1251>:
  603ca0:	85 ff                	test   %edi,%edi
  603ca2:	0f 8e d6 00 00 00    	jle    603d7e <s1251+0xde>
  603ca8:	44 8d 04 fd 00 00 00 	lea    0x0(,%rdi,8),%r8d
  603caf:	00 
  603cb0:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  603cb7:	48 ff c1             	inc    %rcx
  603cba:	41 83 f8 01          	cmp    $0x1,%r8d
  603cbe:	ba 01 00 00 00       	mov    $0x1,%edx
  603cc3:	48 0f 4f d1          	cmovg  %rcx,%rdx
  603cc7:	31 c9                	xor    %ecx,%ecx
  603cc9:	48 89 d6             	mov    %rdx,%rsi
  603ccc:	48 83 e6 fc          	and    $0xfffffffffffffffc,%rsi
  603cd0:	74 5a                	je     603d2c <s1251+0x8c>
  603cd2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603cd9:	1f 84 00 00 00 00 00 
  603ce0:	66 0f 6f 04 8d 80 14 	movdqa 0x601480(,%rcx,4),%xmm0
  603ce7:	60 00 
  603ce9:	66 0f fe 04 8d 80 12 	paddd  0x601280(,%rcx,4),%xmm0
  603cf0:	60 00 
  603cf2:	66 0f 6f 0c 8d 80 16 	movdqa 0x601680(,%rcx,4),%xmm1
  603cf9:	60 00 
  603cfb:	66 0f fe 0c 8d 80 10 	paddd  0x601080(,%rcx,4),%xmm1
  603d02:	60 00 
  603d04:	66 0f 7f 0c 8d 80 12 	movdqa %xmm1,0x601280(,%rcx,4)
  603d0b:	60 00 
  603d0d:	66 0f 38 40 04 8d 80 	pmulld 0x601880(,%rcx,4),%xmm0
  603d14:	18 60 00 
  603d17:	66 0f 7f 04 8d 80 10 	movdqa %xmm0,0x601080(,%rcx,4)
  603d1e:	60 00 
  603d20:	48 83 c1 04          	add    $0x4,%rcx
  603d24:	48 39 ce             	cmp    %rcx,%rsi
  603d27:	75 b7                	jne    603ce0 <s1251+0x40>
  603d29:	48 89 f1             	mov    %rsi,%rcx
  603d2c:	48 39 ca             	cmp    %rcx,%rdx
  603d2f:	74 4d                	je     603d7e <s1251+0xde>
  603d31:	48 8d 14 8d 00 00 00 	lea    0x0(,%rcx,4),%rdx
  603d38:	00 
  603d39:	31 f6                	xor    %esi,%esi
  603d3b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  603d40:	8b bc b2 80 14 60 00 	mov    0x601480(%rdx,%rsi,4),%edi
  603d47:	03 bc b2 80 12 60 00 	add    0x601280(%rdx,%rsi,4),%edi
  603d4e:	8b 84 b2 80 16 60 00 	mov    0x601680(%rdx,%rsi,4),%eax
  603d55:	03 84 b2 80 10 60 00 	add    0x601080(%rdx,%rsi,4),%eax
  603d5c:	89 84 b2 80 12 60 00 	mov    %eax,0x601280(%rdx,%rsi,4)
  603d63:	0f af bc b2 80 18 60 	imul   0x601880(%rdx,%rsi,4),%edi
  603d6a:	00 
  603d6b:	89 bc b2 80 10 60 00 	mov    %edi,0x601080(%rdx,%rsi,4)
  603d72:	48 ff c6             	inc    %rsi
  603d75:	89 f0                	mov    %esi,%eax
  603d77:	01 c8                	add    %ecx,%eax
  603d79:	44 39 c0             	cmp    %r8d,%eax
  603d7c:	7c c2                	jl     603d40 <s1251+0xa0>
  603d7e:	31 c0                	xor    %eax,%eax
  603d80:	c3                   	ret
  603d81:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603d88:	0f 1f 84 00 00 00 00 
  603d8f:	00 

0000000000603d90 <s3251>:
  603d90:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603d97:	85 c0                	test   %eax,%eax
  603d99:	7e 52                	jle    603ded <s3251+0x5d>
  603d9b:	8b 0d df d2 ff ff    	mov    -0x2d21(%rip),%ecx        # 601080 <a>
  603da1:	44 8d 04 fd ff ff ff 	lea    -0x1(,%rdi,8),%r8d
  603da8:	ff 
  603da9:	31 d2                	xor    %edx,%edx
  603dab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  603db0:	8b 34 95 80 14 60 00 	mov    0x601480(,%rdx,4),%esi
  603db7:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  603dbe:	01 f7                	add    %esi,%edi
  603dc0:	89 3c 95 84 10 60 00 	mov    %edi,0x601084(,%rdx,4)
  603dc7:	8b 04 95 80 18 60 00 	mov    0x601880(,%rdx,4),%eax
  603dce:	0f af f0             	imul   %eax,%esi
  603dd1:	89 34 95 80 12 60 00 	mov    %esi,0x601280(,%rdx,4)
  603dd8:	0f af c8             	imul   %eax,%ecx
  603ddb:	89 0c 95 80 16 60 00 	mov    %ecx,0x601680(,%rdx,4)
  603de2:	48 8d 52 01          	lea    0x1(%rdx),%rdx
  603de6:	41 39 d0             	cmp    %edx,%r8d
  603de9:	89 f9                	mov    %edi,%ecx
  603deb:	75 c3                	jne    603db0 <s3251+0x20>
  603ded:	31 c0                	xor    %eax,%eax
  603def:	c3                   	ret

0000000000603df0 <s1281>:
  603df0:	85 ff                	test   %edi,%edi
  603df2:	0f 8e f2 00 00 00    	jle    603eea <s1281+0xfa>
  603df8:	44 8d 04 fd 00 00 00 	lea    0x0(,%rdi,8),%r8d
  603dff:	00 
  603e00:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  603e07:	48 ff c1             	inc    %rcx
  603e0a:	41 83 f8 01          	cmp    $0x1,%r8d
  603e0e:	ba 01 00 00 00       	mov    $0x1,%edx
  603e13:	48 0f 4f d1          	cmovg  %rcx,%rdx
  603e17:	31 c9                	xor    %ecx,%ecx
  603e19:	48 89 d6             	mov    %rdx,%rsi
  603e1c:	48 83 e6 fc          	and    $0xfffffffffffffffc,%rsi
  603e20:	74 67                	je     603e89 <s1281+0x99>
  603e22:	66 0f 76 c0          	pcmpeqd %xmm0,%xmm0
  603e26:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  603e2d:	00 00 00 
  603e30:	66 0f 6f 0c 8d 80 14 	movdqa 0x601480(,%rcx,4),%xmm1
  603e37:	60 00 
  603e39:	66 0f 38 40 0c 8d 80 	pmulld 0x601280(,%rcx,4),%xmm1
  603e40:	12 60 00 
  603e43:	66 0f 6f 14 8d 80 16 	movdqa 0x601680(,%rcx,4),%xmm2
  603e4a:	60 00 
  603e4c:	66 0f 38 40 14 8d 80 	pmulld 0x601080(,%rcx,4),%xmm2
  603e53:	10 60 00 
  603e56:	66 0f fe d1          	paddd  %xmm1,%xmm2
  603e5a:	66 0f fe 14 8d 80 18 	paddd  0x601880(,%rcx,4),%xmm2
  603e61:	60 00 
  603e63:	66 0f 6f ca          	movdqa %xmm2,%xmm1
  603e67:	66 0f fe c8          	paddd  %xmm0,%xmm1
  603e6b:	66 0f 7f 0c 8d 80 10 	movdqa %xmm1,0x601080(,%rcx,4)
  603e72:	60 00 
  603e74:	66 0f 7f 14 8d 80 12 	movdqa %xmm2,0x601280(,%rcx,4)
  603e7b:	60 00 
  603e7d:	48 83 c1 04          	add    $0x4,%rcx
  603e81:	48 39 ce             	cmp    %rcx,%rsi
  603e84:	75 aa                	jne    603e30 <s1281+0x40>
  603e86:	48 89 f1             	mov    %rsi,%rcx
  603e89:	48 39 ca             	cmp    %rcx,%rdx
  603e8c:	74 5c                	je     603eea <s1281+0xfa>
  603e8e:	48 8d 14 8d 00 00 00 	lea    0x0(,%rcx,4),%rdx
  603e95:	00 
  603e96:	31 f6                	xor    %esi,%esi
  603e98:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  603e9f:	00 
  603ea0:	8b bc b2 80 14 60 00 	mov    0x601480(%rdx,%rsi,4),%edi
  603ea7:	0f af bc b2 80 12 60 	imul   0x601280(%rdx,%rsi,4),%edi
  603eae:	00 
  603eaf:	8b 84 b2 80 16 60 00 	mov    0x601680(%rdx,%rsi,4),%eax
  603eb6:	0f af 84 b2 80 10 60 	imul   0x601080(%rdx,%rsi,4),%eax
  603ebd:	00 
  603ebe:	01 f8                	add    %edi,%eax
  603ec0:	8b bc b2 80 18 60 00 	mov    0x601880(%rdx,%rsi,4),%edi
  603ec7:	44 8d 0c 38          	lea    (%rax,%rdi,1),%r9d
  603ecb:	8d 44 07 ff          	lea    -0x1(%rdi,%rax,1),%eax
  603ecf:	89 84 b2 80 10 60 00 	mov    %eax,0x601080(%rdx,%rsi,4)
  603ed6:	44 89 8c b2 80 12 60 	mov    %r9d,0x601280(%rdx,%rsi,4)
  603edd:	00 
  603ede:	48 ff c6             	inc    %rsi
  603ee1:	89 f0                	mov    %esi,%eax
  603ee3:	01 c8                	add    %ecx,%eax
  603ee5:	44 39 c0             	cmp    %r8d,%eax
  603ee8:	7c b6                	jl     603ea0 <s1281+0xb0>
  603eea:	31 c0                	xor    %eax,%eax
  603eec:	c3                   	ret
  603eed:	0f 1f 00             	nopl   (%rax)

0000000000603ef0 <s315>:
  603ef0:	31 c0                	xor    %eax,%eax
  603ef2:	85 ff                	test   %edi,%edi
  603ef4:	44 8b 05 85 d1 ff ff 	mov    -0x2e7b(%rip),%r8d        # 601080 <a>
  603efb:	7e 39                	jle    603f36 <s315+0x46>
  603efd:	c1 e7 03             	shl    $0x3,%edi
  603f00:	31 f6                	xor    %esi,%esi
  603f02:	44 89 c2             	mov    %r8d,%edx
  603f05:	eb 14                	jmp    603f1b <s315+0x2b>
  603f07:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  603f0e:	00 00 
  603f10:	44 8b 04 85 84 10 60 	mov    0x601084(,%rax,4),%r8d
  603f17:	00 
  603f18:	48 89 c8             	mov    %rcx,%rax
  603f1b:	89 f1                	mov    %esi,%ecx
  603f1d:	41 39 d0             	cmp    %edx,%r8d
  603f20:	41 0f 4d d0          	cmovge %r8d,%edx
  603f24:	89 c6                	mov    %eax,%esi
  603f26:	0f 4e f1             	cmovle %ecx,%esi
  603f29:	48 8d 48 01          	lea    0x1(%rax),%rcx
  603f2d:	39 f9                	cmp    %edi,%ecx
  603f2f:	7c df                	jl     603f10 <s315+0x20>
  603f31:	89 f0                	mov    %esi,%eax
  603f33:	41 89 d0             	mov    %edx,%r8d
  603f36:	44 01 c0             	add    %r8d,%eax
  603f39:	c3                   	ret
  603f3a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000603f40 <s318>:
  603f40:	8b 0d 3a d1 ff ff    	mov    -0x2ec6(%rip),%ecx        # 601080 <a>
  603f46:	89 c8                	mov    %ecx,%eax
  603f48:	f7 d8                	neg    %eax
  603f4a:	0f 4c c1             	cmovl  %ecx,%eax
  603f4d:	31 c9                	xor    %ecx,%ecx
  603f4f:	85 ff                	test   %edi,%edi
  603f51:	7e 30                	jle    603f83 <s318+0x43>
  603f53:	c1 e7 03             	shl    $0x3,%edi
  603f56:	31 d2                	xor    %edx,%edx
  603f58:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  603f5f:	00 
  603f60:	44 8b 04 8d 84 10 60 	mov    0x601084(,%rcx,4),%r8d
  603f67:	00 
  603f68:	44 89 c6             	mov    %r8d,%esi
  603f6b:	f7 de                	neg    %esi
  603f6d:	41 0f 4c f0          	cmovl  %r8d,%esi
  603f71:	39 c6                	cmp    %eax,%esi
  603f73:	0f 4f d1             	cmovg  %ecx,%edx
  603f76:	0f 4d c6             	cmovge %esi,%eax
  603f79:	48 ff c1             	inc    %rcx
  603f7c:	39 f9                	cmp    %edi,%ecx
  603f7e:	7c e0                	jl     603f60 <s318+0x20>
  603f80:	01 d0                	add    %edx,%eax
  603f82:	c3                   	ret
  603f83:	31 d2                	xor    %edx,%edx
  603f85:	01 d0                	add    %edx,%eax
  603f87:	c3                   	ret
  603f88:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  603f8f:	00 

0000000000603f90 <s351>:
  603f90:	8d 04 fd fb ff ff ff 	lea    -0x5(,%rdi,8),%eax
  603f97:	31 c9                	xor    %ecx,%ecx
  603f99:	85 c0                	test   %eax,%eax
  603f9b:	7e 50                	jle    603fed <s351+0x5d>
  603f9d:	8b 15 dd d4 ff ff    	mov    -0x2b23(%rip),%edx        # 601480 <c>
  603fa3:	66 0f 6e c2          	movd   %edx,%xmm0
  603fa7:	66 0f 70 c0 00       	pshufd $0x0,%xmm0,%xmm0
  603fac:	0f 1f 40 00          	nopl   0x0(%rax)
  603fb0:	f3 0f 6f 0c 8d 80 12 	movdqu 0x601280(,%rcx,4),%xmm1
  603fb7:	60 00 
  603fb9:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  603fbe:	f3 0f 6f 14 8d 80 10 	movdqu 0x601080(,%rcx,4),%xmm2
  603fc5:	60 00 
  603fc7:	66 0f fe d1          	paddd  %xmm1,%xmm2
  603fcb:	f3 0f 7f 14 8d 80 10 	movdqu %xmm2,0x601080(,%rcx,4)
  603fd2:	60 00 
  603fd4:	8b 34 8d 90 12 60 00 	mov    0x601290(,%rcx,4),%esi
  603fdb:	0f af f2             	imul   %edx,%esi
  603fde:	01 34 8d 90 10 60 00 	add    %esi,0x601090(,%rcx,4)
  603fe5:	48 83 c1 05          	add    $0x5,%rcx
  603fe9:	39 c1                	cmp    %eax,%ecx
  603feb:	7c c3                	jl     603fb0 <s351+0x20>
  603fed:	31 c0                	xor    %eax,%eax
  603fef:	c3                   	ret

0000000000603ff0 <s1351>:
  603ff0:	85 ff                	test   %edi,%edi
  603ff2:	0f 8e c1 00 00 00    	jle    6040b9 <s1351+0xc9>
  603ff8:	44 8d 0c fd 00 00 00 	lea    0x0(,%rdi,8),%r9d
  603fff:	00 
  604000:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  604007:	48 ff c0             	inc    %rax
  60400a:	41 83 f9 01          	cmp    $0x1,%r9d
  60400e:	41 b8 01 00 00 00    	mov    $0x1,%r8d
  604014:	4c 0f 4f c0          	cmovg  %rax,%r8
  604018:	31 c9                	xor    %ecx,%ecx
  60401a:	4c 89 c0             	mov    %r8,%rax
  60401d:	48 83 e0 f8          	and    $0xfffffffffffffff8,%rax
  604021:	ba 80 14 60 00       	mov    $0x601480,%edx
  604026:	be 80 12 60 00       	mov    $0x601280,%esi
  60402b:	bf 80 10 60 00       	mov    $0x601080,%edi
  604030:	74 66                	je     604098 <s1351+0xa8>
  604032:	48 8d 14 85 80 14 60 	lea    0x601480(,%rax,4),%rdx
  604039:	00 
  60403a:	48 8d 34 85 80 12 60 	lea    0x601280(,%rax,4),%rsi
  604041:	00 
  604042:	48 8d 3c 85 80 10 60 	lea    0x601080(,%rax,4),%rdi
  604049:	00 
  60404a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  604050:	66 0f 6f 04 8d 90 12 	movdqa 0x601290(,%rcx,4),%xmm0
  604057:	60 00 
  604059:	66 0f 6f 0c 8d 80 14 	movdqa 0x601480(,%rcx,4),%xmm1
  604060:	60 00 
  604062:	66 0f 6f 14 8d 90 14 	movdqa 0x601490(,%rcx,4),%xmm2
  604069:	60 00 
  60406b:	66 0f fe 0c 8d 80 12 	paddd  0x601280(,%rcx,4),%xmm1
  604072:	60 00 
  604074:	66 0f fe d0          	paddd  %xmm0,%xmm2
  604078:	66 0f 7f 0c 8d 80 10 	movdqa %xmm1,0x601080(,%rcx,4)
  60407f:	60 00 
  604081:	66 0f 7f 14 8d 90 10 	movdqa %xmm2,0x601090(,%rcx,4)
  604088:	60 00 
  60408a:	48 83 c1 08          	add    $0x8,%rcx
  60408e:	48 39 c8             	cmp    %rcx,%rax
  604091:	75 bd                	jne    604050 <s1351+0x60>
  604093:	48 89 c1             	mov    %rax,%rcx
  604096:	eb 02                	jmp    60409a <s1351+0xaa>
  604098:	31 c0                	xor    %eax,%eax
  60409a:	49 39 c8             	cmp    %rcx,%r8
  60409d:	74 1a                	je     6040b9 <s1351+0xc9>
  60409f:	90                   	nop
  6040a0:	8b 0a                	mov    (%rdx),%ecx
  6040a2:	03 0e                	add    (%rsi),%ecx
  6040a4:	89 0f                	mov    %ecx,(%rdi)
  6040a6:	48 83 c7 04          	add    $0x4,%rdi
  6040aa:	48 83 c6 04          	add    $0x4,%rsi
  6040ae:	48 83 c2 04          	add    $0x4,%rdx
  6040b2:	ff c0                	inc    %eax
  6040b4:	44 39 c8             	cmp    %r9d,%eax
  6040b7:	7c e7                	jl     6040a0 <s1351+0xb0>
  6040b9:	31 c0                	xor    %eax,%eax
  6040bb:	c3                   	ret
  6040bc:	0f 1f 40 00          	nopl   0x0(%rax)

00000000006040c0 <s452>:
  6040c0:	31 c0                	xor    %eax,%eax
  6040c2:	85 ff                	test   %edi,%edi
  6040c4:	7e 41                	jle    604107 <s452+0x47>
  6040c6:	c1 e7 03             	shl    $0x3,%edi
  6040c9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  6040d0:	f3 0f 2a 04 85 80 12 	cvtsi2ssl 0x601280(,%rax,4),%xmm0
  6040d7:	60 00 
  6040d9:	f3 0f 2a 0c 85 80 14 	cvtsi2ssl 0x601480(,%rax,4),%xmm1
  6040e0:	60 00 
  6040e2:	48 8d 48 01          	lea    0x1(%rax),%rcx
  6040e6:	39 f9                	cmp    %edi,%ecx
  6040e8:	0f 57 d2             	xorps  %xmm2,%xmm2
  6040eb:	f3 0f 2a d1          	cvtsi2ss %ecx,%xmm2
  6040ef:	f3 0f 59 d1          	mulss  %xmm1,%xmm2
  6040f3:	f3 0f 58 d0          	addss  %xmm0,%xmm2
  6040f7:	f3 0f 2c d2          	cvttss2si %xmm2,%edx
  6040fb:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  604102:	48 89 c8             	mov    %rcx,%rax
  604105:	7c c9                	jl     6040d0 <s452+0x10>
  604107:	31 c0                	xor    %eax,%eax
  604109:	c3                   	ret
  60410a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000604110 <vif>:
  604110:	31 c0                	xor    %eax,%eax
  604112:	85 ff                	test   %edi,%edi
  604114:	7e 23                	jle    604139 <vif+0x29>
  604116:	c1 e7 03             	shl    $0x3,%edi
  604119:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  604120:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  604127:	85 c9                	test   %ecx,%ecx
  604129:	7e 07                	jle    604132 <vif+0x22>
  60412b:	89 0c 85 80 10 60 00 	mov    %ecx,0x601080(,%rax,4)
  604132:	48 ff c0             	inc    %rax
  604135:	39 f8                	cmp    %edi,%eax
  604137:	7c e7                	jl     604120 <vif+0x10>
  604139:	31 c0                	xor    %eax,%eax
  60413b:	c3                   	ret
  60413c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000604140 <vpv>:
  604140:	85 ff                	test   %edi,%edi
  604142:	0f 8e 8d 00 00 00    	jle    6041d5 <vpv+0x95>
  604148:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60414f:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  604156:	48 ff c1             	inc    %rcx
  604159:	83 f8 01             	cmp    $0x1,%eax
  60415c:	ba 01 00 00 00       	mov    $0x1,%edx
  604161:	48 0f 4f d1          	cmovg  %rcx,%rdx
  604165:	31 c9                	xor    %ecx,%ecx
  604167:	48 89 d6             	mov    %rdx,%rsi
  60416a:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  60416e:	74 46                	je     6041b6 <vpv+0x76>
  604170:	66 0f 6f 04 8d 90 12 	movdqa 0x601290(,%rcx,4),%xmm0
  604177:	60 00 
  604179:	66 0f 6f 0c 8d 80 10 	movdqa 0x601080(,%rcx,4),%xmm1
  604180:	60 00 
  604182:	66 0f 6f 14 8d 90 10 	movdqa 0x601090(,%rcx,4),%xmm2
  604189:	60 00 
  60418b:	66 0f fe 0c 8d 80 12 	paddd  0x601280(,%rcx,4),%xmm1
  604192:	60 00 
  604194:	66 0f fe d0          	paddd  %xmm0,%xmm2
  604198:	66 0f 7f 0c 8d 80 10 	movdqa %xmm1,0x601080(,%rcx,4)
  60419f:	60 00 
  6041a1:	66 0f 7f 14 8d 90 10 	movdqa %xmm2,0x601090(,%rcx,4)
  6041a8:	60 00 
  6041aa:	48 83 c1 08          	add    $0x8,%rcx
  6041ae:	48 39 ce             	cmp    %rcx,%rsi
  6041b1:	75 bd                	jne    604170 <vpv+0x30>
  6041b3:	48 89 f1             	mov    %rsi,%rcx
  6041b6:	48 39 ca             	cmp    %rcx,%rdx
  6041b9:	74 1a                	je     6041d5 <vpv+0x95>
  6041bb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  6041c0:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  6041c7:	01 14 8d 80 10 60 00 	add    %edx,0x601080(,%rcx,4)
  6041ce:	48 ff c1             	inc    %rcx
  6041d1:	39 c1                	cmp    %eax,%ecx
  6041d3:	7c eb                	jl     6041c0 <vpv+0x80>
  6041d5:	31 c0                	xor    %eax,%eax
  6041d7:	c3                   	ret
  6041d8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  6041df:	00 

00000000006041e0 <vtv>:
  6041e0:	85 ff                	test   %edi,%edi
  6041e2:	0f 8e 95 00 00 00    	jle    60427d <vtv+0x9d>
  6041e8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6041ef:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  6041f6:	48 ff c1             	inc    %rcx
  6041f9:	83 f8 01             	cmp    $0x1,%eax
  6041fc:	ba 01 00 00 00       	mov    $0x1,%edx
  604201:	48 0f 4f d1          	cmovg  %rcx,%rdx
  604205:	31 c9                	xor    %ecx,%ecx
  604207:	48 89 d6             	mov    %rdx,%rsi
  60420a:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  60420e:	74 48                	je     604258 <vtv+0x78>
  604210:	66 0f 6f 04 8d 90 12 	movdqa 0x601290(,%rcx,4),%xmm0
  604217:	60 00 
  604219:	66 0f 6f 0c 8d 80 10 	movdqa 0x601080(,%rcx,4),%xmm1
  604220:	60 00 
  604222:	66 0f 6f 14 8d 90 10 	movdqa 0x601090(,%rcx,4),%xmm2
  604229:	60 00 
  60422b:	66 0f 38 40 0c 8d 80 	pmulld 0x601280(,%rcx,4),%xmm1
  604232:	12 60 00 
  604235:	66 0f 38 40 d0       	pmulld %xmm0,%xmm2
  60423a:	66 0f 7f 0c 8d 80 10 	movdqa %xmm1,0x601080(,%rcx,4)
  604241:	60 00 
  604243:	66 0f 7f 14 8d 90 10 	movdqa %xmm2,0x601090(,%rcx,4)
  60424a:	60 00 
  60424c:	48 83 c1 08          	add    $0x8,%rcx
  604250:	48 39 ce             	cmp    %rcx,%rsi
  604253:	75 bb                	jne    604210 <vtv+0x30>
  604255:	48 89 f1             	mov    %rsi,%rcx
  604258:	48 39 ca             	cmp    %rcx,%rdx
  60425b:	74 20                	je     60427d <vtv+0x9d>
  60425d:	0f 1f 00             	nopl   (%rax)
  604260:	8b 14 8d 80 10 60 00 	mov    0x601080(,%rcx,4),%edx
  604267:	0f af 14 8d 80 12 60 	imul   0x601280(,%rcx,4),%edx
  60426e:	00 
  60426f:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  604276:	48 ff c1             	inc    %rcx
  604279:	39 c1                	cmp    %eax,%ecx
  60427b:	7c e3                	jl     604260 <vtv+0x80>
  60427d:	31 c0                	xor    %eax,%eax
  60427f:	c3                   	ret

0000000000604280 <vpvtv>:
  604280:	85 ff                	test   %edi,%edi
  604282:	0f 8e a5 00 00 00    	jle    60432d <vpvtv+0xad>
  604288:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60428f:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  604296:	48 ff c1             	inc    %rcx
  604299:	83 f8 01             	cmp    $0x1,%eax
  60429c:	ba 01 00 00 00       	mov    $0x1,%edx
  6042a1:	48 0f 4f d1          	cmovg  %rcx,%rdx
  6042a5:	31 c9                	xor    %ecx,%ecx
  6042a7:	48 89 d6             	mov    %rdx,%rsi
  6042aa:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  6042ae:	74 5a                	je     60430a <vpvtv+0x8a>
  6042b0:	66 0f 6f 04 8d 80 14 	movdqa 0x601480(,%rcx,4),%xmm0
  6042b7:	60 00 
  6042b9:	66 0f 6f 0c 8d 90 14 	movdqa 0x601490(,%rcx,4),%xmm1
  6042c0:	60 00 
  6042c2:	66 0f 38 40 04 8d 80 	pmulld 0x601280(,%rcx,4),%xmm0
  6042c9:	12 60 00 
  6042cc:	66 0f 38 40 0c 8d 90 	pmulld 0x601290(,%rcx,4),%xmm1
  6042d3:	12 60 00 
  6042d6:	66 0f 6f 14 8d 90 10 	movdqa 0x601090(,%rcx,4),%xmm2
  6042dd:	60 00 
  6042df:	66 0f fe 04 8d 80 10 	paddd  0x601080(,%rcx,4),%xmm0
  6042e6:	60 00 
  6042e8:	66 0f fe d1          	paddd  %xmm1,%xmm2
  6042ec:	66 0f 7f 04 8d 80 10 	movdqa %xmm0,0x601080(,%rcx,4)
  6042f3:	60 00 
  6042f5:	66 0f 7f 14 8d 90 10 	movdqa %xmm2,0x601090(,%rcx,4)
  6042fc:	60 00 
  6042fe:	48 83 c1 08          	add    $0x8,%rcx
  604302:	48 39 ce             	cmp    %rcx,%rsi
  604305:	75 a9                	jne    6042b0 <vpvtv+0x30>
  604307:	48 89 f1             	mov    %rsi,%rcx
  60430a:	48 39 ca             	cmp    %rcx,%rdx
  60430d:	74 1e                	je     60432d <vpvtv+0xad>
  60430f:	90                   	nop
  604310:	8b 14 8d 80 14 60 00 	mov    0x601480(,%rcx,4),%edx
  604317:	0f af 14 8d 80 12 60 	imul   0x601280(,%rcx,4),%edx
  60431e:	00 
  60431f:	01 14 8d 80 10 60 00 	add    %edx,0x601080(,%rcx,4)
  604326:	48 ff c1             	inc    %rcx
  604329:	39 c1                	cmp    %eax,%ecx
  60432b:	7c e3                	jl     604310 <vpvtv+0x90>
  60432d:	31 c0                	xor    %eax,%eax
  60432f:	c3                   	ret

0000000000604330 <vpvts>:
  604330:	85 ff                	test   %edi,%edi
  604332:	0f 8e b0 00 00 00    	jle    6043e8 <vpvts+0xb8>
  604338:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60433f:	8d 14 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%edx
  604346:	48 ff c2             	inc    %rdx
  604349:	83 f8 01             	cmp    $0x1,%eax
  60434c:	b9 01 00 00 00       	mov    $0x1,%ecx
  604351:	48 0f 4f ca          	cmovg  %rdx,%rcx
  604355:	31 ff                	xor    %edi,%edi
  604357:	48 89 ca             	mov    %rcx,%rdx
  60435a:	48 83 e2 f8          	and    $0xfffffffffffffff8,%rdx
  60435e:	74 60                	je     6043c0 <vpvts+0x90>
  604360:	66 0f 6e c6          	movd   %esi,%xmm0
  604364:	66 0f 70 c0 00       	pshufd $0x0,%xmm0,%xmm0
  604369:	31 ff                	xor    %edi,%edi
  60436b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  604370:	66 0f 6f 0c bd 80 12 	movdqa 0x601280(,%rdi,4),%xmm1
  604377:	60 00 
  604379:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  60437e:	66 0f 6f 14 bd 90 12 	movdqa 0x601290(,%rdi,4),%xmm2
  604385:	60 00 
  604387:	66 0f 38 40 d0       	pmulld %xmm0,%xmm2
  60438c:	66 0f 6f 1c bd 90 10 	movdqa 0x601090(,%rdi,4),%xmm3
  604393:	60 00 
  604395:	66 0f fe 0c bd 80 10 	paddd  0x601080(,%rdi,4),%xmm1
  60439c:	60 00 
  60439e:	66 0f fe da          	paddd  %xmm2,%xmm3
  6043a2:	66 0f 7f 0c bd 80 10 	movdqa %xmm1,0x601080(,%rdi,4)
  6043a9:	60 00 
  6043ab:	66 0f 7f 1c bd 90 10 	movdqa %xmm3,0x601090(,%rdi,4)
  6043b2:	60 00 
  6043b4:	48 83 c7 08          	add    $0x8,%rdi
  6043b8:	48 39 fa             	cmp    %rdi,%rdx
  6043bb:	75 b3                	jne    604370 <vpvts+0x40>
  6043bd:	48 89 d7             	mov    %rdx,%rdi
  6043c0:	48 39 f9             	cmp    %rdi,%rcx
  6043c3:	74 23                	je     6043e8 <vpvts+0xb8>
  6043c5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  6043cc:	00 00 00 00 
  6043d0:	8b 0c bd 80 12 60 00 	mov    0x601280(,%rdi,4),%ecx
  6043d7:	0f af ce             	imul   %esi,%ecx
  6043da:	01 0c bd 80 10 60 00 	add    %ecx,0x601080(,%rdi,4)
  6043e1:	48 ff c7             	inc    %rdi
  6043e4:	39 c7                	cmp    %eax,%edi
  6043e6:	7c e8                	jl     6043d0 <vpvts+0xa0>
  6043e8:	31 c0                	xor    %eax,%eax
  6043ea:	c3                   	ret
  6043eb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

00000000006043f0 <vpvpv>:
  6043f0:	85 ff                	test   %edi,%edi
  6043f2:	0f 8e a4 00 00 00    	jle    60449c <vpvpv+0xac>
  6043f8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6043ff:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  604406:	48 ff c1             	inc    %rcx
  604409:	83 f8 01             	cmp    $0x1,%eax
  60440c:	ba 01 00 00 00       	mov    $0x1,%edx
  604411:	48 0f 4f d1          	cmovg  %rcx,%rdx
  604415:	31 c9                	xor    %ecx,%ecx
  604417:	48 89 d6             	mov    %rdx,%rsi
  60441a:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  60441e:	74 58                	je     604478 <vpvpv+0x88>
  604420:	66 0f 6f 04 8d 80 14 	movdqa 0x601480(,%rcx,4),%xmm0
  604427:	60 00 
  604429:	66 0f 6f 0c 8d 90 14 	movdqa 0x601490(,%rcx,4),%xmm1
  604430:	60 00 
  604432:	66 0f fe 04 8d 80 12 	paddd  0x601280(,%rcx,4),%xmm0
  604439:	60 00 
  60443b:	66 0f fe 0c 8d 90 12 	paddd  0x601290(,%rcx,4),%xmm1
  604442:	60 00 
  604444:	66 0f 6f 14 8d 90 10 	movdqa 0x601090(,%rcx,4),%xmm2
  60444b:	60 00 
  60444d:	66 0f fe 04 8d 80 10 	paddd  0x601080(,%rcx,4),%xmm0
  604454:	60 00 
  604456:	66 0f fe d1          	paddd  %xmm1,%xmm2
  60445a:	66 0f 7f 04 8d 80 10 	movdqa %xmm0,0x601080(,%rcx,4)
  604461:	60 00 
  604463:	66 0f 7f 14 8d 90 10 	movdqa %xmm2,0x601090(,%rcx,4)
  60446a:	60 00 
  60446c:	48 83 c1 08          	add    $0x8,%rcx
  604470:	48 39 ce             	cmp    %rcx,%rsi
  604473:	75 ab                	jne    604420 <vpvpv+0x30>
  604475:	48 89 f1             	mov    %rsi,%rcx
  604478:	48 39 ca             	cmp    %rcx,%rdx
  60447b:	74 1f                	je     60449c <vpvpv+0xac>
  60447d:	0f 1f 00             	nopl   (%rax)
  604480:	8b 14 8d 80 14 60 00 	mov    0x601480(,%rcx,4),%edx
  604487:	03 14 8d 80 12 60 00 	add    0x601280(,%rcx,4),%edx
  60448e:	01 14 8d 80 10 60 00 	add    %edx,0x601080(,%rcx,4)
  604495:	48 ff c1             	inc    %rcx
  604498:	39 c1                	cmp    %eax,%ecx
  60449a:	7c e4                	jl     604480 <vpvpv+0x90>
  60449c:	31 c0                	xor    %eax,%eax
  60449e:	c3                   	ret
  60449f:	90                   	nop

00000000006044a0 <vtvtv>:
  6044a0:	85 ff                	test   %edi,%edi
  6044a2:	0f 8e bd 00 00 00    	jle    604565 <vtvtv+0xc5>
  6044a8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6044af:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  6044b6:	48 ff c1             	inc    %rcx
  6044b9:	83 f8 01             	cmp    $0x1,%eax
  6044bc:	ba 01 00 00 00       	mov    $0x1,%edx
  6044c1:	48 0f 4f d1          	cmovg  %rcx,%rdx
  6044c5:	31 c9                	xor    %ecx,%ecx
  6044c7:	48 89 d6             	mov    %rdx,%rsi
  6044ca:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  6044ce:	74 5c                	je     60452c <vtvtv+0x8c>
  6044d0:	66 0f 6f 04 8d 80 14 	movdqa 0x601480(,%rcx,4),%xmm0
  6044d7:	60 00 
  6044d9:	66 0f 6f 0c 8d 90 14 	movdqa 0x601490(,%rcx,4),%xmm1
  6044e0:	60 00 
  6044e2:	66 0f 38 40 04 8d 80 	pmulld 0x601280(,%rcx,4),%xmm0
  6044e9:	12 60 00 
  6044ec:	66 0f 38 40 0c 8d 90 	pmulld 0x601290(,%rcx,4),%xmm1
  6044f3:	12 60 00 
  6044f6:	66 0f 6f 14 8d 90 10 	movdqa 0x601090(,%rcx,4),%xmm2
  6044fd:	60 00 
  6044ff:	66 0f 38 40 04 8d 80 	pmulld 0x601080(,%rcx,4),%xmm0
  604506:	10 60 00 
  604509:	66 0f 38 40 d1       	pmulld %xmm1,%xmm2
  60450e:	66 0f 7f 04 8d 80 10 	movdqa %xmm0,0x601080(,%rcx,4)
  604515:	60 00 
  604517:	66 0f 7f 14 8d 90 10 	movdqa %xmm2,0x601090(,%rcx,4)
  60451e:	60 00 
  604520:	48 83 c1 08          	add    $0x8,%rcx
  604524:	48 39 ce             	cmp    %rcx,%rsi
  604527:	75 a7                	jne    6044d0 <vtvtv+0x30>
  604529:	48 89 f1             	mov    %rsi,%rcx
  60452c:	48 39 ca             	cmp    %rcx,%rdx
  60452f:	74 34                	je     604565 <vtvtv+0xc5>
  604531:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  604538:	0f 1f 84 00 00 00 00 
  60453f:	00 
  604540:	8b 14 8d 80 14 60 00 	mov    0x601480(,%rcx,4),%edx
  604547:	0f af 14 8d 80 12 60 	imul   0x601280(,%rcx,4),%edx
  60454e:	00 
  60454f:	0f af 14 8d 80 10 60 	imul   0x601080(,%rcx,4),%edx
  604556:	00 
  604557:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  60455e:	48 ff c1             	inc    %rcx
  604561:	39 c1                	cmp    %eax,%ecx
  604563:	7c db                	jl     604540 <vtvtv+0xa0>
  604565:	31 c0                	xor    %eax,%eax
  604567:	c3                   	ret
  604568:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60456f:	00 

0000000000604570 <vdotr>:
  604570:	31 c0                	xor    %eax,%eax
  604572:	85 ff                	test   %edi,%edi
  604574:	0f 8e ae 00 00 00    	jle    604628 <vdotr+0xb8>
  60457a:	8d 0c fd 00 00 00 00 	lea    0x0(,%rdi,8),%ecx
  604581:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  604588:	48 ff c0             	inc    %rax
  60458b:	83 f9 01             	cmp    $0x1,%ecx
  60458e:	be 01 00 00 00       	mov    $0x1,%esi
  604593:	48 0f 4f f0          	cmovg  %rax,%rsi
  604597:	31 d2                	xor    %edx,%edx
  604599:	48 89 f0             	mov    %rsi,%rax
  60459c:	48 83 e0 f8          	and    $0xfffffffffffffff8,%rax
  6045a0:	66 0f ef c0          	pxor   %xmm0,%xmm0
  6045a4:	66 0f ef c9          	pxor   %xmm1,%xmm1
  6045a8:	74 48                	je     6045f2 <vdotr+0x82>
  6045aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6045b0:	66 0f 6f d1          	movdqa %xmm1,%xmm2
  6045b4:	66 0f 6f d8          	movdqa %xmm0,%xmm3
  6045b8:	66 0f 6f 04 95 80 12 	movdqa 0x601280(,%rdx,4),%xmm0
  6045bf:	60 00 
  6045c1:	66 0f 6f 0c 95 90 12 	movdqa 0x601290(,%rdx,4),%xmm1
  6045c8:	60 00 
  6045ca:	66 0f 38 40 04 95 80 	pmulld 0x601080(,%rdx,4),%xmm0
  6045d1:	10 60 00 
  6045d4:	66 0f 38 40 0c 95 90 	pmulld 0x601090(,%rdx,4),%xmm1
  6045db:	10 60 00 
  6045de:	66 0f fe c3          	paddd  %xmm3,%xmm0
  6045e2:	66 0f fe ca          	paddd  %xmm2,%xmm1
  6045e6:	48 83 c2 08          	add    $0x8,%rdx
  6045ea:	48 39 d0             	cmp    %rdx,%rax
  6045ed:	75 c1                	jne    6045b0 <vdotr+0x40>
  6045ef:	48 89 c2             	mov    %rax,%rdx
  6045f2:	66 0f fe c1          	paddd  %xmm1,%xmm0
  6045f6:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  6045fa:	0f 12 c9             	movhlps %xmm1,%xmm1
  6045fd:	66 0f fe c8          	paddd  %xmm0,%xmm1
  604601:	66 0f 38 02 c9       	phaddd %xmm1,%xmm1
  604606:	66 0f 7e c8          	movd   %xmm1,%eax
  60460a:	48 39 d6             	cmp    %rdx,%rsi
  60460d:	74 19                	je     604628 <vdotr+0xb8>
  60460f:	90                   	nop
  604610:	8b 34 95 80 12 60 00 	mov    0x601280(,%rdx,4),%esi
  604617:	0f af 34 95 80 10 60 	imul   0x601080(,%rdx,4),%esi
  60461e:	00 
  60461f:	01 f0                	add    %esi,%eax
  604621:	48 ff c2             	inc    %rdx
  604624:	39 ca                	cmp    %ecx,%edx
  604626:	7c e8                	jl     604610 <vdotr+0xa0>
  604628:	c3                   	ret
  604629:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000604630 <s2710>:
  604630:	85 ff                	test   %edi,%edi
  604632:	0f 8e 89 01 00 00    	jle    6047c1 <s2710+0x191>
  604638:	c1 e7 03             	shl    $0x3,%edi
  60463b:	31 c0                	xor    %eax,%eax
  60463d:	85 f6                	test   %esi,%esi
  60463f:	0f 8e 9c 00 00 00    	jle    6046e1 <s2710+0xb1>
  604645:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  60464c:	00 00 00 00 
  604650:	8b 0c 85 80 10 60 00 	mov    0x601080(,%rax,4),%ecx
  604657:	8b 34 85 80 12 60 00 	mov    0x601280(,%rax,4),%esi
  60465e:	39 f1                	cmp    %esi,%ecx
  604660:	7e 2e                	jle    604690 <s2710+0x60>
  604662:	8b 14 85 80 16 60 00 	mov    0x601680(,%rax,4),%edx
  604669:	0f af f2             	imul   %edx,%esi
  60466c:	01 ce                	add    %ecx,%esi
  60466e:	83 ff 0a             	cmp    $0xa,%edi
  604671:	89 34 85 80 10 60 00 	mov    %esi,0x601080(,%rax,4)
  604678:	7e 46                	jle    6046c0 <s2710+0x90>
  60467a:	0f af d2             	imul   %edx,%edx
  60467d:	01 14 85 80 14 60 00 	add    %edx,0x601480(,%rax,4)
  604684:	eb 4b                	jmp    6046d1 <s2710+0xa1>
  604686:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  60468d:	00 00 00 
  604690:	8b 14 85 80 18 60 00 	mov    0x601880(,%rax,4),%edx
  604697:	0f af d2             	imul   %edx,%edx
  60469a:	01 ca                	add    %ecx,%edx
  60469c:	89 14 85 80 12 60 00 	mov    %edx,0x601280(,%rax,4)
  6046a3:	8b 14 85 80 16 60 00 	mov    0x601680(,%rax,4),%edx
  6046aa:	0f af d2             	imul   %edx,%edx
  6046ad:	01 ca                	add    %ecx,%edx
  6046af:	89 14 85 80 14 60 00 	mov    %edx,0x601480(,%rax,4)
  6046b6:	eb 19                	jmp    6046d1 <s2710+0xa1>
  6046b8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  6046bf:	00 
  6046c0:	0f af 14 85 80 18 60 	imul   0x601880(,%rax,4),%edx
  6046c7:	00 
  6046c8:	ff c2                	inc    %edx
  6046ca:	89 14 85 80 14 60 00 	mov    %edx,0x601480(,%rax,4)
  6046d1:	48 ff c0             	inc    %rax
  6046d4:	39 f8                	cmp    %edi,%eax
  6046d6:	0f 8c 74 ff ff ff    	jl     604650 <s2710+0x20>
  6046dc:	e9 e0 00 00 00       	jmp    6047c1 <s2710+0x191>
  6046e1:	31 c0                	xor    %eax,%eax
  6046e3:	83 ff 0a             	cmp    $0xa,%edi
  6046e6:	7e 78                	jle    604760 <s2710+0x130>
  6046e8:	31 c0                	xor    %eax,%eax
  6046ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6046f0:	8b 0c 85 80 10 60 00 	mov    0x601080(,%rax,4),%ecx
  6046f7:	8b 14 85 80 12 60 00 	mov    0x601280(,%rax,4),%edx
  6046fe:	39 d1                	cmp    %edx,%ecx
  604700:	7e 2e                	jle    604730 <s2710+0x100>
  604702:	8b 34 85 80 16 60 00 	mov    0x601680(,%rax,4),%esi
  604709:	0f af d6             	imul   %esi,%edx
  60470c:	01 ca                	add    %ecx,%edx
  60470e:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  604715:	0f af f6             	imul   %esi,%esi
  604718:	01 34 85 80 14 60 00 	add    %esi,0x601480(,%rax,4)
  60471f:	eb 29                	jmp    60474a <s2710+0x11a>
  604721:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  604728:	0f 1f 84 00 00 00 00 
  60472f:	00 
  604730:	8b 14 85 80 18 60 00 	mov    0x601880(,%rax,4),%edx
  604737:	0f af d2             	imul   %edx,%edx
  60473a:	01 d1                	add    %edx,%ecx
  60473c:	89 0c 85 80 12 60 00 	mov    %ecx,0x601280(,%rax,4)
  604743:	01 14 85 80 14 60 00 	add    %edx,0x601480(,%rax,4)
  60474a:	48 ff c0             	inc    %rax
  60474d:	39 c7                	cmp    %eax,%edi
  60474f:	75 9f                	jne    6046f0 <s2710+0xc0>
  604751:	eb 6e                	jmp    6047c1 <s2710+0x191>
  604753:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  60475a:	84 00 00 00 00 00 
  604760:	8b 0c 85 80 10 60 00 	mov    0x601080(,%rax,4),%ecx
  604767:	8b 14 85 80 12 60 00 	mov    0x601280(,%rax,4),%edx
  60476e:	39 d1                	cmp    %edx,%ecx
  604770:	7e 2e                	jle    6047a0 <s2710+0x170>
  604772:	8b 34 85 80 16 60 00 	mov    0x601680(,%rax,4),%esi
  604779:	0f af d6             	imul   %esi,%edx
  60477c:	01 ca                	add    %ecx,%edx
  60477e:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  604785:	0f af 34 85 80 18 60 	imul   0x601880(,%rax,4),%esi
  60478c:	00 
  60478d:	ff c6                	inc    %esi
  60478f:	89 34 85 80 14 60 00 	mov    %esi,0x601480(,%rax,4)
  604796:	eb 22                	jmp    6047ba <s2710+0x18a>
  604798:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60479f:	00 
  6047a0:	8b 14 85 80 18 60 00 	mov    0x601880(,%rax,4),%edx
  6047a7:	0f af d2             	imul   %edx,%edx
  6047aa:	01 d1                	add    %edx,%ecx
  6047ac:	89 0c 85 80 12 60 00 	mov    %ecx,0x601280(,%rax,4)
  6047b3:	01 14 85 80 14 60 00 	add    %edx,0x601480(,%rax,4)
  6047ba:	48 ff c0             	inc    %rax
  6047bd:	39 f8                	cmp    %edi,%eax
  6047bf:	7c 9f                	jl     604760 <s2710+0x130>
  6047c1:	31 c0                	xor    %eax,%eax
  6047c3:	c3                   	ret
  6047c4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
  6047cb:	00 00 00 00 00 

00000000006047d0 <s453>:
  6047d0:	31 c0                	xor    %eax,%eax
  6047d2:	85 ff                	test   %edi,%edi
  6047d4:	7e 25                	jle    6047fb <s453+0x2b>
  6047d6:	c1 e7 03             	shl    $0x3,%edi
  6047d9:	b9 02 00 00 00       	mov    $0x2,%ecx
  6047de:	66 90                	xchg   %ax,%ax
  6047e0:	8b 14 85 80 12 60 00 	mov    0x601280(,%rax,4),%edx
  6047e7:	0f af d1             	imul   %ecx,%edx
  6047ea:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  6047f1:	48 ff c0             	inc    %rax
  6047f4:	83 c1 02             	add    $0x2,%ecx
  6047f7:	39 f8                	cmp    %edi,%eax
  6047f9:	7c e5                	jl     6047e0 <s453+0x10>
  6047fb:	31 c0                	xor    %eax,%eax
  6047fd:	c3                   	ret
  6047fe:	66 90                	xchg   %ax,%ax

0000000000604800 <stacktest>:
  604800:	85 ff                	test   %edi,%edi
  604802:	0f 8e 8f 00 00 00    	jle    604897 <stacktest+0x97>
  604808:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60480f:	8d 0c fd ff ff ff ff 	lea    -0x1(,%rdi,8),%ecx
  604816:	48 ff c1             	inc    %rcx
  604819:	83 f8 01             	cmp    $0x1,%eax
  60481c:	ba 01 00 00 00       	mov    $0x1,%edx
  604821:	48 0f 4f d1          	cmovg  %rcx,%rdx
  604825:	31 c9                	xor    %ecx,%ecx
  604827:	48 89 d6             	mov    %rdx,%rsi
  60482a:	48 83 e6 f8          	and    $0xfffffffffffffff8,%rsi
  60482e:	74 48                	je     604878 <stacktest+0x78>
  604830:	66 0f 6f 05 48 d4 ff 	movdqa -0x2bb8(%rip),%xmm0        # 601c80 <e+0x400>
  604837:	ff 
  604838:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60483f:	00 
  604840:	66 0f 6f 0c 8d 90 12 	movdqa 0x601290(,%rcx,4),%xmm1
  604847:	60 00 
  604849:	66 0f 6f 14 8d 80 12 	movdqa 0x601280(,%rcx,4),%xmm2
  604850:	60 00 
  604852:	66 0f fe d0          	paddd  %xmm0,%xmm2
  604856:	66 0f fe c8          	paddd  %xmm0,%xmm1
  60485a:	66 0f 7f 14 8d 80 10 	movdqa %xmm2,0x601080(,%rcx,4)
  604861:	60 00 
  604863:	66 0f 7f 0c 8d 90 10 	movdqa %xmm1,0x601090(,%rcx,4)
  60486a:	60 00 
  60486c:	48 83 c1 08          	add    $0x8,%rcx
  604870:	48 39 ce             	cmp    %rcx,%rsi
  604873:	75 cb                	jne    604840 <stacktest+0x40>
  604875:	48 89 f1             	mov    %rsi,%rcx
  604878:	48 39 ca             	cmp    %rcx,%rdx
  60487b:	74 1a                	je     604897 <stacktest+0x97>
  60487d:	0f 1f 00             	nopl   (%rax)
  604880:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  604887:	ff c2                	inc    %edx
  604889:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  604890:	48 ff c1             	inc    %rcx
  604893:	39 c1                	cmp    %eax,%ecx
  604895:	7c e9                	jl     604880 <stacktest+0x80>
  604897:	31 c0                	xor    %eax,%eax
  604899:	c3                   	ret
  60489a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000006048a0 <s176>:
  6048a0:	85 ff                	test   %edi,%edi
  6048a2:	41 89 f9             	mov    %edi,%r9d
  6048a5:	7e 41                	jle    6048e8 <s176+0x48>
  6048a7:	ff cf                	dec    %edi
  6048a9:	45 31 c0             	xor    %r8d,%r8d
  6048ac:	0f 1f 40 00          	nopl   0x0(%rax)
  6048b0:	42 8b 14 85 80 14 60 	mov    0x601480(,%r8,4),%edx
  6048b7:	00 
  6048b8:	89 fe                	mov    %edi,%esi
  6048ba:	31 c9                	xor    %ecx,%ecx
  6048bc:	0f 1f 40 00          	nopl   0x0(%rax)
  6048c0:	48 63 f6             	movslq %esi,%rsi
  6048c3:	8b 04 b5 80 12 60 00 	mov    0x601280(,%rsi,4),%eax
  6048ca:	0f af c2             	imul   %edx,%eax
  6048cd:	01 04 8d 80 10 60 00 	add    %eax,0x601080(,%rcx,4)
  6048d4:	48 ff c1             	inc    %rcx
  6048d7:	ff c6                	inc    %esi
  6048d9:	41 39 c9             	cmp    %ecx,%r9d
  6048dc:	75 e2                	jne    6048c0 <s176+0x20>
  6048de:	49 ff c0             	inc    %r8
  6048e1:	ff cf                	dec    %edi
  6048e3:	45 39 c8             	cmp    %r9d,%r8d
  6048e6:	75 c8                	jne    6048b0 <s176+0x10>
  6048e8:	31 c0                	xor    %eax,%eax
  6048ea:	c3                   	ret
  6048eb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

00000000006048f0 <main>:
  6048f0:	31 c0                	xor    %eax,%eax
  6048f2:	c3                   	ret
