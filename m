Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683978;
	b=r7bL/F73Pnh4NmIY8aUUAMgH1OQyqTBxhcmJnHsUgUvn/6gonUbrwmtfmWoXM5FskHFC
	 cwA+DpNfQPSwRvoYfijlfXDZgdXUe8tiomkoBmhJJq9TTyuILMxz39t5PFEU9QngTqnow
	 Fv8dEkovIaHvO3MuRbmbtPO0MD+AikM8v0K9DIoPLE0QFBjSoGsBYtqNAP64D1gFwvVRI
	 dhuk+RwUKJOI0WSBNg5i7sxRg4HE5onABdM64r2HmTEKRl2xcbFjX224UeIeSTDxNCmD8
	 AplJT9sjcincHkH1mWrJXEsvPK/DuJNy1EeUNYaUaWj4RdHG0/kn5R9EjWqjaReZXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683978;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=bgIs+8z+9d7pDIkcodn7UhcY0rKHjjFOke6nu74n10I=;
	b=GsrzsDMLs+vP29vN+cbx1kLUfsfDcP1mRQjrgYeHWehdgd6Px+67h4o0uFmx3JRn5l0N
	 URbCQMC3AWFGzcZaey1XXIZRMgJxWNdZfCwf2apCt9t7uTMFwV8YKmZAd1Qsbi/8uApGh
	 ErjtqmAfSLmtENLjspCTRHq9Dnj6laA0St/5ffy/mOXqUny/PDuGFl4K1BJr1zGQ+pQ6M
	 weGBI63OacY0dDUmb6rimWU+Aho5EPSf7zYIh6fBE3pgfDvYxp5BNmX0Y5+HNSBuGioGl
	 nhDo9eYPog5eNLQU1ZN1kvJ5RYwyws2Mgu6KlAft9ij7DIZdwkwP34lwzApbqTNGeBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="J6/b2uSZ";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76208606A683
	for <oe-lkp@lists.linux.dev>; Thu, 31 Dec 2026 02:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76208606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J6/b2uSZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683977; x=1830219977;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=bgIs+8z+9d7pDIkcodn7UhcY0rKHjjFOke6nu74n10I=;
  b=J6/b2uSZGUhL1iyJyxb0ZkK4A4XLtgjHM6MTUwijJPxMk1b22Q8yS2AU
   5IxP3sVgHhGAkdqVlAVeNqErbI4aE6CdH1vFx6gIFZqt92XvjG/VYAfHV
   5Y62tJbtetxRiE6fD8ST8z3BYCqjh/FykBfjptA393UjCijqGpxrjxwny
   La7lJHzkcaOV3hubMo/ESPw5UJ+wpvLMPEHbBj2ibsGOUo7w+D611rMX3
   shVR19jy9moMWGztimdJEwkKhG5uthtfn4OSY6GZY8baVCwAIO7k2qxMu
   jcxGeTdmqvNSS0KAm4Pwu9h8rA0+17RBuw7N1/Kw91lhQPNbVpbTL7cLO
   g==;
X-CSE-ConnectionGUID: Nby5LGagRo+/rbCwq7MZGQ==
X-CSE-MsgGUID: pz2f7KhGQ0CfrhJJNe8jvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7601819"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7601819"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:26:17 -0800
X-CSE-ConnectionGUID: tvOCV2x+Tua3fLMZHKh4lg==
X-CSE-MsgGUID: 21A76Z6pQqKzGJo+Yc8Uqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20676513"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:26:16 -0800
Date: Thu, 31 Dec 2026 10:26:12 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org,
	yi1.lai@intel.com
Subject: [linus:master] [KVM]  288395b4d6:  stress-ng.kvm.ops_per_sec 169.8%
 improvement
Message-ID: <20261231031947.9dd543a6-lkp@intel.com>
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

kernel test robot noticed a 169.8% improvement of stress-ng.kvm.ops_per_sec on:


commit: 288395b4d6b8bbc779e0b2cc5a7bf57054bb1391 ("KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying caches")
https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 192 threads 2 sockets Intel(R) Xeon(R) 6740E  CPU @ 2.4GHz (Sierra Forest) with 256G memory
parameters:

	nr_threads: 100%
	testtime: 60s
	test: kvm
	cpufreq_governor: performance


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261231/20261231031947.9dd543a6-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-srf-2sp2/kvm/stress-ng/60s

commit: 
  94b5cb50ab ("KVM: x86/mmu: WARN and flush TLBs if TDP MMU replaces present SPTE with MMIO SPTE")
  288395b4d6 ("KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying caches")

94b5cb50abece622 288395b4d6b8bbc779e0b2cc5a7 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    207180          +169.7%     558666        stress-ng.kvm.ops
      3453          +169.8%       9316        stress-ng.kvm.ops_per_sec
     29425 ±  5%   +1095.1%     351672 ±  3%  stress-ng.time.involuntary_context_switches
    859100          +162.6%    2256074        stress-ng.time.minor_page_faults
      3550          +208.6%      10956 ±  2%  stress-ng.time.percent_of_cpu_this_job_got
      1871          +214.0%       5878 ±  3%  stress-ng.time.system_time
    264.12          +168.2%     708.41        stress-ng.time.user_time
   1060169          +159.9%    2755188 ±  2%  stress-ng.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


