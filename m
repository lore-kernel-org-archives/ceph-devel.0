Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851149;
	b=HIALCGAqOxcx/kp9MAbRzXQFuaHghIW7H+XZHGqNmRDTZpFstKluL3oqT6CDHiYhahWz
	 F/+vWH72xlttSowsN3R0geM+YGE+aC5mNfwPgiQA3/XE5Rkxq4FA3cQIisjNrW4D6FWhH
	 2hOk69qpKlJ+HSy5+mQCIStTrDQPXm1IfNph15i3AGSMIf3kCSNHARAdZVsZOvNXGiF1L
	 IzeAGH1YCbOPBAj7h/ng8y2DyBx9W+L+UZz4kUbBL7lAcdW2sLK9UMh+mPd0KfQv/ouj1
	 koZ+jk5gA/j5JM0raWa/LWVv/DR0xvajUzE1okSGXTf0+NCTKXdN8/2kyrytKOX0iCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KsmZpEk0EbiJaijmmFv4uoTTJ+dSs5znviza/5fJTLM=;
	b=vURMb72GlgDC1st9ivfhn5Xi7XrJ5l2fqkq9BvbhzRvxnDvpPYGwiqK0GIPz2+4L7hmr
	 CuWhkH8GrP1MZMKnhVXF+q8JZXjHdzxNj02ooPjRnq1YnowOfyOAZ+qRDPhRlyhY8CL0M
	 p8ZOM9kNbu8JAqROikmZrySxO4T8GKCtx68j8KB8rUUHxHckUMqWmWv9zvv/wKQW8q4bo
	 QCoPpG+nhNaSsoDt6rnsxx9m6afrHWPkl5FyzlhgFSUC8Utc18fL24Aeu0GT/xEbEqhdF
	 MrcRpnSiPH8l4swIUVWJz9LxFSHYlH3cpXqSyKu+DIRLQihk+aI9x6flwpQl0fBhSCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tf0l1oq4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AD5606A68D;
	Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tf0l1oq4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851148;
	b=3roIJgwAgeWtMLvH555k269WJqDTTiqYj20WWxJ3HMh7/USH9H0yK/HSwcdi+fcQvRKf
	 PXuisH8YbyACcwpb1y+3bDzKdE3lozUjJF+4sCvuMPH88HqodUJX4KCMW6Ax0CGpNl5Jg
	 bc4RwimRwWJGqLT+3eDMsjt4pt0Dl2sukEDf2Rh6yokC6aoAzOwvMOhlt/x5sht8IlvKz
	 ayIMq8o35B24nJMD7DcNZDvM9MeY52UpsUQfy7lgXjKDODRw0DlwEprOcn1mK44Spgk9S
	 9tlZPf+lubprCBnpmo16WEPZCY0DDvVzhkxcwO58GlAEzpoTokYU+RB5AuIr1Sv2KYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KsmZpEk0EbiJaijmmFv4uoTTJ+dSs5znviza/5fJTLM=;
	b=vZjnTjIm7twV2ZkSj1KYn82l//laaUVvTc1n1ol75Hqj+2v9Ib8L/c6Tw/i6xB6pOWi2
	 hFD41+ip2JDyulB69X9jgTHLvAvtbsInfM9ZJUZ0juZkCAHpN05yd7a3nZr8dww9L1xHx
	 VmBZd4EAwg3SFSoO8jolWb3PWNwAV2L91RlKcM5LuKU0k0TIgEiErbPoHF9zJ4ZCiJkU8
	 jHgqLsfyPu/49thn9orqWOAF4VpldxiIjz6Av1ZivO4ui1mDA61H8DYNIYKg+BwanJl9X
	 462NswThNe6JBL6iw5BpIa1mMdqWtoz3F9FRsRT347OA961PlN3I+K+pkQJfLeBESYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F06D21F000DD;
	Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851148;
	bh=KsmZpEk0EbiJaijmmFv4uoTTJ+dSs5znviza/5fJTLM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Tf0l1oq4e5O9lFdYuj7xHgfGeXL6YHJip8QtEzZ2N6ZG4RIlvmZivtoy3PmBS+mgl
	 fl8U674XC1RvCQmEzBOIUM0kHvK1de9puPgaH0CtsS7rJfZI++rh0wmw2mVyzmXPOX
	 ywsdlM+a2sB0Ufxmt9bAVu8P5DbbKh9XlR3KC+9+USYjmgl2NQHwktyqMw1Bu1kV4e
	 IGCgMnNtzk4Na3suuiT5VMOg3XXDnQDMq8xtN83xlA4cugbqtHmxnGuEI2bNL1jv54
	 XLmFYOMY+ZnZJfKbR+h8Gg9INNtSB+M17rjUS3VkuPbml//hQGFuodGSBW653FQhJ7
	 mFzTpZcq1KdbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E346561D9;
	Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 12:05:37 +0100
