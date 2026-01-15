
baseline.bin:     file format elf64-x86-64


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

0000000000603033 <sum1d>:
  603033:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60303a:	85 c0                	test   %eax,%eax
  60303c:	7e 22                	jle    603060 <sum1d+0x2d>
  60303e:	ba 80 10 60 00       	mov    $0x601080,%edx
  603043:	8d 40 ff             	lea    -0x1(%rax),%eax
  603046:	48 8d 0c 85 84 10 60 	lea    0x601084(,%rax,4),%rcx
  60304d:	00 
  60304e:	b8 00 00 00 00       	mov    $0x0,%eax
  603053:	03 02                	add    (%rdx),%eax
  603055:	48 83 c2 04          	add    $0x4,%rdx
  603059:	48 39 ca             	cmp    %rcx,%rdx
  60305c:	75 f5                	jne    603053 <sum1d+0x20>
  60305e:	f3 c3                	repz ret
  603060:	b8 00 00 00 00       	mov    $0x0,%eax
  603065:	c3                   	ret

0000000000603066 <s000>:
  603066:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60306d:	85 c0                	test   %eax,%eax
  60306f:	7e 28                	jle    603099 <s000+0x33>
  603071:	8d 40 ff             	lea    -0x1(%rax),%eax
  603074:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  60307b:	00 
  60307c:	b8 00 00 00 00       	mov    $0x0,%eax
  603081:	8b b0 80 12 60 00    	mov    0x601280(%rax),%esi
  603087:	8d 56 01             	lea    0x1(%rsi),%edx
  60308a:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  603090:	48 83 c0 04          	add    $0x4,%rax
  603094:	48 39 c8             	cmp    %rcx,%rax
  603097:	75 e8                	jne    603081 <s000+0x1b>
  603099:	b8 00 00 00 00       	mov    $0x0,%eax
  60309e:	c3                   	ret

000000000060309f <s111>:
  60309f:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6030a6:	83 f8 01             	cmp    $0x1,%eax
  6030a9:	7e 2f                	jle    6030da <s111+0x3b>
  6030ab:	83 e8 02             	sub    $0x2,%eax
  6030ae:	d1 e8                	shr    $1,%eax
  6030b0:	89 c0                	mov    %eax,%eax
  6030b2:	48 8d 0c c5 08 00 00 	lea    0x8(,%rax,8),%rcx
  6030b9:	00 
  6030ba:	b8 00 00 00 00       	mov    $0x0,%eax
  6030bf:	8b 90 84 12 60 00    	mov    0x601284(%rax),%edx
  6030c5:	03 90 80 10 60 00    	add    0x601080(%rax),%edx
  6030cb:	89 90 84 10 60 00    	mov    %edx,0x601084(%rax)
  6030d1:	48 83 c0 08          	add    $0x8,%rax
  6030d5:	48 39 c8             	cmp    %rcx,%rax
  6030d8:	75 e5                	jne    6030bf <s111+0x20>
  6030da:	b8 00 00 00 00       	mov    $0x0,%eax
  6030df:	c3                   	ret

00000000006030e0 <s1111>:
  6030e0:	8d 04 bd 00 00 00 00 	lea    0x0(,%rdi,4),%eax
  6030e7:	85 c0                	test   %eax,%eax
  6030e9:	7e 4d                	jle    603138 <s1111+0x58>
  6030eb:	8d 40 ff             	lea    -0x1(%rax),%eax
  6030ee:	4c 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%r9
  6030f5:	00 
  6030f6:	ba 00 00 00 00       	mov    $0x0,%edx
  6030fb:	8b b2 80 14 60 00    	mov    0x601480(%rdx),%esi
  603101:	8b 82 80 16 60 00    	mov    0x601680(%rdx),%eax
  603107:	8b 8a 80 12 60 00    	mov    0x601280(%rdx),%ecx
  60310d:	8d 3c 06             	lea    (%rsi,%rax,1),%edi
  603110:	0f af f9             	imul   %ecx,%edi
  603113:	41 89 f8             	mov    %edi,%r8d
  603116:	89 f7                	mov    %esi,%edi
  603118:	0f af fe             	imul   %esi,%edi
  60311b:	44 01 c7             	add    %r8d,%edi
  60311e:	0f af c8             	imul   %eax,%ecx
  603121:	01 f9                	add    %edi,%ecx
  603123:	0f af c6             	imul   %esi,%eax
  603126:	01 c8                	add    %ecx,%eax
  603128:	89 84 12 80 10 60 00 	mov    %eax,0x601080(%rdx,%rdx,1)
  60312f:	48 83 c2 04          	add    $0x4,%rdx
  603133:	4c 39 ca             	cmp    %r9,%rdx
  603136:	75 c3                	jne    6030fb <s1111+0x1b>
  603138:	b8 00 00 00 00       	mov    $0x0,%eax
  60313d:	c3                   	ret

000000000060313e <s112>:
  60313e:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  603145:	85 c0                	test   %eax,%eax
  603147:	7e 23                	jle    60316c <s112+0x2e>
  603149:	8d 50 ff             	lea    -0x1(%rax),%edx
  60314c:	48 98                	cltq
  60314e:	48 63 f2             	movslq %edx,%rsi
  603151:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  603158:	03 0c b5 80 10 60 00 	add    0x601080(,%rsi,4),%ecx
  60315f:	89 0c 85 80 10 60 00 	mov    %ecx,0x601080(,%rax,4)
  603166:	89 d0                	mov    %edx,%eax
  603168:	85 d2                	test   %edx,%edx
  60316a:	75 dd                	jne    603149 <s112+0xb>
  60316c:	b8 00 00 00 00       	mov    $0x0,%eax
  603171:	c3                   	ret

