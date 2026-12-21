Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839591;
	b=avi+ozkoxgPCUhbFkYEFDbAIDDt3oljWJQ2tuQgIsqTLhkY+rO7HbIwuHrxosWYJV4t8
	 k/oPpvYAsm4KIK6BJ+R1/HrDK2ESBXXEO+Jq9+e+sY5fllXGfQbJS+Z4jIUJgAGgAKpK1
	 3eiK4RszX2HY0Dnr21xGYjea8vvtUJKDciM2M7y9NHk14oXLlwkmdaDL3bG7Eh/mAN/nv
	 Xhtks8Dr+HCVWFieQu2YApjcTQUbVmKbCNh9j3zMILboezwyHy48s6RC5ry1PQAlskyuN
	 cx6wpe86uZI8AgC9RNvA5zSNQnMZ1gyFeILbHc36mBQMf4dEKcwaH6oZegR3hcP6CNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
	b=bXKmI8uja6/IBiOi0U/hgNSeSS/Qlu4hKX596A3cH1XGS68b2Tuj+y0qXO8elmoI5Gey
	 jvYn5gMSBHKcW9yahFWMofFnvgS+bm3bBR80+WeFyuLQ4N4Id4qpeSjcCwKi4c3vUsOlZ
	 QwVxMvxq2286tCXAAacZJhWWXGzyEU5mJH9YL4fYJLb90BviAG2q2urxG1FhKJLxuE2UZ
	 HnpMVw7XvnvilUBpodG4EoO2ENEaAkIbGc/Y1D2zTE3b2wLSRL+AONBxvhJ3deKmhkAq2
	 tuWp95w6Y3Z0UEGJigvEl+1d7PrRHIunRdViAOA+nxWBHjD0wFQijzzHIQKnHWY+oyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=agqQ88j8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428B76076B62
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428B76076B62
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=agqQ88j8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27575595e9.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839590; x=1798444390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
        b=agqQ88j8q7MGbokfR61rFMN+rjWMOXRIASyVa+F+e60DctWLQbMmi/qLcCVwE4xYZl
         gwqZb+FVtexOuzbHeWR1J5JIqc3oeQWtHeRTQJPQNLHntzFrywVtjI059uVOG5nXQ8na
         esPobfqDiRbh8fK+7IqYZvde/Tq2YP7NetuLTElz+507qTqMMzv8SmORVEKeBRo68c4w
         /NAM49LkfAeMDjoS2I6f/ngmFb3qUnK/AadXQLRPFElyKSFT3AoNxv2hMGOq28Gk0RMI
         QUJDOGV1/9bnK0oOvn3TA/OUqYukzTsFpjn1eXcyyuaTpnP5xic/CNwyGd5fT9CluRsn
         lndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839590; x=1798444390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
        b=V2xVXeosSNuTAUKqstfp6VfBEsA5cXvQwLHJhe+5oKIT4U91MzO0rWGFeobgQ3+nM3
         zqp+xtztSqosoq9Icg9uXWwWqLSDYIG3DvNLua/r0co4/ecW3AKjpPTV5iCt+eY9ptYP
         eQrsxQRv1u/4e/woN9Q3C06RiCe2FN+bXwdiaRwfyBW3nAtXyELoupvBVi1o1514Q9Qf
         kMcH3JShQfgra5Ez9UubZ47qnLdqXmrAP9qhHcFc0d+WdNURlp5TJ+Ll8C82tWvpR5yN
         2E722ljriGRTm0cRNS+1eHfIoHESG/fFzTZOegayPr7ezCp3Ppq2De9zMnByDmQqEUlz
         XtNg==
X-Forwarded-Encrypted: i=1; AL+hErEiWW3mCuTWnDLYuJVpZsQDoZLmdWnbN8fE9abT7fXPBXyI2ZJUDfXtL3GTamuX/35tCs6E6axyiIUs@vger.kernel.org
X-Gm-Message-State: AB4q+uFdIeJNZbahlcP3FVzY5Sczsplkm49T6nlbpdj7Ctq1znbhmNRx
	n36Bzv9SQQU38Nn70eCtHIFkFP8ScJ0Lf1J2gwpBpsbnnyCLTyQrPsuSTMXG2dDB5oA=
X-Gm-Gg: AZFdTZdXblEYCOeqkUSmri2Oo/KlmJgTTPHcBwbKvT0wZfZKt/H/6G7tiAGe14OGvCM
	1WeqxpIpuMl5xFGE+gigvKXeCvIx7fvcH2A1gQtqS4RpNs0wMQeXOjsBP+EJglBCZY/27pj4za/
	E2xVpzG/7Q+fb4gLBtseF5TUsJglzLTqvjgtvCdE1WSEu1bjvixjQJ23rD27/V7sUboXfVYQP1e
	X3npHoGu6nM3D7GrEv3T/CXhd332t1qlarj4sHaJmhT/ZKw1GcCDDtI98ZsUkBigZvN/s8PQC1W
	uFZZ12MYJ8x+zdFuNkkKAE+SpNcIhpXQHOoELORikIwxwtyRHSib0SElxw0pXajqnE759ltzUtF
	pndL0gpRnsmcgLMdZQKVrTg1+cr5qJEwsQgg5+dpL8EoiO2QaNMw0E/D0MQ+8UPKhz5E8CDAT6o
	LUIANoobnAFYcGZPR9uRIl0HYthx68Giz9MtElWd1HntVO4Mp+Hvz/9jslG0/2b7Ba+upLS5rdV
	l+3E2Cz1XAtqL13g1Ii5qKO8AqFRm45fIM89AQ1vB2WpIEAcOE3WlpkGfvGrOOwqt7MZTRKT7Nx
	dPrH91DLWLKjuz8UjeUapokT1X0X9BqgjK2yEKs3+ZG7jL2JA/VEGKoOfqQjt1sD6AOdkI9O4ju
	NiZYo/GFTqwd7tuSrQtvSSL1UIfeFuS1u6SKEUuLNMAfPn20WsQ==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr85418765e9.6.1797839589651;
        Sun, 20 Dec 2026 23:53:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 62/64] ceph: fence the client if a split realm cannot be created
Date: Mon, 21 Dec 2026 08:52:07 +0100
Message-ID: <20261221075220.308494-63-max.kellermann@ionos.com>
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
index 2f1e5ed4a9d7..a8288f2a49c4 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1113,8 +1113,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

