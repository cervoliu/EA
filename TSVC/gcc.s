
gcc.bin:     file format elf64-x86-64


Disassembly of section .text:

0000000000603000 <main>:
  603000:	31 c0                	xor    %eax,%eax
  603002:	c3                   	ret
  603003:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  60300a:	00 00 00 
  60300d:	0f 1f 00             	nopl   (%rax)

0000000000603010 <testing>:
  603010:	c7 05 66 e0 ff ff 00 	movl   $0x0,-0x1f9a(%rip)        # 601080 <a>
  603017:	00 00 00 
  60301a:	c7 05 5c e2 ff ff 00 	movl   $0x0,-0x1da4(%rip)        # 601280 <b>
  603021:	00 00 00 
  603024:	c7 05 52 e4 ff ff 00 	movl   $0x0,-0x1bae(%rip)        # 601480 <c>
  60302b:	00 00 00 
  60302e:	c7 05 48 e6 ff ff 00 	movl   $0x0,-0x19b8(%rip)        # 601680 <d>
  603035:	00 00 00 
  603038:	c7 05 3e e8 ff ff 00 	movl   $0x0,-0x17c2(%rip)        # 601880 <e>
  60303f:	00 00 00 
  603042:	c3                   	ret
  603043:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  60304a:	84 00 00 00 00 00 

0000000000603050 <sum1d>:
  603050:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603057:	85 c0                	test   %eax,%eax
  603059:	7e 4b                	jle    6030a6 <sum1d+0x56>
  60305b:	83 e8 04             	sub    $0x4,%eax
  60305e:	66 0f ef c0          	pxor   %xmm0,%xmm0
  603062:	c1 e8 02             	shr    $0x2,%eax
  603065:	8d 48 01             	lea    0x1(%rax),%ecx
  603068:	31 c0                	xor    %eax,%eax
  60306a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  603070:	48 89 c2             	mov    %rax,%rdx
  603073:	48 83 c0 01          	add    $0x1,%rax
  603077:	48 c1 e2 04          	shl    $0x4,%rdx
  60307b:	39 c1                	cmp    %eax,%ecx
  60307d:	66 0f fe 82 80 10 60 	paddd  0x601080(%rdx),%xmm0
  603084:	00 
  603085:	77 e9                	ja     603070 <sum1d+0x20>
  603087:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  60308b:	66 0f 73 d9 08       	psrldq $0x8,%xmm1
  603090:	66 0f fe c1          	paddd  %xmm1,%xmm0
  603094:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  603098:	66 0f 73 d9 04       	psrldq $0x4,%xmm1
  60309d:	66 0f fe c1          	paddd  %xmm1,%xmm0
  6030a1:	66 0f 7e c0          	movd   %xmm0,%eax
  6030a5:	c3                   	ret
  6030a6:	31 c0                	xor    %eax,%eax
  6030a8:	c3                   	ret
  6030a9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

00000000006030b0 <s000>:
  6030b0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6030b7:	85 c0                	test   %eax,%eax
  6030b9:	7e 33                	jle    6030ee <s000+0x3e>
  6030bb:	83 e8 04             	sub    $0x4,%eax
  6030be:	66 0f 6f 0d ba e9 ff 	movdqa -0x1646(%rip),%xmm1        # 601a80 <e+0x200>
  6030c5:	ff 
  6030c6:	c1 e8 02             	shr    $0x2,%eax
  6030c9:	31 d2                	xor    %edx,%edx
  6030cb:	8d 48 01             	lea    0x1(%rax),%ecx
  6030ce:	31 c0                	xor    %eax,%eax
  6030d0:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  6030d7:	00 
  6030d8:	83 c2 01             	add    $0x1,%edx
  6030db:	48 83 c0 10          	add    $0x10,%rax
  6030df:	66 0f fe c1          	paddd  %xmm1,%xmm0
  6030e3:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  6030ea:	39 d1                	cmp    %edx,%ecx
  6030ec:	77 e2                	ja     6030d0 <s000+0x20>
  6030ee:	31 c0                	xor    %eax,%eax
  6030f0:	c3                   	ret
  6030f1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  6030f8:	0f 1f 84 00 00 00 00 
  6030ff:	00 

0000000000603100 <s111>:
  603100:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603107:	83 f8 01             	cmp    $0x1,%eax
  60310a:	7e 2f                	jle    60313b <s111+0x3b>
  60310c:	83 e8 02             	sub    $0x2,%eax
  60310f:	d1 e8                	shr    $1,%eax
  603111:	48 8d 0c c5 08 00 00 	lea    0x8(,%rax,8),%rcx
  603118:	00 
  603119:	31 c0                	xor    %eax,%eax
  60311b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  603120:	8b 90 84 12 60 00    	mov    0x601284(%rax),%edx
  603126:	03 90 80 10 60 00    	add    0x601080(%rax),%edx
  60312c:	48 83 c0 08          	add    $0x8,%rax
  603130:	89 90 7c 10 60 00    	mov    %edx,0x60107c(%rax)
  603136:	48 39 c8             	cmp    %rcx,%rax
  603139:	75 e5                	jne    603120 <s111+0x20>
  60313b:	31 c0                	xor    %eax,%eax
  60313d:	c3                   	ret
  60313e:	66 90                	xchg   %ax,%ax

0000000000603140 <s1111>:
  603140:	8d 04 bd 00 00 00 00 	lea    0x0(,%rdi,4),%eax
  603147:	85 c0                	test   %eax,%eax
  603149:	7e 52                	jle    60319d <s1111+0x5d>
  60314b:	83 e8 01             	sub    $0x1,%eax
  60314e:	31 d2                	xor    %edx,%edx
  603150:	4c 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%r9
  603157:	00 
  603158:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60315f:	00 
  603160:	8b b2 80 14 60 00    	mov    0x601480(%rdx),%esi
  603166:	8b 82 80 16 60 00    	mov    0x601680(%rdx),%eax
  60316c:	8b 8a 80 12 60 00    	mov    0x601280(%rdx),%ecx
  603172:	8d 3c 06             	lea    (%rsi,%rax,1),%edi
  603175:	0f af f9             	imul   %ecx,%edi
  603178:	0f af c8             	imul   %eax,%ecx
  60317b:	41 89 f8             	mov    %edi,%r8d
  60317e:	89 f7                	mov    %esi,%edi
  603180:	0f af fe             	imul   %esi,%edi
  603183:	0f af c6             	imul   %esi,%eax
  603186:	44 01 c7             	add    %r8d,%edi
  603189:	01 f9                	add    %edi,%ecx
  60318b:	01 c8                	add    %ecx,%eax
  60318d:	89 84 12 80 10 60 00 	mov    %eax,0x601080(%rdx,%rdx,1)
  603194:	48 83 c2 04          	add    $0x4,%rdx
  603198:	4c 39 ca             	cmp    %r9,%rdx
  60319b:	75 c3                	jne    603160 <s1111+0x20>
  60319d:	31 c0                	xor    %eax,%eax
  60319f:	c3                   	ret

00000000006031a0 <s112>:
  6031a0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6031a7:	8d 50 ff             	lea    -0x1(%rax),%edx
  6031aa:	85 d2                	test   %edx,%edx
  6031ac:	0f 8e cd 00 00 00    	jle    60327f <s112+0xdf>
  6031b2:	8d 48 fb             	lea    -0x5(%rax),%ecx
  6031b5:	8d 70 fe             	lea    -0x2(%rax),%esi
  6031b8:	41 89 d1             	mov    %edx,%r9d
  6031bb:	c1 e9 02             	shr    $0x2,%ecx
  6031be:	83 c1 01             	add    $0x1,%ecx
  6031c1:	83 fe 02             	cmp    $0x2,%esi
  6031c4:	8d 3c 8d 00 00 00 00 	lea    0x0(,%rcx,4),%edi
  6031cb:	76 56                	jbe    603223 <s112+0x83>
  6031cd:	48 98                	cltq
  6031cf:	31 f6                	xor    %esi,%esi
  6031d1:	45 31 c0             	xor    %r8d,%r8d
  6031d4:	48 c1 e0 02          	shl    $0x2,%rax
  6031d8:	4c 8d 98 6c 10 60 00 	lea    0x60106c(%rax),%r11
  6031df:	48 83 e8 10          	sub    $0x10,%rax
  6031e3:	4c 8d 90 80 12 60 00 	lea    0x601280(%rax),%r10
  6031ea:	48 05 80 10 60 00    	add    $0x601080,%rax
  6031f0:	f3 41 0f 6f 04 33    	movdqu (%r11,%rsi,1),%xmm0
  6031f6:	41 83 c0 01          	add    $0x1,%r8d
  6031fa:	66 0f 70 c8 1b       	pshufd $0x1b,%xmm0,%xmm1
  6031ff:	66 41 0f 70 04 32 1b 	pshufd $0x1b,(%r10,%rsi,1),%xmm0
  603206:	66 0f fe c1          	paddd  %xmm1,%xmm0
  60320a:	66 0f 70 c0 1b       	pshufd $0x1b,%xmm0,%xmm0
  60320f:	0f 29 04 30          	movaps %xmm0,(%rax,%rsi,1)
  603213:	48 83 ee 10          	sub    $0x10,%rsi
  603217:	44 39 c1             	cmp    %r8d,%ecx
  60321a:	77 d4                	ja     6031f0 <s112+0x50>
  60321c:	29 fa                	sub    %edi,%edx
  60321e:	41 39 f9             	cmp    %edi,%r9d
  603221:	74 5c                	je     60327f <s112+0xdf>
  603223:	8d 72 ff             	lea    -0x1(%rdx),%esi
  603226:	48 63 fa             	movslq %edx,%rdi
  603229:	8b 0c bd 80 12 60 00 	mov    0x601280(,%rdi,4),%ecx
  603230:	48 63 c6             	movslq %esi,%rax
  603233:	03 0c 85 80 10 60 00 	add    0x601080(,%rax,4),%ecx
  60323a:	85 f6                	test   %esi,%esi
  60323c:	89 0c bd 80 10 60 00 	mov    %ecx,0x601080(,%rdi,4)
  603243:	7e 3a                	jle    60327f <s112+0xdf>
  603245:	8d 7a fe             	lea    -0x2(%rdx),%edi
  603248:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  60324f:	48 63 f7             	movslq %edi,%rsi
  603252:	03 0c b5 80 10 60 00 	add    0x601080(,%rsi,4),%ecx
  603259:	85 ff                	test   %edi,%edi
  60325b:	89 0c 85 80 10 60 00 	mov    %ecx,0x601080(,%rax,4)
  603262:	74 1b                	je     60327f <s112+0xdf>
  603264:	83 ea 03             	sub    $0x3,%edx
  603267:	8b 04 b5 80 12 60 00 	mov    0x601280(,%rsi,4),%eax
  60326e:	48 63 d2             	movslq %edx,%rdx
  603271:	03 04 95 80 10 60 00 	add    0x601080(,%rdx,4),%eax
  603278:	89 04 b5 80 10 60 00 	mov    %eax,0x601080(,%rsi,4)
  60327f:	31 c0                	xor    %eax,%eax
  603281:	c3                   	ret
  603282:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603289:	1f 84 00 00 00 00 00 

