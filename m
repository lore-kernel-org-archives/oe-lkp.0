Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.0.225.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720440;
	b=hkKKnc7p/CDfYsBqMIrG89RINsgULeDuAr2nqosbIlEsuz66CE5gNrzbxlRUwsPqOtqx
	 MUyn7xtIAlq81XjFebDbGGWzbwWdw1gmoP7sjOBSTLxvzad5ao6ot5AiwIUyZsQdGKbhp
	 u6BPrWq6E/mKTcWotU+PS0Dd1DFQcRKpn9aN1MX9alhNZ7M41sCSFEut65gpVNkSMPGmH
	 3MhUEnPxC03QX4hVE/nG6ZPHyP73Kf24rE9CTMx3b1Vch2EqtHoA6MCxIRULqp0f5CEB/
	 MCx44euBlxJqCaEnt38Jv+eBG2mU1ia/K+oG458lDhkLcCezYDRhGMesHRmRyHscMBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720440;
	h=DMARC-Filter:Received:Received:Received:X-Eyou-Smtpauth:
	 X-Eyou-EnvelopeSender:X-Eyou-From:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Eyou-Sender;
	bh=OmKg7mHjz/fgQjZKfWTtCmVsuYwkNSXynmp9zBTHaow=;
	b=iFAUeFcUVg6houHXNmNi9+zmdz82Q9+TyveC1GuCXkDDKWXR79cEsOBKZGtQ0NE8PSoW
	 3rPikWUJP86g8Ftfm93quaTfV3Qg9jlzyijhtVL6PZuUpvidwozRx9zpyhsYyP16wJPy7
	 fAHjcfW03hsq1FfIepgLZDxMlicEVdN3LBoESRjJhfih7OEJfRNlzmTwzlGm9EomAT3i8
	 KU+bvB7BkKeVjCcNt/mMvAz8P97VFfgh5G46jDHcEX2C22V50QWAqGU3R45kuxa8A42I3
	 S/wXQEcQErpFicxDEWqzX4yDa0YB0li+xMKPyxEiHGPwUWstxg8+VMZVoRFKxmw014Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=zhaoxin.com;
	spf=pass smtp.mailfrom=zhaoxin.com;
	arc=none smtp.remote-ip=210.0.225.12
Received: from mx1.zhaoxin.com (MX1.ZHAOXIN.COM [210.0.225.12])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5D9F606A32D
	for <oe-lkp@lists.linux.dev>; Tue,  8 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=zhaoxin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zhaoxin.com
Received: from zhaoxin.com (unknown [127.0.0.1])
	by mx1.zhaoxin.com (MTA) with ESMTP id 4jkCbz0tG5zbKS9k;
	Tue,  8 Dec 2026 17:00:31 +0800 (CST)
Received: from zhaoxin.com (unknown [10.28.140.201])
	by mx1.zhaoxin.com (MTA) with ESMTP id 4jkCby3gxrzbKS9k;
	Tue,  8 Dec 2026 17:00:30 +0800 (CST)
Received: from zjh-os.tail77a255.ts.net (zjh-os.tail77a255.ts.net [10.28.44.129])
	by zhaoxin.com (8.30) with ESMTP7612292034a3f09bc25ef0fbdf16513b
	Tue, 08 Dec 2026 17:00:28 +0800
X-Eyou-Smtpauth: jonaszhou-oc@zhaoxin.com
X-Eyou-EnvelopeSender: jonaszhou-oc@zhaoxin.com
X-Eyou-From: Jonas Zhou <jonaszhou-oc@zhaoxin.com>
From: "=?UTF-8?B?Sm9uYXNaaG91LW9j?=" <jonaszhou-oc@zhaoxin.com>
To: yi1.lai@intel.com
Cc: oe-lkp@lists.linux.dev,
	lkp@intel.com,
	linux-kernel@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org
Subject: Re: [linus:master] [ext4]  2a837444e9:  stress-ng.fiemap.ops_per_sec 35.9% regression
Date: Tue,  8 Dec 2026 17:00:23 +0800
Message-ID: <20261208090023.2468779-1-jonaszhou-oc@zhaoxin.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <202612070849.24682aa9-lkp@intel.com>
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
Content-Transfer-Encoding: 8bit
X-Eyou-Sender: <jonaszhou-oc@zhaoxin.com>

Thanks for the report. I tested 2a837444e911 against its parent,
291cccad437e, and could not reproduce the FIEMAP regression.

Thanks,
Jonas

