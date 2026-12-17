Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521206;
	b=g/xgzJ45VJR6XUedX/itQHd8+3qr3wPKdV4pp6JHbZaB69g1KuebTbzOoXlDQg98Rwn3
	 le8BWH+8OsmqpKnEM/4dPEv7ATSiVh4KgxMQ4gavTVh5iJYV7ev5YRg2E/FJDtRS5ip+e
	 IPZ+MdkspzftBrBqx5FZuD4AcoOoQhCasUenA3gtgVKG4ucvJSuLNpxKCZbSHkD81GRUo
	 dJmtLBkGiyhhH/NH406J3wfF3sJGOtSrs0eJsz/nVhE071Y2gnbohSQgKCpPfoBdfbEeU
	 ZheaaTmq1VgXVp4hxJwKuoWmNIoa9uNtRpMuHzpkC+MrWH93lJbg860xMso6QoiDs2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7RWAbaDmq8Tl3EZbIu9DAtcjv1goHwjFvfPysdQrjlg=;
	b=GDYhhSPNCR3ce1yxyzmHkF1BgG1/b9gD4cuNxA5fS9XbOwri8dGfoGkdX3Rt+l+DE+XJ
	 k4+DrDaMk1SayRep7JP32MN9dVci/s2hvWY6p8oLghutKImpCoqxFx6OaIzKKbWyKIvWR
	 L8C1hsX5IHmhXYbYC4po/Rg05RNgxbQ2Lz7WI9BnNAQFAt4ltfkZZUmM0GAJ2CoJYeyNx
	 HmrUFSjE/g/aeIIE2Q49kFV0bU7S/PxCz0FUQ4J/ewbrKTJFaHtWafwzk88qoLESZ6lMo
	 YvSnYe7D2QVJzf8KCQbL2aMVgLhO07Prs0nnDuFX5AYgfHWsJ4kuToFaDsQy1JFKlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=haaJ7Yw3;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE4B606A323
	for <oe-lkp@lists.linux.dev>; Thu, 17 Dec 2026 15:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE4B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=haaJ7Yw3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7373205e9.0
        for <oe-lkp@lists.linux.dev>; Thu, 17 Dec 2026 07:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521204; x=1798126004; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7RWAbaDmq8Tl3EZbIu9DAtcjv1goHwjFvfPysdQrjlg=;
        b=haaJ7Yw3PlhpwX8EkroQOpqNR7HyIvBGHhNpcxNxjgrCMbenLPkrZaocXSBPumjYsa
         BkhdE8FJnBWCR5FCm1U/GUhFpaS8BHYjj0ATwajH1fzItMHdRTuUuo+aG7d5uDWmCU1s
         MVVPxj/ERFdCsuEZ6WAEEqwt1s6517rxVDuowkLaHgQqVewbdE/LU1uTD9Nrx8KSbc6R
         8ZjH3qoPFS/l+5F9jiziQyW31eABnObwK/asg+PQxEH9F/cp2Xwk885lS0fGwQK1oFAF
         EUG2IzVg8c8hoRRjkIPFCLF/GRuznknTp6QydD3Yd73Bhr1U78igCwU5L/KbyPw6SItO
         W26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521204; x=1798126004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RWAbaDmq8Tl3EZbIu9DAtcjv1goHwjFvfPysdQrjlg=;
        b=gTBZn0IedaL85NT70tlvMDUfzzf7jTwlPmwWL7LdN0v8+9Lmc3JjXQQK+xmv3iZHv6
         pK7miDl965mFeZu6IzlKRy5dVyoPd0hRMsDrhzggG9/lIN7wG86LdIDaBBt9uM0tDjHP
         bQGBSOrFYCX+w+d2OHmoeyeW3HutaryKMNsgY1Tr+p5C2zZ8SCMRPH0QIJ26CcVKEgnK
         zqgPqUTTyu7/OGqcjE9S2XXQn4S5LIn8WNABY/DwVoMAvRMVWwi6pQrK7QN4U0GBgAaq
         ctUzlmVcw9NZiTb4Xd0LxibuYXQnDHjkjaBz0B0ecRA9PL8BPwyLZYtDPBKYYIGmGa2+
         AlSA==
X-Forwarded-Encrypted: i=1; AL+hErEUEJ6Z1xRyoHCdoknGyih3eyu78CWNMLNyqYXovnNLFQlHqkWabxC9K48EndmkagksZXZIZlk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFrqd2+YiecMgvExXINd94Ao7ZRTtHcFEg8yjuVYC18DOdR7IBu
	mBvwAQ7JZ+xfOLugZ0+Pd9gGGkiwwuI8CoeF4JrNjnnGtndv5jcMYd7Z