0000000000603290 <s115>:
  603290:	85 ff                	test   %edi,%edi
  603292:	0f 8e 8e 01 00 00    	jle    603426 <s115+0x196>
  603298:	b8 80 10 60 00       	mov    $0x601080,%eax
  60329d:	ba 00 20 60 00       	mov    $0x602000,%edx
  6032a2:	be 01 00 00 00       	mov    $0x1,%esi
  6032a7:	e9 70 01 00 00       	jmp    60341c <s115+0x18c>
  6032ac:	0f 1f 40 00          	nopl   0x0(%rax)
  6032b0:	44 8b 42 04          	mov    0x4(%rdx),%r8d
  6032b4:	83 c6 01             	add    $0x1,%esi
  6032b7:	44 0f af 00          	imul   (%rax),%r8d
  6032bb:	44 29 40 04          	sub    %r8d,0x4(%rax)
  6032bf:	39 f7                	cmp    %esi,%edi
  6032c1:	0f 8e 4d 01 00 00    	jle    603414 <s115+0x184>
  6032c7:	44 8b 42 08          	mov    0x8(%rdx),%r8d
  6032cb:	44 0f af 00          	imul   (%rax),%r8d
  6032cf:	44 29 40 08          	sub    %r8d,0x8(%rax)
  6032d3:	44 8d 41 02          	lea    0x2(%rcx),%r8d
  6032d7:	44 39 c7             	cmp    %r8d,%edi
  6032da:	0f 8e 34 01 00 00    	jle    603414 <s115+0x184>
  6032e0:	44 8b 42 0c          	mov    0xc(%rdx),%r8d
  6032e4:	44 0f af 00          	imul   (%rax),%r8d
  6032e8:	44 29 40 0c          	sub    %r8d,0xc(%rax)
  6032ec:	44 8d 41 03          	lea    0x3(%rcx),%r8d
  6032f0:	44 39 c7             	cmp    %r8d,%edi
  6032f3:	0f 8e 1b 01 00 00    	jle    603414 <s115+0x184>
  6032f9:	44 8b 42 10          	mov    0x10(%rdx),%r8d
  6032fd:	44 0f af 00          	imul   (%rax),%r8d
  603301:	44 29 40 10          	sub    %r8d,0x10(%rax)
  603305:	44 8d 41 04          	lea    0x4(%rcx),%r8d
  603309:	44 39 c7             	cmp    %r8d,%edi
  60330c:	0f 8e 02 01 00 00    	jle    603414 <s115+0x184>
  603312:	44 8b 42 14          	mov    0x14(%rdx),%r8d
  603316:	44 0f af 00          	imul   (%rax),%r8d
  60331a:	44 29 40 14          	sub    %r8d,0x14(%rax)
  60331e:	44 8d 41 05          	lea    0x5(%rcx),%r8d
  603322:	44 39 c7             	cmp    %r8d,%edi
  603325:	0f 8e e9 00 00 00    	jle    603414 <s115+0x184>
  60332b:	44 8b 42 18          	mov    0x18(%rdx),%r8d
  60332f:	44 0f af 00          	imul   (%rax),%r8d
  603333:	44 29 40 18          	sub    %r8d,0x18(%rax)
  603337:	44 8d 41 06          	lea    0x6(%rcx),%r8d
  60333b:	44 39 c7             	cmp    %r8d,%edi
  60333e:	0f 8e d0 00 00 00    	jle    603414 <s115+0x184>
  603344:	44 8b 42 1c          	mov    0x1c(%rdx),%r8d
  603348:	44 0f af 00          	imul   (%rax),%r8d
  60334c:	44 29 40 1c          	sub    %r8d,0x1c(%rax)
  603350:	44 8d 41 07          	lea    0x7(%rcx),%r8d
  603354:	44 39 c7             	cmp    %r8d,%edi
  603357:	0f 8e b7 00 00 00    	jle    603414 <s115+0x184>
  60335d:	44 8b 42 20          	mov    0x20(%rdx),%r8d
  603361:	44 0f af 00          	imul   (%rax),%r8d
  603365:	44 29 40 20          	sub    %r8d,0x20(%rax)
  603369:	44 8d 41 08          	lea    0x8(%rcx),%r8d
  60336d:	44 39 c7             	cmp    %r8d,%edi
  603370:	0f 8e 9e 00 00 00    	jle    603414 <s115+0x184>
  603376:	44 8b 42 24          	mov    0x24(%rdx),%r8d
  60337a:	44 0f af 00          	imul   (%rax),%r8d
  60337e:	44 29 40 24          	sub    %r8d,0x24(%rax)
  603382:	44 8d 41 09          	lea    0x9(%rcx),%r8d
  603386:	44 39 c7             	cmp    %r8d,%edi
  603389:	0f 8e 85 00 00 00    	jle    603414 <s115+0x184>
  60338f:	44 8b 42 28          	mov    0x28(%rdx),%r8d
  603393:	44 0f af 00          	imul   (%rax),%r8d
  603397:	44 29 40 28          	sub    %r8d,0x28(%rax)
  60339b:	44 8d 41 0a          	lea    0xa(%rcx),%r8d
  60339f:	44 39 c7             	cmp    %r8d,%edi
  6033a2:	7e 70                	jle    603414 <s115+0x184>
  6033a4:	44 8b 42 2c          	mov    0x2c(%rdx),%r8d
  6033a8:	44 0f af 00          	imul   (%rax),%r8d
  6033ac:	44 29 40 2c          	sub    %r8d,0x2c(%rax)
  6033b0:	44 8d 41 0b          	lea    0xb(%rcx),%r8d
  6033b4:	44 39 c7             	cmp    %r8d,%edi
  6033b7:	7e 5b                	jle    603414 <s115+0x184>
  6033b9:	44 8b 42 30          	mov    0x30(%rdx),%r8d
  6033bd:	44 0f af 00          	imul   (%rax),%r8d
  6033c1:	44 29 40 30          	sub    %r8d,0x30(%rax)
  6033c5:	44 8d 41 0c          	lea    0xc(%rcx),%r8d
  6033c9:	44 39 c7             	cmp    %r8d,%edi
  6033cc:	7e 46                	jle    603414 <s115+0x184>
  6033ce:	44 8b 42 34          	mov    0x34(%rdx),%r8d
  6033d2:	44 0f af 00          	imul   (%rax),%r8d
  6033d6:	44 29 40 34          	sub    %r8d,0x34(%rax)
  6033da:	44 8d 41 0d          	lea    0xd(%rcx),%r8d
  6033de:	44 39 c7             	cmp    %r8d,%edi
  6033e1:	7e 31                	jle    603414 <s115+0x184>
  6033e3:	44 8b 42 38          	mov    0x38(%rdx),%r8d
  6033e7:	44 0f af 00          	imul   (%rax),%r8d
  6033eb:	44 29 40 38          	sub    %r8d,0x38(%rax)
  6033ef:	44 8d 41 0e          	lea    0xe(%rcx),%r8d
  6033f3:	44 39 c7             	cmp    %r8d,%edi
  6033f6:	7e 1c                	jle    603414 <s115+0x184>
  6033f8:	44 8b 42 3c          	mov    0x3c(%rdx),%r8d
  6033fc:	83 c1 0f             	add    $0xf,%ecx
  6033ff:	44 0f af 00          	imul   (%rax),%r8d
  603403:	44 29 40 3c          	sub    %r8d,0x3c(%rax)
  603407:	39 cf                	cmp    %ecx,%edi
  603409:	7e 09                	jle    603414 <s115+0x184>
  60340b:	8b 4a 40             	mov    0x40(%rdx),%ecx
  60340e:	0f af 08             	imul   (%rax),%ecx
  603411:	29 48 40             	sub    %ecx,0x40(%rax)
  603414:	48 83 c0 04          	add    $0x4,%rax
  603418:	48 83 c2 44          	add    $0x44,%rdx
  60341c:	39 fe                	cmp    %edi,%esi
  60341e:	89 f1                	mov    %esi,%ecx
  603420:	0f 85 8a fe ff ff    	jne    6032b0 <s115+0x20>
  603426:	31 c0                	xor    %eax,%eax
  603428:	c3                   	ret
  603429:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000603430 <s1112>:
  603430:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603437:	85 c0                	test   %eax,%eax
  603439:	7e 53                	jle    60348e <s1112+0x5e>
  60343b:	8d 48 fc             	lea    -0x4(%rax),%ecx
  60343e:	48 98                	cltq
  603440:	31 d2                	xor    %edx,%edx
  603442:	48 8d 34 85 f0 ff ff 	lea    -0x10(,%rax,4),%rsi
  603449:	ff 
  60344a:	66 0f 6f 0d 2e e6 ff 	movdqa -0x19d2(%rip),%xmm1        # 601a80 <e+0x200>
  603451:	ff 
  603452:	c1 e9 02             	shr    $0x2,%ecx
  603455:	31 c0                	xor    %eax,%eax
  603457:	48 8d be 80 12 60 00 	lea    0x601280(%rsi),%rdi
  60345e:	83 c1 01             	add    $0x1,%ecx
  603461:	48 81 c6 80 10 60 00 	add    $0x601080,%rsi
  603468:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60346f:	00 
  603470:	66 0f 70 04 07 1b    	pshufd $0x1b,(%rdi,%rax,1),%xmm0
  603476:	83 c2 01             	add    $0x1,%edx
  603479:	66 0f fe c1          	paddd  %xmm1,%xmm0
  60347d:	66 0f 70 c0 1b       	pshufd $0x1b,%xmm0,%xmm0
  603482:	0f 29 04 06          	movaps %xmm0,(%rsi,%rax,1)
  603486:	48 83 e8 10          	sub    $0x10,%rax
  60348a:	39 d1                	cmp    %edx,%ecx
  60348c:	77 e2                	ja     603470 <s1112+0x40>
  60348e:	31 c0                	xor    %eax,%eax
  603490:	c3                   	ret
  603491:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603498:	0f 1f 84 00 00 00 00 
  60349f:	00 

00000000006034a0 <s116>:
  6034a0:	44 8d 04 fd fb ff ff 	lea    -0x5(,%rdi,8),%r8d
  6034a7:	ff 
  6034a8:	31 ff                	xor    %edi,%edi
  6034aa:	8b 15 d0 db ff ff    	mov    -0x2430(%rip),%edx        # 601080 <a>
  6034b0:	b8 84 10 60 00       	mov    $0x601084,%eax
  6034b5:	45 85 c0             	test   %r8d,%r8d
  6034b8:	7e 3e                	jle    6034f8 <s116+0x58>
  6034ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6034c0:	8b 30                	mov    (%rax),%esi
  6034c2:	8b 48 04             	mov    0x4(%rax),%ecx
  6034c5:	83 c7 05             	add    $0x5,%edi
  6034c8:	48 83 c0 14          	add    $0x14,%rax
  6034cc:	0f af d6             	imul   %esi,%edx
  6034cf:	0f af f1             	imul   %ecx,%esi
  6034d2:	89 50 e8             	mov    %edx,-0x18(%rax)
  6034d5:	8b 50 f4             	mov    -0xc(%rax),%edx
  6034d8:	89 70 ec             	mov    %esi,-0x14(%rax)
  6034db:	0f af ca             	imul   %edx,%ecx
  6034de:	89 48 f0             	mov    %ecx,-0x10(%rax)
  6034e1:	8b 48 f8             	mov    -0x8(%rax),%ecx
  6034e4:	0f af d1             	imul   %ecx,%edx
  6034e7:	89 50 f4             	mov    %edx,-0xc(%rax)
  6034ea:	8b 50 fc             	mov    -0x4(%rax),%edx
  6034ed:	0f af ca             	imul   %edx,%ecx
  6034f0:	89 48 f8             	mov    %ecx,-0x8(%rax)
  6034f3:	44 39 c7             	cmp    %r8d,%edi
  6034f6:	7c c8                	jl     6034c0 <s116+0x20>
  6034f8:	31 c0                	xor    %eax,%eax
  6034fa:	c3                   	ret
  6034fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

0000000000603500 <s121>:
  603500:	8d 14 fd 00 00 00 00 	lea    0x0(,%rdi,8),%edx
  603507:	8d 72 ff             	lea    -0x1(%rdx),%esi
  60350a:	85 f6                	test   %esi,%esi
  60350c:	0f 8e a5 00 00 00    	jle    6035b7 <s121+0xb7>
  603512:	8d 4a fb             	lea    -0x5(%rdx),%ecx
  603515:	83 ea 02             	sub    $0x2,%edx
  603518:	c1 e9 02             	shr    $0x2,%ecx
  60351b:	83 c1 01             	add    $0x1,%ecx
  60351e:	83 fa 02             	cmp    $0x2,%edx
  603521:	8d 04 8d 00 00 00 00 	lea    0x0(,%rcx,4),%eax
  603528:	0f 86 92 00 00 00    	jbe    6035c0 <s121+0xc0>
  60352e:	31 d2                	xor    %edx,%edx
  603530:	31 ff                	xor    %edi,%edi
  603532:	f3 0f 6f 82 84 10 60 	movdqu 0x601084(%rdx),%xmm0
  603539:	00 
  60353a:	83 c7 01             	add    $0x1,%edi
  60353d:	48 83 c2 10          	add    $0x10,%rdx
  603541:	66 0f fe 82 70 12 60 	paddd  0x601270(%rdx),%xmm0
  603548:	00 
  603549:	0f 29 82 70 10 60 00 	movaps %xmm0,0x601070(%rdx)
  603550:	39 f9                	cmp    %edi,%ecx
  603552:	77 de                	ja     603532 <s121+0x32>
  603554:	39 c6                	cmp    %eax,%esi
  603556:	74 5f                	je     6035b7 <s121+0xb7>
  603558:	8d 78 01             	lea    0x1(%rax),%edi
  60355b:	4c 63 c0             	movslq %eax,%r8
  60355e:	42 8b 0c 85 80 12 60 	mov    0x601280(,%r8,4),%ecx
  603565:	00 
  603566:	48 63 d7             	movslq %edi,%rdx
  603569:	03 0c 95 80 10 60 00 	add    0x601080(,%rdx,4),%ecx
  603570:	39 fe                	cmp    %edi,%esi
  603572:	42 89 0c 85 80 10 60 	mov    %ecx,0x601080(,%r8,4)
  603579:	00 
  60357a:	7e 3b                	jle    6035b7 <s121+0xb7>
  60357c:	44 8d 40 02          	lea    0x2(%rax),%r8d
  603580:	8b 0c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%ecx
  603587:	49 63 f8             	movslq %r8d,%rdi
  60358a:	03 0c bd 80 10 60 00 	add    0x601080(,%rdi,4),%ecx
  603591:	44 39 c6             	cmp    %r8d,%esi
  603594:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  60359b:	7e 1a                	jle    6035b7 <s121+0xb7>
  60359d:	83 c0 03             	add    $0x3,%eax
  6035a0:	8b 14 bd 80 12 60 00 	mov    0x601280(,%rdi,4),%edx
  6035a7:	48 98                	cltq
  6035a9:	03 14 85 80 10 60 00 	add    0x601080(,%rax,4),%edx
  6035b0:	89 14 bd 80 10 60 00 	mov    %edx,0x601080(,%rdi,4)
  6035b7:	31 c0                	xor    %eax,%eax
  6035b9:	c3                   	ret
  6035ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6035c0:	31 c0                	xor    %eax,%eax
  6035c2:	eb 94                	jmp    603558 <s121+0x58>
  6035c4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
  6035cb:	00 00 00 00 00 

