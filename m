Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589006;
	b=BjASaPC5jwepNbmbvEXuaZDhkH7lszgKNOAMBdu/CJnPAg7NdJUC1U4an5hesNMkzAir
	 Gpu7MjFf+ELg3oQFzag2W2sMwdnwKQbzJClGyjlEXJoVgKVC7Vkl54RIqh33acPqbJAWj
	 FKn9NE8fiVFucOEw+n6NTPj0bpyGf+b+pNY0H5Ef75CZAzAMb86PaK5kxVGJljVzGrUgu
	 Hab1IA/QLkT/OXcTLRJ6JzfNP5LpFNhuErmmb13nGY6xb4XXIJviLCTQ8xFE647VpNQIb
	 XUSzNXBI9ZVY4tHW3dLCeFVDgZRMSWfZw4PFiOonLul/kS66Do38sxpnpwVKeEroEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589006;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+eEBjkXp5RACKiCCOMnJzV1lHQmb33L80gHKZteDxaQ=;
	b=q1jOOcnBPfhKt+WCYF1Iv32dreIoyfwP+CEQfJs3RC+86uTqAgbQX8NF9T1Ps1LTKHHQ
	 ka/PDRvztQ+XzgT4BDveY5mixdpq6cY1ETMOjCqdKlrI3n7caSEtnyW11yT7I1SeIGkXH
	 4M7TnZDexwaeAdV/RWuWFoIooV1yakec7NrIqXF/WP3qr0lPMh+Ul8zIQF//zM4S3gMT1
	 2rBklPolcznFcFNGb0sNbFbZAC3NQGS+TdK3HNFZX68k9mcwrhe2pWT7MeGgELQRSABo0
	 E2n4gvkuQPBcrf/1hB7qDjdPVge1blRz7TkDRaxiMZ4yLZKDioMSjfJ8tn4+G1nooWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuiSKyv0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A12D606A32E;
	Fri, 18 Dec 2026 10:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuiSKyv0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01EB1F000E4;
	Fri, 18 Dec 2026 10:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589005;
	bh=+eEBjkXp5RACKiCCOMnJzV1lHQmb33L80gHKZteDxaQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fuiSKyv09izSfe/ix1hoVytGVerl3eefKcrGL+iTvKPVDlVQ+OI6RIz77PIkqqUTW
	 vus4MsNItVGCGRLcbED4zr17BBrV+2jVejoLlG69wPItWlp9cdpb4gwI4PDc7+2bHP
	 Cysxxe3/CkLkWcPzWwfnszEVyPoBnPA7SYo/PF8jkwtMXxmIW0kRoHRD6YAaZo6BUP
	 b4dWCBpXLgSP9z++EvM7hEyAOry/6jNLpWxdMmjA5dtsYGTyYyCjhPBweHCU8AGzhi
	 phSN5r2hjxlsaRYQDP9CS6a6Ooj+EulrmOXrXTTcsgnHzOiCck+syxLrDpQBjdyKYR
	 bmbkdcIj3k6ig==
Message-ID: <b2074084-45d1-470f-97c3-57782004988a@kernel.org>
Date: Fri, 18 Dec 2026 11:16:41 +0100
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [linux-next:master] [mm, slab] 191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
To: kernel test robot <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, Harry Yoo <harry@kernel.org>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, jmaloy@redhat.com,
 tung.quang.nguyen@est.tech, netdev@vger.kernel.org,
 david.laight.linux@gmail.com
References: <20261218025554.18de83d6-lkp@intel.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261218025554.18de83d6-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 03:21, kernel test robot wrote:
> 
> 
> Hello,
> 
> kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:
> 
> commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

That commit unblocks CONFIG_KASAN when CONFIG_SLUB_TINY is enabled so that's
why it's flagged, there can be no KASAN report before it. But I doubt the
error below is also caused by CONFIG_SLUB_TINY and not something in tipc itself.

