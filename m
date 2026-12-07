Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626881;
	b=W/Qa0qP27lSEI4/AIEAAnlqWCDB2xD5JUN82md3oE4ZfYj92V55P+TaQIBzva9d+cA1G
	 UqT3CyQ5E97IpvxuTMorXty+0AHbuoZ9yTSjWyj4e/jYdgER/pVfXe7rHJerThulrtgOt
	 0XxS2nx034bX/ubP86ZGbbAa0w8kztkS7FSAMcSYolwGnF5pcsEfUDxMBBy2NTwTbsYox
	 /W2cAHhaaM0wgmgYg4MbuADworQCd6zl6bcB6Uw7L1MQ1YWCEDr1Ljt3gjo4M21AcgHtD
	 KYBe6exZwma8xPsmgmruWYEuzpJbW5hCNbvp3Gzt1WxonkuulZ3d/xAcQMK+J/TLa5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626881;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=S8Vd5j+c/H+PA3QOsuEO4seojz8aQl2Sp1egSJuInbQ=;
	b=kIRem8oGDXtHfab6IrNv2p//4nFuFeQRsPzoDgdG8W/QcLjrZ/rze0nyBCFIFLu5GhYl
	 XhEH1M4FOxMnmTf1sOTlEMbldEKvh7FZvdSzJCrW/2Fa6NwqV1SN3Q6aMaGOAk1U/o5j1
	 9G0kevuCbtrJdWG9vGqMxxU4aTBBmDKaL3iomrl8MjG+5zt3gC2LvyN4d1/4+lLytMEVQ
	 SjXZCdHi3pPiwIy7i94QceSk5R01am2k1abpwPd3o820/wlWiAtXec3+8J2BoZmMN0M+y
	 mApyxq5AtRxWsoZ5K3WFsiaaEVnh1agGBrsTOSn3TkgJoKeT0HPyfOdhW8dBF3HivUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oIzJYSrN;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6993606A33C
	for <oe-lkp@lists.linux.dev>; Mon,  7 Dec 2026 07:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6993606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oIzJYSrN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626880; x=1828162880;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=S8Vd5j+c/H+PA3QOsuEO4seojz8aQl2Sp1egSJuInbQ=;
  b=oIzJYSrNSkA+XqRnkM+XJg11MJxGL6BGtv6mIhZUGUWniT4s0tIutT3m
   J/P/6PKOgT6fEvWPIO+TIatzrgTP4xphikfkICeh0uqnDE3MLJzVLdag1
   wHR1GI/2Rj0nmw1XYp2RcZHuLvXKeN5HTHMPjXLuJBdob0QyWHWorAIuB
   6pW55XJODla+ijfsYpXgaNRIsFtR9eSxUs7f7drHVaNV6cq1vdFVQF4AS
   biLqn0nvNSEwqCkV3oud/aBD4V1226eQt3k2MnbjgNYVJZL3+147Qy9w9
   6PwHL82E9HsZAqaTdAcgdfbfN5LiakG2+VQylco33alJgGy81MS2+dJh7
   A==;
X-CSE-ConnectionGUID: pM2/eGW8S426sYYkWmaVHg==
X-CSE-MsgGUID: 2yG+BQy4QeCxlqT/ar6PXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5546182"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5546182"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:01:19 -0800
X-CSE-ConnectionGUID: PZ5PFxjISd+5AA9up4rQUg==
X-CSE-MsgGUID: qarZXZpMSKCMLT3MCzKlqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14921675"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:01:16 -0800
Date: Mon, 7 Dec 2026 15:01:12 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-kernel@vger.kernel.org, yi1.lai@intel.com
Subject: Re: [PATCH] ALSA: core: protect card->devices against concurrent
 disconnect and free
Message-ID: <202612071435.c248e1d0-lkp@intel.com>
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
In-Reply-To: <20261202101200.1-1-xuhx@hust.edu.cn>


Hello,

kernel test robot noticed "WARNING:possible_recursive_locking_detected" on:

commit: 7ecd9591d3d3055e1092b0e1251870fb79863529 ("[PATCH] ALSA: core: protect card->devices against concurrent disconnect and free")
url: https://github.com/intel-lab-lkp/linux/commits/Hanxiang-Xu/ALSA-core-protect-card-devices-against-concurrent-disconnect-and-free/20261202-101200
base: https://git.kernel.org/cgit/linux/kernel/git/tiwai/sound.git for-next patch link: https://lore.kernel.org/all/20261202101200.1-1-xuhx@hust.edu.cn/
patch subject: [PATCH] ALSA: core: protect card->devices against concurrent disconnect and free

in testcase: boot

config: i386-randconfig-003-20260625
compiler: gcc-14
test machine: qemu-system-i386 -enable-kvm -cpu SandyBridge -smp 4 -m 4G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612071435.c248e1d0-lkp@intel.com


[    3.808583][    T1] WARNING: possible recursive locking detected
[    3.808583][    T1] 7.4.0-rc3-00170-g7ecd9591d3d3 #1 Not tainted
[    3.808583][    T1] --------------------------------------------
[    3.808583][    T1] swapper/0/1 is trying to acquire lock:
[    3.808583][    T1] f7052970 (&card->devices_mutex){+.+.}-{4:4}, at: snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]
[    3.808583][    T1] but task is already holding lock:
[    3.808583][    T1]
[    3.808583][    T1] but task is already holding lock:
[    3.808583][    T1]
[    3.808583][    T1] but task is already holding lock:
[    3.808583][    T1] f7052970 (&card->devices_mutex){+.+.}-{4:4}, at: snd_device_register_all (linux/mutex.h:253 core/device.c:208)
[    3.808583][    T1]
[    3.808583][    T1] other info that might help us debug this:
[    3.808583][    T1]
[    3.808583][    T1] other info that might help us debug this:
[    3.808583][    T1]
[    3.808583][    T1] other info that might help us debug this:
[    3.808583][    T1]  Possible unsafe locking scenario:
[    3.808583][    T1]
[    3.808583][    T1]  Possible unsafe locking scenario:
[    3.808583][    T1]
[    3.808583][    T1]  Possible unsafe locking scenario:
[    3.808583][    T1]
[    3.808583][    T1]        CPU0
[    3.808583][    T1]        ----
[    3.808583][    T1]   lock(&card->devices_mutex);
[    3.808583][    T1]
[    3.808583][    T1]  *** DEADLOCK ***
[    3.808583][    T1]
[    3.808583][    T1]  *** DEADLOCK ***
[    3.808583][    T1]
[    3.808583][    T1]  *** DEADLOCK ***
[    3.808583][    T1]
[    3.808583][    T1]  May be due to missing lock nesting notation
[    3.808583][    T1]
[    3.808583][    T1]  May be due to missing lock nesting notation
[    3.808583][    T1]
[    3.808583][    T1]  May be due to missing lock nesting notation
[    3.808583][    T1]
[    3.808583][    T1] locks held by swapper/0/1: 3, on CPU#0:
[    3.808583][    T1]  #0: f7036ca8 (&dev->mutex){....}-{4:4}, at: device_lock (linux/device.h:1109)
[    3.808583][    T1]  #1: f7052970 (&card->devices_mutex){+.+.}-{4:4}, at: snd_device_register_all (linux/mutex.h:253 core/device.c:208)
[    3.808583][    T1]  #2: d84a6cb0 (register_mutex#2){+.+.}-{4:4}, at: snd_pcm_dev_register (linux/mutex.h:253 core/pcm.c:1067)
[    3.808583][    T1]
[    3.808583][    T1] stack backtrace:
[    3.808583][    T1]
[    3.808583][    T1] stack backtrace:
[    3.808583][    T1]
[    3.808583][    T1] stack backtrace:
[    3.808583][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted 7.4.0-rc3-00170-g7ecd9591d3d3 #1 PREEMPT(full)
[    3.808583][    T1] Call Trace:
[    3.808583][    T1]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
[    3.808583][    T1]  dump_stack (dump_stack.c:129)
[    3.808583][    T1]  print_deadlock_bug (locking/lockdep.c:3085)
[    3.808583][    T1]  validate_chain (locking/lockdep.c:3137 locking/lockdep.c:3939)
[    3.808583][    T1]  __lock_acquire (locking/lockdep.c:5288)
[    3.808583][    T1]  lock_acquire (trace/events/lock.h:23 (discriminator 11) locking/lockdep.c:5905 (discriminator 11))
[    3.808583][    T1]  ? snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
[    3.808583][    T1]  ? snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]  lock_acquire (locking/lockdep.c:5907)
[    3.808583][    T1]  ? snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]  __mutex_lock (locking/mutex.c:646 locking/mutex.c:821)
[    3.808583][    T1]  ? snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]  mutex_lock_nested (locking/mutex.c:874 (discriminator 1))
[    3.808583][    T1]  ? snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]  snd_device_new (linux/mutex.h:253 core/device.c:48)
[    3.808583][    T1]  snd_timer_new (core/timer.c:1025)
[    3.808583][    T1]  snd_pcm_timer_init (core/pcm_timer.c:108)
[    3.808583][    T1]  snd_pcm_dev_register (core/pcm.c:1091)
[    3.808583][    T1]  __snd_device_register (core/device.c:160)
[    3.808583][    T1]  snd_device_register_all (core/device.c:210)
[    3.808583][    T1]  snd_card_register (core/init.c:908)
[    3.808583][    T1]  ? snd_ctl_add_replace (linux/rwsem.h:270 core/control.c:523)
[    3.808583][    T1]  pcmtst_probe (drivers/pcmtest.c:662)
[    3.808583][    T1]  platform_probe (base/platform.c:1508)
[    3.808583][    T1]  really_probe (base/dd.c:629 base/dd.c:707)
[    3.808583][    T1]  __driver_probe_device (base/dd.c:869)
[    3.808583][    T1]  driver_probe_device (base/dd.c:899)
[    3.808583][    T1]  __driver_attach (base/dd.c:1300 base/dd.c:1240)
[    3.808583][    T1]  bus_for_each_dev (base/bus.c:383)
[    3.808583][    T1]  driver_attach (base/dd.c:1318)
[    3.808583][    T1]  ? __device_attach_driver (base/dd.c:1031)
[    3.808583][    T1]  bus_add_driver (base/bus.c:782)
[    3.808583][    T1]  driver_register (base/driver.c:174)
[    3.808583][    T1]  __platform_driver_register (base/platform.c:996)
[    3.808583][    T1]  mod_init (drivers/pcmtest.c:800)
[    3.808583][    T1]  ? alsa_rawmidi_init (rawmidi.c:?)
[    3.808583][    T1]  do_one_initcall (main.c:1419)
[    3.808583][    T1]  do_initcalls (main.c:1481 (discriminator 1) main.c:1497 (discriminator 1))
[    3.808583][    T1]  kernel_init_freeable (main.c:1517 main.c:1732)
[    3.808583][    T1]  ? rest_init (main.c:789)
[    3.808583][    T1]  kernel_init (main.c:1622)
[    3.808583][    T1]  ret_from_fork (x86/kernel/process.c:158)
[    3.808583][    T1]  ? rest_init (main.c:789)
[    3.808583][    T1]  ret_from_fork_asm (x86/entry/entry_32.S:736)
[    3.808583][    T1]  entry_INT80_32 (x86/entry/entry_32.S:940)
[  638.460595][    C0] watchdog: BUG: soft lockup - CPU#0 stuck for 123s! [swapper/0:0]
[  638.460595][    C0] Modules linked in:
[  638.460595][    C0] irq event stamp: 4098
[  638.460595][    C0] hardirqs last  enabled at (4097): tick_nohz_idle_exit (time/tick-sched.c:1414)
[  638.460595][    C0] hardirqs last disabled at (4098): __schedule (sched/core.c:7237 (discriminator 1))
[  638.460595][    C0] softirqs last  enabled at (4092): __do_softirq (softirq.c:703)
[  638.460595][    C0] softirqs last disabled at (4083): __do_softirq (softirq.c:703)
[  638.460595][    C0] CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Not tainted 7.4.0-rc3-00170-g7ecd9591d3d3 #1 PREEMPT(full)
[  638.460595][    C0] EIP: __schedule (sched/core.c:7393)
[  638.460595][    C0] Code: b4 b8 c0 84 09 d8 e8 43 cc 8b ff 31 d2 b8 c0 84 09 d8 e8 73 08 8c ff b8 08 85 09 d8 e8 ad 4f 00 00 e8 60 21 95 ff fb 8b 45 a8 <e8> eb da 8b ff 8d 65 f4 5b 5e 5f 5d 31 c0 31 d2 31 c9 c3 90 55 83
All code
========
   0: b4 b8                   mov    $0xb8,%ah
   2: c0 84 09 d8 e8 43 cc    rolb   $0x8b,-0x33bc1728(%rcx,%rcx,1)
   9: 8b 
   a: ff 31                   push   (%rcx)
   c: d2 b8 c0 84 09 d8       sarb   %cl,-0x27f67b40(%rax)
  12: e8 73 08 8c ff          call   0xffffffffff8c088a
  17: b8 08 85 09 d8          mov    $0xd8098508,%eax
  1c: e8 ad 4f 00 00          call   0x4fce
  21: e8 60 21 95 ff          call   0xffffffffff952186
  26: fb                      sti
  27: 8b 45 a8                mov    -0x58(%rbp),%eax
  2a:*   e8 eb da 8b ff          call   0xffffffffff8bdb1a     <-- trapping instruction
  2f: 8d 65 f4                lea    -0xc(%rbp),%esp
  32: 5b                      pop    %rbx
  33: 5e                      pop    %rsi
  34: 5f                      pop    %rdi
  35: 5d                      pop    %rbp
  36: 31 c0                   xor    %eax,%eax
  38: 31 d2                   xor    %edx,%edx
  3a: 31 c9                   xor    %ecx,%ecx
  3c: c3                      ret
  3d: 90                      nop
  3e: 55                      push   %rbp
  3f: 83                      .byte 0x83

