Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500092;
	b=ZHGgmmtESm24Jx4rApjdZruuuDCfM9jLzSDe84H4nmuW/Y5BnfXFm7kc8w37wEfouupD
	 WP71xvyl74E1Yi3JIqTWr1OOHWXA9w6rbAtX+4LKV4jg+RKfkhrwHconYjgUO1QaX3+Fq
	 cIZp1ixWWz+t4e/ij/Jh3bI4H/GEnkY/YjCMu5/120csfDbGPas0IyD8Z1S1HTi/iGOtp
	 tHRp1QQS3+PiTYzrn0DyBJwY4crJ0uDqgUaGDRJfwkv7IJFe2opF9M7f8dW1OoG4GUv1/
	 Hei8Sq6+E2ir8wPeCIJ/DR696usvb82alLNJ50XjUsVD+H4KfNhjE3hW7uYXjYiL9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=LmvX8LYOYIf4jJrrES0zM+uaBHKOBlPpjcB0heniuEU=;
	b=j/pVu/ozOt6YlQMuu5W4XQ8ZLcwo+h3IbRDYH/+Rl2pYZ4RyNnpfrXvIuBGO/KstZcyb
	 HSavPAj6r+B8Vgv1mmAM7Xcb5bumxFCXFbyPUs06dw7AH52bjU38zTdik6eXHGK4eMR5C
	 thw/LXHJvH7y+as+LicHYTnwL5PynSsAi5iKF5TTxYjKlLxydd48w7LNfqcHdTSlKDpuC
	 cI7HWxXr531CnxVozDGCRj6ovfBSsXRbyWaV3v72/X2AdIqdjT8KCbKIQjn+YWOKMFdOP
	 Gy8O+qg9cWEhs/GjXc6QDQ1MxvbVfcZd1pYGDlF6m9iTaCQg6reLdvGEFzMdbg5OfUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FN1/3sUn";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB32606A691
	for <oe-lkp@lists.linux.dev>; Thu, 17 Dec 2026 09:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB32606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FN1/3sUn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797500092; x=1829036092;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=LmvX8LYOYIf4jJrrES0zM+uaBHKOBlPpjcB0heniuEU=;
  b=FN1/3sUnysiyZN6tR9yGHk6vrQWKdLvt9YVzcVnfg/beW3fekE0F/eX0
   EFItKlp5ef+5KXdKgC6q6VPMxZkLxDxaw2eYYwFucKaFLJfgH+TRjdV8P
   HrIVurwU6kJhiZScamNXWtaKs2jT6HmDIPnExCfYRTXEkishKuOxh4Cf0
   N5qusEryMi2id/QFu5EWfY29lKQ3msd9YJguL4pDF88/J2RDEtZPCbfIk
   TNnTVEY9sh/g5GnSYavT6qbjIm8m0VUbRV+qHmOWBrtgZlLw9VsgtaZQK
   V2emzt9qynftYjYX/neQJ6tWcTTHRqtPn39yJxbOzaMuSq0B+DPR8f64c
   Q==;
X-CSE-ConnectionGUID: eSNdH5k/RIOrr/50kLJfog==
X-CSE-MsgGUID: 11lrmhlKRpejQkhFOEnyCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6487843"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6487843"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 01:34:51 -0800
X-CSE-ConnectionGUID: VmBr5rvrQ6SavAIpGUo5aw==
X-CSE-MsgGUID: cCawMiE4QCGhosCMIHLgbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17529570"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 01:34:48 -0800
Date: Thu, 17 Dec 2026 17:34:44 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com,
	Juri Lelli <juri.lelli@redhat.com>,
	Valentin Schneider <valentin.schneider@arm.com>,
	Connor O'Brien <connoro@google.com>,
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org,
	aubrey.li@linux.intel.com, yu.c.chen@intel.com, yi1.lai@intel.com
Subject: [peterz-queue:sched/proxy] [sched/proxy]  0aabd2a8cd:
 WARNING:at_kernel/sched/core.c:#ttwu_do_wakeup
Message-ID: <20261217102619.b575c73e-lkp@intel.com>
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

kernel test robot noticed "WARNING:at_kernel/sched/core.c:#ttwu_do_wakeup" on:

commit: 0aabd2a8cd2f806c3836ed64780e9d7bd37eef7b ("sched/proxy: Add deactivated (sleeping) owner handling to find_proxy_task()")
https://git.kernel.org/cgit/linux/kernel/git/peterz/queue.git sched/proxy

in testcase: rcutorture
version: 
with following parameters:

	runtime: 300s
	test: default
	torture_type: tasks


config: x86_64-randconfig-r2309-20261012
compiler: gcc-14
test machine: qemu-system-x86_64 -enable-kvm -cpu Broadwell-noTSX,enforce -smp 4 -m 16G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261217102619.b575c73e-lkp@intel.com


