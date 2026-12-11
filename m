Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954764;
	b=bd4cQkLonsuTChF6c1+Slr/7Kp9YNi9ytjEDMHEHZ3Kq385i43jCeg9WotPE1XjjdsVI
	 UXqaoPugIFt/l0/n00X6l8oNk7KYfdr8Yx61LM2cp+1iILVnZ8MNQyoKM6z+9jFs6erV7
	 qwXqT548BMVirfO0wqIlfds5Jlla8OPj+Ebp4GB17yYb5qzsvgc9JmRolkhVl+OlD9ugx
	 mh+h5Hjq5ttt2dLOy6IoeJ16CMW/aNG9+buSDwPqrFrHJRFPixX9A5xXapbtY+0TzUZWS
	 CJsLQFZ3Vb5LUNnESt5qHMmaF/m4Oo6hhnxGGSuhE4m+TrUt30CvwQr7Yj7rnVhNIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=sEyvBV7/JlIbccAyfpZtiSCd/qgUbCHAOGrq6EQJJxU=;
	b=q2SYSQ8smMpsTKoR5hbqzh1zG7r0fo2Z59KigoJl0hKbuWAgmofZ2YUKYJ0LgkwwBHnH
	 DFvzKdc51j6uZKwcEbDhQQ6Wu/nv5p2ypxG6AiU6f57gpg+qGr9tuEGG7K7Y5s/ntHCCk
	 EGkR01Y2tQYre0gdG5uO1RMK6PTq+28q/KcyPsq6KeK7xi91uNXHO0zyVW+2T5RIQvqmW
	 NU1WdD1vWBvLojylINFRUP09l++fuvcEJLJiTXKy3Tj4A49jqKqNZsrd8KXdh3zqkfjfY
	 kraolW5DgOkS8pE3dVUEuhh9tuIaULk7vz9CsxgfxbzYliOucF5HGHS1gc5OhdLtK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X9sfA+jP;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95408606A31A
	for <oe-lkp@lists.linux.dev>; Fri, 11 Dec 2026 02:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95408606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X9sfA+jP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954760; x=1828490760;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sEyvBV7/JlIbccAyfpZtiSCd/qgUbCHAOGrq6EQJJxU=;
  b=X9sfA+jP7bIBxReT7YQuRzzI4aQpVC3ttmkMMSB/x4eNurI8AZWCpzfz
   TCYfNuQaW6fbudJ1mm2aWTBSe6HxOEJ87GmCevuDOaEOwG491DXhFgmVP
   IOw4+yolMtxMpU8M8nwcb2ZNepszKoAqNegisC6d49R15xSDRRH6qhcCl
   2goqcU7BGcYd7diCcPH05o9zCf0F6lDgnmlb4xN0s8pvDVKV1CpBNaO6q
   MRPdFTNKmV/zZ/oL/SKrDuGChbuIgLnzGIrgqIeuCEGO+vQqIrxEgmuAG
   G4/MnLXv9na+uKE5vRCH6+M3sh3VsyYs6WMcBOBjQdLuPWn0gJrQ/Sg24
   Q==;
X-CSE-ConnectionGUID: 5FBUj9C0StSgYOGO6uPXyw==
X-CSE-MsgGUID: 4YGP2DXVQa2gA8EGlwWU3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958964"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958964"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:06:00 -0800
X-CSE-ConnectionGUID: pIDMCwkoTZqYrMydLPTUqw==
X-CSE-MsgGUID: JeMmeXvKSaGkWU4FKhXAMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15696173"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:05:57 -0800
Date: Fri, 11 Dec 2026 10:05:55 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, aubrey.li@linux.intel.com,
	yu.c.chen@intel.com, yi1.lai@intel.com
Subject: [linus:master] [sched]  9213aa4784:
 BUG:KCSAN:data-race_in_print_report/set_nlink
Message-ID: <20261211023544.bbbe8904-lkp@intel.com>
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

kernel test robot noticed "BUG:KCSAN:data-race_in_print_report/set_nlink" on:

commit: 9213aa4784cf4e63e6d8d30ba71fd61c3d110247 ("sched: Default enable HRTICK when deferred rearming is enabled") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

[test failed on linux-next/master 9506959bd8b31926e29de94eb4edadf4ff2b1653]

