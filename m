Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683781;
	b=JZMgr0SfZjpxn7kEwNWIRIHWxK4ZoW8IerXIXNGNyHxHuoAwoBazWEC7NQeNwTS43HZg
	 Jl/9HDLtGNga0OpPgPOPRBQwnGDNAd7BOS2gLaq0H7BbP9kRnpwMgIIa/XZFBuQtoZcxo
	 FwzxbR7FpaBGPSwWiipX7OLrEBeY6NLXrd+zjLzOJMArlrBoVp/A6kbrQYUIxPjZL1oq0
	 8jOh1RL7WAnwisZrbYeNlqGloPiNaBjKBGXwvi+UcbwUmLNiUUcXlKo0c/4xPfe1A4ufP
	 HstdBZFDYZNUmM7H6RT/kVcibbWJKQFPwKQIQRRKsHVY/QNdxh+pnzE8WMk5sXx/CAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683781;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=KjTtWV2000tEVBMEpayf8iX0IEqfpzizu4A8a9iNTEc=;
	b=ygxP28P6daW19Tix9x4g6RAzBLGHNbMdQW1T1bMAYxkGZP7UhlF09xLVDzVw54gKwYOt
	 Rxv7nYDfDs0XB9HcffLwG1nPi/63h+cS9JMgbn8kI+JZqyftmg6M3MxJjOzbMrBWJNQQC
	 s7sd8m4UWVBy4T3lF71+AqkE16Koi4EFaPbZVr+HMm5szASUPGdfa/XfwA8hhlXOEhZdI
	 pQfKcnE+MfkRZWn01qc7QAKo0LHtqTdDd1iGUKUxWW+4BOUSUaHjbH/MjEtmMH3JPBdKa
	 PWqrvD7kpGcjNo+xssM+peSoV7FgfYj3TOG6/eqSf5xGvx/JHk4tzNtpx3p20H8pQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PB0hjJso;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3B5606A31F
	for <oe-lkp@lists.linux.dev>; Thu, 31 Dec 2026 02:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PB0hjJso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683781; x=1830219781;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=KjTtWV2000tEVBMEpayf8iX0IEqfpzizu4A8a9iNTEc=;
  b=PB0hjJsoKr83wnRybQwbt/LbcsTEpYTxbnc0Sh2x/ks9HWXhCoTqoJfd
   RP2QztICWt6lYEhaqNEhLq49bObXD+1IyG6FDHOuJ0QlWyGYLNZUxcHwM
   +wMcey/hSl4gb3Fs0wgCDV+8SdcwplHQZfpRNLUYfMGiy9THOr+zvRsUp
   qxzz9PXPDU0VBizYtX3x9Vi7m4+8hySFNhGsKah2DSOJWE1zfOoxMRzOH
   0ruaTwq2T9bjfgWCTi0nXASRQpOI3vVJCS1OFzzQo7OA9QqCDMsWzXcCo
   gyS9mxz1CTIpu9EoDo6Ep7DW7LzMYMzlVS9AMvjZk/gOxI0ygeSxFMvxx
   A==;
X-CSE-ConnectionGUID: w9igDbZjSoaspRFE4Ts80g==
X-CSE-MsgGUID: BtCvC9VRTxGDMOLLsV1sKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7476050"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7476050"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:23:01 -0800
X-CSE-ConnectionGUID: AC7r6o19Rfmz8f7EuKr4VA==
X-CSE-MsgGUID: 1qpf5LPlQgq14AUgFydmLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20866322"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:22:58 -0800
Date: Thu, 31 Dec 2026 10:22:55 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, yi1.lai@intel.com,
	andrea.cervesato@suse.com, pvorel@suse.cz
Subject: [jarkko-tpmdd:tpm2-asymmetric] [KEYS]  002009e32e: ltp.keyctl30.fail
Message-ID: <20261231031535.63e5e85-lkp@intel.com>
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit



Hello,

kernel test robot noticed "ltp.keyctl30.fail" on:

commit: 002009e32e6e993e09be4adfa4d75524a1bceac5 ("KEYS: Factor out KEYCTL_PKEY") https://git.kernel.org/cgit/linux/kernel/git/jarkko/linux-tpmdd.git tpm2-asymmetric

in testcase: ltp
version: ltp-x86_64-d65d0c1f5-1_20261226 with following parameters:

	disk: 1SSD
	fs: f2fs
	test: syscalls-04


config: x86_64-rhel-9.4-ltp
compiler: gcc-14
test machine: 8 threads Intel(R) Core(TM) i7-6700 CPU @ 3.40GHz (Skylake) with 16G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261231031535.63e5e85-lkp@intel.com


