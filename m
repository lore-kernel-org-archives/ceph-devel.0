Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=vzKiNd0m958acUXwTCmwJoZS4J3vEP9JktS8mozQmkGst1L7XZMu5qHf11EEL4Mgw1Aj
	 WjspDsUiyIwmNSX1+2MOUH0EzlhBpa3g/pvJsO8OYnJ4vMA0pTKEI2gSgi9gVjoKalOFH
	 NJ8kYcyIRMVFGeI0qJX+5xjh/fyeeXR70qlcexYymIVgqMbKReUyyyBQ8/c0mmogzguSG
	 0/chYGIHDuwA64ZOG3erXk+QQeCBQGwxSU2avhajYxXJG/5qmrbnGgoFxgiFuxZXtGO7/
	 V2Z13EZhR4MqzwJB+UahPu0vTIUG2SiFeByPGGpv2sl1W7b/hEg4L5Z8NIotgLCc4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
	b=VZPxKYC5ftskX2nvPyMyuNyEovCl6ALzIrhuoxJvylM7eZhRd2nFUrdE/OJM9HtRwEMz
	 LMd/ni0k9hugTomjRP0HE/nJu4KwBPklBX506b/BDydznk4D+ztL/ZBScpdtDamS5K4Er
	 jbJF9GNHBThRyEdkfAwqXr+TQAKBRpOMUAN0FNovGMS6lCMREfPN0j5aepJ0oGYJmKwju
	 qvv18/Kx4lKnVokLZ+dRS8w+lUFElvjXxBxD/gb0/krvyBDjHYMD+j0aCHyhsEQAdL9JP
	 nbAHgWvrMHe8jvV8odhtS57i4eYwvI39JwQILDJYFaMrWOSHzhSOG1dk+lIZ7Hai1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cI1QvTGQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4840A606A6B8
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4840A606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cI1QvTGQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18367285e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441158; x=1798045958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=cI1QvTGQOl6CROkhemXBoKZV8uhR89V0enNkMOsJTAjGxtejmJflo9FGTXPa6UGy35
         qrp0WqvXaApTXN9PTzy1/o1nlhvZIm/nn9vfTipQO5S/dJ1W86JFR82FevIXoINCTxSl
         Uzct4/ML2LE+lrOoYh61yl86i3NGBhE7Q2aUBAvDYspbPB0oGCl2CP8Yt/Q4YSia7tf1
         36YYOLZpdj5kii07qibAdwc/0iRRKb4e7zEHdw8R9b83Gd2snNbcjX6Qmv4wwjsgpxFH
         llqrX5sOcm8p6bp0HlAXWPmgem0OwddmdvbNR9HMywRgS2Sg5Veitin2s5f2WumZQJBZ
         P4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441158; x=1798045958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=Tb+QV+p4x0+qlBn3BwExdDcmKMWkspyP8FkcaXrogz84WQdpP3t705RMLgWEByP6z/
         qCqaDm0BWft4nBVbbp7hJEq9SxeUXCkd75he9sW2hqxTuRzAonyDcQb6bBIx52/l5cOo
         Yothw8UOkBEdm14O8dwPOerjI2cRxYMvAHEHUCo18UXIh2bX7NE1jGm+fay1HBjtTQbK
         /AwVux5sTzV/i35C5BTPMVLP/VRwlXDMGkXot5WKqyi8nApxtXC4M2BVT8y8cmusObdF
         6ZHWdbfiK03JWl3oZQIyDVNQHz5S3zA64Fki2xYdXpRFE3flQ6jeu7sYcPCerB3o+Drf
         Pt/A==
X-Forwarded-Encrypted: i=1; AL+hErHfXr0Fc7Iv+Tspq1O5WmTXdUvQnHZ76BE7HJ1a1NoScGQI+6bVzk8Zch7aZHsObtXa4M3+GA/UECU8@vger.kernel.org
X-Gm-Message-State: AB4q+uGz/3UQ3K/eJpMAqwYeoAurkaEqUm7c1hAf9asv6pnS8/vFUfDA
	gr3UWrOB9JLaArubPduabRah+4kL/DeHx+N/X+FOjEajaSOgxgUXZoICvlWCOaTbH7K/nOTpPmO
	6H+NB2AQ=
X-Gm-Gg: AZFdTZfm+vIkr9P6YSXJ+1jw8pdaVEDuc8pbz4XDLyhARCYu3vVJdrAsRL5zeQrcJJP
	bJtoj0LaceqWJpZSO/vpg17+v/UqA3o2eVESRt235+IhoP505hlqgNDVGkXLEzGMGhw8PfNxoTE
	1imB8Sdz5q9+Hme0pAIwHP/jK7VjRcQffdP9/fs7QoWmkwuYAfqLXF3X1EGpVfL333H86SjmSrW
	6hMaAbz25D+nc+ofwq9y37qyDRzg4LgbKn0Kyf2DTlFQcy3QWkgQJRjuegROwVLPik/EUPFCKit
	ihFYGvqUI0ZNfcwcyLotvXIQ6fPfihoRoOa2Nj9Z6iYYUPw1NzuqUBXWda/xUsX1/MEunhgqf6e
	7AcDQ9TpPdSYyHEutNNXEC/cCMYlMtTxu2mn0lGGDMqlmoOiZW4oCp02o1hm6ha1UwvCpOIu2u4
	RHavyPqO7pPkyQF7OkH8PNHisr2/XQv6rKCzLYYLogMowJajCHEpJSo6CtqVztTAyv5Y2LIWydu
	PGwE/6ddRbEsUB64BiSjICPXQkX1EeEiZk7355MhYeCZ6dp1fR7Nu1lt3vNmW3fq2qmmt64HXyB
	QMDTDRZyEEYUrjkEA7Aj6B8wHr4c88rxEcv5631t/ihvkPkvqXLd8jrLD+BX8sVWo2Qz8HQn49s
	/gqPBhYK2ytD64HkJbD1lQqp49Yl54rKMVE+vRPKwC0sGyClOXy3t5+PChC/STKF4cx63yc8=
X-Received: by 2002:a05:600c:4687:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bd92e62863mr60880975e9.34.1797441157785;
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 05/16] ceph: fail the new inode if an async create cannot be submitted
Date: Wed, 16 Dec 2026 18:12:13 +0100
Message-ID: <20261216171224.1546604-6-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
wait for it forever, and the final iput() warns about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 058f53e24967..941cb3717de0 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -943,15 +943,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0

