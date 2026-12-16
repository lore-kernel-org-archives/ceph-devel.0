Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=ummVd3mMgXG5V7l+0i8QQDtSZoaQUWFH/Jc3lNkLTbEhgLgs0kCnE9ijbisC73FlglTa
	 Glqe8G6+V1MVPMiwndzJV/523CWcTA90ZA6uozSKQe8zQMX/M/HFctOLt82kN+gCtaXhM
	 d0b9TiSjm+t++pc6Ga6tI0GmuSzo3rPng6b974If8IrNB7iP4LxOI1p3iIC8iITxjkQLg
	 fGvXdZTmQRIlmotN9tW2LE/zor8uvDiJ275FfoCp89YlmnY29skRVlHqbRcU+TGKEeClw
	 m/YRJcqn8YjhS5e42b/wEAgL7Uhu+0VsDujchUCFYREirzJzwegMbCsDoejRvYcnxhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
	b=rvpfeBlf/C+0dtZIoQvYdjioFf0q3I78JHZk0wg+V8dSorKwt+OUicYIaqWNwliU0SuO
	 hECnl4UyEs5bDUsQgo44bVKfTCSb6GQEniZLcXrlAcsGSibyYhkIHMzrjFpVBOGsFppu7
	 L/DDKnjjZ08pDTjfILVrEY/L017cCTPfM5Mx/neh1RjbPiY93xuN9QTz5vy7K8kAdw4rJ
	 DHv314ZUQVfWnCFkEguPfU3pAsjJAeskrZHPtfSv4IfDVZWQVmPdMXWTtkn1wHkhATMNt
	 c3QkQqysNzea+exinW4SwWsYPbSI7G6v2DwnwndD8vuusbHnsecf6X4NMugHanJCkAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bQVUSe8w;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CD760A6F7D
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CD760A6F7D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bQVUSe8w
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so16758295e9.3
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441165; x=1798045965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
        b=bQVUSe8weveCFvDZp1OpBIofgwEvv632xzGaYhr/Xds7H8CyTfr8fPKlaZmoE1cyXx
         A7jJIOq4SkXFyWwXKALsBY+Wfim8sna3akVfVgoqMYKF3O/CqBcHvNhMiK9HfPTGGNKQ
         ODjr2ajWliw5gdPGxFBQatQp3eqUMEnHgwe3RB6MuaEohzN/2i3KAWOQF5W/CIz1swgV
         TPkGsfIXFtQuXc/V+FQ+G09RL9xkqrro5oZcqBuGJSfbRNhAFSzC5Ws310lbStjmdYrY
         BYry3IfIyhWo6Q1nKa4KHTn1UlM1H3LWyDuTdv8xv5dkhREUw+1IO7MNJI8mzLvbxHq4
         9AoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441165; x=1798045965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
        b=m69Ye4leCibD6IzYRODhEytGLvK8/+GynPL3hBeLglGFV/LY8KSofQStZyCFnBlf5v
         7jIaLdB0B+XBK3tVtwWJNHJEf92dDsaNL+wJiRHTucWfo0oMDmMqkhzDxRXI1iIMJeiJ
         iQ1LUDvKzaI8mnJWIiEtJ7xWXw4XqVtMT38Wm5Ug7svy1ufCT+bolL0FRyy6dLk0Fr+1
         birk8Xds/lB7enAH5JWNuW2S42TkWF3/g3dER5+uOlURgcvxaCaJ/9PbFEDl4AE32uZj
         NJ5fPdSexQE/2aZi36MY2npTtWjAz0yRgTtpzU+pystPhWBr9cgt4+f5EyW+nxI1VnrM
         Vq4w==
X-Forwarded-Encrypted: i=1; AL+hErHu7vTZFqi2Lb6JjfKJzgG6yn71tUSnBj93kLBunB28wFhszSrzVNQAmY6e4ykG2/TReT9nFY/gK7vE@vger.kernel.org
X-Gm-Message-State: AB4q+uGdnTXFA+6fMmi4kcYkFwtcEgLVsNsmRrt2CDIVPrEAhFUCyMqI
	X/X0HRmmaso1OpdHmu36EFYkNjiiw3Sn+TTODU1mA+eYxSBa+gXMU7a+/FKEW9hjdsI=
X-Gm-Gg: AZFdTZcnQr6yOZra1xENbAxJEDCj8DSw7prfrJXWVdezrb1G+HvY4/WKdOT/Dl+XcCu
	pMUkBdjkSLsXOWq8S4FrkHaUE/TWa2qHF9UlHZL1zlPJ4N58XY0pteEPOgPkm9a3eOpO7kvapNj
	nc+s5vOpw1/ZlgSdYn0zz3vKtZ5qEJ7KP3XJmJaw7b42G6XSIc4fTRru0w2P/t9Z8pOguga8Bag
	EsRZVn8uzxHkfWh+1iuXGiGuXWMUsv9UN4LMACtaNkf0l8kHEm8ILYMocedMSnU4/RbRt0zkxas
	UyjE/oggYSRxXxLQxs9kxDn0Q5rQzHUhk96YCR148E28pTsZXmTPHucAS9iCptMvktPMspbgRg/
	fUXUd2TfKKa36RCc2ie4ubaXYRiXN/Iaypdu1aEwJLDjGUvJKktYamEirceB/LGD9wIxjokWnhC
	g1n0RqPP7OJdlSIe1sYl+N6Q9bRWgF+s/HEGMkVChvZYmjO0XelsGMjJfkg4DvUhCgEuLNQDKTL
	KTxONIr/wuWFGCw2vLOPx7X4g06oIA1dGJhWb1cpUPfEMa/4QHa3vYHS+xkTkLeUKsX+4J22+e4
	Ns7r5jBPBSCPz/zFok5X+bmk9w7cnsPQDAGVkiQsCYSNvrNi5srGq9Y2vAvvCQPqo9ujN8bhPIn
	lPULJdlls5XJ3sCRwa5yJwi+qhZT8yo+npCiLu32ExtzAw+dReg==
X-Received: by 2002:a05:600c:c173:b0:4bd:896c:cad3 with SMTP id 5b1f17b1804b1-4bd936b5210mr51387655e9.10.1797441164960;
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 14/16] ceph: fence the client if a split realm cannot be created
Date: Wed, 16 Dec 2026 18:12:22 +0100
Message-ID: <20261216171224.1546604-15-max.kellermann@ionos.com>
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
index e71843704536..a3d44b8f38ef 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1105,8 +1105,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

