Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823668;
	b=h8o3yVAGJvzr9U4Mbol5tgfVrevlZ0XE77hON3PC9TLTOSBbMHZYp0JvnZ8RAaadUfp7
	 PX/L/GEQZZYFdjMaILtvPsVA5so4DbsZGdRHBIZbBuvgdJ95ElPQ4xYZL/3P+eBo+YGMG
	 W2Kg9Ss/+RWAkBFkyd9dO0npnzCKJaemfLmyvkuqCZbzq3S9Thi/OpndnPRiaaWvMLKUm
	 UzbWDTTlFCNd69oniuWoKsrmO/FYoXR5GJVPtr4oS4+QLHa+XK5rt4CCnBruUCg9eI9HK
	 L94+ZtLCJjt4ENYsrUN3Q0Yn8MrDQIydZKFl1GX+v8FUvcncETfZ9rEIndOIztNYtXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k1AJtEHQ1OX4WcZvMsyj+IAxjPGdWTAmJK2vSf7538I=;
	b=hNGB9rp1ACwB+p4dLvudTKHQiz5BydLT9r1bMWFnltsewl1WL3IVcJtUxinIDWiK4npg
	 zMOvffHM3pr0+bjT/JX3Zk2IY25HiIhXn0mLC7pGLc8iva4CNRwozWNKO1no7Y69Wbx5M
	 hfr4+M2TZRkD2aJ8enNfpDkHIECT5cG8259l6694vrBSuqbbXkFbpkXgUM7myMTAxwf0W
	 lcsEH56WAAm9KpL2UmQ2N2ZXuJTpr9iDkk/QJzC3HNNvjbcZDLvryr+97f6qeGQU2JgXQ
	 LtQ1h/2njSifA81fXLgf5t0eUbNgUqt7xP7eP6La3vS2jBBPd9F5dZd8ROeEzSgCUVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dvTS9/kJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C68A60A5BE1;
	Wed,  9 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvTS9/kJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823668;
	b=q6hc0przVu/tlisijRjyJPV/uLER3+q+E1lh3J6R4AMQO5i5S7ehY36jqveJ5WxzDB7/
	 3fGB3ZeBLywKWKsqaB90XTUnq8ei62eAqxC2yqYk/xqnAzo4rY2LvY4dn3UK4Dm8nR2sU
	 XBpZrIWvSd9c+1YcQXiBwd1NNZNBg6buosxpS+6EbEkSGMxn9V4nibGlDG3SQFnyFrep8
	 qbIrxsISvF6ZrB7dU6Qd1nDyemZtFvxJyAoRp46Ljiw3A09/i6435of7wo/8GHZ1LwlvP
	 /NpUGqjnch5QgzdEDwXrNGCPHJMIfKs13ds6NwCt19zIgfRlaMeBauFUDxrZyCRcXMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k1AJtEHQ1OX4WcZvMsyj+IAxjPGdWTAmJK2vSf7538I=;
	b=p92mHrfU82qWReDmxMH13o4t92ho9aKbCxuHE/17adDNdBvJXcpcIJ9jgPwuPgk3kq5D
	 HWwsBPT929Mc9tyV3F45v8ReG92lITc2XibNsGtMxkVHqKfxXIOueoiX0mWUuIkBhQ9sq
	 0DfDp8wXq41Dq/le9jecXRuhMa2f7VfLnfnH69d3nunB5C6/IEzKu3JHqC/58Jt5j1AL2
	 mw5eOJ3jINBlvd6h/2fUDFN4joFaZQa9sqfDImj1fUnrM7AZbcuM+Bz39jysYMyLGCwRH
	 a0nMah8J0UJH9YX21uVvRiBh5xv58lNsO6HZ3AU78t4iGZdxZpkT0KCcSXlMf7g1OYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CACA1F00A1C;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823668;
	bh=k1AJtEHQ1OX4WcZvMsyj+IAxjPGdWTAmJK2vSf7538I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dvTS9/kJXGVTVhkeSCStzBZnV9d1Mkb7ACbtej3sJlVwKQI/nE5/ZVfbaQ2qoXriu
	 2XIl6d+yDN7cMNffD2VyGmrM56N6+0RP3iZGd8J+S8Hzwqn1CCR6zMS12yag2Wy4i7
	 GuPDildHgPSK/YL22dE8N7VhSrWpkOPq6kYgtH4OKHR0JgnJwp1BaJM8dJjLh1+U8N
	 pdVuhGaw7VuKmWumAxL3Ols4bmy/+uF11UdeTYu92E5ircNXCkA67n1uvCfCbSh1c7
	 LdVKOGPpPWImFhWeFrY0dhtRs6rC49yzLuXp+Qnd/yY35+7wydallussE2xG4DaUr2
	 LB636S2E9JC6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BEF9051996;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:56 +0000
