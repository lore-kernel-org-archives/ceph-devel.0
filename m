Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526827;
	b=ny3QBgO8wSCyqtfKP3bgzjl+jc8bhHF++kflrgqBQ1nl0rLUbRjlSDwn4cGhilengwjb
	 dsZIRygeRC1IjAcsHCJXQR0fZ1IoMWbBCJN20e+GcCXnn4n7Zw8Vg23qhRD3V5nCJ0ysg
	 lzZfmzB3eQB2U4hEW1YHEfLzZ+6jW7aWgE3TqZ2m3MVH5wa5AL+1BVnIDYJrqBhyiFhiE
	 PFKy1bebF+iCq1tnOP9emzPIpXxfXt0axhk9/9VNh9io0IW1ygnshYCucW16KFGS1u10v
	 wX3/VtOWzKOc4hoHxesI/MTZHmtm7zunbLVNzvw4Ee+P/yW92sSSnTolTbnNyMvxr6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
	b=FUBOZufhA3WkMqwUe0fhszBl4rW6vu0Ey0WDSSd/YNYGL0YN+AalXMA8cbH5mrOQhYMT
	 v7iLUggoWgsdpjcWDBrcnuwSc0kFCna79FwUgEWz/YoxC8ypyl3DdRbCjbtRRUEQjYntN
	 0PFsR+/DYuDbJIqDqhGk370SvHJszqujXXNTSzC1iNowoyGQOIMwMbS1GXG8I1HlauDwL
	 bkbS/sWzmf2MCaiKpPcA+pL2odSTd2MKONAWPUvFdEiuNeOUhNWu9BRF0S5qv3dsb8LPz
	 ypCvmU7NUHIwpU7sNy7ZnDnklsdQSvn3YEdcvxSw5MGVWrPKzykD3jCxQYxd1WU050Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=W5Pf9OwD;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7C560A2629
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7C560A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=W5Pf9OwD
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso747697f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526825; x=1798131625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
        b=W5Pf9OwDNlyJxw5VMXpQIqbgMHkaR3Lb0Q2v2MGDyrmDE81ujVKamPaa9aqcicWGpV
         S0b0rQ6ijsuRUC3Kc3bqOQmTvZSd8+vnSfJhE+y6G+zasMuU7v7lRhk8HrZBmH/2VgIr
         iZLHBEUgA1DjlJniANhdby8/c+dy+ytYfVsEEb566biRu/m6yES+YurIz2zG3wLeql+l
         q/wE0rW9SQNjBszIx4PP4hIiNjNw8VVX+YmLubPcMR33imVOeP/lQn6o8p+AKd5ajkUm
         aTt8s1XJ1DQYI/IAiwl37ET7Fa0V3Ca0XxUnvCWWEOPVZQUu3NB4SFLbOF3H+b9u2gUI
         k7Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526825; x=1798131625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
        b=qGMLMlaKXhaF34uK5uJlm0ru2cWWsP0SD007wFdzubALSxySIAEZraChBphDYt18VW
         JUAVbUyYLooAicX4LGrsEDd466WUxMeGDhG+w14HWCOnD+s4Kti6L3BLOtjlfM7Wb87v
         tJytSu9enNzOaHsqVweItHh6Z7C7rvXgv5xYTGGwTHcVUpReWER9y14cYTWm7/sv81RV
         0fIevQIRlxDPronpPhDNI+pTZ06DJC0ro+pVzepo6dmg5fxDwBYTd92GW2/r6tv6qK9u
         QGpcxxYTt1UsCBAPimMKGWpmU1y30hxRSJWYGLsE7JZGbhti4zKHMtfyccqCmn38W/EC
         yxyg==
X-Forwarded-Encrypted: i=1; AL+hErEYycAiXxi2DI/CR7uCWbROdGG+NhvEkve6eBijCKhtRHxgvWMngQXx2dSxbkG4wP1wpNh5m/QzA4t6@vger.kernel.org
X-Gm-Message-State: AB4q+uEMDtSPMe/2oy/Nolr93TSsQNqSV5/POBS/nyKHLo+UM9T+V5MI
	yXjbB6WC9Y0OS+uzI79xeybGzrDa0wzmfMEMbQA/p9Q2XXSOBkD5JHz9GHcX88CFRao=
X-Gm-Gg: AZFdTZf6ow0lgLrh+Tl5+VdrnX4M8SBJ9m1ymKU11efOGkOfHfcfGfshuT4rt6rYAyU
	ZUFwyRWwQ+tKfQDVS93361RBdtHWoZ2rH2aqx2NK0URk6KjzQAbiw6x9ge0IeDxbqGZskrJqQB7
	dSv1gqsXvS9XZ7HHwlyjUKyBerMq7jDyUh5ohvgr43Eoyp2RfpQIdb8ZncQbix5w2fMsXY8RFX7
	tbm+kJKvqMK/YIcIsRMMzi4ZNT9hvBRnh7cGxON6hy+BWSglfhwRs9dt4ry30LR7jxOX893Cy9m
	KC0bwdG7oj1myO6miDx98U6ezpgjr1rfnnIYY2EwI3NbFblqFrs+lJ6P7FZUerlR2096X/jSnB0
	ylRevvDfAmCIjj1Vpqiz0bHuIbSyb3FgGYsP7XUGYdWyJkXNv3GSn8S24CvQEUY7/22pUI0QKZI
	mUKvsvtHEGEZqRSimhqQDWY6vcwsa9TVGYisEVyugQcjB1RZsD4hToZ07iVFrvUND8BMUoMFHqt
	uYnk9RCFMxBZ6ZuZrzKaVREYfmh89gQVgLwQyzoNRW5u4bIF3cWJW3ubkO9QQ+lgPUsqPOtnOnn
	P46z4RqcRnNrb9iPdwxcgYNPeACBl4eU4hEBb/PGejmjZWtSKzLj3bp1UgA+eZl5HUgGZ/Vujan
	MnFOTF0j8mfk0UB6E7RglYlSr7DUHzaSLp+vjHrjTgjDNZhRAh4LKFl/TA/foHN+xWta6BORy
X-Received: by 2002:a5d:64c9:0:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4ec1e6125acmr4411359f8f.15.1797526825187;
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:24 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 25/43] ceph: take a reference to the session of an async create
Date: Thu, 17 Dec 2026 17:59:37 +0100
Message-ID: <20261217165956.2732454-26-max.kellermann@ionos.com>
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
index 8823f256da93..f81995ed622d 100644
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
@@ -783,6 +796,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

