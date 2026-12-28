Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422631;
	b=K1wVRen/kwePrI375E/7jEt2NIoFEnIaGtryNjL0O8wclWUz9arWFm8Pgr+llfjNEzcr
	 3yppn8e85bZD8FKLnaz6rRGRQHsVRP7hXcs4zTaOvOZk8M67c0Dn5D2Roxq1AwbxNgNX7
	 2TyGo2oCYxAGnQkLUZoI0jNoSCR389cNt1nAVb+KB3I5ZfHgVQDQqIEs2IUf+W4iDVTOm
	 6E3ZzieWtRnDvStwTRe3OejKhHWI85G8Tui3qO2bhnRs/Cy51lTpoYVEJYER+yVOsMrg8
	 47MHnePLfoWS1NtOsunvnWc73q7o3gXGFkFBxG7N+OyU16GfUbbK/TiwAQlWGll8o9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=kJHaOMTnKCJP2ZZH9tHndUKRIjZHp09DvLd0O5TkV20=;
	b=NFZY2gNkN7jSLz3plETlF2+9eRZXY1e5xfycCe3AkwhXLzLvC5TKQJD/imiP1FD02Ce4
	 nd6+p/miXO2qdHZIK8SRQq2bStnIfeF/Niz1Y9Ugq1U1e0+4e4XrHn0l+o+yIBDn4YATU
	 gJw6b/v7wdVOEtPmarrJ58kE83ngHxs62csP69RsTaczHzxItS+Q135NI+U0wjwu8FJL0
	 wtaqKoSzj4pSKzT4Kl/dZ75atPv+gUDoGdcEwEuupENe4N/A7DFj3m2PZuMycMOQTWRPs
	 mYRgPkoANCJ5JmnV96szP6qEpdcVxY8t64NNfcNnSGOuhJfoteG0mn8VjacE+Zs3ntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="dWIYkA/E";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E64606A32A
	for <oe-lkp@lists.linux.dev>; Mon, 28 Dec 2026 01:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E64606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dWIYkA/E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798422630; x=1829958630;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=kJHaOMTnKCJP2ZZH9tHndUKRIjZHp09DvLd0O5TkV20=;
  b=dWIYkA/EaJ4BH4hy3RPSq2nB8p9skoFsIIznbfKdZyM1AHPq0mVUapSr
   RCFiQkGX253A+MIALLp3nqhTCdhAY9Y7ticpUhIAfJCX5TcehjawHM45Z
   FKUeLZMV8W+6OtNh9l6qWCRgxPj7Yi33DvLyKZDmg5xPqZRtjOKZfjElt
   shnNVM9h04qNXTNKQOnTzqBWpz8em3B3GIjSPNcHDPCg15qSYjozGlrTg
   cRYI/fkIfTaRmq7aJ3pIM3zP4f0r1bmZP6k4aKIphARZ7D0ncvHiF+hL1
   AVdxbu8SFwQOZz9fOp/ME2dBB7HEBh2qbEQB/smH37Kk3MeUejDd341Gp
   Q==;
X-CSE-ConnectionGUID: BhLHcSi3QEyKAYILbJHk2A==
X-CSE-MsgGUID: 5ifD6QJTRgCHE82VLAu0ow==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7366998"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7366998"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:50:29 -0800
X-CSE-ConnectionGUID: ocVnm4r/S3aNbhj5z1WHkg==
X-CSE-MsgGUID: T8nUcOU9SrS9go65HQN4oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="21774908"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:50:25 -0800
Date: Mon, 28 Dec 2026 09:50:22 +0800
From: "Lai, Yi" <yi1.lai@intel.com>
To: David Carlier <devnexen@gmail.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Bradley Morgan <bradley.morgan@linux.dev>, ltp@lists.linux.it,
	yi1.lai@intel.com, Yang Xu <xuyang2018.jy@fujitsu.com>,
	Petr Vorel <pvorel@suse.cz>
