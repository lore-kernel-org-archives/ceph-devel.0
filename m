Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851149;
	b=rlseRirKxyv0ksHcRrh7EmVZfE88CbrIrut1cy03hBEPJGzgKw3ykqlC638Rk4VwkL5a
	 /R2OycHpPAbGR8g6VHvVfqNuLL9YHmjzzRQlD0pUCxH5Mz/Z33k99RPfwOOL6C+0oN8z7
	 /rs3DkJJ58hGsvlRPGUL8V8TvglV/YXt1d13NWa8Hppm1rX5SNhaogdC4+2tbUyOlkeMA
	 1f4EPrWF3Gz3+pVpf1+zUPgF5j+NBFp1XBXc4+XLEMDKvUrHM/STUMziQt1zFczpTH3ex
	 a/y+hHR+G8TpuEyr/IheNgfh7KQlSTQpXnFa2SFjbgWgbBjJ45fU++OU+GQ7b8BVnAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xpeCVqWFC9S7uCRCFz5VglNHemaOc+8wPjk8ttSSSfo=;
	b=zar9CsPUHcpstsaa0BFi6qy8ajzTeDJ5UjRJFGNkudTfIwKOwhONyWxcTytzVSznH4AB
	 yzZCUmZf3c4D2hL8bz9YGQ6q/HO49UFwiM/HOLChQAvD9YAMKxNl9r8Dbyr3SlbVNIyHs
	 fDpl4tWYkLZqMRDacpd7LlA5XgdGNhXlpih0Vus02tddTrb0b+gEH1h7A+B8iBdq+9mxH
	 UF2iOLpmM5ONAK8fKbNLltWOSMHZhh2B6NyVbapaMqAThW7gtlnYVGYtRuLHHhsTxF+CN
	 W3j9cxxrmRMdL5wtAXSrlZqGXbsjQEtlaviDZ8vY/oyzIX3GhxsPjkH0Qo98Ky8Hjfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMMdx0C7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CB4606A69C;
	Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMMdx0C7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851149;
	b=bfTWhzEP5acDurTOmLrDFmCeDcImnCHgBDH4BUCb78i78aOfQfjkIQBWmt5QbJWtB2H+
	 bAspurcP1iHOfkpC8pKMzuQw46oxTTamcxQPx4LAHbNcB+VK3xYVRgTxY0hubvcbrUdbs
	 SuBgPcQWL70Nz8lUueny30XJDUbO3gY2rMT0T9+hxBiblc9ZDxhBS7/znqjWG4+vtRSJX
	 B/CSSiFl1245froXqCnUa/o7/7V8xI/iZlAbW60YjZxq2eh14m7og8osDlPc1MaBujLga
	 YAnMZAV06bvAtLx4U6mOv6qNtc3Td/HGavRWNP/oS/fIjKoH03PL6RDJFdvbTC8R+tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xpeCVqWFC9S7uCRCFz5VglNHemaOc+8wPjk8ttSSSfo=;
	b=WWSbha2Ym08eYdqL/mEYtx0kXwOQgArFBh1MnujiPixu34zP9R+tN5N/da2ZwKrvqU7s
	 8S4s/ZADuvamTqNxJbzy0wsitc4nxpAW+qSp4EkIzq0xEYM996elwUZJFR18oLGRIR9Ch
	 dRggqjblyj3l0VKnR5TBKCsq8w8l8Zw0qmwu6LZ4IKZgdRQ/geZQBNu0i1NzKqwtLF42T
	 8Hk/taoIfyHCTtiQSIL+av1QHAu0dJC0iPQma4Of3Lp0rQfN7DGY7Z3yFssgsdB2DX3mS
	 u76Jvwbg6pBKewAiyw+jDiJJu0+upaxRej+jiyge5aFf3C6e2L8bvXxxR8UatqPFzxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E87D1F000DB;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851149;
	bh=xpeCVqWFC9S7uCRCFz5VglNHemaOc+8wPjk8ttSSSfo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SMMdx0C7edOzcRff+RDC9TRakp0vpShA1kFmCs1hZLFxtsvr3ka115AC0k2QpQeQV
	 YnVNhwhlljTmzc3gS1jyIZIVZrBioTWGPS82VAm61hPXozvI7oocXWoBnTpyXbTqf6
	 KIy7E41GZNYGspNjoTm8YcpFQwAAGjtBQTbwmj6+R89tD5tLk7s6fCPyHFS2FsFNJn
	 0GlhWLsb5+nh/noFgsQat92DZgwCP+x4NmPmmlc2vtx3MCrfBDkJw4Hqm4GQ1ioRTr
	 mEANvBSnANXy7Sx8qp9QRYuWezvjWHBlnXPUbtutunQlnzxHQz+9rMrzcY2Sj4OtsK
	 RF9q8R3E37J5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D1E0561E6;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 12:05:40 +0100