Subject: [PATCH 13/25] libceph: keep the migration watermarks of redirected
 requests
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-13-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=13371;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=J5wd6gisYNYOm1Q7yHWXBC33s8xJ9y7BVURkeitMGk0=;
 b=vlT9aq0I1Eej2X18hZbHqS+23i/00SE4ctcmfM4NNphx/wkLndo2uynntgY7RYI6tKYfxuTm9
 +XCi6XJttNyD0y8E4mexCV4TQfy17VbELE2jqul0VoRB0pUYYkWmDqq
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A source redirects a request whose object has migrated, together with
the PG's migration watermark: objects that sort below it are in the
target.  Record the watermark per PG and send requests for objects below
it straight to the target.  On a redirect, resend in tid order all the
requests for objects between the previous watermark and the new one, so
that they reach the target in the order they were sent.  They keep their
tids, as in a resend for a new osdmap: the source may have applied one
whose reply is still to come, and the target knows the requests applied
to an object that it was given by their ids (copy-get returns them and
copy-from logs them).  A reply to the earlier attempt that still arrives
is dropped by the retry_attempt check.  The requests of every OSD are
resent: an OSD can redirect a request before the client has the osdmap
in which the PG migrates, and the client's reads from replicas are on
other OSDs then.  Watermarks of PGs that are no longer migrating are
dropped with each new map.

The entry for a PG's first watermark is allocated before osdc->lock is
taken for write.  Without it, the redirected request fails with -ENOMEM
rather than going back to the source to be redirected again.

Written with the help of Claude Code, an AI coding assistant.

