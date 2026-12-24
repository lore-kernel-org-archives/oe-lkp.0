Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106023;
	b=kQKXTzQne7S3IYZinVaV5yMHsEGBbFun7I6cy5DoERZJCqQr8c1COEOqLCnmgdwCJsvd
	 zENX/3fO0faz5PnDB77D+pJO3cBMv7bSMoRlorh1vUDAi23BxoDhW25/VrB1kIaKDhtzt
	 Z9stXLpH3p9Cts9i3r+q+mj+QZynDCXtjh1+GOdB8MZQiuPljtcdzsQhmeU72Tr9MyeId
	 +U/sxffbRUROGOQE3+Dd4lK+FFZJLLLMchRvcVp4t4TU5LCY0krcSxmuPSTog3//nNHBn
	 by6ZiX0XsT+a5wkLRnIItysbfz3wOtGhUhzelRKkyy7ROUUbAl5csW7P/Kdx9WMsJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=sXiB78YB3Otcl9+IvpfL232hkcl6gDvZvRp9eq32ebg=;
	b=iYpBQCxsbEubOQegWmYsu93OP3/+FTbafpMCajl48ozZ26QrtWdGo4ID8pbQQXXnfKKf
	 rXXH1jal+IxmRDf34HAw5VIcAgTqDQ+akFIgGWC4/O+MQzqPtQKUzOhy6xCnS57/Q3ITo
	 8L2+dagm3q64sZroUhT889p+EtfAPgFuhMs6wi8+Mutjfz+Gf+aceUNU4CXbNe0nAWvst
	 fS/zWEz1hKI+N0PQHhvFphvGKJk5BZhSmpYcsFA83J0QIVMLB5ML40Wscz0yAz+5/k0qs
	 9b90cGZJSU2OpcJJTtTbMLDG58rmY5NFQsIlaVmNGVmrPWZrLFGb+OVIZKt2Zvznfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIpp2sMI;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F24606A31A
	for <oe-lkp@lists.linux.dev>; Thu, 24 Dec 2026 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIpp2sMI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798106023; x=1829642023;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sXiB78YB3Otcl9+IvpfL232hkcl6gDvZvRp9eq32ebg=;
  b=BIpp2sMI9tE9libExfpu8lh8fps4TYYRcQEFDcy7OU9UmcaQjCLwWgci
   f+IZGLozUyyYtTlBq2Ru8+MX2Gt6cLFjuLHQwGmEx+qlX3W2GL7pFo5EK
   /t0nbPVn0ro9R9V7ox5FAvAnUvxgb+iSAe6nIP28BU+BujjeWxStIx2sp
   WKik0IBaXDgRhwHbEDft6wmW5UkaJYIUEWlx0GfymLGYJHkaEVtL+ECTm
   P7JVggm7xjLLCjYDqnQEXmIV8Ukt3AJ+lfmhMASY7rAqf738uQjdGeX4W
   vQT9PLIo9b1ZlwgApf6GFZQKxqz2rJboSd7Dpm1cH/eUfEpoquxM8B5Vl
   w==;
X-CSE-ConnectionGUID: uyhYbTrgTeOWBqtyXr08wg==
X-CSE-MsgGUID: EzEv/+VhSMWJvLlBpvd15w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7190834"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7190834"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:53:43 -0800
X-CSE-ConnectionGUID: Q4yAlW2rRkClSSksPfCLAw==
X-CSE-MsgGUID: OEHKSNRbQf+Owoy1FKad3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="20189405"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:53:25 -0800
Date: Thu, 24 Dec 2026 17:53:12 +0800
From: kernel test robot <yi1.lai@intel.com>
To: linux+lkp@weissschuh.net
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, yi1.lai@intel.com
Subject: [thomas-weissschuh:b4/timekeeping-tz-update] c8bcb2096e:
 BUG:kernel_NULL_pointer_dereference,address
Message-ID: <20261224172812.6d59719a-lkp@intel.com>
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline



