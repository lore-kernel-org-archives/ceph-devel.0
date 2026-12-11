Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950495;
	b=T/ygKMggVEVHrRyRyDcrI0TlFYz/zYqijfSfNxkLLwZ9QjR7uUbLllZGxL9Qui8PGVk7
	 YXwBrx+Z74oKKqdccQ2Vkvci04ReB4QrsHnoQ/fiLSzPnW07hwCQwlQPardIGkhfbBgcV
	 +OYT8d832Cb+PxNzYZFX2lWnANL7Y0Byk8bx1en5Qyl41qdNmMmo6jsOsVkTzqZPFqnNV
	 sDuHI8Ob17gy06O2cSSGe7y9xUfquacdx2fKczVlRleFpieflrC8ViJPXCbQrP9gPbPiL
	 FAWLqp7dvrGtQ6OYr4nNbMRQcUgETlkB7/z+3qgGhwnxl5T1kZZDtBhpwqXBUFpmImg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950495;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wHKJq7uORQh+StsXv4TS0mG+vQ8ZcrbN8qEnqnIge1s=;
	b=wjz4v1lRvS470bBPWxVRea20XL1enfB94nuUgUB5r/U/Wy18MUHX9Z8DiNJEItO68QOc
	 XkDYqFBEkb+OwrTrOWBqweRgGOX/Sn748UeRX1HyYv7MWHVcAJg1DF/dAwbOrWKPam1T9
	 N7cuwvHC9OboqyVUsUpLbRe2Y+R+5GAduWBm3RUoTxkgWxYvrBPQMqthxuL4hBGReAILt
	 zIbFRB9FOtz6Hz5DhT3QV8nefH+jMrKwsJALX1DzG1bR0KdRufk4xFrvG4NYUKHk+si2+
	 3Sh9Q1+FMsk2d2u7c9FGX29YlPOYYr8xr8K8aq8vF442zcEYl9Lh9wAWOO6wfRWfooA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAbQN410;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC33606A31D;
	Fri, 11 Dec 2026 00:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAbQN410
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950494;
	b=Sa+u0U8HG2d5RV8jiuteoVC2gGAXnnHVq0ERQz+ANaQeCrIKqCj/IU5gX8plWJfYotau
	 hdhxviMxdQCDDDRctowOnuPznsJDKNltOyNX21CPwhUAbrkjMwp82YpBqRZi7KojHUNba
	 giM4R1mNkQjhleEBHXPNO3Xj7fRa97W2Y1A/HOE0i/iakMrnzGuq5ZzCjXjIqJJlykp3w
	 MJVXSmcuM99n1wUsgb//dEzgSd7J60wRU5ykXvHfQ3KRFowp2tZwc3QK1E9Kub8MWYpBu
	 H1cEYoDxs1E3Xjkig8+aJBZ+91aC0+4uxSIPdiEOtfxhs/eNMl0zpcbroeli+UtVlwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wHKJq7uORQh+StsXv4TS0mG+vQ8ZcrbN8qEnqnIge1s=;
	b=fGs27GvssVWHgqUv9vBlYnZmPUJam4VgnT8IDgdKAyYh/njbJcun0oIfM/yYuWakC/JM
	 PWekDg252kcC7Iagc/tgRTt2GBifnf4gNPrAt86+V0YgX7Pop/qkmJDe1xDd0Xl9w7mKs
	 I7eEHPMMUkdcUx/M/66glgh7fsxNH4hRfvYjbD8ik94i/hFjGelNXZAYeAb3/dmJU8BUQ
	 lNGQTx9FVv0mxeVKZtwHBSeY3ignzstTxOm5jrH9hG6B9c3hy0Uffj4alh0fBL/MN4Jh5
	 Pk2h3VCWSqXFUa8nRBRBLiU3EurA8hOWloIopJEICpm069hrKgIIVPxtcADjHLfMKPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32EC41F00A04;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950494;
	bh=wHKJq7uORQh+StsXv4TS0mG+vQ8ZcrbN8qEnqnIge1s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oAbQN410k33Gq4qRi3xKejpgTKbylJG8KX22XjyRJS7Bm9ldZztmMFJQ4EgY6cFvJ
	 BUv1uAlNQ7uJ7sOfFju+GKiG183M8TTzeAvgjRF8kTd5M8eoLet5RaVSoarGpJJe2M
	 OhSy9vk+LPsDaeHmc6bb0hjY7SyP53I5G9IRIByxkScbbGgRaQLl6toXbRXlhrhbjQ
	 y6glpAbbjs08xBC5PxakfPZ71y/iEBDCaEPg6jNTp3+y5sDlQkrQEUCvDXnIuWcilo
	 A7hcpnjDVhKztdLZM/oZKBZQ6GS5P5Z9M6bEt0/6HRO4scIZ2d3y0LRnFysmM/pWDF
	 D0C1W+vlFHstg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B674D523D7;
	Fri, 11 Dec 2026 00:54:53 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 01:54:49 +0100
