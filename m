Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603795;
	b=fDS8VstFmg9+7MIDAJSEAJ8iVOqiBJG/28XiY0exzmTNAU8FC2lzFpRZQcxe+JqklbHA
	 DQMPg2QGWc1HUx85R9H+RMFnRv+/xOKIdyqBfKkbt6/se45+R7CDMdu02vDD+PE0oOZRA
	 blMZvkHhk5Kh5KSGnJ8JW5M3FNZH7bGt+c1uIXmYvpz8H1aks7ZpBN0zg1srSfVZ9P6sJ
	 JUOYuNW4LufqaS2x1MKxmq2NJEmfok06jBLjx9q6y2xnXUvBtJdmJISL3gqdLSQGU+eHW
	 I60NS1N1uN6HW1sK6GMYbHz/dj7/DC/U8N41/SvD0jX+bYn6JyPFfmikWd9IG6c7TFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
	b=fDnKwc3G6TGvYaTxuWYPpPWyFSJUUHEyIqbTybYAv/pX3y6BsYN7UtndCESIE3TGAc2e
	 307WiHSXPp4j112c37Z3+/a4eLR2qALMNB6MEmnoDVfFLZUbQ1eUGhmUWqbKGvMkRl6Mc
	 2bDj4ZCl4PWoNfymRResXQx2rllh8Ct5EvivkgJi7m9w09XJagWuFKNL+krF3BMQIeB9n
	 tdWTRiEkaV9+9DpHesozOw70qBwd3T703bZXhMP+8pv/aZD6s2PdjxcernQGbIEzyYOx/
	 oJ4vQARPgLMqK5eQztG71nV4plx2HEoVJmZCWEAQf3Xjitq+PFr+KZA62DzoYbNHifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdeS+O9K;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCA6606A32E
	for <oe-lkp@lists.linux.dev>; Fri, 18 Dec 2026 14:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCA6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdeS+O9K
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1219884f8f.3
        for <oe-lkp@lists.linux.dev>; Fri, 18 Dec 2026 06:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603793; x=1798208593; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
        b=OdeS+O9KJszD0g/01pbrz0B35pPer44uHGuQiFl0YDsmhc2cZzMKWq4MZ0b4cUQVit
         3yRUu5HB/YkmrJrMF9qWMUm5xoCa0gjjFY5aui4mtqWWSEPAtvADXIjwOjc3jrdDnI2k
         PMv55zZklyQOH+cCDP+0Gi9SlabGZfWcP49mGWt1nLk1V4Y8xBp0i/YNx/Jcl2A6sM+1
         vDVFiTd5eQqZWzeEIbqQoibKIBB9LFbP6ulLWxcPZr2KVfhaQ5JT5NyDiH3vcmbphEem
         xZMzEfQHqPPqNs83a+QagpEylbd5WMwm+Kx8xTAX1+kwkeOKj5lFD9eXlOlctnGSZprt
         oE4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603793; x=1798208593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
        b=mbyLPph9XP34zNhjLwlaZqCNd+sVAz28DN+We+778t4FEB+W1G2jvQSLQcgWOqHK9C
         xK5nwvm49xBeAvxr57WNUl7aJEtO7e+Ddz8jaR8B9lMtDEli1Kyz9NJkyujpInR7FL9B
         nnH/OomK2YvDGNEO+VtvrXLSCRSDYSNwpUDDfHLt/mP6GeJngT683WnJkntuJUpcN+wh
         2x2nWEhB+TCXbI9r2qSmLsYdlgde2cjdiRMEfYGJGpSPXJ2Bf3ESr3L+QdTNBgIk4/V1
         UTDPteQ6MRZyFq9Eo98mz6IMMqmLtxB6s8ThLgxHHxOz4rRvkO0KUypUAIz5CueiFufe
         B6dA==
X-Forwarded-Encrypted: i=1; AL+hErFG+d80TUj7jJUgb1AQ0a9z1c3PJjEGOA+IT48eV1o5tHCXb4NepH+wUik5A4zFhdmFq6GaKDo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGSGprscYrlPGYA/EiTfD9cqQ90uIxk7JgR3+Nm8oxxPV+QCAdZ
	JY5v3Z4g+ppdTkOMZJmIkgFFwTuri0BcOyOpUhE65/cqv4BOP/3tctHU