Subject: [PATCH v2 1/6] ceph: don't add caps to a session that has been
 torn down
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
Message-Id: <20261221-ceph-session-reset-fixes-v2-1-1e25b17ed818@clyso.com>
References: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
In-Reply-To: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=11509;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=u1EAqWI2c9IncIZzbIwCsto4Eq6Wgm7eT+66rMsHgLk=;
 b=pKdBUATx1hELgte0Ki6jLx4P2puvu4Of7OZ6bR+0DCAchXtHUNckhf/mPCA4dxRwfnbZM4XdF
 QBhh+fnQrgvA65/GirV7bnNIR05nO6ZV33WhoGBls3OhhQ1N4K7a+0u
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_handle_caps() and handle_reply() check that the session is
registered, drop mdsc->mutex and only then take s_mutex.  The session
can be torn down meanwhile from another thread: by the manual session
reset, by check_new_map() for a rank that is no longer in the map, or
by ceph_mdsc_close_sessions() at unmount.  Each of them unregisters the
session and removes its caps under s_mutex.  The message handler then
goes on with the session as it is:

 - a cap import adds a cap to it, which stays on the inode and whose
   release is queued on the dead session when the inode is evicted;
 - a grant, revoke or import for an inode we don't have queues a cap
   release on it;
 - ceph_fill_inode() adds the cap a reply carries;
 - a cap export adds a placeholder cap on the session of the export
   target, which handle_cap_export() opens and locks after it dropped
   the locks.

Nothing sends or frees what is queued on a session that is no longer
OPEN, so the cap is leaked when the session is freed:

  BUG ceph_cap: Objects remaining on __kmem_cache_shutdown()

and when the session is freed before the inode is evicted,
__ceph_remove_cap() uses it after free (KASAN slab-use-after-free on
the session allocated by register_session()).  Both were seen on a
stress run with manual session resets and MDS failovers, the second
with a delay injected before s_mutex is taken.

Have every teardown that unregisters the session and removes its caps
mark it CLOSED under s_mutex before it removes them; the manual reset
marked it under mdsc->mutex only, where a handler that holds s_mutex
could set another state over it.  Then check the state once s_mutex is
held: a cap added before that is removed by the teardown, and with the
session CLOSED drop the cap message, and take a reply on it as one
without a cap.  When the export target's session is CLOSED and we have
no cap from the target yet, purge the exported cap, with the dirty and
flushing state that would have moved to the target, as the target's
teardown would have purged the cap added to it.  If the MDS has kept the
session, it still counts such a cap as ours; a cap message it sends
later for a cap we don't have makes us release it.

An OPEN can likewise come after another thread tore the session down,
since mds_dispatch() found it registered: leave the session CLOSED then,
rather than mark it OPEN again.

When the address of an MDS changes, check_new_map() marked the session
RESTARTING after it dropped s_mutex, and without checking that the
session was still registered once it had waited for s_mutex: over the
CLOSED of a teardown that ran meanwhile, and after it had put its
reference, which was then the last one.  Have it skip a session that
was torn down meanwhile, and set the state under s_mutex.

