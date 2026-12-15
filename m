Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358080;
	b=xuBgXck5n6miqC0dMr1oqFoN2XdTgL5PcAdXMRZ6nVnxDS9ZkiAw8uSEL4B9qvCF69mc
	 At1PesvSB8B2Em70lOhKnkiUXrua/ZjCWJBm21YU7mDQNig5aeV22ORroKncNsNw5E4d8
	 dOYMFfW69u0XYuu5+6gNaWwUHRuWqC0XfkAtPFEpgc4IyB7MIrIzrleusn4yJeqiaYYJm
	 G+bFT3VxX7qxAMGyJvzI/gKqoIp/zNvCC5NvdEXN9bEGtYJ9j1GTscg/R5W4BKB2KGfK5
	 Kt8PLGA189kLEPfYIAAo9jYLp2qspcgD/hnCBBJJayTcj4ihXyeyXg8aqt0F0Sq+iEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358080;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=g+8quJ2r3018YdAmCZsh8whOOgD8eGCXS7n+W5sXdcA=;
	b=XRyZw+exi0tvhuBHmOgreiOMuEKhbUhaCBgPZVfbmzozsNCm9OxKPmIPU274SKdXCViC
	 ISqNk+6TUvXll3zB9cVbyyGGt/veddeBsUM8vb8c1/7sZuQKX+ViTcP2Q0hJaLaV2AMKB
	 3avb4nZo373QaIpIH5Qb8dKGQcX7GPLn/sF0F3Lp6Ieg4JVb7o1ezkcWOMJYfM2gip1iZ
	 i8VFBxZPjt0O/TUAdag+yzPeud/6fw+9TwzRSgFAVuZ3rmon/ktUiExCTNGrHmtkzfYmQ
	 W712Yvk8/HCm3XGRvIdKNglR7jIEylwLAc8rRFfOfKeXveJzghI67bwJq+KZuMzSvwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QyWkl55Z;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/vikD0Vf";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QyWkl55Z;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/vikD0Vf";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C434606A31F;
	Tue, 15 Dec 2026 18:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C434606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QyWkl55Z;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/vikD0Vf;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QyWkl55Z;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/vikD0Vf
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9D35C22702;
	Tue, 15 Dec 2026 18:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797358077;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g+8quJ2r3018YdAmCZsh8whOOgD8eGCXS7n+W5sXdcA=;
	b=QyWkl55ZIITfauLJrxYXZjVkiS8apNvOUQzxfXs5laW0FEEx3FtV5zALnxHsX5g0xCB+Kf
	vLJkgQcxlSB8b+1g6ivdbtzVt5MMzPYEnb2sKNvcoawV40eA5xhFcJHz8ME0cd5wClsLTd
	p4CO3xGXK9HBm7UXFMXpsK1B8DwJ+Kk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797358077;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g+8quJ2r3018YdAmCZsh8whOOgD8eGCXS7n+W5sXdcA=;
	b=/vikD0VfuaOxxdzNbJVoOu/JZC0EMTo22rGr1UQ1TmDaytA7G43BpVG/d3ULcLhiXfjMdc
	XyaJ7RZCoaSVdkAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797358077;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g+8quJ2r3018YdAmCZsh8whOOgD8eGCXS7n+W5sXdcA=;
	b=QyWkl55ZIITfauLJrxYXZjVkiS8apNvOUQzxfXs5laW0FEEx3FtV5zALnxHsX5g0xCB+Kf
	vLJkgQcxlSB8b+1g6ivdbtzVt5MMzPYEnb2sKNvcoawV40eA5xhFcJHz8ME0cd5wClsLTd
	p4CO3xGXK9HBm7UXFMXpsK1B8DwJ+Kk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797358077;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g+8quJ2r3018YdAmCZsh8whOOgD8eGCXS7n+W5sXdcA=;
	b=/vikD0VfuaOxxdzNbJVoOu/JZC0EMTo22rGr1UQ1TmDaytA7G43BpVG/d3ULcLhiXfjMdc
	XyaJ7RZCoaSVdkAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3022E1344F;
	Tue, 15 Dec 2026 18:07:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yWbsCP2BIWvUawAAD6G6ig
	(envelope-from <dsterba@suse.cz>); Tue, 15 Dec 2026 18:07:57 +0000
Date: Tue, 15 Dec 2026 19:07:55 +0100
From: David Sterba <dsterba@suse.cz>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: kernel test robot <yi1.lai@intel.com>, oe-lkp@lists.linux.dev,
	lkp@intel.com, linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>, llvm@lists.linux.dev
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past
 a queued writer
Message-ID: <20261215180755.GA1008238@suse.cz>
Reply-To: dsterba@suse.cz
References: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
 <202612080935.7463565b-lkp@intel.com>
 <axf1QXPmOhWJg5UA@gremlin>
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
In-Reply-To: <axf1QXPmOhWJg5UA@gremlin>
User-Agent: Mutt/1.5.23.1-rc1 (2014-03-12)
X-Spamd-Result: default: False [-13.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	HAS_REPLYTO(0.30)[dsterba@suse.cz];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	REPLYTO_ADDR_EQ_FROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.00
X-Spam-Flag: NO
X-Spam-Level: 

On Tue, Dec 08, 2026 at 12:35:54PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 08, 2026 at 10:57:05AM +0800, kernel test robot wrote:
> > 05441d697f7f9a92 38bd80d9177fe074c62293387f2
> > ---------------- ---------------------------
> >          %stddev     %change         %stddev
> >              \          |                \
> >     441.35 ±  6%     -10.6%     394.54        fxmark.ssd_btrfs_DWAL_128_directio.iowait_sec
> >       6.98 ±  6%     -10.6%       6.24        fxmark.ssd_btrfs_DWAL_128_directio.iowait_util
> >       9.31           -10.3%       8.35 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_sec
> >       0.15           -10.3%       0.13 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_util
> >       1.50           -21.4%       1.18        fxmark.ssd_btrfs_DWAL_128_directio.softirq_sec
> >       0.02           -21.4%       0.02        fxmark.ssd_btrfs_DWAL_128_directio.softirq_util
> >    1395077           -31.0%     962636 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works
> >      27859           -31.0%      19209 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works/sec
> >      32961 ±  5%     -42.5%      18968 ±  7%  fxmark.time.file_system_outputs
> >       8165 ±  5%     -24.5%       6164 ± 12%  fxmark.time.voluntary_context_switches
> 
> The bigger deltas seem scheduling-related?
> 
> The fact that I can't even get this test to even delta on this _at all_ let
> alone this much makes me wonder if there's something else at play here.
> 
> I do note that btrfs seems to be relying on rwsem implementation details
> though (!)- 'The rwsem implementation does opportunistic spinning which
> reduces number of * times the locking task needs to sleep.' - which seems
> to not be a great strategy.

We used to have own locking primitive for b-tree nodes which did more
than spinning (reader preference, recursive). Removed in 196d59ab9ccc97
("btrfs: switch extent buffer tree lock to rw_semaphore") with
explanation. The switch to common locking was desirable for many reasons
and the optimistic spinning is the only thing we rely on. In general a
heavy seamphore does not need to go to sleep for possibly short locked
sections, which we do have and I guess many other subsystems too.

I do not see it as implementation detail but semantics of the locks, a
soft promise that short locked sections will not cause sleep and
potential delays or latency spikes. An implementation detail would be
something like how long it will spin and such.