0000000000603172 <s115>:
  603172:	85 ff                	test   %edi,%edi
  603174:	7e 42                	jle    6031b8 <s115+0x46>
  603176:	44 8d 4f ff          	lea    -0x1(%rdi),%r9d
  60317a:	be 00 00 00 00       	mov    $0x0,%esi
  60317f:	8d 46 01             	lea    0x1(%rsi),%eax
  603182:	4c 39 ce             	cmp    %r9,%rsi
  603185:	74 31                	je     6031b8 <s115+0x46>
  603187:	4c 63 c6             	movslq %esi,%r8
  60318a:	49 c1 e0 04          	shl    $0x4,%r8
  60318e:	48 63 d0             	movslq %eax,%rdx
  603191:	49 8d 0c 10          	lea    (%r8,%rdx,1),%rcx
  603195:	8b 0c 8d 00 20 60 00 	mov    0x602000(,%rcx,4),%ecx
  60319c:	0f af 0c b5 80 10 60 	imul   0x601080(,%rsi,4),%ecx
  6031a3:	00 
  6031a4:	29 0c 95 80 10 60 00 	sub    %ecx,0x601080(,%rdx,4)
  6031ab:	83 c0 01             	add    $0x1,%eax
  6031ae:	39 f8                	cmp    %edi,%eax
  6031b0:	75 dc                	jne    60318e <s115+0x1c>
  6031b2:	48 83 c6 01          	add    $0x1,%rsi
  6031b6:	eb c7                	jmp    60317f <s115+0xd>
  6031b8:	b8 00 00 00 00       	mov    $0x0,%eax
  6031bd:	c3                   	ret

00000000006031be <s1112>:
  6031be:	8d 04 fd ff ff ff ff 	lea    -0x1(,%rdi,8),%eax
  6031c5:	85 c0                	test   %eax,%eax
  6031c7:	78 1c                	js     6031e5 <s1112+0x27>
  6031c9:	48 63 c8             	movslq %eax,%rcx
  6031cc:	8b 34 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%esi
  6031d3:	8d 56 01             	lea    0x1(%rsi),%edx
  6031d6:	89 14 8d 80 10 60 00 	mov    %edx,0x601080(,%rcx,4)
  6031dd:	83 e8 01             	sub    $0x1,%eax
  6031e0:	83 f8 ff             	cmp    $0xffffffff,%eax
  6031e3:	75 e4                	jne    6031c9 <s1112+0xb>
  6031e5:	b8 00 00 00 00       	mov    $0x0,%eax
  6031ea:	c3                   	ret

00000000006031eb <s116>:
  6031eb:	8d 34 fd fb ff ff ff 	lea    -0x5(,%rdi,8),%esi
  6031f2:	85 f6                	test   %esi,%esi
  6031f4:	7e 44                	jle    60323a <s116+0x4f>
  6031f6:	b8 84 10 60 00       	mov    $0x601084,%eax
  6031fb:	b9 00 00 00 00       	mov    $0x0,%ecx
  603200:	8b 50 fc             	mov    -0x4(%rax),%edx
  603203:	0f af 10             	imul   (%rax),%edx
  603206:	89 50 fc             	mov    %edx,-0x4(%rax)
  603209:	8b 10                	mov    (%rax),%edx
  60320b:	0f af 50 04          	imul   0x4(%rax),%edx
  60320f:	89 10                	mov    %edx,(%rax)
  603211:	8b 50 04             	mov    0x4(%rax),%edx
  603214:	0f af 50 08          	imul   0x8(%rax),%edx
  603218:	89 50 04             	mov    %edx,0x4(%rax)
  60321b:	8b 50 08             	mov    0x8(%rax),%edx
  60321e:	0f af 50 0c          	imul   0xc(%rax),%edx
  603222:	89 50 08             	mov    %edx,0x8(%rax)
  603225:	83 c1 05             	add    $0x5,%ecx
  603228:	8b 50 0c             	mov    0xc(%rax),%edx
  60322b:	0f af 50 10          	imul   0x10(%rax),%edx
  60322f:	89 50 0c             	mov    %edx,0xc(%rax)
  603232:	48 83 c0 14          	add    $0x14,%rax
  603236:	39 f1                	cmp    %esi,%ecx
  603238:	7c c6                	jl     603200 <s116+0x15>
  60323a:	b8 00 00 00 00       	mov    $0x0,%eax
  60323f:	c3                   	ret

0000000000603240 <s121>:
  603240:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603247:	8d 50 ff             	lea    -0x1(%rax),%edx
  60324a:	85 d2                	test   %edx,%edx
  60324c:	7e 2d                	jle    60327b <s121+0x3b>
  60324e:	83 e8 02             	sub    $0x2,%eax
  603251:	89 c0                	mov    %eax,%eax
  603253:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  60325a:	00 
  60325b:	b8 00 00 00 00       	mov    $0x0,%eax
  603260:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  603266:	03 90 84 10 60 00    	add    0x601084(%rax),%edx
  60326c:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  603272:	48 83 c0 04          	add    $0x4,%rax
  603276:	48 39 c8             	cmp    %rcx,%rax
  603279:	75 e5                	jne    603260 <s121+0x20>
  60327b:	b8 00 00 00 00       	mov    $0x0,%eax
  603280:	c3                   	ret

0000000000603281 <s122>:
  603281:	8d 0c fd 00 00 00 00 	lea    0x0(,%rdi,8),%ecx
  603288:	83 f9 01             	cmp    $0x1,%ecx
  60328b:	7e 2d                	jle    6032ba <s122+0x39>
  60328d:	b8 84 10 60 00       	mov    $0x601084,%eax
  603292:	8d 51 ff             	lea    -0x1(%rcx),%edx
  603295:	83 e9 02             	sub    $0x2,%ecx
  603298:	89 c9                	mov    %ecx,%ecx
  60329a:	48 8d 34 8d 88 10 60 	lea    0x601088(,%rcx,4),%rsi
  6032a1:	00 
  6032a2:	48 63 ca             	movslq %edx,%rcx
  6032a5:	8b 0c 8d 80 12 60 00 	mov    0x601280(,%rcx,4),%ecx
  6032ac:	01 08                	add    %ecx,(%rax)
  6032ae:	48 83 c0 04          	add    $0x4,%rax
  6032b2:	83 ea 01             	sub    $0x1,%edx
  6032b5:	48 39 f0             	cmp    %rsi,%rax
  6032b8:	75 e8                	jne    6032a2 <s122+0x21>
  6032ba:	b8 00 00 00 00       	mov    $0x0,%eax
  6032bf:	c3                   	ret

