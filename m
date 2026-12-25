Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186646;
	b=gWyy3m1jMRK7YKR2TEoOvQI8nGtM5NxtNE42emXhC9voKBmYoI21MyBFYjiXZ6LzRFyQ
	 KWkTXCxagMY1jyGqHTNXvEPsvf1UHBXAZ7AQI3dqmoJZumduZ8AhfHu/UhSYm3EoSPbtC
	 rtjOMBOiNYi6aYlFzOHXxew6VU6/WTzgdPwQXFFJ9LwhB8//ZvYgZH9z/+v6Q+2n3UB5t
	 WokhwYcKxkvWKXBQD07LEZhU0C13dGWL0jOLJPWYhunf0dgj65ZUFtc8w/iwwAcY82tLq
	 G7tvValtPEu88iDI6syPg8t1qcOJdd4n/dh0M6iy9Mgxga96M6DRaXZEZ8uHLHGYF8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186646;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=l7R2CSZPx+mzl86IMll5TzXGEscthseHoNuXiC9wYCQ=;
	b=V9PfvYSyqKNV843Xucx+O7Ju5P21jIOjRUeIT8J0eohIlZ2IFn8Zhq9MptxSC3bFpWuS
	 FQmccnhb4biRtucILc+d+XvJWIBaIp4byW6yNAmDUPp9lUJCZruh+MLeRz1cYHZjCnOWq
	 +y8XRUXk2qvhROY4EKF9NsAFZGFLszLHomwFqave3zNh92qHffr5uFbZIi348rpJi/Qm0
	 n65PlnvJitM8c4HXh7QjChLbTVs7EskqbuSmauxLNTk8xwfgEFukSNNM8uTOkIxpEI44c
	 3ocgaHpm4oNWDKfo+jSkSGOnHudZcaGQOwIxeKesW0WpDDOdmRROOpKtJnWoikwqjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LBeEQHKv;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92B1606A31F
	for <oe-lkp@lists.linux.dev>; Fri, 25 Dec 2026 08:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LBeEQHKv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798186645; x=1829722645;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=l7R2CSZPx+mzl86IMll5TzXGEscthseHoNuXiC9wYCQ=;
  b=LBeEQHKv2ChNCTUD5lP85nuZnkTyhs+LAvkHFRB5cX5oVmQrr7j0TLiy
   mT4u5MVMBnS7YpenWaydzQRLvEUfuC8Io+FtAMMmaXEqLGyU2OAzkpDdL
   NbR3cp8zHrE3kT6Knegw8ru8JWgVlMhtY9CDvuNpmZzn3JDY6JmS6XghK
   CXiahrtern/gUN73kiIMKefPXjS16zNyD1612ByCK/Q+YeAaLR2cd9CQA
   4yBJkyghYx2AxPZUH6tUHCNxVtoJGMYV52qmLN4QwMIRc8cl73CaPE0HZ
   A1Z5ChnmiZpQJp/vAhm9VEV4QmZ4UEMA4Uf35SRU7+A2M2uq6zWTCOZJt
   A==;
X-CSE-ConnectionGUID: ghT9N65uTZ6WXxYOlB7/Qg==
X-CSE-MsgGUID: Bg/7fwIqT42M5/fTUa/n7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7406043"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7406043"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 00:17:24 -0800
X-CSE-ConnectionGUID: L+qe8TNgQHK/BM0cmjg39A==
X-CSE-MsgGUID: WhGP9R6TQOm3Gnpi8ClLog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19588235"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 00:17:22 -0800
Date: Fri, 25 Dec 2026 16:17:18 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-hwmon@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	Michiel van Beers <michielvanbeers@gmail.com>,
	Pablo Mazzini <pmazzini@gmail.com>, hrdl <git@hrdl.eu>,
	antoine@ayakael.net, linux-kernel@vger.kernel.org,
	Andreas Kemnade <andreas@kemnade.info>, yi1.lai@intel.com
Subject: Re: [PATCH 1/2] hwmon: Add consumer interface
Message-ID: <20261225160117.6ef938ba-lkp@intel.com>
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
In-Reply-To: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info>