Subject: [linus:master] [pidfd]  53185181cd: ltp.pidfd_getfd02.fail
Message-ID: <20261228092435.5b620084-lkp@intel.com>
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

kernel test robot noticed "ltp.pidfd_getfd02.fail" on:

commit: 53185181cd592ed20b709f61d8bc3296e302d011 ("pidfd: add PIDFD_GETFD_NO_SHARED_FILES to pidfd_getfd()") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

[test failed on linux-next/master 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

in testcase: ltp
version: ltp-x86_64-d65d0c1f5-1_20261226 with following parameters:

	disk: 1HDD
	fs: btrfs
	test: syscalls-01


config: x86_64-rhel-9.4-ltp
compiler: gcc-14
test machine: 4 threads 1 sockets Intel(R) Core(TM) i3-3220 CPU @ 3.30GHz (Ivy Bridge) with 8G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)



If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261228092435.5b620084-lkp@intel.com


PATH=/lkp/benchmarks/ltp:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/lkp/lkp/src/bin
2026-12-27 03:58:25 cd /lkp/benchmarks/ltp '/lib/modules/7.4.0-rc1+/build' -> '/usr/src/linux-modbuild-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
2026-12-27 03:58:25 make -j4 -C /lib/modules/7.4.0-rc1+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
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
  LD [M]  dummy_del_mod_dep.ko
  LD [M]  dummy_del_mod.ko
make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module'
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
build_module delete_module: pass
2026-12-27 03:58:27 make -j4 -C /lib/modules/7.4.0-rc1+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/finit_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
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
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
build_module finit_module: pass
2026-12-27 03:58:29 make -j4 -C /lib/modules/7.4.0-rc1+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/init_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
make: Entering directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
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
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-53185181cd592ed20b709f61d8bc3296e302d011'
build_module init_module: pass
2026-12-27 03:58:31 export LTP_RUNTIME_MUL=2
2026-12-27 03:58:31 export LTPROOT=/lkp/benchmarks/ltp
2026-12-27 03:58:31 kirk -f syscalls-01 --tmp-dir /fs/sda2/tmpdir Host information
	Hostname:   lkp-ivb-d04
	Python:     3.13.5 (main, Jun 13 2026, 14:18:01) [GCC 14.2.0]
	Directory:  /fs/sda2/tmpdir/kirk.root/tmpdzz2mlk6

Connecting to SUT: default

