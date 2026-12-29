Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514014;
	b=Qsi27W+BDPGhtA8SkW6edjT/X5qje2iyMYFhnSlWdkRkNVRZnPm4yks9s3T5wrqpZDUv
	 AhgnZ96KWLDUPkDcBFRZTCXQeKD4HFCyPMo260fO/PBYxayTqE0DS2SfgueQU+WteG8LY
	 xhqOH07UFp/eoagMAv+Cx9kA4qTvLY1MHowrU8kbSpeo5pUhArUY7H/mqEV3s9nazIhg5
	 3azXXc/ZkrMwgwtoDqOs8k74lgD0f6w3OQBliZqZs5J4qKXoCozR9eSjGxPCR3DG93q7s
	 BmOIMvR/w+LZrEBIRt1WIM3oxMdIzEB62kqSLs+YgvUf9Hr4GTczqqZRVtmdut/GOeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gel9Mi6Yr+EWFz6UaHzl/B1pAU80sQeggRVbhdkwD7g=;
	b=3vclAQBpCbFoVwNCPOCj8rSrT5ryqY6YSzB2IPXAUTv843aghmsqo2FsYk6PAfbRxil+
	 mCvCZsNVJD/GO00SuV8HaV/9L+d3DfdlwknjKYwAhBDjhIsNRXJoBMpLB7VM8CeOhHtWC
	 aZL9OTogvc4JBK50J6Kg9B9cuSDkRPspPVRTXf5oAmCrPFkHfb1bVPexaF8Po7ShRfeu3
	 GPDniVD7RYNMeHihPRu9VGQbRteNH3sjvrp3si0Vb0FrV7uo/BxH8ymHAXWYHQKfvJN3P
	 DvBSiHm8rjcl7PLepTQTDvg0Y1eR/mpZIRorwC3x6DkOjiG1s8oY2TC8qXEl6992wQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WDtys49r;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6464606A335
	for <oe-lkp@lists.linux.dev>; Tue, 29 Dec 2026 03:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6464606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WDtys49r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798514014; x=1830050014;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=5CQbI/AurGMnTf1m1THgM6riAqWsIaWvob9ilquwWQI=;
  b=WDtys49rTeSy28BhO8acGdYCg+K1amfDd5mKkiXXU17r53N7s+iK4Baw
   v5OteIeVNOb99ldFiHq4aCJ/7fG80mwz71uSFuJJaJSNe7T43S/rinDU9
   s27A4DDixUyhgPE5gNfhb0wDq9f9fRuq5PRgL6FBEh4keg3aE+4h5Cl71
   O3jHv0lFSUlst8U2pX6orD9mNXUeZyQapuSRuoLLjjIF1w41QeqAqigHp
   YMChQoGfGWfRJKtLS7tixmdBckE9tidzZNoM07Z2SlwJDa+OuZBr3Mo53
   MaZW3KgTr/K8wzD7Cqklk6TQIFaPvD+Cq5g8GNAX5NJRVMEOnk8gtJxnw
   A==;
X-CSE-ConnectionGUID: VWOku0dPQmyn1q8wdxlW3A==
X-CSE-MsgGUID: x9olkqQOSx2WXON3v+E+GQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="364846"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="364846"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:13:34 -0800
X-CSE-ConnectionGUID: R8x1GHSrSIq78B6xVOrxLQ==
X-CSE-MsgGUID: mpTLasriQXmqUjk0CZeCog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="11948588"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:13:30 -0800
Date: Tue, 29 Dec 2026 11:13:26 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	peterz@infradead.org, mingo@redhat.com, will@kernel.org,
	boqun@kernel.org, longman@redhat.com, rostedt@goodmis.org,
	mhiramat@kernel.org, mark.rutland@arm.com,
	mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>, yi1.lai@intel.com
Subject: Re: [PATCH] locking: yield optimistic spinning to sleep when local
 rq is congested
Message-ID: <20261229105110.72975dfb-lkp@intel.com>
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
In-Reply-To: <20261224114744.51171-1-laoar.shao@gmail.com>


Hello,

kernel test robot noticed a 19.5% regression of hackbench.throughput on:


commit: cf25615694877a94b658fbeeca4c644e56ee985e ("[PATCH] locking: yield optimistic spinning to sleep when local rq is congested")
url: https://github.com/intel-lab-lkp/linux/commits/Yafang-Shao/locking-yield-optimistic-spinning-to-sleep-when-local-rq-is-congested/20261224-194744
base: https://git.kernel.org/cgit/linux/kernel/git/tip/tip.git 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
patch link: https://lore.kernel.org/all/20261224114744.51171-1-laoar.shao@gmail.com/
patch subject: [PATCH] locking: yield optimistic spinning to sleep when local rq is congested

testcase: hackbench
config: x86_64-rhel-9.9
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 256G memory
parameters:

	nr_threads: 50%
	iterations: 4
	mode: process
	ipc: pipe
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261229105110.72975dfb-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261229/20261229105110.72975dfb-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/ipc/iterations/kconfig/mode/nr_threads/rootfs/tbox_group/testcase:
  gcc-14/performance/pipe/4/x86_64-rhel-9.9/process/50%/debian-13-x86_64-20250902.cgz/lkp-spr-r02/hackbench

commit: 
  98b4d9a1ea ("dyndbg: Batch classmap param bit-changes")
  cf25615694 ("[PATCH] locking: yield optimistic spinning to sleep when local rq is congested")

98b4d9a1ea9e39be cf25615694877a94b658fbeeca4
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
   2114329           -19.5%    1702654        hackbench.throughput
   2009404           -20.7%    1593085        hackbench.throughput_avg
   2114329           -19.5%    1702654        hackbench.throughput_best
   1824377           -21.8%    1426936        hackbench.throughput_worst
     53.68           +25.4%      67.34        hackbench.time.elapsed_time
     53.68           +25.4%      67.34        hackbench.time.elapsed_time.max
 2.035e+08           +50.9%  3.071e+08        hackbench.time.involuntary_context_switches
     20783            +3.0%      21413        hackbench.time.percent_of_cpu_this_job_got
     10026           +31.1%      13142        hackbench.time.system_time
      1132           +12.8%       1277        hackbench.time.user_time
 7.212e+08           +56.7%   1.13e+09        hackbench.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