00000000006032c0 <s127>:
  6032c0:	8d 04 bd 00 00 00 00 	lea    0x0(,%rdi,4),%eax
  6032c7:	8d 50 ff             	lea    -0x1(%rax),%edx
  6032ca:	85 d2                	test   %edx,%edx
  6032cc:	7e 49                	jle    603317 <s127+0x57>
  6032ce:	83 e8 02             	sub    $0x2,%eax
  6032d1:	89 c0                	mov    %eax,%eax
  6032d3:	48 8d 3c 85 04 00 00 	lea    0x4(,%rax,4),%rdi
  6032da:	00 
  6032db:	b8 00 00 00 00       	mov    $0x0,%eax
  6032e0:	8b b0 80 12 60 00    	mov    0x601280(%rax),%esi
  6032e6:	8b 90 80 16 60 00    	mov    0x601680(%rax),%edx
  6032ec:	89 d1                	mov    %edx,%ecx
  6032ee:	0f af 88 80 14 60 00 	imul   0x601480(%rax),%ecx
  6032f5:	01 f1                	add    %esi,%ecx
  6032f7:	89 8c 00 80 10 60 00 	mov    %ecx,0x601080(%rax,%rax,1)
  6032fe:	0f af 90 80 18 60 00 	imul   0x601880(%rax),%edx
  603305:	01 f2                	add    %esi,%edx
  603307:	89 94 00 84 10 60 00 	mov    %edx,0x601084(%rax,%rax,1)
  60330e:	48 83 c0 04          	add    $0x4,%rax
  603312:	48 39 f8             	cmp    %rdi,%rax
  603315:	75 c9                	jne    6032e0 <s127+0x20>
  603317:	b8 00 00 00 00       	mov    $0x0,%eax
  60331c:	c3                   	ret

000000000060331d <s162>:
  60331d:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603324:	8d 50 ff             	lea    -0x1(%rax),%edx
  603327:	85 d2                	test   %edx,%edx
  603329:	7e 34                	jle    60335f <s162+0x42>
  60332b:	83 e8 02             	sub    $0x2,%eax
  60332e:	89 c0                	mov    %eax,%eax
  603330:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  603337:	00 
  603338:	b8 00 00 00 00       	mov    $0x0,%eax
  60333d:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  603343:	0f af 90 80 14 60 00 	imul   0x601480(%rax),%edx
  60334a:	03 90 84 10 60 00    	add    0x601084(%rax),%edx
  603350:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  603356:	48 83 c0 04          	add    $0x4,%rax
  60335a:	48 39 c8             	cmp    %rcx,%rax
  60335d:	75 de                	jne    60333d <s162+0x20>
  60335f:	b8 00 00 00 00       	mov    $0x0,%eax
  603364:	c3                   	ret

0000000000603365 <s173>:
  603365:	8d 04 bd 00 00 00 00 	lea    0x0(,%rdi,4),%eax
  60336c:	85 c0                	test   %eax,%eax
  60336e:	7e 32                	jle    6033a2 <s173+0x3d>
  603370:	89 c7                	mov    %eax,%edi
  603372:	8d 70 ff             	lea    -0x1(%rax),%esi
  603375:	48 83 c6 01          	add    $0x1,%rsi
  603379:	b8 00 00 00 00       	mov    $0x0,%eax
  60337e:	8d 14 07             	lea    (%rdi,%rax,1),%edx
  603381:	48 63 d2             	movslq %edx,%rdx
  603384:	8b 0c 85 80 12 60 00 	mov    0x601280(,%rax,4),%ecx
  60338b:	03 0c 85 80 10 60 00 	add    0x601080(,%rax,4),%ecx
  603392:	89 0c 95 80 10 60 00 	mov    %ecx,0x601080(,%rdx,4)
  603399:	48 83 c0 01          	add    $0x1,%rax
  60339d:	48 39 f0             	cmp    %rsi,%rax
  6033a0:	75 dc                	jne    60337e <s173+0x19>
  6033a2:	b8 00 00 00 00       	mov    $0x0,%eax
  6033a7:	c3                   	ret

00000000006033a8 <s175>:
  6033a8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6033af:	8d 50 ff             	lea    -0x1(%rax),%edx
  6033b2:	85 d2                	test   %edx,%edx
  6033b4:	7e 2d                	jle    6033e3 <s175+0x3b>
  6033b6:	83 e8 02             	sub    $0x2,%eax
  6033b9:	89 c0                	mov    %eax,%eax
  6033bb:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  6033c2:	00 
  6033c3:	b8 00 00 00 00       	mov    $0x0,%eax
  6033c8:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6033ce:	03 90 84 10 60 00    	add    0x601084(%rax),%edx
  6033d4:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  6033da:	48 83 c0 04          	add    $0x4,%rax
  6033de:	48 39 c8             	cmp    %rcx,%rax
  6033e1:	75 e5                	jne    6033c8 <s175+0x20>
  6033e3:	b8 00 00 00 00       	mov    $0x0,%eax
  6033e8:	c3                   	ret

00000000006033e9 <s1221>:
  6033e9:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6033f0:	83 f8 04             	cmp    $0x4,%eax
  6033f3:	7e 2b                	jle    603420 <s1221+0x37>
  6033f5:	8d 40 fb             	lea    -0x5(%rax),%eax
  6033f8:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  6033ff:	00 
  603400:	b8 00 00 00 00       	mov    $0x0,%eax
  603405:	8b 90 90 12 60 00    	mov    0x601290(%rax),%edx
  60340b:	03 90 80 10 60 00    	add    0x601080(%rax),%edx
  603411:	89 90 90 10 60 00    	mov    %edx,0x601090(%rax)
  603417:	48 83 c0 04          	add    $0x4,%rax
  60341b:	48 39 c8             	cmp    %rcx,%rax
  60341e:	75 e5                	jne    603405 <s1221+0x1c>
  603420:	b8 00 00 00 00       	mov    $0x0,%eax
  603425:	c3                   	ret