PATH=/lkp/benchmarks/ltp:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/lkp/lkp/src/bin
2026-12-30 06:38:27 cd /lkp/benchmarks/ltp '/lib/modules/7.4.0-rc4+/build' -> '/usr/src/linux-modbuild-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
2026-12-30 06:38:32 make -j8 -C /lib/modules/7.4.0-rc4+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
make[1]: Entering directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module'
warning: the compiler differs from the one used to build the kernel
  The kernel was built by: gcc-14 (Debian 14.2.0-19) 14.2.0
  You are using:           gcc (Debian 14.2.0-19) 14.2.0
warning: pahole version differs from the one used to build the kernel
  The kernel was built with: 132
  You are using:             130
  CC [M]  dummy_del_mod.o
  CC [M]  dummy_del_mod_dep.o
dummy_del_mod.c:20:5: warning: no previous prototype for ‘dummy_func_test’ [-Wmissing-prototypes]
   20 | int dummy_func_test(void)
      |     ^~~~~~~~~~~~~~~
  MODPOST Module.symvers
WARNING: modpost: dummy_del_mod.ko: missing MODULE_DESCRIPTION()
WARNING: modpost: dummy_del_mod_dep.ko: missing MODULE_DESCRIPTION()
  CC [M]  dummy_del_mod.mod.o
  CC [M]  .module-common.o
  CC [M]  dummy_del_mod_dep.mod.o
  LD [M]  dummy_del_mod.ko
  LD [M]  dummy_del_mod_dep.ko
make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module'
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
build_module delete_module: pass
2026-12-30 06:38:34 make -j8 -C /lib/modules/7.4.0-rc4+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/finit_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
make[1]: Entering directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/finit_module'
warning: the compiler differs from the one used to build the kernel
  The kernel was built by: gcc-14 (Debian 14.2.0-19) 14.2.0
  You are using:           gcc (Debian 14.2.0-19) 14.2.0
warning: pahole version differs from the one used to build the kernel
  The kernel was built with: 132
  You are using:             130
  CC [M]  finit_module.o
  MODPOST Module.symvers
WARNING: modpost: finit_module.ko: missing MODULE_DESCRIPTION()
  CC [M]  finit_module.mod.o
  CC [M]  .module-common.o
  LD [M]  finit_module.ko
make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/finit_module'
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
build_module finit_module: pass
2026-12-30 06:38:35 make -j8 -C /lib/modules/7.4.0-rc4+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/init_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
make[1]: Entering directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/init_module'
warning: the compiler differs from the one used to build the kernel
  The kernel was built by: gcc-14 (Debian 14.2.0-19) 14.2.0
  You are using:           gcc (Debian 14.2.0-19) 14.2.0
warning: pahole version differs from the one used to build the kernel
  The kernel was built with: 132
  You are using:             130
  CC [M]  init_module.o
  MODPOST Module.symvers
WARNING: modpost: init_module.ko: missing MODULE_DESCRIPTION()
  CC [M]  init_module.mod.o
  CC [M]  .module-common.o
  LD [M]  init_module.ko
make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/init_module'
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
build_module init_module: pass
2026-12-30 06:38:36 export LTP_RUNTIME_MUL=2
2026-12-30 06:38:36 export LTPROOT=/lkp/benchmarks/ltp
2026-12-30 06:38:36 kirk -f syscalls-04 --tmp-dir /fs/nvme0n1p4/tmpdir Host information
	Hostname:   lkp-skl-d04
	Python:     3.13.5 (main, Jun 13 2026, 14:18:01) [GCC 14.2.0]
	Directory:  /fs/nvme0n1p4/tmpdir/kirk.root/tmpr8qj5qna

Connecting to SUT: default

