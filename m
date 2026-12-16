Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410239;
	b=kqxZuSlOBu4WSRvScceNhZEoUU1HpqCfq2ddu0vUmVqZzhHfY2qfP+AHY+tbbjmWDDa6
	 kHyc5G457W0LHkBbKVjiP7ifer0k7V0GJHg3rwOA/Prs3nQAUNJC0V8WKT9+GhlgkTP+c
	 dXA5OfubLKkrdCK1m5i32kB5fvnnFnTmooVugb6iU2VsylJtO9yZuPdtKZcAGPxbj24xt
	 ZsvsbDtrX3w1WnWrXDqYrmgQ8/kZkCAMuSKa6GXNdQhFtIKwjUseylSYcjx9/4ME03l++
	 0uZLTbVD/uNDAjayndFro6sF/0tW1RA5K7wPs4JMnT8FaxUGzXolJy17CpkS0+MOtZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410239;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8mGiCI6w5VWz5LFaulwmL6/+GX2zplt3Hu+yiN3mC7c=;
	b=sd/rwI5gbE7+yea6UCtF/jwg8LrxUrPqfyshlGDeI6RYsPE+7CrMdVtF2yhu72A7sdmv
	 MYRgd8AYXYwgNEfqCZbxocDua59zQ/+tROYQhg0PTF1oBBZiGJQPmz0RGyHZ6SvkHfMgN
	 tFovclMr4KtfD80biU+lyOoSsPMrX5wbSlOsyT26T6dwFxx8SuwGuxz+Q9KRKZvux9xDZ
	 emdVoE59nrbgYQ/z+oR8dHvnD4zFLYWTQ2qlWKQYzWkZTtQW+XNVta2wBQ8Iw922ccFN0
	 BURzrWc5gTAHP25TLR5JWBh3rrK4tJ/Tft5wADqi2l+/JMQ21vM6Gm5z9wg6XjAQe2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJ0MFoEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060D6606A33E;
	Wed, 16 Dec 2026 08:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJ0MFoEI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797410238;
	b=X7WrNCyO26uW2Fu+T1LFPgEP1NsTqLFAIE0X2DlSJeslzoOQGu+nG7VE5Ye2LLCShuc2
	 m/lS9G3y4pIVwT8lWTwThjAXuQNjUGpQWbnsh+yR9BtHufhea6McDOYNyDsZfHfGoIA66
	 qVxUdxjjh93dgdvPPUUyIWzEWr3XS0Gt0shbCVuK95Fu3Jg9q/lNK1Sd3SFa2gG2uVdZr
	 zPXLiCrIAAo+73aAA+FAzIK0k6snSMHzr5Cpq8KHg8lXz46nm/v+iCNfgygH8391y395M
	 RJXwa8NThUU0Xo8eRIcHl92Iue4Q37oYiZMi8IS4s+EOj5TyuubJVR3jTL3kbycSLmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410238;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8mGiCI6w5VWz5LFaulwmL6/+GX2zplt3Hu+yiN3mC7c=;
	b=WFN4+UKNntP/7lxx0vDgkksiaAKhTXs/33s15MIS3l9KdG1hU6a3OhLzS7qY97gotzc/
	 AEIDk4n/Z0HKxjC1SFOyU9HcBeKECVw+xYX3e0jA8bZU1AjqK/Ar2VwQ3Pmo3VlZ6QUiT
	 twxsUYVz1NbnqqtMNWt3SG2ogZ0AKRgP+82WealkVNjXP7sAD5iU0RoEjlc9+rLJZJc61
	 z7CSykwgiP7VQ7mWaNybyl0ZeaNHrloSRrmYDOB6fMuGqHpHnVdJKvBSBYXt1MZ3AvLT6
	 q2uI3NjJ/eCGGGvKTNF4//hkA2ot26k7z/qahOqsNcvIppkTZYGK7EczVqConYNj7/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A1E01F01566;
	Wed, 16 Dec 2026 08:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410238;
	bh=8mGiCI6w5VWz5LFaulwmL6/+GX2zplt3Hu+yiN3mC7c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZJ0MFoEIqY3SgMGLcTB2Lj2AjnvPrHmGr78O6pEOkqHcTtodulRzfHjoPwcHJjPV+
	 0CNO5RvnVVj+4pEaRzZF71imRXs5PWUbVLa++Dt2nePGAkr+RddxI25fhmhxvn3Nlt
	 TeRDZXIQLmLLD8BXsBRePiZALfmZrFQYP8EXlYJ5UQQS51L+wFsaiaGHXhLg89Rk8b
	 Z9xH3HZJVVHMJrSRNJ+Gc4koV15Qbc2hCQxwnKdGl2LvtsZ6qL8s5xNmmWBJoBLnRF
	 bGb6aAh4UfqY5ZjoI97y72ChUxWXhLAeSSTUXNLkbh76Ngk9YqCtdFyztHGRwig9aA
	 HQ2VYTimu64dQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7A4854596;
	Wed, 16 Dec 2026 08:37:17 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 16 Dec 2026 09:36:53 +0100