Hello,

kernel test robot noticed "BUG:KASAN:slab-use-after-free_in_mutex_lock" on:

commit: 72b6a1b1d98cb20bc2c0d12998fd15feb83f979d ("[PATCH 1/2] hwmon: Add consumer interface")
url: https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/hwmon-Add-consumer-interface/20261218-160426
patch link: https://lore.kernel.org/all/20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info/
patch subject: [PATCH 1/2] hwmon: Add consumer interface

in testcase: lkvs
version: lkvs-x86_64-80afff8-1_20261222
with following parameters:

	test: pstate


config: x86_64-rhel-9.4-func
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 256G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261225160117.6ef938ba-lkp@intel.com


kern  :err   : [  207.892236] [   T1370] BUG: KASAN: slab-use-after-free in mutex_lock (linux/instrumented.h:112 linux/atomic/atomic-instrumented.h:4456 locking/mutex.c:161 locking/mutex.c:318)
kern  :err   : [  207.892720] [   T1370] Write of size 8 at addr ff1100222afc1b30 by task cpuhp/223/1370

kern  :err   : [  207.893686] [   T1370] CPU: 223 UID: 0 PID: 1370 Comm: cpuhp/223 Tainted: G S                  7.4.0-rc7+ #1 PREEMPTLAZY 
kern  :err   : [  207.893693] [   T1370] Tainted: [S]=CPU_OUT_OF_SPEC
kern  :err   : [  207.893694] [   T1370] Hardware name: Quanta Cloud Technology Inc. QuantaGrid D54Q-2U/S6Q-MB-MPS, BIOS 3A11.uh 12/02/2022
kern  :err   : [  207.893696] [   T1370] Call Trace:
kern  :err   : [  207.893698] [   T1370]  <TASK>
kern  :err   : [  207.893702] [   T1370]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
kern  :err   : [  207.893709] [   T1370]  print_address_description+0x70/0x300
kern  :err   : [  207.893716] [   T1370]  ? mutex_lock (linux/instrumented.h:112 linux/atomic/atomic-instrumented.h:4456 locking/mutex.c:161 locking/mutex.c:318)
kern  :err   : [  207.893719] [   T1370]  print_report (kasan/report.c:482)
kern  :err   : [  207.893722] [   T1370]  ? __virt_addr_valid (linux/mmzone.h:2212 (discriminator 1) linux/mmzone.h:2291 (discriminator 1) x86/mm/physaddr.c:54 (discriminator 1))
kern  :err   : [  207.893727] [   T1370]  ? mutex_lock (linux/instrumented.h:112 linux/atomic/atomic-instrumented.h:4456 locking/mutex.c:161 locking/mutex.c:318)
kern  :err   : [  207.893730] [   T1370]  kasan_report (kasan/report.c:595)
kern  :err   : [  207.893735] [   T1370]  ? mutex_lock (linux/instrumented.h:112 linux/atomic/atomic-instrumented.h:4456 locking/mutex.c:161 locking/mutex.c:318)
kern  :err   : [  207.893738] [   T1370]  kasan_check_range (kasan/generic.c:186 kasan/generic.c:200)
kern  :err   : [  207.893741] [   T1370]  mutex_lock (linux/instrumented.h:112 linux/atomic/atomic-instrumented.h:4456 locking/mutex.c:161 locking/mutex.c:318)
kern  :err   : [  207.893744] [   T1370]  ? __pfx_mutex_lock (locking/mutex.c:1164 (discriminator 1))
kern  :err   : [  207.893747] [   T1370]  hwmon_device_unregister (linux/mutex.h:253 hwmon/hwmon.c:1299)
kern  :err   : [  207.893751] [   T1370]  ? __pfx_hwmon_device_unregister (hwmon/hwmon.c:395)
kern  :err   : [  207.893753] [   T1370]  ? kfree (linux/kasan.h:239 slub.c:2780 slub.c:6637 slub.c:6930)
kern  :err   : [  207.893758] [   T1370] coretemp_cpu_offline (hwmon/coretemp.c:784) coretemp
kern  :err   : [  207.893763] [   T1370]  ? pkg_thermal_cpu_offline (thermal/intel/x86_pkg_temp_thermal.c:457) x86_pkg_temp_thermal
kern  :err   : [  207.893767] [   T1370]  cpuhp_invoke_callback (cpu.c:194)
kern  :err   : [  207.893772] [   T1370]  ? __pfx___schedule (sched/core.c:8161 (discriminator 1))
kern  :err   : [  207.893774] [   T1370]  ? __pfx__raw_spin_lock_irqsave (locking/spinlock.c:190)
kern  :err   : [  207.893778] [   T1370]  ? _raw_spin_lock_irqsave (linux/instrumented.h:55 linux/atomic/atomic-instrumented.h:1301 asm-generic/qspinlock.h:112 linux/spinlock.h:188 linux/spinlock_api_smp.h:156 locking/spinlock.c:181)
kern  :err   : [  207.893781] [   T1370]  cpuhp_thread_fun (cpu.c:1109)
kern  :err   : [  207.893783] [   T1370]  smpboot_thread_fn (smpboot.c:162)
kern  :err   : [  207.893788] [   T1370]  ? __pfx_smpboot_thread_fn (usercopy_64.c:?)
kern  :err   : [  207.893790] [   T1370]  kthread (kthread.c:436)
kern  :err   : [  207.893793] [   T1370]  ? recalc_sigpending (linux/instrumented.h:97 asm-generic/bitops/instrumented-atomic.h:41 linux/thread_info.h:109 signal.c:163)
kern  :err   : [  207.893796] [   T1370]  ? __pfx_kthread (linux/list.h:419 (discriminator 2))
kern  :err   : [  207.893799] [   T1370]  ret_from_fork (x86/kernel/process.c:158)
kern  :err   : [  207.893802] [   T1370]  ? __pfx_ret_from_fork (x86/include/asm/entry-common.h:53)
kern  :err   : [  207.893804] [   T1370]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
kern  :err   : [  207.893806] [   T1370]  ? __pfx_kthread (linux/list.h:419 (discriminator 2))
kern  :err   : [  207.893809] [   T1370]  ret_from_fork_asm (x86/entry/entry_64.S:245)
kern  :err   : [  207.893816] [   T1370]  </TASK>

