Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203877;
	b=0Zf6K8YB9Jpuf8NSVsG4CLT5gmpVxkctniSdGFPYuSqxg2XlWxl7MZqTkSdRvhYVD6rp
	 3zIXNYIYQqqBN3FPykjGnrwKfxMtonP344b38HaM975mns09QWM2dhQws4dkn5PoGDdUp
	 mgH+DRbkK5MiWPQ2USc5QG+nwFtknj7hxWZCzEO0zoOMjrHDgdySTxJCNEQJg+ougEBAp
	 hTjHbBh5McxsuaM6LL5/l1ZFOMN/rk7JWkCAleUW8OsZwttytwM5167HthzQ+x7EATOhj
	 4AhHrAeYJPhZSsw4i7mi9KbcTRyqqNV6uGmETPXV7TIDv+qNihsix4ENxP+XuJOFw+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=av4ilhGO7MaIjflBRCjNZtzDB7KKLlnK4WaNs0FLnJU=;
	b=zi/+GTiXwRGR+U0DzogrYV6Eca699R+PjAvANvYIVTHZNxgGQMDBbuGjBxoiMfGIp705
	 EsLL96GX02YYEnTwG0iSyRJgtacqk61dDZmHwbMCcwFjwDkwSgxAesPiR5HqlgFnyRLn5
	 3DwRAo7IjkYrfN5VSDmFY873iZP8qxhqDUV+a7bs/l89OyxdCipFMDJDUZzIDI39lxuF/
	 oj9ISsu2qiBGuBBJJd/t95N0lj/xCA8VCSIHZJVt9l7JR/RPPWOM4iY/jlMCrjaGNNSeq
	 bP0a7rv4HoCPbrbHqeH3XVG5JL9VQmEck3aFNRx7RnsVPFVlWBygJnxE2Sd7Mman7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAWrqP+v;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AFB606A31A
	for <oe-lkp@lists.linux.dev>; Fri, 25 Dec 2026 13:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAWrqP+v
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd84544573so24659345e9.0
        for <oe-lkp@lists.linux.dev>; Fri, 25 Dec 2026 05:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203876; x=1798808676; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=av4ilhGO7MaIjflBRCjNZtzDB7KKLlnK4WaNs0FLnJU=;
        b=SAWrqP+vHYb2jVK0SCOoE+xrIQH8eA9/jq5G0FlwyaABwzGxbOXExdz82gK8BwZZ7Q
         Jsf5uebUHDTrStd6UNwdNOvCIl6LScAKb6Sf47exx2PTdfvVUpvtuKlBMYrwHYME0IHI
         qIJNVhjC+oLGsWbXBG6xQuxEdnd5n3+4QdxtBmsJyYZmC80oMTvT2Ox4FCKI9Aydaz/y
         Of83VFiw6yOjVuOAWf5Lpok2LDaAnYsDSM3CokBQBtJbhaZx20yAInRSfjsnX3AqJUB3
         0IDcawpLgJlMza7KMpfwONmKZfX5NCP+ZXoCa7Kl67+Cmv5bV+vnV5poOpIRNlSR2WQy
         IMuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203876; x=1798808676;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=av4ilhGO7MaIjflBRCjNZtzDB7KKLlnK4WaNs0FLnJU=;
        b=CaXXNbXjixlb8Fp81adyQ65eYjf2n4sc2/dBlzZMJT77DtAUcTcDdZxUQSzjJ8OVoa
         Il43cfI3DkU0P1VlSNafTOrPPN7NFEjqtL2r+Eb8tJORiLPWm6i2xBikuqYmH/5sU/Jj
         Hq2nljV1Y58sapFdcAOf3Pf9jimkk9f5Rej4uAGrzsg2OM3fvGuGCI5RCng6NACGvssb
         kozbo6NTgGPPSwQJFI7OtjFokoqH9NXMNIJkNJeiyrHo1nUDZcWkUxC/7t4sao4UqQ/q
         eCICAg9UOyjLXrL9sy9AAQOnfGDhN4xXR7zaltsF4B1XAbejRrNTZY6Y2ONbEJp0eT2f
         s4zg==
X-Forwarded-Encrypted: i=1; AL+hErEFdZoDbunc8IV0KzWsjulxGseBZllSey8kCnG+bIrRIJ+lHsUYy7hz6evTpsMlnGLt4rqiN8E=@lists.linux.dev
X-Gm-Message-State: AB4q+uHnpN9tnSb7ACyWilVS8yE5y3l6nRrsuGzTm81rtjlUvylavrUV
	Pc9Av5o5Va2zdlIwriWgr+ALgTwprfOSxzYkaEbNmBuR+f9bzpZBVXdd