Code starting with the faulting instruction ===========================================
   0: e8 eb da 8b ff          call   0xffffffffff8bdaf0
   5: 8d 65 f4                lea    -0xc(%rbp),%esp
   8: 5b                      pop    %rbx
   9: 5e                      pop    %rsi
   a: 5f                      pop    %rdi
   b: 5d                      pop    %rbp
   c: 31 c0                   xor    %eax,%eax
   e: 31 d2                   xor    %edx,%edx
  10: 31 c9                   xor    %ecx,%ecx
  12: c3                      ret
  13: 90                      nop
  14: 55                      push   %rbp
  15: 83                      .byte 0x83
[  638.460595][    C0] EAX: 00000000 EBX: d8064500 ECX: 00000000 EDX: 00000000
[  638.460595][    C0] ESI: d8064500 EDI: d8064500 EBP: d8051ef8 ESP: d8051e9c
[  638.460595][    C0] DS: 007b ES: 007b FS: 0000 GS: 0000 SS: 0068 EFLAGS: 00200246
[  638.460595][    C0] CR0: 80050033 CR2: ffbff000 CR3: 185ae000 CR4: 000406b0
[  638.460595][    C0] Call Trace:
[  638.460595][    C0]  ? schedule_idle (sched/core.c:7502 (discriminator 1))
[  638.460595][    C0]  schedule_idle (sched/core.c:7504)
[  638.460595][    C0]  do_idle (sched/idle.c:384)
[  638.460595][    C0]  cpu_startup_entry (sched/idle.c:458 (discriminator 1))
[  638.460595][    C0]  rest_init (main.c:789)
[  638.460595][    C0]  ? rest_init (main.c:789)
[  638.460595][    C0]  start_kernel (main.c:1247)
[  638.460595][    C0]  i386_start_kernel (x86/kernel/head32.c:79)
[  638.460595][    C0]  startup_32_smp (x86/kernel/head_32.S:292)
[  638.460595][    C0] Kernel panic - not syncing: softlockup: hung tasks
[  638.460595][    C0] CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Tainted: G             L      7.4.0-rc3-00170-g7ecd9591d3d3 #1 PREEMPT(full)
[  638.460595][    C0] Tainted: [L]=SOFTLOCKUP
[  638.460595][    C0] Call Trace:
[  638.460595][    C0]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
[  638.460595][    C0]  dump_stack (dump_stack.c:129)
[  638.460595][    C0]  vpanic (panic.c:661)
[  638.460595][    C0]  panic (panic.c:787)
[  638.460595][    C0]  watchdog_timer_fn (watchdog.c:913)
[  638.460595][    C0]  __hrtimer_run_queues+0x15f/0x228
[  638.460595][    C0]  ? schedule_work+0x20/0x20
[  638.460595][    C0]  hrtimer_run_queues (time/hrtimer.c:2321)
[  638.460595][    C0]  update_process_times (time/timer.c:2421 time/timer.c:2475)
[  638.460595][    C0]  tick_nohz_handler (time/tick-sched.c:296 (discriminator 1) time/tick-sched.c:317 (discriminator 1))
[  638.460595][    C0]  ? sysvec_hyperv_stimer0 (x86/kernel/cpu/mshyperv.c:192)
[  638.460595][    C0]  tick_nohz_lowres_handler (time/tick-sched.c:1430)
[  638.460595][    C0]  __sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1051 x86/kernel/apic/apic.c:1068)
[  638.460595][    C0]  sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 1) x86/kernel/apic/apic.c:1062 (discriminator 1))
[  638.460595][    C0]  handle_exception (x86/entry/entry_32.S:1044)
[  638.460595][    C0] EIP: __schedule (sched/core.c:7393)
[  638.460595][    C0] Code: b4 b8 c0 84 09 d8 e8 43 cc 8b ff 31 d2 b8 c0 84 09 d8 e8 73 08 8c ff b8 08 85 09 d8 e8 ad 4f 00 00 e8 60 21 95 ff fb 8b 45 a8 <e8> eb da 8b ff 8d 65 f4 5b 5e 5f 5d 31 c0 31 d2 31 c9 c3 90 55 83
All code
========
   0: b4 b8                   mov    $0xb8,%ah
   2: c0 84 09 d8 e8 43 cc    rolb   $0x8b,-0x33bc1728(%rcx,%rcx,1)
   9: 8b 
   a: ff 31                   push   (%rcx)
   c: d2 b8 c0 84 09 d8       sarb   %cl,-0x27f67b40(%rax)
  12: e8 73 08 8c ff          call   0xffffffffff8c088a
  17: b8 08 85 09 d8          mov    $0xd8098508,%eax
  1c: e8 ad 4f 00 00          call   0x4fce
  21: e8 60 21 95 ff          call   0xffffffffff952186
  26: fb                      sti
  27: 8b 45 a8                mov    -0x58(%rbp),%eax
  2a:*   e8 eb da 8b ff          call   0xffffffffff8bdb1a     <-- trapping instruction
  2f: 8d 65 f4                lea    -0xc(%rbp),%esp
  32: 5b                      pop    %rbx
  33: 5e                      pop    %rsi
  34: 5f                      pop    %rdi
  35: 5d                      pop    %rbp
  36: 31 c0                   xor    %eax,%eax
  38: 31 d2                   xor    %edx,%edx
  3a: 31 c9                   xor    %ecx,%ecx
  3c: c3                      ret
  3d: 90                      nop
  3e: 55                      push   %rbp
  3f: 83                      .byte 0x83

Code starting with the faulting instruction ===========================================
   0: e8 eb da 8b ff          call   0xffffffffff8bdaf0
   5: 8d 65 f4                lea    -0xc(%rbp),%esp
   8: 5b                      pop    %rbx
   9: 5e                      pop    %rsi
   a: 5f                      pop    %rdi
   b: 5d                      pop    %rbp
   c: 31 c0                   xor    %eax,%eax
   e: 31 d2                   xor    %edx,%edx
  10: 31 c9                   xor    %ecx,%ecx
  12: c3                      ret
  13: 90                      nop
  14: 55                      push   %rbp
  15: 83                      .byte 0x83


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261207/202612071435.c248e1d0-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

