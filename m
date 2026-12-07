Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665210;
	b=wLawD3NAWbPAnPTCvQTRGQBNKW5YQMFim2xhGq71FwR+cRmsVlYCCDcxPKgWvEqtDcrl
	 XMqfzWeU1qoJo9Srev2SO7rcETMULDw2RKkAeMhsPUnegnk+Xv/wqmCEo4Q+/DSvoV5L1
	 FTtr4NvNthXoq1KE5leWuNoPwGbmxsFdR28YIKyfYC4qDE34c4wNBJ0sB82F0ppk/qQFf
	 0qn1MuiVqBPCKxqFHxUKxKnPSnggowiZYmTIQDHWaNM4SWySJprSxvOmwwZ+R1XQvMuyk
	 976jsDkziz7ptGgT0kv4uEhkB9UTpgbHLovaKzD6MlzDQLW7Q3Kvmcft6SkbQgy9FgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665210;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=hQvmUh3rSRvz6xrVhfYdC3x9LYGw8Eoc8Ma8LrTRd/A=;
	b=b7pfNeSgZBeZdp/qrPoLwG+pSAyzbFvIR4t4CZFZ46ceJTze+PI2I9TDDJDqBIVOpch3
	 LC00y2ept/JyyLG1pRz0FqaDY0eTSm8YxQLxIr8JyQVvnm5SnuTDviAmNp1Mz7WWfDQ1N
	 u+Se1J1O8VrkdCdcSQejtCnASpQGYN+KrmfVkpGO7Ll096GcH8yr07NUvNvs69jofjPHK
	 3vDc3c4toAOBimnpeytOswWheXNg+HPMnTC2gQl2WTwAWiyfdfWtXpr9lCkwdunBWkOhb
	 iNziRkxU2FuJ5HuAQPZHHBsagTIuqI4EkinW7mY1BLdhM3QRlAT3uRapKQyVAaNM+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pTkHi3mP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sh+MyFCi;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GQu34eiQ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=455ecu60;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAC0606A31D
	for <oe-lkp@lists.linux.dev>; Mon,  7 Dec 2026 17:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pTkHi3mP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sh+MyFCi;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GQu34eiQ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=455ecu60
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E77AF377B9;
	Mon,  7 Dec 2026 17:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796665208; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hQvmUh3rSRvz6xrVhfYdC3x9LYGw8Eoc8Ma8LrTRd/A=;
	b=pTkHi3mPusX56tPGk0UjCoyykm2aUuH/L0FDyuW3RUJZjwasHZ3S8nYkTHQSSQirCuDOsd
	1M4W4N8qCn8AlgnqnCjz5dLf/4uy2g2zo3bpTw6bQONPc08c4dZCsskxtJ5/JZSK2AD230
	Mokn2BORlibjuY1QuA4OelsLLwAZQpA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796665208;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hQvmUh3rSRvz6xrVhfYdC3x9LYGw8Eoc8Ma8LrTRd/A=;
	b=Sh+MyFCi1fWP7oI0rWotdkHZtA4oLf16B+itSMw0TIgwxgITHteaOG2wzvm3APXFg/dFdN
	oeB2q+394nwH12CA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796665207; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hQvmUh3rSRvz6xrVhfYdC3x9LYGw8Eoc8Ma8LrTRd/A=;
	b=GQu34eiQprcAE3L7Nw8Slec5pZ2Bz1VUI9yLklQJfUj5VIYRE1SD9sZ7UTdNigD4+DV/Za
	aOrTXJW7DR2JNZ0Q93TivrqW3fW2J7O+StyOGQT7iprG8mV7794v85fUaNcCKT7X1mWpvY
	uUUm8XEO/kTRvSKXLAenCBK3PxfYWRU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796665207;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hQvmUh3rSRvz6xrVhfYdC3x9LYGw8Eoc8Ma8LrTRd/A=;
	b=455ecu60twlhKKjOUzRegHGIDuNTwjIV3kGfqJhPNqoK5VFILT3j1y1ArbvMjCHuQB9wFm
	R5E0LvRVbzf/SaBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B9DED134C6;
	Mon,  7 Dec 2026 17:40:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id igaqJXfvFmvVLgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 17:40:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 487FBB044D; Mon, 07 Dec 2026 18:40:07 +0100 (CET)
Date: Mon, 7 Dec 2026 18:40:07 +0100
From: Jan Kara <jack@suse.cz>
To: kernel test robot <yi1.lai@intel.com>
Cc: Jonas Zhou <jonaszhou@zhaoxin.com>, oe-lkp@lists.linux.dev, 
	lkp@intel.com, linux-kernel@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org
Subject: Re: [linus:master] [ext4]  2a837444e9:  stress-ng.fiemap.ops_per_sec
 35.9% regression
Message-ID: <fvx7lo35iqhrg52supxcnkcbxbshmmcy3j54bf5sgwmgbu5yn2@tourgravkrua>
References: <202612070849.24682aa9-lkp@intel.com>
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
In-Reply-To: <202612070849.24682aa9-lkp@intel.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[intel.com:email,suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80

On Mon 07-12-26 15:13:50, kernel test robot wrote:
> 
> Hello,
> 
> kernel test robot noticed a 35.9% regression of stress-ng.fiemap.ops_per_sec on:
> 
> 
> commit: 2a837444e911ae75e24e71b1c2a32b6d6e1ef8b9 ("ext4: move orphan tracking away from journal state") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

I guess the microbenchmark that was guiding 2a837444e911ae7 was somewhat
more relevant (e.g. unlink stress test) than stressing fiemap. So I still
think it was a good tradeoff.

								Honza

> 
> testcase: stress-ng
> config: x86_64-rhel-9.4
> compiler: gcc-14
> test machine: 224 threads 2 sockets Intel(R) Xeon(R) (Sapphire Rapids) with 128G memory
> parameters:
> 
> 	nr_threads: 100%
> 	disk: 1SSD
> 	testtime: 60s
> 	fs: ext4
> 	test: fiemap
> 	cpufreq_governor: performance
> 
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/202612070849.24682aa9-lkp@intel.com
> 
> 
> Details are as below:
> -------------------------------------------------------------------------------------------------->
> 
> 
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261207/202612070849.24682aa9-lkp@intel.com
> 
> =========================================================================================
> compiler/cpufreq_governor/disk/fs/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
>   gcc-14/performance/1SSD/ext4/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-spr-2sp3/fiemap/stress-ng/60s
> 
> commit: 
>   291cccad43 ("ext4: set awu_max_opt to awu_max")
>   2a837444e9 ("ext4: move orphan tracking away from journal state")
> 
> 291cccad437eafaf 2a837444e911ae75e24e71b1c2a
> ---------------- --------------------------- 
>          %stddev     %change         %stddev
>              \          |                \  
>   50676491 ±  2%     -35.9%   32493870 ±  3%  stress-ng.fiemap.ops
>     844741 ±  2%     -35.9%     541709 ±  3%  stress-ng.fiemap.ops_per_sec
>    7000909           -11.1%    6224428        stress-ng.time.file_system_outputs
>   64244094 ±  2%     -34.8%   41871927 ±  3%  stress-ng.time.involuntary_context_switches
>      19872            +2.4%      20342        stress-ng.time.percent_of_cpu_this_job_got
>      11900            +2.5%      12195        stress-ng.time.system_time
>      53.17 ±  2%     -22.8%      41.05 ±  2%  stress-ng.time.user_time
>   15001445 ±  2%     -22.8%   11577210 ±  2%  stress-ng.time.voluntary_context_switches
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
Jan Kara <jack@suse.com>
SUSE Labs, CR
