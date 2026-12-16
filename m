Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384514;
	b=TF+wjj/16W7Bm/b2Fjh0YIVQMueEbPGzQTGrtO6zvJ9uNneMZcOH00MEe6/DfA9phHsM
	 Nq/YoiIjqD28aK2RumWHjsVEDJ5WinBEfwcesBp/SebW5VG4zB1vxFeYjU79Kzwh5USlF
	 /EpeDyrnBnRAN5/mwR6YeyNTvuGbmOZzyXQBfNtZlRF+MpPItO6gwlhE/t2TLj7ER2omc
	 i4BQkXoc8308Le4gJ2NCuUDmJWdgs2cb0Ch9c119BgG3UHaGsqnEEUh8Aud0OSEsDUVBX
	 PkDezgKCF5Ef9mDTaAZ4iJOQ5xbVPtJhEuUgiA6oG85jlCdf4YLmQhEccRvVK/hKp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=9HIUNBxfpeb+754tmS2DFytwKjZm69lMkGy3bncnKos=;
	b=W0XyuqNTA9gu13GWmtlZQZ69MVWP1CRGYZl+HQ8VXgxa3F9gp3aOKmJq/DQPfWneMZR2
	 BQ7sXhLPyQRPgRjn1A38Ke3GhiBCLu7YzKYYSxAbZyZ2N1nSiLw+uc5xbmHo8uQmyzG39
	 qJ09/3+DHhmMMZhPEQ88lHg24ajgOLt8xYIIpIqYKkDJIqIIGDuijtG7rmNNdWyf30YG/
	 Grn/PrRPV0l09xY+g9c6sVYSPU7svEB0RJN51DOX961O/SJnqs9tp+d5vuv3xdo1VVTVH
	 rhoN6M3k2JdMb6qolYWHwRsb4OLdlT1vfebG5niTBC0pXs909MbRSnLf59xYR9G1aXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oBOJ6CCe;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91B4606A31D
	for <oe-lkp@lists.linux.dev>; Wed, 16 Dec 2026 01:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oBOJ6CCe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797384514; x=1828920514;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=9HIUNBxfpeb+754tmS2DFytwKjZm69lMkGy3bncnKos=;
  b=oBOJ6CCeBLB4cVQMUBnNLwwRCFtgxYaORc8UfH2DJWh+S74EeAcatWla
   TyPzWP29aE+VfPfL2PKODeWnL1W5HwhcbmBg/e+M4PbfKlWutY+MqddZU
   fL5hB4Jb3XTXC3/b4NhveLAZfIp59rxQFaZ96DYcTCpLbE/oicZoeEtFC
   o83TlZ44ZfQ5uCF0F7JirpX8nirH8A8I1VBldkatFAQf3GF3LdegGEA98
   LteYufGqNzvcyJbeK7APzVQk4oVGXHJsn7+uytIJ5DXuLh6vAFb0DWqqi
   HgtSCiavpT4YjAkjn46j6bI7duF5dGj2RdeF2DWKWjQQIP2lKtFpjdUXI
   g==;
X-CSE-ConnectionGUID: dNi5TGyBSSGMu1CWB5FokQ==
X-CSE-MsgGUID: as4Hh9P7Q+aeRRvMz4z4Xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6321621"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6321621"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:28:28 -0800
X-CSE-ConnectionGUID: qUyB9d2oR0m6Rg1pUJGLnA==
X-CSE-MsgGUID: //Ao3GTCQOCpToSHBY7rOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17669567"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:28:27 -0800
Date: Wed, 16 Dec 2026 09:28:23 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Jim Cromie <jim.cromie@gmail.com>,
	=?utf-8?Q?=C5=81ukasz?= Bartosik <ukaszb@chromium.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, yi1.lai@intel.com
Subject: [jimc:dyndbg-maple-clean] [dyndbg]  6dde7e5ffc:
 WARNING:at_lib/dynamic_debug.c:#ddebug_condense_sites
Message-ID: <20261216021813.889cab55-lkp@intel.com>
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

kernel test robot noticed "WARNING:at_lib/dynamic_debug.c:#ddebug_condense_sites" on:

commit: 6dde7e5ffc5edc320a205c337aaa9915fce62d18 ("dyndbg: Save _ddebug_site fields into a maple-tree") https://github.com/jimc/linux.git dyndbg-maple-clean

in testcase: boot

config: i386-randconfig-2008-20261214
compiler: clang-23
test machine: qemu-system-i386 -enable-kvm -cpu Haswell-noTSX,enforce,lm=off -smp 4 -m 4G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261216021813.889cab55-lkp@intel.com


[    0.530078][    T1] ------------[ cut here ]------------
[    0.531930][    T1] WARNING: lib/dynamic_debug.c:1823 at ddebug_condense_sites+0x5d6/0x600, CPU#0: swapper/0/1
[    0.534348][    T1] Modules linked in:
[    0.535679][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc6+ #1 PREEMPT(full)
[    0.538440][    T1] Tainted: [T]=RANDSTRUCT
[    0.539931][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    0.542479][    T1] EIP: ddebug_condense_sites (dynamic_debug.c:1738)
[    0.543973][    T1] Code: e8 4f 52 6b ff 89 d9 89 fa 83 c4 10 e9 83 fe ff ff 50 56 68 de e4 9b 51 68 16 96 a7 51 e8 32 52 6b ff 83 c4 10 e9 85 fe ff ff <0f> 0b e9 b8 fe ff ff 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
All code
========
   0:	e8 4f 52 6b ff       	call   0xffffffffff6b5254
   5:	89 d9                	mov    %ebx,%ecx
   7:	89 fa                	mov    %edi,%edx
   9:	83 c4 10             	add    $0x10,%esp
   c:	e9 83 fe ff ff       	jmp    0xfffffffffffffe94
  11:	50                   	push   %rax
  12:	56                   	push   %rsi
  13:	68 de e4 9b 51       	push   $0x519be4de
  18:	68 16 96 a7 51       	push   $0x51a79616
  1d:	e8 32 52 6b ff       	call   0xffffffffff6b5254
  22:	83 c4 10             	add    $0x10,%esp
  25:	e9 85 fe ff ff       	jmp    0xfffffffffffffeaf
  2a:*	0f 0b                	ud2		<-- trapping instruction
  2c:	e9 b8 fe ff ff       	jmp    0xfffffffffffffee9
  31:	90                   	nop
  32:	90                   	nop
  33:	90                   	nop
  34:	90                   	nop
  35:	90                   	nop
  36:	90                   	nop
  37:	90                   	nop
  38:	90                   	nop
  39:	90                   	nop
  3a:	90                   	nop
  3b:	90                   	nop
  3c:	90                   	nop
  3d:	90                   	nop
  3e:	90                   	nop
  3f:	90                   	nop

Code starting with the faulting instruction ===========================================
   0:	0f 0b                	ud2
   2:	e9 b8 fe ff ff       	jmp    0xfffffffffffffebf
   7:	90                   	nop
   8:	90                   	nop
   9:	90                   	nop
   a:	90                   	nop
   b:	90                   	nop
   c:	90                   	nop
   d:	90                   	nop
   e:	90                   	nop
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
[    0.549911][    T1] EAX: aaaaceb9 EBX: aaaaceb9 ECX: 41973c74 EDX: 00000000
[    0.551971][    T1] ESI: 41973c74 EDI: 52370b40 EBP: 41973c48 ESP: 41973c1c
[    0.554363][    T1] DS: 007b ES: 007b FS: 00d8 GS: 0000 SS: 0068 EFLAGS: 00010203
[    0.556744][    T1] CR0: 80050033 CR2: ffd3b000 CR3: 126a7000 CR4: 001506d0
[    0.559106][    T1] Call Trace:
[    0.560324][    T1]  ? up_write (locking/rwsem.c:1687)
[    0.561775][    T1]  ? blocking_notifier_chain_register (notifier.c:318)
[    0.563849][    T1]  ? dynamic_debug_init (dynamic_debug.c:2108)
[    0.565171][    T1]  ? local_clock (sched/clock.c:321)
[    0.566662][    T1]  ? add_device_randomness (linux/spinlock.h:425 char/random.c:936)

The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261216/20261216021813.889cab55-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

