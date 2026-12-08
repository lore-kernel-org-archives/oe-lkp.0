Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733361;
	b=vUT/9i0lts3NFzo+90U/9BT9W8t8YCJqHN3BkEq6Y7wIh9VcOAKv5VfL4n41Yz27Oj6a
	 7wSBBQGkLXwrjyQ3Z80mNlpUeeqsmk04IHBcRgLXCUA/murcyK9yal8hodTlYibxsYUYh
	 0U8IZ4clWezJSTfULNGhR95vXBIx17y4GbD9iyzZ+M/FTRq7HJkS5jKpy9ei7hmxslzv/
	 qXRGPIEZQPVo3gXWR02UeJPTkUf7cf2tC+xJ78KvBHeMz5ZRKx5pL1YIgmua54SQzZubu
	 +VvQjJ5X7pk2IsvwL+xdDT0zjYsyvAPAXY72E8EsxN3vU0j3ubsK3d92D0P25BdKbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Edal+ar1+4knOZHmsAY5K5sD/PJ5Lpr4veaaIfN0erc=;
	b=ryXGNoc+lACp/f4a4JbaLy8yLKHLN1hgBtI1hB+pGIZyOLw51xlo8gYJudOpwxbHd6A7
	 QUDYffNB7yKpA/ZdBuCdThptIilZxcCheKr9L3z49R3YKGNm7cHSnPnDjKsAUI1ka4aPj
	 f09VGGN+0DzjgnxL5BiffAzQTW4FqmcMTqUq2FLiPT28iiUCIuYUMTT51IgEyrZ1gar8Y
	 ThJgisNd6sfV1b752VcsF8EKY0IHO3tVxmZet3K5sFpn8O4HZGtxfIKJRjBh46AtRYUsz
	 /WImcOk9wFccUfhWAWlgNJfTcHHZiWvWg8pAJBYiBHKadMrt8un9SM8LBsOCfi6VV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omcSFyIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC454606A32F;
	Tue,  8 Dec 2026 12:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omcSFyIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0491F0092B;
	Tue,  8 Dec 2026 12:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733361;
	bh=Edal+ar1+4knOZHmsAY5K5sD/PJ5Lpr4veaaIfN0erc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=omcSFyIPfVu7LLAHJSjVJ35/C3PNKdoMZcLzID8n+jzT+NJA8tHHlqmys+xs1Fciv
	 ChOgafr3uqwcWkxi9r/N1ZqCrbXLTzuxVRmRzEYEc+2lZQcY7zJ+/JW1xnLarfte4M
	 lbI7+9SvfRmLxJ3ZdO205yhh85Qla4/khtXyqb5puxp0uZqt7RWUfhJWmHTo+KG/0A
	 qLxz85yce36YgSwq+gdWQlueW1PYkrb7IRRxsWKbW0Xhqb6MJCLiZhgY8/g+Y0tXCb
	 EaoKjQYu85oQ3vaxc8EFtDR/hZYW4geAy+HXqbgSijuMDbAXRfCh3og/c2mKjYs2ek
	 TFGofO7bWD0iQ==
Date: Tue, 8 Dec 2026 12:35:54 +0000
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
Message-ID: <axf1QXPmOhWJg5UA@gremlin>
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

I've tried VERY VERY hard to reproduce this on local hardware and simply cannot.

So I'm not sure the rwsem is really the cause here.

Links below 404 though :( which makes that more difficult.

>
>
> commit: 38bd80d9177fe074c62293387f2f284aa306e5e5 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")
> url: https://github.com/intel-lab-lkp/linux/commits/Lorenzo-Stoakes-ARM/locking-rwsem-don-t-let-readers-retain-the-lock-past-a-queued-writer/20261126-221443

This URL doesn't work?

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

This 404's :)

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

The bigger deltas seem scheduling-related?

The fact that I can't even get this test to even delta on this _at all_ let
alone this much makes me wonder if there's something else at play here.

I do note that btrfs seems to be relying on rwsem implementation details
though (!)- 'The rwsem implementation does opportunistic spinning which
reduces number of * times the locking task needs to sleep.' - which seems
to not be a great strategy.

I expect there's something else going on here though.

--
Cheers, Lorenzo