0000000000603426 <s243>:
  603426:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60342d:	8d 50 ff             	lea    -0x1(%rax),%edx
  603430:	85 d2                	test   %edx,%edx
  603432:	7e 52                	jle    603486 <s243+0x60>
  603434:	83 e8 02             	sub    $0x2,%eax
  603437:	89 c0                	mov    %eax,%eax
  603439:	48 8d 3c 85 04 00 00 	lea    0x4(,%rax,4),%rdi
  603440:	00 
  603441:	b8 00 00 00 00       	mov    $0x0,%eax
  603446:	8b 90 80 16 60 00    	mov    0x601680(%rax),%edx
  60344c:	89 d1                	mov    %edx,%ecx
  60344e:	0f af 88 80 14 60 00 	imul   0x601480(%rax),%ecx
  603455:	89 ce                	mov    %ecx,%esi
  603457:	03 b0 80 12 60 00    	add    0x601280(%rax),%esi
  60345d:	89 d1                	mov    %edx,%ecx
  60345f:	0f af 88 80 18 60 00 	imul   0x601880(%rax),%ecx
  603466:	01 f1                	add    %esi,%ecx
  603468:	89 88 80 12 60 00    	mov    %ecx,0x601280(%rax)
  60346e:	0f af 90 84 10 60 00 	imul   0x601084(%rax),%edx
  603475:	01 ca                	add    %ecx,%edx
  603477:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  60347d:	48 83 c0 04          	add    $0x4,%rax
  603481:	48 39 f8             	cmp    %rdi,%rax
  603484:	75 c0                	jne    603446 <s243+0x20>
  603486:	b8 00 00 00 00       	mov    $0x0,%eax
  60348b:	c3                   	ret

000000000060348c <s2244>:
  60348c:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603493:	8d 50 ff             	lea    -0x1(%rax),%edx
  603496:	85 d2                	test   %edx,%edx
  603498:	7e 3b                	jle    6034d5 <s2244+0x49>
  60349a:	83 e8 02             	sub    $0x2,%eax
  60349d:	89 c0                	mov    %eax,%eax
  60349f:	48 8d 34 85 04 00 00 	lea    0x4(,%rax,4),%rsi
  6034a6:	00 
  6034a7:	b8 00 00 00 00       	mov    $0x0,%eax
  6034ac:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6034b2:	89 d1                	mov    %edx,%ecx
  6034b4:	03 88 80 18 60 00    	add    0x601880(%rax),%ecx
  6034ba:	89 88 84 10 60 00    	mov    %ecx,0x601084(%rax)
  6034c0:	03 90 80 14 60 00    	add    0x601480(%rax),%edx
  6034c6:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  6034cc:	48 83 c0 04          	add    $0x4,%rax
  6034d0:	48 39 f0             	cmp    %rsi,%rax
  6034d3:	75 d7                	jne    6034ac <s2244+0x20>
  6034d5:	b8 00 00 00 00       	mov    $0x0,%eax
  6034da:	c3                   	ret

00000000006034db <s251>:
  6034db:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6034e2:	85 c0                	test   %eax,%eax
  6034e4:	7e 35                	jle    60351b <s251+0x40>
  6034e6:	8d 40 ff             	lea    -0x1(%rax),%eax
  6034e9:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  6034f0:	00 
  6034f1:	ba 00 00 00 00       	mov    $0x0,%edx
  6034f6:	8b 82 80 14 60 00    	mov    0x601480(%rdx),%eax
  6034fc:	0f af 82 80 16 60 00 	imul   0x601680(%rdx),%eax
  603503:	03 82 80 12 60 00    	add    0x601280(%rdx),%eax
  603509:	0f af c0             	imul   %eax,%eax
  60350c:	89 82 80 10 60 00    	mov    %eax,0x601080(%rdx)
  603512:	48 83 c2 04          	add    $0x4,%rdx
  603516:	48 39 ca             	cmp    %rcx,%rdx
  603519:	75 db                	jne    6034f6 <s251+0x1b>
  60351b:	b8 00 00 00 00       	mov    $0x0,%eax
  603520:	c3                   	ret

0000000000603521 <s1251>:
  603521:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603528:	85 c0                	test   %eax,%eax
  60352a:	7e 44                	jle    603570 <s1251+0x4f>
  60352c:	8d 40 ff             	lea    -0x1(%rax),%eax
  60352f:	48 8d 34 85 04 00 00 	lea    0x4(,%rax,4),%rsi
  603536:	00 
  603537:	b8 00 00 00 00       	mov    $0x0,%eax
  60353c:	8b 90 80 14 60 00    	mov    0x601480(%rax),%edx
  603542:	03 90 80 12 60 00    	add    0x601280(%rax),%edx
  603548:	8b 88 80 16 60 00    	mov    0x601680(%rax),%ecx
  60354e:	03 88 80 10 60 00    	add    0x601080(%rax),%ecx
  603554:	89 88 80 12 60 00    	mov    %ecx,0x601280(%rax)
  60355a:	0f af 90 80 18 60 00 	imul   0x601880(%rax),%edx
  603561:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  603567:	48 83 c0 04          	add    $0x4,%rax
  60356b:	48 39 f0             	cmp    %rsi,%rax
  60356e:	75 cc                	jne    60353c <s1251+0x1b>
  603570:	b8 00 00 00 00       	mov    $0x0,%eax
  603575:	c3                   	ret

0000000000603576 <s3251>:
  603576:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60357d:	8d 50 ff             	lea    -0x1(%rax),%edx
  603580:	85 d2                	test   %edx,%edx
  603582:	7e 4b                	jle    6035cf <s3251+0x59>
  603584:	83 e8 02             	sub    $0x2,%eax
  603587:	89 c0                	mov    %eax,%eax
  603589:	48 8d 34 85 04 00 00 	lea    0x4(,%rax,4),%rsi
  603590:	00 
  603591:	b8 00 00 00 00       	mov    $0x0,%eax
  603596:	8b 88 80 14 60 00    	mov    0x601480(%rax),%ecx
  60359c:	89 ca                	mov    %ecx,%edx
  60359e:	03 90 80 12 60 00    	add    0x601280(%rax),%edx
  6035a4:	89 90 84 10 60 00    	mov    %edx,0x601084(%rax)
  6035aa:	8b 90 80 18 60 00    	mov    0x601880(%rax),%edx
  6035b0:	0f af ca             	imul   %edx,%ecx
  6035b3:	89 88 80 12 60 00    	mov    %ecx,0x601280(%rax)
  6035b9:	0f af 90 80 10 60 00 	imul   0x601080(%rax),%edx
  6035c0:	89 90 80 16 60 00    	mov    %edx,0x601680(%rax)
  6035c6:	48 83 c0 04          	add    $0x4,%rax
  6035ca:	48 39 f0             	cmp    %rsi,%rax
  6035cd:	75 c7                	jne    603596 <s3251+0x20>
  6035cf:	b8 00 00 00 00       	mov    $0x0,%eax
  6035d4:	c3                   	ret

