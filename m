Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819914;
	b=SGXXSjyBOH3ptv5n/2F18+U9G4JISj1k3CuRujK67UA8FDHsq8sh64KPV7dgyNTVFMJZ
	 z52OtkJVptx2KclLzJ5fCnkFNG1l4mjd0CkXz0eLKQeyxEeXHiDLAmEbKkunOIxx4O1+K
	 iZ9t/vPfzDSItig7CT9wq4phWGoXab6HhGraIvr5GHJZgmN4cfJAEMCqHjJcdVxzPwtwv
	 cv0FMeH7oiG+cSSZm+4uJvgOJEZINrUHG40T0sJ89PJAqYSwC+O7EwqqMKbPQwpVmq1Vd
	 yOBdzYEn1FDo5Uze729naQps3acfaHQ0s4GdcmaCDIxjd3J37C/fHq48a5wj2wufqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819914;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Dp+bEZwNYcre1codZEKys0TZVaZaeFQuVx++oavMmts=;
	b=GpwDdr4j/xD9MBjxQ/+EWNsbpOIVfshfxN/AF9jIjpCX94Lu/nUZoQC94rfr0YpLNd9V
	 IwcHloKEq7y6hU3x5zceeTvTkitw+PdgOdMTESrgnQFIJKnV0/VKZskqKN3KH5cJNheuD
	 lUpRZ6h4+opq949PMDP8ERexAFJvjqEztaxv758AlTO7acpVCCXgD4euoPjvYiXG9w2Lo
	 ybBVmwuZFlJhiXbJUgNTkfrLzz6qFILZM/63dTk426yW8HuFr6WtCXP37P4RwhAtQjM84
	 7TO7aQ3pUsH5yMW8tjIYfz+dCD5iYlCqaPUlH46kmY0cG7XD2I4EoGfa6CELs4eJORg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvadcHu1;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECA8606A31A
	for <oe-lkp@lists.linux.dev>; Mon, 21 Dec 2026 02:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvadcHu1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797819913; x=1829355913;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Dp+bEZwNYcre1codZEKys0TZVaZaeFQuVx++oavMmts=;
  b=bvadcHu1C25HI/Vl3/nJGMlQfU0+T8nt1NcJwXin0H1D8p/Pt3oftGts
   3+3s31NSYyayOpUf5Pdk2Ppt9ZgE86vZZ9gvCRA2zZ92RkTP7MxVKocxS
   fNmdg3YPE8aNdoEWyrAXBL/AllX1++YdWmsARnswPfU5F+56omxKH3zgp
   FiXOzmEcEOZvXAbcaDnVjVi8UEpOG/AVVDvIrl/BOhyZiDxTRE1HZ3Mqg
   tq6LYMSWmDr4KZKCeX6QYIAZJiCWiC5yTh6FZed2RbJfLn2/jnVKcyTFL
   f8hcFXD/hgvPNonBg3H0NlYnLWfBr0wwtId+7zz5SzJzPm4iur22dE8Yl
   w==;
X-CSE-ConnectionGUID: C8WRM4LwQcypl16HyJ3NIg==
X-CSE-MsgGUID: x8SVmbs1Q0qCGLeN4cggMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6760582"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6760582"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:25:13 -0800
X-CSE-ConnectionGUID: AMJTFptxTb6HiQucIFyMHg==
X-CSE-MsgGUID: VHg2ILBSRqu2i0rAR0Rrgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="19312509"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:25:10 -0800
Date: Mon, 21 Dec 2026 10:25:06 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, aubrey.li@linux.intel.com,
	yu.c.chen@intel.com, yi1.lai@intel.com
Subject: [peterz-queue:sched/proxy] [sched/proxy]  5b40754689:
 WARNING:at_kernel/sched/sched.h:#update_se
Message-ID: <20261221093944.d0293141-lkp@intel.com>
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

kernel test robot noticed "WARNING:at_kernel/sched/sched.h:#update_se" on:

commit: 5b407546898c65af71f7bd912fbd297893925257 ("sched/proxy: Fix set_cpus_allowed_ptr() vs proxy")
https://git.kernel.org/cgit/linux/kernel/git/peterz/queue.git sched/proxy

in testcase: trinity
version: 
with following parameters:

	runtime: 300s
	group: group-02
	nr_groups: 5


config: x86_64-randconfig-001-20260521
compiler: gcc-14
test machine: qemu-system-x86_64 -enable-kvm -cpu Haswell-noTSX,enforce -smp 4 -m 16G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261221093944.d0293141-lkp@intel.com


