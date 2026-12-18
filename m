Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=oRHlO7HD0wrfvM+hMDucpohWlGAFCBgxvyU7Bzg+dupyWMF/Z9s0k1JXYmx+AMds7v8J
	 kFQTe4juLIZX/z9QgYXQvb/xH+btbMlG7tuc8I4748XalgKAbxUrEdxX8SOOmg+XH1Zes
	 GWGmqkmC3BqH+qJLgkGT1MkBLw1A0gI/mOkSOgpJh254ARy1x+ttZ94E53NgCttdMDSGI
	 iP0Qd5MVB1dp9N4U0/zsddavqOL76eXB5ZyNeAre7hPtRgXhhq5bEyHR5rRd44w7q+Rpn
	 5Z6tWg9Zs/5O6pK1nvGUGl8u+N0CgFWH8flzclIE3eZXoWBwUZ37kDQup3KKZgK/nsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
	b=kRXD+Y8xs6d87lfnI+9fVUqkABKv8Q7C6WMIP5aq6QmzCukjL5qijsN6yS+DfnDCepx8
	 Wp9vNrmxEhgFzvPqNiM4rCDvqzNA5GjSprnlpRPeCn32NbsLT0+iT0ZI5FW75FRgNIxA9
	 IW99EedYOBMCqHhS7zHdnR7PmyVE1YwRPXPGVagSyR1LkmdkSnhpeKcKrBIoMi4/jdj9c
	 KnaQ8+U4hDQxXKV5lGRFYsfkEEwZ2emeYDhhAJRYCXm5cBmIrsAyY92H2931pUCbkduK0
	 5AbJiRuYW9pZDyzqMGnLe8aREORrJjqvSKe9DrJDE7MA4I0rycibnyRDKAYGlvhCe4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UcrnomH5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802AC60A382A
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802AC60A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UcrnomH5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13466965e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596757; x=1798201557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
        b=UcrnomH55SAlhBp/QKfJQ8HNHW6vj05d5OadzEh610fho96akoDclnTrUtvg14G2Dg
         sH0os1DM3DfYNny6GHogC1QDSFmZsrHGgYhw2/46QV54mzeEn5/yFhjSqJd88+IlyFS3
         j0RBQAYd13zq5Z6X8af7ku0IpZxX0k9Wv5+TPRtWbhYBPqFT874o6kWD0XsO5+5yeqFm
         4ujqXWjNQD64iu/vv94Dq7L7y0EcAsXHOqGXqKsz8UYcl9xJZxFpTOapxWZ3so2y1jSs
         0TxM/YqVeNuw4806O0gHNJ17XWsX9VFF0kthk3NRfkhhHzbvPR7eJEnziYgXA1u5bUcW
         GiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596757; x=1798201557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
        b=f4G2K9+dPFgCdtw08Xfv4Cy4ngMQIRXi5WKlummFSmWSazm+itzhfxuiI9z0Nd+10L
         l5XVQ4CmLd3PhOkh3i+Qlb4YhecVKiOix8mGzLYcwQzvXt4+IJLjAOXMo+FkDpBRxiMt
         368OV+L+AijNEZeNsJIXnVn2dOJ/YKqV5hLfuj6DPQx/KwUJKhxKhprDUKBTvF0n63e7
         qdZHPCu4txKxH+bEAk5QGfCfs2eeTGv04ZBheIvqeuXlpN+qn1n33O4Gkln6usJWyFfS
         P1Cnk7BO/dmR59gBJsnjV7M6aFEYfCheh4w11SdftLEDhB8I4ryqdoba52nWTZLoxQUQ
         oUeg==
X-Forwarded-Encrypted: i=1; AL+hErFujDILsib8OUCqQDTwUQh547nmaBJOjq8wXQDjvvgcHyT9tUM1SfIvpNFUWYu/K6z5/2n/0XVXd0W6@vger.kernel.org
X-Gm-Message-State: AB4q+uH+mVOQWkD0SdLRZye4XWJuhAfSziHX3Pbnj3DZ+qIQnzCyYxA/
	P9qDIRLhyEEpJjRJeqdtZo86rlbriwzFriOveKrNJE1U/nD38VraMwF1YahjwmVxDSs=
X-Gm-Gg: AZFdTZe6h07vQWHOzFfQiS0uwWJ1PHUzIAZpyDvaBA6LeEzSRXQzXB88f8Qo1q0F1+/
	ncOA4xjhvibFDXUD2U9HM3by6r82j2xDBeXbnlMfF6KK4+xT10EbV2JT4z6G/RJ/MfdG/eBuu8v
	ut4VIOAspGAp5Mt/Q6GMrTySJZ9Vy/9FwwaZ7a5H+lAeWW4Gg8ev85sF1TzxHk6PlMWWotGG06i
	9FzW+nYyAR0SzYHrlFs1KWnekfZV8cJmoT0GHiYVTfbO1nYV73PM1A7vfxeptyhOKzCoVk+HO+b
	zvg22sSw5xivuY5BPSIDJhFrkPTb39u/t4SGUPfoHv+he9BGLwjhy6DdUF459FjHuoxoHX3G2OC
	uow7wjGE/vBEADpIshOZ4RlBEfQ2LZFcCLuC2bV/30Drdtu+pWJz5lRkohyQ0raEPK0P7WBGcFZ
	4fRAmKmu1yPEEG8xbJVxVWxP2OdaYA3W6ZVOr+zqC5azKfjoGbXRQEW67XAY7nQhBTxtIb69Glb
	y+RkNJ06Jg+m1r9OB8+qBkGZ9IOqdfrJfcXdrodY5jtS0z2BNVI+IP+KtX7r6Ete262Wh0RWSTX
	A59OgIrMGRp0UyeooZQKvfjq4MNnmv7c14lfu/gLcM+PLaIUPtfdLQfaoVeQgkP2y0dzboh6uJv
	eFfJd5XefGkDBS1QkNG/8CC6WmW7SY+IQwqaLxhFmJjDp2XpeY4J898S9sCwZrnYi7icWNqMz
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr84106145e9.15.1797596757014;
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 33/51] ceph: fail async creates whose session was torn down
Date: Fri, 18 Dec 2026 13:25:07 +0100
Message-ID: <20261218122526.3429257-34-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index a02f97f8f66c..6de8c5db1fe3 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