X-Gm-Gg: AZFdTZe6Gqo/SZkLQJpDwhgHfKfarmzwyC4nNAH0LV4wiRYm/ZsWe9MFso8GPeF3dF/
	NbKFcJicxt4anUf47s/yzVqU5uSy+6qqy3AEdXkF5o+QtXEITRh/h+Rd3BWir1vLt1LXEKEnV1q
	NoIYHaWxA0OWQXF6/g1n2cnRnFS5WN6aF0uldPnJdyyfR3dL8sl/WC9xlGIYhb5cGbV7aYFmqiT
	cQaHWkl9SZR1ny23Qad5N41habCjlMr67Nj/+p2/pT9gTHxDuS9yiDJuUW5Rfjtba37y2IROEHP
	3ceAV+1PPCRCfaDX+HcnIH37DJFjgGTq1LPrRwHpYrjhm2feGaKvqG9FG3QiNeb47CKKHpvo+pK
	obEUdST1MFmOFPnRowhncSwACCBiRrxzVn/dzbH5jJvGEQkZ3MuljmxPHBG5m+JOTJEObWO4aj1
	yhxbJKJRA+USTyM2qCRLVv5wlkNvdsYcxxRIcynbK68n65OObGQcEIxFkhjK8yKBlIDGF71fHTm
	Ub2gCHlsthFj1pKYg1bslKK3wejUb+sjBAWrt0/sx+UpJiqB5keC5NSvfeLTNEShURAYMhkg2jb
	Xph2ilIWJWOcdi9JGeMWGMUVGrc+OEEG+zlnLB3gJiwmEpfo96ovE4I=
X-Received: by 2002:a05:600c:a00c:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdcf8b88bfmr197270845e9.27.1798203875465;
        Fri, 25 Dec 2026 05:04:35 -0800 (PST)
Received: from CachyOS ([85.153.238.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm439982565e9.1.2026.12.25.05.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:04:35 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: andreas@kemnade.info
Cc: linux@roeck-us.net,
	yi1.lai@intel.com,
	lkp@intel.com,
	oe-lkp@lists.linux.dev,
	michielvanbeers@gmail.com,
	pmazzini@gmail.com,
	git@hrdl.eu,
	antoine@ayakael.net,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: Add consumer interface
Date: Fri, 25 Dec 2026 16:04:16 +0300
Message-ID: <20261225130416.509600-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225160117.6ef938ba-lkp@intel.com>
References: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info> <20261225160117.6ef938ba-lkp@intel.com>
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
Content-Transfer-Encoding: 8bit

Hi Andreas,

On Fri, 25 Dec 2026 16:17:18 +0800, kernel test robot wrote:
> kernel test robot noticed "BUG:KASAN:slab-use-after-free_in_mutex_lock" on:
[...]
>  hwmon_device_unregister (linux/mutex.h:253 hwmon/hwmon.c:1299)
>  coretemp_cpu_offline (hwmon/coretemp.c:784) coretemp
[...]
> Freed by task 1370:
[...]
>  kfree (linux/kasan.h:239 slub.c:2780 slub.c:6637 slub.c:6930)
>  device_release (base/core.c:2640)
>  kobject_cleanup (kobject.c:689)
>  hwmon_device_unregister (hwmon/hwmon.c:1288)

The new block at the end of hwmon_device_unregister() takes
hwdev->lock after device_unregister(). If nothing else holds a
reference to the hwmon device, device_unregister() drops the last
one, hwmon_dev_release() frees hwdev, and the following
guard(mutex)(&hwdev->lock) uses freed memory. The "Freed by" trace
above is that path.

coretemp hits it when the last housekeeping CPU of a die goes offline
(and on module unload), but it is not specific to coretemp: any driver
that reaches hwmon_device_unregister(), including devm users via
devm_hwmon_release(), can hit it if the device is freed before the
mutex is released.

Taking a reference for the duration fixes it for me, e.g.:

	get_device(dev);
	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) == 1)) {
		device_unregister(dev);
		...
	}

	scoped_guard(mutex, &hwdev->lock)
		hwdev->chip = NULL;
	put_device(dev);

I reproduced this in a two-socket QEMU guest with KASAN by taking the
CPUs of the second socket offline, and by reloading the module. QEMU
has no thermal MSRs, so I used a coretemp build changed to return
fixed readings. The KASAN reports are gone with the change above.

Clearing hwdev->chip before device_unregister() looks simpler, but
the thermal zone callbacks and pec_store() still dereference
hwdev->chip until the zones and the pec attribute are removed inside
device_unregister().

Thanks,
Asaf
