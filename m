Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596739;
	b=DpoqdzRGQ93cfki8kARSXr27sv70j/bHcBhbCL3PC8dctaKVYIcm1n4VfblGC+e6yJow
	 21Zx54G2BQKQggj7j424oshDy/RAkZhgrfOzbak6B+kbfoUWU359yzU0HcLkmHG/i1Z0U
	 dCPA7PwFX+YBMkq8Nv/Il0Mh4+BrvIw2jiR47dlJYLO+x9jja/Iw+W52uC4Bzp55WmxZH
	 ogB4XujWisY40ZDsRnS1e0B2REuknfeQgTjAMXliEey5Zi8iAD8w9Mb1iksC9frcruVnZ
	 l3ZffivDW1wpQP9QS2fDOaUj6lwYcPDUVZKMY4Nu+ML1G6Ovt7nPOB+CQ3tYOcPC5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
	b=jtG03qw7fGfja1V/BCSMsG98chRTT2LR2cUb44EzlgYpleWkjY7z9NDFOpviPUVrFp0X
	 DRXBfXxrkOPVqChOxk2cNsC1ctdjJIcEN9j6/1MS8bYNqK+IR4vC6LdwFA7njzyO7R3bG
	 NEl3MnP6fP8YypqJnZy8x/knc9VQZYtL8K1gsn/SCn1WxmETTh0F+iXKJ6fY3LqL7zZEI
	 tk1DJ+XWedlDwN5Yf2NotX9gKgID1I+h0YdiGl0lBHDKwy84E31QEA/QV7v80VSi0EKJL
	 gQGUq5FDap43vGaeCndlORy9vW3c+FStoRdXWFFAWZmymKLiAWK6xLIWyfcGmUGc9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BQkWWGen;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C5F60A2606
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C5F60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BQkWWGen
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14939405e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596737; x=1798201537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=BQkWWGenwPGtD2tGIHIs0tAz9y6ADmxUzpKxNLNT7/mGt34m0tWShuzHIio+oEI1P+
         vVmVwseUFTfpwkc75tX+sLaF7aUzRrfOcopER2ifv6PYjsc9h8xafUervm6NCEVyEydq
         zzpeHtgHKz1hZT+a9BH5swyKKlAeXeChgiaga9gElSDWjHZ82yN98gdnP28qCC/Iob3z
         QfVO8HsCP3YM6HMs4qgEmN85j47ysVZd3FA7cAxBPVQPMfexAQ7nIgi7Wmg7Eqk3GRDM
         Il3WeL0Y3ZhqwNnsZ5v4Az73kdfGEfCri30tAw2k/iFhZDXRhuRuqg7rppk9+N3uVV3f
         2rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596737; x=1798201537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=YOSXpd1nGK0qIh2XKwmmkRUn8wFK6fnWzSFoY57bqYbcKNX5B425eVO3CmQPBYLwrJ
         DNp0WSt6imh18FXhw6N/OpruZ2VXeS1oKkNW0uUTv7ZFnFl06091/C/pkInPjyx5O6zF
         Yqwq4hFd8neeSH2Vds4ItI74I5nsKQI9auhBuPwOVgB/x29aZYnynT/rgfe/V5g2eNck
         f1I2ZeFoLfovsuJyzsdLc3CYOY4TPa6Qc1T0QfbfGlvBTELlmNSTgTUrV7DugGVt3rLg
         bBkVe2o6+sdMP+B35YpbQ6egtmPXvWK8/onFXWozgr+tUMJB4R7gh47vmWDHhT0oxMAH
         U6MA==
X-Forwarded-Encrypted: i=1; AL+hErEnuozBa3jJ4OORLS+qrM6jhHNqSZbapfb3eFT/gAdjErN81jXuJ/GAkQJVOcLEDcNg6crRKolwJEdK@vger.kernel.org
X-Gm-Message-State: AB4q+uFb605hSseef2cZ/HAu1btwo0greSsAImMWLBWUng1OIfUkp7f7
	gMLFm5xvTlsAxNnFDL/ypRC7HczGkdDpewh4OoBMIHU6tNERNPOqNYTcY/WOu5uD180=
X-Gm-Gg: AZFdTZfgDQXPWuDpefusAso7K0UbhKYkq+jaATvYWUx7l3928Msm2yON3dQ8sSo4E3U
	yRTMhUWBMtbctffccMMswcJO0VcQfsuH39tJaU8seqNadmT3IHGq4PB80zMnc6Ke8U/9COAYU5L
	NyqnXnQA0yIok468tjGTiyBWblK7oYBORu9S2aIDL25xr8nYA3y2bT2AXPLaYsyi5HHOJrYYnAB
	L/FbEui8dtllp9vYNXZnbR8oM0DzziZIkKW2n96rtDaRXebZRf7XVDSoOhwmW5YTpXKZ7CSH7Qu
	4DHVrdnctMXcPelJ3HlI7f+44q9kAHYb8JZvM9RGRLfvXboVSZZZ7k4B8K8Ta/2X39wArCywZHs
	skCSMFejDgNj1mlAFS9DEOI+QKhVE9hW2PR/+HUkStjkkfTTSRd6IlYCFQeMKMu3uSCZC0bjpmt
	0taG1Z9GNc+B5OCjC8brLQd/jkYzKbrPRC6azDnh+adBrkCBhDcG61OSZrmitxZL6sqbyRyOQhk
	9FeRxfU3lLAgONBxs2TqiW0LbAqUCPFjLNoeHhDTrBF2UOMkg9p6RCJvgqCvJLHx/gymzPLPdUr
	DB+djw2BfAt2kGlXvET64aO+BRhvxJKWGEFUrAv0MsvgquyrFzR7+eNuSVS+OrILzNAKwkWrdLv
	TRAFyjSZQPWOqDCrk2m4zZih9EQP1Kwicq6UM/u1dgUhRre91epY=
X-Received: by 2002:a05:600c:3e19:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd9e139903mr82384555e9.34.1797596737045;
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 05/51] ceph: wake unmount when the last request is unregistered
Date: Fri, 18 Dec 2026 13:24:39 +0100
Message-ID: <20261218122526.3429257-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 49df651408d8..5fe29c2b42dc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

