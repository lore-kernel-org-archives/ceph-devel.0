Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687637;
	b=RshrReM8ATBd6EhmFNM9AyONfnmK5XW9ItNHJZ5e3Y+YzySKQFSm8OeJ6w89ymg6yF/q
	 i4PGJAJBMpfZZ2iTDM0hjmw+1KilgPhKrT+qjS+nSLHNkkwJElAySlt8C2NBrJ7XP84Pb
	 WjgEKFdyfe2E4snzYKF2pc25aqS1QNsqt3DAPxRFUPncLA7BRUblb6XuXKXoNQHS6Hkn0
	 HSE9SNkZkTvELLw54BHTOGaonbuzDa7nAdfLeZ1ZQM66MOPlC9CBwjXcBX3Zuv5iai+J6
	 q3BAnVB/2cdPpvVCFlWrMU56TGfPVZNTxFrsZ6rF1uj0W8+hHDHoOMy8wMwe/TMzC7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ihnbLs66/6QqlEJxFuTd8fSIimsby9tpSAlPk8i8ujE=;
	b=pqubSgjeaQRo7ZdQAmun9eKk1XuPQa02zOIf5l+3IKaojRkodW53HpRQkWDO1NRGYdbO
	 M9qhswXs8J81RK/xVa/zWxD1ZLcO3RhdP/XokYS2roxUaiyulWn6pWhVo6d2Lynn7Efl6
	 k1toH6jKbZvneXB2u0THlKx03qkXIQudjuCAL1xq3Sx9Mv75aehpbo3iL0oT8Nr7jo+yt
	 iwn36B5sfIsCk3taOmXru7qg1zYtKxf9F+VVeTN8+CxlPTnzMexMf10Ym5H8WYzIoue1H
	 RBoZ8umC2+tBb1C8wsjbjGODt/eVC4fjsmlPCQB97fy3KNEPebHBtBvsM943lG8i7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKTl+tVW;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6E8606A334
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKTl+tVW
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1a4443407so14799635ad.3
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687637; x=1798292437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ihnbLs66/6QqlEJxFuTd8fSIimsby9tpSAlPk8i8ujE=;
        b=PKTl+tVW2G2H+RywjSWYgmPJPgPPu+mZ0UHBJofbHG+uWqlL44MxFKm+0cV3eMWlmk
         m21SP5i+Fp5TZo3yjrupo7LtmAn6ZrIszXk/okRAwxUlKSIi8Co4/8toG4YCjO/hJUeR
         mvLTbjsI5Us02ggUKQa5xGtCjhpJeOWNu/e86S6Eq9mvbqOBKH7aCWvraTu7Rv7GdBD4
         X7JDkOeGB2q2uz1DDSZbkhVvfCiH/0XLerVjRB5EQhOJHIsebBkeDJh6qE03RCrISJbb
         5YjWOEtzFeXUTpWE+kC59dU4SGFGPUHolRgND44WizwwTk6kqxjF3qIrp2SwWeVH9ZwU
         5s4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687637; x=1798292437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ihnbLs66/6QqlEJxFuTd8fSIimsby9tpSAlPk8i8ujE=;
        b=ZVJzpn7yqNB2Z414+o0lDPEYTMwRHyLeD/if7wBvstai5C2mjPKrZl2E58uqYxm6ls
         8nw8hLiteDtyC69G4fTROjsuQGPGlMvEGwPNB/4RBTFQRilhawG0MoxflkLWms947RCe
         f0I7Y7UZQ5b0sv12SI76SGetvkHijAPCEtrvp0TdZNzZ6QhIDCD+X3cOEv5xGdNVUqUz
         u5XwV54nlB2qTv/TcXswjmQwCSH71PCyqpOlQ9WwgwHlrgdbcfY2RmVGA+475qOmsW4o
         KOmbzQOggCh3tNWBZUs/yIZWcbDeqtwCfJRbJ19fOcIz/6Yfg4xMX9gN/h+uzIA+TiDF
         AkOA==
X-Forwarded-Encrypted: i=1; AL+hErHL2fK0/HkCOonOCdy3tlKWSSDi4zi45pJyCHR6SIF6xZe75i16lGCBb+vNvAhrNLSyjjJvnMUOHxoY@vger.kernel.org
X-Gm-Message-State: AB4q+uHtlC6v3Q5OYvgGEf7idQ4/90lx1/SfQsHfBslw9oJxE1HdWJsi
	Usf+2SezvFVLISF7ODqCmchr0fJmMg9a8GvXFeXIciqV6GEVa57ENcxC
