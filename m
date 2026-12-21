Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=RgMAgjrXJsFOJfyz6T7bKmejfHzzBTXK0Z+N3tuSWIqPMFPakq+A3n15qocMikth7mx9
	 VAJrGl/4SBA/3xwH67SojZSeYUgJQBahP7kLWLewcJMnp5OHyzIYt1H1Td9b3QTSTrn1d
	 wKGc4flYrFUwqwjCC/NGN4khRt+mTTJXkd0c5UK0ZdyH6ZOAgk7kbkWGoGTOjpDX01Alk
	 3WS4TNmJSXWVCUWAfgABdDt+8xqeHNBJAM9ciftcUcmnOqKsufzwrt5/nZQnc4jd9L3Gz
	 LcDa5yjWZ+hP+bdodidw2S1+jkyHvTw0C1nJ5cZvE0noEVUfzIATj44+kY+VA4HMsjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
	b=HltShYZA0JBy2IfDqaIYrFPlzKvkbarJRuXYNQpvOgcvJmdCS+siA6mSdkk2HBsHXwxu
	 stSSYLQ/Uw/4M4kTGCWicfRsY2tVfuFckcMVXYE2HzL15HyGFVCEOCvNVic8pErxGAm/N
	 MCkYDHQPvtZ4/ygdCbM5hmh9mdGRrADenpu43cMznhx0zgR0dcp5Hp3vLBOsaN3O5aHVf
	 bRtCJGqUbAwyTZOsyzXXr09q5iwWetGNJ8I1s4FLgVxoxuUaHxaxtZe3E4kdCcJxuD1Db
	 CJa643f3SHoRgDzQeJX1N1RZVc6PPqRygZJTxNWQu++3FnQU1DlexjkVk5Y8mcTXA3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="AZperx5/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4039E60710F9
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4039E60710F9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AZperx5/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693389f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839575; x=1798444375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
        b=AZperx5/ifLjv2LHmolsZk7P2eaZo2OP8WDKXWqUkMHfN7RCBd4t04AnrDKD+gHSva
         VTVU5Y1W3NOCrCvHOQaSk31sRrYPyRZXd0Dlu2GGK+zp7jYAbdrfAbcMr+2tNHYdGivP
         Lf8uMpio7DZq40S63tA8AkXbxCkiQxRn53Eoi6/HX/dL86DEmVJDTDbcMwNA8eScGyiI
         oMp9ptxtbZ0g7m7j89PzmRpOcJ1seIHXVkfMPfi+1j+wisvdSHuw9xM2c08eqsJLuOw5
         gvOHlOSwlpjpUcZPqV+EZ5J/8dqViBVyr1t/DdFd4p0uIyxXzhXGZ6SD50M8ZDFfH5ZY
         81Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839575; x=1798444375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
        b=wOmd4QguYCXStWEWO+Y8BZUJxaa0HGws3tPCZ2xeYLWvxfI/8lOloFZNbAFC7P2wrI
         g4z2bHbJmdnq9nUU50GFTKknfifNjccPg+G3OzAzIsnUNDv5tKiZDfixP/vsAFHVRvXT
         7rr8pfE8JHtK9G3kvsxLggBPTWwIhE1LhpS9gGG+Z7KGLg9GhSKeigDmToVA5KHbQL+k
         j4s51zA5W2oqmmSK8KgpWNYzpCd+QxcT8lFN0v7uEd4bpmwrZ+trlTITeFnSKDwVROdV
         qqrhff8Q6gACcU42rE0j9sHoba7WK21Iq0LAwC5l7qKsQOnXTAcm1OdqkLYrsdkbEwhi
         +Y9w==
X-Forwarded-Encrypted: i=1; AL+hErGDtFUjFlmvkWKL7/9oGHXDpcTMl0deZC3zqBUZXA2463OW94VhbZYQm2unQPN5Iyba5r/SA3P6JQkP@vger.kernel.org
X-Gm-Message-State: AB4q+uGJGsocZIxpYrFSxdjd223B641lIFCeW7VSj7LK+ewQ92kncWQM
	cwKLx8VfAUCJJi0NREX9vynlDk/QGCUQRfiOkKWxSMl7XJ4jU4PkFq/7Q49wuxE7Qxk=
X-Gm-Gg: AZFdTZduenJ5urQJ+D87+QnB691p6ULcaF1DvadeJ1YCaNusBEDrRhTF+i7Lrt0MXx6
	AWFC1yoHw9eqgzuw9SON5rbv5yHsZFE7gAxHugzyMdPx1B2+AMc7kk/W6wty1kLd7oISrAT+aQY
	e3KM1WEwC7kPVQ90B/ODIKRkcjECVH1gmnbb1LeeIskV63BN8qHe96/5sjF7vwU+rIn0f/Kgap2
	NfcrrmMocE/vEpVJCfqJ0m4vOZBtLdNOn5IFlZ10g2ebNOrUFyu6dsAVUuBuVe5h7uVq/TqnFOh
	H9J6N2Jt7usgCcSKpT7+BtQVpkrbqk/sHphepMVuWMOCnoQcR3geyDyaD+zk40nQO59x65yLm0U
	6qlzSDQ4BM25SOpEk40g5FCNeXJdUGYnM8pneryokTRmwV53zsFuNylkhJb6o/F58bPRZpJKlVo
	GMgpwRKkgOg9E+Jl2AXWWBmWT/cp/JzEQubpBhAM5xVpMUSlY7k43vOaSGt0oQh+KP7YzNtVsN9
	3VlDBXEpRXfFC3aFCCzoNRpyHBdyovu4WG95xFJzJPq/TvQjBdsen+k8jPeDBTbPFWrd/RMd4vZ
	6flIWhfwaMdn9L4swofREwx/9RMraIiX7h0mhmqashmwiFLI18N9to+O69dj1X3KohiabSqWL5l
	KBAK0WLg/1z6kGsXrTOGe5ntU9ZiGLoIG5kLYvlQgFgkrf/44iA==
X-Received: by 2002:a05:6000:981:b0:4ef:d1ec:db47 with SMTP id ffacd0b85a97d-4efd1ecdc16mr2863371f8f.13.1797839574700;
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 41/64] ceph: take a reference to the session of an async create
Date: Mon, 21 Dec 2026 08:51:46 +0100
Message-ID: <20261221075220.308494-42-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 11aaf529727c..9c498fba16ec 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -786,6 +799,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