Hello,

kernel test robot noticed "BUG:kernel_NULL_pointer_dereference,address" on:

commit: c8bcb2096e44252462bc5f5d83ae18c2f4e000cb ("settimeofday syscall") https://git.kernel.org/cgit/linux/kernel/git/thomas.weissschuh/linux.git b4/timekeeping-tz-update

in testcase: boot

config: i386-randconfig-013-20260625
compiler: gcc-14
test machine: qemu-system-i386 -enable-kvm -cpu SandyBridge -smp 4 -m 4G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261224172812.6d59719a-lkp@intel.com


[   14.282180][    T1] BUG: kernel NULL pointer dereference, address: 00000000
[   14.285977][    T1] #PF: supervisor read access in kernel mode
[   14.289837][    T1] #PF: error_code(0x0000) - not-present page
[   14.294144][    T1] *pde = 00000000 
[   14.296831][    T1] Oops: Oops: 0000 [#1] SMP
[   14.300050][    T1] CPU: 3 UID: 0 PID: 1 Comm: systemd Tainted: G                T   7.4.0-rc1+ #1 PREEMPT  f16e24706a6b32fb0b722f5503e58e418a451ad5
[   14.314196][    T1] Tainted: [T]=RANDSTRUCT
[   14.322071][    T1] EIP: do_settimeofday64_tz (time/timekeeping.c:1725)
[   14.326176][    T1] Code: ff ff 8d b6 00 00 00 00 e8 0b 2a b8 01 eb d1 2e 8d b4 26 00 00 00 00 90 55 89 e5 57 bf ea ff ff ff 56 89 d6 53 89 c3 83 ec 38 <8b> 10 8b 40 04 85 c0 0f 88 41 01 00 00 81 7b 08 ff c9 9a 3b 0f 87
All code
========
   0:	ff                   	(bad)
   1:	ff 8d b6 00 00 00    	decl   0xb6(%rbp)
   7:	00 e8                	add    %ch,%al
   9:	0b 2a                	or     (%rdx),%ebp
   b:	b8 01 eb d1 2e       	mov    $0x2ed1eb01,%eax
  10:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  17:	90                   	nop
  18:	55                   	push   %rbp
  19:	89 e5                	mov    %esp,%ebp
  1b:	57                   	push   %rdi
  1c:	bf ea ff ff ff       	mov    $0xffffffea,%edi
  21:	56                   	push   %rsi
  22:	89 d6                	mov    %edx,%esi
  24:	53                   	push   %rbx
  25:	89 c3                	mov    %eax,%ebx
  27:	83 ec 38             	sub    $0x38,%esp
  2a:*	8b 10                	mov    (%rax),%edx		<-- trapping instruction
  2c:	8b 40 04             	mov    0x4(%rax),%eax
  2f:	85 c0                	test   %eax,%eax
  31:	0f 88 41 01 00 00    	js     0x178
  37:	81 7b 08 ff c9 9a 3b 	cmpl   $0x3b9ac9ff,0x8(%rbx)
  3e:	0f                   	.byte 0xf
  3f:	87                   	.byte 0x87

Code starting with the faulting instruction ===========================================
   0:	8b 10                	mov    (%rax),%edx
   2:	8b 40 04             	mov    0x4(%rax),%eax
   5:	85 c0                	test   %eax,%eax
   7:	0f 88 41 01 00 00    	js     0x14e
   d:	81 7b 08 ff c9 9a 3b 	cmpl   $0x3b9ac9ff,0x8(%rbx)
  14:	0f                   	.byte 0xf
  15:	87                   	.byte 0x87
[   14.348245][    T1] EAX: 00000000 EBX: 00000000 ECX: 00000019 EDX: 40655f70
[   14.353703][    T1] ESI: 40655f70 EDI: ffffffea EBP: 40655f54 ESP: 40655f10
[   14.359126][    T1] DS: 007b ES: 007b FS: 00d8 GS: 0033 SS: 0068 EFLAGS: 00210202
[   14.366043][    T1] CR0: 80050033 CR2: 00000000 CR3: 187ee000 CR4: 00040690
[   14.370118][    T1] Call Trace:
[   14.371987][    T1]  ? security_capable (security.c:674 (discriminator 8))
[   14.374743][    T1]  ? capable (capability.c:341 (discriminator 1) capability.c:362 (discriminator 1) capability.c:415 (discriminator 1))
[   14.376984][    T1]  ? do_sys_settimeofday64 (time/time.c:189)
[   14.379961][    T1]  ? __ia32_sys_settimeofday (time/time.c:216 (discriminator 8) time/time.c:192 (discriminator 8) time/time.c:192 (discriminator 8))
[   14.383035][    T1]  ? do_int80_syscall_32 (x86/entry/syscall_32.c:247 (discriminator 65))
[   14.385929][    T1]  ? entry_INT80_32 (x86/entry/entry_32.S:940)
[   14.389235][    T1]  ? ia32_sys_call (kbuild/obj/consumer/i386-randconfig-013-20260625/./arch/x86/include/generated/asm/syscalls_32.h:80)
[   14.394429][    T1]  ? do_int80_syscall_32 (x86/entry/syscall_32.c:79 x86/entry/syscall_32.c:250)
[   14.399084][    T1]  ? entry_INT80_32 (x86/entry/entry_32.S:940)
[   14.403992][    T1] Modules linked in:
[   14.407303][    T1] CR2: 0000000000000000
[   14.411749][    T1] ---[ end trace 0000000000000000 ]---
[   14.416378][    T1] EIP: do_settimeofday64_tz (time/timekeeping.c:1725)
[   14.439903][    T1] Code: ff ff 8d b6 00 00 00 00 e8 0b 2a b8 01 eb d1 2e 8d b4 26 00 00 00 00 90 55 89 e5 57 bf ea ff ff ff 56 89 d6 53 89 c3 83 ec 38 <8b> 10 8b 40 04 85 c0 0f 88 41 01 00 00 81 7b 08 ff c9 9a 3b 0f 87
All code
========
   0:	ff                   	(bad)
   1:	ff 8d b6 00 00 00    	decl   0xb6(%rbp)
   7:	00 e8                	add    %ch,%al
   9:	0b 2a                	or     (%rdx),%ebp
   b:	b8 01 eb d1 2e       	mov    $0x2ed1eb01,%eax
  10:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  17:	90                   	nop
  18:	55                   	push   %rbp
  19:	89 e5                	mov    %esp,%ebp
  1b:	57                   	push   %rdi
  1c:	bf ea ff ff ff       	mov    $0xffffffea,%edi
  21:	56                   	push   %rsi
  22:	89 d6                	mov    %edx,%esi
  24:	53                   	push   %rbx
  25:	89 c3                	mov    %eax,%ebx
  27:	83 ec 38             	sub    $0x38,%esp
  2a:*	8b 10                	mov    (%rax),%edx		<-- trapping instruction
  2c:	8b 40 04             	mov    0x4(%rax),%eax
  2f:	85 c0                	test   %eax,%eax
  31:	0f 88 41 01 00 00    	js     0x178
  37:	81 7b 08 ff c9 9a 3b 	cmpl   $0x3b9ac9ff,0x8(%rbx)
  3e:	0f                   	.byte 0xf
  3f:	87                   	.byte 0x87

Code starting with the faulting instruction ===========================================
   0:	8b 10                	mov    (%rax),%edx
   2:	8b 40 04             	mov    0x4(%rax),%eax
   5:	85 c0                	test   %eax,%eax
   7:	0f 88 41 01 00 00    	js     0x14e
   d:	81 7b 08 ff c9 9a 3b 	cmpl   $0x3b9ac9ff,0x8(%rbx)
  14:	0f                   	.byte 0xf
  15:	87                   	.byte 0x87


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261224/20261224172812.6d59719a-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

