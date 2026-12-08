Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698633;
	b=YI8WJ/kcXSIz9etZqOL17EApgmz2KI3NjSazzDM1a8sAjSVLViznscOltFv8Zn7AsvF1
	 f+Q4DCzJHhqSJ/tHHE+NxNvsW8DNuatey/bQp4T8Dx3m8pi7pjrcWzCTa+y14MlC0a0Rc
	 sxyEjeOBzbHDrtJhDOckD75DCJRadcDCN+mEhlMcL0ZwJOxYLgSiWJg9a0vHByp891At2
	 RoZGcA4f59KTHPbM0KtdO78QqHVQ/w+dX7uWg2PYMO9nDKNRDvuT/PynbX2fEu9HdTlZm
	 98HjfnLtidB5mj53ocfB9kND4/WoX6qCo1VXRiMi2r+CZcSx/Jgy4bJdWmbIKqCsEsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698633;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=d6cCsf7IM/XtHYclwIY+hG2U6rN+6Kv9LevdegFaV38=;
	b=DxpVA3BTspTekhEbM3Z66+JyhuM+30uRk5AWY+inGAuwsQMdOcLsYH+BpSs6Z7+ug8Ph
	 ZTJr08ijf0LZh0DKp55HRlv+FqvG/mpd404k1NJT1uH7dM3+sFhu32HDZG038xaXcI+k6
	 0PF4cQtHUyXlfywSsXb3mkNP1AjiGeHSrSFOmJGZiBnoswEIeBaAz4W2qCek79DmD/ThG
	 kvhWwZns394i8nXDDxZh5izjL+GQxuTqc89mxmhe6G1JWwZWqX2rjXoT0Q+wgPfUzSg/+
	 59rCqYmo/ri10dBbSakb6870M99t7jqKxwU1tYjduGv0VBhQATsx+HvkBAjlXXnt60g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dkJmrqPs;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C15606A32D;
	Tue,  8 Dec 2026 02:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C15606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dkJmrqPs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796698633; x=1828234633;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding:in-reply-to;
  bh=d6cCsf7IM/XtHYclwIY+hG2U6rN+6Kv9LevdegFaV38=;
  b=dkJmrqPsbp9rMjJQT/qSvB4rJ5Qf5VOHgPPJ7UqWkL+vr41MRnXhqDt3
   f38SOuvQ419CajX6axMpRJfSa3D1FoO586xnSub2+sdFKTUR3RQXzVV2I
   PMY3j0P92i8aiS9N4O9GaxnhINgzgUMUijb1dQcjIW7Ur4kJMRGyzvEuc
   nGreWF43YDRpody8jQf1qfcXJTmO4o4WVzdh16CK0wCxsyqz2JKA48toW
   gIQ3oWkNwY0d4gMBiXWXxi7MPrlUpy8P25cmgX3DUGyGXCMpYhjx19+LO
   ceuz/xU8avF7UXChHfO3cHN54u2+1y3/fzEae0+Szw/U7V9RuCE30Bk4r
   A==;
X-CSE-ConnectionGUID: STCKR4RKRrOasBqX0dtFhQ==
X-CSE-MsgGUID: IScHHKlORWGWIyGBlahyDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5490815"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5490815"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:57:12 -0800
X-CSE-ConnectionGUID: Q1ByVAUIT/O0HHDylnJkVw==
X-CSE-MsgGUID: 5HH3slwgQoeMXxAzHQ9Zsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15332584"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:57:08 -0800
Date: Tue, 8 Dec 2026 10:57:05 +0800
From: kernel test robot <yi1.lai@intel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>, llvm@lists.linux.dev,
	ljs@kernel.org, yi1.lai@intel.com
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past
 a queued writer
Message-ID: <202612080935.7463565b-lkp@intel.com>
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
In-Reply-To: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>


Hello,

kernel test robot noticed a 31.0% regression of fxmark.ssd_btrfs_DWAL_128_directio.works/sec on:


commit: 38bd80d9177fe074c62293387f2f284aa306e5e5 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")
url: https://github.com/intel-lab-lkp/linux/commits/Lorenzo-Stoakes-ARM/locking-rwsem-don-t-let-readers-retain-the-lock-past-a-queued-writer/20261126-221443
patch link: https://lore.kernel.org/all/20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org/
patch subject: [PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer

testcase: fxmark
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 256 threads 4 sockets INTEL(R) XEON(R) PLATINUM 8592+ (Emerald Rapids) with 256G memory
parameters:

	nr_threads: 2c
	disk: 1SSD
	media: ssd
	test: DWAL
	fstype: btrfs
	directio: directio
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612080935.7463565b-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261208/202612080935.7463565b-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/directio/disk/fstype/kconfig/media/nr_threads/rootfs/tbox_group/test/testcase:
  gcc-14/performance/directio/1SSD/btrfs/x86_64-rhel-9.4/ssd/2c/debian-13-x86_64-20250902.cgz/lkp-emr-2sp1/DWAL/fxmark

commit: 
  05441d697f ("Merge tag 'cocci-7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/jlawall/linux")
  38bd80d917 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")

05441d697f7f9a92 38bd80d9177fe074c62293387f2
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    441.35 ±  6%     -10.6%     394.54        fxmark.ssd_btrfs_DWAL_128_directio.iowait_sec
      6.98 ±  6%     -10.6%       6.24        fxmark.ssd_btrfs_DWAL_128_directio.iowait_util
      9.31           -10.3%       8.35 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_sec
      0.15           -10.3%       0.13 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_util
      1.50           -21.4%       1.18        fxmark.ssd_btrfs_DWAL_128_directio.softirq_sec
      0.02           -21.4%       0.02        fxmark.ssd_btrfs_DWAL_128_directio.softirq_util
   1395077           -31.0%     962636 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works
     27859           -31.0%      19209 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works/sec
     32961 ±  5%     -42.5%      18968 ±  7%  fxmark.time.file_system_outputs
      8165 ±  5%     -24.5%       6164 ± 12%  fxmark.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