Where it then kicks the flushing caps of a rank that has gone active, it
likewise put its reference before it used the session, and the session
may have been torn down, and freed, while it sent the reconnect or
waited for s_mutex: check that it is still registered there too.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c       | 44 +++++++++++++++++++++++++++++++++++++++++++-
 fs/ceph/inode.c      | 18 +++++++++++++++++-
 fs/ceph/mds_client.c | 50 ++++++++++++++++++++++++++++++++++++++++++++------
 3 files changed, 104 insertions(+), 8 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..214d66c27a2b 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4471,6 +4471,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	struct ceph_mds_session *tsession = NULL;
 	struct ceph_cap *cap, *tcap, *new_cap = NULL;
 	struct ceph_inode_info *ci = ceph_inode(inode);
+	bool purged = false, invalidate = false;
+	int purge_iputs = 0;
 	u64 t_cap_id;
 	u32 t_issue_seq, t_mseq;
 	int target, issued;
@@ -4536,8 +4538,25 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
 	} else if (tsession) {
+		int flag;
+
+		/*
+		 * The target session may have been torn down while we waited
+		 * for its s_mutex: don't add a cap to it (see
+		 * ceph_handle_caps()).  Purge the exported cap instead, as
+		 * the teardown would have purged the cap we would have
+		 * added, with the dirty and flushing state that would have
+		 * moved to it.
+		 */
+		if (READ_ONCE(tsession->s_state) == CEPH_MDS_SESSION_CLOSED) {
+			purge_iputs = ceph_purge_inode_cap(inode, cap,
+							   &invalidate);
+			purged = true;
+			goto out_unlock;
+		}
+
 		/* add placeholder for the export target */
-		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
+		flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
@@ -4589,6 +4608,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	if (new_cap)
 		ceph_put_cap(mdsc, new_cap);
+	if (purged) {
+		/* as remove_session_caps_cb() and remove_session_caps() do */
+		wake_up_all(&ci->i_cap_wq);
+		wake_up_all(&mdsc->cap_flushing_wq);
+		if (invalidate)
+			ceph_queue_invalidate(inode);
+		while (purge_iputs--)
+			iput(inode);
+	}
 }
 
 /*
@@ -4872,6 +4900,20 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/*
+	 * The session may have been torn down while we waited for
+	 * s_mutex: its caps are removed, and nothing would ever remove a
+	 * cap added to it now (by an import), or send a cap release
+	 * queued on it.  Every teardown that removes the caps of a session
+	 * it unregisters marks it CLOSED before, under s_mutex, so a cap
+	 * added before we see CLOSED is removed by it.
+	 */
+	if (READ_ONCE(session->s_state) == CEPH_MDS_SESSION_CLOSED) {
+		doutc(cl, " mds%d session closed, dropping %s\n",
+		      session->s_mds, ceph_cap_op_name(op));
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 151879b402c4..7b9dfd48fa5e 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1105,6 +1105,7 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 	bool queue_trunc = false;
 	bool new_version = false;
 	bool fill_inline = false;
+	bool session_closed = false;
 	umode_t mode = le32_to_cpu(info->mode);
 	dev_t rdev = le32_to_cpu(info->rdev);
 
@@ -1136,6 +1137,21 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 
 	info_caps = le32_to_cpu(info->cap.caps);
 
+	/*
+	 * The session may have been torn down while the reply waited for
+	 * its s_mutex: its caps are removed, and nothing would ever remove
+	 * a cap added to it now, or send the release of it.  Take the
+	 * reply as one without a cap.
+	 */
+	if (info_caps && !ceph_in_snap(inode) && session &&
+	    READ_ONCE(session->s_state) == CEPH_MDS_SESSION_CLOSED) {
+		session_closed = true;
+		doutc(cl, "%p %llx.%llx mds%d session closed, ignoring caps %s\n",
+		      inode, ceph_vinop(inode), session->s_mds,
+		      ceph_cap_string(info_caps));
+		info_caps = 0;
+	}
+
 	/* prealloc new cap struct */
 	if (info_caps && !ceph_in_snap(inode)) {
 		new_cap = ceph_get_cap(mdsc, caps_reservation);
@@ -1446,7 +1462,7 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 	}
 
 	if (cap_fmode >= 0) {
-		if (!info_caps)
+		if (!info_caps && !session_closed)
 			pr_warn_client(cl, "mds issued no caps on %llx.%llx\n",
 				       ceph_vinop(inode));
 		__ceph_touch_fmode(ci, mdsc, cap_fmode);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..dc0f01301bce 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4692,6 +4692,16 @@ static void handle_session(struct ceph_mds_session *session,
 
 	switch (op) {
 	case CEPH_SESSION_OPEN:
+		/*
+		 * The session may have been torn down since mds_dispatch()
+		 * found it registered: it must stay CLOSED (see
+		 * ceph_handle_caps()).
+		 */
+		if (session->s_state == CEPH_MDS_SESSION_CLOSED) {
+			doutc(cl, "mds%d open of a torn down session\n",
+			      session->s_mds);
+			break;
+		}
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			pr_info_client(cl, "mds%d reconnect success\n",
 				       session->s_mds);
@@ -5870,6 +5880,11 @@ static void ceph_mdsc_reset_workfn(struct work_struct *work)
 		mutex_unlock(&mdsc->mutex);
 
 		mutex_lock(&sessions[i]->s_mutex);
+		/*
+		 * See ceph_handle_caps(): a handler that held s_mutex when
+		 * we marked it may have changed the state since.
+		 */
+		sessions[i]->s_state = CEPH_MDS_SESSION_CLOSED;
 		cleanup_session_requests(mdsc, sessions[i]);
 		remove_session_caps(sessions[i]);
 		mutex_unlock(&sessions[i]->s_mutex);
@@ -6000,6 +6015,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 
 			mutex_lock(&s->s_mutex);
+			/* see ceph_handle_caps() */
+			s->s_state = CEPH_MDS_SESSION_CLOSED;
 			cleanup_session_requests(mdsc, s);
 			remove_session_caps(s);
 			mutex_unlock(&s->s_mutex);
@@ -6019,10 +6036,20 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&s->s_mutex);
 			mutex_lock(&mdsc->mutex);
-			ceph_put_mds_session(s);
+			if (mdsc->sessions[i] != s) {
+				/*
+				 * Torn down meanwhile: it stays CLOSED (see
+				 * ceph_handle_caps()), and our reference
+				 * may be the last one.
+				 */
+				mutex_unlock(&s->s_mutex);
+				ceph_put_mds_session(s);
+				continue;
+			}
 			ceph_con_close(&s->s_con);
-			mutex_unlock(&s->s_mutex);
 			s->s_state = CEPH_MDS_SESSION_RESTARTING;
+			mutex_unlock(&s->s_mutex);
+			ceph_put_mds_session(s);
 		} else if (oldstate == newstate) {
 			continue;  /* nothing new with this mds */
 		}
@@ -6054,16 +6081,25 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			if (oldstate != CEPH_MDS_STATE_CREATING &&
 			    oldstate != CEPH_MDS_STATE_STARTING)
 				pr_info_client(cl, "mds%d recovery completed\n",
-					       s->s_mds);
+					       i);
 			kick_requests(mdsc, i);
+			/*
+			 * The session may have been torn down, and freed,
+			 * while we sent the reconnect above, or while we wait
+			 * for its s_mutex below.
+			 */
+			if (mdsc->sessions[i] != s)
+				continue;
 			ceph_get_mds_session(s);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&s->s_mutex);
 			mutex_lock(&mdsc->mutex);
-			ceph_put_mds_session(s);
-			ceph_kick_flushing_caps(mdsc, s);
-			wake_up_session_caps(s, RECONNECT);
+			if (mdsc->sessions[i] == s) {
+				ceph_kick_flushing_caps(mdsc, s);
+				wake_up_session_caps(s, RECONNECT);
+			}
 			mutex_unlock(&s->s_mutex);
+			ceph_put_mds_session(s);
 		}
 	}
 
@@ -6951,6 +6987,8 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			/* see ceph_handle_caps() */
+			session->s_state = CEPH_MDS_SESSION_CLOSED;
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
 			ceph_put_mds_session(session);

-- 
2.53.0