X-Gm-Gg: AZFdTZcz3CPBFVIfiB9jLTR1w1AGHIwtMJPmNTY1ryQL/dCnBT4K2sfeQcVmYj6wPa6
	ukwZIzhWMY5tM2JOKUlBFG6qwWCB1NkV2rnVytYS4+pGo33Z95p7vbwNIRvmcYV43g++URVZfbj
	+YPVBOWIRbZOPk2Wb2xk96ewjS+QB3EZDTo7swo9qYNw7SN+xsgqw7zQoGPZ5VrJQ3IaINPPWAu
	DCCFwWtlgSjxVh5OtylqNolHsdq7Xsbo+PrPdKy0fYeiShaE1q8YOpZ6YCHhtQ13NhpCtKCpPJ2
	P/a8lsCzXrRvOIV4ytoTZWD1qroUTd97TgyvhMNbSEAMbIw2vu4Ze9FD1eroQ1wO9VWO0GYBszW
	0/SU42NysfHT7R2b6C4eFILVy7nraCVLnGbyQJSSQMnCXopgCrmCUP+qvOPcW6iUauskU9/iNdh
	BIwWKQhrB6ulGZwdSv0JGFW5LTqN8i3u70DzHamQqqAZ5Kt9KlCwImkrcEKunMjMkK/BLWJk64J
	VrLABSJHlgs4m5QfWZ21e7KZjXNgl2OpDAVp0jjZ8QJE7K+bD922/g94RPyq/hLk8KdbT8kC+P9
	2ileEImZqTVu0T8548GVXMfp0rwwvO1hRGURohJfOtRMDAIMMNpoq/8vDdwVYBtVO5fPrMYCTtY
	I9n9Y0cRb6lmKOdxruEF5
X-Received: by 2002:a17:902:e801:b0:2f3:ff05:ad67 with SMTP id d9443c01a7336-2f590d768a4mr14747805ad.30.1797687636531;
        Sat, 19 Dec 2026 05:40:36 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212433sm11760475ad.15.2026.12.19.05.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:36 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] ceph: read cap->mseq under i_ceph_lock before sending FLUSHSNAP
Date: Sat, 19 Dec 2026 21:40:27 +0800
Message-ID: <20261219134027.3862820-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134027.3862820-1-zong.carry@gmail.com>
References: <20261219134027.3862820-1-zong.carry@gmail.com>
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

Both __ceph_flush_snaps() and __kick_flushing_caps() drop
ci->i_ceph_lock and then read cap->mseq when calling
__send_flush_snap().  Without ci->i_ceph_lock, a concurrent cap IMPORT
on another MDS session can remove and free @cap before cap->mseq is
evaluated.

Read cap->mseq into a local variable before dropping ci->i_ceph_lock
in both loops.

Compile-tested only on top of ceph-client testing (52117d176e39); not
runtime-tested.

An AI assistant was used to help draft this patch and changelog.

Fixes: 0e2943878942 ("ceph: unify cap flush and snapcap flush")
Fixes: ed9b430c9ba9 ("ceph: cleanup ceph_flush_snaps()")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/caps.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 6fbe7ed4d201..2fd48b8cb198 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1851,6 +1851,7 @@ static void __ceph_flush_snaps(struct ceph_inode_info *ci,
 		struct ceph_cap *cap = ci->i_auth_cap;
 		struct ceph_cap_flush *cf = NULL, *iter;
 		int ret;
+		u32 mseq;
 
 		if (!(cap && cap->session == session)) {
 			doutc(cl, "%p %llx.%llx auth cap %p not mds%d, stop\n",
@@ -1872,6 +1873,7 @@ static void __ceph_flush_snaps(struct ceph_inode_info *ci,
 		first_tid = cf->tid + 1;
 
 		capsnap = container_of(cf, struct ceph_cap_snap, cap_flush);
+		mseq = cap->mseq;
 		refcount_inc(&capsnap->nref);
 		spin_unlock(&ci->i_ceph_lock);
 
@@ -1879,7 +1881,7 @@ static void __ceph_flush_snaps(struct ceph_inode_info *ci,
 		      ceph_vinop(inode), capsnap, cf->tid,
 		      ceph_cap_string(capsnap->dirty));
 
-		ret = __send_flush_snap(inode, session, capsnap, cap->mseq,
+		ret = __send_flush_snap(inode, session, capsnap, mseq,
 					oldest_flush_tid);
 		if (ret < 0) {
 			pr_err_client(cl, "error sending cap flushsnap, "
@@ -2785,6 +2787,7 @@ static void __kick_flushing_caps(struct ceph_mds_client *mdsc,
 	struct ceph_cap *cap;
 	struct ceph_cap_flush *cf;
 	int ret;
+	u32 mseq;
 	u64 first_tid = 0;
 	u64 last_snap_flush = 0;
 
@@ -2840,10 +2843,11 @@ static void __kick_flushing_caps(struct ceph_mds_client *mdsc,
 			      inode, ceph_vinop(inode), capsnap, cf->tid,
 			      ceph_cap_string(capsnap->dirty));
 
+			mseq = cap->mseq;
 			refcount_inc(&capsnap->nref);
 			spin_unlock(&ci->i_ceph_lock);
 
-			ret = __send_flush_snap(inode, session, capsnap, cap->mseq,
+			ret = __send_flush_snap(inode, session, capsnap, mseq,
 						oldest_flush_tid);
 			if (ret < 0) {
 				pr_err_client(cl, "error sending cap flushsnap,"
-- 
2.49.0