[  275.562124][ T4884] ------------[ cut here ]------------
[  275.581176][ T4884] WARNING: kernel/sched/sched.h:1741 at update_se+0x1ca/0x5c0, CPU#3: trinity-c7/4884
[  275.591967][ T4884] Modules linked in:
[  275.601948][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Not tainted 7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  275.613525][ T4884] RIP: 0010:update_se+0x1ca/0x5c0
[  275.623281][ T4884] Code: 8b 44 24 60 4c 39 e8 49 0f 4c c5 49 89 44 24 60 eb 88 49 8d 7c 24 60 be ff ff ff ff e8 ff f4 e2 03 85 c0 0f 85 8a fe ff ff 90 <0f> 0b 90 e9 81 fe ff ff 48 b8 00 00 00 00 00 fc ff df 49 8d 7c 24
[  275.651493][ T4884] RSP: 0018:ffff888011327828 EFLAGS: 00010046
[  275.662062][ T4884] RAX: 0000000000000000 RBX: ffff88811bc70080 RCX: 0000000000000001
[  275.671783][ T4884] RDX: 0000000000000046 RSI: ffff8883aec388e0 RDI: ffff888162fd0b48
[  275.683527][ T4884] RBP: ffff888011327860 R08: 0000000000000001 R09: ffffed1002264f0c
[  275.693120][ T4884] R10: 0000000000000003 R11: 0000000000000000 R12: ffff8883aec38880
[  275.702906][ T4884] R13: ffff8883aedb8a10 R14: dffffc0000000000 R15: ffff8883aedb8880
[  275.712577][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  275.729636][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  275.733720][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  275.750021][ T4884] Call Trace:
[  275.752004][ T4884]  <TASK>
[  275.753802][ T4884]  ? sched_clock+0x11/0x40
[  275.763349][ T4884]  update_curr+0x2b/0x3c0
[  275.771128][ T4884]  pick_task_fair+0x1c0/0x300
[  275.780769][ T4884]  __schedule+0x40a/0x1980
[  275.783481][ T4884]  ? update_se+0x1c1/0x5c0
[  275.790988][ T4884]  ? __calc_smp_shares+0xbf/0x180
[  275.800769][ T4884]  ? io_schedule_timeout+0x140/0x140
[  275.808751][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  275.812075][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  275.822115][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  275.830070][ T4884]  preempt_schedule+0x54/0x140
[  275.832938][ T4884]  preempt_schedule_thunk+0x16/0x30
[  275.843622][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  275.856736][ T4884]  ? affine_move_task+0x9fd/0x1280
[  275.859670][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  275.862800][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  275.865843][ T4884]  affine_move_task+0x9fd/0x1280
[  275.868450][ T4884]  ? do_task_dead+0x100/0x100
[  275.871289][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  275.874349][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  275.877106][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  275.880168][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  275.883372][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  275.886280][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  275.889695][ T4884]  __sched_setaffinity+0xe1/0x240
[  275.892455][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  275.895109][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  275.898039][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  275.904756][ T4884]  sched_setaffinity+0x272/0x3c0
[  275.907770][ T4884]  ? __sched_setaffinity+0x240/0x240
[  275.910712][ T4884]  ? __kasan_check_write+0x14/0x40
[  275.913418][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  275.916304][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  275.919340][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  275.922765][ T4884]  x64_sys_call+0x88a/0xa40
[  275.925230][ T4884]  do_syscall_64+0xed/0x5c0
[  275.927604][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  275.930696][ T4884] RIP: 0033:0x453b29
[  275.932772][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  275.964623][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  275.969205][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  275.974140][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  275.980001][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  275.984459][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  275.988674][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  275.992888][ T4884]  </TASK>
[  275.994550][ T4884] irq event stamp: 2117656
[  275.996873][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  276.002596][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  276.012720][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.017974][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.026493][ T4884] ---[ end trace 0000000000000000 ]---
[  276.029443][ T4884] ------------[ cut here ]------------
[  276.032267][ T4884] WARNING: kernel/sched/sched.h:1741 at replenish_dl_new_period+0x222/0x2c0, CPU#3: trinity-c7/4884
[  276.038788][ T4884] Modules linked in:
[  276.041095][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Tainted: G        W           7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  276.047688][ T4884] Tainted: [W]=WARN
[  276.049692][ T4884] RIP: 0010:replenish_dl_new_period+0x222/0x2c0
[  276.053055][ T4884] Code: e8 43 e5 ff ff 48 83 c4 08 5b 41 5c 41 5d 41 5e 5d c3 49 8d 7c 24 60 be ff ff ff ff e8 e7 d1 de 03 85 c0 0f 85 30 fe ff ff 90 <0f> 0b 90 e9 27 fe ff ff 90 0f 0b 90 e9 56 fe ff ff 48 c7 c7 04 ce
[  276.067307][ T4884] RSP: 0018:ffff8880113277b0 EFLAGS: 00010046
[  276.070511][ T4884] RAX: 0000000000000000 RBX: ffff8883aec392d8 RCX: 0000000000000001
[  276.074847][ T4884] RDX: 0000000000000046 RSI: ffff8883aec388e0 RDI: ffff888162fd0b48
[  276.079052][ T4884] RBP: ffff8880113277d8 R08: 0000000000000000 R09: ffffed1075d84ca0
[  276.083459][ T4884] R10: ffff8883aec26503 R11: 0000000000000000 R12: ffff8883aec38880
[  276.087850][ T4884] R13: ffff8883aec3932c R14: 0000000000000001 R15: ffff8883aec388a0
[  276.096777][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  276.101520][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  276.105140][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  276.109871][ T4884] Call Trace:
[  276.111598][ T4884]  <TASK>
[  276.113238][ T4884]  update_curr_dl_se+0x8ae/0xb40
[  276.115885][ T4884]  ? rcu_read_lock_sched_held+0x40/0x80
[  276.118821][ T4884]  dl_server_update+0x91/0x100
[  276.121344][ T4884]  update_curr+0x19c/0x3c0
[  276.124060][ T4884]  pick_task_fair+0x1c0/0x300
[  276.126538][ T4884]  __schedule+0x40a/0x1980
[  276.128870][ T4884]  ? update_se+0x1c1/0x5c0
[  276.131199][ T4884]  ? __calc_smp_shares+0xbf/0x180
[  276.142015][ T4884]  ? io_schedule_timeout+0x140/0x140
[  276.144833][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.147689][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.150786][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.153937][ T4884]  preempt_schedule+0x54/0x140
[  276.156450][ T4884]  preempt_schedule_thunk+0x16/0x30
[  276.159206][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  276.161814][ T4884]  ? affine_move_task+0x9fd/0x1280
[  276.164607][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  276.167657][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  276.171176][ T4884]  affine_move_task+0x9fd/0x1280
[  276.175192][ T4884]  ? do_task_dead+0x100/0x100
[  276.177870][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  276.181153][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  276.183898][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  276.186960][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  276.190125][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  276.193011][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  276.196881][ T4884]  __sched_setaffinity+0xe1/0x240
[  276.199520][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  276.210182][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  276.213133][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  276.216362][ T4884]  sched_setaffinity+0x272/0x3c0
[  276.219233][ T4884]  ? __sched_setaffinity+0x240/0x240
[  276.222230][ T4884]  ? __kasan_check_write+0x14/0x40
[  276.225009][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  276.227834][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  276.231177][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  276.238682][ T4884]  x64_sys_call+0x88a/0xa40
[  276.241119][ T4884]  do_syscall_64+0xed/0x5c0
[  276.243457][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  276.246629][ T4884] RIP: 0033:0x453b29
[  276.248701][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  276.259829][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  276.265048][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  276.269290][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  276.273453][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  276.282184][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  276.286433][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  276.290632][ T4884]  </TASK>
[  276.292192][ T4884] irq event stamp: 2117656
[  276.294571][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  276.300743][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  276.313804][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.319018][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.324508][ T4884] ---[ end trace 0000000000000000 ]---
[  276.327461][ T4884] ------------[ cut here ]------------
[  276.330363][ T4884] WARNING: kernel/sched/sched.h:1741 at start_dl_timer+0x357/0x500, CPU#3: trinity-c7/4884
[  276.343813][ T4884] Modules linked in:
[  276.346135][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Tainted: G        W           7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  276.353814][ T4884] Tainted: [W]=WARN
[  276.355872][ T4884] RIP: 0010:start_dl_timer+0x357/0x500
[  276.358765][ T4884] Code: 80 3c 02 00 0f 85 93 01 00 00 4c 2b 6b 40 e9 13 fe ff ff 49 8d 7e 60 be ff ff ff ff e8 f2 a3 de 03 85 c0 0f 85 5e fd ff ff 90 <0f> 0b 90 e9 55 fd ff ff 49 8d 7e 60 be ff ff ff ff 48 89 55 d0 e8
[  276.369406][ T4884] RSP: 0018:ffff8880113277a8 EFLAGS: 00010046
[  276.373022][ T4884] RAX: 0000000000000000 RBX: ffff8883aec392d8 RCX: 0000000000000001
[  276.384756][ T4884] RDX: 0000000000000046 RSI: ffff8883aec388e0 RDI: ffff888162fd0b48
[  276.388982][ T4884] RBP: ffff8880113277d8 R08: 0000000000000000 R09: fffffbfff4e3541c
[  276.393632][ T4884] R10: ffffffffa71aa0e7 R11: 0000000000000000 R12: ffffffffa71ace04
[  276.397916][ T4884] R13: ffff8883aec3932c R14: ffff8883aec38880 R15: ffff8883aec3932c
[  276.402127][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  276.406933][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  276.410442][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  276.414734][ T4884] Call Trace:
[  276.416450][ T4884]  <TASK>
[  276.418230][ T4884]  ? replenish_dl_new_period+0x1fd/0x2c0
[  276.421584][ T4884]  update_curr_dl_se+0x69b/0xb40
[  276.424272][ T4884]  ? rcu_read_lock_sched_held+0x40/0x80
[  276.427280][ T4884]  dl_server_update+0x91/0x100
[  276.430111][ T4884]  update_curr+0x19c/0x3c0
[  276.441278][ T4884]  pick_task_fair+0x1c0/0x300
[  276.443726][ T4884]  __schedule+0x40a/0x1980
[  276.446110][ T4884]  ? update_se+0x1c1/0x5c0
[  276.448421][ T4884]  ? __calc_smp_shares+0xbf/0x180
[  276.451095][ T4884]  ? io_schedule_timeout+0x140/0x140
[  276.453979][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.456960][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.459811][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.462677][ T4884]  preempt_schedule+0x54/0x140
[  276.469365][ T4884]  preempt_schedule_thunk+0x16/0x30
[  276.472102][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  276.474761][ T4884]  ? affine_move_task+0x9fd/0x1280
[  276.477571][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  276.481117][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  276.484179][ T4884]  affine_move_task+0x9fd/0x1280
[  276.486799][ T4884]  ? do_task_dead+0x100/0x100
[  276.489294][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  276.492117][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  276.496252][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  276.499312][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  276.502735][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  276.505919][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  276.509178][ T4884]  __sched_setaffinity+0xe1/0x240
[  276.511835][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  276.514427][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  276.524946][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  276.528089][ T4884]  sched_setaffinity+0x272/0x3c0
[  276.530688][ T4884]  ? __sched_setaffinity+0x240/0x240
[  276.533490][ T4884]  ? __kasan_check_write+0x14/0x40
[  276.536275][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  276.539135][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  276.542190][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  276.545489][ T4884]  x64_sys_call+0x88a/0xa40
[  276.547862][ T4884]  do_syscall_64+0xed/0x5c0
[  276.550419][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  276.555161][ T4884] RIP: 0033:0x453b29
[  276.557199][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  276.567606][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  276.572631][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  276.576997][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  276.581397][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  276.585710][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  276.590040][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  276.594656][ T4884]  </TASK>
[  276.596505][ T4884] irq event stamp: 2117656
[  276.598856][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  276.614164][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  276.619249][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.624377][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.629738][ T4884] ---[ end trace 0000000000000000 ]---
[  276.632671][ T4884] ------------[ cut here ]------------
[  276.635622][ T4884] WARNING: kernel/sched/sched.h:1741 at start_dl_timer+0x37e/0x500, CPU#3: trinity-c7/4884
[  276.648393][ T4884] Modules linked in:
[  276.650652][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Tainted: G        W           7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  276.657570][ T4884] Tainted: [W]=WARN
[  276.659567][ T4884] RIP: 0010:start_dl_timer+0x37e/0x500
[  276.662684][ T4884] Code: ff ff 90 0f 0b 90 e9 55 fd ff ff 49 8d 7e 60 be ff ff ff ff 48 89 55 d0 e8 cf a3 de 03 48 8b 55 d0 85 c0 0f 85 16 fe ff ff 90 <0f> 0b 90 e9 0d fe ff ff 4c 8d ab 38 fe ff ff be 04 00 00 00 4c 89
[  276.677310][ T4884] RSP: 0018:ffff8880113277a8 EFLAGS: 00010046
[  276.680527][ T4884] RAX: 0000000000000000 RBX: ffff8883aec392d8 RCX: 0000000000000001
[  276.688255][ T4884] RDX: 000000405a8a9339 RSI: ffff8883aec388e0 RDI: ffff888162fd0b48
[  276.692447][ T4884] RBP: ffff8880113277d8 R08: 0000000000000054 R09: 0000000000080000
[  276.697379][ T4884] R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000007
[  276.702029][ T4884] R13: 000000406795f60a R14: ffff8883aec38880 R15: ffff8883aec3932c
[  276.706342][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  276.711009][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  276.715212][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  276.719595][ T4884] Call Trace:
[  276.721331][ T4884]  <TASK>
[  276.722870][ T4884]  update_curr_dl_se+0x69b/0xb40
[  276.725590][ T4884]  ? rcu_read_lock_sched_held+0x40/0x80
[  276.728506][ T4884]  dl_server_update+0x91/0x100
[  276.731020][ T4884]  update_curr+0x19c/0x3c0
[  276.733676][ T4884]  pick_task_fair+0x1c0/0x300
[  276.736193][ T4884]  __schedule+0x40a/0x1980
[  276.746096][ T4884]  ? update_se+0x1c1/0x5c0
[  276.748392][ T4884]  ? __calc_smp_shares+0xbf/0x180
[  276.751037][ T4884]  ? io_schedule_timeout+0x140/0x140
[  276.753807][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.756705][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.759523][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  276.762444][ T4884]  preempt_schedule+0x54/0x140
[  276.773125][ T4884]  preempt_schedule_thunk+0x16/0x30
[  276.775933][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  276.778544][ T4884]  ? affine_move_task+0x9fd/0x1280
[  276.781310][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  276.784455][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  276.787808][ T4884]  affine_move_task+0x9fd/0x1280
[  276.790813][ T4884]  ? do_task_dead+0x100/0x100
[  276.794895][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  276.797689][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  276.800389][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  276.803425][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  276.806658][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  276.809522][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  276.812785][ T4884]  __sched_setaffinity+0xe1/0x240
[  276.815481][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  276.818122][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  276.824495][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  276.828006][ T4884]  sched_setaffinity+0x272/0x3c0
[  276.830726][ T4884]  ? __sched_setaffinity+0x240/0x240
[  276.833541][ T4884]  ? __kasan_check_write+0x14/0x40
[  276.836302][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  276.839144][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  276.842173][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  276.845487][ T4884]  x64_sys_call+0x88a/0xa40
[  276.847862][ T4884]  do_syscall_64+0xed/0x5c0
[  276.850965][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  276.858420][ T4884] RIP: 0033:0x453b29
[  276.860447][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  276.874205][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  276.878660][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  276.882869][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  276.891204][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  276.895473][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  276.899989][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  276.904353][ T4884]  </TASK>
[  276.910044][ T4884] irq event stamp: 2117656
[  276.912333][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  276.918068][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  276.923094][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.928246][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  276.937615][ T4884] ---[ end trace 0000000000000000 ]---
[  276.940508][ T4884] ------------[ cut here ]------------
[  276.943391][ T4884] WARNING: kernel/sched/sched.h:1741 at __resched_curr+0x302/0x400, CPU#3: trinity-c7/4884
[  276.949909][ T4884] Modules linked in:
[  276.951967][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Tainted: G        W           7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  276.959129][ T4884] Tainted: [W]=WARN
[  276.964559][ T4884] RIP: 0010:__resched_curr+0x302/0x400
[  276.968023][ T4884] Code: 4c 89 ef e8 e0 0b 92 00 f0 49 ff 45 00 e9 62 fe ff ff 49 8d 7c 24 60 be ff ff ff ff e8 87 77 e6 03 85 c0 0f 85 a4 fd ff ff 90 <0f> 0b 90 e9 9b fd ff ff e8 31 29 17 00 84 c0 0f 85 6e fe ff ff 48
[  276.978475][ T4884] RSP: 0018:ffff8880113277e0 EFLAGS: 00010046
[  276.981798][ T4884] RAX: 0000000000000000 RBX: 1ffff11002264efd RCX: 0000000000000001
[  276.986226][ T4884] RDX: 0000000000000046 RSI: ffff8883aec388e0 RDI: ffff888162fd0b48
[  276.994588][ T4884] RBP: ffff888011327850 R08: 0000000000000000 R09: ffffed1075db4ca0
[  276.998798][ T4884] R10: ffff8883aeda6503 R11: 0000000000000000 R12: ffff8883aec38880
[  277.003006][ T4884] R13: 00000000052f4bb2 R14: ffff8881a7a3ac80 R15: 000000000007f296
[  277.007558][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  277.012420][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  277.015984][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  277.024328][ T4884] Call Trace:
[  277.026087][ T4884]  <TASK>
[  277.027609][ T4884]  ? update_curr_dl_se+0x69b/0xb40
[  277.030520][ T4884]  ? uclamp_rq_inc_id+0x700/0x700
[  277.033181][ T4884]  ? rcu_read_lock_sched_held+0x40/0x80
[  277.036167][ T4884]  resched_curr_lazy+0x9/0x40
[  277.038841][ T4884]  update_curr+0x1e5/0x3c0
[  277.041518][ T4884]  pick_task_fair+0x1c0/0x300
[  277.044053][ T4884]  __schedule+0x40a/0x1980
[  277.046701][ T4884]  ? update_se+0x1c1/0x5c0
[  277.049313][ T4884]  ? __calc_smp_shares+0xbf/0x180
[  277.051968][ T4884]  ? io_schedule_timeout+0x140/0x140
[  277.054854][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.057692][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.060526][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.063397][ T4884]  preempt_schedule+0x54/0x140
[  277.070062][ T4884]  preempt_schedule_thunk+0x16/0x30
[  277.072808][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  277.075478][ T4884]  ? affine_move_task+0x9fd/0x1280
[  277.078182][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  277.081353][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  277.084813][ T4884]  affine_move_task+0x9fd/0x1280
[  277.087424][ T4884]  ? do_task_dead+0x100/0x100
[  277.089910][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  277.096882][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  277.099609][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  277.102670][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  277.106135][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  277.109367][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  277.112644][ T4884]  __sched_setaffinity+0xe1/0x240
[  277.115387][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  277.117916][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  277.120872][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  277.124101][ T4884]  sched_setaffinity+0x272/0x3c0
[  277.126728][ T4884]  ? __sched_setaffinity+0x240/0x240
[  277.133620][ T4884]  ? __kasan_check_write+0x14/0x40
[  277.136374][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  277.139382][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  277.142613][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  277.145874][ T4884]  x64_sys_call+0x88a/0xa40
[  277.148225][ T4884]  do_syscall_64+0xed/0x5c0
[  277.150600][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  277.153975][ T4884] RIP: 0033:0x453b29
[  277.156369][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  277.170894][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  277.175485][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  277.180218][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  277.184504][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  277.192906][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  277.197550][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  277.201805][ T4884]  </TASK>
[  277.203399][ T4884] irq event stamp: 2117656
[  277.205814][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  277.211426][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  277.216453][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  277.221705][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  277.230946][ T4884] ---[ end trace 0000000000000000 ]---
[  277.234154][ T4884] ------------[ cut here ]------------
[  277.237516][ T4884] WARNING: kernel/sched/fair.c:6793 at put_prev_task_fair+0x3c6/0x740, CPU#3: trinity-c7/4884
[  277.243482][ T4884] Modules linked in:
[  277.245627][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Tainted: G        W           7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  277.252202][ T4884] Tainted: [W]=WARN
[  277.255658][ T4884] RIP: 0010:put_prev_task_fair+0x3c6/0x740
[  277.258696][ T4884] Code: ff 4c 89 c2 48 c1 ea 03 42 80 3c 22 00 0f 85 f6 02 00 00 45 31 f6 49 3b 5f 60 75 0d 49 c7 47 60 00 00 00 00 e9 64 ff ff ff 90 <0f> 0b 90 e9 38 ff ff ff 48 8d bb c8 00 00 00 48 89 fa 48 c1 ea 03
[  277.273250][ T4884] RSP: 0018:ffff888011327898 EFLAGS: 00010002
[  277.276506][ T4884] RAX: 1ffff11027506028 RBX: ffff88813a830080 RCX: 1ffff1102c5fa061
[  277.280724][ T4884] RDX: ffff88813a8300e8 RSI: 0000000000000000 RDI: ffff888162fd0308
[  277.285034][ T4884] RBP: ffff8880113278f8 R08: ffffe8ffffc05960 R09: 000000000015c8a0
[  277.289331][ T4884] R10: ffff88813a830080 R11: 0000000000000000 R12: dffffc0000000000
[  277.293913][ T4884] R13: ffff88813a830140 R14: ffff888162fd0080 R15: ffffe8ffffc05900
[  277.298412][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  277.303151][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  277.306684][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  277.310882][ T4884] Call Trace:
[  277.312617][ T4884]  <TASK>
[  277.314217][ T4884]  __schedule+0x528/0x1980
[  277.316524][ T4884]  ? update_se+0x1c1/0x5c0
[  277.318865][ T4884]  ? io_schedule_timeout+0x140/0x140
[  277.321684][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.332677][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.336120][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.339122][ T4884]  preempt_schedule+0x54/0x140
[  277.341648][ T4884]  preempt_schedule_thunk+0x16/0x30
[  277.344482][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  277.347102][ T4884]  ? affine_move_task+0x9fd/0x1280
[  277.349804][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  277.352908][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  277.356120][ T4884]  affine_move_task+0x9fd/0x1280
[  277.358780][ T4884]  ? do_task_dead+0x100/0x100
[  277.361267][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  277.364166][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  277.366916][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  277.370001][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  277.373245][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  277.376107][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  277.379398][ T4884]  __sched_setaffinity+0xe1/0x240
[  277.382050][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  277.384632][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  277.387559][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  277.390948][ T4884]  sched_setaffinity+0x272/0x3c0
[  277.393752][ T4884]  ? __sched_setaffinity+0x240/0x240
[  277.404050][ T4884]  ? __kasan_check_write+0x14/0x40
[  277.406743][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  277.409556][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  277.412526][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  277.416371][ T4884]  x64_sys_call+0x88a/0xa40
[  277.418805][ T4884]  do_syscall_64+0xed/0x5c0
[  277.421195][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  277.424452][ T4884] RIP: 0033:0x453b29
[  277.426861][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  277.441625][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  277.446131][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  277.450411][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  277.454670][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  277.458940][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  277.466566][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  277.470755][ T4884]  </TASK>
[  277.472311][ T4884] irq event stamp: 2117656
[  277.474851][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  277.480445][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  277.485762][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  277.495018][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  277.500364][ T4884] ---[ end trace 0000000000000000 ]---
[  277.775746][ T4884] ------------[ cut here ]------------
[  277.778655][ T4884] WARNING: kernel/sched/sched.h:1741 at update_load_avg+0x979/0x1200, CPU#3: trinity-c7/4884
[  277.784477][ T4884] Modules linked in:
[  277.786551][ T4884] CPU: 3 UID: 65534 PID: 4884 Comm: trinity-c7 Tainted: G        W           7.4.0-rc6-00358-g5b407546898c #1 PREEMPT
[  277.793410][ T4884] Tainted: [W]=WARN
[  277.795440][ T4884] RIP: 0010:update_load_avg+0x979/0x1200
[  277.798390][ T4884] Code: ad 9e fe ff 48 83 c4 38 5b 41 5c 41 5d 41 5e 41 5f 5d c3 49 8d 7e 60 be ff ff ff ff e8 10 91 e2 03 85 c0 0f 85 0e f7 ff ff 90 <0f> 0b 90 e9 05 f7 ff ff 4c 89 c7 4c 89 fa 48 89 de 4c 89 45 c8 e8
[  277.809169][ T4884] RSP: 0018:ffff888011327828 EFLAGS: 00010046
[  277.812347][ T4884] RAX: 0000000000000000 RBX: ffff8883aec389c0 RCX: 0000000000000001
[  277.824058][ T4884] RDX: 0000000000000046 RSI: ffff8883aec388e0 RDI: ffff888162fd0b48
[  277.828226][ T4884] RBP: ffff888011327888 R08: ffff8883aec38a20 R09: 000000000015c8a0
[  277.832413][ T4884] R10: ffff8883aec38b40 R11: ffffe8ffffc05ac0 R12: 0000000000000000
[  277.836708][ T4884] R13: ffffffffa71ace04 R14: ffff8883aec38880 R15: ffffe8ffffc05ac0
[  277.841479][ T4884] FS:  00000000010a2880(0000) GS:ffff888407953000(0000) knlGS:0000000000000000
[  277.846523][ T4884] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  277.854439][ T4884] CR2: 0000000000000019 CR3: 0000000028ea1006 CR4: 00000000001706b0
[  277.858693][ T4884] Call Trace:
[  277.860402][ T4884]  <TASK>
[  277.861965][ T4884]  ? update_curr+0x2b/0x3c0
[  277.864753][ T4884]  put_prev_task_fair+0x2e6/0x740
[  277.867409][ T4884]  __schedule+0x528/0x1980
[  277.869756][ T4884]  ? update_se+0x1c1/0x5c0
[  277.872087][ T4884]  ? io_schedule_timeout+0x140/0x140
[  277.874936][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.877974][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.884551][ T4884]  ? preempt_schedule_thunk+0x16/0x30
[  277.887375][ T4884]  preempt_schedule+0x54/0x140
[  277.889889][ T4884]  preempt_schedule_thunk+0x16/0x30
[  277.892632][ T4884]  ? trace_preempt_on+0x3c/0x1c0
[  277.895281][ T4884]  ? affine_move_task+0x9fd/0x1280
[  277.897968][ T4884]  ? _raw_spin_unlock_irqrestore+0x3c/0x80
[  277.901033][ T4884]  _raw_spin_unlock_irqrestore+0x60/0x80
[  277.904051][ T4884]  affine_move_task+0x9fd/0x1280
[  277.906660][ T4884]  ? do_task_dead+0x100/0x100
[  277.913405][ T4884]  ? set_next_task_fair+0x5a9/0x1d00
[  277.916854][ T4884]  ? do_set_cpus_allowed+0xfa/0x280
[  277.919607][ T4884]  ? cpumask_any_and_distribute+0x99/0x1c0
[  277.922711][ T4884]  __set_cpus_allowed_ptr_locked+0x361/0x6c0
[  277.926205][ T4884]  __set_cpus_allowed_ptr+0x157/0x240
[  277.929442][ T4884]  ? __set_cpus_allowed_ptr_locked+0x6c0/0x6c0
[  277.932748][ T4884]  __sched_setaffinity+0xe1/0x240
[  277.935487][ T4884]  ? __kasan_kmalloc+0x90/0xc0
[  277.942109][ T4884]  ? dl_task_check_affinity+0x300/0x300
[  277.945090][ T4884]  ? __kmalloc_cache_node_noprof+0x23e/0x500
[  277.948238][ T4884]  sched_setaffinity+0x272/0x3c0
[  277.950839][ T4884]  ? __sched_setaffinity+0x240/0x240
[  277.953617][ T4884]  ? __kasan_check_write+0x14/0x40
[  277.956341][ T4884]  ? _inline_copy_from_user+0x70/0xc0
[  277.959477][ T4884]  __x64_sys_sched_setaffinity+0xe9/0x180
[  277.962643][ T4884]  ? __ia32_sys_sched_setaffinity+0x180/0x180
[  277.965914][ T4884]  x64_sys_call+0x88a/0xa40
[  277.968268][ T4884]  do_syscall_64+0xed/0x5c0
[  277.970647][ T4884]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  277.973751][ T4884] RIP: 0033:0x453b29
[  277.975845][ T4884] Code: 00 f3 c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 0f 83 3b 84 00 00 c3 66 2e 0f 1f 84 00 00 00 00
[  277.990341][ T4884] RSP: 002b:00007fff7cd91f58 EFLAGS: 00000246 ORIG_RAX: 00000000000000cb
[  277.995256][ T4884] RAX: ffffffffffffffda RBX: 00000000000000cb RCX: 0000000000453b29
[  278.000136][ T4884] RDX: 00007f11bb000000 RSI: 0000000000001000 RDI: 00000000000012eb
[  278.004466][ T4884] RBP: 00007fff7cd92000 R08: 0000000000000000 R09: 0000000000002000
[  278.008817][ T4884] R10: 000000000000002d R11: 0000000000000246 R12: 0000000000000002
[  278.014910][ T4884] R13: 00007f11bdfa4058 R14: 00000000010a2830 R15: 00007f11bdfa4000
[  278.019144][ T4884]  </TASK>
[  278.020765][ T4884] irq event stamp: 2117656
[  278.023074][ T4884] hardirqs last  enabled at (2117655): [<ffffffffa46fd291>] _raw_spin_unlock_irqrestore+0x51/0x80
[  278.028750][ T4884] hardirqs last disabled at (2117656): [<ffffffffa46e074a>] __schedule+0xcca/0x1980
[  278.033724][ T4884] softirqs last  enabled at (2109060): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  278.042946][ T4884] softirqs last disabled at (2109051): [<ffffffffa07b1b89>] __irq_exit_rcu+0x109/0x180
[  278.048142][ T4884] ---[ end trace 0000000000000000 ]---


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261221/20261221093944.d0293141-lkp@intel.com


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


