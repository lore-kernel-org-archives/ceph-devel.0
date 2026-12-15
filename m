Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297651;
	b=mT8L4wyu/TM3gAEvwuVlCfPz0u2UgOnmDhT+E5hNwF2j8eS6+NlgCAZBWSruNrEXaVIw
	 MmQiRDaYOJkj2FtyO9J023Z/Gur1KJgdyizxZ6vM9r6DVVnG/FRyPVF1I6lDX8JBrhC3U
	 TGo6jKHjsNVXPq1yUQBXBmmg5seS4pGG4Pc9g/oTQypl5+EcrkCIK3N3MK9t2iWpbuMXn
	 T4l6sscOj/a/qbySlQvntmqe3M0lJ8opDzbzwZ0rnZhG/ruBl6KM44vXPEAskciQ/Nv0O
	 PDXpa3SIWn/OD12ftSr/8EBi2P4sjR3XHB0VoNq+MoXXE6/9ZQZVKzGK2EUm+QyVtsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e1W9Sz4WRqQzLYB2FQqwxp8GIOTmTNnwhwIxUhZXZ8Y=;
	b=Mi0oENc7sP5eF4y7xlsQVu+AMtqy0JwmkORQkjRrxcK421MpjEvqV+QfYvJVXtsd6luc
	 wn0xt0zQ5HZJ2L4AOphgZ5bjFQXgvq9yKvapPSkNkJNF0RxCMG6JgcB0bgKyMRZCXJT3L
	 Aq3LSs+uK+ZvzH4q8/4xFavmTV5LtHQqEaR+RcQNEmrs+5eMAW3eNSuU584BLYdAm1wdM
	 0KQCDA0JlxtsRMaQxC+qDTPqxUiLuBhqsn3sdD3Min4SxHo6zzo3QU5MiO1aVwQWnIgUZ
	 xVMKrVapq1GUHEqWkn7KejoNHHCVB57YXdv8bYXEsQDCuI2B63nge6u1JMBUJuoldDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W0y6f/ke";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F82606A33C;
	Tue, 15 Dec 2026 01:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0y6f/ke
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297651;
	b=RSvAEbnhX5D5wY8PsK78QK9SmuZlX2ee/PdonO5Mh49gWo6gWMOtRpceSaIGRpuT253E
	 52G8sihdO1f7bEbLtV77/AwCP/l3j8xxbEkOSiW0Vb9poeOLX7UChed+nKE0zLQpp4ePT
	 t9Jxj8i0hhoOGALgGFiGxrNP+IOjDgdTCBCBN9kgGLsIotguftPkxt4vGt91/n/Ij6blJ
	 A0pHvEUgr7ZvlVe4i2TECS9xtdm3BzGQWwtNKvh4dBJqs3Sn96Q9/QKBPYHytVbuA0ql7
	 D7UElbYB2PGKB++4joNbuAGTXBa/83TOvE/uI+2VMUieH2VZ31T5ng2wJXTG8Ra1+Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e1W9Sz4WRqQzLYB2FQqwxp8GIOTmTNnwhwIxUhZXZ8Y=;
	b=Zf+hv38/hr8A4def0FHQHIpAuCY5rmG9KzfAMsXQVfpg7SZhGDDvOvjTXspyKCcRdNWl
	 QJnflBXWzlQJvSY1HctQ+LCvWeyFqN1/gED9K1tariZKbfMlbDjxs/06KK2nM9G8mRjAv
	 Oh9ivfh9mL2H6Ux6lm7b5LqSgnQ/F12M1A+3R7/YM08YA3NMTyrD2BMCIJE7Z3SjUjzCc
	 ysi8tMajkoapfzRl/SqdNnJtGgffNaVpXnapZ+8nZsY2/GabsyVF8LmHvUI9j69//5Dtr
	 lJfGLN5+xIxL5AuVf1uTbAEZFqlkx2L4HlWuQgzTxbidHJ7pEhUEPkrUxUEvjvTfOqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 663601F01565;
	Tue, 15 Dec 2026 01:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297650;
	bh=e1W9Sz4WRqQzLYB2FQqwxp8GIOTmTNnwhwIxUhZXZ8Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W0y6f/keVmswKKERytOOAvo/UXMBwHrDAJDX9A/Zulqb9T8ExdCw8NX6bSTetfXqC
	 IanoPwSO5LJXwcUzls87GkoNU723FcnxgzC/gCBV/PIfz9s7BqBluz9RIweV289ZH/
	 tuGCvy3+xkEN+cJ/sAb2LEvWQZzrB8MDVo8TTFVi/rZO/X4YNwIq1UWNN8dPbLzEkL
	 ZrofnNYA0GUDlLEbhWnBc3ZKMOD/XchsCaMNo6IuxIWZ4NgFk306MHepDKjFCqf+RF
	 Taz0wSr+jhVi7RJXqfIxn9jFlbMsQ/oRQDrNTeDO09gvPXsUZ69dKutXKCj6k+rHK9
	 j/nm8Uxltb4XA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E647D53EEA;
	Tue, 15 Dec 2026 01:20:48 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 15 Dec 2026 02:20:36 +0100
