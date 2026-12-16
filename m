Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441167;
	b=wV9rImi9p2HmPolu8Qdt9E/dRwvGEYI4FYfHlBzd0AuYZqE/eX4BMN6V3T5/lOruVknv
	 rDCd0UUpYoPgmGd2mjmJ2fovQQbBvqF5cn0RiK/h6JeJSSBM4CsW+N8SGavzkNNTB1vUZ
	 +mUaL5U9Jm9P5wjdzx5/Lxk3F9QifzM8+A/U7gdpaxKYMO47W+OEjYQkoWbrkn4NHpo2E
	 JcBE1I8WONVZ09KZ0c1cUgeLu5u3sENFelQk0StTrewIyKQJglNqYJ3XXsf70XbPkX2Sd
	 wy8BF14mYwPCvctOSlCTLZzTjyYlNrkYXS3p38wWVJgRVgt56F2Vjt4RfBZltD8RMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
	b=a1lsNSUKnZLR01bLrulv0kytp5ivK+pwJw8L5sBhaJEmKA/86I4bumWEDBiSzwlnkpl/
	 AjWUfBX3qG8ibfwgsvFaCTtvVqThVuIoygIHvJtyAD8CCK13YPNOskP51gDXxDqoHzZ5t
	 xr0/+eS5YmxSb4q0XM2k0t64xmPldbiwgF76jQ8hmRMrmBTf7iQbguq53/Th05SllsNT6
	 z75meQlWhFOf3MU33P5JmbZJ+Yd9p7jCiW5jrGw0v8C9DdUb7RZnxlcc2AjdQxmNWyUYs
	 u2cr0cqmSCOM4aZ1hEsKjEj49qUa15NI9oKvk6KNWaUL17tBPiWy2dOiwGGIc9WovQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ijIP+Oaq;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BFE606B758
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BFE606B758
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ijIP+Oaq
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so20493475e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441165; x=1798045965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
        b=ijIP+OaqnBBFYNm4+VAYWePwqA3QAF8qrgiqKi46I7neHr+HOGdHHansUcrNUGE8CI
         OHzsdfgmzBRheEVvBZnS7BkHwCfPwmFtIyOJPxpn4NbkapWM/J5GBLEA1Ggr4GKMXCVW
         6TR42cNY5kDRtgusu+xKoOZSZBMUtSNwL/JqEK/RWkVr+r9DaHXfMbUI6BaWVILGOaX1
         v9H/KRNf6gRLQDU+/+OfCS5sC4u/nf0PfqwFX354QRMeFze5zk4L/s9QYB9WKPXExoXM
         hWXuUhutlj+nHlKYMlcq+bsXTSwMe60qpToZHm82SNGg78nzi5LOCien1VHrM+6XkA8J
         hM8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441165; x=1798045965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
        b=nWMk4LQxKeTZdGljG5prom5yijAjUIxVJU2lroPIOsaXHA8ANx5VDezrehfAHmHLWe
         AqSOF9TSrnsv8cQySKNFmP9LUTkarvTiK+OSBAwh9bMoshjV00sAwh8f31cqnMziMX3K
         YFHuXRR1gGqveKxN8qJ8BWeTQEygQ0vs3vWzcdQA8wNdPsGPIyw43n9VDRP+vKhLtkpF
         Ifchk1Rhy99ECr404D1dbj9iCGfvY6LTQtS3AYKj7Oeccfcgu/8BNiHi5/ZkOLJtcydp
         2K4lu8wJlYa5kEXrao34+rHBhFt3G4UfiNVvMyhnc3ZAcr2n42g5duzpiP55Weam79nR
         XgFg==
X-Forwarded-Encrypted: i=1; AL+hErEpau/g9L9jYjEgUs47PbqWceX0jQ2D/veqpSqdccdVG5RsUg7K0FL2Wx/nZSe4SFpcxrWPnZ6WFFL0@vger.kernel.org
X-Gm-Message-State: AB4q+uFSf9j8ulWmXO/XYmRXEUpOVn3NQF196+OUGEq01bQB7+Y4Bnbm
	KioFjeWG85JwtUjU40nuFDsT/73aefrLIQfoDQL19B0nIBrCRNqF4ME4JpGakHwhYlQ=
X-Gm-Gg: AZFdTZfmiJGGrCpLF3c4bLShe1H4ADf6pIt4QxifShhEaFgaCx5uee+4hgbLWJ1NznI
	CYcv+CZMZSwKVk2ZQX9703TH6lx5Xf5CdF/mJNlolpC0XxZN9gQ72REcOzYxEm6oYgi8rtTn03V
	B96PlY4p3PMXYt49sx7zXIOl7IJyJdTgKOZMeJ92sVznkM8IgjgxsnjDrJWh2q1EqgNI4s72qKN
	ZAoOx7BDuANpg+EBFo9QaYxA5iT2Q30yf/cs3VwdikJZnj9gWNq+J1KtP+FhqP1ISFjoCcwz756
	IPYJJWFOoQz693EFLw9EZRqTs85hiTNZcKQ2hl0EZ69bFHdFi3BecsCG/LttOnUuRLnjkCL4xDl
	fS0FkR8mC2TlRiTLNfr9FmxCHVMP5uxfVydx6C1yOzrYAfsuAo8xnx5Ese4hWB77dzib8mzHWvv
	/vUmspaX39kXj84ThZGz9EsITbW0DQYIqQ7D+7ARrMi32kfmuo/0l/ybfFlNh+Pf8MBNXQcdRqp
	gaukwP+OzFcVIhxAWgVWkYOCtiK54kZjLbuBCXPzxNVzxPdtTjfs/98MRMRjPX1D8kxhURanVZs
	h9SqQgVyX83mLwvP9mmfMK5OsUParajjtDVXiGx8hxNZxbytopq6ovvrj6lijNjGST0A6RL60Yu
	HsaNfd+HN1/Si7q0wgoPlfQAmAG4PyUCyGSF8Mhc7k076SjkeEXfxv/dsGMc6Tn6lpxyA3Gw=
X-Received: by 2002:a05:600c:8584:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bd936c5d62mr49194035e9.24.1797441165616;
        Wed, 16 Dec 2026 09:12:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 15/16] ceph: put the split realm if the snap trace is bad
Date: Wed, 16 Dec 2026 18:12:23 +0100
Message-ID: <20261216171224.1546604-16-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
index a3d44b8f38ef..d1fcc06284ac 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1175,6 +1175,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

