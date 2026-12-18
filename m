Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582599;
	b=MlR4fE/hq5Lzi8a+OcHOkIcsU6lyzAXePk1PZIZWhvMZJKDMD/RrlmuQGtsvoxHB3Kqt
	 xS0YbGQiadbOiuS1l4RCW40/jBZSfazIfupY/4mkWVInzQj6yDuDupg1NggaremrGr0ji
	 EOmnVjAeK68o3Iiejzlt+G5TcPafTiHiU3k2VcJaPWgwrx3QwQaWny4JC/LXZ+izTiSNT
	 m1Svo4gVW+nbNoMu8bImTlpdwJaB6SXyey6o3j+o9SMOXpWjYYV+gU/IxPSOxyGsGqlGh
	 G5Vmv3nN4VuCPC3RPXmuVwV6tdBjZBNRcrvuqzNbbsaHoH4CmsKCzelAjKgVGdLnMdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=8a+3M060atJF2whl7hivg/Z2C/TpkpaI9GF+beVeDMM=;
	b=0chGM3p32FzeHYDTswnmfvfoUI47/9zbyz3g+IOztk0t2JuPNbZ14OKeDI/M5BN/Ufwb
	 rMAbxyMoDF9l+WO411X5irvF4CC2aYvPCYgH34cGLQ7J/ZGfDcJE6sh1JLe+RWFwhGWV4
	 TbqvX7v/e4EFlqpNQGS8uWSJftZsRYYXEfVRLxtV2PsmAhKjFfOqJebe1ybwNXrUHNR76
	 B9B8LnXL8eTS+vQlu1hYqLmKgpOxh4U5iU7d71Rg6K6Ip7BtXWK+qugtNKfC5Oizjv9ab
	 bFOcFJntXuil3CIKvCVVnIglnPb9q3BseK/UCI51HeLTJyC+JKhVXrJAMzS3AZvF0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hNKuosVA;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742D9606A332
	for <oe-lkp@lists.linux.dev>; Fri, 18 Dec 2026 08:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742D9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hNKuosVA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797582599; x=1829118599;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=XVas+ieyEFxnrf0xj3FvNGI1F/dcuXmdpCpQP3zE5As=;
  b=hNKuosVAxQ16dt8IybD3J/TeGt7erHkIHA/5G1xbTXjFSt3u7fgz75EG
   D1nJoZMjVixggUTNCowM5uSxqnVeadqM4Zr/FefWBiFLrgfEg/dE7XM6q
   NYs/W38x7xVdepeIvhnDKDXS8JYGlOJGq3/9VuAutwU+XBgZJotAEW/oh
   iHrZE3BPpYI7s6wQwATyaXNTNQ1bsU4wM/viYVeFCGIvZs8U72pHX40wn
   rp/ax9R+Unl7luHBIdrKlnp1u3jBm5kYPFWBUVbDzEBg8+FVFkL+EZGdJ
   10vayKc3Q9KcUbkRwld1arI7lwKjArFgogb6e1LrwJ07yhfE+akzn/47O
   w==;
X-CSE-ConnectionGUID: yGaSn4icT8uuFn3YiGCxDw==
X-CSE-MsgGUID: 1YGtyUtNQXWDOBIp78hVLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="183509"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="183509"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:29:58 -0800
X-CSE-ConnectionGUID: 5KqOXCKFQ5KQaMHl8nBXeA==
X-CSE-MsgGUID: fV0zy1+uTn+dDweXPMfbBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19569440"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:29:56 -0800
Date: Fri, 18 Dec 2026 16:29:52 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-input@vger.kernel.org,
	yi1.lai@intel.com
Subject: [ardb:x86-saferet-intr-fixup-v2] [x86]  cfdd485427:
 stress-ng.sigsegv.ops_per_sec 2.4% regression
Message-ID: <20261218161028.39b0e7ae-lkp@intel.com>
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

kernel test robot noticed a 2.4% regression of stress-ng.sigsegv.ops_per_sec on:


commit: cfdd48542788faf0feeb5b347dba34d900cd6fcf ("x86: Use PIE codegen for the 64-bit KASLR kernel") https://git.kernel.org/cgit/linux/kernel/git/ardb/linux.git x86-saferet-intr-fixup-v2

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 256G memory
parameters:

	nr_threads: 100%
	testtime: 60s
	test: sigsegv
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261218161028.39b0e7ae-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261218/20261218161028.39b0e7ae-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-spr-r02/sigsegv/stress-ng/60s

commit: 
  5d49846256 ("x86: Suppress all GOT indirections when PIE codegen is enabled")
  cfdd485427 ("x86: Use PIE codegen for the 64-bit KASLR kernel")

5d49846256548cfa cfdd48542788faf0feeb5b347db
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
 4.397e+08            -2.4%  4.292e+08        stress-ng.sigsegv.ops
   7346921            -2.4%    7173484        stress-ng.sigsegv.ops_per_sec
    227.58           +12.9%     256.87        stress-ng.time.user_time


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

