Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106700;
	b=R32TRUVOBBj7s+hDtCSzRLaQzEloRj3+5czpCTgrm8hkWMvVCYTcFO1pE96c9F+CzNZ+
	 E+GlLHXpjPSU59Xin11z0+rgxQnTVJ0o3d7EAXTxOIt0NYWPd8BGROJdv3UIFDQNLuBBA
	 ORXY/WQ0rvGODbPtnZiGDsLFm7BNoj6TSPPDKzBr7+igBjO5v7Bf5pclyQbDjqX40QoQX
	 AtdYh4kngYZL8D0+NOm+iUfgejUE92ydjjw5NalLnMjM7h4d/KpPzXDiRimIh7NXVuqa/
	 S4+gVjmYn4cu9soNATrnBcUB6YaQIjvDfUq0/CSqaGphAg6ROHAAq5pDxZZsM7c3enA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=JoarlYf3VBrhKitR/dFbWjbVe2Tz6JFY0ksoQydGGBI=;
	b=AlOeayDo1bMJ8XmqZfhguKb3sEg3RJ37I9TenMEHgd6vf4OTz6EUCUPbSlM6Wq4uOP+8
	 U6UPtmUeH2gV0upTEk9cS2/cTcRI+Wm0FysKVqLB1rWJ9rXgXNUXx8ELeCOIEao4xPowm
	 iuvn+kVXqB45W6kFDupbUzAohqKVRN6jif2kM4ZiOVY49BueDs2APzXId4t6XRC1XbDnC
	 9htCm21UJFYdq94WNub/T3m6wdZwBdzyguJb/QtVbh0ibj8tDGprmg0ShKyX4vGokQNwD
	 Ny2DFZhDBQY6jfy2BRGzY4RRRpCE63fbd12YgzfFp1HtX2GKEjHPAzAOyIwUT9XV1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FvcQxhsp;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204EB606A31A
	for <oe-lkp@lists.linux.dev>; Tue,  1 Dec 2026 06:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FvcQxhsp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796106700; x=1827642700;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=JoarlYf3VBrhKitR/dFbWjbVe2Tz6JFY0ksoQydGGBI=;
  b=FvcQxhspQjBhC8WTm6b/yXhPzY6OrTZhu40URFFitM5fDk1s4a5Xb3Rn
   TL9TBGlqJK/1T3EyBMjFOh05H/P8m2zGfCBVOWu5Zl/LSpsOtdNmbcvXR
   U1u6SajmIu+dxl5xO/kO6Cpz9hBxSp9onTHpduF9cOQHKqvFB2e/f2JFU
   CAoydM+bK6lkT6Ds04zMFjBK0I8tIseCrwLgL0qZuV48a2qH7+YJLS+Rk
   3nCnhj6Hc+ciVtJvdF0U60peW1YoY1+C/9+qwvp9ycB0pH/N5oODHyy0P
   5j5IK4DttdteCqZhys3IYwHS5Oa2MfR/DI79tRho4SX0Cl6JROzGJhOat
   A==;
X-CSE-ConnectionGUID: DAe/Y0CoRreVFLURSyEqsA==
X-CSE-MsgGUID: kUXlVkD8SR+QiqwjvrSfqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4813205"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4813205"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:31:39 -0800
X-CSE-ConnectionGUID: MZkpJnvtQDmv4TWSDZDpew==
X-CSE-MsgGUID: KL2hIT+jSxKiz19s1IfNhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13527063"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:31:38 -0800
Date: Tue, 1 Dec 2026 14:31:33 +0800
From: kernel test robot <yi1.lai@intel.com>
To: linux+lkp@weissschuh.net
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, yi1.lai@intel.com
Subject: [thomas-weissschuh:b4/vdso-no-fallback] [getres]  155f207ae5:
 kselftests.mqueue.mq_perf_tests.fail
Message-ID: <202612010735.a195f2db-lkp@intel.com>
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

kernel test robot noticed "kselftests.mqueue.mq_perf_tests.fail" on:

commit: 155f207ae5d6213948865650a69aced3612f6132 ("getres: fallback") https://git.kernel.org/cgit/linux/kernel/git/thomas.weissschuh/linux.git b4/vdso-no-fallback