kern  :err   : [  207.910639] [   T1370] Allocated by task 358:
kern  :warn  : [  207.910946] [   T1370]  kasan_save_stack (kasan/common.c:57)
kern  :warn  : [  207.911255] [   T1370]  kasan_save_track (kasan/common.c:79)
kern  :warn  : [  207.911561] [   T1370]  __kasan_kmalloc (kasan/common.c:412 kasan/common.c:429)
kern  :warn  : [  207.911868] [   T1370]  __kmalloc_cache_noprof (linux/kasan.h:267 slub.c:5680)
kern  :warn  : [  207.912178] [   T1370]  __hwmon_device_register (linux/slab.h:991 linux/slab.h:1312 hwmon/hwmon.c:1074)
kern  :warn  : [  207.912484] [   T1370] coretemp_cpu_online (hwmon/coretemp.c:714) coretemp
kern  :warn  : [  207.912790] [   T1370]  cpuhp_invoke_callback (cpu.c:194)
kern  :warn  : [  207.913090] [   T1370]  cpuhp_thread_fun (cpu.c:1109)
kern  :warn  : [  207.913381] [   T1370]  smpboot_thread_fn (smpboot.c:162)
kern  :warn  : [  207.913666] [   T1370]  kthread (kthread.c:436)
kern  :warn  : [  207.913943] [   T1370]  ret_from_fork (x86/kernel/process.c:158)
kern  :warn  : [  207.914211] [   T1370]  ret_from_fork_asm (x86/entry/entry_64.S:245)