00000000006035d0 <s122>:
  6035d0:	44 8d 04 fd 00 00 00 	lea    0x0(,%rdi,8),%r8d
  6035d7:	00 
  6035d8:	41 83 f8 01          	cmp    $0x1,%r8d
  6035dc:	0f 8e 8e 01 00 00    	jle    603770 <s122+0x1a0>
  6035e2:	41 8d 50 ff          	lea    -0x1(%r8),%edx
  6035e6:	b8 03 00 00 00       	mov    $0x3,%eax
  6035eb:	83 fa 03             	cmp    $0x3,%edx
  6035ee:	48 63 ca             	movslq %edx,%rcx
  6035f1:	0f 46 c2             	cmovbe %edx,%eax
  6035f4:	83 fa 05             	cmp    $0x5,%edx
  6035f7:	8b 0c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%ecx
  6035fe:	0f 46 c2             	cmovbe %edx,%eax
  603601:	01 0d 7d da ff ff    	add    %ecx,-0x2583(%rip)        # 601084 <a+0x4>
  603607:	83 f8 01             	cmp    $0x1,%eax
  60360a:	0f 84 68 01 00 00    	je     603778 <s122+0x1a8>
  603610:	41 8d 48 fe          	lea    -0x2(%r8),%ecx
  603614:	48 63 c9             	movslq %ecx,%rcx
  603617:	8b 0c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%ecx
  60361e:	01 0d 64 da ff ff    	add    %ecx,-0x259c(%rip)        # 601088 <a+0x8>
  603624:	83 f8 02             	cmp    $0x2,%eax
  603627:	0f 84 63 01 00 00    	je     603790 <s122+0x1c0>
  60362d:	41 8d 48 fd          	lea    -0x3(%r8),%ecx
  603631:	48 63 c9             	movslq %ecx,%rcx
  603634:	8b 0c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%ecx
  60363b:	01 0d 4b da ff ff    	add    %ecx,-0x25b5(%rip)        # 60108c <a+0xc>
  603641:	83 f8 03             	cmp    $0x3,%eax
  603644:	0f 84 5e 01 00 00    	je     6037a8 <s122+0x1d8>
  60364a:	41 8d 48 fc          	lea    -0x4(%r8),%ecx
  60364e:	48 63 c9             	movslq %ecx,%rcx
  603651:	8b 0c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%ecx
  603658:	01 0d 32 da ff ff    	add    %ecx,-0x25ce(%rip)        # 601090 <a+0x10>
  60365e:	83 f8 05             	cmp    $0x5,%eax
  603661:	0f 85 59 01 00 00    	jne    6037c0 <s122+0x1f0>
  603667:	41 8d 48 fb          	lea    -0x5(%r8),%ecx
  60366b:	41 ba 06 00 00 00    	mov    $0x6,%r10d
  603671:	41 b9 05 00 00 00    	mov    $0x5,%r9d
  603677:	48 63 c9             	movslq %ecx,%rcx
  60367a:	8b 0c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%ecx
  603681:	01 0d 0d da ff ff    	add    %ecx,-0x25f3(%rip)        # 601094 <a+0x14>
  603687:	39 c2                	cmp    %eax,%edx
  603689:	0f 84 e1 00 00 00    	je     603770 <s122+0x1a0>
  60368f:	29 c2                	sub    %eax,%edx
  603691:	53                   	push   %rbx
  603692:	89 c1                	mov    %eax,%ecx
  603694:	8d 7a fc             	lea    -0x4(%rdx),%edi
  603697:	41 89 d3             	mov    %edx,%r11d
  60369a:	41 8d 50 fe          	lea    -0x2(%r8),%edx
  60369e:	c1 ef 02             	shr    $0x2,%edi
  6036a1:	29 c2                	sub    %eax,%edx
  6036a3:	83 c7 01             	add    $0x1,%edi
  6036a6:	83 fa 02             	cmp    $0x2,%edx
  6036a9:	8d 1c bd 00 00 00 00 	lea    0x0(,%rdi,4),%ebx
  6036b0:	76 52                	jbe    603704 <s122+0x134>
  6036b2:	49 63 c0             	movslq %r8d,%rax
  6036b5:	48 8d 34 8d 84 10 60 	lea    0x601084(,%rcx,4),%rsi
  6036bc:	00 
  6036bd:	48 f7 d9             	neg    %rcx
  6036c0:	48 8d 04 85 f0 ff ff 	lea    -0x10(,%rax,4),%rax
  6036c7:	ff 
  6036c8:	31 d2                	xor    %edx,%edx
  6036ca:	48 8d 8c 88 80 12 60 	lea    0x601280(%rax,%rcx,4),%rcx
  6036d1:	00 
  6036d2:	31 c0                	xor    %eax,%eax
  6036d4:	0f 1f 40 00          	nopl   0x0(%rax)
  6036d8:	f3 0f 6f 01          	movdqu (%rcx),%xmm0
  6036dc:	83 c2 01             	add    $0x1,%edx
  6036df:	48 83 e9 10          	sub    $0x10,%rcx
  6036e3:	66 0f 70 c0 1b       	pshufd $0x1b,%xmm0,%xmm0
  6036e8:	66 0f fe 04 06       	paddd  (%rsi,%rax,1),%xmm0
  6036ed:	0f 29 04 06          	movaps %xmm0,(%rsi,%rax,1)
  6036f1:	48 83 c0 10          	add    $0x10,%rax
  6036f5:	39 d7                	cmp    %edx,%edi
  6036f7:	77 df                	ja     6036d8 <s122+0x108>
  6036f9:	41 01 d9             	add    %ebx,%r9d
  6036fc:	41 01 da             	add    %ebx,%r10d
  6036ff:	41 39 db             	cmp    %ebx,%r11d
  603702:	74 66                	je     60376a <s122+0x19a>
  603704:	41 8d 41 01          	lea    0x1(%r9),%eax
  603708:	44 89 c3             	mov    %r8d,%ebx
  60370b:	49 63 d2             	movslq %r10d,%rdx
  60370e:	29 c3                	sub    %eax,%ebx
  603710:	48 63 c3             	movslq %ebx,%rax
  603713:	8b 04 85 80 12 60 00 	mov    0x601280(,%rax,4),%eax
  60371a:	01 04 95 80 10 60 00 	add    %eax,0x601080(,%rdx,4)
  603721:	41 8d 52 01          	lea    0x1(%r10),%edx
  603725:	44 39 c2             	cmp    %r8d,%edx
  603728:	7d 40                	jge    60376a <s122+0x19a>
  60372a:	41 8d 41 02          	lea    0x2(%r9),%eax
  60372e:	44 89 c3             	mov    %r8d,%ebx
  603731:	48 63 d2             	movslq %edx,%rdx
  603734:	29 c3                	sub    %eax,%ebx
  603736:	48 63 c3             	movslq %ebx,%rax
  603739:	8b 04 85 80 12 60 00 	mov    0x601280(,%rax,4),%eax
  603740:	01 04 95 80 10 60 00 	add    %eax,0x601080(,%rdx,4)
  603747:	41 8d 42 02          	lea    0x2(%r10),%eax
  60374b:	41 39 c0             	cmp    %eax,%r8d
  60374e:	7e 1a                	jle    60376a <s122+0x19a>
  603750:	41 83 c1 03          	add    $0x3,%r9d
  603754:	48 98                	cltq
  603756:	45 29 c8             	sub    %r9d,%r8d
  603759:	49 63 d0             	movslq %r8d,%rdx
  60375c:	8b 14 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edx
  603763:	01 14 85 80 10 60 00 	add    %edx,0x601080(,%rax,4)
  60376a:	31 c0                	xor    %eax,%eax
  60376c:	5b                   	pop    %rbx
  60376d:	c3                   	ret
  60376e:	66 90                	xchg   %ax,%ax
  603770:	31 c0                	xor    %eax,%eax
  603772:	c3                   	ret
  603773:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  603778:	41 ba 02 00 00 00    	mov    $0x2,%r10d
  60377e:	41 b9 01 00 00 00    	mov    $0x1,%r9d
  603784:	e9 fe fe ff ff       	jmp    603687 <s122+0xb7>
  603789:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603790:	41 ba 03 00 00 00    	mov    $0x3,%r10d
  603796:	41 b9 02 00 00 00    	mov    $0x2,%r9d
  60379c:	e9 e6 fe ff ff       	jmp    603687 <s122+0xb7>
  6037a1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  6037a8:	41 ba 04 00 00 00    	mov    $0x4,%r10d
  6037ae:	41 b9 03 00 00 00    	mov    $0x3,%r9d
  6037b4:	e9 ce fe ff ff       	jmp    603687 <s122+0xb7>
  6037b9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  6037c0:	41 ba 05 00 00 00    	mov    $0x5,%r10d
  6037c6:	41 b9 04 00 00 00    	mov    $0x4,%r9d
  6037cc:	e9 b6 fe ff ff       	jmp    603687 <s122+0xb7>
  6037d1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  6037d8:	0f 1f 84 00 00 00 00 
  6037df:	00 

00000000006037e0 <s127>:
  6037e0:	8d 14 bd 00 00 00 00 	lea    0x0(,%rdi,4),%edx
  6037e7:	8d 7a ff             	lea    -0x1(%rdx),%edi
  6037ea:	85 ff                	test   %edi,%edi
  6037ec:	0f 8e 6c 01 00 00    	jle    60395e <s127+0x17e>
  6037f2:	8d 4a fb             	lea    -0x5(%rdx),%ecx
  6037f5:	83 ea 02             	sub    $0x2,%edx
  6037f8:	c1 e9 02             	shr    $0x2,%ecx
  6037fb:	83 c1 01             	add    $0x1,%ecx
  6037fe:	83 fa 02             	cmp    $0x2,%edx
  603801:	8d 04 8d 00 00 00 00 	lea    0x0(,%rcx,4),%eax
  603808:	0f 86 5a 01 00 00    	jbe    603968 <s127+0x188>
  60380e:	31 d2                	xor    %edx,%edx
  603810:	31 f6                	xor    %esi,%esi
  603812:	66 0f 6f 82 80 12 60 	movdqa 0x601280(%rdx),%xmm0
  603819:	00 
  60381a:	83 c6 01             	add    $0x1,%esi
  60381d:	66 0f 6f 8a 80 16 60 	movdqa 0x601680(%rdx),%xmm1
  603824:	00 
  603825:	66 0f 6f 92 80 14 60 	movdqa 0x601480(%rdx),%xmm2
  60382c:	00 
  60382d:	66 0f 38 40 d1       	pmulld %xmm1,%xmm2
  603832:	66 0f 38 40 8a 80 18 	pmulld 0x601880(%rdx),%xmm1
  603839:	60 00 
  60383b:	66 0f fe d0          	paddd  %xmm0,%xmm2
  60383f:	66 0f fe c1          	paddd  %xmm1,%xmm0
  603843:	66 0f 6f ca          	movdqa %xmm2,%xmm1
  603847:	66 0f 6a d0          	punpckhdq %xmm0,%xmm2
  60384b:	66 0f 62 c8          	punpckldq %xmm0,%xmm1
  60384f:	0f 29 94 12 90 10 60 	movaps %xmm2,0x601090(%rdx,%rdx,1)
  603856:	00 
  603857:	0f 29 8c 12 80 10 60 	movaps %xmm1,0x601080(%rdx,%rdx,1)
  60385e:	00 
  60385f:	48 83 c2 10          	add    $0x10,%rdx
  603863:	39 f1                	cmp    %esi,%ecx
  603865:	77 ab                	ja     603812 <s127+0x32>
  603867:	39 f8                	cmp    %edi,%eax
  603869:	8d 54 00 ff          	lea    -0x1(%rax,%rax,1),%edx
  60386d:	0f 84 eb 00 00 00    	je     60395e <s127+0x17e>
  603873:	48 63 f0             	movslq %eax,%rsi
  603876:	44 8d 42 01          	lea    0x1(%rdx),%r8d
  60387a:	8b 0c b5 80 16 60 00 	mov    0x601680(,%rsi,4),%ecx
  603881:	44 8b 0c b5 80 14 60 	mov    0x601480(,%rsi,4),%r9d
  603888:	00 
  603889:	44 8b 14 b5 80 12 60 	mov    0x601280(,%rsi,4),%r10d
  603890:	00 
  603891:	4d 63 c0             	movslq %r8d,%r8
  603894:	44 0f af c9          	imul   %ecx,%r9d
  603898:	0f af 0c b5 80 18 60 	imul   0x601880(,%rsi,4),%ecx
  60389f:	00 
  6038a0:	45 01 d1             	add    %r10d,%r9d
  6038a3:	46 89 0c 85 80 10 60 	mov    %r9d,0x601080(,%r8,4)
  6038aa:	00 
  6038ab:	44 8d 42 02          	lea    0x2(%rdx),%r8d
  6038af:	4d 63 c0             	movslq %r8d,%r8
  6038b2:	44 01 d1             	add    %r10d,%ecx
  6038b5:	42 89 0c 85 80 10 60 	mov    %ecx,0x601080(,%r8,4)
  6038bc:	00 
  6038bd:	8d 48 01             	lea    0x1(%rax),%ecx
  6038c0:	39 f9                	cmp    %edi,%ecx
  6038c2:	0f 8d 96 00 00 00    	jge    60395e <s127+0x17e>
  6038c8:	48 63 c9             	movslq %ecx,%rcx
  6038cb:	44 8d 42 03          	lea    0x3(%rdx),%r8d
  6038cf:	83 c0 02             	add    $0x2,%eax
  6038d2:	8b 34 8d 80 16 60 00 	mov    0x601680(,%rcx,4),%esi
  6038d9:	44 8b 0c 8d 80 14 60 	mov    0x601480(,%rcx,4),%r9d
  6038e0:	00 
  6038e1:	44 8b 14 8d 80 12 60 	mov    0x601280(,%rcx,4),%r10d
  6038e8:	00 
  6038e9:	4d 63 c0             	movslq %r8d,%r8
  6038ec:	44 0f af ce          	imul   %esi,%r9d
  6038f0:	0f af 34 8d 80 18 60 	imul   0x601880(,%rcx,4),%esi
  6038f7:	00 
  6038f8:	45 01 d1             	add    %r10d,%r9d
  6038fb:	39 c7                	cmp    %eax,%edi
  6038fd:	46 89 0c 85 80 10 60 	mov    %r9d,0x601080(,%r8,4)
  603904:	00 
  603905:	44 8d 42 04          	lea    0x4(%rdx),%r8d
  603909:	4d 63 c0             	movslq %r8d,%r8
  60390c:	41 8d 0c 32          	lea    (%r10,%rsi,1),%ecx
  603910:	42 89 0c 85 80 10 60 	mov    %ecx,0x601080(,%r8,4)
  603917:	00 
  603918:	7e 44                	jle    60395e <s127+0x17e>
  60391a:	48 98                	cltq
  60391c:	8d 72 05             	lea    0x5(%rdx),%esi
  60391f:	83 c2 06             	add    $0x6,%edx
  603922:	8b 0c 85 80 16 60 00 	mov    0x601680(,%rax,4),%ecx
  603929:	8b 3c 85 80 14 60 00 	mov    0x601480(,%rax,4),%edi
  603930:	48 63 d2             	movslq %edx,%rdx
  603933:	44 8b 04 85 80 12 60 	mov    0x601280(,%rax,4),%r8d
  60393a:	00 
  60393b:	48 63 f6             	movslq %esi,%rsi
  60393e:	0f af f9             	imul   %ecx,%edi
  603941:	0f af 0c 85 80 18 60 	imul   0x601880(,%rax,4),%ecx
  603948:	00 
  603949:	44 01 c7             	add    %r8d,%edi
  60394c:	89 3c b5 80 10 60 00 	mov    %edi,0x601080(,%rsi,4)
  603953:	41 8d 04 08          	lea    (%r8,%rcx,1),%eax
  603957:	89 04 95 80 10 60 00 	mov    %eax,0x601080(,%rdx,4)
  60395e:	31 c0                	xor    %eax,%eax
  603960:	c3                   	ret
  603961:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603968:	31 c0                	xor    %eax,%eax
  60396a:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  60396f:	e9 ff fe ff ff       	jmp    603873 <s127+0x93>
  603974:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
  60397b:	00 00 00 00 00 

0000000000603980 <s162>:
  603980:	8d 14 fd 00 00 00 00 	lea    0x0(,%rdi,8),%edx
  603987:	8d 72 ff             	lea    -0x1(%rdx),%esi
  60398a:	85 f6                	test   %esi,%esi
  60398c:	0f 8e ca 00 00 00    	jle    603a5c <s162+0xdc>
  603992:	8d 4a fb             	lea    -0x5(%rdx),%ecx
  603995:	83 ea 02             	sub    $0x2,%edx
  603998:	c1 e9 02             	shr    $0x2,%ecx
  60399b:	83 c1 01             	add    $0x1,%ecx
  60399e:	83 fa 02             	cmp    $0x2,%edx
  6039a1:	8d 04 8d 00 00 00 00 	lea    0x0(,%rcx,4),%eax
  6039a8:	0f 86 b2 00 00 00    	jbe    603a60 <s162+0xe0>
  6039ae:	31 d2                	xor    %edx,%edx
  6039b0:	31 ff                	xor    %edi,%edi
  6039b2:	f3 0f 6f 8a 84 10 60 	movdqu 0x601084(%rdx),%xmm1
  6039b9:	00 
  6039ba:	83 c7 01             	add    $0x1,%edi
  6039bd:	48 83 c2 10          	add    $0x10,%rdx
  6039c1:	66 0f 6f 82 70 12 60 	movdqa 0x601270(%rdx),%xmm0
  6039c8:	00 
  6039c9:	66 0f 38 40 82 70 14 	pmulld 0x601470(%rdx),%xmm0
  6039d0:	60 00 
  6039d2:	66 0f fe c1          	paddd  %xmm1,%xmm0
  6039d6:	0f 29 82 70 10 60 00 	movaps %xmm0,0x601070(%rdx)
  6039dd:	39 f9                	cmp    %edi,%ecx
  6039df:	77 d1                	ja     6039b2 <s162+0x32>
  6039e1:	39 f0                	cmp    %esi,%eax
  6039e3:	74 77                	je     603a5c <s162+0xdc>
  6039e5:	48 63 f8             	movslq %eax,%rdi
  6039e8:	44 8d 40 01          	lea    0x1(%rax),%r8d
  6039ec:	8b 14 bd 80 12 60 00 	mov    0x601280(,%rdi,4),%edx
  6039f3:	0f af 14 bd 80 14 60 	imul   0x601480(,%rdi,4),%edx
  6039fa:	00 
  6039fb:	49 63 c8             	movslq %r8d,%rcx
  6039fe:	03 14 8d 80 10 60 00 	add    0x601080(,%rcx,4),%edx
  603a05:	44 39 c6             	cmp    %r8d,%esi
  603a08:	89 14 bd 80 10 60 00 	mov    %edx,0x601080(,%rdi,4)
  603a0f:	7e 4b                	jle    603a5c <s162+0xdc>
  603a11:	44 8d 40 02          	lea    0x2(%rax),%r8d
  603a15:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  603a1c:	0f af 14 8d 80 14 60 	imul   0x601480(,%rcx,4),%edx
  603a23:	00 
  603a24:	49 63 f8             	movslq %r8d,%rdi
  603a27:	03 14 bd 80 10 60 00 	add    0x601080(,%rdi,4),%edx
  603a2e:	44 39 c6             	cmp    %r8d,%esi
  603a31:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  603a38:	7e 22                	jle    603a5c <s162+0xdc>
  603a3a:	8b 14 bd 80 12 60 00 	mov    0x601280(,%rdi,4),%edx
  603a41:	83 c0 03             	add    $0x3,%eax
  603a44:	0f af 14 bd 80 14 60 	imul   0x601480(,%rdi,4),%edx
  603a4b:	00 
  603a4c:	48 98                	cltq
  603a4e:	03 14 85 80 10 60 00 	add    0x601080(,%rax,4),%edx
  603a55:	89 14 bd 80 10 60 00 	mov    %edx,0x601080(,%rdi,4)
  603a5c:	31 c0                	xor    %eax,%eax
  603a5e:	c3                   	ret
  603a5f:	90                   	nop
  603a60:	31 c0                	xor    %eax,%eax
  603a62:	e9 7e ff ff ff       	jmp    6039e5 <s162+0x65>
  603a67:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  603a6e:	00 00 