00000000006035d5 <s1281>:
  6035d5:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6035dc:	85 c0                	test   %eax,%eax
  6035de:	7e 4c                	jle    60362c <s1281+0x57>
  6035e0:	8d 40 ff             	lea    -0x1(%rax),%eax
  6035e3:	48 8d 34 85 04 00 00 	lea    0x4(,%rax,4),%rsi
  6035ea:	00 
  6035eb:	b8 00 00 00 00       	mov    $0x0,%eax
  6035f0:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6035f6:	89 d1                	mov    %edx,%ecx
  6035f8:	0f af 88 80 14 60 00 	imul   0x601480(%rax),%ecx
  6035ff:	8b 90 80 10 60 00    	mov    0x601080(%rax),%edx
  603605:	0f af 90 80 16 60 00 	imul   0x601680(%rax),%edx
  60360c:	01 ca                	add    %ecx,%edx
  60360e:	03 90 80 18 60 00    	add    0x601880(%rax),%edx
  603614:	8d 4a ff             	lea    -0x1(%rdx),%ecx
  603617:	89 88 80 10 60 00    	mov    %ecx,0x601080(%rax)
  60361d:	89 90 80 12 60 00    	mov    %edx,0x601280(%rax)
  603623:	48 83 c0 04          	add    $0x4,%rax
  603627:	48 39 f0             	cmp    %rsi,%rax
  60362a:	75 c4                	jne    6035f0 <s1281+0x1b>
  60362c:	b8 00 00 00 00       	mov    $0x0,%eax
  603631:	c3                   	ret

0000000000603632 <s315>:
  603632:	8b 35 48 da ff ff    	mov    -0x25b8(%rip),%esi        # 601080 <a>
  603638:	c1 e7 03             	shl    $0x3,%edi
  60363b:	85 ff                	test   %edi,%edi
  60363d:	7e 2a                	jle    603669 <s315+0x37>
  60363f:	ba 84 10 60 00       	mov    $0x601084,%edx
  603644:	b8 00 00 00 00       	mov    $0x0,%eax
  603649:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  60364f:	eb 0f                	jmp    603660 <s315+0x2e>
  603651:	8b 0a                	mov    (%rdx),%ecx
  603653:	39 ce                	cmp    %ecx,%esi
  603655:	7d 05                	jge    60365c <s315+0x2a>
  603657:	41 89 c0             	mov    %eax,%r8d
  60365a:	89 ce                	mov    %ecx,%esi
  60365c:	48 83 c2 04          	add    $0x4,%rdx
  603660:	83 c0 01             	add    $0x1,%eax
  603663:	39 f8                	cmp    %edi,%eax
  603665:	75 ea                	jne    603651 <s315+0x1f>
  603667:	eb 06                	jmp    60366f <s315+0x3d>
  603669:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  60366f:	42 8d 04 06          	lea    (%rsi,%r8,1),%eax
  603673:	c3                   	ret

0000000000603674 <s318>:
  603674:	8b 05 06 da ff ff    	mov    -0x25fa(%rip),%eax        # 601080 <a>
  60367a:	c1 f8 1f             	sar    $0x1f,%eax
  60367d:	89 c6                	mov    %eax,%esi
  60367f:	33 35 fb d9 ff ff    	xor    -0x2605(%rip),%esi        # 601080 <a>
  603685:	29 c6                	sub    %eax,%esi
  603687:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60368e:	85 c0                	test   %eax,%eax
  603690:	7e 3b                	jle    6036cd <s318+0x59>
  603692:	8d 78 ff             	lea    -0x1(%rax),%edi
  603695:	48 83 c7 01          	add    $0x1,%rdi
  603699:	b8 00 00 00 00       	mov    $0x0,%eax
  60369e:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  6036a4:	8b 14 85 84 10 60 00 	mov    0x601084(,%rax,4),%edx
  6036ab:	c1 fa 1f             	sar    $0x1f,%edx
  6036ae:	89 d1                	mov    %edx,%ecx
  6036b0:	33 0c 85 84 10 60 00 	xor    0x601084(,%rax,4),%ecx
  6036b7:	29 d1                	sub    %edx,%ecx
  6036b9:	39 f1                	cmp    %esi,%ecx
  6036bb:	7e 05                	jle    6036c2 <s318+0x4e>
  6036bd:	89 ce                	mov    %ecx,%esi
  6036bf:	41 89 c0             	mov    %eax,%r8d
  6036c2:	48 83 c0 01          	add    $0x1,%rax
  6036c6:	48 39 f8             	cmp    %rdi,%rax
  6036c9:	75 d9                	jne    6036a4 <s318+0x30>
  6036cb:	eb 06                	jmp    6036d3 <s318+0x5f>
  6036cd:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  6036d3:	42 8d 04 06          	lea    (%rsi,%r8,1),%eax
  6036d7:	c3                   	ret

