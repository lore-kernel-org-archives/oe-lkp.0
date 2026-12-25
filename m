Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217869;
	b=qddunaAGncW7Wpl1buo2dNJg9Tg1CcGyz18iA78A3n0r4ivzso58EK5cvW9aR8qaTMvT
	 3tjwbQxLGy+dyhBElQfh1yHlrVp7eJt8m6shVgl1V/CC1I4FqcnKTANFLv8TseH4nPtIP
	 E4wNJjDF+EqYBRRY0mup94Bt9Q66eYjUzFO5XTqN+LWw5wvGLDcaFzsepCXZfNM0ThUnV
	 emzcnS9gQRCBLHz/KE25/wmqLv619zwOTYgr9ty5KTvyDbvOcmzwkrv5Qt/lRqSbbEJnI
	 QJpkb49dkGYbg14akzMaqHRL5OsXtXe2F64KQ/ZE/uGPv84lNzGxSr1WWetULpkgKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217869;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kDQnmTgLAh4qrDhre+H0i2BvYY3qs46lViehju+0WqE=;
	b=Di4RLtemQMQ8ajjniafLbLQUNbGQP5K+F4v1nayVCvZauOtJk48LjPGurpgBKeDgQztu
	 xKI4d/1jk8LHHzU79xeXEUv5QYgYFbBDfwwHvXm4Ol1mXpHi3nJyOsH9Ma3J4ouNaRaQ8
	 ivb/6z3A6bdnh84SW0lnyPNPW4HzdagU6OGqadHrvOhGuAVDi7NynTyXDOgTHYbTVBXrs
	 8kupBHmM+yk01q2OHHk1+mSFFs+8r/rdRBbBx1HJKKcDURCg8HJ1TP1gwMMfkrAfV466d
	 C/pe+xPfGC620vlX5lXNLIPzz5Nmnl+IY1oxhgib6uwyWd9LTUCgVpP4fr1N3WwcI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=xGJYCZ7P;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74299606A322
	for <oe-lkp@lists.linux.dev>; Fri, 25 Dec 2026 16:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74299606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=xGJYCZ7P
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xh8bs-00000005KkA-0hGw;
	Fri, 25 Dec 2026 17:57:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=kDQnmTgLAh4qrDhre+H0i2BvYY3qs46lViehju+0WqE=; t=1798217860; x=1799427460; 
	b=xGJYCZ7PwYJlDUJfdCzn8WI5vn8ovZvC/5U1mUhbZ3FinVoPGkHfehOwxSG9WF7OmPbAlinxuD8
	s3tTXQ6YRQeOw1uBRnsv2tsMrH8oBfwANJjRpGd23/U0GdVNK5XQMJqzqVZDnYzbB6eZYxk+4ecmZ
	wJo1bzXEOmy6ZQosjFweqplsAA2KfivsWLSCOrrd85DScFiBB3SBlwWp8ze+kVvZoxqY4RcTubyOi
	Stv1TY2k+/PxPj75ocfbAJaL6OFSvT8nny8uPTrbylaRai9zxwififnLMWIct8/Nwe7ucIB0Uw02i
	YDk0k58DMCZM8o01EYrOpwFMsADfR8PYaWCA==;
Date: Fri, 25 Dec 2026 17:57:19 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Asaf Nuri =?UTF-8?B?QmVydGl6bGlvxJ9sdQ==?= <asafbertizlioglu@gmail.com>
Cc: linux@roeck-us.net, yi1.lai@intel.com, lkp@intel.com,
 oe-lkp@lists.linux.dev, michielvanbeers@gmail.com, pmazzini@gmail.com,
 git@hrdl.eu, antoine@ayakael.net, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: Add consumer interface
Message-ID: <20261225175719.140cfbe0@kemnade.info>
In-Reply-To: <20261225130416.509600-1-asafbertizlioglu@gmail.com>
References: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info>
	<20261225160117.6ef938ba-lkp@intel.com>
	<20261225130416.509600-1-asafbertizlioglu@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 25 Dec 2026 16:04:16 +0300
Asaf Nuri Bertizlio=C4=9Flu <asafbertizlioglu@gmail.com> wrote:

> Hi Andreas,
>=20
> On Fri, 25 Dec 2026 16:17:18 +0800, kernel test robot wrote:
> > kernel test robot noticed "BUG:KASAN:slab-use-after-free_in_mutex_lock"=
 on: =20
> [...]
> >  hwmon_device_unregister (linux/mutex.h:253 hwmon/hwmon.c:1299)
> >  coretemp_cpu_offline (hwmon/coretemp.c:784) coretemp =20
> [...]
> > Freed by task 1370: =20
> [...]
> >  kfree (linux/kasan.h:239 slub.c:2780 slub.c:6637 slub.c:6930)
> >  device_release (base/core.c:2640)
> >  kobject_cleanup (kobject.c:689)
> >  hwmon_device_unregister (hwmon/hwmon.c:1288) =20
>=20
> The new block at the end of hwmon_device_unregister() takes
> hwdev->lock after device_unregister(). If nothing else holds a
> reference to the hwmon device, device_unregister() drops the last
> one, hwmon_dev_release() frees hwdev, and the following
> guard(mutex)(&hwdev->lock) uses freed memory. The "Freed by" trace
> above is that path.
>=20
> coretemp hits it when the last housekeeping CPU of a die goes offline
> (and on module unload), but it is not specific to coretemp: any driver
> that reaches hwmon_device_unregister(), including devm users via
> devm_hwmon_release(), can hit it if the device is freed before the
> mutex is released.
>=20
> Taking a reference for the duration fixes it for me, e.g.:
>=20
> 	get_device(dev);
> 	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) =3D=3D 1)) {
> 		device_unregister(dev);
> 		...
> 	}
>=20
> 	scoped_guard(mutex, &hwdev->lock)
> 		hwdev->chip =3D NULL;
> 	put_device(dev);
>=20
seems like a convincing solution. But it seems that the whole problem gets
solved by using a hwmon -> iio bridge, so I will not improve this patchset
unless that bridge approach gets rejected.

> I reproduced this in a two-socket QEMU guest with KASAN by taking the
> CPUs of the second socket offline, and by reloading the module. QEMU
> has no thermal MSRs, so I used a coretemp build changed to return
> fixed readings. The KASAN reports are gone with the change above.
>=20
> Clearing hwdev->chip before device_unregister() looks simpler, but
> the thermal zone callbacks and pec_store() still dereference
> hwdev->chip until the zones and the pec attribute are removed inside
> device_unregister().
>=20
yes, that was the intention to put it after unregister, just somehow assumed
that a reference is still there (which would be the case if there is a cons=
umer).

Regards,
Andreas