0000000000603a70 <s173>:
  603a70:	8d 34 bd 00 00 00 00 	lea    0x0(,%rdi,4),%esi
  603a77:	85 f6                	test   %esi,%esi
  603a79:	7e 4c                	jle    603ac7 <s173+0x57>
  603a7b:	48 63 c6             	movslq %esi,%rax
  603a7e:	48 8d 3c 85 80 10 60 	lea    0x601080(,%rax,4),%rdi
  603a85:	00 
  603a86:	48 81 ff 90 10 60 00 	cmp    $0x601090,%rdi
  603a8d:	72 41                	jb     603ad0 <s173+0x60>
  603a8f:	83 fe 05             	cmp    $0x5,%esi
  603a92:	76 3c                	jbe    603ad0 <s173+0x60>
  603a94:	83 ee 04             	sub    $0x4,%esi
  603a97:	31 c0                	xor    %eax,%eax
  603a99:	31 d2                	xor    %edx,%edx
  603a9b:	c1 ee 02             	shr    $0x2,%esi
  603a9e:	8d 4e 01             	lea    0x1(%rsi),%ecx
  603aa1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603aa8:	66 0f 6f 80 80 10 60 	movdqa 0x601080(%rax),%xmm0
  603aaf:	00 
  603ab0:	83 c2 01             	add    $0x1,%edx
  603ab3:	66 0f fe 80 80 12 60 	paddd  0x601280(%rax),%xmm0
  603aba:	00 
  603abb:	0f 29 04 07          	movaps %xmm0,(%rdi,%rax,1)
  603abf:	48 83 c0 10          	add    $0x10,%rax
  603ac3:	39 ca                	cmp    %ecx,%edx
  603ac5:	72 e1                	jb     603aa8 <s173+0x38>
  603ac7:	31 c0                	xor    %eax,%eax
  603ac9:	c3                   	ret
  603aca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  603ad0:	8d 7e ff             	lea    -0x1(%rsi),%edi
  603ad3:	31 c0                	xor    %eax,%eax
  603ad5:	48 83 c7 01          	add    $0x1,%rdi
  603ad9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603ae0:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  603ae7:	03 0c 85 80 10 60 00 	add    0x601080(,%rax,4),%ecx
  603aee:	8d 14 06             	lea    (%rsi,%rax,1),%edx
  603af1:	48 83 c0 01          	add    $0x1,%rax
  603af5:	48 63 d2             	movslq %edx,%rdx
  603af8:	48 39 f8             	cmp    %rdi,%rax
  603afb:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  603b02:	75 dc                	jne    603ae0 <s173+0x70>
  603b04:	31 c0                	xor    %eax,%eax
  603b06:	c3                   	ret
  603b07:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  603b0e:	00 00 

0000000000603b10 <s175>:
  603b10:	8d 14 fd 00 00 00 00 	lea    0x0(,%rdi,8),%edx
  603b17:	8d 72 ff             	lea    -0x1(%rdx),%esi
  603b1a:	85 f6                	test   %esi,%esi
  603b1c:	0f 8e a5 00 00 00    	jle    603bc7 <s175+0xb7>
  603b22:	8d 4a fb             	lea    -0x5(%rdx),%ecx
  603b25:	83 ea 02             	sub    $0x2,%edx
  603b28:	c1 e9 02             	shr    $0x2,%ecx
  603b2b:	83 c1 01             	add    $0x1,%ecx
  603b2e:	83 fa 02             	cmp    $0x2,%edx
  603b31:	8d 04 8d 00 00 00 00 	lea    0x0(,%rcx,4),%eax
  603b38:	0f 86 92 00 00 00    	jbe    603bd0 <s175+0xc0>
  603b3e:	31 d2                	xor    %edx,%edx
  603b40:	31 ff                	xor    %edi,%edi
  603b42:	f3 0f 6f 82 84 10 60 	movdqu 0x601084(%rdx),%xmm0
  603b49:	00 
  603b4a:	83 c7 01             	add    $0x1,%edi
  603b4d:	48 83 c2 10          	add    $0x10,%rdx
  603b51:	66 0f fe 82 70 12 60 	paddd  0x601270(%rdx),%xmm0
  603b58:	00 
  603b59:	0f 29 82 70 10 60 00 	movaps %xmm0,0x601070(%rdx)
  603b60:	39 f9                	cmp    %edi,%ecx
  603b62:	77 de                	ja     603b42 <s175+0x32>
  603b64:	39 c6                	cmp    %eax,%esi
  603b66:	74 5f                	je     603bc7 <s175+0xb7>
  603b68:	8d 78 01             	lea    0x1(%rax),%edi
  603b6b:	4c 63 c0             	movslq %eax,%r8
  603b6e:	42 8b 0c 85 80 12 60 	mov    0x601280(,%r8,4),%ecx
  603b75:	00 
  603b76:	48 63 d7             	movslq %edi,%rdx
  603b79:	03 0c 95 80 10 60 00 	add    0x601080(,%rdx,4),%ecx
  603b80:	39 fe                	cmp    %edi,%esi
  603b82:	42 89 0c 85 80 10 60 	mov    %ecx,0x601080(,%r8,4)
  603b89:	00 
  603b8a:	7e 3b                	jle    603bc7 <s175+0xb7>
  603b8c:	44 8d 40 02          	lea    0x2(%rax),%r8d
  603b90:	8b 0c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%ecx
  603b97:	49 63 f8             	movslq %r8d,%rdi
  603b9a:	03 0c bd 80 10 60 00 	add    0x601080(,%rdi,4),%ecx
  603ba1:	44 39 c6             	cmp    %r8d,%esi
  603ba4:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  603bab:	7e 1a                	jle    603bc7 <s175+0xb7>
  603bad:	83 c0 03             	add    $0x3,%eax
  603bb0:	8b 14 bd 80 12 60 00 	mov    0x601280(,%rdi,4),%edx
  603bb7:	48 98                	cltq
  603bb9:	03 14 85 80 10 60 00 	add    0x601080(,%rax,4),%edx
  603bc0:	89 14 bd 80 10 60 00 	mov    %edx,0x601080(,%rdi,4)
  603bc7:	31 c0                	xor    %eax,%eax
  603bc9:	c3                   	ret
  603bca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  603bd0:	31 c0                	xor    %eax,%eax
  603bd2:	eb 94                	jmp    603b68 <s175+0x58>
  603bd4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
  603bdb:	00 00 00 00 00 

0000000000603be0 <s1221>:
  603be0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603be7:	83 f8 04             	cmp    $0x4,%eax
  603bea:	7e 36                	jle    603c22 <s1221+0x42>
  603bec:	83 e8 08             	sub    $0x8,%eax
  603bef:	66 0f 6f 05 89 d4 ff 	movdqa -0x2b77(%rip),%xmm0        # 601080 <a>
  603bf6:	ff 
  603bf7:	c1 e8 02             	shr    $0x2,%eax
  603bfa:	31 d2                	xor    %edx,%edx
  603bfc:	8d 48 01             	lea    0x1(%rax),%ecx
  603bff:	31 c0                	xor    %eax,%eax
  603c01:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603c08:	83 c2 01             	add    $0x1,%edx
  603c0b:	66 0f fe 80 90 12 60 	paddd  0x601290(%rax),%xmm0
  603c12:	00 
  603c13:	48 83 c0 10          	add    $0x10,%rax
  603c17:	0f 29 80 80 10 60 00 	movaps %xmm0,0x601080(%rax)
  603c1e:	39 d1                	cmp    %edx,%ecx
  603c20:	77 e6                	ja     603c08 <s1221+0x28>
  603c22:	31 c0                	xor    %eax,%eax
  603c24:	c3                   	ret
  603c25:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  603c2c:	00 00 00 00 

0000000000603c30 <s243>:
  603c30:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603c37:	83 f8 01             	cmp    $0x1,%eax
  603c3a:	7e 54                	jle    603c90 <s243+0x60>
  603c3c:	83 e8 02             	sub    $0x2,%eax
  603c3f:	48 8d 3c 85 04 00 00 	lea    0x4(,%rax,4),%rdi
  603c46:	00 
  603c47:	31 c0                	xor    %eax,%eax
  603c49:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  603c50:	8b 90 80 16 60 00    	mov    0x601680(%rax),%edx
  603c56:	8b 88 80 14 60 00    	mov    0x601480(%rax),%ecx
  603c5c:	48 83 c0 04          	add    $0x4,%rax
  603c60:	8b b0 7c 12 60 00    	mov    0x60127c(%rax),%esi
  603c66:	0f af ca             	imul   %edx,%ecx
  603c69:	01 ce                	add    %ecx,%esi
  603c6b:	8b 88 7c 18 60 00    	mov    0x60187c(%rax),%ecx
  603c71:	0f af ca             	imul   %edx,%ecx
  603c74:	0f af 90 80 10 60 00 	imul   0x601080(%rax),%edx
  603c7b:	01 f1                	add    %esi,%ecx
  603c7d:	89 88 7c 12 60 00    	mov    %ecx,0x60127c(%rax)
  603c83:	01 ca                	add    %ecx,%edx
  603c85:	89 90 7c 10 60 00    	mov    %edx,0x60107c(%rax)
  603c8b:	48 39 f8             	cmp    %rdi,%rax
  603c8e:	75 c0                	jne    603c50 <s243+0x20>
  603c90:	31 c0                	xor    %eax,%eax
  603c92:	c3                   	ret
  603c93:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603c9a:	84 00 00 00 00 00 

0000000000603ca0 <s2244>:
  603ca0:	8d 14 fd 00 00 00 00 	lea    0x0(,%rdi,8),%edx
  603ca7:	8d 72 ff             	lea    -0x1(%rdx),%esi
  603caa:	85 f6                	test   %esi,%esi
  603cac:	0f 8e f2 00 00 00    	jle    603da4 <s2244+0x104>
  603cb2:	8d 4a fb             	lea    -0x5(%rdx),%ecx
  603cb5:	83 ea 02             	sub    $0x2,%edx
  603cb8:	c1 e9 02             	shr    $0x2,%ecx
  603cbb:	83 c1 01             	add    $0x1,%ecx
  603cbe:	83 fa 02             	cmp    $0x2,%edx
  603cc1:	8d 04 8d 00 00 00 00 	lea    0x0(,%rcx,4),%eax
  603cc8:	0f 86 e2 00 00 00    	jbe    603db0 <s2244+0x110>
  603cce:	31 d2                	xor    %edx,%edx
  603cd0:	31 ff                	xor    %edi,%edi
  603cd2:	66 0f 6f 82 80 12 60 	movdqa 0x601280(%rdx),%xmm0
  603cd9:	00 
  603cda:	83 c7 01             	add    $0x1,%edi
  603cdd:	48 83 c2 10          	add    $0x10,%rdx
  603ce1:	66 0f 6f 8a 70 18 60 	movdqa 0x601870(%rdx),%xmm1
  603ce8:	00 
  603ce9:	66 0f fe c8          	paddd  %xmm0,%xmm1
  603ced:	66 0f fe 82 70 14 60 	paddd  0x601470(%rdx),%xmm0
  603cf4:	00 
  603cf5:	0f 11 8a 74 10 60 00 	movups %xmm1,0x601074(%rdx)
  603cfc:	0f 29 82 70 10 60 00 	movaps %xmm0,0x601070(%rdx)
  603d03:	39 f9                	cmp    %edi,%ecx
  603d05:	77 cb                	ja     603cd2 <s2244+0x32>
  603d07:	39 f0                	cmp    %esi,%eax
  603d09:	0f 84 95 00 00 00    	je     603da4 <s2244+0x104>
  603d0f:	48 63 c8             	movslq %eax,%rcx
  603d12:	44 8d 40 01          	lea    0x1(%rax),%r8d
  603d16:	8b 3c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edi
  603d1d:	44 8b 0c 8d 80 18 60 	mov    0x601880(,%rcx,4),%r9d
  603d24:	00 
  603d25:	49 63 d0             	movslq %r8d,%rdx
  603d28:	41 01 f9             	add    %edi,%r9d
  603d2b:	03 3c 8d 80 14 60 00 	add    0x601480(,%rcx,4),%edi
  603d32:	44 39 c6             	cmp    %r8d,%esi
  603d35:	44 89 0c 95 80 10 60 	mov    %r9d,0x601080(,%rdx,4)
  603d3c:	00 
  603d3d:	89 3c 8d 80 10 60 00 	mov    %edi,0x601080(,%rcx,4)
  603d44:	7e 5e                	jle    603da4 <s2244+0x104>
  603d46:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  603d4d:	44 8b 0c 95 80 18 60 	mov    0x601880(,%rdx,4),%r9d
  603d54:	00 
  603d55:	44 8d 40 02          	lea    0x2(%rax),%r8d
  603d59:	49 63 c8             	movslq %r8d,%rcx
  603d5c:	41 01 f9             	add    %edi,%r9d
  603d5f:	03 3c 95 80 14 60 00 	add    0x601480(,%rdx,4),%edi
  603d66:	44 39 c6             	cmp    %r8d,%esi
  603d69:	44 89 0c 8d 80 10 60 	mov    %r9d,0x601080(,%rcx,4)
  603d70:	00 
  603d71:	89 3c 95 80 10 60 00 	mov    %edi,0x601080(,%rdx,4)
  603d78:	7e 2a                	jle    603da4 <s2244+0x104>
  603d7a:	8b 14 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%edx
  603d81:	8b 34 8d 80 18 60 00 	mov    0x601880(,%rcx,4),%esi
  603d88:	83 c0 03             	add    $0x3,%eax
  603d8b:	48 98                	cltq
  603d8d:	01 d6                	add    %edx,%esi
  603d8f:	03 14 8d 80 14 60 00 	add    0x601480(,%rcx,4),%edx
  603d96:	89 34 85 80 10 60 00 	mov    %esi,0x601080(,%rax,4)
  603d9d:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  603da4:	31 c0                	xor    %eax,%eax
  603da6:	c3                   	ret
  603da7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  603dae:	00 00 
  603db0:	31 c0                	xor    %eax,%eax
  603db2:	e9 58 ff ff ff       	jmp    603d0f <s2244+0x6f>
  603db7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  603dbe:	00 00 

0000000000603dc0 <s251>:
  603dc0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603dc7:	85 c0                	test   %eax,%eax
  603dc9:	7e 45                	jle    603e10 <s251+0x50>
  603dcb:	83 e8 04             	sub    $0x4,%eax
  603dce:	31 d2                	xor    %edx,%edx
  603dd0:	c1 e8 02             	shr    $0x2,%eax
  603dd3:	8d 48 01             	lea    0x1(%rax),%ecx
  603dd6:	31 c0                	xor    %eax,%eax
  603dd8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  603ddf:	00 
  603de0:	66 0f 6f 80 80 14 60 	movdqa 0x601480(%rax),%xmm0
  603de7:	00 
  603de8:	83 c2 01             	add    $0x1,%edx
  603deb:	48 83 c0 10          	add    $0x10,%rax
  603def:	66 0f 38 40 80 70 16 	pmulld 0x601670(%rax),%xmm0
  603df6:	60 00 
  603df8:	66 0f fe 80 70 12 60 	paddd  0x601270(%rax),%xmm0
  603dff:	00 
  603e00:	66 0f 38 40 c0       	pmulld %xmm0,%xmm0
  603e05:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  603e0c:	39 ca                	cmp    %ecx,%edx
  603e0e:	72 d0                	jb     603de0 <s251+0x20>
  603e10:	31 c0                	xor    %eax,%eax
  603e12:	c3                   	ret
  603e13:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  603e1a:	84 00 00 00 00 00 

