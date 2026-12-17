Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526806;
	b=Mxj4IySOjLyWUFA/Su21gCIC7YN5savu8PhuqOpqt1WDHEhvHFUvoPUjeYZPc4pM4yYs
	 cGQBLwgT5T9aUScvB+G1VUmRBf9D0nY1aq5e+ZdywwETyLf+DV/tmleVUwwaGFyZJpxpc
	 iOTX5jO6VSX4j2Y1c2ecTFE7fB9vhCYO0WVMl8Qg8j0Eqq9SKXhndqxt8bpyqA88WVi/h
	 LJiPGpzem/+tIqiU5w8sEgnz/twPDkdwnRfEUhbXlD+rqMrTuL3U6QiiLJ89PHr6FPWKa
	 qePgfY0KNp0op8csHl+qe1Q1ZIdq1nMYreBmcvacxjCT0Y27/mZrF9bW4BUoxEACPlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
	b=K0WKvSRot2x5b9vsR50qfZw/uD+96z/7X/aHnjf75DprN0pO09YGYQRoma6VVNi5WEGf
	 +2nm8TiBdaWjdY0iGe79ZsbJwFa3pOCmXGtE8zZpnMlkPF9mUvOFeUv7bApBscbG3nn++
	 NQ2iFTd3FRlPOKRZmr2hsuAbW+Cg6Aqxc8Lcl6xLhpAVOuC4u+ahhb7fAo7WGHhlskAnu
	 o+QrzOfm7OOEhH40CRXEyvF2i19JWiGFPH2Hzka/lPA5PvybK/ZjPMpq1vusXW6fDU9/X
	 n4Mxy8IY8DkWtmijd5Gb5ZjUhD/YPG7D2QMTA4S3uOetjxtJhuLQy+mKvVinLG+XFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Qlg5vn7K;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8B5606A331
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8B5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Qlg5vn7K
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7270005e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526804; x=1798131604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=Qlg5vn7KMan6MEVZ8GaUY/N5ZuS7D3cuY2UYjjvDqtkXsQkPAE7/TFtqtev/cyInJE
         zn+8ky50aKTzvAA+PSdnfrSjpJq3wm9sRSk3IVvYa6R9SICcax0Z7LaZseqDwHfnrQb2
         Y7dWp6V9i/9alAqBgtHCIkICkjv+1cyJToTEbK9H322KKVrD+M9PiWLnNc9oz3a1Hkv3
         b9ZdrBcyBu4vV1pnX5PbhJu534W9gfM7U3jnDuzctXbO7D0MXMUeHNIDwWZlwoub7Mus
         bCSU/27wXJ9ysINNH5YNLnDdQDRtbEmRtsSzVRGmoDqRuZRrnnupCSqvVqHDinY/puCS
         qCMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526804; x=1798131604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=b2sfpAi91As/ym2ql4WkNoqyNUqcnl5ZV2fXZ9DVVrkDqR9Sva6nGjJzBdBCbSTLkU
         M6ctVs2tAhbdR//tto6jCCs099fWt6bHnEdJRO1GMYgkRvdQeTTMAKxEl21XShXzCOm6
         nl16yXMRCvrD18x2pZVvB6CNEFqKO+L0uaUL9slAGWanf7U3OtVj0UqLShr8rKpN1rW4
         Cx8VCGhmeRhNtzj9wPETVa6AOJdNlO4/xmp3mJmmzzQ2b2s4gYrpZ7dec/vW7ogXZFI2
         vowM78dg7yzfyPXfVZqSeaMulBqgxzIWkQUnohEbKCjoU5OvhbqORSaVsT8cM1MsPz9B
         9W7A==
X-Forwarded-Encrypted: i=1; AL+hErFWdY0PbLc4PTvoC/mirQvd81o1gUKWDUkY0VZxnIt5Lpv0yE42ono4/yYAU0AqLwavMmgopUh9otDx@vger.kernel.org
X-Gm-Message-State: AB4q+uFC/rsintgnCRiMM9CSjze8m2dRWFHqPXQSFhYD0mDrz1zgBDoB
	DlwEbp/FhLejqsY5hn+bhX9nt5FDnQ+DvOhTOb+zDSEeHqLLr0hFsS+BTJTw9kxKxSI=
X-Gm-Gg: AZFdTZdvv4n9syUwQ+mPbzVgYYKpfBs17DAweqk5o00S0yTiHwW9qYHLvHhTbC1jhC5
	VSqP9iLSaRvq5fwppXzap8auDxgac5fIKc+8anov8xgNd+XNcFMDtZI5BB2QzDlCm6kElz6krLI
	eIlWg8ksahvtzeozGQvBhJFY0Gna4YRQImAshPhKr2CQaT3xhh1pT4zCjpNeSoVtTuMNnLTdkHr
	++faL0RYthqEEoFruFFMm8GL/A6UfrETI93z3WOudIbuhJXzyv4SJvm6dkwa75XScH6c568uA7i
	athtxxwIultssvLg3/tpj8nkUzCb0fYVYqDbPnJ1Ts6qB3hjEb9pfRyCKBA91hlaWQsKWdiz2VG
	MDbrOHqdbnjyEdNAgd3d2UZlFoWgbMqUkUbzs4MIP1vqswrLwRerln2Z/GB7TQBs3L2o5wcgsIm
	1h4k0TNdNjm7DkmBgTkqqWwDNj569S10VR/Vnrlu1/8oD1N66VGxBBtn0z9VRJzhovW3f47ykce
	VUX2HqGG5GpXOod9Jtm/58U6jC9ERg9DaWabSV7qGNw3Pm0K5P9hG+s3k71mgh4jdgAHZvEdC1n
	QQap/qeh7j85mPYKYOdlbe+2FX3epNRX8dC8FYsX34xpvWtb4XOEZk74DxG+Cpmxayk6/C4ERnw
	VMgglrHwUWohu3IEUDZRLYG2MaLI7/Lo0wCqw9/gty3RyMJ+PIUo=
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd9e0cc965mr37905265e9.23.1797526803766;
        Thu, 17 Dec 2026 09:00:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v4 01/43] ceph: assert mdsc->mutex in __verify_registered_session()
Date: Thu, 17 Dec 2026 17:59:13 +0100
Message-ID: <20261217165956.2732454-2-max.kellermann@ionos.com>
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

Its callers must hold mdsc->mutex, and this series adds several.  Let
lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..1e704151c675 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1091,6 +1091,8 @@ static bool __have_session(struct ceph_mds_client *mdsc, int mds)
 static int __verify_registered_session(struct ceph_mds_client *mdsc,
 				       struct ceph_mds_session *s)
 {
+	lockdep_assert_held(&mdsc->mutex);
+
 	if (s->s_mds >= mdsc->max_sessions ||
 	    mdsc->sessions[s->s_mds] != s)
 		return -ENOENT;
-- 
2.53.0

