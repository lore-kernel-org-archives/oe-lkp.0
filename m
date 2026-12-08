Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698157;
	b=4YfEE9S+It2KMLN+pKHQOidT2Q5Sea1QaaiCGHVUIZ1V7rlfW9XSVFDD03j4XMpvm/dL
	 rgdsBgXe9q+bId2qtCw8N/vJNwdLfsUep2TAwZcbWqjDhgUJCcyLlUzhXNWAIQXBRe22M
	 xVmD71igTZd4zcjWkBx1eY6YlJF08HAYRyX3kWyrhjwCdYnuln7QWU5ir3XiyTXtUbVIF
	 x7QPR5snhC8euLEV/TEOmsB7LN2kxp0oHxg/gaEtY5MJt/QknbKXUm5l0hTrsYdoUmpBL
	 Ep056LA/5AI8GIBmbORJXuDz9sqRofMPQBYhZ2XPdN9t8ztTRQ7D51ks48bzjTVBg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=+i3Ry9XBERSfueHb7rGMm1QRnKa5CoiK2XVD61yb2xQ=;
	b=VGerSHkacRzclQNGvq/AReZ3N0J8GN024bhbNXwT8PB7CSPhIiY+xr/WlTM1bbZ35PPI
	 /Z6VU9tMtYYeQKfXh2FXFSzvzuQSpDEHxZqdT5qsgDNvJw0MEwh3qu32lknhQ0qGeiHs7
	 XKIaw6ljHShTMs7q/ZV7+xBu27RUOYCAWjXPMTkdclaz7PPjKFEBEp+oqSyA5f4v074Pe
	 DGBcp6IFyWbhaPtr/8dATf16qW2fyKF1tUMqjV20NsTtLbwVIEGxKVeTNC0P3FviToCHU
	 UXcOAIEbJ3LCnQ3kKs+7SFO68nTVldd0AcEH1ldjw/KB+3w+JXIAL25YlpHaqR+w0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGrzgmQY;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5E4606A32D
	for <oe-lkp@lists.linux.dev>; Tue,  8 Dec 2026 02:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGrzgmQY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796698156; x=1828234156;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=+i3Ry9XBERSfueHb7rGMm1QRnKa5CoiK2XVD61yb2xQ=;
  b=RGrzgmQY7EIxuofDsp3diurSbf0hmCNhTLSHRiaVu1cE2NBjTJ4sJVgK
   8zrnzm2ewGfZ/5gz2gwFUIMV5ZHZN5jDBZftO68JDNUtpOvDNTnCg+Y3d
   te1ww2whCMNJGulCqEOGkEVG7/qXfHMtZw5qfiNp54CrTDIcSDCQn8rJn
   Q6TN945OYhCF45vOaLjVUPkB5HBeYW+5iwnOt5iQyKBm/1d8XJXKSUfc7
   EC219hC8lFgRRc4KaAYpnXllTN7zbPrztHf5+k2Kt5yBDOA/yHc3k8TkZ
   NGQL2InjBxQvskpwfXwL/zgMKKYfVJuIlHset/32DH3W6u5seUT51MFzU
   A==;
X-CSE-ConnectionGUID: l7ODmcQ8QbO+3VSWARDlqQ==
X-CSE-MsgGUID: r/uqLBS2Sa+X2yb+vOZCBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5489929"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5489929"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:48:32 -0800
X-CSE-ConnectionGUID: KpvMbBKDQ2mwdlVNbsKVRA==
X-CSE-MsgGUID: W6o433vVRuytJquU/3b6Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15109890"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:48:28 -0800
Date: Tue, 8 Dec 2026 10:48:24 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, yi1.lai@intel.com
Subject: [jarkko-tpmdd:tpm2-asymmetric] [KEYS]  002009e32e: ltp.keyctl29.fail
Message-ID: <202612081050.6dc02321-lkp@intel.com>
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

kernel test robot noticed "ltp.keyctl29.fail" on:

commit: 002009e32e6e993e09be4adfa4d75524a1bceac5 ("KEYS: Factor out KEYCTL_PKEY") https://git.kernel.org/cgit/linux/kernel/git/jarkko/linux-tpmdd.git tpm2-asymmetric

in testcase: ltp
version: ltp-x86_64-0e2b5ce42-1_20261128 with following parameters:

	disk: 1HDD
	fs: xfs
	test: syscalls-07


config: x86_64-rhel-9.4-ltp
compiler: gcc-14
test machine: 4 threads 1 sockets Intel(R) Core(TM) i3-3220 CPU @ 3.30GHz (Ivy Bridge) with 8G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612081050.6dc02321-lkp@intel.com