Link: https://github.com/ceph/ceph/pull/69112
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |   1 +
 net/ceph/osd_client.c           | 247 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 242 insertions(+), 6 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 64ce3bb01472..2a70979cf161 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -423,6 +423,7 @@ struct ceph_osd_client {
 	struct rb_root         linger_requests; /* lingering requests */
 	struct rb_root         map_checks;
 	struct rb_root         linger_map_checks;
+	struct rb_root         migration_wms; /* PG -> migration watermark */
 	atomic_t               num_requests;
 	atomic_t               num_homeless;
 	int                    abort_err;
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 086d1d65b497..aafaa57bc864 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -57,6 +57,10 @@ static void unlink_linger(struct ceph_osd *osd,
 			  struct ceph_osd_linger_request *lreq);
 static void clear_backoffs(struct ceph_osd *osd);
 static void kick_osd_requests(struct ceph_osd *osd);
+static bool below_migration_wm(struct ceph_osd_client *osdc,
+			       const struct ceph_osd_request_target *t,
+			       const struct ceph_pg *raw_pgid,
+			       const struct ceph_pg *pgid);
 
 #if 1
 static inline bool rwsem_is_wrlocked(struct rw_semaphore *sem)
@@ -1636,8 +1640,8 @@ static bool has_pg_migrated(const struct ceph_pg_pool_info *pi, u32 seed)
  * that holds the object, as Objecter does.  The tip of a migration chain
  * carries the pool's name, so go back to the chain's root first, then to
  * the latest source, and on to the target once the object's PG has
- * migrated.  Ops for a pool flagged EIO on the way are sent to it, for its
- * OSDs to fail them.
+ * migrated or the object sorts below the PG's watermark.  Ops for a pool
+ * flagged EIO on the way are sent to it, for its OSDs to fail them.
  *
  * @force_resend: the pool has @t sent again in this epoch, as the monitors
  * make it do each time a migration changes where requests go.  The source
@@ -1690,7 +1694,13 @@ static int calc_migration_target(struct ceph_osd_client *osdc,
 		pgid.pool = raw_pgid.pool;
 		pgid.seed = ceph_stable_mod(raw_pgid.seed, pi->pg_num,
 					    pi->pg_num_mask);
-		migrated = has_pg_migrated(pi, pgid.seed) && !force_resend;
+		if (has_pg_migrated(pi, pgid.seed))
+			migrated = !force_resend;
+		else if (is_pg_migrating(pi, pgid.seed))
+			migrated = below_migration_wm(osdc, t, &raw_pgid,
+						      &pgid);
+		else
+			migrated = false;
 	}
 	if (migrated)
 		pi = tpi;
@@ -2183,6 +2193,57 @@ static void hoid_fill_from_target(struct ceph_hobject_id *hoid,
 	ceph_hoid_build_hash_cache(hoid);
 }
 
+/*
+ * The migration watermark of a PG of a migration source: objects that
+ * sort below it are in the target pool.
+ */
+struct migration_wm {
+	struct rb_node node;
+	struct ceph_pg pgid;
+	struct ceph_hobject_id *wm;
+};
+
+static struct migration_wm *alloc_migration_wm(void)
+{
+	struct migration_wm *mw;
+
+	mw = kzalloc_obj(*mw, GFP_NOIO);
+	if (!mw)
+		return NULL;
+
+	RB_CLEAR_NODE(&mw->node);
+	return mw;
+}
+
+static void free_migration_wm(struct migration_wm *mw)
+{
+	WARN_ON(!RB_EMPTY_NODE(&mw->node));
+
+	free_hoid(mw->wm);
+	kfree(mw);
+}
+
+DEFINE_RB_FUNCS2(migration_wm, struct migration_wm, pgid, ceph_pg_compare,
+		 RB_BYPTR, const struct ceph_pg *, node)
+
+static bool below_migration_wm(struct ceph_osd_client *osdc,
+			       const struct ceph_osd_request_target *t,
+			       const struct ceph_pg *raw_pgid,
+			       const struct ceph_pg *pgid)
+{
+	struct migration_wm *mw;
+	struct ceph_hobject_id hoid;
+
+	mw = lookup_migration_wm(&osdc->migration_wms, pgid);
+	if (!mw)
+		return false;
+
+	hoid_fill_from_target(&hoid, t);
+	hoid.hash = raw_pgid->seed;
+	ceph_hoid_build_hash_cache(&hoid);
+	return hoid_compare(&hoid, mw->wm) < 0;
+}
+
 static bool should_plug_request(struct ceph_osd_request *req)
 {
 	struct ceph_osd *osd = req->r_osd;
@@ -2557,7 +2618,6 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 	bool need_send = false;
 	bool promoted = false;
 
-	WARN_ON(req->r_tid);
 	dout("%s req %p wrlocked %d\n", __func__, req, wrlocked);
 
 again:
@@ -2618,9 +2678,11 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 	/*
 	 * Assign the tid atomically with send_request() to protect
 	 * multiple writes to the same object from racing with each
-	 * other, resulting in out of order ops on the OSDs.
+	 * other, resulting in out of order ops on the OSDs.  A request
+	 * that a pool migration moves comes with its tid and keeps it.
 	 */
-	req->r_tid = atomic64_inc_return(&osdc->last_tid);
+	if (!req->r_tid)
+		req->r_tid = atomic64_inc_return(&osdc->last_tid);
 	link_request(osd, req);
 	if (need_send)
 		send_request(req);
@@ -2656,6 +2718,7 @@ static void account_request(struct ceph_osd_request *req)
 
 static void submit_request(struct ceph_osd_request *req, bool wrlocked)
 {
+	WARN_ON(req->r_tid);
 	req->r_start_stamp = jiffies;
 
 	ceph_osdc_get_request(req);
@@ -3969,6 +4032,143 @@ static int decode_MOSDOpReply(const struct ceph_msg *msg, struct MOSDOpReply *m)
 	return -EINVAL;
 }
 
+/* Compare @hoid with the head of the watermark @wm. */
+static int hoid_compare_wm(const struct ceph_hobject_id *hoid,
+			   const struct ceph_hobject_id *wm)
+{
+	struct ceph_hobject_id head = *wm;
+
+	head.snapid = CEPH_NOSNAP;
+	return hoid_compare(hoid, &head);
+}
+
+/*
+ * Move to @resend the requests on @osd for objects of PG @pgid between
+ * its watermark @mw, if it has one, and @wm, request @tid among them.
+ */
+static void collect_migrated_requests(struct ceph_osd *osd,
+				      const struct ceph_pg *pgid,
+				      const struct migration_wm *mw,
+				      const struct ceph_hobject_id *wm,
+				      u64 tid, struct rb_root *resend)
+{
+	struct rb_node *n;
+
+	mutex_lock(&osd->lock);
+	for (n = rb_first(&osd->o_requests); n; ) {
+		struct ceph_osd_request *req =
+		    rb_entry(n, struct ceph_osd_request, r_node);
+		struct ceph_hobject_id hoid;
+
+		n = rb_next(n); /* unlink_request() */
+
+		if (ceph_pg_compare(&req->r_t.spgid.pgid, pgid))
+			continue;
+
+		hoid_fill_from_target(&hoid, &req->r_t);
+		if (req->r_tid != tid &&
+		    ((mw && hoid_compare_wm(&hoid, mw->wm) < 0) ||
+		     hoid_compare_wm(&hoid, wm) >= 0))
+			continue;
+
+		dout("%s req %p tid %llu resend\n", __func__, req, req->r_tid);
+		cancel_map_check(req);
+		unlink_request(osd, req);
+		insert_request(resend, req);
+	}
+	mutex_unlock(&osd->lock);
+}
+
+/*
+ * The source of a pool migration redirected request @tid because its
+ * object has migrated, with PG @pgid's watermark @wm.  Resend, in tid
+ * order, the requests on any OSD for objects between the old watermark and
+ * @wm, @tid among them, so that they reach the target in the order they
+ * were sent.  They keep their tids, as in a resend for a new osdmap: the
+ * source may have applied one whose reply is still to come, and the target
+ * knows the requests applied to an object it was given by them.  A late
+ * reply to the earlier attempt is ignored as such.  @new_mw keeps the
+ * watermark of a PG that has none yet: without it, request @tid fails with
+ * -ENOMEM rather than going back to the source.  Takes ownership of @wm
+ * and @new_mw.
+ */
+static void handle_migration_redirect(struct ceph_osd_client *osdc,
+				      struct ceph_osd *osd,
+				      const struct ceph_pg *pgid,
+				      struct ceph_hobject_id *wm,
+				      struct migration_wm *new_mw, u64 tid)
+{
+	struct migration_wm *mw;
+	struct rb_root resend = RB_ROOT;
+	struct rb_node *n;
+
+	verify_osdc_wrlocked(osdc);
+
+	mw = lookup_migration_wm(&osdc->migration_wms, pgid);
+	if (!mw && !new_mw) {
+		struct ceph_osd_request *req;
+
+		mutex_lock(&osd->lock);
+		req = lookup_request(&osd->o_requests, tid);
+		if (req)
+			complete_request(req, -ENOMEM);
+		mutex_unlock(&osd->lock);
+		free_hoid(wm);
+		return;
+	}
+
+	/* a replica or direct read is on another OSD than the primary's */
+	for (n = rb_first(&osdc->osds); n; n = rb_next(n))
+		collect_migrated_requests(rb_entry(n, struct ceph_osd, o_node),
+					  pgid, mw, wm, tid, &resend);
+	collect_migrated_requests(&osdc->homeless_osd, pgid, mw, wm, tid,
+				  &resend);
+
+	if (!mw) {
+		mw = new_mw;
+		new_mw = NULL;
+		mw->pgid = *pgid;
+		swap(mw->wm, wm);
+		insert_migration_wm(&osdc->migration_wms, mw);
+	} else if (hoid_compare(wm, mw->wm) > 0) {
+		swap(mw->wm, wm);
+	}
+	free_hoid(wm);
+	if (new_mw)
+		free_migration_wm(new_mw);
+
+	for (n = rb_first(&resend); n; ) {
+		struct ceph_osd_request *req =
+		    rb_entry(n, struct ceph_osd_request, r_node);
+
+		n = rb_next(n); /* erase_request() */
+
+		erase_request(&resend, req);
+		__submit_request(req, true);
+	}
+}
+
+/* Forget the watermarks of PGs that are no longer migrating. */
+static void prune_migration_wms(struct ceph_osd_client *osdc)
+{
+	struct rb_node *n;
+
+	for (n = rb_first(&osdc->migration_wms); n; ) {
+		struct migration_wm *mw =
+		    rb_entry(n, struct migration_wm, node);
+		struct ceph_pg_pool_info *pi;
+
+		n = rb_next(n); /* erase_migration_wm() */
+
+		pi = ceph_pg_pool_by_id(osdc->osdmap, mw->pgid.pool);
+		if (pi && is_pg_migrating(pi, mw->pgid.seed))
+			continue;
+
+		erase_migration_wm(&osdc->migration_wms, mw);
+		free_migration_wm(mw);
+	}
+}
+
 /*
  * Handle MOSDOpReply.  Set ->r_result and call the callback if it is
  * specified.
@@ -4025,6 +4225,30 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		WARN_ON(1); /* MOSDOpReply v4 is assumed */
 	}
 
+	if (m.redirect.migration_wm) {
+		struct ceph_pg pgid = m.pgid; /* struct */
+		struct migration_wm *mw;
+
+		dout("req %p tid %llu migration redirect pool %lld\n", req,
+		     req->r_tid, m.redirect.oloc.pool);
+		mutex_unlock(&osd->lock);
+		up_read(&osdc->lock);
+
+		mw = alloc_migration_wm();
+		down_write(&osdc->lock);
+		if (osd_registered(osd)) {
+			handle_migration_redirect(osdc, osd, &pgid,
+						  m.redirect.migration_wm, mw,
+						  tid);
+		} else {
+			free_hoid(m.redirect.migration_wm);
+			if (mw)
+				free_migration_wm(mw);
+		}
+		up_write(&osdc->lock);
+		return;
+	}
+
 	if (!ceph_oloc_empty(&m.redirect.oloc)) {
 		dout("req %p tid %llu redirect pool %lld\n", req, req->r_tid,
 		     m.redirect.oloc.pool);
@@ -4291,6 +4515,7 @@ static int handle_one_map(struct ceph_osd_client *osdc,
 	}
 
 	was_full &= !ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL);
+	prune_migration_wms(osdc);
 	scan_requests(&osdc->homeless_osd, skipped_map, was_full, true,
 		      need_resend, need_resend_linger);
 
@@ -5480,6 +5705,7 @@ int ceph_osdc_init(struct ceph_osd_client *osdc, struct ceph_client *client)
 	osdc->linger_requests = RB_ROOT;
 	osdc->map_checks = RB_ROOT;
 	osdc->linger_map_checks = RB_ROOT;
+	osdc->migration_wms = RB_ROOT;
 	INIT_DELAYED_WORK(&osdc->timeout_work, handle_timeout);
 	INIT_DELAYED_WORK(&osdc->osds_timeout_work, handle_osds_timeout);
 
@@ -5557,6 +5783,15 @@ void ceph_osdc_stop(struct ceph_osd_client *osdc)
 	WARN_ON(atomic_read(&osdc->num_requests));
 	WARN_ON(atomic_read(&osdc->num_homeless));
 
+	while (!RB_EMPTY_ROOT(&osdc->migration_wms)) {
+		struct migration_wm *mw =
+		    rb_entry(rb_first(&osdc->migration_wms),
+			     struct migration_wm, node);
+
+		erase_migration_wm(&osdc->migration_wms, mw);
+		free_migration_wm(mw);
+	}
+
 	ceph_osdmap_destroy(osdc->osdmap);
 	mempool_destroy(osdc->req_mempool);
 	ceph_msgpool_destroy(&osdc->msgpool_op);

-- 
Git-155)


