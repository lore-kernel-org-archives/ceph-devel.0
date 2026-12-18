Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596746;
	b=Zs+hNMrq5vp+h754W1/dGaa8+aOW8G6mxOjBtCluBmTwpywbnxGI5PjYSPx9danLKEly
	 +n74QCcZ5Lk0AN9/G2C0w+lcK1XfIYRhcuKbrk2zg6kWn5X00liKgZeE+A46aLY4TEVPV
	 Z+YgOIDZZ/Cv4pybnYXX7OsnAOT8sGsmOhpwse2jxW9vMLGmtHl+HlWGAlx/v3C5Pd7pB
	 qFqFbNc36n2nCRCX0YJ0vvOF2koNuMaVqP3TjhuNCUOs99bwfWUPf/9mhKKFFJusvFG7l
	 7DT/k96FhKmxf13q2QN9YDWs7iSXhh6JsNgn8wVFtXN+boxtpLGBkzWH6qs0IPWc4Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
	b=zLQbSToApnT6D91Y6TirStU/HTcDRrpetSlpKDl5rcn0XNqBSro8MtXRn43Q9BW8qsDR
	 2tRgk9g9UBu3lyN+cmnbn8c6c18fHqAf4HrWeTwJhzwGujCmAjwCIw0/HNhoIM38j2f06
	 SVD0+f4j2KQQO6LzFSTfTg+UeVmEJCTzyxIuB2SttQafW/qEYGP9ggIylXjJ/Dh8nIUm7
	 gD/MXGLbUl90UIMSRtwKSKnKXdexW8bMitV9ggK6b4vnWH/CYdPU5fAlcfREUQv7fezT4
	 ++7UU6BgivCKU4klBmxbZcTd0/ZpiiYTrLOgvymSWKQVNYN2YdAdbz7wGPPT4ir3jow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b4ddZPl+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4379160A6F57
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4379160A6F57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b4ddZPl+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14940685e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596745; x=1798201545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
        b=b4ddZPl+AIsJdTOUDNnunscwFGDnoVYbEQGkMaWLdfejWjIVLpx6dEPqXxh1RcNuAG
         ohKVesx1DL53puLdp9NjhOQPq88iyLJD2G5RgzND+SC6IczUyy+PmNTUFFW8zghk38nE
         aJRSpN7FiUTQUBMzIQvgHCNS24puTOfRFn/xCZlOMlCYFzjHUVwZuua4ZIjIknrfFZba
         R5+b6nNG9a47I+k4whsBduIdxd9CLd1wMEOxHDwiggxDP9YsSFVotQvyiGw5QMot8/RC
         vaEqH+YZEc8auqqRfJI7ueqRqknKoa7SfxAppcUWIykkctZamL1TElWysPHzyX+x+aad
         Z+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596745; x=1798201545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
        b=ku0/G3odxV2/tYty78qb/P6U8ILV1DRwsKQBKWmrZP/H1hSefY47OAJ6vlRVzAVHJN
         +EQZcjyProFnV8wIddUsa/qm95AJhVQWWUe0556qMa+ZGlv6dw/gra/mPVGK9Dv0SUXf
         YOdUM5hFXAZg0bF9G5spYISPbt5lGN/CPGqj1kTZwAA9eorvAUtu1hvWbEBxyukh2oEr
         Ad/eCye4uyqYHVdYmxN9Pa+dEcffAVwGnfWYQcR3Sg4sfuoj+IJH56wxlBmYITXjkkWT
         O3HEoBBixmBvMLjFvKd43Af4ocWE+3cN/mEmqKMLLm5n3Kh8APtGZhvagCrNXHbkQia+
         +UYw==
X-Forwarded-Encrypted: i=1; AL+hErHOV1XX4ywpfrxURGpYCBcJX+Mj+6IwUYpycii+QGgM++khzcTM11MMvIIrOL8JXAht7zYYMTDSxIfl@vger.kernel.org
X-Gm-Message-State: AB4q+uGAawUhBDicDqyeOMmqozeEJKAu8c/jTLhgS+7Ra2Lj1uxUF3Bm
	c2RDj28LOScKjKLHleb6YJQQ+vXkumw6cW3RyJ9vMO0smA2fy8RqmlRq0ZsivcEKvxE=
X-Gm-Gg: AZFdTZdql6cXolUBBpgCKhHar/J/LbJLg4btRa7FXk9bct+Oa15fojItOwIXGdCuQ8u
	sqSNvlHAtxeIbrjO+ZTKszz7w5VgzpjHWecZMs5k1uvdBO4fewpRNsll9JywvhvXURE6aCml1aY
	2nWqhUjLnpRlOAm6BTjPGg9AQ6ciyH4JIUiuCRWH63K5ioXs0BEU+7hVzmmm5p91mrwjka8m5f2
	xt0X1W3cCrSCKaKwgvBBKgd1IUXfRSkqEteYep1yaXUx66xnguYR+utriTJJog6CR4BS+r9UQ9v
	jxiXEY6Hj7owOUqUT5gqjTzCarWesvWDAM+pvgAnbbvyvyI1jNIKuxOX9LIPAW2x+UkGTWA7YCc
	IVOs45m2v4gA7Q3ryi30Xc8n83SQDOS9DYlP79JfmhRJLl9o+qzCcc4SU/3JaWZwjP2agZLlYUz
	l8Mqep7vYZ2MGgM14vWAg1CMe6U/n4FFWjerCsOnxB2Z7dyU+uiPmKOG9pssf/155AFQAZYiT0i
	6o6gmuPKvwXDDd766OpEHwJJ58hjODPJISwoc1LDNZRPM1XWt6F+mlksCiK1a8WhEDMiJlDNKB6
	ZBnjVYcJEN3KUGTgDEfCy6kMDCS/FzDaz7k3CKsAGgxa7FBme89OV8RHqIYwZDvCuK2exMGqRVj
	BZOWozuO4v4zV6kE4J7xZI/tLkriBWYlH7HPbCDxkFm2Qsf4pbaQ=
X-Received: by 2002:a05:600c:4f46:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd9e069d07mr83667295e9.3.1797596744552;
        Fri, 18 Dec 2026 04:25:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 15/51] ceph: release the new inode if ceph_get_inode() rejects the number
Date: Fri, 18 Dec 2026 13:24:49 +0100
Message-ID: <20261218122526.3429257-16-max.kellermann@ionos.com>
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

ceph_get_inode() consumes the reference to the preallocated new inode,
but returns -EREMOTEIO for a reserved inode number before it does.
handle_reply() and ceph_atomic_open() then drop the pointer, so an MDS
that replies with or delegates a reserved inode number leaks one inode
per create.

Release the new inode on that path, too.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index f995d17f1c08..cca3d8bfd865 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -285,8 +285,10 @@ struct inode *ceph_get_inode(struct super_block *sb, struct ceph_vino vino,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct inode *inode;
 
-	if (ceph_vino_is_reserved(vino))
+	if (ceph_vino_is_reserved(vino)) {
+		iput(newino);
 		return ERR_PTR(-EREMOTEIO);
+	}
 
 	if (newino) {
 		inode = inode_insert5(newino, (unsigned long)vino.ino,
-- 
2.53.0