in testcase: boot

config: x86_64-randconfig-2200-20261008
compiler: gcc-14
test machine: qemu-system-x86_64 -enable-kvm -cpu Nehalem,enforce -smp 4 -m 16G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261211023544.bbbe8904-lkp@intel.com


[  114.116370][  T125] ==================================================================
[  114.122269][  T125] BUG: KCSAN: data-race in kernfs_refresh_inode / print_report
[  114.127776][  T125]
[  114.129614][  T125] write to 0xffff8f37d6cd0030 of 2 bytes by task 1 on cpu 0:
[  114.134875][  T125]  kernfs_refresh_inode+0x31/0x160
[  114.138673][  T125]  kernfs_iop_permission+0x50/0x80
[  114.142375][  T125]  inode_permission+0x108/0x190
[  114.145968][  T125]  link_path_walk+0x333/0x790
[  114.149408][  T125]  path_lookupat+0x62/0x3b0
[  114.152544][  T125]  filename_lookup+0x6f/0xf0
[  114.155958][  T125]  path_removexattrat+0x129/0x200
[  114.159665][  T125]  __x64_sys_removexattr+0x38/0x50
[  114.163388][  T125]  x64_sys_call+0x18ed/0x1f90
[  114.166842][  T125]  do_syscall_64+0x111/0x940
[  114.170279][  T125]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  114.174508][  T125]
[  114.176306][  T125] read to 0xffff8f37d6cd0030 of 2 bytes by task 125 on cpu 0:
[  114.181672][  T125]  print_report+0x68/0x400
[  114.184952][  T125]  kcsan_report_known_origin+0x118/0x170
[  114.188843][  T125]  kcsan_setup_watchpoint+0x331/0x430
[  114.192766][  T125]  common_perm_cond+0x8e/0xe0
[  114.196243][  T125]  apparmor_inode_getattr+0x23/0x40
[  114.199985][  T125]  security_inode_getattr+0x4b/0xa0
[  114.203736][  T125]  vfs_getattr+0x26/0x60
[  114.206769][  T125]  vfs_fstat+0x47/0x70
[  114.209799][  T125]  __do_sys_newfstat+0x2c/0x60
[  114.213233][  T125]  __x64_sys_newfstat+0x31/0x50
[  114.216805][  T125]  x64_sys_call+0x1258/0x1f90
[  114.220199][  T125]  do_syscall_64+0x111/0x940
[  114.223746][  T125]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  114.228005][  T125]
[  114.229931][  T125] Reported by Kernel Concurrency Sanitizer on:
[  114.234075][  T125] CPU: 0 UID: 0 PID: 125 Comm: udevadm Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  114.244880][  T125] Tainted: [T]=RANDSTRUCT
[  114.248061][  T125] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  114.255012][  T125] ==================================================================
         Starting systemd-sysctl.service - Apply Kernel Variables...
         Starting systemd-sysusers.service - Create System Users...
[  OK  ] Mounted sys-kernel-config.mount - Kernel Configuration File System.
[  OK  ] Finished systemd-sysctl.service - Apply Kernel Variables.
[  OK  ] Finished systemd-sysusers.service - Create System Users.
[  116.054623][    C0] random: crng init done
[  OK  ] Finished systemd-random-seed.service - Load/Save OS Random Seed.
[  OK  ] Reached target local-fs.target - Local File Systems.
         Starting rpc-statd-notify.service - Notify NFS peers of a restart...
[  OK  ] Started systemd-journald.service - Journal Service.
[  OK  ] Started rpc-statd-notify.service - Notify NFS peers of a restart.
         Mounting run-rpc_pipefs.mount - RPC Pipe File System...
         Starting ldconfig.service - Rebuild Dynamic Linker Cache...
         Starting rpcbind.service - RPC bind portmap service...
[FAILED] Failed to mount run-rpc_pipefs.mount - RPC Pipe File System.
See 'systemctl status run-rpc_pipefs.mount' for details.
[  OK  ] Reached target nfs-client.target - NFS client services.
[  OK  ] Started rpcbind.service - RPC bind portmap service.
[  OK  ] Reached target remote-fs.target - Remote File Systems.
[  OK  ] Reached target rpcbind.target - RPC Port Mapper.
[  OK  ] Finished ldconfig.service - Rebuild Dynamic Linker Cache.
         Starting systemd-update-done.service - Update is Completed...