0000000000603e20 <s1251>:
  603e20:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603e27:	85 c0                	test   %eax,%eax
  603e29:	7e 57                	jle    603e82 <s1251+0x62>
  603e2b:	83 e8 04             	sub    $0x4,%eax
  603e2e:	31 d2                	xor    %edx,%edx
  603e30:	c1 e8 02             	shr    $0x2,%eax
  603e33:	8d 48 01             	lea    0x1(%rax),%ecx
  603e36:	31 c0                	xor    %eax,%eax
  603e38:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  603e3f:	00 
  603e40:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  603e47:	00 
  603e48:	83 c2 01             	add    $0x1,%edx
  603e4b:	48 83 c0 10          	add    $0x10,%rax
  603e4f:	66 0f 6f 88 70 10 60 	movdqa 0x601070(%rax),%xmm1
  603e56:	00 
  603e57:	66 0f fe 80 70 14 60 	paddd  0x601470(%rax),%xmm0
  603e5e:	00 
  603e5f:	66 0f 38 40 80 70 18 	pmulld 0x601870(%rax),%xmm0
  603e66:	60 00 
  603e68:	66 0f fe 88 70 16 60 	paddd  0x601670(%rax),%xmm1
  603e6f:	00 
  603e70:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  603e77:	0f 29 88 70 12 60 00 	movaps %xmm1,0x601270(%rax)
  603e7e:	39 ca                	cmp    %ecx,%edx
  603e80:	72 be                	jb     603e40 <s1251+0x20>
  603e82:	31 c0                	xor    %eax,%eax
  603e84:	c3                   	ret
  603e85:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  603e8c:	00 00 00 00 

0000000000603e90 <s3251>:
  603e90:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603e97:	53                   	push   %rbx
  603e98:	8d 78 ff             	lea    -0x1(%rax),%edi
  603e9b:	85 ff                	test   %edi,%edi
  603e9d:	0f 8e fb 02 00 00    	jle    60419e <s3251+0x30e>
  603ea3:	8d 50 fb             	lea    -0x5(%rax),%edx
  603ea6:	44 8d 40 fe          	lea    -0x2(%rax),%r8d
  603eaa:	c1 ea 02             	shr    $0x2,%edx
  603ead:	83 c2 01             	add    $0x1,%edx
  603eb0:	41 83 f8 02          	cmp    $0x2,%r8d
  603eb4:	8d 0c 95 00 00 00 00 	lea    0x0(,%rdx,4),%ecx
  603ebb:	0f 86 e7 02 00 00    	jbe    6041a8 <s3251+0x318>
  603ec1:	31 f6                	xor    %esi,%esi
  603ec3:	45 31 c9             	xor    %r9d,%r9d
  603ec6:	66 0f 6f 8e 80 14 60 	movdqa 0x601480(%rsi),%xmm1
  603ecd:	00 
  603ece:	41 83 c1 01          	add    $0x1,%r9d
  603ed2:	48 83 c6 10          	add    $0x10,%rsi
  603ed6:	66 0f 6f 86 70 12 60 	movdqa 0x601270(%rsi),%xmm0
  603edd:	00 
  603ede:	66 0f fe c1          	paddd  %xmm1,%xmm0
  603ee2:	0f 11 86 74 10 60 00 	movups %xmm0,0x601074(%rsi)
  603ee9:	66 0f 6f 86 70 18 60 	movdqa 0x601870(%rsi),%xmm0
  603ef0:	00 
  603ef1:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  603ef6:	66 0f 38 40 86 70 10 	pmulld 0x601070(%rsi),%xmm0
  603efd:	60 00 
  603eff:	0f 29 8e 70 12 60 00 	movaps %xmm1,0x601270(%rsi)
  603f06:	0f 29 86 70 16 60 00 	movaps %xmm0,0x601670(%rsi)
  603f0d:	44 39 ca             	cmp    %r9d,%edx
  603f10:	77 b4                	ja     603ec6 <s3251+0x36>
  603f12:	39 f9                	cmp    %edi,%ecx
  603f14:	0f 84 84 02 00 00    	je     60419e <s3251+0x30e>
  603f1a:	8d 71 01             	lea    0x1(%rcx),%esi
  603f1d:	48 63 d1             	movslq %ecx,%rdx
  603f20:	41 39 f0             	cmp    %esi,%r8d
  603f23:	41 0f 9f c2          	setg   %r10b
  603f27:	39 f0                	cmp    %esi,%eax
  603f29:	41 0f 9f c1          	setg   %r9b
  603f2d:	45 84 ca             	test   %r9b,%r10b
  603f30:	0f 84 7a 02 00 00    	je     6041b0 <s3251+0x320>
  603f36:	3d 02 00 00 80       	cmp    $0x80000002,%eax
  603f3b:	0f 8c 6f 02 00 00    	jl     6041b0 <s3251+0x320>
  603f41:	8b 1c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%ebx
  603f48:	44 8b 0c 95 80 14 60 	mov    0x601480(,%rdx,4),%r9d
  603f4f:	00 
  603f50:	48 63 f6             	movslq %esi,%rsi
  603f53:	8b 04 95 80 18 60 00 	mov    0x601880(,%rdx,4),%eax
  603f5a:	44 8b 14 95 80 10 60 	mov    0x601080(,%rdx,4),%r10d
  603f61:	00 
  603f62:	44 01 cb             	add    %r9d,%ebx
  603f65:	44 0f af c8          	imul   %eax,%r9d
  603f69:	89 1c b5 80 10 60 00 	mov    %ebx,0x601080(,%rsi,4)
  603f70:	41 0f af c2          	imul   %r10d,%eax
  603f74:	44 8b 14 b5 80 14 60 	mov    0x601480(,%rsi,4),%r10d
  603f7b:	00 
  603f7c:	44 89 0c 95 80 12 60 	mov    %r9d,0x601280(,%rdx,4)
  603f83:	00 
  603f84:	44 8b 0c b5 80 18 60 	mov    0x601880(,%rsi,4),%r9d
  603f8b:	00 
  603f8c:	44 8b 1c b5 80 12 60 	mov    0x601280(,%rsi,4),%r11d
  603f93:	00 
  603f94:	89 04 95 80 16 60 00 	mov    %eax,0x601680(,%rdx,4)
  603f9b:	8d 51 02             	lea    0x2(%rcx),%edx
  603f9e:	48 63 c2             	movslq %edx,%rax
  603fa1:	45 01 d3             	add    %r10d,%r11d
  603fa4:	45 0f af d1          	imul   %r9d,%r10d
  603fa8:	44 89 1c 85 80 10 60 	mov    %r11d,0x601080(,%rax,4)
  603faf:	00 
  603fb0:	44 0f af cb          	imul   %ebx,%r9d
  603fb4:	44 89 14 b5 80 12 60 	mov    %r10d,0x601280(,%rsi,4)
  603fbb:	00 
  603fbc:	44 89 0c b5 80 16 60 	mov    %r9d,0x601680(,%rsi,4)
  603fc3:	00 
  603fc4:	8d 71 03             	lea    0x3(%rcx),%esi
  603fc7:	41 39 f0             	cmp    %esi,%r8d
  603fca:	0f 8e fc 00 00 00    	jle    6040cc <s3251+0x23c>
  603fd0:	8b 1c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ebx
  603fd7:	44 8b 0c 85 80 14 60 	mov    0x601480(,%rax,4),%r9d
  603fde:	00 
  603fdf:	48 63 f6             	movslq %esi,%rsi
  603fe2:	8b 14 85 80 18 60 00 	mov    0x601880(,%rax,4),%edx
  603fe9:	44 8b 14 b5 80 18 60 	mov    0x601880(,%rsi,4),%r10d
  603ff0:	00 
  603ff1:	44 01 cb             	add    %r9d,%ebx
  603ff4:	44 0f af ca          	imul   %edx,%r9d
  603ff8:	89 1c b5 80 10 60 00 	mov    %ebx,0x601080(,%rsi,4)
  603fff:	41 0f af d3          	imul   %r11d,%edx
  604003:	44 8b 1c b5 80 14 60 	mov    0x601480(,%rsi,4),%r11d
  60400a:	00 
  60400b:	44 89 0c 85 80 12 60 	mov    %r9d,0x601280(,%rax,4)
  604012:	00 
  604013:	44 8b 0c b5 80 12 60 	mov    0x601280(,%rsi,4),%r9d
  60401a:	00 
  60401b:	89 14 85 80 16 60 00 	mov    %edx,0x601680(,%rax,4)
  604022:	8d 51 04             	lea    0x4(%rcx),%edx
  604025:	45 01 d9             	add    %r11d,%r9d
  604028:	48 63 c2             	movslq %edx,%rax
  60402b:	45 0f af da          	imul   %r10d,%r11d
  60402f:	44 89 0c 85 80 10 60 	mov    %r9d,0x601080(,%rax,4)
  604036:	00 
  604037:	44 0f af d3          	imul   %ebx,%r10d
  60403b:	44 89 1c b5 80 12 60 	mov    %r11d,0x601280(,%rsi,4)
  604042:	00 
  604043:	44 89 14 b5 80 16 60 	mov    %r10d,0x601680(,%rsi,4)
  60404a:	00 
  60404b:	8d 71 05             	lea    0x5(%rcx),%esi
  60404e:	41 39 f0             	cmp    %esi,%r8d
  604051:	7e 79                	jle    6040cc <s3251+0x23c>
  604053:	44 8b 14 85 80 12 60 	mov    0x601280(,%rax,4),%r10d
  60405a:	00 
  60405b:	44 8b 04 85 80 18 60 	mov    0x601880(,%rax,4),%r8d
  604062:	00 
  604063:	48 63 f6             	movslq %esi,%rsi
  604066:	8b 14 85 80 14 60 00 	mov    0x601480(,%rax,4),%edx
  60406d:	45 0f af c8          	imul   %r8d,%r9d
  604071:	41 01 d2             	add    %edx,%r10d
  604074:	44 89 14 b5 80 10 60 	mov    %r10d,0x601080(,%rsi,4)
  60407b:	00 
  60407c:	41 0f af d0          	imul   %r8d,%edx
  604080:	44 8b 04 b5 80 14 60 	mov    0x601480(,%rsi,4),%r8d
  604087:	00 
  604088:	44 89 0c 85 80 16 60 	mov    %r9d,0x601680(,%rax,4)
  60408f:	00 
  604090:	89 14 85 80 12 60 00 	mov    %edx,0x601280(,%rax,4)
  604097:	8d 51 06             	lea    0x6(%rcx),%edx
  60409a:	8b 0c b5 80 12 60 00 	mov    0x601280(,%rsi,4),%ecx
  6040a1:	48 63 c2             	movslq %edx,%rax
  6040a4:	44 01 c1             	add    %r8d,%ecx
  6040a7:	89 0c 85 80 10 60 00 	mov    %ecx,0x601080(,%rax,4)
  6040ae:	8b 0c b5 80 18 60 00 	mov    0x601880(,%rsi,4),%ecx
  6040b5:	44 0f af c1          	imul   %ecx,%r8d
  6040b9:	41 0f af ca          	imul   %r10d,%ecx
  6040bd:	44 89 04 b5 80 12 60 	mov    %r8d,0x601280(,%rsi,4)
  6040c4:	00 
  6040c5:	89 0c b5 80 16 60 00 	mov    %ecx,0x601680(,%rsi,4)
  6040cc:	8b 34 85 80 14 60 00 	mov    0x601480(,%rax,4),%esi
  6040d3:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  6040da:	44 8d 42 01          	lea    0x1(%rdx),%r8d
  6040de:	4d 63 c8             	movslq %r8d,%r9
  6040e1:	01 f1                	add    %esi,%ecx
  6040e3:	42 89 0c 8d 80 10 60 	mov    %ecx,0x601080(,%r9,4)
  6040ea:	00 
  6040eb:	8b 0c 85 80 18 60 00 	mov    0x601880(,%rax,4),%ecx
  6040f2:	0f af f1             	imul   %ecx,%esi
  6040f5:	0f af 0c 85 80 10 60 	imul   0x601080(,%rax,4),%ecx
  6040fc:	00 
  6040fd:	44 39 c7             	cmp    %r8d,%edi
  604100:	89 34 85 80 12 60 00 	mov    %esi,0x601280(,%rax,4)
  604107:	89 0c 85 80 16 60 00 	mov    %ecx,0x601680(,%rax,4)
  60410e:	0f 8e 8a 00 00 00    	jle    60419e <s3251+0x30e>
  604114:	42 8b 0c 8d 80 14 60 	mov    0x601480(,%r9,4),%ecx
  60411b:	00 
  60411c:	42 8b 04 8d 80 12 60 	mov    0x601280(,%r9,4),%eax
  604123:	00 
  604124:	8d 72 02             	lea    0x2(%rdx),%esi
  604127:	4c 63 c6             	movslq %esi,%r8
  60412a:	01 c8                	add    %ecx,%eax
  60412c:	42 89 04 85 80 10 60 	mov    %eax,0x601080(,%r8,4)
  604133:	00 
  604134:	42 8b 04 8d 80 18 60 	mov    0x601880(,%r9,4),%eax
  60413b:	00 
  60413c:	0f af c8             	imul   %eax,%ecx
  60413f:	42 0f af 04 8d 80 10 	imul   0x601080(,%r9,4),%eax
  604146:	60 00 
  604148:	39 f7                	cmp    %esi,%edi
  60414a:	42 89 0c 8d 80 12 60 	mov    %ecx,0x601280(,%r9,4)
  604151:	00 
  604152:	42 89 04 8d 80 16 60 	mov    %eax,0x601680(,%r9,4)
  604159:	00 
  60415a:	7e 42                	jle    60419e <s3251+0x30e>
  60415c:	42 8b 0c 85 80 14 60 	mov    0x601480(,%r8,4),%ecx
  604163:	00 
  604164:	8d 42 03             	lea    0x3(%rdx),%eax
  604167:	42 8b 14 85 80 12 60 	mov    0x601280(,%r8,4),%edx
  60416e:	00 
  60416f:	48 98                	cltq
  604171:	01 ca                	add    %ecx,%edx
  604173:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  60417a:	42 8b 04 85 80 18 60 	mov    0x601880(,%r8,4),%eax
  604181:	00 
  604182:	0f af c8             	imul   %eax,%ecx
  604185:	42 0f af 04 85 80 10 	imul   0x601080(,%r8,4),%eax
  60418c:	60 00 
  60418e:	42 89 0c 85 80 12 60 	mov    %ecx,0x601280(,%r8,4)
  604195:	00 
  604196:	42 89 04 85 80 16 60 	mov    %eax,0x601680(,%r8,4)
  60419d:	00 
  60419e:	31 c0                	xor    %eax,%eax
  6041a0:	5b                   	pop    %rbx
  6041a1:	c3                   	ret
  6041a2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6041a8:	31 c9                	xor    %ecx,%ecx
  6041aa:	e9 6b fd ff ff       	jmp    603f1a <s3251+0x8a>
  6041af:	90                   	nop
  6041b0:	48 63 c1             	movslq %ecx,%rax
  6041b3:	48 89 c2             	mov    %rax,%rdx
  6041b6:	e9 11 ff ff ff       	jmp    6040cc <s3251+0x23c>
  6041bb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

