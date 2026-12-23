Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992447;
	b=eR8uYnEh+Pdca/RbaMcUwABESqXJtKBYIn1cGpur8FS5vJMW8A8aAYw35hGay/2gc1Rn
	 +TLiyylnrRcn0U/NsomiJ7uExS9g7HT0Lg+FN+N/nldhmppII7ISFMidbUxgDC5RVHpW7
	 QStMliPC5obNn5sxpzZFK9deZ2h6/Cf18zv9ilZKp1vRyuYgXEK04oHCPxdfuNlThhcjz
	 EB3jWCpl9D1W+1+Rke22FSaJv39R/szgdEvdEA/QnRMe3hOT5fgasuuKCmMXiJKqQKynU
	 49qOpNOA72bA2QnIYKTvPCma2kXtMLS81R097LsKTCGCpRn/5hXPyTRPV/1XJmqkIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=5XBp2iHCPtnbDfPF4Y2nJKuYmFwQ3YBikbHMpLiTRiY=;
	b=v4rc+DrXUj6YM6R0SmtaeiSX/lQbUQ3/yrw4EGlikbnFhuKZB0viFXBPTSK3kStozjrX
	 WiLfEpTiLi4hfXEF3UJ6YtSJ9hkuNdPvpGpYuqEkT+/PFtLTjjWOIMTljcSaNj9WDaiTB
	 zgTAI0zTrHnDXIPG30lhtgEM0T8xGuFHPXm6XxcH2qnHyaPP4+5v/LQ5MLSDgazCQfMgk
	 9nQSH+0qA7jA1BSeigaZQn0mH7+H3IjA4O+SuV9Dq8MaA3HYS8nks/36ooa2xZ7N/ZK2E
	 Jbc4QeDpurMw7amzx2YBilXRh2REGBrlfARfGG3+8kQpc5vYgVplg2R/vcogCef7MwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BmPeMvyO;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5172606A333
	for <oe-lkp@lists.linux.dev>; Wed, 23 Dec 2026 02:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5172606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BmPeMvyO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797992447; x=1829528447;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5XBp2iHCPtnbDfPF4Y2nJKuYmFwQ3YBikbHMpLiTRiY=;
  b=BmPeMvyOdiiUZcpPBt8iU/g+Em0Zt5iMTU1n4Jq5OUD2a6vPyv37L1mf
   tXZQRUxqSBUoYtiUN1PGqzLTZSwgbPDTCc7rS4FJIunnRBYLNkX783GrA
   MoTHzuW2Om3jGIcQU9gMSy2KkkUrC2Uj/XwvDV7vpmKQcC0YUvSmboPQW
   ygXpo8xqbMJeI/ZsqqsSMMMf7pq0Ho5EthsmT2VBRUiqeeYRYXXVR56Uf
   Ga3RaEhdC1iNm4Y+HJO5FAloJki6lUWMnfZ1hfyFA5YCMHAIJdGn+o4g5
   gOw+Sd1YZq+Mp7Zmj3o6vMBXddqB5HmFwSc8FjI/cZkFpojEZMt7lRs4a
   w==;
X-CSE-ConnectionGUID: YVs5yj+jS7aVuipI89MghA==
X-CSE-MsgGUID: Wo/YEL88Tg+/MwPMzuwdVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7079192"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7079192"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:20:46 -0800
X-CSE-ConnectionGUID: Go7bBxryRQKDmunRGz0v+Q==
X-CSE-MsgGUID: BExThaQnSEa7P1jbD0plWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="10759842"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:20:43 -0800
Date: Wed, 23 Dec 2026 10:20:39 +0800
From: kernel test robot <yi1.lai@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Simona Vetter <simona@ffwll.ch>, Chris Mason <mason@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org,
	yi1.lai@intel.com, Mastan Katragadda <mastanx.katragadda@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Chris Wilson <chris@chris-wilson.co.uk>,
	Tvrtko Ursulin <tvrtko.ursulin@intel.com>
Subject: [linus:master] [mm]  8ef1926aa7: igt/gem_mmap_offset
 assertion_failure
Message-ID: <20261223100244.ef5dbc00-lkp@intel.com>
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

kernel test robot noticed "assertion_failure" on:

commit: 8ef1926aa7735ab22291ff1b5cc379e7b50b1db6 ("mm: check permissions and bounds for vm_ops->access") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