Subject: [PATCH v2 1/2] ceph: remove a closed session's caps before
 unregistering it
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
Message-Id: <20261215-b4-ceph-capfix-session-close-v2-1-b87824aad2be@clyso.com>
References: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
In-Reply-To: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797297646; l=12529;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UV0yiHm7ft7uj89R5OxRwLF+DMDF/06NMAldn4b998A=;
 b=tVUVjFb/Ef4XqrJL5orPKeMaDiUOnEQ0zeOYoN0CmcAJbxpEeT/QL+MnqxjhtPctKywS9SYof
 4JX35vXiZkMBuFI1xG3WOQ5pXeEeIl5OSeidqSrMqwbJSTo9CSKhxok
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

handle_session() unregisters a session on CEPH_SESSION_CLOSE before it
calls remove_session_caps(), and the manual reset teardown does the
same.  Once the session is unregistered, a request to the same MDS
opens a new session.  Caps are looked up by MDS rank, so a reply on the
new session that finds a cap of the old one makes ceph_add_cap() move
that cap onto the new session's list without fixing either s_nr_caps:
the WARN_ON(cap != ci->i_auth_cap) in ceph_add_cap() fires, and
remove_session_caps() of the old session then hits
BUG_ON(session->s_nr_caps > 0) with s_cap_lock held.

Seen on a two-active-MDS stress run with manual session resets, MDS
failovers and fsstress, with and without the mdsc->mutex series.

Remove the session's requests and caps first, under s_mutex, and
unregister it afterwards.  The session is marked CLOSED under s_mutex
and mdsc->mutex, and its connection is closed, before its caps are
removed; until it is unregistered, requests to that MDS wait on
s_waiting, and they are woken once it is unregistered.

A message for the session that was already dispatched, and is waiting
for s_mutex while the session is torn down, must not add a cap to it
behind remove_session_caps():

- handle_reply() leaves a reply alone when the session is CLOSED
  before the request is touched; the request is sent again after the
  session is unregistered.  If the session is torn down while the
  reply waits for s_mutex, the trace is not filled in and the request
  fails with -EIO, as the unsafe requests the teardown drops do.
- ceph_handle_caps() drops a cap message for a CLOSED session.
- handle_session() leaves a CLOSED session alone, so a late
  SESSION_OPEN does not move it back to OPEN.
- handle_cap_export() does not add the placeholder cap to a target
  session that was torn down while it waited for its s_mutex.  The
  importing MDS's cap was removed with that session, so the exported
  cap is purged the way remove_session_caps() purges it: dirty and
  flushing metadata that no MDS will take any more is dropped and
  reported as a writeback error, instead of the auth cap being removed
  with its dirty state left behind, and the cap flush waiters are woken
  up.

Tested on a KASAN + lockdep + DEBUG_LIST kernel, 2 active MDSs, with a
delay injected into the message handler and a manual session reset or
an MDS eviction in that window:

  test                         v1 of this patch      this patch
  EXPORT, target evicted,      WARNING in            dirty Ax dropped,
  dirty chmod (IMPORT lost)    ceph_remove_cap(),    -EIO on fdatasync,
                               fsync 0, chmod lost,  no WARNING
                               umount spins forever
  IMPORT vs reset              KASAN UAF in          no cap on the dead
                               __cap_is_valid,       session, no report
                               umount segfaults
  LOOKUP reply vs reset        KASAN UAF in          reply dropped, no
  (2 windows)                  __ceph_remove_cap     report

A SESSION_OPEN delayed across a reset moved the torn-down session back
to OPEN without the check in handle_session(); with it, the session
stays CLOSED.

With the chmod of the EXPORT test already being flushed (syncfs()
running, its FLUSH_ACK lost), syncfs() kept waiting 44 s after the
purge, until its 60 s timeout, when the purge did not wake up
cap_flushing_wq; with the wakeup it returns -EIO right away.

