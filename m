Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514722;
	b=jP+9mqqXh0PNY0Jemx89Ipi6vqOAa/x10jAa6b/0eDRnlx0wNKpun1I7JMfd+9QWHrNV
	 nTcPJyI470qzQxc+Nrry25iq05lpKc7R8LgucFUojRvaYZlkD5Gvlj/b3szCZ3IzFino5
	 Weuqepr/nF01c/gxQglCEJA015SjUmpiEAM/TwRd10ADBslk7xV1bZJb5HJClop1F5wUn
	 Wo/ozX6qXeAVez7DMY9VifLVXoBA6s796rHwdyc4uasH1U3qzMj3NbO5ZMzV84aBNi+KB
	 RikmHxCwVVn8NxJSFjapIE0mkZx6pKMUoKsmcbWqt+2++EJO21Y3uCKA4FGAJ9lTPRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Lpxza6hvLfHoiO7QTVJ1MACqRIaO+VlppA6L7F/xQ1g=;
	b=igZdXZWMl/D/KQzLn59P8DLmJ5V5bFODebvMsOlHdUJeulvkZ3LpQBMmZck9U+OAmUF/
	 9pgjv5/okl5eo+5+3pLA07U+XtR5DilrOjCnyAp8kYPerTqd6yz2Y1mBeWfgFxQ8p3ofZ
	 ISfw/yepHKFAVWJXfRghMnB7EdQwlVPaN5z/CvJ6CKQAfQaPPBrZiJoMGRbnNZVgdi01t
	 KErcw35nwKJzut6I+o+EgIuDbVwcSIMI+vpfmoA2rMkZnyGJGn0JtyCSypFtw9mZNo123
	 iUVUZPQVmOyVM2O+2dPHinQn580NZ9eS3YO0SC0tMOOR9Wop8QWZwUX1u3Q1Y2m1hPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMznxKUz;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A73606A335
	for <oe-lkp@lists.linux.dev>; Tue, 29 Dec 2026 03:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A73606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMznxKUz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798514721; x=1830050721;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Lpxza6hvLfHoiO7QTVJ1MACqRIaO+VlppA6L7F/xQ1g=;
  b=lMznxKUzhAPs79gJ31iELgHlj+m7a0aUyyx/2mbkZxTYhmEn3vUg5KxC
   07NN1KP16MgBQ8K9guObtoPg8aTOeR5MRxof8hjtdk5VD1dzHbxx7BG85
   qOytQAMvVXonvl3OhQ7U+YB91SnRbBcFgkERdyr4bkKprkfb+h4N+39B4
   JKliVFGURde6N+65PAw48jb2q/aBrdO4PRNy6mE8RE2aLWi1DtNhAGN+2
   TMvl5UcifbX+EGLeSEEoK/F51/c/DnTySZhfSV7zx3UVxMmI55PZQXVTP
   9VqVcPWv7xqPLZTpZjiwt24VWmI91ffQ/mCNlRSRo3XztE8ii/YImfiBN
   g==;
X-CSE-ConnectionGUID: n2vlXT+IQAeI4+NZoudYRA==
X-CSE-MsgGUID: yadF9ejSSwWhzct1Ymx9ww==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7509874"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7509874"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:25:21 -0800
X-CSE-ConnectionGUID: cJgeIhYER8iBcKFn8J4DDw==
X-CSE-MsgGUID: kyjq/IljQ1ypkOBUPHMFhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20425343"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:25:17 -0800
Date: Tue, 29 Dec 2026 11:25:14 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Waiman Long <longman@redhat.com>, yi1.lai@intel.com
Subject: [linus:master] [locking/rwsem]  366f9b2ba4:  fsmark.files_per_sec
 57.5% regression and blogbench.write_score 64.4% regression
Message-ID: <20261229035339.39583492-lkp@intel.com>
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

kernel test robot noticed a 57.5% regression of fsmark.files_per_sec on:


commit: 366f9b2ba4bc7087c302c50b39f994962b759ccb ("locking/rwsem: Don't let readers retain the lock past a queued writer")
https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: fsmark
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 72 threads 1 sockets INTEL(R) XEON(R) 6553P-B (Granite Rapids) with 32G memory
parameters:

  disk: 1SSD
  iterations: 4
  nr_threads: 10%
  fs: btrfs
  filesize: 9B
  test_size: 256M
  sync_method: NoSync
  nr_directories: 16d
  nr_files_per_directory: 256fpd
  cpufreq_governor: performance


In addition to that, the commit also has significant impact on the following tests:

+------------------+--------------------------------------------------------------------------------+
| testcase: change | blogbench: blogbench.write_score -64.4% regression                             |
| test machine     | 72 threads 1 sockets INTEL(R) XEON(R) 6553P-B (Granite Rapids) with 32G memory |
| test parameters  | cpufreq_governor=performance                                                   |
|                  | disk=1SSD                                                                      |
|                  | fs=btrfs                                                                       |
+------------------+--------------------------------------------------------------------------------+


If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261229035339.39583492-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261229/20261229035339.39583492-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/disk/filesize/fs/iterations/kconfig/nr_directories/nr_files_per_directory/nr_threads/rootfs/sync_method/tbox_group/test_size/testcase:
  gcc-14/performance/1SSD/9B/btrfs/4/x86_64-rhel-9.4/16d/256fpd/10%/debian-13-x86_64-20250902.cgz/NoSync/lkp-gnr-1ap2/256M/fsmark

commit: 
  66fdf3b779 ("Merge branch 'locking/urgent' into locking/core, to merge fixes")
  366f9b2ba4 ("locking/rwsem: Don't let readers retain the lock past a queued writer")

66fdf3b779d88249 366f9b2ba4bc7087c302c50b39f 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    139920 ±  4%     +46.4%     204847 ±  6%  fsmark.app_overhead
     13423 ±  5%     -57.5%       5703 ± 17%  fsmark.files_per_sec
      5.38 ±  4%    +135.3%      12.66 ± 12%  fsmark.time.elapsed_time
      5.38 ±  4%    +135.3%      12.66 ± 12%  fsmark.time.elapsed_time.max
     86.00 ±  2%     -31.6%      58.83 ±  7%  fsmark.time.percent_of_cpu_this_job_got
    109146           +98.6%     216788 ±  8%  fsmark.time.voluntary_context_switches


***************************************************************************************************
lkp-gnr-1ap2: 72 threads 1 sockets INTEL(R) XEON(R) 6553P-B (Granite Rapids) with 32G memory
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

