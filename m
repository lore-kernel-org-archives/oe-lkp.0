Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698315;
	b=HzGt9angSWnj/4yfIDKG1XTX8s2HkWL1NhHxnHT9lgllEEETiCRp3AgRrpvUgIblrWle
	 cPZfmQt6/RJ0U1ReEzgjUBb+s/ZvWYrPvxatUtSSaLIKiPEO0XxxJPPjZXPfKxn6Q/4Zk
	 fbBbPMzvQa6sxj9l8ErZzteIAtDR4p6/f4X3wy4EWPu2QQTP+fEyaK4GPQi+XE+p+upCA
	 1xrR3EJvzHjrHpek5rWtqIrRbDqSVfCOC4G5ibYmgHgg4rvcHShULOOr1L4NFEjOX5hTR
	 JWafv+PlgPVa0lEJ0FFnN1XontmUBhiPqQBIEjym9/4LARJ3iRqTbA375D/OG18/SyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698315;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=3DvyRZuk+iCkHdvJvPucnyp/LmPN/P8Hojx4hwJ7WAQ=;
	b=NVKWdUE1OZUrHfvCTHt6EhPGheieyjZ6wYWRnpcrwYW/BmdMeJptqPyFK2fcj7zf+uKM
	 dM3wnga9y7F8Z858rIyw7zaGocTSEsyG37qv8TUalJ8FjTpf4YqCRqtc4EqCLdTlD77pV
	 A0M8oB+lwBnZEhkp38hJAbuqKMtvG/FOMrBzgqkOQWUwaf5ZsEHT+y6fdRA9U3ohjfz2d
	 beN1f0mBSZsddhHjMpYs+P2+TF3E/AXadiR34LWu+iBrsaNoNOGUF11Ty1S1No8x7ua9b
	 rI9KPUpswxTeDSF/BiL7SgwYJiSl+SyF+YRf7jn+vGtT1oZ5K35W8DsFT4yExtc84Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdK0azni;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5A0606A31D
	for <oe-lkp@lists.linux.dev>; Tue,  8 Dec 2026 02:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdK0azni
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796698315; x=1828234315;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=HEYqzP9NbQbbsUzMqDnHxWwMwEnUxyWz+jZ5ZxcAUsM=;
  b=LdK0azni6UKCrU+YEbbCg0RaHsRH+VGt4G1h+zjrKLLORrxlfxR9drCf
   Gk2SLW6SJYfwhdaJxsGg5+2OXLBY5kIauNnw0UbmnJrb1puqBgbKzHO/d
   fJijKUFfu4Tcz3E5iAW+rvByX/rqfESPu1q0VjK69FrH5uTro8QV1BLx3
   Tu11hJDfyiJJe/pPPqPNVzGC4cXDFJie02RGZray7jOIUfjoGwKOkKp3v
   kPWfQq1ZI2EIRit2lXK81UODpw8wb+UKT3k+iLisMKGvu+BQHfG4t0pNV
   eLaSNMxStzBqF/z5k9ciYEXTImFafD+HFI4fenUYzvZDlql/BoOcYrKxK
   Q==;
X-CSE-ConnectionGUID: EEbKuuMERE6DiFz9cdHq4Q==
X-CSE-MsgGUID: XO22OEjtTY6GkjfAKoETiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="57950"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="57950"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:51:55 -0800
X-CSE-ConnectionGUID: Wiy3ZeqIQrWdDUghe2eIDw==
X-CSE-MsgGUID: a4P7qpcyStSsXVX5NqncjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14987154"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:51:52 -0800
Date: Tue, 8 Dec 2026 10:51:49 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	linux-kernel@vger.kernel.org, yi1.lai@intel.com
Subject: [linux-next:master] [smpboot]  28d0d40c57:
 stress-ng.sigtrap.ops_per_sec 4.5% regression
Message-ID: <202612081050.67fcc894-lkp@intel.com>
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

kernel test robot noticed a 4.5% regression of stress-ng.sigtrap.ops_per_sec on:


commit: 28d0d40c57d1907dd7ca476fe21ce6adf382897b ("smpboot: Allow restricting per-CPU threads to a CPU mask") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 256G memory
parameters:

	nr_threads: 100%
	testtime: 60s
	test: sigtrap
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612081050.67fcc894-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->

The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261208/202612081050.67fcc894-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-spr-r02/sigtrap/stress-ng/60s

commit: 
  3fbf8c2407 ("powercap: Hold control_type->lock when removing a zone ID")
  28d0d40c57 ("smpboot: Allow restricting per-CPU threads to a CPU mask")

3fbf8c2407de1233 28d0d40c57d1907dd7ca476fe21
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
     30054            +5.2%      31611        stress-ng.sigtrap.nanosecs_to_handle_SIGTRAP
 4.359e+08            -4.5%  4.162e+08        stress-ng.sigtrap.ops
   7281952            -4.5%    6952418        stress-ng.sigtrap.ops_per_sec
    202.86            -9.5%     183.62        stress-ng.time.user_time


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

