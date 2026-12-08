Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723671;
	b=uwjAGcpyOslw9885pIUtk7aiq6ce0ayqpqHEa21jvb5kYBHogRwtuGolFj8S4v8z43/C
	 i5931LgUT6KDJ3rERP8JIxK5jFbuWz7e9w6YiR8mRgVCx5p/Cfc9SbWuM+hDjzn64G53b
	 rNM6oga5zraVD9NDBWYwQphyO4toJa5HYq/epy5reaX0Y93eBAbZd82T/ttzWjWBH3pSJ
	 pdE2ltNoDJCk9WU8Gw7DdFUfGLNu3BpEJeoahJP5phi6rKH0zn+d+9t9kAYN3LuvuhxnH
	 PO+rGVXyufRjvCFPXqaDoXk7Kx7NOdMXf82xR30B9tcuuWmEq5YNkchIG4ryl6PKt7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UNjxUmTie8ChDFXW46gYLiCETFxy6uJOuiYzKxnwi+o=;
	b=d9MkwGD+A69tjMW0ZhvqfXl5XyJDGAZbq6MYMqEXFRoG90JffawtdplBNQ/ft4vlPQg5
	 UDBUK+ZA91ckhYbVoroXFOspvvg8zobnDMqzcfGih3R4thI5MpXYu/wCvYAjDDXiaZ2tU
	 TxRbRElfmtYp9Pmc7XCn3rdRjc8tSJCjuKeyWv3VcMVuFEU009XIs1OlpdpPMm6lCD/nz
	 3e4r73KqE+Jj89vicN2x8zcPhZ4wwkUAesVx6OJwpNgWidUWUE2o6iphcnmuefZg1qOc8
	 moHJbDNyJ6LALsK46mumHB3Yq2eCY8onm4oN0B5/w/exl80vOgKhIUX9QkzmgNsUzoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J924LsMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06E1606A32D;
	Tue,  8 Dec 2026 09:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J924LsMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F99A1F0092B;
	Tue,  8 Dec 2026 09:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723671;
	bh=UNjxUmTie8ChDFXW46gYLiCETFxy6uJOuiYzKxnwi+o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J924LsMG5J5Kp0Zx0Bky9HfIZgS20jMnY9ZjB5WdtXvVPKdtY54i/35sr3Cr6MbLT
	 jepVgc2BXZFpG8JuMPGtEwbzTH+kc3HpKQ8xA692LGoEf4iQUg/Pvg9k4phgqZxhjm
	 dJAQjLC1oDXadqCuO3Lmsto198qNPfmoa41BRSTat3zaxvM38x4BHPCGVmBfMdzUnh
	 OIqDzahAfK0nPK1Mi5ydZo5mHWAkdSzH0cBmlLdHRe0h9oM8cNjNUL51v4V0bUupKD
	 ky9iqpedeSC/Q+eM6ceycyNm/T9Yn4S/YHBPxrOTXDncsX2c0LiRT0jscSGU4FOHon
	 eexXMvjYaAbAA==
Date: Tue, 8 Dec 2026 09:54:24 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: kernel test robot <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, Nick Terrell <terrelln@fb.com>, 
	David Sterba <dsterba@suse.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	llvm@lists.linux.dev
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past
 a queued writer
Message-ID: <axfTxszewrckMFtI@gremlin>
References: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
 <202612080935.7463565b-lkp@intel.com>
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
In-Reply-To: <202612080935.7463565b-lkp@intel.com>

On Tue, Dec 08, 2026 at 10:57:05AM +0800, kernel test robot wrote:
>
> Hello,
>
> kernel test robot noticed a 31.0% regression of fxmark.ssd_btrfs_DWAL_128_directio.works/sec on:

Ugh, ack.

Looking into it.

>
>
> commit: 38bd80d9177fe074c62293387f2f284aa306e5e5 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")
> url: https://github.com/intel-lab-lkp/linux/commits/Lorenzo-Stoakes-ARM/locking-rwsem-don-t-let-readers-retain-the-lock-past-a-queued-writer/20261126-221443
> patch link: https://lore.kernel.org/all/20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org/
> patch subject: [PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer
>
> testcase: fxmark
> config: x86_64-rhel-9.4
> compiler: gcc-14
> test machine: 256 threads 4 sockets INTEL(R) XEON(R) PLATINUM 8592+ (Emerald Rapids) with 256G memory
> parameters:
>
> 	nr_threads: 2c
> 	disk: 1SSD
> 	media: ssd
> 	test: DWAL
> 	fstype: btrfs
> 	directio: directio
> 	cpufreq_governor: performance
>
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/202612080935.7463565b-lkp@intel.com
>
>
> Details are as below:
> -------------------------------------------------------------------------------------------------->
>
>
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261208/202612080935.7463565b-lkp@intel.com
>
> =========================================================================================
> compiler/cpufreq_governor/directio/disk/fstype/kconfig/media/nr_threads/rootfs/tbox_group/test/testcase:
>   gcc-14/performance/directio/1SSD/btrfs/x86_64-rhel-9.4/ssd/2c/debian-13-x86_64-20250902.cgz/lkp-emr-2sp1/DWAL/fxmark
>
> commit:
>   05441d697f ("Merge tag 'cocci-7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/jlawall/linux")
>   38bd80d917 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")
>
> 05441d697f7f9a92 38bd80d9177fe074c62293387f2
> ---------------- ---------------------------
>          %stddev     %change         %stddev
>              \          |                \
>     441.35 ±  6%     -10.6%     394.54        fxmark.ssd_btrfs_DWAL_128_directio.iowait_sec
>       6.98 ±  6%     -10.6%       6.24        fxmark.ssd_btrfs_DWAL_128_directio.iowait_util
>       9.31           -10.3%       8.35 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_sec
>       0.15           -10.3%       0.13 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_util
>       1.50           -21.4%       1.18        fxmark.ssd_btrfs_DWAL_128_directio.softirq_sec
>       0.02           -21.4%       0.02        fxmark.ssd_btrfs_DWAL_128_directio.softirq_util
>    1395077           -31.0%     962636 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works
>      27859           -31.0%      19209 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works/sec
>      32961 ±  5%     -42.5%      18968 ±  7%  fxmark.time.file_system_outputs
>       8165 ±  5%     -24.5%       6164 ± 12%  fxmark.time.voluntary_context_switches
>
>
> Disclaimer:
> Results have been estimated based on internal Intel analysis and are provided
> for informational purposes only. Any difference in system hardware or software
> design or configuration may affect actual performance.
>
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
>

--
Cheers, Lorenzo
