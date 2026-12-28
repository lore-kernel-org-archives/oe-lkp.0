Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420783;
	b=xy0ZccwdYFvDsdNdXTqeYo5Sspm4txMoOZ2K9DlVxDmhBskqeLWoCCJv6MoRuVieFtvP
	 DmXEJRY1Mm8lEQ7B00DrwcFCx1ZyOn6TT5LHELNFK76ijQ5jwDTbHAl4Gr4g6ZhBgC8M3
	 /ThAwJHmSROv4SyAaRWem2Xwcp3tSC2QCqdJcxk2OKqFvcXSKb/B8WPeKka0XewUwndE0
	 5S+Z3JnR/hK0VgfqvEPq3BV9NVm4lupwHejeh/KGUuV8xzm0iIC2LM86N54C59PDSCsMG
	 hdZcIUdYkjjhQXRXKpzyCM9IrlZ2C8IFT1wR+g/TslmZ/M/gOkqcCJhcfqQqWcOTcxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=+xV2hdUCdkqjLyUYjb+RwC6phrPj0skP19Xm8Hllesc=;
	b=ojQW0BPUjxjyWXHHkYELc3dVl8PxQO7TO6OTb88OcemGvZ2kBkXKZ0PZYCjZBu51gZtY
	 42cdF66FZS3gzAL3tqHrr1pP68C1fPO/w0Utn+S1jHrdOGe1xl2pPrqfHrnmnD8SIsLVr
	 hvtzZp4bpyK9u9saySEbHApkRlxvSQOBfMbm3K5y/AiR393SV34/xr8fCTKoP6aOLS5lU
	 ZMyIG+iCl97aygepL+wuxXQU/p2xnvtI3cnx60qEZ5hjN4Yni+llJ4ENXzrjvHZoziT36
	 0b7DjfdLdqNQo3e7bzq6LJbpqpi/GgoiwSXsEZWY/r6CkT3vmShGWr3dYAes2aiUIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PAGxVTWy;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32CC606A31F
	for <oe-lkp@lists.linux.dev>; Mon, 28 Dec 2026 01:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PAGxVTWy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798420782; x=1829956782;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=+xV2hdUCdkqjLyUYjb+RwC6phrPj0skP19Xm8Hllesc=;
  b=PAGxVTWy/dinX+lxjXxI7d0RlMxJjmbrOnlHC0S0qfC3Koly0GmAYAee
   vyh83gcNYgxC6mnxPvTSgt38Ze3wofT4Gvn2zlqsGmtqLe3oAUiCPFHoi
   iERp1kqnoQ6UMecpcdnpF9q89kVPSNBQUFczkLmGmutxAG3ftf/ONOm5J
   XplVsxfONnMKqjTEHZVebsVI1MnC1X0u0+Iu4FLHEhK2F39KeWfqWSxdz
   NJkZr2Vq/Z3WqnbGi7/TecKoi8isCcm7QzJ5nRfJMuehqy/xrBOlwMMAR
   aDW60SXY8j3bMvUytUtYh59/sZeLEWMkuDR31qykWe1OFEUJBYnFEGdzG
   Q==;
X-CSE-ConnectionGUID: zc7Q0J9FTMy6GFdNK9YeJw==
X-CSE-MsgGUID: ih1GXx0+QBmMrmAI09SDqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7294297"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7294297"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:19:41 -0800
X-CSE-ConnectionGUID: 7MRIlnPhTYCViHxCrUqRbQ==
X-CSE-MsgGUID: 9UMcV3aySNapOuEzcTCpCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="22060163"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:19:39 -0800
Date: Mon, 28 Dec 2026 09:19:35 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Qais Yousef <qyousef@layalina.io>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	aubrey.li@linux.intel.com, yu.c.chen@intel.com, yi1.lai@intel.com
Subject: [qais-yousef:schedqos] [sched/fair]  a71ab5532b:
 aim9.exec_test.ops_per_sec 6.9% regression
Message-ID: <20261228021026.1528529f-lkp@intel.com>
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hello,

kernel test robot noticed a 6.9% regression of aim9.exec_test.ops_per_sec on:


commit: a71ab5532bba6ebfaa333ef0b9b84c70dcb8a788 ("sched/fair: Don't mess with util_avg post init") https://github.com/qais-yousef/linux schedqos

testcase: aim9
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 256 threads 2 sockets INTEL(R) XEON(R) PLATINUM 8592+ (Emerald Rapids) with 128G memory
parameters:

	testtime: 300s
	test: exec_test
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261228021026.1528529f-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261228/20261228021026.1528529f-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/lkp-emr-2sp3/exec_test/aim9/300s

commit: 
  24811a6e6b ("sched/fair: Disable util_est when rampup_multiplier is 0")
  a71ab5532b ("sched/fair: Don't mess with util_avg post init")

24811a6e6b7a80eb a71ab5532bba6ebfaa333ef0b9b
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
      2126            -6.9%       1980        aim9.exec_test.ops_per_sec
     26146 ±  2%     -12.0%      22998        aim9.time.involuntary_context_switches
  60281426            -6.1%   56631063        aim9.time.minor_page_faults
   1247322            -6.8%    1162435        aim9.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