PATH=/lkp/benchmarks/ltp:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/lkp/lkp/src/bin
2026-12-05 10:19:36 cd /lkp/benchmarks/ltp '/lib/modules/7.4.0-rc4+/build' -> '/usr/src/linux-modbuild-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
2026-12-05 10:19:37 make -j4 -C /lib/modules/7.4.0-rc4+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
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
  LD [M]  dummy_del_mod_dep.ko
  LD [M]  dummy_del_mod.ko
make[1]: Leaving directory '/opt/rootfs/tmp/keep-initrd/lkp/benchmarks/ltp/testcases/kernel/syscalls/delete_module'
make: Leaving directory '/usr/src/perf_selftests-x86_64-rhel-9.4-ltp-002009e32e6e993e09be4adfa4d75524a1bceac5'
build_module delete_module: pass
2026-12-05 10:19:39 make -j4 -C /lib/modules/7.4.0-rc4+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/finit_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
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
2026-12-05 10:19:41 make -j4 -C /lib/modules/7.4.0-rc4+/build M=/lkp/benchmarks/ltp/testcases/kernel/syscalls/init_module KCFLAGS=-Wno-implicit-function-declaration -Wno-int-conversion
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
<<<test_start>>>
tag=ftruncate04_64
ftruncate04_64 0 exclude
<<<test_end>>>
2026-12-05 10:19:43 export LTP_RUNTIME_MUL=2
2026-12-05 10:19:43 export LTPROOT=/lkp/benchmarks/ltp
2026-12-05 10:19:43 kirk -f syscalls-07 --tmp-dir /fs/sda2/tmpdir Host information
	Hostname:   lkp-ivb-d04
	Python:     3.13.5 (main, Jun 13 2026, 14:18:01) [GCC 14.2.0]
	Directory:  /fs/sda2/tmpdir/kirk.root/tmpq7c128dj

Connecting to SUT: default

