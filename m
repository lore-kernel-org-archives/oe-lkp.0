Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560491;
	b=dHm3EW4+07Le2w8mn3QyXmhaS95VVq7KTX4x1gGFWOdelMJTGxy5zaZ0jZOaNqD197GQ
	 6G5teAj7cTCcYaRGdASWBX6axLfxDMzMV8i/uPWEffZUTKm3wHsG/KaXLxmgrs1LyzYn/
	 igQ35u1fYKN9HNwL/m4SXmSgrWShFVSreh7nIN+6GUPZZAWRoildE6G9B22MsVCpWGDEi
	 Og1D33NurrseXyLoxS+xF7aEZPUzuC9hpZEyFSLgKO2qmbgJkuBpBsErglJBDzgUg10us
	 yG6LPbSyoEEbJNJhVV1NMXHZLIsjcbLZCeodZy/GufCvR5CJl43WSKajLHkpfJPSGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560491;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=eRgRZLyhZIu6V5kc4VHXd6nfAvQkcsP7PkznGqZjgeI=;
	b=JJt831OY5Ojv9XNyogSBYSH5/qgqlKp7BfURu0ivCZUXzxfZgDK2RZTq7Gfj2NXyI7S5
	 Atx+21VzuwUcvq63Y35s9DfuIBP+2SRFyRY0lLxfxbqCuvtETT63/Er3mYGYvhnCpNhDX
	 dyGrsAib98LYAOmL094eoK5COzTMUGdAGCde+Z0g/5scQzRV1Dx3Bvr59GmSNEXt8fe8N
	 zULPuP+Iv6yEk0rlzvK0ai3J/98Yu5TIhaTiQps8EgNzCu4UnR+R3TgvFlFKMQ8ym615g
	 iL/mbH2O6lUWIe65haknDOtcio5vh5jDC//9Yi2GhafWXQASIJynzigdW8In2F3yXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sw52I9G9;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1C9606A32C
	for <oe-lkp@lists.linux.dev>; Fri, 18 Dec 2026 02:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sw52I9G9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797560492; x=1829096492;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=eRgRZLyhZIu6V5kc4VHXd6nfAvQkcsP7PkznGqZjgeI=;
  b=Sw52I9G9k+kKv4Ed/q3NQ/qscSFf4qfRoRw4looe6fNmiP7T1lnsnQiw
   eV3d+SiLoYwbwucv/7Fe9lOeNKF6yAW+NVc+zKeOM+7RTDbfmqYbMwpRe
   /XDnj1zJw5xv7cL2AWaAEWhHj/vWqJrF1yx2INQbC2wao0nyQ+xSzmHIi
   35ETvavT7fKMZYZTbHtjacvTPJ/ASJZTp45kVoqkZcdNpk4pMgeJOCUH0
   HPdBTXwlEkpqW4T3ocEIqXTonFnQjiT/vcaSNjiVyHD/mZDfNx4S5CVsG
   jZ7Q0qwyqyQHhIlWGJmKJZZZvtsGTHKNS4nxHtKVGRIXbxHdmgrsvfUig
   w==;
X-CSE-ConnectionGUID: 61M/y+WyQVWTbORGsao3VQ==
X-CSE-MsgGUID: wwyWshHQRpihrraKq52bEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6712718"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6712718"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:21:30 -0800
X-CSE-ConnectionGUID: YslTT6xpSkGXxGO4zPqqCg==
X-CSE-MsgGUID: C5F0KG8FSGONVeMKxPhOSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17957775"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:21:27 -0800
Date: Fri, 18 Dec 2026 10:21:23 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Vlastimil Babka <vbabka@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, Harry Yoo <harry@kernel.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, jmaloy@redhat.com,
	tung.quang.nguyen@est.tech, netdev@vger.kernel.org,
	david.laight.linux@gmail.com, yi1.lai@intel.com
Subject: [linux-next:master] [mm, slab]  191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
Message-ID: <20261218025554.18de83d6-lkp@intel.com>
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

kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:

commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

[test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]