X-Gm-Gg: AZFdTZdVrAF+y8FxJM/3RNGkjcM1YeRTgWj2GV2mN10k1XTXHcypJek/kh8Q3FdY9xH
	vec7BRtLxToYzUqBRIUex8tiXTTYwppEzV2sq5Ua7sMcity1KmFCpMEaPSupwCxagoDgkGWrHRp
	xAslgv5moZTg2MqQld5fQfbzElHa37/C7w3GBKIFgbE7HvwC2l/MEMLDBfVSUehrK2CC2xxbhD+
	uwlwU3JIfgGM+HnvXnrqX2qF/kx5XuzPm0TZrZIsGqqQV1F37aQruuIam6ktxf7pBfUrVksVEsc
	2mW/qPH8Xc65mGozIVEWO6u5cImgC+ItVHj2xIZD9y3hFiBHgffv+psip+XrQDontrJtXVd+kjs
	xP9O07Ya1Ht4ra4/uHFP62xU/dDc7BzMDMcN8Afi/HcYRTB3j2gzMVJPyge54D4Jz7J70bcSKb+
	/TUIC275CPasjfHSN7BLSCgOWtO9mF5Chh1Q6OsF0y5mUiKFCzn/GH6V5Ap7voFFwm58/gwAfZg
	zp3E7JvXc7+ihIZzOBpjHEMRP6qhqQEkL388BDoMPibAoWrEAdCpilMyVMfLXIrKHqYk6Fs1gQF
	XDJlVFW3k5MkHjEtamts0b/OwsdE1BozkwzV9bfCSl59tkFpsZvXrKH+f3gaDwySvR36tXIhwGG
	JektDoB3lBFM=
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr82166655e9.10.1797603792617;
        Fri, 18 Dec 2026 06:23:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm21396309f8f.36.2026.12.18.06.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:23:12 -0800 (PST)
Date: Fri, 18 Dec 2026 14:23:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel test robot <yi1.lai@intel.com>, oe-lkp@lists.linux.dev,
 lkp@intel.com, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, jmaloy@redhat.com, tung.quang.nguyen@est.tech,
 netdev@vger.kernel.org
Subject: Re: [linux-next:master] [mm, slab] 191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
Message-ID: <20261218142310.25232d13@pumpkin>
In-Reply-To: <b2074084-45d1-470f-97c3-57782004988a@kernel.org>
References: <20261218025554.18de83d6-lkp@intel.com>
	<b2074084-45d1-470f-97c3-57782004988a@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 11:16:41 +0100
"Vlastimil Babka (SUSE)" <vbabka@kernel.org> wrote:

> On 12/18/26 03:21, kernel test robot wrote:
> > 
> > 
> > Hello,
> > 
> > kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:
> > 
> > commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master  
> 
> That commit unblocks CONFIG_KASAN when CONFIG_SLUB_TINY is enabled so that's
> why it's flagged, there can be no KASAN report before it. But I doubt the
> error below is also caused by CONFIG_SLUB_TINY and not something in tipc itself.

It doesn't make sense either.
Something is awry.

Line 247 in the sources I have is inside __compiletime_strlen() within
sized_strcpy() and probably for the strscpy(l->name, tipc_bclink_name).

But tipc_bclink_name is extern char[], the actual definition is [15] so
+1f/40 makes no sense at all.
Not only that, but __compiletime_strlen() isn't supposed to generate
any code.

The only way it can make sense is if:
- __builtin_object_size(tipc_bclink_name) returned 0x20 (instead of unknown).
- The compiler incorrectly generated code for __builtin_constant_p(tipc_bclink_name[31]).
- KASAN decided that that address was unwritten - does it add guards to every
  global char []?.
- The size of the item guessed from the symbol table is wrong.  

It has to be said that tipc_bclink_name ought to be a #define.
But that isn't really relevant to what has happened here.

It might be necessary to see what the compiler did by looking at the object
file net/tipc/link.o.
Although KASAN makes the files pretty unreadable.

David

