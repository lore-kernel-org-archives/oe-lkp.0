Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451447;
	b=fp7TDrnh4melwI4KeyEJiZLM1UxNfRMZlsvGDVnHnVhdT1KJz7HNvpxhgLka2FFxWmfF
	 Dm7r17m6D6QnqF8mEgtNAOPZbdFtgO4G2StjFgs1eUgAHSIPze2vDMEA6JnM3DBCVN+Ch
	 710U087jf2BhkZuL2qW5UowFtlQ6oMoAtn8nojy4NHw9ZdLn//dGn75SrFXrzmbsYq8lB
	 kZGJsvmzLMzdevacWc662gmcf6ML34pLWp2Bl8+G4QaCWxDyV9Y/IigC7qHZtw4S7y3hr
	 d4mqH2ejiWTj3do/1NCbyAMEMVSRe5/4TAnIPHy3usOOJR7CIwjIeDmOq1kS/bOoLkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451447;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=FViUvcrayto2gemEt2JydwlmaS1MWIgHISg7qlw5vy8=;
	b=K+qIWR1ua9lnOhBw3UTrSXpVDgRioNz6F8OL0jX0DA3sraRJqlumP7uVt4dEXlDScAS8
	 Uh4PhYOJHVRaGCTvt/wm/W51SRJ/W3wZ/slR/PwqRyby0os/u+O2CnqlG1zXvKxuwD8BL
	 iYzKNTHbUVh1UHQynWlzbifgJLbf73dRRD60CvFXgGbKjKX19Z9KUt5inuibLaU+Kksw6
	 ajJNeSQil7l6aTNVxi2pVUb/M5q/ajQ1jXLTP1Dcc9DymMYzIrDKI76vsyqXOal/x3sTu
	 JoPohIXQYERSoBqS5NHavstZFu9gj3Z1Kz6it96A2YFL1XxlcqeF1Qy7AwotGiWuKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NVkDpG15;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j8rCEnOO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=SuUZZ6Sg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GXC9tYUL;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4C8606A31F
	for <oe-lkp@lists.linux.dev>; Mon, 28 Dec 2026 09:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NVkDpG15;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j8rCEnOO;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=SuUZZ6Sg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GXC9tYUL
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3643D21C91;
	Mon, 28 Dec 2026 09:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1798451444;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FViUvcrayto2gemEt2JydwlmaS1MWIgHISg7qlw5vy8=;
	b=NVkDpG15/+IpVx8XSe6YMIqO9l+dY8E8AejnQHod+pMDoI/SH+J0u/FoyCMJhguYIvLvSE
	vehhkMclltqE1ANiWqya/0n5OEYmauNUZZyN+Qngxv9gWDNBWzT+LZ4jbMzjXFlrUqJrWz
	3bctPmF8piF/FUxbmgq1Ir/0eqH/OCc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1798451444;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FViUvcrayto2gemEt2JydwlmaS1MWIgHISg7qlw5vy8=;
	b=j8rCEnOO52Z3BAWAI9+1y7NefGgY1tX5/mjqFso8dARp53RafZ4KCsvkmxL2BCluw+/whI
	G0irN3O2BJWaAuCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=SuUZZ6Sg;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=GXC9tYUL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1798451443;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FViUvcrayto2gemEt2JydwlmaS1MWIgHISg7qlw5vy8=;
	b=SuUZZ6Sgn5bhZfPaX30cn0kgWzraY1lB+Hy+MAlj/bVqW3HLv1okmO4IalOXxlFUH2ibAJ
	KGBQ4lB2ZIzGsETCkOo7QEb+F1lRLwaUaZ1i0rXrEAKbzm0D4xfhf/vZw+fTJLCAw2d3J9
	Bh5jSd1m+AXAhErWyZoOEo2mv8dNEU0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1798451443;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FViUvcrayto2gemEt2JydwlmaS1MWIgHISg7qlw5vy8=;
	b=GXC9tYULh1rGvpP0Le6Qs+H4sy5fvgkERuwnnYGCJey8DKMcZ96wfBALBzksWa/A74SihL
	W+jISFWpBHEPrPDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6356D1344F;
	Mon, 28 Dec 2026 09:50:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 58LhB/IwMmtpUAAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Mon, 28 Dec 2026 09:50:42 +0000
Date: Mon, 28 Dec 2026 10:50:32 +0100
From: Petr Vorel <pvorel@suse.cz>
To: David Carlier <devnexen@gmail.com>
Cc: ltp@lists.linux.it, xuyang2018.jy@fujitsu.com, yi1.lai@intel.com,
	lkp@intel.com, oe-lkp@lists.linux.dev, brauner@kernel.org
Subject: Re: [PATCH] syscalls/pidfd_getfd02: Use an invalid flags value that
 stays invalid
Message-ID: <20261228095032.GA268565@pevik>
Reply-To: Petr Vorel <pvorel@suse.cz>
References: <20261228083415.140183-1-devnexen@gmail.com>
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
In-Reply-To: <20261228083415.140183-1-devnexen@gmail.com>
X-Spamd-Result: default: False [-12.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	HAS_REPLYTO(0.30)[pvorel@suse.cz];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:replyto,intel.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCPT_COUNT_SEVEN(0.00)[7];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	REPLYTO_EQ_FROM(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.71
X-Spam-Level: 
X-Rspamd-Queue-Id: 3643D21C91
X-Spam-Flag: NO

Hi David,

> The invalid flags case passes 1 and expects EINVAL. Kernel commit
> 53185181cd59 ("pidfd: add PIDFD_GETFD_NO_SHARED_FILES to pidfd_getfd()")
> made that bit a valid flag. As the test targets its own process, the
> call now fails with ELOOP instead.

> Set all bits, which is rejected with EINVAL on old and new kernels.

> Reported-by: kernel test robot <yi1.lai@intel.com>
> Closes: https://lore.kernel.org/oe-lkp/20261228092435.5b620084-lkp@intel.com

Thanks for your fix, merged.

FYI LTP ML requires subscription for posting, I added your mail into allowed
senders.

Kind regards,
Petr
