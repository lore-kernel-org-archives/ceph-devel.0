Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839580;
	b=g+/jUsr9lpUo6XJ7ImBMX9ZGYb2hRJ9QuqUnseLYqdXcKQ6m6oT59dPo3MAAI94+n8jX
	 q+A0ZhzN3OlH4epkxft2TkObnjAL68ZUOwD949HIeRX0XbxW9iPJ13+tp1lxUmfdELyzo
	 P+/TJ2e9JWamlETiT1TmOf+3FIWFYK6yp11CzssAyP8W/xv5bTXZ8kW6SvMS+gcqmFBOB
	 7loOEGe8vJ9fxCApVHslwP/Xa9e86ILJl3+152Z742vMiFPVZHCtbKpP5Mjw9NQCTGFEa
	 jo1jHpORq5QGpSr+3cLm1jtaSUiRiFzIlnacnrA/6Amcp7KHFGBsipgXmIaoDv3cZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
	b=CWnPH+EwNGGsarx3tWGMF0fnnDelGu9vDRHNEMrst+EbstjDNzFwtqNvltgJKDpx+Y2c
	 kuUNN86PYXN3I2OuUcQF9dRIb/PpnvihhlPEsOF74pTEqVYophwCiW/J/Nx7fe871oJyH
	 UCUp+Y+l8fS/SAV+NkuH1LWZvlP7Tf1HafWTF8rjbwU+8i6727+GS4kqqwG/+F9EnGweY
	 VHVQyDWeHiTzni4YHy+wQ8pbh26hxqIT/CgJI50bq7zneyAtx2jSZpTh1TEUlNrWkGSuq
	 X/WcvO9dlolCIKSkGFxS1e6xbrYSp/8Lrv5dgCncA9bcVeynirA8unYvUl4XUthUurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TxjuMTQG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E296072713
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E296072713
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TxjuMTQG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso608201f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839578; x=1798444378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
        b=TxjuMTQGfVg7N1ONC6c5pk8FUeZOZNhaW0B30Vg5J80P3ldUMX9wD0tgGUbllWLAmo
         ZL+sh3CwlQOa/cxyHkwRRwWLsaH32+iAcVcUbsLDFzVwDdU5Rcf6ziWEsegPKBNPjCB/
         4SHlvOczBo9YuNoV8UEcn6/aClzdNVODtxvuXLEoRGg/5hcghXIbmcaDp78SQz3Vx7V7
         s7YaF/l+E2qdhn9iEztL5q5uC9etP9nPlnm1EVPT/bdHsBSTE0iS+Gttg/Fp0Mn7k3F5
         NDFjEyYmAriIjq6blzpkOP1WxHEfAPpSAj/YgboRNXEqjPfsgl0mvvErzScy6Ij6dRYq
         7Dsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839578; x=1798444378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
        b=1UHZHOlPh9b55fP/RaQ3/RyVZrm4MNzJeRY8MdnSXTs11Vuw+/CGVwVeeeNuinT1Jv
         mmdgCdbEUP9OXAMG9TedbFJ9pYImVKdQSR8tByvuKQ9nmLU5d8WOQYNRCSUZqgu8XNSz
         jtfyB8TZk/arwSEqO1IhdQPLPykcMz4PsvxRrnT3M0bup2is+lzyp7LcgE7YYlE9JR+q
         XbMWSUpjffJ19NhxLV163s3LUK0jo3m9v3Q6GCZHZ6UwTtIHxOeLhWh85kD6lNCnhclM
         YR8EdgNRiz+u6q4HPi2yyH7CXbyl3LJXciaJjyR08AMbd2xsWTqz/1/d1cGQtz/uaQRT
         KAKQ==
X-Forwarded-Encrypted: i=1; AL+hErEiR/s+vzgafoLvWYHM3B7YEeR02L55YgFSF4ckGavUCVqSlZvLWhUTzEHLK4g5qY7S7yAWKf/7pvay@vger.kernel.org
X-Gm-Message-State: AB4q+uFUynNlp0HMJxEaA30geD6a0Sml9ndGCjwxNXtpQrWGGoCK0Aq4
	a8r/mFeKHtKDjtmFKyfplE4WlMgg2nZ85HISLaIieF2o6gg1R4++fsocDI0+DU3fnOs/KYFvzjc
	pkCwO2VM=
X-Gm-Gg: AZFdTZcckYigI8vuP5lrsg5gZ9Kl1liYExps8SLWWiENOgg4MuMj1oYFxkDPgRC4Ss4
	fNn6t7qyei/0EB3bOyDFrPINY7LH4W2fthH7WNIhSrIWIaAneMSHc+cHN7N3lHAsHQIIOfsROwq
	MJXLsY+RulwKe/W/rRsRJhWmqdoqWmUCZA8ww3w60ae6qhpGIe200MvqcmYwInabewCzA8xAK7P
	ZdP0w8Xym+4RYZ73HWBmPGN7qj5f6/pO96RJ2HITK6s5kt5yMXoqkALqFaYIxo352X+wurMqhnB
	h1IF+u64FtwC5v9ETxTdHuF+ihoXVAWakN7U4DwJa1ukRkzL3gZoQmzbMeYPncAXivNmzJKX4g3
	nkuj+C8O7F9YG08TXCC5aermh4Su238+ql6dFHgRbGu7WwIOsnKmio58JANPHSJkFNXygXFYWtS
	SZ7WN4sUcXTKFj5Qs3hbsJMZk2Jm2lcRd7vXyc5m2IhdtA90Ix9Xsq9mnoEB5swSP5QJ2gUl83H
	9Nz4zV6/yFl21tP+wCky2nbWs3Yg5VPPoLjN4GtzG6N9iV4qLtraI4z+MeumQMQHj452GlP+CdH
	GieU9B2mVZCDvWdtlqFukHvmbvhtJ5MmeQu1H7zCGZXYsDSulQ5aphcy4XpBjTXV5vsg+x+3akM
	pXp7uOF7eD0364MZXQ0K8hJdLH5JwJzoiE6U3N7Im+T4MyoYIuw==
X-Received: by 2002:a05:6000:2485:b0:4ac:7595:6f68 with SMTP id ffacd0b85a97d-4eef6017d1amr8888948f8f.36.1797839578244;
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 46/64] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Mon, 21 Dec 2026 08:51:51 +0100
Message-ID: <20261221075220.308494-47-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
index 7448de1a0cb4..b41783f91b49 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -638,9 +638,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* failed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -679,7 +679,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -1016,8 +1015,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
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