00000000006041c0 <s1281>:
  6041c0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6041c7:	85 c0                	test   %eax,%eax
  6041c9:	7e 68                	jle    604233 <s1281+0x73>
  6041cb:	83 e8 04             	sub    $0x4,%eax
  6041ce:	66 0f 76 d2          	pcmpeqd %xmm2,%xmm2
  6041d2:	c1 e8 02             	shr    $0x2,%eax
  6041d5:	31 d2                	xor    %edx,%edx
  6041d7:	8d 48 01             	lea    0x1(%rax),%ecx
  6041da:	31 c0                	xor    %eax,%eax
  6041dc:	0f 1f 40 00          	nopl   0x0(%rax)
  6041e0:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  6041e7:	00 
  6041e8:	83 c2 01             	add    $0x1,%edx
  6041eb:	48 83 c0 10          	add    $0x10,%rax
  6041ef:	66 0f 6f 88 70 14 60 	movdqa 0x601470(%rax),%xmm1
  6041f6:	00 
  6041f7:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  6041fc:	66 0f 6f 80 70 10 60 	movdqa 0x601070(%rax),%xmm0
  604203:	00 
  604204:	66 0f 38 40 80 70 16 	pmulld 0x601670(%rax),%xmm0
  60420b:	60 00 
  60420d:	66 0f fe c1          	paddd  %xmm1,%xmm0
  604211:	66 0f fe 80 70 18 60 	paddd  0x601870(%rax),%xmm0
  604218:	00 
  604219:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  60421d:	0f 29 80 70 12 60 00 	movaps %xmm0,0x601270(%rax)
  604224:	66 0f fe ca          	paddd  %xmm2,%xmm1
  604228:	0f 29 88 70 10 60 00 	movaps %xmm1,0x601070(%rax)
  60422f:	39 ca                	cmp    %ecx,%edx
  604231:	72 ad                	jb     6041e0 <s1281+0x20>
  604233:	31 c0                	xor    %eax,%eax
  604235:	c3                   	ret
  604236:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  60423d:	00 00 00 

0000000000604240 <s315>:
  604240:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604247:	8b 15 33 ce ff ff    	mov    -0x31cd(%rip),%edx        # 601080 <a>
  60424d:	85 c0                	test   %eax,%eax
  60424f:	7e 2f                	jle    604280 <s315+0x40>
  604251:	44 8d 40 ff          	lea    -0x1(%rax),%r8d
  604255:	31 f6                	xor    %esi,%esi
  604257:	31 c0                	xor    %eax,%eax
  604259:	49 83 c0 01          	add    $0x1,%r8
  60425d:	0f 1f 00             	nopl   (%rax)
  604260:	8b 0c 85 80 10 60 00 	mov    0x601080(,%rax,4),%ecx
  604267:	89 d7                	mov    %edx,%edi
  604269:	39 d1                	cmp    %edx,%ecx
  60426b:	0f 4d f9             	cmovge %ecx,%edi
  60426e:	0f 4f f0             	cmovg  %eax,%esi
  604271:	48 83 c0 01          	add    $0x1,%rax
  604275:	4c 39 c0             	cmp    %r8,%rax
  604278:	89 fa                	mov    %edi,%edx
  60427a:	75 e4                	jne    604260 <s315+0x20>
  60427c:	8d 04 37             	lea    (%rdi,%rsi,1),%eax
  60427f:	c3                   	ret
  604280:	89 d7                	mov    %edx,%edi
  604282:	31 f6                	xor    %esi,%esi
  604284:	eb f6                	jmp    60427c <s315+0x3c>
  604286:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  60428d:	00 00 00 

0000000000604290 <s318>:
  604290:	8b 05 ea cd ff ff    	mov    -0x3216(%rip),%eax        # 601080 <a>
  604296:	8b 35 e4 cd ff ff    	mov    -0x321c(%rip),%esi        # 601080 <a>
  60429c:	c1 f8 1f             	sar    $0x1f,%eax
  60429f:	31 c6                	xor    %eax,%esi
  6042a1:	29 c6                	sub    %eax,%esi
  6042a3:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6042aa:	85 c0                	test   %eax,%eax
  6042ac:	7e 3e                	jle    6042ec <s318+0x5c>
  6042ae:	44 8d 40 ff          	lea    -0x1(%rax),%r8d
  6042b2:	31 ff                	xor    %edi,%edi
  6042b4:	31 c0                	xor    %eax,%eax
  6042b6:	49 83 c0 01          	add    $0x1,%r8
  6042ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6042c0:	8b 0c 85 84 10 60 00 	mov    0x601084(,%rax,4),%ecx
  6042c7:	8b 14 85 84 10 60 00 	mov    0x601084(,%rax,4),%edx
  6042ce:	c1 f9 1f             	sar    $0x1f,%ecx
  6042d1:	31 ca                	xor    %ecx,%edx
  6042d3:	29 ca                	sub    %ecx,%edx
  6042d5:	39 f2                	cmp    %esi,%edx
  6042d7:	0f 4f f8             	cmovg  %eax,%edi
  6042da:	39 d6                	cmp    %edx,%esi
  6042dc:	0f 4c f2             	cmovl  %edx,%esi
  6042df:	48 83 c0 01          	add    $0x1,%rax
  6042e3:	4c 39 c0             	cmp    %r8,%rax
  6042e6:	75 d8                	jne    6042c0 <s318+0x30>
  6042e8:	8d 04 3e             	lea    (%rsi,%rdi,1),%eax
  6042eb:	c3                   	ret
  6042ec:	31 ff                	xor    %edi,%edi
  6042ee:	eb f8                	jmp    6042e8 <s318+0x58>

00000000006042f0 <s351>:
  6042f0:	c1 e7 03             	shl    $0x3,%edi
  6042f3:	8b 0d 87 d1 ff ff    	mov    -0x2e79(%rip),%ecx        # 601480 <c>
  6042f9:	8d 77 fb             	lea    -0x5(%rdi),%esi
  6042fc:	85 f6                	test   %esi,%esi
  6042fe:	0f 8e 25 02 00 00    	jle    604529 <s351+0x239>
  604304:	83 ef 06             	sub    $0x6,%edi
  604307:	ba cd cc cc cc       	mov    $0xcccccccd,%edx
  60430c:	89 f8                	mov    %edi,%eax
  60430e:	f7 e2                	mul    %edx
  604310:	c1 ea 02             	shr    $0x2,%edx
  604313:	44 8d 52 01          	lea    0x1(%rdx),%r10d
  604317:	83 ea 03             	sub    $0x3,%edx
  60431a:	c1 ea 02             	shr    $0x2,%edx
  60431d:	83 c2 01             	add    $0x1,%edx
  604320:	83 ff 0e             	cmp    $0xe,%edi
  604323:	44 8d 04 95 00 00 00 	lea    0x0(,%rdx,4),%r8d
  60432a:	00 
  60432b:	0f 86 ff 01 00 00    	jbe    604530 <s351+0x240>
  604331:	89 4c 24 f4          	mov    %ecx,-0xc(%rsp)
  604335:	b8 80 10 60 00       	mov    $0x601080,%eax
  60433a:	bf 80 12 60 00       	mov    $0x601280,%edi
  60433f:	66 0f 6e 74 24 f4    	movd   -0xc(%rsp),%xmm6
  604345:	45 31 c9             	xor    %r9d,%r9d
  604348:	66 0f 70 c6 00       	pshufd $0x0,%xmm6,%xmm0
  60434d:	66 0f 6f 67 10       	movdqa 0x10(%rdi),%xmm4
  604352:	41 83 c1 01          	add    $0x1,%r9d
  604356:	48 83 c0 50          	add    $0x50,%rax
  60435a:	48 83 c7 50          	add    $0x50,%rdi
  60435e:	66 0f 6f 5f d0       	movdqa -0x30(%rdi),%xmm3
  604363:	66 0f 38 40 e0       	pmulld %xmm0,%xmm4
  604368:	66 0f fe 60 c0       	paddd  -0x40(%rax),%xmm4
  60436d:	66 0f 6f 57 e0       	movdqa -0x20(%rdi),%xmm2
  604372:	66 0f 38 40 d8       	pmulld %xmm0,%xmm3
  604377:	66 0f fe 58 d0       	paddd  -0x30(%rax),%xmm3
  60437c:	66 0f 6f 4f f0       	movdqa -0x10(%rdi),%xmm1
  604381:	66 0f 38 40 d0       	pmulld %xmm0,%xmm2
  604386:	66 0f fe 50 e0       	paddd  -0x20(%rax),%xmm2
  60438b:	66 0f 6f 6f b0       	movdqa -0x50(%rdi),%xmm5
  604390:	66 0f 38 40 c8       	pmulld %xmm0,%xmm1
  604395:	66 0f fe 48 f0       	paddd  -0x10(%rax),%xmm1
  60439a:	0f 29 60 c0          	movaps %xmm4,-0x40(%rax)
  60439e:	66 0f 38 40 e8       	pmulld %xmm0,%xmm5
  6043a3:	66 0f fe 68 b0       	paddd  -0x50(%rax),%xmm5
  6043a8:	0f 29 58 d0          	movaps %xmm3,-0x30(%rax)
  6043ac:	0f 29 68 b0          	movaps %xmm5,-0x50(%rax)
  6043b0:	0f 29 50 e0          	movaps %xmm2,-0x20(%rax)
  6043b4:	0f 29 48 f0          	movaps %xmm1,-0x10(%rax)
  6043b8:	44 39 ca             	cmp    %r9d,%edx
  6043bb:	77 90                	ja     60434d <s351+0x5d>
  6043bd:	45 39 d0             	cmp    %r10d,%r8d
  6043c0:	43 8d 04 80          	lea    (%r8,%r8,4),%eax
  6043c4:	0f 84 5f 01 00 00    	je     604529 <s351+0x239>
  6043ca:	48 63 d0             	movslq %eax,%rdx
  6043cd:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  6043d4:	0f af f9             	imul   %ecx,%edi
  6043d7:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  6043de:	8d 50 01             	lea    0x1(%rax),%edx
  6043e1:	48 63 d2             	movslq %edx,%rdx
  6043e4:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  6043eb:	0f af f9             	imul   %ecx,%edi
  6043ee:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  6043f5:	8d 50 02             	lea    0x2(%rax),%edx
  6043f8:	48 63 d2             	movslq %edx,%rdx
  6043fb:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  604402:	0f af f9             	imul   %ecx,%edi
  604405:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  60440c:	8d 50 03             	lea    0x3(%rax),%edx
  60440f:	48 63 d2             	movslq %edx,%rdx
  604412:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  604419:	0f af f9             	imul   %ecx,%edi
  60441c:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  604423:	8d 50 04             	lea    0x4(%rax),%edx
  604426:	48 63 d2             	movslq %edx,%rdx
  604429:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  604430:	0f af f9             	imul   %ecx,%edi
  604433:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  60443a:	8d 50 05             	lea    0x5(%rax),%edx
  60443d:	39 f2                	cmp    %esi,%edx
  60443f:	0f 8d e4 00 00 00    	jge    604529 <s351+0x239>
  604445:	48 63 d2             	movslq %edx,%rdx
  604448:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  60444f:	0f af f9             	imul   %ecx,%edi
  604452:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  604459:	8d 50 06             	lea    0x6(%rax),%edx
  60445c:	48 63 d2             	movslq %edx,%rdx
  60445f:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  604466:	0f af f9             	imul   %ecx,%edi
  604469:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  604470:	8d 50 07             	lea    0x7(%rax),%edx
  604473:	48 63 d2             	movslq %edx,%rdx
  604476:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  60447d:	0f af f9             	imul   %ecx,%edi
  604480:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  604487:	8d 50 08             	lea    0x8(%rax),%edx
  60448a:	48 63 d2             	movslq %edx,%rdx
  60448d:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  604494:	0f af f9             	imul   %ecx,%edi
  604497:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  60449e:	8d 50 09             	lea    0x9(%rax),%edx
  6044a1:	48 63 d2             	movslq %edx,%rdx
  6044a4:	8b 3c 95 80 12 60 00 	mov    0x601280(,%rdx,4),%edi
  6044ab:	0f af f9             	imul   %ecx,%edi
  6044ae:	01 3c 95 80 10 60 00 	add    %edi,0x601080(,%rdx,4)
  6044b5:	8d 50 0a             	lea    0xa(%rax),%edx
  6044b8:	39 d6                	cmp    %edx,%esi
  6044ba:	7e 6d                	jle    604529 <s351+0x239>
  6044bc:	48 63 d2             	movslq %edx,%rdx
  6044bf:	8b 34 95 80 12 60 00 	mov    0x601280(,%rdx,4),%esi
  6044c6:	0f af f1             	imul   %ecx,%esi
  6044c9:	01 34 95 80 10 60 00 	add    %esi,0x601080(,%rdx,4)
  6044d0:	8d 50 0b             	lea    0xb(%rax),%edx
  6044d3:	48 63 d2             	movslq %edx,%rdx
  6044d6:	8b 34 95 80 12 60 00 	mov    0x601280(,%rdx,4),%esi
  6044dd:	0f af f1             	imul   %ecx,%esi
  6044e0:	01 34 95 80 10 60 00 	add    %esi,0x601080(,%rdx,4)
  6044e7:	8d 50 0c             	lea    0xc(%rax),%edx
  6044ea:	48 63 d2             	movslq %edx,%rdx
  6044ed:	8b 34 95 80 12 60 00 	mov    0x601280(,%rdx,4),%esi
  6044f4:	0f af f1             	imul   %ecx,%esi
  6044f7:	01 34 95 80 10 60 00 	add    %esi,0x601080(,%rdx,4)
  6044fe:	8d 50 0d             	lea    0xd(%rax),%edx
  604501:	83 c0 0e             	add    $0xe,%eax
  604504:	48 63 d2             	movslq %edx,%rdx
  604507:	48 98                	cltq
  604509:	8b 34 95 80 12 60 00 	mov    0x601280(,%rdx,4),%esi
  604510:	0f af f1             	imul   %ecx,%esi
  604513:	01 34 95 80 10 60 00 	add    %esi,0x601080(,%rdx,4)
  60451a:	0f af 0c 85 80 12 60 	imul   0x601280(,%rax,4),%ecx
  604521:	00 
  604522:	01 0c 85 80 10 60 00 	add    %ecx,0x601080(,%rax,4)
  604529:	31 c0                	xor    %eax,%eax
  60452b:	c3                   	ret
  60452c:	0f 1f 40 00          	nopl   0x0(%rax)
  604530:	31 c0                	xor    %eax,%eax
  604532:	e9 93 fe ff ff       	jmp    6043ca <s351+0xda>
  604537:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  60453e:	00 00 