00000000006036d8 <s351>:
  6036d8:	8b 0d a2 dd ff ff    	mov    -0x225e(%rip),%ecx        # 601480 <c>
  6036de:	44 8d 04 fd fb ff ff 	lea    -0x5(,%rdi,8),%r8d
  6036e5:	ff 
  6036e6:	45 85 c0             	test   %r8d,%r8d
  6036e9:	7e 4a                	jle    603735 <s351+0x5d>
  6036eb:	b8 80 10 60 00       	mov    $0x601080,%eax
  6036f0:	ba 80 12 60 00       	mov    $0x601280,%edx
  6036f5:	be 00 00 00 00       	mov    $0x0,%esi
  6036fa:	89 cf                	mov    %ecx,%edi
  6036fc:	0f af 3a             	imul   (%rdx),%edi
  6036ff:	01 38                	add    %edi,(%rax)
  603701:	89 cf                	mov    %ecx,%edi
  603703:	0f af 7a 04          	imul   0x4(%rdx),%edi
  603707:	01 78 04             	add    %edi,0x4(%rax)
  60370a:	89 cf                	mov    %ecx,%edi
  60370c:	0f af 7a 08          	imul   0x8(%rdx),%edi
  603710:	01 78 08             	add    %edi,0x8(%rax)
  603713:	89 cf                	mov    %ecx,%edi
  603715:	0f af 7a 0c          	imul   0xc(%rdx),%edi
  603719:	01 78 0c             	add    %edi,0xc(%rax)
  60371c:	89 cf                	mov    %ecx,%edi
  60371e:	0f af 7a 10          	imul   0x10(%rdx),%edi
  603722:	01 78 10             	add    %edi,0x10(%rax)
  603725:	83 c6 05             	add    $0x5,%esi
  603728:	48 83 c0 14          	add    $0x14,%rax
  60372c:	48 83 c2 14          	add    $0x14,%rdx
  603730:	44 39 c6             	cmp    %r8d,%esi
  603733:	7c c5                	jl     6036fa <s351+0x22>
  603735:	b8 00 00 00 00       	mov    $0x0,%eax
  60373a:	c3                   	ret

000000000060373b <s1351>:
  60373b:	c1 e7 03             	shl    $0x3,%edi
  60373e:	85 ff                	test   %edi,%edi
  603740:	7e 22                	jle    603764 <s1351+0x29>
  603742:	b8 00 00 00 00       	mov    $0x0,%eax
  603747:	8b 14 85 80 14 60 00 	mov    0x601480(,%rax,4),%edx
  60374e:	03 14 85 80 12 60 00 	add    0x601280(,%rax,4),%edx
  603755:	89 14 85 80 10 60 00 	mov    %edx,0x601080(,%rax,4)
  60375c:	48 83 c0 01          	add    $0x1,%rax
  603760:	39 c7                	cmp    %eax,%edi
  603762:	7f e3                	jg     603747 <s1351+0xc>
  603764:	b8 00 00 00 00       	mov    $0x0,%eax
  603769:	c3                   	ret

000000000060376a <s452>:
  60376a:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603771:	85 c0                	test   %eax,%eax
  603773:	7e 4d                	jle    6037c2 <s452+0x58>
  603775:	8d 48 ff             	lea    -0x1(%rax),%ecx
  603778:	48 83 c1 01          	add    $0x1,%rcx
  60377c:	ba 00 00 00 00       	mov    $0x0,%edx
  603781:	66 0f ef d2          	pxor   %xmm2,%xmm2
  603785:	f3 0f 2a 14 95 80 12 	cvtsi2ssl 0x601280(,%rdx,4),%xmm2
  60378c:	60 00 
  60378e:	66 0f ef c0          	pxor   %xmm0,%xmm0
  603792:	f3 0f 2a 04 95 80 14 	cvtsi2ssl 0x601480(,%rdx,4),%xmm0
  603799:	60 00 
  60379b:	8d 42 01             	lea    0x1(%rdx),%eax
  60379e:	66 0f ef c9          	pxor   %xmm1,%xmm1
  6037a2:	f3 0f 2a c8          	cvtsi2ss %eax,%xmm1
  6037a6:	f3 0f 59 c1          	mulss  %xmm1,%xmm0
  6037aa:	f3 0f 58 c2          	addss  %xmm2,%xmm0
  6037ae:	f3 0f 2c c0          	cvttss2si %xmm0,%eax
  6037b2:	89 04 95 80 10 60 00 	mov    %eax,0x601080(,%rdx,4)
  6037b9:	48 83 c2 01          	add    $0x1,%rdx
  6037bd:	48 39 ca             	cmp    %rcx,%rdx
  6037c0:	75 bf                	jne    603781 <s452+0x17>
  6037c2:	b8 00 00 00 00       	mov    $0x0,%eax
  6037c7:	c3                   	ret

00000000006037c8 <vif>:
  6037c8:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6037cf:	85 c0                	test   %eax,%eax
  6037d1:	7e 29                	jle    6037fc <vif+0x34>
  6037d3:	8d 40 ff             	lea    -0x1(%rax),%eax
  6037d6:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  6037dd:	00 
  6037de:	b8 00 00 00 00       	mov    $0x0,%eax
  6037e3:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6037e9:	85 d2                	test   %edx,%edx
  6037eb:	7e 06                	jle    6037f3 <vif+0x2b>
  6037ed:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  6037f3:	48 83 c0 04          	add    $0x4,%rax
  6037f7:	48 39 c8             	cmp    %rcx,%rax
  6037fa:	75 e7                	jne    6037e3 <vif+0x1b>
  6037fc:	b8 00 00 00 00       	mov    $0x0,%eax
  603801:	c3                   	ret

0000000000603802 <vpv>:
  603802:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603809:	85 c0                	test   %eax,%eax
  60380b:	7e 25                	jle    603832 <vpv+0x30>
  60380d:	8d 40 ff             	lea    -0x1(%rax),%eax
  603810:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  603817:	00 
  603818:	b8 00 00 00 00       	mov    $0x0,%eax
  60381d:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  603823:	01 90 80 10 60 00    	add    %edx,0x601080(%rax)
  603829:	48 83 c0 04          	add    $0x4,%rax
  60382d:	48 39 c8             	cmp    %rcx,%rax
  603830:	75 eb                	jne    60381d <vpv+0x1b>
  603832:	b8 00 00 00 00       	mov    $0x0,%eax
  603837:	c3                   	ret

0000000000603838 <vtv>:
  603838:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60383f:	85 c0                	test   %eax,%eax
  603841:	7e 2c                	jle    60386f <vtv+0x37>
  603843:	8d 40 ff             	lea    -0x1(%rax),%eax
  603846:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  60384d:	00 
  60384e:	b8 00 00 00 00       	mov    $0x0,%eax
  603853:	8b 90 80 10 60 00    	mov    0x601080(%rax),%edx
  603859:	0f af 90 80 12 60 00 	imul   0x601280(%rax),%edx
  603860:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  603866:	48 83 c0 04          	add    $0x4,%rax
  60386a:	48 39 c8             	cmp    %rcx,%rax
  60386d:	75 e4                	jne    603853 <vtv+0x1b>
  60386f:	b8 00 00 00 00       	mov    $0x0,%eax
  603874:	c3                   	ret