Subject: [PATCH v2 4/6] ceph: resend a request to the MDS it was sent to
 after a session reset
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
Message-Id: <20261221-ceph-session-reset-fixes-v2-4-1e25b17ed818@clyso.com>
References: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
In-Reply-To: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=7832;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=GiHCuDxxEzYxNg87/8tUsNReDfRoC6yPQbEQqHf7XQ0=;
 b=Zk3ujvjamLs2Q5J3aVXx366itY8obaYDGz4Ik2/PHGWQ66kauvYErI5DRwXbvrJ4Ii/XyBk2R
 49Xe1mn3G2LCOWcYkEZbDZL2EXEtAAFa0LyJwfx59lQ9egaa637zmrs
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A session reset tears down our side of the session and kicks its
requests, and __choose_mds() may now pick another rank for them, for
example because the reset dropped the caps that pointed at the old one.
The old MDS may still run the request: it may not have processed our
close, so it kept the session and its requests.  Both ranks then hold
the same reqid.  When the new rank sends a peer request for it to the
old one, the old rank ignores it ("local request ... not peer to
mds.0"), so the new rank waits for that peer forever.  Later resends to
the new rank are dropped as duplicates of the request it is still
running, and the request never completes:

  mds.1  client_request(client.4143:36684 getattr ...)  acquire_locks
  (client resets its sessions, resends to mds0)
  mds.0  client_request(client.4143:36684 getattr ... RETRY=1)
  mds.1  handle_peer_request client.4143:36684 from mds.0
  mds.1  local request request(client.4143:36684 ...) not peer to mds.0
  mds.0  request_kill ... -- waiting for peer reply, delaying
  mds.0  handle_client_request ... RETRY=2
  mds.0  request_start already processing ..., dropping new msg

The fsstress process stays in ceph_mdsc_wait_request() and the unmount
fails with EBUSY.

When a session is cleaned up, resend each request already sent on it to
the same rank.  There a resend of a request that is still running is
dropped as a duplicate and the first copy replies, on the reopened
connection if the MDS kept the session.  If the inode has moved, the MDS
cleans up its copy when it forwards the request.  __choose_mds() ignores
the hint for a rank that is not up.  A session the MDS rejected gets no
hint, and a hint for it from an earlier reset is dropped: the MDS has
dropped the session with its requests.  Nor does a session that a
stopping MDS closes by itself, not in answer to our close: a rank other
than the last does so only once it has exported its subtrees and strays,
and the last rank evicts its clients; either way it drops a new session
open, and a request resent there would wait until the rank is gone.  A
session we reset ourselves keeps the hint even when its rank is
stopping, also when the MDS answers our close; its requests then wait
until the rank is gone, and are then sent to another rank, which runs
them again if the stopping rank had done them.

If the MDS did close the session, it kills the requests of the session,
but it cannot kill one that waits for a peer reply (e.g. for a remote
xlock) yet: it aborts it and detaches it from the session, and cleans it
up without a reply once the peer answers.  An MDS without the fix
"mds: run a retried client request once its aborted attempt is gone"
drops the resend while the aborted request is still there, and the
request never completes.  With that fix, the MDS runs the resend once
the aborted request is gone.  That fix does not cover a request that has
already sent its peer prepare when the session is closed: the MDS lets
it run to its end without a reply, and still drops the resend, so the
request never completes then.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 45 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dd2f25e2f2ec..61ea5ee2e991 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1920,7 +1920,8 @@ static void dispose_cap_releases(struct ceph_mds_client *mdsc,
 }
 
 static void cleanup_session_requests(struct ceph_mds_client *mdsc,
-				     struct ceph_mds_session *session)
+				     struct ceph_mds_session *session,
+				     bool closed_by_mds)
 {
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_request *req;
@@ -1945,8 +1946,35 @@ static void cleanup_session_requests(struct ceph_mds_client *mdsc,
 		req = rb_entry(p, struct ceph_mds_request, r_node);
 		p = rb_next(p);
 		if (req->r_session &&
-		    req->r_session->s_mds == session->s_mds)
+		    req->r_session->s_mds == session->s_mds) {
+			/*
+			 * A sent request may still run on that MDS: it may
+			 * have missed our close, or be unable to kill the
+			 * request yet.  Resend it there, where a duplicate of
+			 * a running request is not run again.  Another MDS
+			 * would run it a second time, and could wait forever
+			 * on a peer request that this one ignores for a
+			 * reqid it already has.  Not when the MDS rejected
+			 * the session: it has dropped the session and its
+			 * requests, and would fail the resend.  Nor when a
+			 * stopping MDS closed the session by itself, not in
+			 * answer to our close: it does so only once it has
+			 * exported its metadata (or, as the last rank, it
+			 * evicts us), and it would drop our session open.
+			 */
+			if (session->s_state == CEPH_MDS_SESSION_REJECTED ||
+			    (closed_by_mds &&
+			     ceph_mdsmap_get_state(mdsc->mdsmap,
+						   session->s_mds) ==
+			     CEPH_MDS_STATE_STOPPING)) {
+				/* nor keep a hint for it from before */
+				if (req->r_resend_mds == session->s_mds)
+					req->r_resend_mds = -1;
+			} else if (req->r_attempts) {
+				req->r_resend_mds = session->s_mds;
+			}
 			req->r_attempts = 0;
+		}
 	}
 	mutex_unlock(&mdsc->mutex);
 }
