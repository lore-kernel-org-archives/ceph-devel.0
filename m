Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596769;
	b=z4+0Zfhgb7zm+/DrrdhHGiJI/M+s+3O8aPRzucPx5atpVQijB7ixzE+69Xz5fjjhzOgH
	 Yt+MYlWmN/mWVTqpbbFiQT22IMt2HT8oalEueubfqVtZVEyXZ/VxWo/G/MHfo4lQNt1yK
	 fwdaD13C+lVoggtzJmV+3dK53oov/OaoMYTX/9+e76XeuXN7CsOCP1hVE9HuuaNjrgnPo
	 BX4iA5t77c5ywqqftN8fN+dF6u3Yynao53PO4oAHVqi7SKKUmECFjbnJ7LXeB+UOawvLc
	 abQV1+Ii/I8ivw5dn5b/QroebwjuK71qnB/7LYdnwwjphMomBvmQiWZjZehuXh4tEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
	b=sr5ZIdyTbkOI2JFnjY6Y+ngze1lsU0yuExenfsLMittIBx7hSSkM0MUDEa+q3NcXBsSy
	 m8BkSzaR217/oo1kn4jeKNk29l53sJF914a18OS+QDsLDorYysqxJdA1UCvPsXbKVRJ+U
	 D+GgpDfBRXqRQGjGUQmv6NcXlrgiXY5op0c4m+MJiwk+083Bm5uT1O2kE8oINAM0LlcqM
	 HyUVI+3q/0VbhRsyiu5vJe6rUEQ+QTttkULdRR1Ogi2oj3TEOwiR3fZiJDtvInXI/Fp54
	 1H54dABQSYSLNuXYOlMc+QBelRJHEekYKMiTSiaHGwBSrVhHtp/fSVAEOpR2nk/iHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="S/ieHKK/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6E16073363
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6E16073363
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=S/ieHKK/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5961455e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596768; x=1798201568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=S/ieHKK/1/914I1P8pbUSrqQLk+2sYuhmHAWPgejPKJuEtuuUuCsQD9NApNDBqFU9r
         HLGxwJMYt3zhRzo1ecHg6xEvTEeRan8QR/Rua5Yc5QbJlEA8KALeigwXQZvlGaJciLnO
         sb/lireNrt4CUeFhLC2n2m97fNuJJAEBMrFDE20iF2iW/Sp/gihUhMTSrLQANaTMHeC5
         5teWOilU908wMXYJB0G7UbAts1MYaT43yz8KJ7yewlefi842wnq8aWWHrnEOzsEBEAwN
         2mdJ3w8oxMhm2raO0kR6IB53Uol44rNH7AKv9kvmHbx5JNT7Rs691ZyDJbj6jSVr6QlP
         IeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596768; x=1798201568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=rGP/YbSNj+sVQCfz6HxGlRYXPkSKdZKZJXZApHfQQi2uO/WJkOCjiGFpAQA0FlWVeR
         2U2KNfy/PWNMO//Tp5wDEXtw1DIs81mCWzFo6Ys/md8zyFb/Iqw4CHQ2pws5eyJtnb/E
         JsmEUGTauLTBzly7NGFed+BaX8OtjbxPv2AC/byOBY0y54gu0gXrymxAAVVdytToO9zJ
         0AvaYE0R3WJEcdlGBAgjkt17SK+F+frLVmgEPLPAFS6HXlOe0rbZE/5cZG7pMQAedZYt
         /H9nowgNfYYGRqW3QTB4rimWeNWBkGDLlIPEUGTNDjKf6Gy+Wzdzp7oDuVUNo0qJ4ctX
         O2SQ==
X-Forwarded-Encrypted: i=1; AL+hErFSiOvTWuE0E0TCSyv3L6TrmuxIL4VPqU5i2oKSw7Yx5/XXOK+yQlOlJyD3p2dZnnqNmW8PQI57KIta@vger.kernel.org
X-Gm-Message-State: AB4q+uEAq6wQVL7+5UfFEsu6xUrz/ctOUd28+4WWLBVb8fidX2//qQjM
	okG5InmJLj2/sJrQcXJ4Tjgc65MZ0gaoa39FcL6KOvH7GUH7dCP8RDd/TT7C/LaF/Lk=
X-Gm-Gg: AZFdTZcGnRXIAJ5Z25vHB4O63fy/RChwWzSjD/Hy0DI8wvBPMmcdmRfMuF6ZyMFSnRt
	90aMykZMZGN1Um3U2YOIWVs3chO3Ajwbf/x2HGIafC9lvJFDIKjfZtha6Weyonv3gA5Vkm4M38v
	JdLwPPaLIpPSxeLWm7lavKRTevLJAeLiL+PLUV3d/YxYjt3T1CiGWBIuZDH/f25KA1OhMxzqV8o
	Xe21OzwRYfnII40Z3t7KPxdzXv5k4m1E18/zqbKg/fvw4FO/iZl6a0BCIBIivnLAZH8O0Txdlxi
	znnjchCmSUKwi94264/q2O7aNubafcQSvukMSsT2clRKidNEpji9/XLFhWtOe/sCrH9R7rmgJm9
	XgViPQdT7QIvuLdQpxW1T/7GBZ4Az7xzaLUGxwgE6WaaKgqdccSXcCTeuEKQ85UNITNP1IHmUWu
	6lvJWAVf209vm3DAkX6LxZWXDPjakg2XJvwU659DgzFTBvu6EkGd0QB60Ng6mn+ygteXU3boRIf
	TVYHZwWrcMXNsJ+pnGPg8+uVHRTGG2n8oa6stT9z36GuvGqqHMudPBkpoZZAxajFXB7Lmx5DOyw
	q4loByxfxqlV5BKdqT/PPVn5Tmt1CjTjf0tq78s+/TdAPYvPnFG8N6rVI3Fi1kg8kync+EjPwiH
	aUzGJMlxTp37X1hNX8Dn926RdIqH0dVYXFumQR3JCeM+rUpDvho5V
X-Received: by 2002:a05:600c:c4a7:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd9e12a8d4mr80923445e9.16.1797596767853;
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 49/51] ceph: fence the client if a split realm cannot be created
Date: Fri, 18 Dec 2026 13:25:23 +0100
Message-ID: <20261218122526.3429257-50-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9df597f16bf2..ce9e6597a47d 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1111,8 +1111,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