> 
> > 
> > [test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]
> > 
> > in testcase: boot
> > 
> > config: x86_64-randconfig-2000-20261215
> > compiler: clang-23
> > test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G
> > 
> > (please refer to attached dmesg/kmsg for entire log/backtrace)
> > 
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <yi1.lai@intel.com>
> > | Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com
> > 
> > 
> > [   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
> > [   17.549238][    T1]
> > [   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
> > [   17.549238][    T1] Tainted: [T]=RANDSTRUCT
> > [   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > [   17.549238][    T1] Call Trace:
> > [   17.549238][    T1]  <TASK>
> > [   17.549238][    T1]  __dump_stack (dump_stack.c:94)
> > [   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
> > [   17.549238][    T1]  print_address_description (kasan/report.c:378)
> > [   17.549238][    T1]  print_report (kasan/report.c:482)
> > [   17.549238][    T1]  kasan_report (kasan/report.c:595)
> > [   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
> > [   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
> > [   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
> > [   17.549238][    T1]  ops_init (core/net_namespace.c:137)
> > [   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
> > [   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
> > [   17.549238][    T1]  tipc_init (tipc/core.c:160)
> > [   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
> > [   17.549238][    T1]  do_one_initcall (main.c:1419)
> > [   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
> > [   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> > [   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
> > [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> > [   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
> > [   17.549238][    T1]  ? next_arg (cmdline.c:294)
> > [   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
> > [   17.549238][    T1]  ? parse_args (params.c:153)
> > [   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
> > [   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
> > [   17.549238][    T1]  do_initcalls (main.c:1497)
> > [   17.549238][    T1]  do_basic_setup (main.c:1517)
> > [   17.549238][    T1]  kernel_init_freeable (main.c:1732)
> > [   17.549238][    T1]  ? rest_init (main.c:?)
> > [   17.549238][    T1]  kernel_init (main.c:1622)
> > [   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
> > [   17.549238][    T1]  ? rest_init (main.c:?)
> > [   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> > [   17.549238][    T1]  </TASK>
> > [   17.549238][    T1]
> > [   17.549238][    T1] The buggy address belongs to the variable:
> > [   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
> > [   17.549238][    T1]
> > [   17.549238][    T1] The buggy address belongs to the physical page:
> > [   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
> > [   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
> > [   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
> > [   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> > [   17.549238][    T1] page dumped because: kasan: bad access detected
> > [   17.549238][    T1]
> > [   17.549238][    T1] Memory state around the buggy address:
> > [   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
> > [   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
> > [   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
> > [   17.549238][    T1]                             ^
> > [   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
> > [   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
> > [   17.549238][    T1] ==================================================================
> > [   17.904091][    T1] Disabling lock debugging due to kernel taint
> > [   17.908480][    T1] NET: Registered PF_TIPC protocol family
> > [   17.912932][    T1] tipc: Started in single node mode
> > [   17.916802][    T1] 9pnet: Installing 9P2000 support
> > [   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
> > [   17.927872][    T1] Key type dns_resolver registered
> > [   17.931604][    T1] Key type ceph registered
> > [   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
> > [   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
> > [   17.947813][    T1] openvswitch: Open vSwitch switching datapath
> > [   17.953091][    T1] NET: Registered PF_VSOCK protocol family
> > [   17.957437][    T1] mpls_gso: MPLS GSO support
> > [   17.962939][    T1] microcode: Current revision: 0x00000001
> > [   17.967293][    T1] resctrl: No MBM correction factor available
> > [   17.971838][    T1] ... APIC ID:      00000000 (0)
> > [   17.972627][    T1] ... APIC VERSION: 00050014
> > [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
> > [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
> > [   17.972627][    T1]
> > [   17.996700][    T1] number of MP IRQ sources: 15.
> > [   18.000160][    T1] number of IO-APIC #0 registers: 24.
> > [   18.003518][    T1] testing the IO APIC.......................
> > [   18.007856][    T1] IO APIC #0......
> > [   18.010421][    T1] .... register #00: 00000000
> > [   18.013753][    T1] .......    : physical APIC id: 00
> > [   18.017426][    T1] .......    : Delivery Type: 0
> > [   18.020869][    T1] .......    : LTS          : 0
> > [   18.024227][    T1] .... register #01: 00170011
> > [   18.027169][    T1] .......     : max redirection entries: 17
> > [   18.031301][    T1] .......     : PRQ implemented: 0
> > [   18.034624][    T1] .......     : IO APIC version: 11
> > [   18.038697][    T1] .... register #02: 00000000
> > [   18.041686][    T1] .......     : arbitration: 00
> > 
> > 
> > The kernel config and materials to reproduce are available at:
> > https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com
> > 
> > 
> > --
> > 0-DAY CI Kernel Test Service
> > https://github.com/intel/lkp-tests/wiki
> >   
> 

