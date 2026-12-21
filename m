Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818594;
	b=tk4Ei4BqepuzePu5n7SOPgMDW1q3PyISil9Jl1c87NBj7JUhtHJxU07BbfRjxZT2V/CO
	 EgdACePxqC8n3O8sZrEOuDo0gewfYCvnAmoA5UxzZD3EL1RXF5GG0nf/yvXXBT+mlT1Wa
	 pQh0FsmeoCwzeCRcFSmJHj0QJ0EbjNZTzQIXKpeX+UGKtgPHMNUd+lzz2MDIHHj2Qp8Aq
	 rduQ9+oEwl1b8ii5OcJj32HuiT3l99A6m6gUOm5NV1m6CznM3A0Wnkw4imUlJCDUQ3P62
	 MVmv/7MA1NyPHB6heSkEO5etYrKQcrus6o1rXjVOm8gZhT8MS5o2rO1YBidppSlbdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818594;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=GxTldNv0cq1wqODJugqc+1GIMgLAU5qKmrIY1xgLJtU=;
	b=ze08Fvp9eAJfshMHBduNDBybsMftLXVWVG+JuVojwPhbUZwNYbG3OieCZYAKKC/7GKul
	 y75tttM3w0zoUUjITcuz1xnLvyNdc9TFHq5GUsQeLRZ9bCY7eWq2xawf3pcZzcqGh/Z4U
	 cWSmX8aX+Q35i8F8dw/LmnM00j/Wk2GPiL/+7Qv0pediqP9O5CRdpAyFQ1UKfboFYwopp
	 eoTUgN/mx744aBx9DRL4dYYOdsjYqTtiTJmnb6b9V/RZMwGkIVrbzCTNmgk15SKG6sxjy
	 A/piZYhbo9EW07i2i/O945NqeGkTeHzErVMNamQ3IVLwgr25VLfdTz+j25SKaR1N1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X631xT3r;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D34606A332
	for <oe-lkp@lists.linux.dev>; Mon, 21 Dec 2026 02:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D34606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X631xT3r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797818593; x=1829354593;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=GxTldNv0cq1wqODJugqc+1GIMgLAU5qKmrIY1xgLJtU=;
  b=X631xT3rPmshnwMxzrJaLxW622NHW+n3c4/0o48XHWq70rvsrlONZOFA
   Rw1HT6tcrhoRRiAwToOd4+AlSCIGk6z1enyh+G7HfkF8nprG4bZ1shzjQ
   LOyTHb/JOTFpzcZhZs8TIwQXojFNpXiNcHE9Sv1ezspFCGqubWg8JdkWF
   Qw/lxw597Id+uRV/HCK0U7md2kaUDeLByuamu4HYVlLl8lPbBzikvdUx+
   JHw2Ug66Dla3ldvbKNodyp104fc1ohFSAvFNtovQwHkF1NiUVI6n5Zswa
   agh8LdSpEUrhDlBxmkMBOTEW644eHFaeAZd3ZJROTou+SA4Xo+yNLEafz
   A==;
X-CSE-ConnectionGUID: 8v5ti9BOQzCXiPrWEJS0uQ==
X-CSE-MsgGUID: KSgPgKBPSpKry8IYUA4vyg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6908698"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6908698"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:03:13 -0800
X-CSE-ConnectionGUID: uaCttoyDTxOrxx4qml/ubA==
X-CSE-MsgGUID: 2DeNVn/wTkKhkrlbtmqXlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18714885"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:03:11 -0800
Date: Mon, 21 Dec 2026 10:03:07 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	x86@kernel.org, Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Waiman Long <longman@redhat.com>, yi1.lai@intel.com
Subject: [tip:locking/core] [locking/rwsem]  366f9b2ba4:
 blogbench.write_score 64.4% regression
Message-ID: <20261221022519.4f9f574-lkp@intel.com>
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

kernel test robot noticed a 64.4% regression of blogbench.write_score on:

commit: 366f9b2ba4bc7087c302c50b39f994962b759ccb ("locking/rwsem: Don't let readers retain the lock past a queued writer") https://git.kernel.org/cgit/linux/kernel/git/tip/tip.git locking/core

testcase: blogbench
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 72 threads 1 sockets INTEL(R) XEON(R) 6553P-B (Granite Rapids) with 32G memory
parameters:

	disk: 1SSD
	fs: btrfs
	cpufreq_governor: performance

If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261221022519.4f9f574-lkp@intel.com

Details are as below:
-------------------------------------------------------------------------------------------------->

The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261221/20261221022519.4f9f574-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/disk/fs/kconfig/rootfs/tbox_group/testcase:
  gcc-14/performance/1SSD/btrfs/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/lkp-gnr-1ap2/blogbench

commit: 
  66fdf3b779 ("Merge branch 'locking/urgent' into locking/core, to merge fixes")
  366f9b2ba4 ("locking/rwsem: Don't let readers retain the lock past a queued writer")

66fdf3b779d88249 366f9b2ba4bc7087c302c50b39f
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    288912            +3.8%     299938        blogbench.read_score
  61865133           -61.2%   23996246 ±  3%  blogbench.time.file_system_outputs
   8793598            +9.6%    9638051        blogbench.time.involuntary_context_switches
      6863            +3.4%       7094        blogbench.time.percent_of_cpu_this_job_got
     17131            +2.9%      17627        blogbench.time.system_time
      3475            +5.6%       3668        blogbench.time.user_time
   3421716           +53.5%    5253893        blogbench.time.voluntary_context_switches
      7502           -64.4%       2671 ±  3%  blogbench.write_score


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