[test failed on linux-next/master 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

in testcase: igt (https://gitlab.freedesktop.org/drm/igt-gpu-tools.git)
version: igt-x86_64-5f58939ec-1_20261220 with following parameters:

	group: gem_mmap_offset

config: x86_64-rhel-9.4-func
compiler: gcc-14
test machine: 4 threads Intel(R) Core(TM) i5-6500 CPU @ 3.20GHz (Skylake) with 32G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261223100244.ef5dbc00-lkp@intel.com


[  206.989446][ T1852] [IGT] gem_mmap_offset: finished dynamic subtest smem0, SUCCESS
[  206.989666][ T1852] [IGT] gem_mmap_offset: finished subtest mmap-unmap, SUCCESS
[  206.990412][  T276] Dynamic subtest smem0: SUCCESS (86.869s)
[  206.990423][  T276]
[  206.990628][ T1852] [IGT] gem_mmap_offset: exiting, ret=0
[  206.991171][  T276] Subtest mmap-unmap: SUCCESS (86.870s)
[  206.991179][  T276]
[  207.167910][  T276] 2026-12-22 13:38:03 build/tests/gem_mmap_offset --run-subtest oob-read
[  207.167923][  T276]
[  207.201940][ T2990] [IGT] gem_mmap_offset: executing
[  207.203214][ T2990] [IGT] gem_mmap_offset: starting subtest oob-read
[  207.203658][  T276] IGT-Version: 2.7-g5f58939ec (x86_64) (Linux: 7.4.0-rc4+ x86_64)
[  207.203668][  T276]
[  207.204590][  T276] Using IGT_SRANDOM=1797946683 for randomisation
[  207.204598][  T276]
[  207.205169][  T276] Opened device: /dev/dri/card0
[  207.205176][  T276]
[  207.205685][  T276] Starting subtest: oob-read
[  207.205692][  T276]
[  207.208684][  T276]
[204.323522] (gem_mmap_offset:2990) CRITICAL: Test assertion failure function test_oob_read, file ../tests/intel/gem_mmap_offset.c:502:
[  207.208695][  T276]
[  207.211381][  T276]
[204.323528] (gem_mmap_offset:2990) CRITICAL: Failed assertion: ret == -1 && errno == EIO
[  207.211392][  T276]
[  207.211646][  T276] Stack trace:
[  207.211653][  T276]
[  207.213267][  T276]   #0 [__igt_fail_assert+0x100]
[  207.213276][  T276]
[  207.215987][  T276]   #1 ../tests/intel/gem_mmap_offset.c:79 __igt_unique____real_main1148()
[  207.215996][  T276]
[  207.217552][  T276]   #2 ../tests/intel/gem_mmap_offset.c:1148 main()
[  207.217561][  T276]
[  207.270181][  T276]   #3 ../sysdeps/nptl/libc_start_call_main.h:74 __libc_start_call_main()
[  207.270193][  T276]
[  207.272322][ T2990] [IGT] gem_mmap_offset: finished subtest oob-read, FAIL
[  207.272340][  T276]   #4 ../csu/libc-start.c:128 __libc_start_main@@GLIBC_2.34()
[  207.272597][ T2990] [IGT] gem_mmap_offset: exiting, ret=98
[  207.273100][  T276]
[  207.273476][  T276]   #5 [_start+0x21]
[  207.273484][  T276]
[  207.274233][  T276] Subtest oob-read failed.
[  207.274265][  T276]
[  207.274574][  T276] **** DEBUG ****
[  207.274581][  T276]
[  207.279263][  T276]
[204.323463] (gem_mmap_offset:2990) DEBUG: Test requirement passed: memfd != -1
[  207.279273][  T276]
[  207.282224][  T276]
[204.323522] (gem_mmap_offset:2990) CRITICAL: Test assertion failure function test_oob_read, file ../tests/intel/gem_mmap_offset.c:502:
[  207.282234][  T276]
[  207.284097][  T276]
[204.323528] (gem_mmap_offset:2990) CRITICAL: Failed assertion: ret == -1 && errno == EIO
[  207.284106][  T276]
[  207.285932][  T276]
[204.324604] (gem_mmap_offset:2990) igt_core-INFO: Stack trace:
[  207.285940][  T276]
[  207.287569][  T276]
[204.327102] (gem_mmap_offset:2990) igt_core-INFO:   #0 [__igt_fail_assert+0x100]
[  207.287578][  T276]
[  207.290127][  T276]
[204.327905] (gem_mmap_offset:2990) igt_core-INFO:   #1 ../tests/intel/gem_mmap_offset.c:79 __igt_unique____real_main1148()
[  207.290135][  T276]
[  207.292171][  T276]
[204.327980] (gem_mmap_offset:2990) igt_core-INFO:   #2 ../tests/intel/gem_mmap_offset.c:1148 main()
[  207.292178][  T276]
[  207.294729][  T276]
[204.388638] (gem_mmap_offset:2990) igt_core-INFO:   #3 ../sysdeps/nptl/libc_start_call_main.h:74 __libc_start_call_main()
[  207.294745][  T276]
[  207.297285][  T276]
[204.388879] (gem_mmap_offset:2990) igt_core-INFO:   #4 ../csu/libc-start.c:128 __libc_start_main@@GLIBC_2.34()
[  207.297294][  T276]
[  207.298680][  T276]
[204.389268] (gem_mmap_offset:2990) igt_core-INFO:   #5 [_start+0x21]
[  207.298688][  T276]
[  207.299085][  T276] ****  END  ****


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261223/20261223100244.ef5dbc00-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