Subject: [PATCH v10 1/6] ceph: remove the unused r_sent_on_mseq
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ceph-mdsc-mutex-optimization-v10-1-ce044bae2619@clyso.com>
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
In-Reply-To: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796950491; l=3137;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=/Jwdm+T/XRzLfMlNZ0Zl3WekWXuG3Z1HUiYFK+eM4Sk=;
 b=7GJLlAs6bIiVlvGKQL/4+ltAXdRJWtj82+J0MLhUrY3JhXGBMKSTO1xXpxaVQ0EVUZa9fZAN5
 a/K4dXxCb2WBClJmao8ybOkm2jhq9VxD4R20rXSJ+CZ+fMFyMrSBCc4
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__prepare_send_request() stores the target cap's mseq in
req->r_sent_on_mseq, but the cap returned by ceph_get_cap_for_mds()
is read after i_ceph_lock is dropped and may already be freed.
Nothing reads the field, so remove it, and ceph_get_cap_for_mds(),
its only user.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c       | 10 ----------
 fs/ceph/mds_client.c | 10 ----------
 fs/ceph/mds_client.h |  1 -
 fs/ceph/super.h      |  2 --
 4 files changed, 23 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..2431e48a62ff 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -456,16 +456,6 @@ struct ceph_cap *__get_cap_for_mds(struct ceph_inode_info *ci, int mds)
 	return NULL;
 }
 
-struct ceph_cap *ceph_get_cap_for_mds(struct ceph_inode_info *ci, int mds)
-{
-	struct ceph_cap *cap;
-
-	spin_lock(&ci->i_ceph_lock);
-	cap = __get_cap_for_mds(ci, mds);
-	spin_unlock(&ci->i_ceph_lock);
-	return cap;
-}
-
 /*
  * Called under i_ceph_lock.
  */
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..67d759fd6e7c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3568,7 +3568,6 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 				  struct ceph_mds_request *req,
 				  bool drop_cap_releases)
 {
-	int mds = session->s_mds;
 	struct ceph_mds_client *mdsc = session->s_mdsc;
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_request_head_legacy *lhead;
@@ -3596,15 +3595,6 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 	}
 
 	req->r_attempts++;
-	if (req->r_inode) {
-		struct ceph_cap *cap =
-			ceph_get_cap_for_mds(ceph_inode(req->r_inode), mds);
-
-		if (cap)
-			req->r_sent_on_mseq = cap->mseq;
-		else
-			req->r_sent_on_mseq = -1;
-	}
 	doutc(cl, "%p tid %lld %s (attempt %d)\n", req, req->r_tid,
 	      ceph_mds_op_name(req->r_op), req->r_attempts);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..1ead78c72da7 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -422,7 +422,6 @@ struct ceph_mds_request {
 	int               r_attempts;   /* resend attempts */
 	int               r_num_fwd;    /* number of forward attempts */
 	int               r_resend_mds; /* mds to resend to next, if any*/
-	u32               r_sent_on_mseq; /* cap mseq request was sent at*/
 	u64		  r_deleg_ino;
 
 	struct list_head  r_wait;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..8a441e9ec09c 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1420,8 +1420,6 @@ void ceph_kick_flushing_inode_caps(struct ceph_mds_session *session,
 				   struct ceph_inode_info *ci);
 extern struct ceph_cap *__get_cap_for_mds(struct ceph_inode_info *ci,
 					  int mds);
-extern struct ceph_cap *ceph_get_cap_for_mds(struct ceph_inode_info *ci,
-					     int mds);
 extern void ceph_take_cap_refs(struct ceph_inode_info *ci, int caps,
 				bool snap_rwsem_locked);
 extern void ceph_get_cap_refs(struct ceph_inode_info *ci, int caps);

-- 
2.53.0