X-Gm-Gg: AZFdTZfCciH2fUqVJYZXKG9zzW/33VCjsFaPt54Il6Tyl3YVR7vRaimZjLlBiUOlXBQ
	lOKjajDeOpu6pYBI8VZyCwM5Qpe2LKbgpDrBgXbDq1QWTLqMLA8Sgf/rV1PEoCExsRgPv0Iy3Pr
	EbXS9QLCOskK+pbuQKprKKgqAWIpHqBcn2HpqwwmoK38lKdIc6HG4jHpDjDQ6TJvEbP0O+JNlCs
	Wbrh2YSekiq2AE52QOFQ3cqh/E7VUz+oEfleJKj/1cJkMo1MB2B6uD/BOaTihFb1xwSB8V1iBQ2
	XaugAgY0E89rFn2uxGAJJb4mDT53mv4RI9TojzMVsQ3mitnX6zPYOUEtax8n4x4f4XMuBxiFtsK
	sNtJDvmnHxPKclkjMQw0pdAHKNyFaQ+X33u8MTS/qdof9HsfXQmph9ckccWUZQlqHVrnLc8K1rn
	aP2deofWeSc2STpTOZ0rwqfY7E+fI2wTRIOjpLSN5nXcvV5fKY0Q0SqFNYQoLkDTqI6wje6kEU1
	dHpzSnSaXa8HOEHM+XDfrxpFAvcfpg+ITh1Nxc+PX98OW5rBBCTRD/C2YVl51a15cVC6gRmlsRZ
	10/ZY0UfOHtnR3IA8TlfmQXSIj2JH9tgsDbM7hPCCi4zWDw8qz8Tyv+L9gzeuFLEVAYt9Mk+t38
	2M2bNdv5S7IfCkUoWdycKZhIZCrp914JuOXKs+sEUHQfO+aHAuJdnf+im
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr41798615e9.9.1797521203749;
        Thu, 17 Dec 2026 07:26:43 -0800 (PST)
Received: from f (cst-prg-93-56.cust.vodafone.cz. [46.135.93.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm207271215e9.5.2026.12.17.07.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:26:42 -0800 (PST)
Date: Thu, 17 Dec 2026 16:26:37 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: jvozar@redhat.com
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, kernel test robot <oliver.sang@intel.com>, 
	oe-lkp@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipc: reduce false sharing between msgctl() and
 msgsnd()/msgrcv()
Message-ID: <odzwmmyn5wiu6uvdcxzpswgvo4g3ww73dhd2ig6lzdy5kuboes@rcslyfclbk4d>
References: <20261217-ipc-false-sharing-v1-1-d08d73541dbb@redhat.com>
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-ipc-false-sharing-v1-1-d08d73541dbb@redhat.com>

On Thu, Dec 17, 2026 at 01:02:04AM +0100, Jiri Vozar via B4 Relay wrote:
> From: Jiri Vozar <jvozar@redhat.com>
> 
> Two kernel test robot reports show large drops in stress-ng's msg
> stressor (-17.7%, -29.1%), bisected to commits that do not touch
> ipc [1][2]:
>  - commit 21c38a3bd4ee ("cgroup/rstat: add cgroup_rstat_cpu_lock helpers and tracepoints")
>  - commit 4fe985292709 ("rhashtable: Bounce deferred worker kick through irq_work")
> 
> The second one reproduces here (about -3%, see below), and the cause is
> the layout of struct ipc_namespace. The first one was put down to code
> alignment at the time and has not been re-tested here.
> 
[snip]
> 
> Results on a 2-socket AMD EPYC 7702 (256 CPUs), RHEL 9 config +
> olddefconfig, stress-ng V0.21.03:
>   stress-ng --msg 128 --oomable --metrics-brief --no-rand-seed -t 23
> "rhashtable" is the commit above, "parent" is its parent. bogo-ops/s is
> the median of 5 runs, averaged over 2 boots per kernel, booted in ABBA
> order; ctxsw/s (the system-wide context switch rate) is averaged the
> same way:
> 
>   tree                   without patch       with patch
>                          ops/s     ctxsw/s   ops/s     ctxsw/s  change
>   parent                 13.370M   614k      13.425M   544k     +0.4%
>   rhashtable             12.975M   659k      13.480M   559k     +3.9%
>   v7.4-rc6               12.915M   707k      13.535M   593k     +4.8%
> 
> Without the patch, the rhashtable commit costs 3.0% on this machine (the
> robot measured 29.1% on an Emerald Rapids machine with 256 CPUs). With
> the patch, the three trees are within 1% of each other. The parent's
> throughput moves by only +0.4%, but its context switch rate drops by
> 11%. For the msg fields the parent row isolates the counter alignment,
> because its rwsem and idr root pointer were already on separate lines.
> 

The kernel (or rather rwsem implementation) is not in shape where this
can be sensibly done.

I remember looking into this due to an unrelated commit regressing ipc
in stress-ng.

I refer you to the following:
https://lore.kernel.org/linux-mm/ek7v5vxht56g77kbojo35eqdcqdmxjvguf3tp5wnfydopbthb2@xie6b7r53ote/

Short version is that behavior of rwsems when faced with contention on
read vs write locking is highly sensitive to timing, where getting
unlucky enough will utterly shaft throughput by forcing waiters to stop
spinning.

The unlucky timing will differ between uarchs and thread counts and most
importantly can change over time as the ipc code itself gets modified.

As a result what you can clocked as a win in the bench may turn into a
regression later.

Someone(tm) needs to sanitize rwsem behavior and/or get rid of read
locking in the ipc path to dodge the problem. Only then one can be
confident in messing with alignment/ordering in ipc data structs.

So I don't believe the patch is justifiable at this time.