Suite: syscalls-04
──────────────────
[1;37maccess01: [0m[1;32mpass[0m  (0.125s)
[1;37mbpf_prog06: [0m[1;32mpass[0m  (33.581s)
[1;37mcapset04: [0m[1;32mpass[0m  (0.012s)
[1;37mchown03_16: [0m[1;36mskip[0m  (0.011s)
[1;37mchroot01: [0m[1;32mpass[0m  (0.011s)
[1;37mclock_nanosleep03: [0m[1;32mpass[0m  (0.218s)
[1;37mclock_gettime01: [0m[1;32mpass[0m  (0.328s)
[1;37mclock_settime02: [0m[1;32mpass[0m  (0.015s)
[1;37mclone02: [0m[1;32mpass[0m  (0.004s)
[1;37mclone04: [0m[1;32mpass[0m  (0.010s)
[1;37mclone08: [0m[1;32mpass[0m  (0.014s)
[1;37mclone303: [0m[1;32mpass[0m  (0.014s)
[1;37mclose_range01: [0m[1;32mpass[0m  (13.066s)
[1;37mconnect02: [0m[1;36mskip[0m  (0.010s)
[1;37mdelete_module01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.039s) Restarting SUT: default
[1;37mdup01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mdup07: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mdup3_01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.010s)
[1;37mepoll_create03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.015s)
[1;37mepoll_create1_02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mepoll_wait07: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mepoll_wait15: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.017s)
[1;37mepoll_pwait04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mexecl01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mexecvp01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mfaccessat201: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mfchmodat2_01: [0m[1;32mpass[0m | [1;33mtainted[0m  (11.645s)
[1;37mfchown04_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.012s)
[1;37mfchownat02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mfchroot03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mfchroot04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mfcntl08_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mfcntl14_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (11.324s)
[1;37mfcntl23_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.003s)
[1;37mfcntl37_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mfdatasync01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.004s)
[1;37mfdatasync02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.003s)
[1;37mflock02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mflock04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.015s)
[1;37mfmtmsg01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.005s)
[1;37mfork01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mfsopen02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.232s)
[1;37mfstatat01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.004s)
[1;37mfsync02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.040s)
[1;37mfsync04: [0m[1;32mpass[0m | [1;33mtainted[0m  (13.747s)
[1;37mgetdomainname01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mgeteuid01_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.010s)
[1;37mgetitimer01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mgetitimer02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mgetresgid03_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.003s)
[1;37mgetresuid03_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.003s)
[1;37mget_mempolicy02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mgetsid01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mgetsockopt02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mgetxattr03: [0m[1;36mskip[0m | [1;33mtainted[0m  (11.684s)
[1;37mioctl_loop07: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.133s)
[1;37mioctl_ns03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mioctl_ficlone01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.548s)
[1;37mioctl_pidfd04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.018s)
[1;37minotify11: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.813s)
[1;37mfanotify09: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.316s)
[1;37mfanotify17: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.286s)
[1;37mfanotify23: [0m[1;32mpass[0m | [1;33mtainted[0m  (3.996s)
[1;37mkeyctl06: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mkeyctl14: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mkeyctl22: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mkeyctl30: [0m[1;31mfail[0m | [1;33mtainted[0m  (0.063s)
[1;37mkcmp01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.018s)
[1;37mkill08: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.016s)
[1;37mlandlock04: [0m[1;36mskip[0m | [1;33mtainted[0m  (2m 30s)
[1;37mlchown01_16: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mlchown02_16: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.015s)
[1;37mlgetxattr01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mlgetxattr02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mlink04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mlink05: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.041s)
[1;37mlsm_get_self_attr02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mlstat02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mmemcpy01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mmknod01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mmknod07: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mmmap06: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mmount06: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.705s)
[1;37mmount_setattr01: [0m[1;32mpass[0m | [1;33mtainted[0m  (1.291s)
[1;37mmq_timedreceive01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.139s)
[1;37mmremap02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mmsgctl04: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.015s)
[1;37mmsgget01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mmsgrcv01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mmunmap03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mnice02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mnice03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mopen08: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mopen09: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mopenat02: [0m[1;32mpass[0m | [1;33mtainted[0m  (6.637s)
[1;37mopenat202: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mopen_by_handle_at02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mmincore01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.005s)
[1;37mmadvise03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mnewuname01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mpathconf02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mpipe02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mpipe03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mpipe14: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mpipe15: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.052s)
[1;37mpivot_root01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.024s)
[1;37mpoll02: [0m[1;32mpass[0m | [1;33mtainted[0m  (8.356s)
[1;37mpoll03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mprctl03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mprctl05: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mprctl09: [0m[1;32mpass[0m | [1;33mtainted[0m  (8.565s)
[1;37mpread02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mpreadv01_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mpreadv02_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mprot_hsymlinks: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.089s)
[1;37mptrace08: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.022s)
[1;37mpwritev01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mpwritev01_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mquotactl03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.308s)
[1;37mreboot02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mremap_file_pages01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.017s)
[1;37mremap_file_pages02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mrename04: [0m[1;32mpass[0m | [1;33mtainted[0m  (11.744s)
[1;37mrenameat201: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.006s)
[1;37mrmdir02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mrt_tgsigqueueinfo01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msched_rr_get_interval02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.024s)
[1;37msched_setparam02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.047s)
[1;37msched_setscheduler02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.015s)
[1;37msched_setaffinity01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37msched_getaffinity01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mselect03: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.064s)
[1;37msemctl05: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37msendfile02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msendfile09_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (1.142s)
[1;37msendmsg03: [0m[1;32mpass[0m | [1;33mtainted[0m  (4.868s)
[1;37msetfsgid01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msetfsgid01_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.013s)
[1;37msetfsuid04_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.006s)
[1;37msetgid03_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.012s)
[1;37msetregid01_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.012s)
[1;37msetresgid03_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.012s)
[1;37msetresuid03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msetresuid03_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.012s)
[1;37msetresuid05: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msetreuid01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37msetreuid04_16: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.014s)
[1;37msetsockopt07: [0m[1;32mpass[0m | [1;33mtainted[0m  (8.223s)
[1;37msetxattr03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mshmat01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.018s)
[1;37mshmctl04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mshutdown02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msigaltstack01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.004s)
[1;37msighold02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37msignal01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.022s)
[1;37msocketcall03: [0m[1;36mskip[0m | [1;33mtainted[0m  (0.012s)
[1;37msplice08: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mstat02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mstat02_64: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mstat03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mstatfs01: [0m[1;32mpass[0m | [1;33mtainted[0m  (11.608s)
[1;37mstatvfs02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mswapon03: [0m[1;36mskip[0m | [1;33mtainted[0m  (17.610s)
[1;37msync_file_range01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37msyscall02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37msysfs02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37msysfs04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.011s)
[1;37mtimes03: [0m[1;32mpass[0m | [1;33mtainted[0m  (7.330s)
[1;37mtimer_getoverrun01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mtkill02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mtruncate03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mumask01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.042s)
[1;37munlink05: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mumount2_02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.248s)
[1;37mustat01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mvmsplice01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mwaitpid03: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.020s)
[1;37mwaitpid04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mwaitid02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mwaitid10: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.014s)
[1;37mwrite02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mwrite04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mwritev01: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mfutex_cmp_requeue02: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mfutex_wait06: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.012s)
[1;37mmemfd_create04: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.013s)
[1;37mstatx06: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.261s)
[1;37mstatx11: [0m[1;32mpass[0m | [1;33mtainted[0m  (0.210s)
[1;37mio_uring04: [0m[1;32mpass[0m | [1;33mtainted[0m  (10.077s)

Execution time: 5m 60s

Disconnecting from SUT: default

Target information
──────────────────
Kernel:   Linux 7.4.0-rc4+ #1 SMP PREEMPT Wed Dec 30 07:17:43 CET 2026
Cmdline:  ip=::::lkp-skl-d04::dhcp
          root=/dev/ram0
          RESULT_ROOT=/result/ltp/1SSD-f2fs-syscalls-04/lkp-skl-d04/debian-13-x86_64-20250902.cgz/x86_64-rhel-9.4-ltp/gcc-14/002009e32e6e993e09be4adfa4d75524a1bceac5/0
          BOOT_IMAGE=/pkg/linux/x86_64-rhel-9.4-ltp/gcc-14/002009e32e6e993e09be4adfa4d75524a1bceac5/vmlinuz-7.4.0-rc4+
          branch=internal-devel/devel-hourly-20261201-042533
          job=/lkp/jobs/scheduled/lkp-skl-d04/ltp-1SSD-f2fs-syscalls-04-debian-13-x86_64-20250902.cgz-002009e32e6e-20261230-79504-1jwx9q-0.yaml
          user=lkp
          ARCH=x86_64
          kconfig=x86_64-rhel-9.4-ltp
          commit=002009e32e6e993e09be4adfa4d75524a1bceac5
          intremap=posted_msi
          acpi_rsdp=0xa79ea000
          max_uptime=7200
          LKP_SERVER=internal-lkp-server
          nokaslr
          selinux=0
          debug
          apic=debug
          sysrq_always_enabled
          rcupdate.rcu_cpu_stall_timeout=100
          net.ifnames=0
          printk.devkmsg=on
          panic=-1
          softlockup_panic=1
          nmi_watchdog=panic
          oops=panic
          load_ramdisk=2
          prompt_ramdisk=0
          drbd.minor_count=8
          systemd.log_level=err
          ignore_loglevel
          console=tty0
          earlyprintk=ttyUSB0,115200
          console=ttyUSB0,115200
          vga=normal
          rw
          keep_initrds=/osimage/pkg/debian-13-x86_64-20250902.cgz/ltp-x86_64-d65d0c1f5-1_20261226.cgz
          acpi_rsdp=0xa79ea000
Machine:  unknown
Arch:     x86_64
RAM:      13907404 kB
Swap:     0 kB
Distro:   debian 13

────────────────────────
      TEST SUMMARY
────────────────────────
Suite:   syscalls-04
Runtime: 5m 54s
Runs:    189

Results:
    Passed:   1768
    Failed:   1
    Broken:   0
    Skipped:  151
    Warnings: 0

[1;31mFailures:[0m
    • keyctl30

Session stopped
/tmp/kirk.root/latest is not found


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261231/20261231031535.63e5e85-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