@@ -4700,6 +4728,7 @@ static void handle_session(struct ceph_mds_session *session,
 	struct ceph_mds_client *mdsc = session->s_mdsc;
 	struct ceph_client *cl = mdsc->fsc->client;
 	int mds = session->s_mds;
+	bool closed_by_mds;
 	int msg_version = le16_to_cpu(msg->hdr.version);
 	void *p = msg->front.iov_base;
 	void *end = p + msg->front.iov_len;
@@ -4943,8 +4972,10 @@ static void handle_session(struct ceph_mds_session *session,
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			pr_info_client(cl, "mds%d reconnect denied\n",
 				       session->s_mds);
+		/* see cleanup_session_requests() */
+		closed_by_mds = session->s_state != CEPH_MDS_SESSION_CLOSING;
 		session->s_state = CEPH_MDS_SESSION_CLOSED;
-		cleanup_session_requests(mdsc, session);
+		cleanup_session_requests(mdsc, session, closed_by_mds);
 		remove_session_caps(session);
 		wake = 2; /* for good measure */
 		wake_up_all(&mdsc->session_close_wq);
@@ -4990,7 +5021,7 @@ static void handle_session(struct ceph_mds_session *session,
 			pr_info_client(cl, "mds%d rejected session\n",
 				       session->s_mds);
 		session->s_state = CEPH_MDS_SESSION_REJECTED;
-		cleanup_session_requests(mdsc, session);
+		cleanup_session_requests(mdsc, session, false);
 		remove_session_caps(session);
 		if (blocklisted)
 			mdsc->fsc->blocklisted = true;
@@ -6091,7 +6122,7 @@ static void ceph_mdsc_reset_workfn(struct work_struct *work)
 		 * we marked it may have changed the state since.
 		 */
 		sessions[i]->s_state = CEPH_MDS_SESSION_CLOSED;
-		cleanup_session_requests(mdsc, sessions[i]);
+		cleanup_session_requests(mdsc, sessions[i], false);
 		remove_session_caps(sessions[i]);
 		mutex_unlock(&sessions[i]->s_mutex);
 
@@ -6223,7 +6254,7 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_lock(&s->s_mutex);
 			/* see ceph_handle_caps() */
 			s->s_state = CEPH_MDS_SESSION_CLOSED;
-			cleanup_session_requests(mdsc, s);
+			cleanup_session_requests(mdsc, s, false);
 			remove_session_caps(s);
 			mutex_unlock(&s->s_mutex);
 
@@ -7236,7 +7267,7 @@ void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc)
 		mutex_lock(&session->s_mutex);
 		__close_session(mdsc, session);
 		if (session->s_state == CEPH_MDS_SESSION_CLOSING) {
-			cleanup_session_requests(mdsc, session);
+			cleanup_session_requests(mdsc, session, false);
 			remove_session_caps(session);
 		}
 		mutex_unlock(&session->s_mutex);

-- 
2.53.0


