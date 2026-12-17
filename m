Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526830;
	b=n/3ABnbN1gJZkqpcygJ3EgaiMO5h8feRdPxqUZn3w84q/FhPR0YjYsrHCMQyONAzuKpW
	 Ve+a2regqPu7aL6cY7beJgx5u9AQC0yvTCBAYG+B/4m4IlLQM56Z7Blx+NXmUMaGQaPjq
	 f8jK73VnX+uDWqNJ7tiqyYhr7pFuWjOSgSl6ZNh83TgohlwUbwLSMqgfsT/i8YC0BcIRI
	 RgtvYW+BgO3bLNgRIjK1NURHLCkdhJZS4hhTFYPBuHrlJRvqfRx0P2Q9WmL3Y8EcOUseC
	 2n8sll3BaB0pjczHUoHXN7LCd7gTgqB4SGdFBPoYWCj1/AjILnAN9B5qCef+z9t07Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
	b=POnW2kBsedvFRlGeCE97mQUtEw+cJhCE8gFoP3mXKSMlpdWCmhSFjCazVhm8clxUHHKY
	 6L5JJ6cldwQAA6an3QD8TTRDNevvotlzwVG3T015avwM+twpTRbksk1gW3EVl6i6vW/DB
	 6mP6rZsmVA/Rj2nvHaQM6C33uZf2wWsoX0IEMBoBAXKS1pPW3YLpmDM184zBKZgjfAv+I
	 lovMw0w+9HsxMD19Us6LD5OrQaYx+AlXnP/h2cz7vRw1DanSL7sMRiHbbubjQTeRKfXeL
	 gEWgbw8fHGwhNPUc53DfhOtQkO6h1UWGS+qUl4JAbvLEUVYDdCJzlEUfvXaFlh504pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LStKRFgx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F20B606EDD8
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F20B606EDD8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LStKRFgx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec860521d9so651946f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
        b=LStKRFgx4Bweft2xmIFmgn/eXpYDRCSWFqH1kREDU4L/7YOSg0wmxQHuJXeCzvRBcU
         AawRtcevCCwEMizuyNpn9IZenRwxY0jl3v6CGOG9F1sB1vyrZ0wSUmFmU1yeA+ADKXn3
         lzd8jrq9xH8ln2+IgkEIoZMC3R6a7mv/vJ9qHdffx2ZyqnCqNFgSoQ+J76m1MovaazMr
         D/Fgs0HGwLqHkEIIaNnaJ392YXbn4B/rKncByIwut1OAxxz1TF0oQ0eisRpmDqVEOE6s
         SjxnFiqFjv1sqxojfOpHKPiCT60/lF1wYD4w0RyIIptLxIdy4yaA3hTKJodzXoJdLowW
         Qysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
        b=eDd82wdT08bFykn1t7jSXDUUsNtO/xVzoxIpQ6wiLc4ou+grWihU7/Mx43q5BJjej2
         /RsAaIKikmljRCqoo66V6kHj59Gw28XuPjonqF6wPNOlMAz1lO40CT94KyW5tz/rhIK5
         wCVa9IGSfHB9p1DVivCRyXqlMvax6PpSlsUgzqAggRIGDi+qE4aGSW53e3ScCQDy6MXF
         a/9dqZ5olZVAKqrfazMxx7qLavcG6YwaMErhcG2IdBhyowxiO0vxh2WxfS2YHoZjcXgz
         aYp6hsOToVIcNUgNrmTM9JsaiKxRbLnSAW6pjkVQOd9iA2yAEA8B5MJnHF5b89bNaNZT
         xXrg==
X-Forwarded-Encrypted: i=1; AL+hErFBd7KgnBlkajzAp3gCBLqvyITQRtBlZ3WDxpyeXfbXFE8XgtEyYB9Q7DF+tOwjXYr0mZpUPbMB0AVS@vger.kernel.org
X-Gm-Message-State: AB4q+uGMwpWF3Nk4TlrDB9IZ54ZvuXYBmiIhkQWMMLABgl6sTOAaSE6y
	VVqRbLdn3TOix5nV6ljfffsv64pDoNjPXCxchTUd7+Qgn/bRNXo/ZLvV5guqjovSkwg=
X-Gm-Gg: AZFdTZcuXC2tgsyBNRBqNpB2Br6Yr0L52AZ8JUHH2dzBHzwi+mWbz+c7MFAsw+XXbBc
	eAKKqe2Ga6jX4A+y7jY9apViVggfBrUNNvy1X+ktlMkLLy6xMh+FAY0MOSI24C4qT2BkBKUwrEU
	DirSNbew9gH+7zFHdUze/yHZnkJdBgugxCqRMpSGT3QpLOQwKjb/O6X6KKWbZQEgkig3fIP1kIS
	rhfVrUEnh6gCC4Z3rkp5GC2r5N/bW7pkh80djy3WWgyAYnZ6APcOegwIIt/Nm5PqAwjRp708F8t
	8KmJ/r/JK5C1zrxrtGLUEGPh0A/Ku2RHzeKWicS+YajR6yXJBnNYStVylhmV5OBblNFTOSnB7Tj
	1uGLUUF3DGqfU3c+cJlBLqg2mJrvKZX7g7KF+HpR4SBQq25K/kaTQ8W3JCyCwDhMZqflPVTOs7W
	dfn7CghPTdlBEeJJSiEnIJ3mGKfCtfBgYZdEDkXOrvNQ7BZzWUV3wwUe1RzuyMZ4JR8ZA9vLcsn
	Wxq97S2juy1MJmL/kCAIqFmMNpp9Ho9aV9Zw7Rb9gzLwaeO8LJYjXPxtMoM6qblftRqLBhhaZ94
	n8ur0d6lKCO1cE40VJwAMTTrw11YWQYdluIVGK4CVqsgfc3f+ZGT7JubrOE2kuGXccmcm4kouGz
	iftkrAfRbg5K3TtL6CAycvtszR3hVqq9ipe1qCZmoussuSsLYckBQAtUgKQ==
X-Received: by 2002:a05:6000:4552:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ec1af38045mr3711807f8f.8.1797526828306;
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 29/43] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Thu, 17 Dec 2026 17:59:41 +0100
Message-ID: <20261217165956.2732454-30-max.kellermann@ionos.com>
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

ceph_async_create_cb() skips a request that completed with -EJUKEBOX,
as ceph_atomic_open() resubmits it synchronously.  But __do_request()
also fails an async request with -EJUKEBOX if it is forwarded or
kicked to an MDS that is not active or whose session is not open.
Then nobody resubmits it, and the inode published by
ceph_finish_async_create() keeps CEPH_I_ASYNC_CREATE.

If the submission fails with -EJUKEBOX, release the directory caps in
ceph_atomic_open() instead of running the callback, and fail the
create in the callback otherwise.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4bc546c72f0a..6fcbe8e35774 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -637,9 +637,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* the MDS changed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -677,7 +677,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -994,8 +993,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
-				if (ceph_async_create_published(req))
-					ceph_async_create_cb(mdsc, req);
+				/* resubmitted synchronously below */
+				ceph_async_create_published(req);
+				ceph_mdsc_release_dir_caps(req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
-- 
2.53.0

