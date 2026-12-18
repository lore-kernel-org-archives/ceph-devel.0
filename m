Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596770;
	b=IGeOfkc8VLTX5DBHXT7YMlm8na0bs2gep+QIgEcqortVa+GlKO7LJ1SqWCoAqO9N5yKx
	 tvoJTGMxA35J+RGcP/5X5MuWq0yydj8ssBxPwwYZie53/2Jf+hoWTmcGFy7NJMmNL8UU8
	 REWVA4J3BEH3y/SJSftGY0vbgnIZgVNV6gKboGlxh3e8AsYI5I08LBQHCqxqshgfovxLP
	 90gY383Nnpp36k49iulrE2rlIR2bM7qYDh79kLLtE9jBUvdOSf4qppsF71uJzfqpI7rSX
	 Jp+V+CJo+NrdNXiieaWWAFlLyqy5HOOR9BlxdWji/bfxqOoEhy1hBj73XVIdt12xm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
	b=GLkJkjtGmDf8ntvty2SeYVBd5Tw02u/Wt/FPsDETeiOMUlkIwr/vfqOp+Uomn5TYqbtg
	 5yB0CZzGBr7IbVRV04QYgxLH502mS5pxcKqQFh45Y2Sl4zrHsCdk2GG+v8xmVtGVqWJAa
	 71IUI9/eCZcFDRoz65i9G8oIBrAz3rXRnrAs7Df2uXjJ4w1Dwpt5FUWaNYRVkMn60teoj
	 m+Pbu0uHzyM+kNzoKWruEtR8/SsG5E6V6Z+DPfzNlU2SIbt59ag/H0unzvRCi2xBMi1Xc
	 31GaPoAUujS7cPnlSziA6KWaNtlrR/IR4gDY+xmR57sdDsPxT9VdvdqRewRFLWhlUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UmX+Fo1V;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E326073379
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E326073379
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UmX+Fo1V
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19011395e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596769; x=1798201569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=UmX+Fo1VBGN7njYd0rYqy26Ey9R0WWDnF30fDmWryjAtlhz5sD5MtnYKsR84l+/GMS
         BFWvhNvTqrLuYJh8nPixkfLJUvg1Jj8a61hG+mdFg7YnMPLLxDB8FjU/xlgV1k97RHS3
         vI9cyfpEVduPwhRMqv9ODjG96695KwqQRqTiUq7yQjLwfwt/Oj8KkSzWwudTMHb4zUWq
         qpnhk2RaJMI9LQ/z/cYTDOPCEb2lwaFvgi1v2wY8ZAj/nzS835XqqwiPe/9u+e9NZW0V
         /LXGarQR06SUPWenzMZZhJj3ifl30UEQLVQHL/Kxtq7xFlujB8RQ8UF11lQrQz2sbnu4
         EqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596769; x=1798201569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=SrMLnKWszlQCrNle6RbCfv2uYvb16wwijNaq+XZWWUumcBJzyR/Rc9M3kk1kwQf47G
         o3y1yZ0KC1bZA9dtPwF59cSX4+WIdH2S+OZD+kYxc8GLfpXFsIyIOSYL1qilf+wJKm9d
         lljZ9NQuHb8i+Lv40yTbpS7ZSvJnU8XLCH5I/LNMLIcQ7mg1qFXEzbbiaNGxJ510x/A3
         uR3tckBEJRl0RvdGTCvDM1AdiCgK0qZu4v4PgfDy1/hdFlOYCStJlq3HHxiocEIg/H/D
         e0viLMrO29ajbh0IQf4hVmXPlF7SC1JSeMkUAluzp6HIEgSdcvXnrOGNpPurGvkqShrL
         Ym5A==
X-Forwarded-Encrypted: i=1; AL+hErGDt3nt/Bkm9N598K/zabLt0DPI/38CE/J6vDjbsC9rory8MhM71Mxq+cUzz8njl+kUrZ3erkyQvVKO@vger.kernel.org
X-Gm-Message-State: AB4q+uHlUJCKy5Q5MpHBUaBka+X9txOp3KgWwhQBRE3vOJHQwReL7ASD
	sM/Rh34AnVwWwACjFkIbbGrd11Ly9rrXeVU0XD6pzd58l1E6uSBp6xJ90pMrDAwxwsA=
X-Gm-Gg: AZFdTZfY36fIU9BCzMLWFIgIkgUHNbmV+KoNZIcD0mnBr/wvU23XaziMt+KZZuFRSAc
	tmSDBbGVEM5oqg9d3yGkJwMKMzsshDIoUmXqFYHFJN/6HVB5Xno+fOV+NZUH3Y8Uzi9Yj1DpVbr
	GxuK9FBU0V9nN31AEgJUPH/CupJSLxGbTcnSyDhnVNs+2KJo4m10sQ4B+tigHiCnBgyhQf0WWm0
	w0kYjkwfosL9rv5b4cFPo0J+lUQWSKGmwKnTJA9JleroHMmJa75MKj3nql5/xpHNjmFdA86BMMc
	K4GyROtg2kOfl6ylEOEBIFvpesqi0wz/H41VwRC8cp+2FQ5XZDFz+AY78YZfzUAZg+/nivBziL5
	zkJP0YlzeR/ewXejM5BXqh+wG7HvgeU/uMwXy17fET1748UXpmT1Og4eHH2MomK7EmgwVUCCwtT
	Y8SeFknisQX4GZlTBFiNjNRIqTVTeJ7dwu/8ZT6RmuQ14aDdZIs1hgia85a4sLpQvE+0xxrcLDQ
	fz4wG6FI4sNl86v8AhtpCE6Y7UorUjA9dqda2gF9v1a/g/hCfRA0ZjlViptvVkZTuPYFzhERSqt
	wRY/gzkWGDvz2HN1mq2h5licZ0jGi1zW3YH6JuUOeFEvaPWOiCi1xgykjtslGS880Th81AQlOpv
	G75YM916jN7zABHxT6xXeXXqzGF+M7Qz5PCXW7lyUQZThFXde0Vw=
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr90862135e9.9.1797596768570;
        Fri, 18 Dec 2026 04:26:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 50/51] ceph: put the split realm if the snap trace is bad
Date: Fri, 18 Dec 2026 13:25:24 +0100
Message-ID: <20261218122526.3429257-51-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index ce9e6597a47d..0eb5cfe7f50c 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1181,6 +1181,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

