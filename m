Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513670;
	b=OuBMLEGN+xmiRB8SjBkCSGeuSgybfsA3LK/jPwqW0FFueZu9K/mZbYzJHvsmqGlSM1i1
	 l53Exs0aOfrC8jpptfo3msPxlq9IxPZEJJ+sjU6Rmd50xjdq2Rsupc1FSeZnkWXpMj1pV
	 /J7bIqJuhsGTcuEKXZsdp/AyndyawEtgKC1Zm1jaDbkyFfof2yTnmS4y+y5PyVw2bUZxH
	 gKYzriImNqi36wfaIDhMT0KssB7nZP+Xt0ksAVqxzrPZV45fL0zJFf3fSDLahMxE/tfgf
	 ghqTL40bC5/s0EdhsMP7nDIRDR/ABGe/dxE/0b5F98HiOEQ9663EUjnqpjaif7bA/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513670;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LuSftkzbi9TcVX48wfbQ4bFQF+qOQt3zMYBuTKeSzvA=;
	b=EPQXKADFtTKZ/K1P5T6qG7iog7yl0UliQQgvcK7gY0eXCKV9E3ALLCmSORt4PX/9X56N
	 LcSNzEg1qf2kchSY1GVRo36sGwbLcY2rexnmLSYyNYBtniYFySaaEN3x8sH9/6OUz/807
	 lLTLNJ+FznPCtQ0ZotlhW2J/oDoFGhakBjluKvv88UUMGyrvttNqXkIqd3lYHHGpP5852
	 TrF0fybOgrLmD7kLH8aScp5q1fyEUZVc0NjxM0TMWtyRcQIdsa02VYS1flbd5METZLymv
	 pfoMhnKKpxB1i7cJ43RecxyA3sv3c2Db2enQv5ZOQpHpV6mZn8HBkhN676zHT1crYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KByekYct;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EE6606A335
	for <oe-lkp@lists.linux.dev>; Tue, 29 Dec 2026 03:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EE6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KByekYct
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798513668; x=1830049668;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=LuSftkzbi9TcVX48wfbQ4bFQF+qOQt3zMYBuTKeSzvA=;
  b=KByekYctL4DyeoXC9s8pMd9IoPRfwHPFonQQvP1si+rdv1B50VJl1YAL
   opaWTQTiKAcYde1vcSy23c2CMcaHSSVQi7MvHUcExGNjcggaolAaRxYEm
   6U9yoNytc9dqa8XCTzvvbwCB88hbN8gqP97Z4nw97oVuY6e5IpxDYoBvJ
   bFXK4IPkMfEnEDHvfkO4HCqcSbe2USb1TvwYz4ZeLqIUWOZiuMEANlTT3
   LnIbeAdtdt2HHjaPwrtEp0in05BTFrKnIlZUb/C+JfBH6VC/KqptPxaSq
   jajop41B3aO34x7mxwQaV9m5i/WRVUw3rJbGmHkaw7vTwpTUqEx1T3HOh
   g==;
X-CSE-ConnectionGUID: Jw8ojxsvS7ayEzh1nQ4ZBg==
X-CSE-MsgGUID: NNxYuSOQRhKAhHcomiu7SA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7387833"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7387833"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:07:35 -0800
X-CSE-ConnectionGUID: gxI7sFnWS4WsD+XRBuA3Hg==
X-CSE-MsgGUID: 3xUXKWsQQDSP3tuNQnrXEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20664050"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:07:32 -0800
Date: Tue, 29 Dec 2026 11:07:28 +0800
From: kernel test robot <yi1.lai@intel.com>
To: jipinghuang <jipihuan@qti.qualcomm.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-pm@vger.kernel.org,
	rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
	lukasz.luba@arm.com, pxiao@qti.qualcomm.com, manaf@qualcomm.com,
	m@qti.qualcomm.com, jipinghuang <jipihuan@qti.qualcomm.com>,
	yi1.lai@intel.com
Subject: Re: [PATCH] thermal: step_wise: Honor trip hysteresis when releasing
 mitigation
Message-ID: <20261229104846.7fdd65b2-lkp@intel.com>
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
In-Reply-To: <20261223102412.3404975-1-jipihuan@qti.qualcomm.com>


Hello,

kernel test robot noticed "Oops:general_protection_fault,probably_for_non-canonical_address#:#[##]SMP_KASAN_PTI" on:

commit: 094394513952884663954ad73766eb68bf19fe9d ("[PATCH] thermal: step_wise: Honor trip hysteresis when releasing mitigation")
url: https://github.com/intel-lab-lkp/linux/commits/jipinghuang/thermal-step_wise-Honor-trip-hysteresis-when-releasing-mitigation/20261223-022412
base: https://git.kernel.org/cgit/linux/kernel/git/rafael/linux-pm.git thermal patch link: https://lore.kernel.org/all/20261223102412.3404975-1-jipihuan@qti.qualcomm.com/
patch subject: [PATCH] thermal: step_wise: Honor trip hysteresis when releasing mitigation