Suite: syscalls-07
──────────────────
 [1;37mabort01:  [0m [1;32mpass [0m  (0.019s)
 [1;37maccess02:  [0m [1;32mpass [0m  (0.050s)
 [1;37malarm02:  [0m [1;32mpass [0m  (0.016s)
 [1;37mbind01:  [0m [1;32mpass [0m  (0.020s)
 [1;37mbrk01:  [0m [1;32mpass [0m  (0.035s)
 [1;37mchmod01:  [0m [1;32mpass [0m  (0.034s)
 [1;37mchmod07:  [0m [1;32mpass [0m  (0.025s)
 [1;37mchown01:  [0m [1;32mpass [0m  (0.033s)
 [1;37mchown04_16:  [0m [1;36mskip [0m  (0.036s)
 [1;37mchroot02:  [0m [1;32mpass [0m  (0.030s)
 [1;37mclock_adjtime01:  [0m [1;32mpass [0m  (0.028s)
 [1;37mclock_nanosleep02:  [0m [1;32mpass [0m  (8.393s)
 [1;37mclose01:  [0m [1;32mpass [0m  (0.029s)
 [1;37mconfstr01:  [0m [1;32mpass [0m  (0.029s)
 [1;37mcreat06:  [0m [1;32mpass [0m  (0.029s)
 [1;37mdup206:  [0m [1;32mpass [0m  (0.024s)
 [1;37mdup207:  [0m [1;32mpass [0m  (0.028s)
 [1;37mepoll_create01:  [0m [1;32mpass [0m  (0.028s)
 [1;37mepoll_create1_01:  [0m [1;32mpass [0m  (0.028s)
 [1;37mepoll_wait12:  [0m [1;32mpass [0m  (0.026s)
 [1;37meventfd2_01:  [0m [1;32mpass [0m  (0.027s)
 [1;37meventfd2_02:  [0m [1;32mpass [0m  (0.033s)
 [1;37mexecve06:  [0m [1;32mpass [0m  (0.039s)
 [1;37mexecveat01:  [0m [1;32mpass [0m  (0.068s)
 [1;37mexit01:  [0m [1;32mpass [0m  (0.015s)
 [1;37mfsetxattr01:  [0m [1;36mskip [0m  (13.034s)
 [1;37mfsetxattr02:  [0m [1;32mpass [0m  (0.126s)
 [1;37mposix_fadvise02:  [0m [1;32mpass [0m  (0.093s)
 [1;37mfchmod04:  [0m [1;32mpass [0m  (0.028s)
 [1;37mfchown04:  [0m [1;32mpass [0m  (0.030s)
 [1;37mfchroot01:  [0m [1;32mpass [0m  (0.028s)
 [1;37mfchroot06:  [0m [1;32mpass [0m  (0.037s)
 [1;37mfcntl01:  [0m [1;32mpass [0m  (0.015s)
 [1;37mfcntl07:  [0m [1;32mpass [0m  (0.033s)
 [1;37mfcntl07_64:  [0m [1;32mpass [0m  (0.034s)
 [1;37mfcntl10:  [0m [1;32mpass [0m  (0.024s)
 [1;37mfcntl13_64:  [0m [1;32mpass [0m  (0.022s)
 [1;37mfcntl16:  [0m [1;32mpass [0m  (0.020s)
 [1;37mfcntl23:  [0m [1;32mpass [0m  (0.022s)
 [1;37mfcntl24_64:  [0m [1;36mskip [0m  (0.017s)
 [1;37mfcntl25:  [0m [1;36mskip [0m  (0.016s)
 [1;37mfcntl29:  [0m [1;32mpass [0m  (0.019s)
 [1;37mfcntl30_64:  [0m [1;32mpass [0m  (0.027s)
 [1;37mfcntl32:  [0m [1;36mskip [0m  (0.021s)
 [1;37mfcntl34:  [0m [1;32mpass [0m  (0.081s)
 [1;37mfcntl38:  [0m [1;32mpass [0m  (0.043s)
 [1;37mfcntl38_64:  [0m [1;32mpass [0m  (0.034s)
 [1;37mfinit_module02:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.112s) Restarting SUT: default
 [1;37mfremovexattr01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (13.145s)
 [1;37mfsopen01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (1.843s)
 [1;37mfstat03_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.022s)
 [1;37mfstatfs02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.036s)
 [1;37mftruncate03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.028s)
 [1;37mgetcwd04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (5.023s)
 [1;37mgeteuid02_16:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.040s)
 [1;37mgetgid01_16:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.025s)
 [1;37mgetgid03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37mgethostname02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.026s)
 [1;37mgetrandom03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.027s)
 [1;37mgetrandom05:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.030s)
 [1;37mgetresuid01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.018s)
 [1;37mgetresuid02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.014s)
 [1;37mgetsid02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.024s)
 [1;37mgetxattr05:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37mioctl06:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.359s)
 [1;37mioctl_ns05:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.032s)
 [1;37minotify09:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (2m 13s)
 [1;37minotify13:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.643s)
 [1;37mfanotify06:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.396s)
 [1;37mfanotify11:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.032s)
 [1;37mfanotify18:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.336s)
 [1;37mfanotify25:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.081s)
 [1;37mioprio_set01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.027s)
 [1;37mio_pgetevents02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.045s)
 [1;37mkeyctl05:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.125s)
 [1;37mkeyctl17:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.024s)
 [1;37mkeyctl21:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.023s)
 [1;37mkeyctl29:  [0m [1;31mfail [0m |  [1;33mtainted [0m  (0.035s)
 [1;37mkill02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (10.025s)
 [1;37mkill03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.622s)
 [1;37mlandlock02:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.025s)
 [1;37mlistxattr03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.021s)
 [1;37mllseek03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.029s)
 [1;37mlseek02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.028s)
 [1;37mmkdirat01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.016s)
 [1;37mmlock01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.034s)
 [1;37mmmap20:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.030s)
 [1;37mmove_mount03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.036s)
 [1;37mpkey01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (3.952s)
 [1;37mmq_notify01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.077s)
 [1;37mmq_notify02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.043s)
 [1;37mmremap01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.053s)
 [1;37mmremap09:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.047s)
 [1;37mmsgget02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.047s)
 [1;37mmsgrcv02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.055s)
 [1;37mmsync01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37mname_to_handle_at01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.028s)
 [1;37mopen02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.024s)
 [1;37mopen03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.030s)
 [1;37mopen14:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.620s)
 [1;37mopen15:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.047s)
 [1;37mopenat01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.032s)
 [1;37mmincore03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.044s)
 [1;37mmincore04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.032s)
 [1;37mmadvise01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.072s)
 [1;37mmadvise06:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.036s)
 [1;37mpause02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.041s)
 [1;37mpidfd_getfd01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.026s)
 [1;37mpidfd_open02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.036s)
 [1;37mpipe08:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.041s)
 [1;37mpipe09:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.029s)
 [1;37mpipe2_04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.030s)
 [1;37mpipeio_7:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.048s)
 [1;37mpreadv202:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.050s)
 [1;37mprocess_vm_readv01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.052s)
 [1;37mpselect03_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.050s)
 [1;37mptrace03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.040s)
 [1;37mptrace11:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.022s)
 [1;37mpwrite03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37mpwrite04_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.022s)
 [1;37mpwritev02_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.024s)
 [1;37mpwritev03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (12.424s)
 [1;37mpwritev201_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37mpwritev202:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.032s)
 [1;37mquotactl05:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.456s)
 [1;37mread01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.041s)
 [1;37mreadlinkat02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.043s)
 [1;37mreboot01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.028s)
 [1;37mremovexattr01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.023s)
 [1;37mrename07:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (12.595s)
 [1;37mrename15:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (13.111s)
 [1;37mrequest_key02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (2.049s)
 [1;37mrequest_key06:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.110s)
 [1;37mrt_sigsuspend01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (1.040s)
 [1;37msched_get_priority_min01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37msched_setparam01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.031s)
 [1;37msched_setattr02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.031s)
 [1;37msched_getattr01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.020s)
 [1;37msemctl06:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.093s)
 [1;37msemop02:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.038s)
 [1;37msemop04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.355s)
 [1;37msend01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.017s)
 [1;37msendfile03_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.041s)
 [1;37msendfile04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.030s)
 [1;37msendfile07_64:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.031s)
 [1;37msendmsg01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.033s)
 [1;37mset_tid_address01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.041s)
 [1;37msetdomainname01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.027s)
 [1;37msetfsuid01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.025s)
 [1;37msgetmask01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.047s)
 [1;37msetpgrp01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.015s)
 [1;37msetpriority01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.088s)
 [1;37msetregid01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.039s)
 [1;37msetreuid07:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.032s)
 [1;37msetuid01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.027s)
 [1;37mshmctl07:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.026s)
 [1;37mshmget02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.038s)
 [1;37msignal02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.049s)
 [1;37msplice03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.023s)
 [1;37mssetmask01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.019s)
 [1;37mstatmount01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.378s)
 [1;37mstatmount02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (12.157s)
 [1;37mstatmount04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (13.284s)
 [1;37mstatmount07:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.341s)
 [1;37mstatfs02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.028s)
 [1;37mswapoff01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (37.259s)
 [1;37mswitch01:  [0m [1;36mskip [0m |  [1;33mtainted [0m  (0.629s)
 [1;37msymlink02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.030s)
 [1;37msysinfo02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.048s)
 [1;37mtimerfd_settime01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.025s)
 [1;37mtimer_delete02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.028s)
 [1;37muserfaultfd04:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.047s)
 [1;37mutime03:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (12.928s)
 [1;37mutime05:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (12.816s)
 [1;37mwait02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.046s)
 [1;37mwait402:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.023s)
 [1;37mwaitpid01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.106s)
 [1;37mwaitpid06:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.052s)
 [1;37mwaitid01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.027s)
 [1;37mwaitid09:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.027s)
 [1;37mwritev02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.017s)
 [1;37mfutex_wait01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.053s)
 [1;37mfutex_wait_bitset01:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.240s)
 [1;37mio_uring02:  [0m [1;32mpass [0m |  [1;33mtainted [0m  (0.046s)

Execution time: 5m 38s

Disconnecting from SUT: default

Target information
──────────────────
Kernel:   Linux 7.4.0-rc4+ #1 SMP PREEMPT Sat Dec  5 17:40:02 CST 2026
Cmdline:  ip=::::lkp-ivb-d04::dhcp
          root=/dev/ram0
          RESULT_ROOT=/result/ltp/1HDD-xfs-syscalls-07/lkp-ivb-d04/debian-13-x86_64-20250902.cgz/x86_64-rhel-9.4-ltp/gcc-14/002009e32e6e993e09be4adfa4d75524a1bceac5/0
          BOOT_IMAGE=/pkg/linux/x86_64-rhel-9.4-ltp/gcc-14/002009e32e6e993e09be4adfa4d75524a1bceac5/vmlinuz-7.4.0-rc4+
          branch=internal-devel/devel-hourly-20261203-082729
          job=/lkp/jobs/scheduled/lkp-ivb-d04/ltp-1HDD-xfs-syscalls-07-debian-13-x86_64-20250902.cgz-002009e32e6e-20261205-15895-1q3hggl-1.yaml
          user=lkp
          ARCH=x86_64
          kconfig=x86_64-rhel-9.4-ltp
          commit=002009e32e6e993e09be4adfa4d75524a1bceac5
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
          keep_initrds=/osimage/pkg/debian-13-x86_64-20250902.cgz/ltp-x86_64-0e2b5ce42-1_20261128.cgz
          acpi_rsdp=0x000f0490
Machine:  unknown
Arch:     x86_64
RAM:      6891944 kB
Swap:     0 kB
Distro:   debian 13

────────────────────────
      TEST SUMMARY
────────────────────────
Suite:   syscalls-07
Runtime: 5m 29s
Runs:    184

Results:
    Passed:   1294
    Failed:   1
    Broken:   0
    Skipped:  25
    Warnings: 0

 [1;31mFailures: [0m
    • keyctl29

Session stopped
/tmp/kirk.root/latest is not found


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261208/202612081050.6dc02321-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