[  OK  ] Finished systemd-update-done.service - Update is Completed.
[*     ] Job systemd-udev-trigger.service/start running (17s / no limit)
[  136.089567][  T181] ==================================================================
[  136.102231][  T181] BUG: KCSAN: data-race in print_report / set_nlink
[  136.106908][  T181]
[  136.108773][  T181] read to 0xffff8f37d6cd037c of 4 bytes by task 185 on cpu 0:
[  136.114129][  T181]  set_nlink+0x34/0x90
[  136.117072][  T181]  kernfs_refresh_inode+0x145/0x160
[  136.120783][  T181]  kernfs_iop_permission+0x50/0x80
[  136.124526][  T181]  inode_permission+0x108/0x190
[  136.128064][  T181]  link_path_walk+0x333/0x790
[  136.131332][  T181]  path_openat+0x194/0x230
[  136.134149][  T181]  do_file_open+0x192/0x1f0
[  136.137396][  T181]  do_sys_openat2+0x64/0xb0
[  136.140653][  T181]  do_sys_open+0x3e/0x70
[  136.143815][  T181]  __x64_sys_openat+0x57/0x70
[  136.147098][  T181]  x64_sys_call+0xbc9/0x1f90
[  136.150147][  T181]  do_syscall_64+0x111/0x940
[  136.153423][  T181]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  136.160411][  T181]
[  136.162121][  T181] write to 0xffff8f37d6cd037c of 4 bytes by task 181 on cpu 0:
[  136.166717][  T181]  print_report+0x68/0x400
[  136.171174][  T181]  kcsan_report_known_origin+0x118/0x170
[  136.174939][  T181]  kcsan_setup_watchpoint+0x331/0x430
[  136.180315][  T181]  set_nlink+0x75/0x90
[  136.183259][  T181]  kernfs_refresh_inode+0x145/0x160
[  136.187005][  T181]  kernfs_iop_getattr+0x62/0xa0
[  136.190392][  T181]  vfs_getattr_nosec+0x132/0x1a0
[  136.200476][  T181]  vfs_getattr+0x3e/0x60
[  136.203489][  T181]  vfs_fstat+0x47/0x70
[  136.206362][  T181]  __do_sys_newfstat+0x2c/0x60
[  136.209561][  T181]  __x64_sys_newfstat+0x31/0x50
[  136.212773][  T181]  x64_sys_call+0x1258/0x1f90
[  136.216080][  T181]  do_syscall_64+0x111/0x940
[  136.219127][  T181]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  136.223012][  T181]
[  136.224756][  T181] Reported by Kernel Concurrency Sanitizer on:
[  136.235314][  T181] CPU: 0 UID: 0 PID: 181 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  136.246669][  T181] Tainted: [T]=RANDSTRUCT
[  136.249798][  T181] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  136.257035][  T181] ==================================================================
[  137.263780][  T188] ==================================================================
[  137.273556][  T188] BUG: KCSAN: data-race in kernfs_refresh_inode / print_report
[  137.282736][  T188]
[  137.284562][  T188] write to 0xffff8f37d6d65d10 of 2 bytes by task 187 on cpu 0:
[  137.289897][  T188]  kernfs_refresh_inode+0x31/0x160
[  137.293599][  T188]  kernfs_iop_permission+0x50/0x80
[  137.298041][  T188]  inode_permission+0x108/0x190
[  137.301428][  T188]  link_path_walk+0x21b/0x790
[  137.304623][  T188]  path_openat+0x194/0x230
[  137.313098][  T188]  do_file_open+0x192/0x1f0
[  137.319586][  T188]  do_sys_openat2+0x64/0xb0
[  137.322537][  T188]  do_sys_open+0x3e/0x70
[  137.330782][  T188]  __x64_sys_openat+0x57/0x70
[  137.333861][  T188]  x64_sys_call+0xbc9/0x1f90
[  137.336911][  T188]  do_syscall_64+0x111/0x940
[  137.339920][  T188]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  137.343676][  T188]
[  137.350695][  T188] read to 0xffff8f37d6d65d10 of 2 bytes by task 188 on cpu 0:
[  137.355876][  T188]  print_report+0x68/0x400
[  137.363038][  T188]  kcsan_report_known_origin+0x118/0x170
[  137.369636][  T188]  kcsan_setup_watchpoint+0x331/0x430
[  137.374557][  T188]  __fput+0x27d/0x3e0
[  137.377367][  T188]  fput_close_sync+0x10f/0x130
[  137.384849][  T188]  __do_sys_close+0x55/0x90
[  137.388099][  T188]  __x64_sys_close+0x20/0x40
[  137.391395][  T188]  x64_sys_call+0x98/0x1f90
[  137.394531][  T188]  do_syscall_64+0x111/0x940
[  137.397797][  T188]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  137.402350][  T188]
[  137.404033][  T188] Reported by Kernel Concurrency Sanitizer on:
[  137.408363][  T188] CPU: 0 UID: 0 PID: 188 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  137.419570][  T188] Tainted: [T]=RANDSTRUCT
[  137.422683][  T188] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  137.429719][  T188] ==================================================================
[  140.315856][  T191] ==================================================================
[  140.325649][  T191] BUG: KCSAN: data-race in kernfs_refresh_inode / print_report
[  140.331079][  T191]
[  140.332933][  T191] write to 0xffff8f37d6ea1840 of 2 bytes by task 178 on cpu 0:
[  140.342336][  T191]  kernfs_refresh_inode+0x31/0x160
[  140.346006][  T191]  kernfs_iop_getattr+0x62/0xa0
[  140.349507][  T191]  vfs_getattr_nosec+0x132/0x1a0
[  140.353078][  T191]  vfs_getattr+0x3e/0x60
[  140.356247][  T191]  vfs_fstat+0x47/0x70
[  140.359165][  T191]  __do_sys_newfstat+0x2c/0x60
[  140.383451][  T191]  __x64_sys_newfstat+0x31/0x50
[  140.387011][  T191]  x64_sys_call+0x1258/0x1f90
[  140.390363][  T191]  do_syscall_64+0x111/0x940
[  140.397942][  T191]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  140.401639][  T191]
[  140.403259][  T191] read to 0xffff8f37d6ea1840 of 2 bytes by task 191 on cpu 0:
[  140.408596][  T191]  print_report+0x68/0x400
[  140.414387][  T191]  kcsan_report_known_origin+0x118/0x170
[  140.418511][  T191]  kcsan_setup_watchpoint+0x331/0x430
[  140.422379][  T191]  generic_fillattr+0xf1/0x370
[  140.425778][  T191]  kernfs_iop_getattr+0x77/0xa0
[  140.429169][  T191]  vfs_getattr_nosec+0x132/0x1a0
[  140.432667][  T191]  vfs_getattr+0x3e/0x60
[  140.435742][  T191]  vfs_fstat+0x47/0x70
[  140.438709][  T191]  __do_sys_newfstat+0x2c/0x60
[  140.442685][  T191]  __x64_sys_newfstat+0x31/0x50
[  140.451537][  T191]  x64_sys_call+0x1258/0x1f90
[  140.454917][  T191]  do_syscall_64+0x111/0x940
[  140.458300][  T191]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  140.462466][  T191]
[  140.464254][  T191] Reported by Kernel Concurrency Sanitizer on:
[  140.468584][  T191] CPU: 0 UID: 0 PID: 191 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  140.479632][  T191] Tainted: [T]=RANDSTRUCT
[  140.482689][  T191] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  140.489912][  T191] ==================================================================
[  141.395337][  T194] ==================================================================
[  141.401043][  T194] BUG: KCSAN: data-race in common_perm_cond / print_report
[  141.410707][  T194]
[  141.418883][  T194] read to 0xffff8f37d6e839f0 of 2 bytes by task 177 on cpu 0:
[  141.424185][  T194]  common_perm_cond+0x8e/0xe0
[  141.427659][  T194]  apparmor_inode_getattr+0x23/0x40
[  141.431479][  T194]  security_inode_getattr+0x4b/0xa0
[  141.435228][  T194]  vfs_getattr+0x26/0x60
[  141.438420][  T194]  vfs_fstat+0x47/0x70
[  141.441325][  T194]  __do_sys_newfstat+0x2c/0x60
[  141.444852][  T194]  __x64_sys_newfstat+0x31/0x50
[  141.448402][  T194]  x64_sys_call+0x1258/0x1f90
[  141.451814][  T194]  do_syscall_64+0x111/0x940
[  141.455157][  T194]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  141.459341][  T194]
[  141.461088][  T194] write to 0xffff8f37d6e839f0 of 2 bytes by task 194 on cpu 0:
[  141.466478][  T194]  print_report+0x68/0x400
[  141.469651][  T194]  kcsan_report_known_origin+0x118/0x170
[  141.473671][  T194]  kcsan_setup_watchpoint+0x331/0x430
[  141.477473][  T194]  kernfs_refresh_inode+0x31/0x160
[  141.481161][  T194]  kernfs_iop_permission+0x50/0x80
[  141.484887][  T194]  inode_permission+0x108/0x190
[  141.488394][  T194]  link_path_walk+0x333/0x790
[  141.491848][  T194]  path_lookupat+0x62/0x3b0
[  141.495074][  T194]  path_openat+0x132/0x230
[  141.498358][  T194]  do_file_open+0x192/0x1f0
[  141.501643][  T194]  do_sys_openat2+0x64/0xb0
[  141.504953][  T194]  do_sys_open+0x3e/0x70
[  141.508060][  T194]  __x64_sys_openat+0x57/0x70
[  141.511527][  T194]  x64_sys_call+0xbc9/0x1f90
[  141.514811][  T194]  do_syscall_64+0x111/0x940
[  141.518183][  T194]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  141.522408][  T194]
[  141.524195][  T194] Reported by Kernel Concurrency Sanitizer on:
[  141.528960][  T194] CPU: 0 UID: 0 PID: 194 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  141.543349][  T194] Tainted: [T]=RANDSTRUCT
[  141.550912][  T194] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  141.559766][  T194] ==================================================================
[  144.841931][  T191] ==================================================================
[  144.850863][  T191] BUG: KCSAN: data-race in kernfs_refresh_inode / print_report
[  144.866278][  T191]
[  144.869975][  T191] write to 0xffff8f37d6e839f0 of 2 bytes by task 186 on cpu 0:
[  144.882311][  T191]  kernfs_refresh_inode+0x31/0x160
[  144.885885][  T191]  kernfs_iop_getattr+0x62/0xa0
[  144.889278][  T191]  vfs_getattr_nosec+0x132/0x1a0
[  144.892968][  T191]  vfs_getattr+0x3e/0x60
[  144.896464][  T191]  vfs_fstat+0x47/0x70
[  144.899568][  T191]  __do_sys_newfstat+0x2c/0x60
[  144.903424][  T191]  __x64_sys_newfstat+0x31/0x50
[  144.907122][  T191]  x64_sys_call+0x1258/0x1f90
[  144.910517][  T191]  do_syscall_64+0x111/0x940
[  144.926412][  T191]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  144.930581][  T191]
[  144.932423][  T191] read to 0xffff8f37d6e839f0 of 2 bytes by task 191 on cpu 0:
[  144.937687][  T191]  print_report+0x68/0x400
[  144.940762][  T191]  kcsan_report_known_origin+0x118/0x170
[  144.944373][  T191]  kcsan_setup_watchpoint+0x331/0x430
[  144.948052][  T191]  __fput+0x27d/0x3e0
[  144.950851][  T191]  fput_close_sync+0x10f/0x130
[  144.954613][  T191]  __do_sys_close+0x55/0x90
[  144.957517][  T191]  __x64_sys_close+0x20/0x40
[  144.964937][  T191]  x64_sys_call+0x98/0x1f90
[  144.974069][  T191]  do_syscall_64+0x111/0x940
[  144.977211][  T191]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  144.981030][  T191]
[  144.982735][  T191] Reported by Kernel Concurrency Sanitizer on:
[  144.986890][  T191] CPU: 0 UID: 0 PID: 191 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  144.998674][  T191] Tainted: [T]=RANDSTRUCT
[  145.001867][  T191] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  145.012671][  T191] ==================================================================
[  147.594275][  T125] ==================================================================
[  147.599886][  T125] BUG: KCSAN: data-race in print_report / set_nlink
[  147.609718][  T125]
[  147.611582][  T125] write to 0xffff8f37d6e83d3c of 4 bytes by task 189 on cpu 0:
[  147.616828][  T125]  set_nlink+0x75/0x90
[  147.619796][  T125]  kernfs_refresh_inode+0x145/0x160
[  147.623370][  T125]  kernfs_iop_permission+0x50/0x80
[  147.632167][  T125]  inode_permission+0x108/0x190
[  147.635455][  T125]  link_path_walk+0x21b/0x790
[  147.638745][  T125]  path_openat+0x194/0x230
[  147.646463][  T125]  do_file_open+0x192/0x1f0
[  147.649633][  T125]  do_sys_openat2+0x64/0xb0
[  147.652724][  T125]  do_sys_open+0x3e/0x70
[  147.655732][  T125]  __x64_sys_openat+0x57/0x70
[  147.659008][  T125]  x64_sys_call+0xbc9/0x1f90
[  147.662391][  T125]  do_syscall_64+0x111/0x940
[  147.665547][  T125]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  147.673727][  T125]
[  147.675259][  T125] read to 0xffff8f37d6e83d3c of 4 bytes by task 125 on cpu 0:
[  147.679829][  T125]  print_report+0x68/0x400
[  147.682537][  T125]  kcsan_report_known_origin+0x118/0x170
[  147.685915][  T125]  kcsan_setup_watchpoint+0x331/0x430
[  147.689149][  T125]  set_nlink+0x34/0x90
[  147.691670][  T125]  kernfs_refresh_inode+0x145/0x160
[  147.698114][  T125]  kernfs_iop_permission+0x50/0x80
[  147.701155][  T125]  inode_permission+0x108/0x190
[  147.704127][  T125]  link_path_walk+0x21b/0x790
[  147.707033][  T125]  path_openat+0x194/0x230
[  147.709737][  T125]  do_file_open+0x192/0x1f0
[  147.712424][  T125]  do_sys_openat2+0x64/0xb0
[  147.715180][  T125]  do_sys_open+0x3e/0x70
[  147.717776][  T125]  __x64_sys_openat+0x57/0x70
[  147.720517][  T125]  x64_sys_call+0xbc9/0x1f90
[  147.723320][  T125]  do_syscall_64+0x111/0x940
[  147.726073][  T125]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  147.729635][  T125]
[  147.731109][  T125] Reported by Kernel Concurrency Sanitizer on:
[  147.734718][  T125] CPU: 0 UID: 0 PID: 125 Comm: udevadm Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  147.743673][  T125] Tainted: [T]=RANDSTRUCT
[  147.746324][  T125] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  147.752285][  T125] ==================================================================
[  148.358507][  T182] ==================================================================
[  148.363333][  T182] BUG: KCSAN: data-race in kernfs_refresh_inode / print_report
[  148.368805][  T182]
[  148.370256][  T182] write to 0xffff8f3824eab520 of 2 bytes by task 125 on cpu 0:
[  148.377070][  T182]  kernfs_refresh_inode+0x31/0x160
[  148.380126][  T182]  kernfs_iop_permission+0x50/0x80
[  148.383130][  T182]  inode_permission+0x108/0x190
[  148.386081][  T182]  link_path_walk+0x21b/0x790
[  148.399180][  T182]  path_openat+0x194/0x230
[  148.402126][  T182]  do_file_open+0x192/0x1f0
[  148.408396][  T182]  do_sys_openat2+0x64/0xb0
[  148.411161][  T182]  do_sys_open+0x3e/0x70
[  148.413713][  T182]  __x64_sys_openat+0x57/0x70
[  148.416966][  T182]  x64_sys_call+0xbc9/0x1f90
[  148.430166][  T182]  do_syscall_64+0x111/0x940
[  148.432843][  T182]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  148.436547][  T182]
[  148.450041][  T182] read to 0xffff8f3824eab520 of 2 bytes by task 182 on cpu 0:
[  148.454393][  T182]  print_report+0x68/0x400
[  148.456979][  T182]  kcsan_report_known_origin+0x118/0x170
[  148.464490][  T182]  kcsan_setup_watchpoint+0x331/0x430
[  148.468042][  T182]  generic_fillattr+0xf1/0x370
[  148.470898][  T182]  kernfs_iop_getattr+0x77/0xa0
[  148.473691][  T182]  vfs_getattr_nosec+0x132/0x1a0
[  148.476619][  T182]  vfs_getattr+0x3e/0x60
[  148.479490][  T182]  vfs_fstat+0x47/0x70
[  148.485199][  T182]  __do_sys_newfstat+0x2c/0x60
[  148.488108][  T182]  __x64_sys_newfstat+0x31/0x50
[  148.491054][  T182]  x64_sys_call+0x1258/0x1f90
[  148.493847][  T182]  do_syscall_64+0x111/0x940
[  148.496608][  T182]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  148.500020][  T182]
[  148.501528][  T182] Reported by Kernel Concurrency Sanitizer on:
[  148.505050][  T182] CPU: 0 UID: 0 PID: 182 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  148.518472][  T182] Tainted: [T]=RANDSTRUCT
[  148.521100][  T182] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  148.527201][  T182] ==================================================================
[  153.463269][  T189] ==================================================================
[  153.468512][  T189] BUG: KCSAN: data-race in percpu_counter_add / print_report
[  153.477587][  T189]
[  153.479344][  T189] write to 0xffffffffa71a0310 of 8 bytes by task 192 on cpu 0:
[  153.489892][  T189]  percpu_counter_add+0x3e/0x70
[  153.493984][  T189]  alloc_empty_file+0xf9/0x160
[  153.497339][  T189]  path_openat+0x54/0x230
[  153.500306][  T189]  do_file_open+0x192/0x1f0
[  153.503332][  T189]  do_sys_openat2+0x64/0xb0
[  153.506545][  T189]  do_sys_open+0x3e/0x70
[  153.509593][  T189]  __x64_sys_openat+0x57/0x70
[  153.512795][  T189]  x64_sys_call+0xbc9/0x1f90
[  153.519463][  T189]  do_syscall_64+0x111/0x940
[  153.522835][  T189]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  153.527054][  T189]
[  153.528868][  T189] read to 0xffffffffa71a0310 of 8 bytes by task 189 on cpu 0:
[  153.534233][  T189]  print_report+0x68/0x400
[  153.537537][  T189]  kcsan_report_known_origin+0x118/0x170
[  153.541612][  T189]  kcsan_setup_watchpoint+0x331/0x430
[  153.545482][  T189]  alloc_empty_file+0x21/0x160
[  153.548962][  T189]  path_openat+0x54/0x230
[  153.552205][  T189]  do_file_open+0x192/0x1f0
[  153.555299][  T189]  do_sys_openat2+0x64/0xb0
[  153.558426][  T189]  do_sys_open+0x3e/0x70
[  153.561419][  T189]  __x64_sys_openat+0x57/0x70
[  153.564600][  T189]  x64_sys_call+0xbc9/0x1f90
[  153.568056][  T189]  do_syscall_64+0x111/0x940
[  153.577763][  T189]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  153.581916][  T189]
[  153.583715][  T189] value changed: 0x0000000000000140 -> 0x000000000000013e
[  153.588687][  T189]
[  153.590441][  T189] Reported by Kernel Concurrency Sanitizer on:
[  153.594795][  T189] CPU: 0 UID: 0 PID: 189 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  153.610836][  T189] Tainted: [T]=RANDSTRUCT
[  153.613932][  T189] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  153.621273][  T189] ==================================================================
[K[  155.606403][  T181] ==================================================================
[  155.606403][  T181] ==================================================================
[  155.612168][  T181] BUG: KCSAN: data-race in fill_mg_cmtime / print_report
[  155.616787][  T181]
[  155.618647][  T181] read to 0xffff8f38251173c0 of 8 bytes by task 184 on cpu 0:
[  155.623835][  T181]  fill_mg_cmtime+0x9a/0x210
[  155.627236][  T181]  generic_fillattr+0x1e0/0x370
[  155.630584][  T181]  shmem_getattr+0x158/0x200
[  155.633823][  T181]  vfs_getattr_nosec+0x132/0x1a0
[  155.637361][  T181]  vfs_getattr+0x3e/0x60
[  155.640515][  T181]  vfs_statx_path+0x33/0x140
[  155.643893][  T181]  vfs_statx+0x73/0xc0
[  155.646877][  T181]  vfs_fstatat+0x5a/0x90
[  155.649986][  T181]  __do_sys_newfstatat+0x43/0x80
[  155.653485][  T181]  __x64_sys_newfstatat+0x54/0x80
[  155.656941][  T181]  x64_sys_call+0x1b31/0x1f90
[  155.660436][  T181]  do_syscall_64+0x111/0x940
[  155.663814][  T181]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  155.668116][  T181]
[  155.669819][  T181] write to 0xffff8f38251173c0 of 8 bytes by task 181 on cpu 0:
[  155.678436][  T181]  print_report+0x68/0x400
[  155.681448][  T181]  kcsan_report_known_origin+0x118/0x170
[  155.685364][  T181]  kcsan_setup_watchpoint+0x331/0x430
[  155.689259][  T181]  inode_set_ctime_current+0x24b/0x390
[  155.693245][  T181]  shmem_mknod+0x105/0x180
[  155.696441][  T181]  shmem_create+0x3a/0x60
[  155.699644][  T181]  lookup_open+0x448/0x4c0
[  155.703294][  T181]  open_last_lookups+0x2a0/0x510
[  155.706862][  T181]  path_openat+0x1a9/0x230
[  155.710114][  T181]  do_file_open+0x192/0x1f0
[  155.713364][  T181]  do_sys_openat2+0x64/0xb0
[  155.722258][  T181]  do_sys_open+0x3e/0x70
[  155.725402][  T181]  __x64_sys_openat+0x57/0x70
[  155.734804][  T181]  x64_sys_call+0xbc9/0x1f90
[  155.738153][  T181]  do_syscall_64+0x111/0x940
[  155.741460][  T181]  entry_SYSCALL_64_after_hwframe+0x66/0x6e
[  155.745637][  T181]
[  155.747433][  T181] Reported by Kernel Concurrency Sanitizer on:
[  155.751459][  T181] CPU: 0 UID: 0 PID: 181 Comm: (udev-worker) Tainted: G                T   7.0.0-rc1-00048-g9213aa4784cf #1 PREEMPT(lazy)  eb9d92bd9768c8d18df3d9cf1c22a1ff55f58193
[  155.764218][  T181] Tainted: [T]=RANDSTRUCT
[  155.767338][  T181] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  155.778012][  T181] ==================================================================