in testcase: blktests
version: blktests-x86_64-3b78362-1_20261217
with following parameters:

	test: loop-group-00


config: x86_64-rhel-9.9-func
compiler: gcc-14
test machine: 4 threads Intel(R) Core(TM) i5-6500 CPU @ 3.20GHz (Skylake) with 32G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261229104846.7fdd65b2-lkp@intel.com


[    5.026106][    T1] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000080: 0000 [#1] SMP KASAN PTI
[    5.026108][    T1] KASAN: null-ptr-deref in range [0x0000000000000400-0x0000000000000407]
[    5.959121][   T10] tsc: Refined TSC clocksource calibration: 3192.006 MHz
[    5.959154][   T10] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2e02ca5091a, max_idle_ns: 440795219104 ns
[    5.959167][    T1] CPU: 1 UID: 0 PID: 1 Comm: swapper/0 Not tainted 7.4.0-rc7+ #1 PREEMPTLAZY 
[    5.959167][    T1] Hardware name: Dell Inc. OptiPlex 7040/0Y7WYT, BIOS 1.8.1 12/05/2017
[    5.959167][    T1] RIP: 0010:get_target_state (kbuild/src/drivers/thermal/gov_step_wise.c:38)
[    5.959167][    T1] Code: 48 c1 ea 03 80 3c 02 00 0f 85 65 03 00 00 48 b8 00 00 00 00 00 fc ff df 4c 8b 7b 18 49 8d bf 00 04 00 00 48 89 fa 48 c1 ea 03 <0f> b6 04 02 84 c0 74 08 3c 03 0f 8e 06 03 00 00 48 8d bd 40 03 00
All code
========
   0:	48 c1 ea 03          	shr    $0x3,%rdx
   4:	80 3c 02 00          	cmpb   $0x0,(%rdx,%rax,1)
   8:	0f 85 65 03 00 00    	jne    0x373
   e:	48 b8 00 00 00 00 00 	movabs $0xdffffc0000000000,%rax
  15:	fc ff df 
  18:	4c 8b 7b 18          	mov    0x18(%rbx),%r15
  1c:	49 8d bf 00 04 00 00 	lea    0x400(%r15),%rdi
  23:	48 89 fa             	mov    %rdi,%rdx
  26:	48 c1 ea 03          	shr    $0x3,%rdx
  2a:*	0f b6 04 02          	movzbl (%rdx,%rax,1),%eax		<-- trapping instruction
  2e:	84 c0                	test   %al,%al
  30:	74 08                	je     0x3a
  32:	3c 03                	cmp    $0x3,%al
  34:	0f 8e 06 03 00 00    	jle    0x340
  3a:	48                   	rex.W
  3b:	8d                   	.byte 0x8d
  3c:	bd                   	.byte 0xbd
  3d:	40 03 00             	rex add (%rax),%eax

Code starting with the faulting instruction ===========================================
   0:	0f b6 04 02          	movzbl (%rdx,%rax,1),%eax
   4:	84 c0                	test   %al,%al
   6:	74 08                	je     0x10
   8:	3c 03                	cmp    $0x3,%al
   a:	0f 8e 06 03 00 00    	jle    0x316
  10:	48                   	rex.W
  11:	8d                   	.byte 0x8d
  12:	bd                   	.byte 0xbd
  13:	40 03 00             	rex add (%rax),%eax
[    5.959167][    T1] RSP: 0000:ffffc90000037568 EFLAGS: 00010202
[    5.959167][    T1] RAX: dffffc0000000000 RBX: ffff888111019e00 RCX: 0000000000000000
[    5.959167][    T1] RDX: 0000000000000080 RSI: 0000000000000001 RDI: 0000000000000400
[    5.959167][    T1] RBP: ffff888110fc2800 R08: 34f72c234f72c235 R09: ffff888112130400
[    5.959167][    T1] R10: ffff8881121302f0 R11: ffffffff82035d50 R12: 1ffff92000006eae
[    5.959167][    T1] R13: 0000000000000000 R14: 0000000000000001 R15: 0000000000000000
[    5.959167][    T1] FS:  0000000000000000(0000) GS:ffff88873751d000(0000) knlGS:0000000000000000
[    5.959167][    T1] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[    5.959167][    T1] CR2: 0000000000000000 CR3: 000000081aa72001 CR4: 00000000003706f0
[    5.959167][    T1] Call Trace:
[    5.959167][    T1]  <TASK>
[    5.959167][    T1]  ? fair_share_manage (gov_fair_share.c:?)
[    5.959167][    T1]  ? thermal_trip_is_bound_to_cdev (kbuild/src/drivers/thermal/thermal_helpers.c:49)
[    5.959167][    T1]  thermal_zone_trip_update (kbuild/src/drivers/thermal/gov_step_wise.c:106)
[    5.959167][    T1]  ? thermal_zone_set_trip_temp (kbuild/src/drivers/thermal/thermal_core.c:299)


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261229/20261229104846.7fdd65b2-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