in testcase: boot

config: x86_64-randconfig-2000-20261215
compiler: clang-23
test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com


[   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
[   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
[   17.549238][    T1]
[   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
[   17.549238][    T1] Tainted: [T]=RANDSTRUCT
[   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   17.549238][    T1] Call Trace:
[   17.549238][    T1]  <TASK>
[   17.549238][    T1]  __dump_stack (dump_stack.c:94)
[   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
[   17.549238][    T1]  print_address_description (kasan/report.c:378)
[   17.549238][    T1]  print_report (kasan/report.c:482)
[   17.549238][    T1]  kasan_report (kasan/report.c:595)
[   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
[   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
[   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
[   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
[   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
[   17.549238][    T1]  ops_init (core/net_namespace.c:137)
[   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
[   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
[   17.549238][    T1]  tipc_init (tipc/core.c:160)
[   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
[   17.549238][    T1]  do_one_initcall (main.c:1419)
[   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
[   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
[   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
[   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
[   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
[   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
[   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
[   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
[   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
[   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
[   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
[   17.549238][    T1]  ? next_arg (cmdline.c:294)
[   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
[   17.549238][    T1]  ? parse_args (params.c:153)
[   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
[   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
[   17.549238][    T1]  do_initcalls (main.c:1497)
[   17.549238][    T1]  do_basic_setup (main.c:1517)
[   17.549238][    T1]  kernel_init_freeable (main.c:1732)
[   17.549238][    T1]  ? rest_init (main.c:?)
[   17.549238][    T1]  kernel_init (main.c:1622)
[   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
[   17.549238][    T1]  ? rest_init (main.c:?)
[   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
[   17.549238][    T1]  </TASK>
[   17.549238][    T1]
[   17.549238][    T1] The buggy address belongs to the variable:
[   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
[   17.549238][    T1]
[   17.549238][    T1] The buggy address belongs to the physical page:
[   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
[   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
[   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
[   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
[   17.549238][    T1] page dumped because: kasan: bad access detected
[   17.549238][    T1]
[   17.549238][    T1] Memory state around the buggy address:
[   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
[   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
[   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
[   17.549238][    T1]                             ^
[   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
[   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
[   17.549238][    T1] ==================================================================
[   17.904091][    T1] Disabling lock debugging due to kernel taint
[   17.908480][    T1] NET: Registered PF_TIPC protocol family
[   17.912932][    T1] tipc: Started in single node mode
[   17.916802][    T1] 9pnet: Installing 9P2000 support
[   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
[   17.927872][    T1] Key type dns_resolver registered
[   17.931604][    T1] Key type ceph registered
[   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
[   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
[   17.947813][    T1] openvswitch: Open vSwitch switching datapath
[   17.953091][    T1] NET: Registered PF_VSOCK protocol family
[   17.957437][    T1] mpls_gso: MPLS GSO support
[   17.962939][    T1] microcode: Current revision: 0x00000001
[   17.967293][    T1] resctrl: No MBM correction factor available
[   17.971838][    T1] ... APIC ID:      00000000 (0)
[   17.972627][    T1] ... APIC VERSION: 00050014
[   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
[   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
[   17.972627][    T1]
[   17.996700][    T1] number of MP IRQ sources: 15.
[   18.000160][    T1] number of IO-APIC #0 registers: 24.
[   18.003518][    T1] testing the IO APIC.......................
[   18.007856][    T1] IO APIC #0......
[   18.010421][    T1] .... register #00: 00000000
[   18.013753][    T1] .......    : physical APIC id: 00
[   18.017426][    T1] .......    : Delivery Type: 0
[   18.020869][    T1] .......    : LTS          : 0
[   18.024227][    T1] .... register #01: 00170011
[   18.027169][    T1] .......     : max redirection entries: 17
[   18.031301][    T1] .......     : PRQ implemented: 0
[   18.034624][    T1] .......     : IO APIC version: 11
[   18.038697][    T1] .... register #02: 00000000
[   18.041686][    T1] .......     : arbitration: 00


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