Subject: [PATCH v3 3/4] ceph: don't bounce an async request back once it
 was submitted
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
Message-Id: <20261216-ceph-mdsmap-dispatch-stall-v3-3-d0769f2d0cb1@clyso.com>
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
In-Reply-To: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410233; l=5077;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=6gG9NRg2E45sfODwKs95XGF1LV/OpeQrRtqsCqaF7f4=;
 b=wKz4GQwUVldl8jUUMPhkpC2MYr4bjSFI9zgUiAktR2E+Wfkk0Og5mnDcSMdBd36voCpexgTGz
 welGILq2coTAku0dFZZZ/rvfbhRUXGrpCiRue4ktSnNapAl0wcNIMyx
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__do_request() fails an async request with -EJUKEBOX when its MDS is
not active or has no open session, so that the caller redoes it as a
sync request.  That only works on the first try, from
ceph_mdsc_submit_request().  A forwarded request, or one kicked after a
reconnect, also goes through __do_request(), but by then the async
create or unlink has returned to user space.  ceph_async_create_cb()
and ceph_async_unlink_cb() take -EJUKEBOX as "the caller resubmits"
and do nothing, so the create or unlink is lost without an error.

Mark a request CEPH_MDS_R_SUBMITTED once ceph_mdsc_submit_request()
returns it as queued, and bounce it only before that; later it waits
for the session like a sync request.  A request parked that way can
still be pending at umount: wait_requests() fails it with -EIO, so that
its callback marks the error and wakes the waiters on the inode.
wake_async_create_waiters() then has no session.

Fixes: 3bb48b4142bb ("ceph: add flag to designate that a request is asynchronous")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/file.c       |  4 +++-
 fs/ceph/mds_client.c | 34 ++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 3 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..c6620906b1d0 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,9 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	/* no session when the create failed before it was sent */
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index f1c025b8b814..66b1a4eb7900 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3698,6 +3698,21 @@ static int __send_request(struct ceph_mds_session *session,
 	return err;
 }
 
+/*
+ * An async request can't wait for a session: its caps and delegated inode
+ * are bound to the one it was meant for.  On the first try, return
+ * -EJUKEBOX and the caller redoes it as a sync request.  Once submitted
+ * (forwarded, or kicked after a reconnect or a stopped rank), the caller
+ * has gone on as if it had been sent, and nothing would redo it or wake
+ * the waiters on the async create: wait for the session like a sync
+ * request does.
+ */
+static bool async_may_bounce(struct ceph_mds_request *req)
+{
+	return test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) &&
+	       !test_bit(CEPH_MDS_R_SUBMITTED, &req->r_req_flags);
+}
+
 /*
  * send request, or put it on the appropriate wait list.
  */
@@ -3758,7 +3773,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	mds = __choose_mds(mdsc, req, &random);
 	if (mds < 0 ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, mds) < CEPH_MDS_STATE_ACTIVE) {
-		if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags)) {
+		if (async_may_bounce(req)) {
 			err = -EJUKEBOX;
 			goto finish;
 		}
@@ -3799,7 +3814,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 		 * inodes are bound to the session. Just return -EJUKEBOX and
 		 * let the caller retry a sync request in that case.
 		 */
-		if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags)) {
+		if (async_may_bounce(req)) {
 			err = -EJUKEBOX;
 			goto out_session;
 		}
@@ -4024,6 +4039,9 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	trace_ceph_mdsc_submit_request(mdsc, req);
 	__do_request(mdsc, req);
 	err = req->r_err;
+	/* from now on the caller relies on it, see async_may_bounce() */
+	if (!err)
+		set_bit(CEPH_MDS_R_SUBMITTED, &req->r_req_flags);
 	mutex_unlock(&mdsc->mutex);
 	return err;
 }
@@ -6576,6 +6594,18 @@ static void wait_requests(struct ceph_mds_client *mdsc)
 		while ((req = __get_oldest_req(mdsc))) {
 			doutc(cl, "timed out on tid %llu\n", req->r_tid);
 			list_del_init(&req->r_wait);
+			/*
+			 * Nobody waits for an async one: fail it, so that
+			 * its callback marks the inode and wakes its waiters.
+			 */
+			if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) &&
+			    !test_bit(CEPH_MDS_R_GOT_UNSAFE,
+				      &req->r_req_flags) &&
+			    !test_bit(CEPH_MDS_R_GOT_RESULT,
+				      &req->r_req_flags)) {
+				req->r_err = -EIO;
+				complete_request(mdsc, req);
+			}
 			__unregister_request(mdsc, req);
 		}
 	}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..a685c53ee668 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_SUBMITTED		(11) /* submit returned it as queued */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;

-- 
2.53.0


