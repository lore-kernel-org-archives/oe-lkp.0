Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446861;
	b=fkysgS3ZjlV+o6Iz095nJKf4gd4MmBktb7zv79hyToQOIcsHqk5NB6ZoBkjBRvex/i/e
	 y27D1GNAUz/e1O9R2Eh/JmLMRy2nb1vOpJBiODR8VdgFMbFcqIQOV1PIHLnTR29Ri8EmG
	 LmDQWNun2HNSKorNWn/7Zu9W/7pFJD+KVecU73Jis4g+SX8wytJQ4pgYuwqRlQ+MgvFmc
	 M+p2lRM/5QmrpGOSVs/uOkgtorIMDSD2KuSeNJ4NzD/1vjTlFp8fo09itUbM9DbIktqSG
	 YzAUt21zPXIsrW7K4synyntgQIdIaeXV+QPJHpsYQDuHvcGc1kGj4PkLAB5/oZQpsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q5F9d9w93KGe+EL4LCTGbyn03JUz96I6TsmEU9be6ts=;
	b=Op7wHoqO2VtJ5QipzgGNMxl8cFIv3jH1eB42YGSwv4PQg9WeLuRlQPIjDQ6L+4hGP8Tv
	 063FOaPeslswNZh6zpEV06G871dRfZkLoQ2LbSpl+dW0sZTe3lwDP/DgrNL0imOSZL66o
	 7Eir6sNbFwFOD9GDtroqgNtN6CUx4xi37Gja/D6zoJHGIJx6e8msLiH2xNnPe1JIbcpQO
	 BXO2NQnztOuHfYqJZXOeCY4ZfW8ve9XaDHoLlLk+qh2eZMImn3dZBpcBHAA/da+XWoyK2
	 Ix92EH+a1L/TKI3a2/L3SsQUtWoDWAhdc3aVGmE2a9VkLM7MPMxLamXDkDEBhlMBmHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKF1us6z;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAB6606A31F
	for <oe-lkp@lists.linux.dev>; Mon, 28 Dec 2026 08:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKF1us6z
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso2252465e9.0
        for <oe-lkp@lists.linux.dev>; Mon, 28 Dec 2026 00:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446859; x=1799051659; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5F9d9w93KGe+EL4LCTGbyn03JUz96I6TsmEU9be6ts=;
        b=lKF1us6zgT0OhlWS7zv7P5VRl4Cm9LjdmokpXIKGEow/b8l5z1nLGASEiJNoisayPY
         F/2mkWwA2Nmjv8eWetYI0J9kYwgWxmAXrDjTApHXqCugvOt8cbSbQb3yIDulpe7sZwcM
         B2DNUmeD1aXksW0E6THLNETNLe579bFp2gxA4nh11svzqHzZytI9qDCoWYoc5lNNEJe0
         2zC9sCxpzs9OcoNN0OYgxqjoY8vOUFy6Wl5Jlx3OUIHQr++dwDFcJYVv+U0OtJ+cvwCy
         khPehrTWpd7XuqoH23Pchdzb7/WL4O39ligcrcTb80cnXhMsK4rnlHrzO/eCkqVKYFfO
         iDcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446859; x=1799051659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5F9d9w93KGe+EL4LCTGbyn03JUz96I6TsmEU9be6ts=;
        b=HSoonDmstvvS4YRTznlJ69tJ1uloQ6/jKEZrxa/yuBcp0YSN/gU6yawSDzgaE1wwjv
         WkgvKvTDpPmZXbOO+2fbsbtGrul5BDALev8jxO4BZUSArSrfRvn3DRKNWWQcGE1QwD2R
         ELlhrToFIlp9hoU69zXEZzNz+ecPAXdmjoJi0x0CrCOK9eL5CMgKeJJGGJLGK9alN7zv
         g6ZXfUUi5j4Lx0vBCOBiNvya2M62QUS5VSF8u/0UzYRunN/LIWSMgaSeBmfp2JDD/jFs
         V80GDeQtoNoAfJvEvY9oyCSAk3Dk/vQIFlXDurlr1WTe1ReM0VlaeEHCQyZpknzt0f8b
         DyAQ==
X-Forwarded-Encrypted: i=1; AL+hErETLWzaT0gwxxzDl8Ts7guf0yBQFdahsEB55UiN4x29ufPDsyFG6xkFLsH++j/yCaGOo4BlvKk=@lists.linux.dev
X-Gm-Message-State: AB4q+uE7kZnSvqi5nd6eryfB/P+6ZSqfcxJQMyV1Ih0AT/7CBWedPm6z
	K/qkbzvPG1crwZnUr0Fz2PvNF1XOrcL6DK8iEiBOqu2C15B9RUdRhz1e
