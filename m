Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526831;
	b=hSafGMpZM+zfv96AoQ91jEyimRSt6JcLypSEG0JWn2F37cYSU1uhnlgFOsTmQqb8xGn5
	 j/SrhLhNo/HAVCcAy7kPvJGdwitBK7Z6cicBWu1Ygfi4tCicaRkglsVdbtzhZQ7bzWJfA
	 aklMSdmtBvkZrqQqJz4/edFJ2Z0HVCAytTI2wmf/UxRi24JhDiUtqBFQEAdsOI5wTBJmG
	 hXFf+F1mfgpBrsR2zy/u445b068/9D0o+ZLvV3vL/LVUWByEb1fe0s4AcpfWc90MecVbT
	 LnmmuhD01bYcvpzea9lQW/RmPzVl2K+3fEEm0hZN34kM02puJkamGw3z1f4Czp6eEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
	b=KM/ruZxs4SpAXLz0tdVhU3Nz4z6lnGISTpSqsG9ZiKfO+mM5n2WipuW9sTbpXEbCD9no
	 RhxeEgF7MaO9RT+6UheugUW7BfZtuBNED/bEM2Ei+7mvD/JF1u5qGwTRyDSE2n+365LAD
	 tFa1V75puksU3HuaekvjjozpZgp7TQpXipqBwRK4gN4JcgffjTXsDlzIgV3GUlMlNCZrB
	 QK8uvBf0zD8bCuITHQLMGUmwqGQjVyfVRzoWCaEFPHP0LYPLV8XC3BH0pbwZtt3w2JDxj
	 d+vbcYAgkTSJTtrfHjmy094IWP3ThoAhACWKYRtKSp62n/PB0tBZ+9xmEjgS/KWnDQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DIkbY2JJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B99E606EDDF
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B99E606EDDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DIkbY2JJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so574479f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
        b=DIkbY2JJlKQp7DsdJ6sGIiaefI5AC9B971KR70Bo7j0WC0sgw+1atED/Y9CH2rSb4n
         j2bPCbFq1enRLqXAd1yTNi/kueU4y7e9apnuCPRf0w2hANIK7Bj7gbbymskZ48BFvq98
         c3SxDVzOwlWc8iPRser7X6WJ1o+KYg7luhB323sNzPnl314Crn6fEPWrwokzwqGGoGrv
         JSb4MfPKOcYGRAiYP5kg46CMJPCA6od1+qNzMPzEg3ae3m7Avo4VVM5IZQSHNysZTSyL
         WR8+n4rjj+rCMyZ1wvus4JyktzZ7SwXrIngQ+FAh0K50Y8J1si2Q1M2bieOAyQqHTytC
         Vvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
        b=SLqc4foISs4TJI4h4M99QI7InaEktvkaHGO/mL2Qh/18H8K8oR/nHzZ70qjTskAtaG
         PdkpOUuxDwHQ62KJ1NQxswjnw9BGS1Btb3q3ls6+/xb1c04cCcdr+ED1/L49TOLfjDJy
         vjW0MMQf7JnObTYG821MMBlqgBMd6tA/b1XtL0FOTY+eqo5MWWOgrX5nyLsbByjW86na
         VCjgDtR5P0zhNhIYnW5ENx4KPe5XSb50r44jPpqq87yxaH5vIvHXDvGdfy8mXLxPm/4v
         zjPep0yrbgVHUT5nEhwnk9LmWiTsOpmzjeRkiKgiweUF8/kX2UJMowVAh2x/Wvn8ArC8
         723w==
X-Forwarded-Encrypted: i=1; AL+hErFHLp20M669EDo9fGI2SLMu7R6mJWfAlf9KwYfWbiTfHRgZtUn0lFNId0Rh8f+hZaSEfJkKDVGzy3Ox@vger.kernel.org
X-Gm-Message-State: AB4q+uG+g0fpCxweFMQIBZBi5XqHdImAnTABcxpeOOyRx8e3EEiBQX9X
	nMepPdm41zJ/f5+CHXcEoP1SaVKcRHsvggqQVvugKkDP61fVvHggEjbqWW5mBD8sBMs=
X-Gm-Gg: AZFdTZfvtZZRomtKWXfUJiKscn8fIS4d7dZXZKeRKcEv/N9w59Vy4w0nuvQMMoIsdCb
	EZOdC1KLcxh+Oddo7NItnlY2UFHKsXgeyyQhIBK/YMePe/KZNIB8dYpYo1qKzZO1jA18T+qYBFW
	5xChniE5/ppv9pV9dys/tyAdWum4TJkoMRV1hnWCHC0LXp5TOKeK2W53wENdijxZNwrcWdnvbIq
	wBx0+z9bUJJH1WCYYTjd6Bjzqicqh1fFSAZi8oeS29Z3dm1wv2SUJOS2MttCZ2ymW2TvGzvfAfc
	nUlcJrxQLYpRl4ShYR966dt825vWcpdj8UG0eyvGx/P7YNn4kN8ELPhlBiwI/D2oIwHWdvmQf8w
	Q7tvC4IbYMT6wlQLiVULKPI/L1YewiMw7Rymazj509T9D/79ZcZ/PtgasunZVM2oM5i/X6sEW9/
	FLtA5v4Qbef9RDur4ggeYUgSUcW7aWkegyvbJalm0TqO1x60M0g9XNDD8XP+vHSXHiix9uKZk1K
	NCkszEqIgVlvvDwIP5/EjIuPnMBxoLt1HYGQAOVOc5r3Pd2gskmV3vPl3/24t6jil5LP+6vrK77
	AaXPR8OxRbolAKjjrAsHYRJgmZCUVlWS+nu/5jIEi4GToRRMzrXTmvMDwR2Foc+fIJITTW5zDnT
	4MadMsJkDTW88zb+GPaYgL03IqYM3RPj5kX+WNEZqx1elAtEX8t4=
X-Received: by 2002:a5d:64c3:0:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4ec1de5cb07mr4829483f8f.31.1797526828938;
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 30/43] ceph: don't kick cap flushes of a failed async create
Date: Thu, 17 Dec 2026 17:59:42 +0100
Message-ID: <20261217165956.2732454-31-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.

The inode was just shut down, which removed its caps, so there is
nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6fcbe8e35774..f90253b46c9e 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -659,7 +660,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