0000000000604540 <s1351>:
  604540:	c1 e7 03             	shl    $0x3,%edi
  604543:	85 ff                	test   %edi,%edi
  604545:	7e 2f                	jle    604576 <s1351+0x36>
  604547:	83 ef 04             	sub    $0x4,%edi
  60454a:	31 c0                	xor    %eax,%eax
  60454c:	31 d2                	xor    %edx,%edx
  60454e:	c1 ef 02             	shr    $0x2,%edi
  604551:	83 c7 01             	add    $0x1,%edi
  604554:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  60455b:	00 
  60455c:	83 c2 01             	add    $0x1,%edx
  60455f:	48 83 c0 10          	add    $0x10,%rax
  604563:	66 0f fe 80 70 14 60 	paddd  0x601470(%rax),%xmm0
  60456a:	00 
  60456b:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  604572:	39 d7                	cmp    %edx,%edi
  604574:	77 de                	ja     604554 <s1351+0x14>
  604576:	31 c0                	xor    %eax,%eax
  604578:	c3                   	ret
  604579:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000604580 <s452>:
  604580:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604587:	85 c0                	test   %eax,%eax
  604589:	7e 5e                	jle    6045e9 <s452+0x69>
  60458b:	83 e8 04             	sub    $0x4,%eax
  60458e:	66 0f 6f 15 fa d4 ff 	movdqa -0x2b06(%rip),%xmm2        # 601a90 <e+0x210>
  604595:	ff 
  604596:	c1 e8 02             	shr    $0x2,%eax
  604599:	31 d2                	xor    %edx,%edx
  60459b:	66 0f 6f 2d fd d4 ff 	movdqa -0x2b03(%rip),%xmm5        # 601aa0 <e+0x220>
  6045a2:	ff 
  6045a3:	8d 48 01             	lea    0x1(%rax),%ecx
  6045a6:	31 c0                	xor    %eax,%eax
  6045a8:	66 0f 6f 25 d0 d4 ff 	movdqa -0x2b30(%rip),%xmm4        # 601a80 <e+0x200>
  6045af:	ff 
  6045b0:	66 0f 6f ca          	movdqa %xmm2,%xmm1
  6045b4:	0f 5b 80 80 14 60 00 	cvtdq2ps 0x601480(%rax),%xmm0
  6045bb:	0f 5b 98 80 12 60 00 	cvtdq2ps 0x601280(%rax),%xmm3
  6045c2:	83 c2 01             	add    $0x1,%edx
  6045c5:	48 83 c0 10          	add    $0x10,%rax
  6045c9:	66 0f fe d5          	paddd  %xmm5,%xmm2
  6045cd:	66 0f fe cc          	paddd  %xmm4,%xmm1
  6045d1:	0f 5b c9             	cvtdq2ps %xmm1,%xmm1
  6045d4:	0f 59 c1             	mulps  %xmm1,%xmm0
  6045d7:	0f 58 c3             	addps  %xmm3,%xmm0
  6045da:	f3 0f 5b c0          	cvttps2dq %xmm0,%xmm0
  6045de:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  6045e5:	39 ca                	cmp    %ecx,%edx
  6045e7:	72 c7                	jb     6045b0 <s452+0x30>
  6045e9:	31 c0                	xor    %eax,%eax
  6045eb:	c3                   	ret
  6045ec:	0f 1f 40 00          	nopl   0x0(%rax)

00000000006045f0 <vif>:
  6045f0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6045f7:	85 c0                	test   %eax,%eax
  6045f9:	7e 2e                	jle    604629 <vif+0x39>
  6045fb:	83 e8 01             	sub    $0x1,%eax
  6045fe:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  604605:	00 
  604606:	31 c0                	xor    %eax,%eax
  604608:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60460f:	00 
  604610:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  604616:	85 d2                	test   %edx,%edx
  604618:	7e 06                	jle    604620 <vif+0x30>
  60461a:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  604620:	48 83 c0 04          	add    $0x4,%rax
  604624:	48 39 c8             	cmp    %rcx,%rax
  604627:	75 e7                	jne    604610 <vif+0x20>
  604629:	31 c0                	xor    %eax,%eax
  60462b:	c3                   	ret
  60462c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000604630 <vpv>:
  604630:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604637:	85 c0                	test   %eax,%eax
  604639:	7e 37                	jle    604672 <vpv+0x42>
  60463b:	83 e8 04             	sub    $0x4,%eax
  60463e:	31 d2                	xor    %edx,%edx
  604640:	c1 e8 02             	shr    $0x2,%eax
  604643:	8d 48 01             	lea    0x1(%rax),%ecx
  604646:	31 c0                	xor    %eax,%eax
  604648:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60464f:	00 
  604650:	66 0f 6f 80 80 10 60 	movdqa 0x601080(%rax),%xmm0
  604657:	00 
  604658:	83 c2 01             	add    $0x1,%edx
  60465b:	48 83 c0 10          	add    $0x10,%rax
  60465f:	66 0f fe 80 70 12 60 	paddd  0x601270(%rax),%xmm0
  604666:	00 
  604667:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  60466e:	39 d1                	cmp    %edx,%ecx
  604670:	77 de                	ja     604650 <vpv+0x20>
  604672:	31 c0                	xor    %eax,%eax
  604674:	c3                   	ret
  604675:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  60467c:	00 00 00 00 

0000000000604680 <vtv>:
  604680:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604687:	85 c0                	test   %eax,%eax
  604689:	7e 38                	jle    6046c3 <vtv+0x43>
  60468b:	83 e8 04             	sub    $0x4,%eax
  60468e:	31 d2                	xor    %edx,%edx
  604690:	c1 e8 02             	shr    $0x2,%eax
  604693:	8d 48 01             	lea    0x1(%rax),%ecx
  604696:	31 c0                	xor    %eax,%eax
  604698:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60469f:	00 
  6046a0:	66 0f 6f 80 80 10 60 	movdqa 0x601080(%rax),%xmm0
  6046a7:	00 
  6046a8:	83 c2 01             	add    $0x1,%edx
  6046ab:	48 83 c0 10          	add    $0x10,%rax
  6046af:	66 0f 38 40 80 70 12 	pmulld 0x601270(%rax),%xmm0
  6046b6:	60 00 
  6046b8:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  6046bf:	39 d1                	cmp    %edx,%ecx
  6046c1:	77 dd                	ja     6046a0 <vtv+0x20>
  6046c3:	31 c0                	xor    %eax,%eax
  6046c5:	c3                   	ret
  6046c6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  6046cd:	00 00 00 

00000000006046d0 <vpvtv>:
  6046d0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6046d7:	85 c0                	test   %eax,%eax
  6046d9:	7e 40                	jle    60471b <vpvtv+0x4b>
  6046db:	83 e8 04             	sub    $0x4,%eax
  6046de:	31 d2                	xor    %edx,%edx
  6046e0:	c1 e8 02             	shr    $0x2,%eax
  6046e3:	8d 48 01             	lea    0x1(%rax),%ecx
  6046e6:	31 c0                	xor    %eax,%eax
  6046e8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  6046ef:	00 
  6046f0:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  6046f7:	00 
  6046f8:	83 c2 01             	add    $0x1,%edx
  6046fb:	48 83 c0 10          	add    $0x10,%rax
  6046ff:	66 0f 38 40 80 70 14 	pmulld 0x601470(%rax),%xmm0
  604706:	60 00 
  604708:	66 0f fe 80 70 10 60 	paddd  0x601070(%rax),%xmm0
  60470f:	00 
  604710:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  604717:	39 ca                	cmp    %ecx,%edx
  604719:	72 d5                	jb     6046f0 <vpvtv+0x20>
  60471b:	31 c0                	xor    %eax,%eax
  60471d:	c3                   	ret
  60471e:	66 90                	xchg   %ax,%ax

0000000000604720 <vpvts>:
  604720:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604727:	85 c0                	test   %eax,%eax
  604729:	7e 4c                	jle    604777 <vpvts+0x57>
  60472b:	89 74 24 f4          	mov    %esi,-0xc(%rsp)
  60472f:	83 e8 04             	sub    $0x4,%eax
  604732:	31 d2                	xor    %edx,%edx
  604734:	66 0f 6e 54 24 f4    	movd   -0xc(%rsp),%xmm2
  60473a:	c1 e8 02             	shr    $0x2,%eax
  60473d:	8d 48 01             	lea    0x1(%rax),%ecx
  604740:	31 c0                	xor    %eax,%eax
  604742:	66 0f 70 ca 00       	pshufd $0x0,%xmm2,%xmm1
  604747:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  60474e:	00 00 
  604750:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  604757:	00 
  604758:	83 c2 01             	add    $0x1,%edx
  60475b:	48 83 c0 10          	add    $0x10,%rax
  60475f:	66 0f 38 40 c1       	pmulld %xmm1,%xmm0
  604764:	66 0f fe 80 70 10 60 	paddd  0x601070(%rax),%xmm0
  60476b:	00 
  60476c:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  604773:	39 d1                	cmp    %edx,%ecx
  604775:	77 d9                	ja     604750 <vpvts+0x30>
  604777:	31 c0                	xor    %eax,%eax
  604779:	c3                   	ret
  60477a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000604780 <vpvpv>:
  604780:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604787:	85 c0                	test   %eax,%eax
  604789:	7e 3f                	jle    6047ca <vpvpv+0x4a>
  60478b:	83 e8 04             	sub    $0x4,%eax
  60478e:	31 d2                	xor    %edx,%edx
  604790:	c1 e8 02             	shr    $0x2,%eax
  604793:	8d 48 01             	lea    0x1(%rax),%ecx
  604796:	31 c0                	xor    %eax,%eax
  604798:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  60479f:	00 
  6047a0:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  6047a7:	00 
  6047a8:	83 c2 01             	add    $0x1,%edx
  6047ab:	48 83 c0 10          	add    $0x10,%rax
  6047af:	66 0f fe 80 70 14 60 	paddd  0x601470(%rax),%xmm0
  6047b6:	00 
  6047b7:	66 0f fe 80 70 10 60 	paddd  0x601070(%rax),%xmm0
  6047be:	00 
  6047bf:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  6047c6:	39 ca                	cmp    %ecx,%edx
  6047c8:	72 d6                	jb     6047a0 <vpvpv+0x20>
  6047ca:	31 c0                	xor    %eax,%eax
  6047cc:	c3                   	ret
  6047cd:	0f 1f 00             	nopl   (%rax)

00000000006047d0 <vtvtv>:
  6047d0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6047d7:	85 c0                	test   %eax,%eax
  6047d9:	7e 41                	jle    60481c <vtvtv+0x4c>
  6047db:	83 e8 04             	sub    $0x4,%eax
  6047de:	31 d2                	xor    %edx,%edx
  6047e0:	c1 e8 02             	shr    $0x2,%eax
  6047e3:	8d 48 01             	lea    0x1(%rax),%ecx
  6047e6:	31 c0                	xor    %eax,%eax
  6047e8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  6047ef:	00 
  6047f0:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  6047f7:	00 
  6047f8:	83 c2 01             	add    $0x1,%edx
  6047fb:	48 83 c0 10          	add    $0x10,%rax
  6047ff:	66 0f 38 40 80 70 14 	pmulld 0x601470(%rax),%xmm0
  604806:	60 00 
  604808:	66 0f 38 40 80 70 10 	pmulld 0x601070(%rax),%xmm0
  60480f:	60 00 
  604811:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  604818:	39 ca                	cmp    %ecx,%edx
  60481a:	72 d4                	jb     6047f0 <vtvtv+0x20>
  60481c:	31 c0                	xor    %eax,%eax
  60481e:	c3                   	ret
  60481f:	90                   	nop

0000000000604820 <vdotr>:
  604820:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604827:	85 c0                	test   %eax,%eax
  604829:	7e 54                	jle    60487f <vdotr+0x5f>
  60482b:	83 e8 04             	sub    $0x4,%eax
  60482e:	66 0f ef c9          	pxor   %xmm1,%xmm1
  604832:	c1 e8 02             	shr    $0x2,%eax
  604835:	31 d2                	xor    %edx,%edx
  604837:	8d 48 01             	lea    0x1(%rax),%ecx
  60483a:	31 c0                	xor    %eax,%eax
  60483c:	0f 1f 40 00          	nopl   0x0(%rax)
  604840:	66 0f 6f 80 80 10 60 	movdqa 0x601080(%rax),%xmm0
  604847:	00 
  604848:	83 c2 01             	add    $0x1,%edx
  60484b:	48 83 c0 10          	add    $0x10,%rax
  60484f:	66 0f 38 40 80 70 12 	pmulld 0x601270(%rax),%xmm0
  604856:	60 00 
  604858:	39 ca                	cmp    %ecx,%edx
  60485a:	66 0f fe c8          	paddd  %xmm0,%xmm1
  60485e:	72 e0                	jb     604840 <vdotr+0x20>
  604860:	66 0f 6f c1          	movdqa %xmm1,%xmm0
  604864:	66 0f 73 d8 08       	psrldq $0x8,%xmm0
  604869:	66 0f fe c8          	paddd  %xmm0,%xmm1
  60486d:	66 0f 6f c1          	movdqa %xmm1,%xmm0
  604871:	66 0f 73 d8 04       	psrldq $0x4,%xmm0
  604876:	66 0f fe c8          	paddd  %xmm0,%xmm1
  60487a:	66 0f 7e c8          	movd   %xmm1,%eax
  60487e:	c3                   	ret
  60487f:	31 c0                	xor    %eax,%eax
  604881:	c3                   	ret
  604882:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  604889:	1f 84 00 00 00 00 00 