> 
> [test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]
> 
> in testcase: boot
> 
> config: x86_64-randconfig-2000-20261215
> compiler: clang-23
> test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G
> 
> (please refer to attached dmesg/kmsg for entire log/backtrace)
> 
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com
> 
> 
> [   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> [   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
> [   17.549238][    T1]
> [   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
> [   17.549238][    T1] Tainted: [T]=RANDSTRUCT
> [   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [   17.549238][    T1] Call Trace:
> [   17.549238][    T1]  <TASK>
> [   17.549238][    T1]  __dump_stack (dump_stack.c:94)
> [   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
> [   17.549238][    T1]  print_address_description (kasan/report.c:378)
> [   17.549238][    T1]  print_report (kasan/report.c:482)
> [   17.549238][    T1]  kasan_report (kasan/report.c:595)
> [   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> [   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
> [   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> [   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
> [   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
> [   17.549238][    T1]  ops_init (core/net_namespace.c:137)
> [   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
> [   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
> [   17.549238][    T1]  tipc_init (tipc/core.c:160)
> [   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
> [   17.549238][    T1]  do_one_initcall (main.c:1419)
> [   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
> [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> [   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
> [   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
> [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> [   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
> [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> [   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
> [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> [   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
> [   17.549238][    T1]  ? next_arg (cmdline.c:294)
> [   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
> [   17.549238][    T1]  ? parse_args (params.c:153)
> [   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
> [   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
> [   17.549238][    T1]  do_initcalls (main.c:1497)
> [   17.549238][    T1]  do_basic_setup (main.c:1517)
> [   17.549238][    T1]  kernel_init_freeable (main.c:1732)
> [   17.549238][    T1]  ? rest_init (main.c:?)
> [   17.549238][    T1]  kernel_init (main.c:1622)
> [   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
> [   17.549238][    T1]  ? rest_init (main.c:?)
> [   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [   17.549238][    T1]  </TASK>
> [   17.549238][    T1]
> [   17.549238][    T1] The buggy address belongs to the variable:
> [   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
> [   17.549238][    T1]
> [   17.549238][    T1] The buggy address belongs to the physical page:
> [   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
> [   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
> [   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
> [   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> [   17.549238][    T1] page dumped because: kasan: bad access detected
> [   17.549238][    T1]
> [   17.549238][    T1] Memory state around the buggy address:
> [   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
> [   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
> [   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
> [   17.549238][    T1]                             ^
> [   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
> [   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
> [   17.549238][    T1] ==================================================================
> [   17.904091][    T1] Disabling lock debugging due to kernel taint
> [   17.908480][    T1] NET: Registered PF_TIPC protocol family
> [   17.912932][    T1] tipc: Started in single node mode
> [   17.916802][    T1] 9pnet: Installing 9P2000 support
> [   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
> [   17.927872][    T1] Key type dns_resolver registered
> [   17.931604][    T1] Key type ceph registered
> [   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
> [   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
> [   17.947813][    T1] openvswitch: Open vSwitch switching datapath
> [   17.953091][    T1] NET: Registered PF_VSOCK protocol family
> [   17.957437][    T1] mpls_gso: MPLS GSO support
> [   17.962939][    T1] microcode: Current revision: 0x00000001
> [   17.967293][    T1] resctrl: No MBM correction factor available
> [   17.971838][    T1] ... APIC ID:      00000000 (0)
> [   17.972627][    T1] ... APIC VERSION: 00050014
> [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
> [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
> [   17.972627][    T1]
> [   17.996700][    T1] number of MP IRQ sources: 15.
> [   18.000160][    T1] number of IO-APIC #0 registers: 24.
> [   18.003518][    T1] testing the IO APIC.......................
> [   18.007856][    T1] IO APIC #0......
> [   18.010421][    T1] .... register #00: 00000000
> [   18.013753][    T1] .......    : physical APIC id: 00
> [   18.017426][    T1] .......    : Delivery Type: 0
> [   18.020869][    T1] .......    : LTS          : 0
> [   18.024227][    T1] .... register #01: 00170011
> [   18.027169][    T1] .......     : max redirection entries: 17
> [   18.031301][    T1] .......     : PRQ implemented: 0
> [   18.034624][    T1] .......     : IO APIC version: 11
> [   18.038697][    T1] .... register #02: 00000000
> [   18.041686][    T1] .......     : arbitration: 00
> 
> 
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com
> 
> 
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
> 