The original stress run (2 active MDSs, 15 minutes, 18 manual resets,
10 MDS failovers, 55 pin flips, fsstress on two mounts) shows neither
the BUG_ON nor the WARN_ON in ceph_add_cap(), no KASAN report and no
request left behind.  It printed "ceph_add_cap: couldn't find snap
realm 0x1" twice, which this patch does not address.

Fixes: b52861897be8 ("ceph: add client reset state machine and session teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c       | 44 +++++++++++++++++++++++++-
 fs/ceph/mds_client.c | 87 ++++++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 124 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..ca54e17f31a0 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4475,6 +4475,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	u32 t_issue_seq, t_mseq;
 	int target, issued;
 	int mds = session->s_mds;
+	bool tclosed = false, purged = false, invalidate = false;
+	int iputs = 0;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4552,6 +4554,17 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
+	} else if (tclosed) {
+		/*
+		 * The target session was torn down and its caps were
+		 * removed.  The placeholder would have been removed with
+		 * them, so purge the cap as the teardown does: dirty and
+		 * flushing state that can no longer be flushed is dropped
+		 * and reported as a writeback error.
+		 */
+		iputs = ceph_purge_inode_cap(inode, cap, &invalidate);
+		purged = true;
+		goto out_unlock;
 	}
 
 	spin_unlock(&ci->i_ceph_lock);
@@ -4570,7 +4583,18 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
-		new_cap = ceph_get_cap(mdsc, NULL);
+		if (tsession->s_state == CEPH_MDS_SESSION_CLOSED) {
+			/*
+			 * Torn down while we waited for its s_mutex, so
+			 * don't add the placeholder to it.
+			 */
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			tsession = NULL;
+			tclosed = true;
+		} else {
+			new_cap = ceph_get_cap(mdsc, NULL);
+		}
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
@@ -4589,6 +4613,14 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	if (new_cap)
 		ceph_put_cap(mdsc, new_cap);
+	if (purged) {
+		wake_up_all(&ci->i_cap_wq);
+		wake_up_all(&mdsc->cap_flushing_wq);
+	}
+	if (invalidate)
+		ceph_queue_invalidate(inode);
+	while (iputs--)
+		iput(inode);
 }
 
 /*
@@ -4872,6 +4904,16 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/*
+	 * Torn down while this message waited for s_mutex: the session's
+	 * caps were removed and must stay removed, see handle_session().
+	 */
+	if (session->s_state == CEPH_MDS_SESSION_CLOSED) {
+		doutc(cl, " mds%d session closed, dropping %s\n",
+		      session->s_mds, ceph_cap_op_name(op));
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..c0ce56cc6fa9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4203,6 +4203,18 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/*
+	 * The session was torn down after this reply was received.  Leave
+	 * the request alone: it is sent again once the session is
+	 * unregistered.
+	 */
+	if (session->s_state == CEPH_MDS_SESSION_CLOSED) {
+		doutc(cl, "dropping reply %llu from closed session mds%d\n",
+		      tid, mds);
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
@@ -4299,6 +4311,28 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/*
+	 * The session was torn down while we waited for s_mutex.  Its caps
+	 * were removed and must stay removed, so don't fill in the trace,
+	 * which would add caps to it again.
+	 */
+	if (session->s_state == CEPH_MDS_SESSION_CLOSED) {
+		pr_warn_ratelimited_client(cl,
+			"mds%d session closed, dropping reply %llu\n",
+			mds, tid);
+		if (req->r_target_inode) {
+			struct inode *in = req->r_target_inode;
+
+			req->r_target_inode = NULL;
+			if (inode_state_read_once(in) & I_NEW)
+				discard_new_inode(in);
+			else
+				iput(in);
+		}
+		err = -EIO;
+		goto out_err;
+	}
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
@@ -4671,10 +4705,8 @@ static void handle_session(struct ceph_mds_session *session,
 			     &session->s_features))
 			ceph_metric_bind_session(mdsc, session);
 	}
-	if (op == CEPH_SESSION_CLOSE) {
+	if (op == CEPH_SESSION_CLOSE)
 		ceph_get_mds_session(session);
-		__unregister_session(mdsc, session);
-	}
 	/* FIXME: this ttl calculation is generous */
 	session->s_ttl = jiffies + HZ*mdsc->mdsmap->m_session_autoclose;
 	mutex_unlock(&mdsc->mutex);