[   12.509907][   T15] ------------[ cut here ]------------
[   12.511667][   T15] WARNING: kernel/sched/core.c:3886 at ttwu_do_wakeup+0x29/0x140, CPU#0: rcu_exp_gp_kthr/15
[   12.514631][   T15] Modules linked in:
[   12.515733][   T15] CPU: 0 UID: 0 PID: 15 Comm: rcu_exp_gp_kthr Tainted: G        W           7.4.0-rc6+ #1 PREEMPT
[   12.518497][   T15] Tainted: [W]=WARN
[   12.519451][   T15] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   12.522136][   T15] RIP: 0010:ttwu_do_wakeup (sched/core.c:3886 (discriminator 7))
[   12.523502][   T15] Code: 90 55 83 3d 3c 31 a7 06 00 48 89 e5 41 55 41 54 53 48 89 fb 74 25 48 8b 97 f8 09 00 00 48 8d 87 f8 09 00 00 48 39 c2 74 04 90 <0f> 0b 90 48 83 bb 18 0a 00 00 00 74 04 90 0f 0b 90 80 7b 42 00 74
All code
========
   0:	90                   	nop
   1:	55                   	push   %rbp
   2:	83 3d 3c 31 a7 06 00 	cmpl   $0x0,0x6a7313c(%rip)        # 0x6a73145
   9:	48 89 e5             	mov    %rsp,%rbp
   c:	41 55                	push   %r13
   e:	41 54                	push   %r12
  10:	53                   	push   %rbx
  11:	48 89 fb             	mov    %rdi,%rbx
  14:	74 25                	je     0x3b
  16:	48 8b 97 f8 09 00 00 	mov    0x9f8(%rdi),%rdx
  1d:	48 8d 87 f8 09 00 00 	lea    0x9f8(%rdi),%rax
  24:	48 39 c2             	cmp    %rax,%rdx
  27:	74 04                	je     0x2d
  29:	90                   	nop
  2a:*	0f 0b                	ud2		<-- trapping instruction
  2c:	90                   	nop
  2d:	48 83 bb 18 0a 00 00 	cmpq   $0x0,0xa18(%rbx)
  34:	00 
  35:	74 04                	je     0x3b
  37:	90                   	nop
  38:	0f 0b                	ud2
  3a:	90                   	nop
  3b:	80 7b 42 00          	cmpb   $0x0,0x42(%rbx)
  3f:	74                   	.byte 0x74

Code starting with the faulting instruction
===========================================
   0:	0f 0b                	ud2
   2:	90                   	nop
   3:	48 83 bb 18 0a 00 00 	cmpq   $0x0,0xa18(%rbx)
   a:	00 
   b:	74 04                	je     0x11
   d:	90                   	nop
   e:	0f 0b                	ud2
  10:	90                   	nop
  11:	80 7b 42 00          	cmpb   $0x0,0x42(%rbx)
  15:	74                   	.byte 0x74
[   12.528545][   T15] RSP: 0018:ffffc90000083ca8 EFLAGS: 00010002
[   12.530109][   T15] RAX: ffff8881001be9f8 RBX: ffff8881001be000 RCX: 0000000000000000
[   12.532146][   T15] RDX: ffff8881002b0a08 RSI: 0000000000000000 RDI: ffff8881001be000
[   12.534185][   T15] RBP: ffffc90000083cc0 R08: 0000000000000000 R09: 0000000000000000
[   12.536250][   T15] R10: 0000000000000000 R11: 0000000000000000 R12: ffff88842fc57800
[   12.538292][   T15] R13: 0000000000000000 R14: 0000000000000001 R15: ffffc90000083d08
[   12.540332][   T15] FS:  0000000000000000(0000) GS:ffff8884a6e24000(0000) knlGS:0000000000000000
[   12.542621][   T15] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   12.544307][   T15] CR2: 00007fea822860ac CR3: 0000000007497002 CR4: 00000000003706f0
[   12.546356][   T15] Call Trace:
[   12.547178][   T15]  <TASK>
[   12.547917][   T15]  try_to_wake_up (sched/core.c:4214 sched/core.c:4681)
[   12.549175][   T15]  default_wake_function (sched/core.c:8086)
[   12.550473][   T15]  autoremove_wake_function (sched/wait.c:398)
[   12.551838][   T15]  __wake_up_common (sched/wait.c:111)
[   12.553114][   T15]  ? kthread_worker_fn (kthread.c:999 (discriminator 1))
[   12.554391][   T15]  __wake_up_common_lock (sched/wait.c:132)
[   12.555695][   T15]  __wake_up (sched/wait.c:153)
[   12.556726][   T15]  rcu_exp_wait_wake (rcu/tree_exp.h:713 (discriminator 1))
[   12.557987][   T15]  wait_rcu_exp_gp (rcu/tree_exp.h:731 rcu/tree_exp.h:492)
[   12.559154][   T15]  kthread_worker_fn (kthread.c:1023)
[   12.560438][   T15]  ? __pfx_wait_rcu_exp_gp (rcu/tree.c:2865)
[   12.561811][   T15]  ? __pfx_kthread_worker_fn (kthread.c:1485)
[   12.563192][   T15]  kthread (kthread.c:436)
[   12.564241][   T15]  ? __pfx_kthread (kthread.c:378)
[   12.565430][   T15]  ret_from_fork (x86/kernel/process.c:158)
[   12.566575][   T15]  ? __pfx_kthread (kthread.c:378)
[   12.567739][   T15]  ret_from_fork_asm (x86/entry/entry_64.S:245)
[   12.569030][   T15]  </TASK>
[   12.569789][   T15] irq event stamp: 566
[   12.570811][   T15] hardirqs last  enabled at (565): _raw_spin_unlock_irqrestore (linux/spinlock_api_smp.h:210 (discriminator 1) locking/spinlock.c:221 (discriminator 1))
[   12.573448][   T15] hardirqs last disabled at (566): _raw_spin_lock_irqsave (linux/spinlock_api_smp.h:153 (discriminator 1) locking/spinlock.c:181 (discriminator 1))
[   12.575927][   T15] softirqs last  enabled at (0): copy_process (fork.c:2263)
[   12.578266][   T15] softirqs last disabled at (0): 0x0
[   12.580087][   T15] ---[ end trace 0000000000000000 ]---


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261217/20261217102619.b575c73e-lkp@intel.com


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


