Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526808;
	b=d1fqhFjedDTJM8La2QbiTCnEkf0B6OX0cHfK3JkfQ3AJo+3n1KfBJGqD/R2lFjN7hXea
	 MOR/HBiG2NUz6znBCRZiI97ILbquVvZ/PLNX45QO/YUxbTNg4XHIOQJvOPYHOUA/qA9Y6
	 YGgiU+sWHtMI3epEoY30vupL3DA7nO1nS37oDWRUhT3zRlBICnVEsYvXeLzIOHOnxSUlT
	 A531960Og7WBss7AG2aj5RU8OrtECt/r62H5JCqY327n5uV50QfIBIRBCYVYowMUU6nhS
	 IiGT+AW+ZkVkNWJ66neaEvZ08zQYrMAsmhbtYCav5DYdLsvMv9oF+nK7yvTYg3MqupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
	b=gokYsYh+bNU2eqcSh/wcqjA+JXQCNrPi5d/L+t8t5tqeBNzaceEbq9ZOjVYzUz3QJyup
	 OjgImJ5DU3DZ5dNLsQ3TJuQfGuDIJ56/XbyOSfRNd6UVIl4p+33Jn4pzs2Ac/7Zs5XmjL
	 lp7iDKc8m/XZAgAsbfl0VJ/zFYJywa25opgE2hnNll8E2UdrGMpKl15JiFJFqrNM7QDcs
	 utkDc965bcqU1RNU1Ulr0vVeegDd+ieGHVYCvBbAmeyXHyyYXTryFsyaauF8qznGN0zpS
	 wwQIF9uPw40EfeIFuB7irLMO6e85tJJzo2HLCet683k//5ZNykUFYr8BOK0Lx9KS5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EpeqUmch;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4856606A6AE
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4856606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EpeqUmch
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so8755275e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526806; x=1798131606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=EpeqUmch7Ro+74j6SpyAb5UZvHB8w5sw4T29mKKdqUq/vHXVgMr20v1WKtBTYK3uO2
         Qs6AtA6VIuOJOXgXZ226DYiObUQBsfS8K/jGr9HarHOVXXlnSfgppfvrP19B+wJr5j4g
         7fFLmKWSr63g1GYGDVGasfdOzbd8vaYuWBI3IgOBcTyNb9BDPJAxXxEC5LCRMNYRpCPN
         UsFLYbRq4GHbwOU6+MbqynXH+Ot8XPPSAzCAjFT9kDg/DO9RSSPhohZAobPZ0uGV+P2B
         5JMpFYDMUiFg0VZ9AN/5cAO0GLgIsqsoL+irxT+j31GoLkfI+qAXOskMY6xaQLcO9AkH
         KDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526806; x=1798131606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=bLRyqJt6vgEuHUuYt1ndD5JbMTpS0VqJiyGFEvvb14Yj4NSHXfVAMLza1xDeDhJ8Uf
         cNVK1CcxFm9EhqSWJn6MJUZEijoGdW0JCwBgW3Z2ALt49n2PEafVfPj8fJPt1PgoQY68
         jsVs6ds4/8a7xg3zKIGn1pP9Ulnu/zuuQS4sNuT64oOKNV7t+tevDEDpXsdY00uepjon
         SSpQttoDVs7z+iZk3oXQk3jIGzNamSXguBvWIs0U3IBQejkxVy/KzE5w8YIK8JoXqkpF
         NpiLUjVysFUCKuQu13YOeQdNB2Hq1t2AaG0W51PL5j4KYB7k64C/78RTPnyzS97wOx89
         gH8A==
X-Forwarded-Encrypted: i=1; AL+hErEVgPvgK8Sk09kC9QhkC+WecguMU1T31lmfECC5q8cLU53ilDQcWjaak3wzJs4IhMeXzacDmX37P/Lq@vger.kernel.org
X-Gm-Message-State: AB4q+uH3QTsB+GG30ZfLetPQ3UKMGGiTqnbgF48iIoNxQvzNP6yp2+DU
	Qj205kCBNIeRgllqULQuJ/TOXuYnE5PJsTYPx32hFounYEi5neNVLLwbTBj95MeycQU=
X-Gm-Gg: AZFdTZfRxQKTAWtf69DfbU2iqTeXmGNDdJ0M3FF/h3JmqAHXgQ+i8ODKlUNF3BiLkEm
	l/BAvT9kn82N5v6IWBkjHK8bFWuSnEZr5cTBp850rToQOri4NTWvw/nsHLGY1qjmRAz1lQmoyDt
	h16Tkhye0CFn/SXeoSGMp41k4rCr8Cqv2GYhwbb3Ui7d2/eC4oM+NxwryhqSSckTRN6iGFIxSYV
	iPjTzjMq31lOJc039kRoN6l+jizeRt/HAzwn0Swfv2lhur2FVR7YzpxP0qBgPI5KCnMoLQa2JVt
	tNkqQV96rQlUyh9pR2dYrydPWYJrTLKg2Am3VrnvTYe5P6B4LbVbI3Me8vr6ZnNHkPtTC6QkhtL
	5+W5J5wXXUjVqlwmrKjjrENp1ZTe9EGBqgR5IpXCqbzmZdXgtahvvVnfu+1hA1K71Y9MF6d/OLi
	VwZiRSjfJrlgaQJTT06Ms71rTH4CaVXYRs4YtgRwxRnOUvV7by744MYq/+GgOwv5+adsHIp8DkO
	Omh4OaSPUyLjh1tqIaKoBeOlyRmvx0DwM0f0YR+oIPGgeND1ZvdeQlCUPsnBZIJ1rvfWj8yVYrO
	HGUTLZuYiCu8bUipzigU4aVQLvMdjLDrfsqMuq8TuqalSLbbuXL1LKwAkx153H0egywHfX5KgfB
	LQc15zYfU4rHVPj5zlnH4/K0t7L6sKAlyi1jb6h72fUmul3gN3Bs=
X-Received: by 2002:a05:600c:554e:b0:4bd:a1a5:c632 with SMTP id 5b1f17b1804b1-4bda1a5c6abmr24234845e9.8.1797526806244;
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 03/43] ceph: don't take the root inode away from the mount request
Date: Thu, 17 Dec 2026 17:59:15 +0100
Message-ID: <20261217165956.2732454-4-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0

