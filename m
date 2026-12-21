Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818795;
	b=OeN/pJNlv8l/PYfKEEwfGjoUeldhnjOaSZkOVY6v4hO8kYWgExAt1MysLVdHfi8g40KZ
	 3X7WLLAgYzaJsvcK5mUdSZnOAzbqUeMU2XoFJ3tWihpPlEbn3AAkXF1seWMtbg9n24NPO
	 LRKgZnVq1XsUkFvVUycrTHMOlScw0Lg9wNr/mskLvxsTvrVunVpI1JE0g/GV26jUXBe6J
	 Jqsx9nvUyEr8/R5HkkU1kPOvsUSbI44AGCRmLKrfC9MJ0wZXiewy3oOmsOWJnQvKflMtz
	 sZ8IoeTebOF45VMd2uqFALBmR5+OOwaV3SWMGndNYbgb8UR1PSSEWJpuxh2SyZnlb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818795;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=y94wGuhrMAZSFWYrpoyyguC+KrIucuF+85b2UMUOLdY=;
	b=CgpP1fKLkW+uxNgsc7FtfRiURwyPLXbamhuLoi7E4GerMQcD3Er+/oC1eFZhdkJNMTg2
	 VpkaPFtWD71sk1PICD71kmPLw8TukXsgeSo5NCtY7di/lToCUkjIZBeHAcSKHGtf+U4GW
	 MBUooaJ2H+etdnLZX9PVYbe41Ggud4RJZOEHZtioVVBm/ThRADP7sWrGVMBj+lmEgCYPN
	 K5fV7qor03pNxG/2+do1ShVGIMyOYICU7spW7tLB5c3bdOT73NGAZ6pGeoe6W3n6KBTI8
	 e8WsCxbpbCO7GOOfOKpwXlhblIhzHka6JXDxV1ViCk8k/zgRB3kxstRXDq+q25LFejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ieadPB64;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BDF606A31A
	for <oe-lkp@lists.linux.dev>; Mon, 21 Dec 2026 02:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ieadPB64
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797818795; x=1829354795;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=y94wGuhrMAZSFWYrpoyyguC+KrIucuF+85b2UMUOLdY=;
  b=ieadPB64PGR+VDZkaPK0LMvYpVGA6EdonqKMjD9Dfl+1KF0FivnoaHoR
   nW8WgHgTCTG5hZpUtUiq6KR5yVOlvUZxM2t8lwlBiYQ66s5InGok1FOf0
   724nZtKom2sN7YWo/r+6D488Hr/xZQI/I1XRaxxEDXpRVaRCXtFwOP+Ej
   lm5+R7CLAdw2wU0dBZv14glGpRgpK7PVQCAV9nC7RpVGf+qsEgoKb5raW
   0Gkk8rWE/kcDu+qLA7+qOsnkC7EkVaiaNXNJ1qoMi+yjNiooeclcP8FK0
   FE7+zgvVnDW5PhCXRLZf9PgfEyb6eoYDZ+R4c/4nK/34a2hwZvtsPzeCs
   A==;
X-CSE-ConnectionGUID: 5r1KVwUQRUKj57o800MyuA==
X-CSE-MsgGUID: WES872gVTVaovpQIlISfVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6913342"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6913342"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:06:35 -0800
X-CSE-ConnectionGUID: 8GsFdmKgRtquxAARZTJaaA==
X-CSE-MsgGUID: qvEn5kIoTw2iRhaqPjSBNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="20240877"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:06:32 -0800
Date: Mon, 21 Dec 2026 10:06:29 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Christian Brauner <brauner@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com,
	Christian Brauner <christianvanbrauner@gmail.com>,
	yi1.lai@intel.com
Subject: [brauner-github:work.readdir.kbuf.eofpos] [readdir]  e446049ca3:
 aim9.dir_rtns_1.ops_per_sec 20.2% improvement
Message-ID: <20261221022656.120d7406-lkp@intel.com>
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

kernel test robot noticed a 20.2% improvement of aim9.dir_rtns_1.ops_per_sec on:

commit: e446049ca3b74e7f60d0af2a54ef6450385380b3 ("readdir: use a kernel buffer for getdents64 callbacks") https://github.com/brauner/linux.git work.readdir.kbuf.eofpos

testcase: aim9
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 288 threads 2 sockets Intel(R) Xeon(R) 6780E  CPU @ 2.2GHz (Sierra Forest) with 1024G memory
parameters:

	testtime: 300s
	test: dir_rtns_1
	cpufreq_governor: performance


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261221/20261221022656.120d7406-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/lkp-srf-2sp5/dir_rtns_1/aim9/300s

commit: 
  537980b1ed ("proc: don't end /proc before the pids")
  e446049ca3 ("readdir: use a kernel buffer for getdents64 callbacks")

537980b1edb2517d e446049ca3b74e7f60d0af2a54e
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
  12868445           +20.2%   15471511        aim9.dir_rtns_1.ops_per_sec
    240.93            -5.9%     226.66        aim9.time.system_time
     58.08 ±  2%     +24.6%      72.36        aim9.time.user_time


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