0000000000604890 <s2710>:
  604890:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604897:	85 c0                	test   %eax,%eax
  604899:	0f 8e 91 00 00 00    	jle    604930 <s2710+0xa0>
  60489f:	83 f8 0a             	cmp    $0xa,%eax
  6048a2:	0f 8f f0 00 00 00    	jg     604998 <s2710+0x108>
  6048a8:	8d 78 ff             	lea    -0x1(%rax),%edi
  6048ab:	31 c0                	xor    %eax,%eax
  6048ad:	48 83 c7 01          	add    $0x1,%rdi
  6048b1:	85 f6                	test   %esi,%esi
  6048b3:	7f 3a                	jg     6048ef <s2710+0x5f>
  6048b5:	e9 ac 00 00 00       	jmp    604966 <s2710+0xd6>
  6048ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  6048c0:	8b 14 85 80 18 60 00 	mov    0x601880(,%rax,4),%edx
  6048c7:	0f af d2             	imul   %edx,%edx
  6048ca:	01 ca                	add    %ecx,%edx
  6048cc:	89 14 85 80 12 60 00 	mov    %edx,0x601280(,%rax,4)
  6048d3:	8b 14 85 80 16 60 00 	mov    0x601680(,%rax,4),%edx
  6048da:	0f af d2             	imul   %edx,%edx
  6048dd:	01 ca                	add    %ecx,%edx
  6048df:	89 14 85 80 14 60 00 	mov    %edx,0x601480(,%rax,4)
  6048e6:	48 83 c0 01          	add    $0x1,%rax
  6048ea:	48 39 f8             	cmp    %rdi,%rax
  6048ed:	74 41                	je     604930 <s2710+0xa0>
  6048ef:	8b 0c 85 80 10 60 00 	mov    0x601080(,%rax,4),%ecx
  6048f6:	8b 14 85 80 12 60 00 	mov    0x601280(,%rax,4),%edx
  6048fd:	39 ca                	cmp    %ecx,%edx
  6048ff:	7d bf                	jge    6048c0 <s2710+0x30>
  604901:	8b 34 85 80 16 60 00 	mov    0x601680(,%rax,4),%esi
  604908:	0f af d6             	imul   %esi,%edx
  60490b:	0f af 34 85 80 18 60 	imul   0x601880(,%rax,4),%esi
  604912:	00 
  604913:	01 ca                	add    %ecx,%edx
  604915:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  60491c:	83 c6 01             	add    $0x1,%esi
  60491f:	89 34 85 80 14 60 00 	mov    %esi,0x601480(,%rax,4)
  604926:	48 83 c0 01          	add    $0x1,%rax
  60492a:	48 39 f8             	cmp    %rdi,%rax
  60492d:	75 c0                	jne    6048ef <s2710+0x5f>
  60492f:	90                   	nop
  604930:	31 c0                	xor    %eax,%eax
  604932:	c3                   	ret
  604933:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  604938:	8b 34 85 80 16 60 00 	mov    0x601680(,%rax,4),%esi
  60493f:	0f af d6             	imul   %esi,%edx
  604942:	0f af 34 85 80 18 60 	imul   0x601880(,%rax,4),%esi
  604949:	00 
  60494a:	01 ca                	add    %ecx,%edx
  60494c:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  604953:	83 c6 01             	add    $0x1,%esi
  604956:	89 34 85 80 14 60 00 	mov    %esi,0x601480(,%rax,4)
  60495d:	48 83 c0 01          	add    $0x1,%rax
  604961:	48 39 f8             	cmp    %rdi,%rax
  604964:	74 ca                	je     604930 <s2710+0xa0>
  604966:	8b 0c 85 80 10 60 00 	mov    0x601080(,%rax,4),%ecx
  60496d:	8b 14 85 80 12 60 00 	mov    0x601280(,%rax,4),%edx
  604974:	39 d1                	cmp    %edx,%ecx
  604976:	7f c0                	jg     604938 <s2710+0xa8>
  604978:	8b 34 85 80 18 60 00 	mov    0x601880(,%rax,4),%esi
  60497f:	0f af f6             	imul   %esi,%esi
  604982:	01 34 85 80 14 60 00 	add    %esi,0x601480(,%rax,4)
  604989:	8d 14 31             	lea    (%rcx,%rsi,1),%edx
  60498c:	89 14 85 80 12 60 00 	mov    %edx,0x601280(,%rax,4)
  604993:	eb c8                	jmp    60495d <s2710+0xcd>
  604995:	0f 1f 00             	nopl   (%rax)
  604998:	83 e8 01             	sub    $0x1,%eax
  60499b:	48 8d 3c 85 04 00 00 	lea    0x4(,%rax,4),%rdi
  6049a2:	00 
  6049a3:	31 c0                	xor    %eax,%eax
  6049a5:	85 f6                	test   %esi,%esi
  6049a7:	0f 8e 98 00 00 00    	jle    604a45 <s2710+0x1b5>
  6049ad:	8b 88 80 10 60 00    	mov    0x601080(%rax),%ecx
  6049b3:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6049b9:	39 d1                	cmp    %edx,%ecx
  6049bb:	7e 3a                	jle    6049f7 <s2710+0x167>
  6049bd:	0f 1f 00             	nopl   (%rax)
  6049c0:	8b b0 80 16 60 00    	mov    0x601680(%rax),%esi
  6049c6:	0f af d6             	imul   %esi,%edx
  6049c9:	0f af f6             	imul   %esi,%esi
  6049cc:	01 b0 80 14 60 00    	add    %esi,0x601480(%rax)
  6049d2:	01 ca                	add    %ecx,%edx
  6049d4:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  6049da:	48 83 c0 04          	add    $0x4,%rax
  6049de:	48 39 f8             	cmp    %rdi,%rax
  6049e1:	0f 84 49 ff ff ff    	je     604930 <s2710+0xa0>
  6049e7:	8b 88 80 10 60 00    	mov    0x601080(%rax),%ecx
  6049ed:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6049f3:	39 d1                	cmp    %edx,%ecx
  6049f5:	7f c9                	jg     6049c0 <s2710+0x130>
  6049f7:	8b 90 80 18 60 00    	mov    0x601880(%rax),%edx
  6049fd:	0f af d2             	imul   %edx,%edx
  604a00:	01 ca                	add    %ecx,%edx
  604a02:	89 90 80 12 60 00    	mov    %edx,0x601280(%rax)
  604a08:	8b 90 80 16 60 00    	mov    0x601680(%rax),%edx
  604a0e:	0f af d2             	imul   %edx,%edx
  604a11:	01 ca                	add    %ecx,%edx
  604a13:	89 90 80 14 60 00    	mov    %edx,0x601480(%rax)
  604a19:	eb bf                	jmp    6049da <s2710+0x14a>
  604a1b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  604a20:	8b b0 80 18 60 00    	mov    0x601880(%rax),%esi
  604a26:	0f af f6             	imul   %esi,%esi
  604a29:	01 b0 80 14 60 00    	add    %esi,0x601480(%rax)
  604a2f:	8d 14 31             	lea    (%rcx,%rsi,1),%edx
  604a32:	89 90 80 12 60 00    	mov    %edx,0x601280(%rax)
  604a38:	48 83 c0 04          	add    $0x4,%rax
  604a3c:	48 39 f8             	cmp    %rdi,%rax
  604a3f:	0f 84 eb fe ff ff    	je     604930 <s2710+0xa0>
  604a45:	8b 88 80 10 60 00    	mov    0x601080(%rax),%ecx
  604a4b:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  604a51:	39 d1                	cmp    %edx,%ecx
  604a53:	7e cb                	jle    604a20 <s2710+0x190>
  604a55:	8b b0 80 16 60 00    	mov    0x601680(%rax),%esi
  604a5b:	0f af d6             	imul   %esi,%edx
  604a5e:	0f af f6             	imul   %esi,%esi
  604a61:	01 b0 80 14 60 00    	add    %esi,0x601480(%rax)
  604a67:	01 ca                	add    %ecx,%edx
  604a69:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  604a6f:	eb c7                	jmp    604a38 <s2710+0x1a8>
  604a71:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  604a78:	0f 1f 84 00 00 00 00 
  604a7f:	00 

0000000000604a80 <s453>:
  604a80:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604a87:	85 c0                	test   %eax,%eax
  604a89:	7e 4c                	jle    604ad7 <s453+0x57>
  604a8b:	83 e8 04             	sub    $0x4,%eax
  604a8e:	66 0f 6f 0d 1a d0 ff 	movdqa -0x2fe6(%rip),%xmm1        # 601ab0 <e+0x230>
  604a95:	ff 
  604a96:	c1 e8 02             	shr    $0x2,%eax
  604a99:	31 d2                	xor    %edx,%edx
  604a9b:	66 0f 6f 1d 1d d0 ff 	movdqa -0x2fe3(%rip),%xmm3        # 601ac0 <e+0x240>
  604aa2:	ff 
  604aa3:	8d 48 01             	lea    0x1(%rax),%ecx
  604aa6:	31 c0                	xor    %eax,%eax
  604aa8:	66 0f 6f 15 20 d0 ff 	movdqa -0x2fe0(%rip),%xmm2        # 601ad0 <e+0x250>
  604aaf:	ff 
  604ab0:	66 0f 6f c1          	movdqa %xmm1,%xmm0
  604ab4:	83 c2 01             	add    $0x1,%edx
  604ab7:	48 83 c0 10          	add    $0x10,%rax
  604abb:	66 0f fe cb          	paddd  %xmm3,%xmm1
  604abf:	66 0f fe c2          	paddd  %xmm2,%xmm0
  604ac3:	66 0f 38 40 80 70 12 	pmulld 0x601270(%rax),%xmm0
  604aca:	60 00 
  604acc:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  604ad3:	39 d1                	cmp    %edx,%ecx
  604ad5:	77 d9                	ja     604ab0 <s453+0x30>
  604ad7:	31 c0                	xor    %eax,%eax
  604ad9:	c3                   	ret
  604ada:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000604ae0 <stacktest>:
  604ae0:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  604ae7:	85 c0                	test   %eax,%eax
  604ae9:	7e 33                	jle    604b1e <stacktest+0x3e>
  604aeb:	83 e8 04             	sub    $0x4,%eax
  604aee:	66 0f 6f 0d 8a cf ff 	movdqa -0x3076(%rip),%xmm1        # 601a80 <e+0x200>
  604af5:	ff 
  604af6:	c1 e8 02             	shr    $0x2,%eax
  604af9:	31 d2                	xor    %edx,%edx
  604afb:	8d 48 01             	lea    0x1(%rax),%ecx
  604afe:	31 c0                	xor    %eax,%eax
  604b00:	66 0f 6f 80 80 12 60 	movdqa 0x601280(%rax),%xmm0
  604b07:	00 
  604b08:	83 c2 01             	add    $0x1,%edx
  604b0b:	48 83 c0 10          	add    $0x10,%rax
  604b0f:	66 0f fe c1          	paddd  %xmm1,%xmm0
  604b13:	0f 29 80 70 10 60 00 	movaps %xmm0,0x601070(%rax)
  604b1a:	39 d1                	cmp    %edx,%ecx
  604b1c:	77 e2                	ja     604b00 <stacktest+0x20>
  604b1e:	31 c0                	xor    %eax,%eax
  604b20:	c3                   	ret
  604b21:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
  604b28:	0f 1f 84 00 00 00 00 
  604b2f:	00 

0000000000604b30 <s176>:
  604b30:	85 ff                	test   %edi,%edi
  604b32:	0f 8e 44 01 00 00    	jle    604c7c <s176+0x14c>
  604b38:	48 63 c7             	movslq %edi,%rax
  604b3b:	41 57                	push   %r15
  604b3d:	41 56                	push   %r14
  604b3f:	4c 8d 04 85 7c 12 60 	lea    0x60127c(,%rax,4),%r8
  604b46:	00 
  604b47:	8d 47 fc             	lea    -0x4(%rdi),%eax
  604b4a:	41 55                	push   %r13
  604b4c:	41 54                	push   %r12
  604b4e:	44 8d 67 ff          	lea    -0x1(%rdi),%r12d
  604b52:	55                   	push   %rbp
  604b53:	c1 e8 02             	shr    $0x2,%eax
  604b56:	53                   	push   %rbx
  604b57:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  604b5d:	83 c0 01             	add    $0x1,%eax
  604b60:	4c 89 e5             	mov    %r12,%rbp
  604b63:	49 83 c4 01          	add    $0x1,%r12
  604b67:	44 8d 3c 85 00 00 00 	lea    0x0(,%rax,4),%r15d
  604b6e:	00 
  604b6f:	83 fd 02             	cmp    $0x2,%ebp
  604b72:	89 44 24 f4          	mov    %eax,-0xc(%rsp)
  604b76:	45 0f 47 cf          	cmova  %r15d,%r9d
  604b7a:	31 d2                	xor    %edx,%edx
  604b7c:	41 8d 04 39          	lea    (%r9,%rdi,1),%eax
  604b80:	45 8d 71 01          	lea    0x1(%r9),%r14d
  604b84:	45 8d 69 02          	lea    0x2(%r9),%r13d
  604b88:	4d 63 c9             	movslq %r9d,%r9
  604b8b:	89 44 24 e8          	mov    %eax,-0x18(%rsp)
  604b8f:	42 8d 04 37          	lea    (%rdi,%r14,1),%eax
  604b93:	49 63 de             	movslq %r14d,%rbx
  604b96:	4d 63 dd             	movslq %r13d,%r11
  604b99:	89 44 24 f0          	mov    %eax,-0x10(%rsp)
  604b9d:	42 8d 04 2f          	lea    (%rdi,%r13,1),%eax
  604ba1:	89 44 24 ec          	mov    %eax,-0x14(%rsp)
  604ba5:	0f 1f 00             	nopl   (%rax)
  604ba8:	83 fd 02             	cmp    $0x2,%ebp
  604bab:	89 d6                	mov    %edx,%esi
  604bad:	8b 04 95 80 14 60 00 	mov    0x601480(,%rdx,4),%eax
  604bb4:	76 42                	jbe    604bf8 <s176+0xc8>
  604bb6:	89 44 24 e4          	mov    %eax,-0x1c(%rsp)
  604bba:	31 c9                	xor    %ecx,%ecx
  604bbc:	45 31 d2             	xor    %r10d,%r10d
  604bbf:	66 0f 6e 54 24 e4    	movd   -0x1c(%rsp),%xmm2
  604bc5:	66 0f 70 ca 00       	pshufd $0x0,%xmm2,%xmm1
  604bca:	f3 41 0f 6f 04 08    	movdqu (%r8,%rcx,1),%xmm0
  604bd0:	41 83 c2 01          	add    $0x1,%r10d
  604bd4:	48 83 c1 10          	add    $0x10,%rcx
  604bd8:	66 0f 38 40 c1       	pmulld %xmm1,%xmm0
  604bdd:	66 0f fe 81 70 10 60 	paddd  0x601070(%rcx),%xmm0
  604be4:	00 
  604be5:	0f 29 81 70 10 60 00 	movaps %xmm0,0x601070(%rcx)
  604bec:	44 3b 54 24 f4       	cmp    -0xc(%rsp),%r10d
  604bf1:	72 d7                	jb     604bca <s176+0x9a>
  604bf3:	41 39 ff             	cmp    %edi,%r15d
  604bf6:	74 66                	je     604c5e <s176+0x12e>
  604bf8:	8b 4c 24 e8          	mov    -0x18(%rsp),%ecx
  604bfc:	29 f1                	sub    %esi,%ecx
  604bfe:	83 e9 01             	sub    $0x1,%ecx
  604c01:	48 63 c9             	movslq %ecx,%rcx
  604c04:	44 8b 14 8d 80 12 60 	mov    0x601280(,%rcx,4),%r10d
  604c0b:	00 
  604c0c:	44 0f af d0          	imul   %eax,%r10d
  604c10:	46 01 14 8d 80 10 60 	add    %r10d,0x601080(,%r9,4)
  604c17:	00 
  604c18:	44 39 f7             	cmp    %r14d,%edi
  604c1b:	7e 41                	jle    604c5e <s176+0x12e>
  604c1d:	8b 4c 24 f0          	mov    -0x10(%rsp),%ecx
  604c21:	29 f1                	sub    %esi,%ecx
  604c23:	83 e9 01             	sub    $0x1,%ecx
  604c26:	48 63 c9             	movslq %ecx,%rcx
  604c29:	44 8b 14 8d 80 12 60 	mov    0x601280(,%rcx,4),%r10d
  604c30:	00 
  604c31:	44 0f af d0          	imul   %eax,%r10d
  604c35:	44 01 14 9d 80 10 60 	add    %r10d,0x601080(,%rbx,4)
  604c3c:	00 
  604c3d:	44 39 ef             	cmp    %r13d,%edi
  604c40:	7e 1c                	jle    604c5e <s176+0x12e>
  604c42:	8b 4c 24 ec          	mov    -0x14(%rsp),%ecx
  604c46:	29 f1                	sub    %esi,%ecx
  604c48:	83 e9 01             	sub    $0x1,%ecx
  604c4b:	48 63 c9             	movslq %ecx,%rcx
  604c4e:	0f af 04 8d 80 12 60 	imul   0x601280(,%rcx,4),%eax
  604c55:	00 
  604c56:	42 01 04 9d 80 10 60 	add    %eax,0x601080(,%r11,4)
  604c5d:	00 
  604c5e:	48 83 c2 01          	add    $0x1,%rdx
  604c62:	49 83 e8 04          	sub    $0x4,%r8
  604c66:	4c 39 e2             	cmp    %r12,%rdx
  604c69:	0f 85 39 ff ff ff    	jne    604ba8 <s176+0x78>
  604c6f:	5b                   	pop    %rbx
  604c70:	31 c0                	xor    %eax,%eax
  604c72:	5d                   	pop    %rbp
  604c73:	41 5c                	pop    %r12
  604c75:	41 5d                	pop    %r13
  604c77:	41 5e                	pop    %r14
  604c79:	41 5f                	pop    %r15
  604c7b:	c3                   	ret
  604c7c:	31 c0                	xor    %eax,%eax
  604c7e:	c3                   	ret