0000000000603875 <vpvtv>:
  603875:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60387c:	85 c0                	test   %eax,%eax
  60387e:	7e 2c                	jle    6038ac <vpvtv+0x37>
  603880:	8d 40 ff             	lea    -0x1(%rax),%eax
  603883:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  60388a:	00 
  60388b:	b8 00 00 00 00       	mov    $0x0,%eax
  603890:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  603896:	0f af 90 80 14 60 00 	imul   0x601480(%rax),%edx
  60389d:	01 90 80 10 60 00    	add    %edx,0x601080(%rax)
  6038a3:	48 83 c0 04          	add    $0x4,%rax
  6038a7:	48 39 c8             	cmp    %rcx,%rax
  6038aa:	75 e4                	jne    603890 <vpvtv+0x1b>
  6038ac:	b8 00 00 00 00       	mov    $0x0,%eax
  6038b1:	c3                   	ret

00000000006038b2 <vpvts>:
  6038b2:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6038b9:	85 c0                	test   %eax,%eax
  6038bb:	7e 28                	jle    6038e5 <vpvts+0x33>
  6038bd:	8d 40 ff             	lea    -0x1(%rax),%eax
  6038c0:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  6038c7:	00 
  6038c8:	b8 00 00 00 00       	mov    $0x0,%eax
  6038cd:	89 f2                	mov    %esi,%edx
  6038cf:	0f af 90 80 12 60 00 	imul   0x601280(%rax),%edx
  6038d6:	01 90 80 10 60 00    	add    %edx,0x601080(%rax)
  6038dc:	48 83 c0 04          	add    $0x4,%rax
  6038e0:	48 39 c8             	cmp    %rcx,%rax
  6038e3:	75 e8                	jne    6038cd <vpvts+0x1b>
  6038e5:	b8 00 00 00 00       	mov    $0x0,%eax
  6038ea:	c3                   	ret

00000000006038eb <vpvpv>:
  6038eb:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  6038f2:	85 c0                	test   %eax,%eax
  6038f4:	7e 2b                	jle    603921 <vpvpv+0x36>
  6038f6:	8d 40 ff             	lea    -0x1(%rax),%eax
  6038f9:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  603900:	00 
  603901:	b8 00 00 00 00       	mov    $0x0,%eax
  603906:	8b 90 80 14 60 00    	mov    0x601480(%rax),%edx
  60390c:	03 90 80 12 60 00    	add    0x601280(%rax),%edx
  603912:	01 90 80 10 60 00    	add    %edx,0x601080(%rax)
  603918:	48 83 c0 04          	add    $0x4,%rax
  60391c:	48 39 c8             	cmp    %rcx,%rax
  60391f:	75 e5                	jne    603906 <vpvpv+0x1b>
  603921:	b8 00 00 00 00       	mov    $0x0,%eax
  603926:	c3                   	ret

0000000000603927 <vtvtv>:
  603927:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  60392e:	85 c0                	test   %eax,%eax
  603930:	7e 33                	jle    603965 <vtvtv+0x3e>
  603932:	8d 40 ff             	lea    -0x1(%rax),%eax
  603935:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  60393c:	00 
  60393d:	b8 00 00 00 00       	mov    $0x0,%eax
  603942:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  603948:	0f af 90 80 14 60 00 	imul   0x601480(%rax),%edx
  60394f:	0f af 90 80 10 60 00 	imul   0x601080(%rax),%edx
  603956:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  60395c:	48 83 c0 04          	add    $0x4,%rax
  603960:	48 39 c8             	cmp    %rcx,%rax
  603963:	75 dd                	jne    603942 <vtvtv+0x1b>
  603965:	b8 00 00 00 00       	mov    $0x0,%eax
  60396a:	c3                   	ret

000000000060396b <vdotr>:
  60396b:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603972:	85 c0                	test   %eax,%eax
  603974:	7e 2f                	jle    6039a5 <vdotr+0x3a>
  603976:	8d 40 ff             	lea    -0x1(%rax),%eax
  603979:	48 8d 34 85 04 00 00 	lea    0x4(,%rax,4),%rsi
  603980:	00 
  603981:	ba 00 00 00 00       	mov    $0x0,%edx
  603986:	b8 00 00 00 00       	mov    $0x0,%eax
  60398b:	8b 8a 80 10 60 00    	mov    0x601080(%rdx),%ecx
  603991:	0f af 8a 80 12 60 00 	imul   0x601280(%rdx),%ecx
  603998:	01 c8                	add    %ecx,%eax
  60399a:	48 83 c2 04          	add    $0x4,%rdx
  60399e:	48 39 f2             	cmp    %rsi,%rdx
  6039a1:	75 e8                	jne    60398b <vdotr+0x20>
  6039a3:	f3 c3                	repz ret
  6039a5:	b8 00 00 00 00       	mov    $0x0,%eax
  6039aa:	c3                   	ret