Suite: syscalls-01
──────────────────
[1;37maccept01: [0m[1;32mpass[0m  (0.029s)
[1;37maccept4_01: [0m[1;36mskip[0m  (0.033s)
[1;37maccess04: [0m[1;32mpass[0m  (0.049s)
[1;37macct01: [0m[1;32mpass[0m  (0.034s)
[1;37mbind04: [0m[1;32mpass[0m  (0.131s)
[1;37mbind05: [0m[1;36mskip[0m  (0.041s)
[1;37mbpf_prog01: [0m[1;32mpass[0m  (0.020s)
[1;37mcapset01: [0m[1;32mpass[0m  (0.036s)
[1;37mchown02_16: [0m[1;36mskip[0m  (0.024s)
[1;37mchroot04: [0m[1;32mpass[0m  (0.027s)
[1;37mclone06: [0m[1;32mpass[0m  (0.030s)
[1;37mclone11: [0m[1;32mpass[0m  (0.041s)
[1;37mdup03: [0m[1;32mpass[0m  (0.033s)
[1;37mdup05: [0m[1;32mpass[0m  (0.027s)
[1;37mdup202: [0m[1;32mpass[0m  (0.034s)
[1;37mdup203: [0m[1;32mpass[0m  (0.034s)
[1;37mepoll_wait06: [0m[1;32mpass[0m  (0.033s)
[1;37mepoll_wait14: [0m[1;32mpass[0m  (0.027s)
[1;37mexeclp01: [0m[1;32mpass[0m  (0.048s)
[1;37mexecve05: [0m[1;32mpass[0m  (0.374s)
[1;37mfaccessat01: [0m[1;32mpass[0m  (0.017s)
[1;37mfaccessat02: [0m[1;32mpass[0m  (0.029s)
[1;37mposix_fadvise03: [0m[1;32mpass[0m  (0.027s)
[1;37mfchdir02: [0m[1;32mpass[0m  (0.035s)
[1;37mfchmod02: [0m[1;32mpass[0m  (0.033s)
[1;37mfchmodat01: [0m[1;32mpass[0m  (0.040s)
[1;37mfchown02: [0m[1;32mpass[0m  (0.027s)
[1;37mfchown05_16: [0m[1;36mskip[0m  (0.028s)
[1;37mfchroot11: [0m[1;32mpass[0m  (0.034s)
[1;37mfcntl01_64: [0m[1;32mpass[0m  (0.014s)
[1;37mfcntl09_64: [0m[1;32mpass[0m  (0.019s)
[1;37mfcntl15_64: [0m[1;32mpass[0m  (0.035s)
[1;37mfcntl22_64: [0m[1;32mpass[0m  (0.007s)
[1;37mfcntl36_64: [0m[1;32mpass[0m  (7.091s)
[1;37mfdatasync03: [0m[1;32mpass[0m  (15.600s)
[1;37mflock06: [0m[1;32mpass[0m  (0.039s)
[1;37mfsmount02: [0m[1;32mpass[0m  (1.066s)
[1;37mfspick01: [0m[1;32mpass[0m  (1.256s)
[1;37mfstat03: [0m[1;32mpass[0m  (0.032s)
[1;37mgetcwd02: [0m[1;32mpass[0m  (0.025s)
[1;37mgeteuid01: [0m[1;32mpass[0m  (0.030s)
[1;37mgethostname01: [0m[1;32mpass[0m  (0.025s)
[1;37mgetpid01: [0m[1;32mpass[0m  (0.162s)
[1;37mgettid02: [0m[1;32mpass[0m  (0.026s)
[1;37mgettimeofday01: [0m[1;32mpass[0m  (0.027s)
[1;37mgetuid01: [0m[1;32mpass[0m  (0.026s)
[1;37mgetxattr04: [0m[1;32mpass[0m  (0.530s)
[1;37mioctl_loop06: [0m[1;32mpass[0m  (0.128s)
[1;37mioctl_ns04: [0m[1;32mpass[0m  (0.030s)
[1;37mioctl_ficlonerange01: [0m[1;32mpass[0m  (0.802s)
[1;37minotify03: [0m[1;32mpass[0m  (0.392s)
[1;37minotify04: [0m[1;32mpass[0m  (0.025s)
[1;37mfanotify07: [0m[1;32mpass[0m  (0.062s)
[1;37mfanotify10: [0m[1;36mskip[0m  (7.442s)
[1;37mfanotify19: [0m[1;32mpass[0m  (0.414s)
[1;37mfanotify24: [0m[1;36mskip[0m  (13.126s)
[1;37mioprio_get01: [0m[1;32mpass[0m  (0.657s)
[1;37mkeyctl03: [0m[1;32mpass[0m  (0.038s)
[1;37mkeyctl11: [0m[1;32mpass[0m  (0.054s)
[1;37mkeyctl19: [0m[1;32mpass[0m  (0.035s)
[1;37mkeyctl27: [0m[1;32mpass[0m  (0.053s)
[1;37mkill06: [0m[1;32mpass[0m  (0.029s)
[1;37mkill10: [0m[1;32mpass[0m  (1.044s)
[1;37mkill11: [0m[1;31mbroken[0m  (10m 0s)
[1;37mlandlock03: [0m[1;36mskip[0m  (0.693s)
[1;37mlinkat02: [0m[1;32mpass[0m  (2.254s)
[1;37mllistxattr01: [0m[1;32mpass[0m  (0.039s)
[1;37mlstat01_64: [0m[1;32mpass[0m  (0.022s)
[1;37mmlockall01: [0m[1;32mpass[0m  (0.047s)
[1;37mmknod03: [0m[1;32mpass[0m  (0.043s)
[1;37mmknod05: [0m[1;32mpass[0m  (0.045s)
[1;37mmknod09: [0m[1;32mpass[0m  (0.036s)
[1;37mmlock03: [0m[1;32mpass[0m  (0.038s)
[1;37mmlock202: [0m[1;32mpass[0m  (0.046s)
[1;37mmmap08: [0m[1;32mpass[0m  (0.028s)
[1;37mmmap09: [0m[1;32mpass[0m  (0.038s)
[1;37mmmap21_02: [0m[1;32mpass[0m  (0.039s)
[1;37mmmap24: [0m[1;32mpass[0m  (0.024s)
[1;37mmodify_ldt01: [0m[1;36mskip[0m  (0.013s)
[1;37mmount02: [0m[1;32mpass[0m  (0.349s)
[1;37mmount04: [0m[1;32mpass[0m  (0.326s)
[1;37mmount08: [0m[1;32mpass[0m  (0.045s)
[1;37mmremap07: [0m[1;32mpass[0m  (0.046s)
[1;37mmsgctl01: [0m[1;32mpass[0m  (0.025s)
[1;37mmsgget04: [0m[1;32mpass[0m  (0.031s)
[1;37mmsgsnd06: [0m[1;32mpass[0m  (0.052s)
[1;37mmunlock01: [0m[1;32mpass[0m  (0.050s)
[1;37mname_to_handle_at03: [0m[1;32mpass[0m  (0.050s)
[1;37mnftw01: [0m[1;32mpass[0m  (0.049s)
[1;37mopen06: [0m[1;32mpass[0m  (0.033s)
[1;37mopen07: [0m[1;32mpass[0m  (0.030s)
[1;37mopen10: [0m[1;32mpass[0m  (0.032s)
[1;37mopen11: [0m[1;32mpass[0m  (0.040s)
[1;37mmadvise11: [0m[1;32mpass[0m  (1.693s)
[1;37mpidfd_getfd02: [0m[1;31mfail[0m  (0.034s)
[1;37mpidfd_open04: [0m[1;32mpass[0m  (0.027s)
[1;37mpidfd_send_signal02: [0m[1;32mpass[0m  (0.031s)
[1;37mpipe2_02: [0m[1;32mpass[0m  (0.065s)
[1;37mpipeio_1: [0m[1;32mpass[0m  (0.049s)
[1;37mpipeio_6: [0m[1;32mpass[0m  (0.009s)
[1;37mprctl01: [0m[1;32mpass[0m  (0.026s)
[1;37mprctl07: [0m[1;32mpass[0m  (0.027s)
[1;37mprctl10: [0m[1;32mpass[0m  (0.031s)
[1;37mpread01_64: [0m[1;32mpass[0m  (0.025s)
[1;37mpreadv02: [0m[1;32mpass[0m  (0.039s)
[1;37mpreadv03_64: [0m[1;32mpass[0m  (12.625s)
[1;37mdirtyc0w: [0m[1;32mpass[0m  (1.723s)
[1;37mpselect02: [0m[1;32mpass[0m  (0.035s)
[1;37mptrace05: [0m[1;32mpass[0m  (0.078s)
[1;37mquotactl04: [0m[1;32mpass[0m  (0.360s)
[1;37mread04: [0m[1;32mpass[0m  (0.043s)
[1;37mreaddir01: [0m[1;32mpass[0m  (11.995s)
[1;37mrecvmsg02: [0m[1;32mpass[0m  (0.043s)
[1;37mremovexattr02: [0m[1;32mpass[0m  (0.014s)
[1;37mrename01: [0m[1;32mpass[0m  (11.943s)
[1;37mrename09: [0m[1;32mpass[0m  (0.045s)
[1;37mrename13: [0m[1;32mpass[0m  (12.518s)
[1;37mrequest_key01: [0m[1;32mpass[0m  (0.037s)
[1;37mrequest_key05: [0m[1;32mpass[0m  (0.047s)
[1;37mrt_sigaction01: [0m[1;32mpass[0m  (0.026s)
[1;37mrt_sigprocmask01: [0m[1;32mpass[0m  (0.035s)
[1;37msched_getparam01: [0m[1;32mpass[0m  (0.056s)
[1;37msched_rr_get_interval01: [0m[1;32mpass[0m  (0.039s)
[1;37msched_setscheduler03: [0m[1;32mpass[0m  (0.034s)
[1;37msemctl08: [0m[1;36mskip[0m  (0.032s)
[1;37msemget05: [0m[1;32mpass[0m  (0.272s)
[1;37msendfile02_64: [0m[1;32mpass[0m  (0.047s)
[1;37msendfile05: [0m[1;32mpass[0m  (0.030s)
[1;37msendfile06_64: [0m[1;32mpass[0m  (0.022s)
[1;37msendmmsg01: [0m[1;32mpass[0m  (0.038s)
[1;37msendto03: [0m[1;32mpass[0m  (0.080s)
[1;37msetgid01_16: [0m[1;36mskip[0m  (0.059s)
[1;37msetgid02_16: [0m[1;36mskip[0m  (0.042s)
[1;37msetgid03: [0m[1;32mpass[0m  (0.030s)
[1;37msetgroups02_16: [0m[1;36mskip[0m  (0.040s)
[1;37msethostname03: [0m[1;32mpass[0m  (0.031s)
[1;37msetns02: [0m[1;32mpass[0m  (0.033s)
[1;37msetpgid03: [0m[1;32mpass[0m  (0.057s)
[1;37msetpriority02: [0m[1;32mpass[0m  (0.030s)
[1;37msetresuid01: [0m[1;32mpass[0m  (0.044s)
[1;37msetresuid02: [0m[1;32mpass[0m  (0.028s)
[1;37msetresuid04: [0m[1;32mpass[0m  (0.030s)
[1;37msetreuid06: [0m[1;32mpass[0m  (0.030s)
[1;37msettimeofday01: [0m[1;32mpass[0m  (0.029s)
[1;37msetuid04_16: [0m[1;36mskip[0m  (0.041s)
[1;37mshmat03: [0m[1;32mpass[0m  (0.035s)
[1;37mshmctl01: [0m[1;32mpass[0m  (0.056s)
[1;37mshmget04: [0m[1;32mpass[0m  (0.028s)
[1;37msigaction01: [0m[1;32mpass[0m  (0.029s)
[1;37msigaction02: [0m[1;32mpass[0m  (0.016s)
[1;37msignal04: [0m[1;32mpass[0m  (0.027s)
[1;37msigprocmask01: [0m[1;32mpass[0m  (0.016s)
[1;37msigsuspend01: [0m[1;32mpass[0m  (1.030s)
[1;37msigwaitinfo01: [0m[1;32mpass[0m  (0.352s)
[1;37msocketcall02: [0m[1;36mskip[0m  (0.023s)
[1;37msocketpair01: [0m[1;32mpass[0m  (0.060s)
[1;37msplice05: [0m[1;32mpass[0m  (0.046s)
[1;37mtee02: [0m[1;32mpass[0m  (0.048s)
[1;37msync01: [0m[1;32mpass[0m  (14.300s)
[1;37mtgkill01: [0m[1;32mpass[0m  (0.659s)
[1;37mtimes01: [0m[1;32mpass[0m  (0.038s)
[1;37mtimerfd04: [0m[1;32mpass[0m  (0.193s)
[1;37mtimer_create03: [0m[1;32mpass[0m  (0.025s)
[1;37munlink08: [0m[1;32mpass[0m  (0.044s)
[1;37muserfaultfd03: [0m[1;32mpass[0m  (0.052s)
[1;37muserfaultfd07: [0m[1;32mpass[0m  (0.052s)
[1;37mutimensat01: [0m[1;32mpass[0m  (0.356s)
[1;37mvfork01: [0m[1;32mpass[0m  (0.023s)
[1;37mvhangup01: [0m[1;32mpass[0m  (0.030s)
[1;37mwaitpid11: [0m[1;32mpass[0m  (0.053s)
[1;37mwaitid07: [0m[1;32mpass[0m  (0.044s)
[1;37mwrite06: [0m[1;32mpass[0m  (0.027s)
[1;37mperf_event_open02: [0m[1;32mpass[0m  (10.706s)
[1;37mfutex_wait07: [0m[1;32mpass[0m  (0.650s)
[1;37mfutex_waitv03: [0m[1;32mpass[0m  (0.040s)
[1;37mfutex_wake01: [0m[1;32mpass[0m  (0.041s)
[1;37mmemfd_create02: [0m[1;32mpass[0m  (0.025s)
[1;37mcopy_file_range02: [0m[1;36mskip[0m  (0.467s)
[1;37mstatx02: [0m[1;32mpass[0m  (0.029s)
[1;37mstatx04: [0m[1;32mpass[0m  (1.004s)
[1;37mstatx08: [0m[1;36mskip[0m  (12.123s)
[1;37mio_uring03: [0m[1;32mpass[0m  (0.062s)

Execution time: 12m 42s

Disconnecting from SUT: default

Target information
──────────────────
Kernel:   Linux 7.4.0-rc1+ #1 SMP PREEMPT Fri Dec 25 02:25:37 CST 2026
Cmdline:  ip=::::lkp-ivb-d04::dhcp
          root=/dev/ram0
          RESULT_ROOT=/result/ltp/1HDD-btrfs-syscalls-01/lkp-ivb-d04/debian-13-x86_64-20250902.cgz/x86_64-rhel-9.4-ltp/gcc-14/53185181cd592ed20b709f61d8bc3296e302d011/0
          BOOT_IMAGE=/pkg/linux/x86_64-rhel-9.4-ltp/gcc-14/53185181cd592ed20b709f61d8bc3296e302d011/vmlinuz-7.4.0-rc1+
          branch=internal-devel/devel-hourly-20261221-035842
          job=/lkp/jobs/scheduled/lkp-ivb-d04/ltp-1HDD-btrfs-syscalls-01-debian-13-x86_64-20250902.cgz-53185181cd59-20261227-19581-w7ohef-0.yaml
          user=lkp
          ARCH=x86_64
          kconfig=x86_64-rhel-9.4-ltp
          commit=53185181cd592ed20b709f61d8bc3296e302d011
          intremap=posted_msi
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
          earlyprintk=ttyS0,115200
          console=ttyS0,115200
          vga=normal
          rw
          keep_initrds=/osimage/pkg/debian-13-x86_64-20250902.cgz/ltp-x86_64-d65d0c1f5-1_20261226.cgz
          acpi_rsdp=0x000f0490
Machine:  unknown
Arch:     x86_64
RAM:      6892044 kB
Swap:     0 kB
Distro:   debian 13

────────────────────────
      TEST SUMMARY
────────────────────────
Suite:   syscalls-01
Runtime: 12m 34s
Runs:    182

Results:
    Passed:   2950
    Failed:   1
    Broken:   1
    Skipped:  51
    Warnings: 0

[1;31mBroken:[0m
    • kill11

[1;31mFailures:[0m
    • pidfd_getfd02

Session stopped
/tmp/kirk.root/latest is not found


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261228/20261228092435.5b620084-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