in testcase: kselftests
version: kselftests-x86_64-b6a9fa34ce41-1_20261124
with following parameters:

	group: mqueue


config: x86_64-rhel-9.4-kselftests
compiler: gcc-14
test machine: 16 threads Intel(R) Core(TM) i7-13620H (Raptor Lake) with 32G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612010735.a195f2db-lkp@intel.com


KERNEL SELFTESTS: linux_headers_dir is /usr/src/linux-headers-x86_64-rhel-9.4-kselftests-155f207ae5d6213948865650a69aced3612f6132
2026-11-30 15:53:27 sed -i s/default_timeout=45/default_timeout=300/ kselftest/runner.sh
fixup_test_group: fixup_mqueue /usr/src/perf_selftests-x86_64-rhel-9.4-kselftests-155f207ae5d6213948865650a69aced3612f6132/tools/testing/selftests
2026-11-30 15:53:27 make -j16 TARGETS=mqueue run_tests
  CC       mq_open_tests
  CC       mq_perf_tests
# timeout set to 1800
# selftests: mqueue: mq_open_tests
# Using Default queue path - /test1
#
# Initial system state:
# 	Using queue path:		/test1
# 	RLIMIT_MSGQUEUE(soft):		819200
# 	RLIMIT_MSGQUEUE(hard):		819200
# 	Maximum Message Size:		8192
# 	Maximum Queue Size:		10
# 	Default Message Size:		8192
# 	Default Queue Size:		10
#
# Adjusted system state for testing:
# 	RLIMIT_MSGQUEUE(soft):		819200
# 	RLIMIT_MSGQUEUE(hard):		819200
# 	Maximum Message Size:		8192
# 	Maximum Queue Size:		10
# 	Default Message Size:		8192
# 	Default Queue Size:		10
#
#
# Test series 1, behavior when no attr struct passed to mq_open:
# Kernel supports setting defaults separately from maximums:		PASS
# Given sane values, mq_open without an attr struct succeeds:		PASS
# Kernel properly honors default setting knobs:				PASS
# Kernel properly limits default values to lesser of default/max:		PASS
# Kernel properly fails to create queue when defaults would
# exceed rlimit:								PASS
#
#
# Test series 2, behavior when attr struct is passed to mq_open:
# Queue open in excess of rlimit max when euid = 0 failed:		PASS
# Queue open with mq_maxmsg > limit when euid = 0 succeeded:		PASS
# Queue open with mq_msgsize > limit when euid = 0 succeeded:		PASS
# Queue open with total size > 2GB when euid = 0 failed:			PASS
# Queue open in excess of rlimit max when euid = 99 failed:		PASS
# Queue open with mq_maxmsg > limit when euid = 99 failed:		PASS
# Queue open with mq_msgsize > limit when euid = 99 failed:		PASS
# Queue open with total size > 2GB when euid = 99 failed:			PASS
ok 1 selftests: mqueue: mq_open_tests
# timeout set to 1800
# selftests: mqueue: mq_perf_tests
#
# Initial system state:
# 	Using queue path:			/mq_perf_tests
# 	RLIMIT_MSGQUEUE(soft):			819200
# 	RLIMIT_MSGQUEUE(hard):			819200
# 	Maximum Message Size:			8192
# 	Maximum Queue Size:			10
# 	Nice value:				0
#
# Adjusted system state for testing:
# 	RLIMIT_MSGQUEUE(soft):			(unlimited)
# 	RLIMIT_MSGQUEUE(hard):			(unlimited)
# 	Maximum Message Size:			16777216
# 	Maximum Queue Size:			65530
# 	Nice value:				-20
# 	Continuous mode:			(disabled)
# 	CPUs to pin:				15
# 
# 	Queue /mq_perf_tests created:
# 		mq_flags:			O_NONBLOCK
# 		mq_maxmsg:			65530
# 		mq_msgsize:			16
# 		mq_curmsgs:			0
# 
# 	Started mqueue performance test thread on CPU 15
not ok 2 selftests: mqueue: mq_perf_tests # exit=1 # Totals: pass:1 fail:1 xfail:0 xpass:0 skip:0 error:0


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261201/202612010735.a195f2db-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