kern  :err   : [  207.914725] [   T1370] Freed by task 1370:
kern  :warn  : [  207.914982] [   T1370]  kasan_save_stack (kasan/common.c:57)
kern  :warn  : [  207.915238] [   T1370]  kasan_save_track (kasan/common.c:79)
kern  :warn  : [  207.915491] [   T1370]  kasan_save_free_info (kasan/generic.c:599)
kern  :warn  : [  207.915745] [   T1370]  __kasan_slab_free (kasan/common.c:267 kasan/common.c:299)
kern  :warn  : [  207.915997] [   T1370]  kfree (linux/kasan.h:239 slub.c:2780 slub.c:6637 slub.c:6930)
kern  :warn  : [  207.916247] [   T1370]  device_release (base/core.c:2640)
kern  :warn  : [  207.916503] [   T1370]  kobject_cleanup (kobject.c:689)
kern  :warn  : [  207.916757] [   T1370]  hwmon_device_unregister (hwmon/hwmon.c:1288)
kern  :warn  : [  207.917013] [   T1370] coretemp_cpu_offline (hwmon/coretemp.c:784) coretemp
kern  :warn  : [  207.917272] [   T1370]  cpuhp_invoke_callback (cpu.c:194)
kern  :warn  : [  207.917533] [   T1370]  cpuhp_thread_fun (cpu.c:1109)
kern  :warn  : [  207.917791] [   T1370]  smpboot_thread_fn (smpboot.c:162)
kern  :warn  : [  207.918048] [   T1370]  kthread (kthread.c:436)
kern  :warn  : [  207.918302] [   T1370]  ret_from_fork (x86/kernel/process.c:158)
kern  :warn  : [  207.918554] [   T1370]  ret_from_fork_asm (x86/entry/entry_64.S:245)

kern  :err   : [  207.919039] [   T1370] The buggy address belongs to the object at ff1100222afc1800
                                          which belongs to the cache kmalloc-1k of size 1024
kern  :err   : [  207.919537] [   T1370] The buggy address is located 816 bytes inside of
                                          freed 1024-byte region [ff1100222afc1800, ff1100222afc1c00)

kern  :err   : [  207.920290] [   T1370] The buggy address belongs to the physical page:
kern  :warn  : [  207.920552] [   T1370] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x222afc0
kern  :warn  : [  207.920822] [   T1370] head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
kern  :warn  : [  207.921096] [   T1370] flags: 0x57ffffc0000040(head|node=1|zone=2|lastcpupid=0x1fffff)
kern  :warn  : [  207.921376] [   T1370] page_type: f5(slab)
kern  :warn  : [  207.921654] [   T1370] raw: 0057ffffc0000040 ff1100010c838dc0 dead000000000100 dead000000000122
kern  :warn  : [  207.921942] [   T1370] raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
kern  :warn  : [  207.922232] [   T1370] head: 0057ffffc0000040 ff1100010c838dc0 dead000000000100 dead000000000122
kern  :warn  : [  207.922527] [   T1370] head: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
kern  :warn  : [  207.922826] [   T1370] head: 0057ffffc0000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
kern  :warn  : [  207.923125] [   T1370] head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
kern  :warn  : [  207.923429] [   T1370] page dumped because: kasan: bad access detected

kern  :err   : [  207.924038] [   T1370] Memory state around the buggy address:
kern  :err   : [  207.924350] [   T1370]  ff1100222afc1a00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
kern  :err   : [  207.924672] [   T1370]  ff1100222afc1a80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
kern  :err   : [  207.924989] [   T1370] >ff1100222afc1b00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
kern  :err   : [  207.925304] [   T1370]                                      ^
kern  :err   : [  207.925618] [   T1370]  ff1100222afc1b80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
kern  :err   : [  207.925939] [   T1370]  ff1100222afc1c00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
kern  :err   : [  207.926266] [   T1370] ==================================================================
kern  :warn  : [  207.926664] [   T1370] Disabling lock debugging due to kernel taint
kern  :warn  : [  208.097777] [   T1372] CPU 223 has 40 vectors, 23 available. Cannot disable CPU
kern  :info  : [  208.123370] [   T1370] intel_rapl_common: Found RAPL domain package


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261225/20261225160117.6ef938ba-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