00000000006039ab <s2710>:
  6039ab:	44 8d 0c fd 00 00 00 	lea    0x0(,%rdi,8),%r9d
  6039b2:	00 
  6039b3:	45 85 c9             	test   %r9d,%r9d
  6039b6:	0f 8e 8d 00 00 00    	jle    603a49 <s2710+0x9e>
  6039bc:	41 8d 41 ff          	lea    -0x1(%r9),%eax
  6039c0:	4c 8d 04 85 04 00 00 	lea    0x4(,%rax,4),%r8
  6039c7:	00 
  6039c8:	b8 00 00 00 00       	mov    $0x0,%eax
  6039cd:	8b 88 80 10 60 00    	mov    0x601080(%rax),%ecx
  6039d3:	8b 90 80 12 60 00    	mov    0x601280(%rax),%edx
  6039d9:	39 d1                	cmp    %edx,%ecx
  6039db:	7e 34                	jle    603a11 <s2710+0x66>
  6039dd:	8b b8 80 16 60 00    	mov    0x601680(%rax),%edi
  6039e3:	0f af d7             	imul   %edi,%edx
  6039e6:	01 ca                	add    %ecx,%edx
  6039e8:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  6039ee:	41 83 f9 0a          	cmp    $0xa,%r9d
  6039f2:	7e 0b                	jle    6039ff <s2710+0x54>
  6039f4:	0f af ff             	imul   %edi,%edi
  6039f7:	01 b8 80 14 60 00    	add    %edi,0x601480(%rax)
  6039fd:	eb 41                	jmp    603a40 <s2710+0x95>
  6039ff:	0f af b8 80 18 60 00 	imul   0x601880(%rax),%edi
  603a06:	83 c7 01             	add    $0x1,%edi
  603a09:	89 b8 80 14 60 00    	mov    %edi,0x601480(%rax)
  603a0f:	eb 2f                	jmp    603a40 <s2710+0x95>
  603a11:	8b 90 80 18 60 00    	mov    0x601880(%rax),%edx
  603a17:	0f af d2             	imul   %edx,%edx
  603a1a:	8d 3c 11             	lea    (%rcx,%rdx,1),%edi
  603a1d:	89 b8 80 12 60 00    	mov    %edi,0x601280(%rax)
  603a23:	85 f6                	test   %esi,%esi
  603a25:	7e 13                	jle    603a3a <s2710+0x8f>
  603a27:	8b 90 80 16 60 00    	mov    0x601680(%rax),%edx
  603a2d:	0f af d2             	imul   %edx,%edx
  603a30:	01 ca                	add    %ecx,%edx
  603a32:	89 90 80 14 60 00    	mov    %edx,0x601480(%rax)
  603a38:	eb 06                	jmp    603a40 <s2710+0x95>
  603a3a:	01 90 80 14 60 00    	add    %edx,0x601480(%rax)
  603a40:	48 83 c0 04          	add    $0x4,%rax
  603a44:	4c 39 c0             	cmp    %r8,%rax
  603a47:	75 84                	jne    6039cd <s2710+0x22>
  603a49:	b8 00 00 00 00       	mov    $0x0,%eax
  603a4e:	c3                   	ret

0000000000603a4f <s453>:
  603a4f:	8d 34 fd 00 00 00 00 	lea    0x0(,%rdi,8),%esi
  603a56:	85 f6                	test   %esi,%esi
  603a58:	7e 26                	jle    603a80 <s453+0x31>
  603a5a:	01 f6                	add    %esi,%esi
  603a5c:	ba 00 00 00 00       	mov    $0x0,%edx
  603a61:	b8 00 00 00 00       	mov    $0x0,%eax
  603a66:	83 c0 02             	add    $0x2,%eax
  603a69:	89 c1                	mov    %eax,%ecx
  603a6b:	0f af 8a 80 12 60 00 	imul   0x601280(%rdx),%ecx
  603a72:	89 8a 80 10 60 00    	mov    %ecx,0x601080(%rdx)
  603a78:	48 83 c2 04          	add    $0x4,%rdx
  603a7c:	39 f0                	cmp    %esi,%eax
  603a7e:	75 e6                	jne    603a66 <s453+0x17>
  603a80:	b8 00 00 00 00       	mov    $0x0,%eax
  603a85:	c3                   	ret

0000000000603a86 <stacktest>:
  603a86:	8d 04 fd 00 00 00 00 	lea    0x0(,%rdi,8),%eax
  603a8d:	85 c0                	test   %eax,%eax
  603a8f:	7e 28                	jle    603ab9 <stacktest+0x33>
  603a91:	8d 40 ff             	lea    -0x1(%rax),%eax
  603a94:	48 8d 0c 85 04 00 00 	lea    0x4(,%rax,4),%rcx
  603a9b:	00 
  603a9c:	b8 00 00 00 00       	mov    $0x0,%eax
  603aa1:	8b b0 80 12 60 00    	mov    0x601280(%rax),%esi
  603aa7:	8d 56 01             	lea    0x1(%rsi),%edx
  603aaa:	89 90 80 10 60 00    	mov    %edx,0x601080(%rax)
  603ab0:	48 83 c0 04          	add    $0x4,%rax
  603ab4:	48 39 c8             	cmp    %rcx,%rax
  603ab7:	75 e8                	jne    603aa1 <stacktest+0x1b>
  603ab9:	b8 00 00 00 00       	mov    $0x0,%eax
  603abe:	c3                   	ret

0000000000603abf <s176>:
  603abf:	85 ff                	test   %edi,%edi
  603ac1:	7e 4b                	jle    603b0e <s176+0x4f>
  603ac3:	41 b9 80 14 60 00    	mov    $0x601480,%r9d
  603ac9:	44 8d 47 ff          	lea    -0x1(%rdi),%r8d
  603acd:	41 89 fa             	mov    %edi,%r10d
  603ad0:	eb 2b                	jmp    603afd <s176+0x3e>
  603ad2:	48 63 c8             	movslq %eax,%rcx
  603ad5:	41 89 fb             	mov    %edi,%r11d
  603ad8:	44 0f af 1c 8d 80 12 	imul   0x601280(,%rcx,4),%r11d
  603adf:	60 00 
  603ae1:	44 01 1a             	add    %r11d,(%rdx)
  603ae4:	48 83 c2 04          	add    $0x4,%rdx
  603ae8:	83 c0 01             	add    $0x1,%eax
  603aeb:	39 f0                	cmp    %esi,%eax
  603aed:	75 e3                	jne    603ad2 <s176+0x13>
  603aef:	49 83 c1 04          	add    $0x4,%r9
  603af3:	41 83 e8 01          	sub    $0x1,%r8d
  603af7:	41 83 f8 ff          	cmp    $0xffffffff,%r8d
  603afb:	74 11                	je     603b0e <s176+0x4f>
  603afd:	41 8b 39             	mov    (%r9),%edi
  603b00:	ba 80 10 60 00       	mov    $0x601080,%edx
  603b05:	43 8d 34 10          	lea    (%r8,%r10,1),%esi
  603b09:	44 89 c0             	mov    %r8d,%eax
  603b0c:	eb c4                	jmp    603ad2 <s176+0x13>
  603b0e:	b8 00 00 00 00       	mov    $0x0,%eax
  603b13:	c3                   	ret

0000000000603b14 <main>:
  603b14:	b8 00 00 00 00       	mov    $0x0,%eax
  603b19:	c3                   	ret