Kboot worker: igk-lkp-worker79
Elapsed time: 180
Host load: peak load1 248.37, peak cpu pressure 90.07%, qemu waited 3s for a cpu in 180s, container throttled 0s, 3 samples

kvm=(
qemu-system-x86_64
-enable-kvm
-cpu Nehalem,enforce
-kernel $kernel
-initrd initrd-vm-meta-3.cgz
-m 16384
-smp 4
-device e1000,netdev=net0
-netdev user,id=net0,hostfwd=tcp::32032-:22
-boot order=nc
-no-reboot
-device i6300esb
-device pci-testdev
-watchdog-action debug
-rtc base=localtime
-serial stdio
-display none
-monitor null
)

append=(
ip=::::vm-meta-3::dhcp
root=/dev/ram0
RESULT_ROOT=/result/boot/1/vm-nhm/debian-13-x86_64-20250902.cgz/x86_64-randconfig-2200-20261008/gcc-14/9213aa4784cf4e63e6d8d30ba71fd61c3d110247/9
BOOT_IMAGE=/pkg/linux/x86_64-randconfig-2200-20261008/gcc-14/9213aa4784cf4e63e6d8d30ba71fd61c3d110247/vmlinuz-7.0.0-rc1-00048-g9213aa4784cf
branch=internal-devel/devel-hourly-20261208-180544
job=/job-script
user=lkp
ARCH=x86_64
kconfig=x86_64-randconfig-2200-20261008
commit=9213aa4784cf4e63e6d8d30ba71fd61c3d110247
intremap=posted_msi
rcuperf.shutdown=0
rcuscale.shutdown=0
refscale.shutdown=0
audit=0
kunit.enable=0


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261211/20261211023544.bbbe8904-lkp@intel.com



--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