@@ -4685,6 +4717,13 @@ static void handle_session(struct ceph_mds_session *session,
 	      ceph_session_op_name(op), session,
 	      ceph_session_state_name(session->s_state), seq);
 
+	/*
+	 * Torn down by a session reset while this message waited for
+	 * s_mutex: the session must stay closed.
+	 */
+	if (session->s_state == CEPH_MDS_SESSION_CLOSED)
+		goto out_unlock;
+
 	if (session->s_state == CEPH_MDS_SESSION_HUNG) {
 		session->s_state = CEPH_MDS_SESSION_OPEN;
 		pr_info_client(cl, "mds%d came back\n", session->s_mds);
@@ -4734,9 +4773,30 @@ static void handle_session(struct ceph_mds_session *session,
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			pr_info_client(cl, "mds%d reconnect denied\n",
 				       session->s_mds);
+		/*
+		 * The session stays registered until its caps are gone,
+		 * so __do_request() can still find it: mdsc->mutex keeps
+		 * it from reopening the session under us.
+		 */
+		mutex_lock(&mdsc->mutex);
 		session->s_state = CEPH_MDS_SESSION_CLOSED;
+		mutex_unlock(&mdsc->mutex);
+		/* nothing more is sent to or taken from the MDS on it */
+		ceph_con_close(&session->s_con);
 		cleanup_session_requests(mdsc, session);
 		remove_session_caps(session);
+		/*
+		 * Unregister the session only now that its caps are gone.
+		 * Caps are looked up by MDS rank, so a new session to the
+		 * same MDS must not be opened while this one still has
+		 * caps: a reply on it would take over a cap of this
+		 * session and leave s_nr_caps out of sync.  Until then,
+		 * requests to this MDS wait on s_waiting.
+		 */
+		mutex_lock(&mdsc->mutex);
+		if (mdsc->sessions[mds] == session)
+			__unregister_session(mdsc, session);
+		mutex_unlock(&mdsc->mutex);
 		wake = 2; /* for good measure */
 		wake_up_all(&mdsc->session_close_wq);
 		break;
@@ -4793,6 +4853,7 @@ static void handle_session(struct ceph_mds_session *session,
 		WARN_ON(1);
 	}
 
+out_unlock:
 	mutex_unlock(&session->s_mutex);
 	if (wake) {
 		mutex_lock(&mdsc->mutex);
@@ -5853,6 +5914,7 @@ static void ceph_mdsc_reset_workfn(struct work_struct *work)
 
 		pr_info_client(cl, "mds%d resetting session\n", mds);
 
+		mutex_lock(&sessions[i]->s_mutex);
 		mutex_lock(&mdsc->mutex);
 		if (mds >= mdsc->max_sessions ||
 		    mdsc->sessions[mds] != sessions[i]) {
@@ -5860,19 +5922,32 @@ static void ceph_mdsc_reset_workfn(struct work_struct *work)
 				       "mds%d session already torn down, skipping\n",
 				       mds);
 			mutex_unlock(&mdsc->mutex);
+			mutex_unlock(&sessions[i]->s_mutex);
 			ceph_put_mds_session(sessions[i]);
 			sessions[i] = NULL;
 			continue;
 		}
 		sessions[i]->s_state = CEPH_MDS_SESSION_CLOSED;
-		__unregister_session(mdsc, sessions[i]);
-		__wake_requests(mdsc, &sessions[i]->s_waiting);
 		mutex_unlock(&mdsc->mutex);
 
-		mutex_lock(&sessions[i]->s_mutex);
+		/*
+		 * Close the connection first, so that no more replies or
+		 * cap messages add caps to this session, and remove the
+		 * caps before unregistering it, so that no new session to
+		 * this MDS is opened while this one still has caps (see
+		 * handle_session()).
+		 */
+		ceph_con_close(&sessions[i]->s_con);
 		cleanup_session_requests(mdsc, sessions[i]);
 		remove_session_caps(sessions[i]);
+		mutex_lock(&mdsc->mutex);
+		if (mdsc->sessions[mds] == sessions[i])
+			__unregister_session(mdsc, sessions[i]);
+		mutex_unlock(&mdsc->mutex);
 		mutex_unlock(&sessions[i]->s_mutex);
+		mutex_lock(&mdsc->mutex);
+		__wake_requests(mdsc, &sessions[i]->s_waiting);
+		mutex_unlock(&mdsc->mutex);
 
 		wake_up_all(&mdsc->session_close_wq);
 

-- 
2.53.0