X-Gm-Gg: AZFdTZfzqIjRXgnu40sxbdgej2PLqwg/QWlH9nAodUfLTvImIHGxMOutD01d43uglgE
	D2XkUs2JzUxLHLt2DQidbbiEAYnP5ypIGlc6gzqciguQ2ILOdurbDyOxp3Vn57zSulPdQvP+Dwu
	pHfbd/OQIi5SMWvjAM2BbghUbZG87goJE2XyroRfcAjpFz6pejDOMnW4BDQV4PjqzR6079Pgk0I
	/PFu+IBFEIHLnkVe04w1dsqew9jhLLIghwW/L3O+zEJ4MbSZFjPdBY6J7+PpADankZ8G0l1TPjx
	OYPRLaDoYyCa3MZnB0PFEj4Uv/oMl+pNRnRMjCeq658CN1zWlJ8HVIiSrvx1akSfwEpoRE/Eaz6
	wLGCv4W9fkn0FgdUholwwswBU/nOnf/7iFa9TlwI0RS/is35qI1SEzqQDerLJ6mH0pgUBYxDpCz
	1/vllZ2jS7VVe6IczxTkz94DrETy+ExAk+9+O6xbSziG8uNoVyNWIeRpMN3G67IwZ2IukX4gYJD
	fNFaEUyZ5rt9d/8aXb9YLLVeTZQ9GJyjI8T9/+Gmp+EdDDHFxKXDg0VDdYyeZc+sGQFXQajmvz6
	oU76sHZRu2wjQL7zbsVgs2rUn1HfY+bNulcAcyrGS5LozRBGCWhWWPygdp1ZjMkMx4AsMuKly4n
	v69hLKXdpuHpaxT0GoacCFW/giMUrm0XDD94=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr323006305e9.6.1798446858798;
        Mon, 28 Dec 2026 00:34:18 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm740606085e9.13.2026.12.28.00.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:34:18 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: ltp@lists.linux.it
Cc: pvorel@suse.cz,
	xuyang2018.jy@fujitsu.com,
	yi1.lai@intel.com,
	lkp@intel.com,
	oe-lkp@lists.linux.dev,
	brauner@kernel.org,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH] syscalls/pidfd_getfd02: Use an invalid flags value that stays invalid
Date: Mon, 28 Dec 2026 08:34:15 +0000
Message-ID: <20261228083415.140183-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: oe-lkp@lists.linux.dev
List-Id: <oe-lkp.lists.linux.dev>
List-Post: <mailto:oe-lkp@lists.linux.dev>
List-Help: <mailto:oe-lkp+help@lists.linux.dev>
List-Subscribe: <mailto:oe-lkp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-lkp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-lkp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The invalid flags case passes 1 and expects EINVAL. Kernel commit
53185181cd59 ("pidfd: add PIDFD_GETFD_NO_SHARED_FILES to pidfd_getfd()")
made that bit a valid flag. As the test targets its own process, the
call now fails with ELOOP instead.

Set all bits, which is rejected with EINVAL on old and new kernels.

Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/20261228092435.5b620084-lkp@intel.com

Signed-off-by: David Carlier <devnexen@gmail.com>
---
 testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c b/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c
index a1ede7a92..ce8f9660a 100644
--- a/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c
+++ b/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c
@@ -10,7 +10,7 @@
  * - EBADF pidfd is not a valid PID file descriptor
  * - EBADF targetfd is not an open file descriptor in the process referred
  *   to by pidfd
- * - EINVAL flags is not 0
+ * - EINVAL flags contains unknown bits
  * - ESRCH the process referred to by pidfd does not exist (it has terminated
  *   and been waited on)
  * - EPERM the calling process doesn't have PTRACE_MODE_ATTACH_REALCREDS permissions
@@ -35,7 +35,7 @@ static struct tcase {
 } tcases[] = {
 	{"invalid pidfd", &invalid_pidfd, 0, 0, EBADF},
 	{"invalid targetfd", &valid_pidfd, -1, 0, EBADF},
-	{"invalid flags", &valid_pidfd, 0, 1, EINVAL},
+	{"invalid flags", &valid_pidfd, 0, -1, EINVAL},
 	{"the process referred to by pidfd doesn't exist", NULL, 0, 0, ESRCH},
 	{"lack of required permission", &valid_pidfd, 0, 0, EPERM},
 };
-- 
2.55.0

