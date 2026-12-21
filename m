Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838302;
	b=A0UQ6VDn+yF3BZYX+GYM3tPdSMzjTMB+sl1Q5yFrLu5vetasdRDLMt5viVbdRWk9HbcL
	 HsgFKtn62ViplkJjWfgeqVBSFbNfR6nKDrRavO+jZ375WG+OMA4XcUzW5grEF7ty45i5q
	 dP811k96/qp/lH2nZ0oH1LTG/TmesFdzLHKG+22/gF2ueieVxeUfPydFmX189dEEpY7cw
	 mPCXUSauaar6K95HdRXziVx0TGpPT28duvoTBO1bq6vj30E47Wf6KGnnX3374g4QhOAWx
	 QYUfZMD16MWBKrJFTYW5+I2jmKJ6M1lqukViliGOxpvHod7OdwjUtgFn9xJxoqt8cUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x3Xye1aB60CApXvlqHXWfF0gNaVZZSmJihMauPhqOWA=;
	b=PBFIlecPHi0ZSpQG5K56SadedV0IjpJGxDE/T5L+wOwV5RSFcJDMOX/f+ynvppfK/ju7
	 dbzryEM42mY0k4nK1JnUmq0XMueD1Sg7fjASqKyzTbIFKeuAZGNFfZ3lUtnZ+L7EsZ8hz
	 pxqI5dRycANaIIWdCKLlffNyD7y1pDuBudQsC6OJsHVEKXNVyUGEdxD76vp83G4v7Az4x
	 YO52pd++8UDk5VqomGO7w/sYVahuZhVMZTt03DlT7BYu/G9cErzCxhR83bnBTRr4GR6L5
	 /c+OLDxlR3bRl8WYLMBlfyXEs90D6bYvRfKkRpYMUjRTwPmJXjjSrKHl4s92w3Ev6Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0jTc8RN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53FB60A2617;
	Mon, 21 Dec 2026 07:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0jTc8RN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838302;
	b=uuCeOfL4K1sMtPou8tZ/RzOVAm7VkipEzbr878mqSjR5KYvddstZ41LNkvkHXoMVx9c2
	 L3Cg1xkA5TxppI6tdpIbj3fcanMywsQTxBwLOocfSLYe/rBN4j1/DGY6qK832oRCtk4JM
	 fLBu0IN8M13f5Md55ycisJTA9sQM5fwlGy+rvBQpNqi9focyNbRIVU+m4ULTBmHEdrSvs
	 VPY9Sqv3oVaDF+5aSzWE7ASPUfMDgzjCItHR5Jhz6qGuozRLRIe0hDyzj+LObBv8+8Bfx
	 /tM8ak30dr0C9qyFAfPgA5ehj3OWEAZmrrK5k+RHfizHYIFxXcQl0FEODRyCUs+6TFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838302;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x3Xye1aB60CApXvlqHXWfF0gNaVZZSmJihMauPhqOWA=;
	b=mA+ltK9gmLz/179Wn5hq5MlMCevg+m+s3cRDUafw7S7PEQk3aAIsLOGkh2nTXauIDnFg
	 1a4PWv7oubcdtiiwbgUhj2ZIp3kzfvAr+NiwME+1OGesOgS4hxECpvYoC6ODeqSZ22Qcz
	 RHkHFCfUave2qDvekyYs/5fz3PSk4ey6yFqLJ1cz1V5HFZSrdvrJNgOHnb2cN9kn5eF2K
	 nTzoHE2lbiFY2/8M3ms6bTf1Rd7GNlUa7JJRdL2e/JqMVuPAOIfMy1jBBKV9mMgREaHBr
	 yklMk4AbiZx2lshU++GhwEZz0f6av1eV+y/qKiA9nw9yQ6bbJz4Pmqm9hIDNO5zvmiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53ABF1F008B5;
	Mon, 21 Dec 2026 07:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838302;
	bh=x3Xye1aB60CApXvlqHXWfF0gNaVZZSmJihMauPhqOWA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D0jTc8RN8le3EMqWE+C8UFUIYj57OnuMa3REo/icChqRHH6MHUwFw/nNExHkP3WEI
	 ob+bmz0UqX2gj0ewNXfflDjt5zJAfo9CxUb/0i6mMEwG/ShpkWZJsMj8uQsY2nTKmF
	 hS1Xnp2SvkazaA/6poqUOoHhCmJY29AGhPbj4trx0Dl+mECFaU2VpVj+Jzz+B7KfX7
	 hbXatzUtf9WUmpdVtP7OuMOubw0K5u5DXrF9At+IxbsS9vzkYb0r19aVsMiPpX1RaX
	 eDvFh+vg8cnoXh5GduxGgvtWFVs8KU4fGX5yZzyHMScSJDvukgLg7YOY/4FsC6g/DS
	 kET1AceJm/z3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D79265601E;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 08:31:21 +0100
Subject: [PATCH v4 9/9] ceph: retry a reconnect after a peer reset that
 can't be built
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
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-9-6c17ad3aa2de@clyso.com>
References: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
In-Reply-To: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=6645;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=kWiN+FedF8Eob4s9w+65acP8U+E/MYLV+1FjK21lKvk=;
 b=MuhrnhSokRCzJ6h6LjOtWFvHJMdiBzxspgH2R6bT4Kl4p2rx91ND/mRcDe2A/WnZ8yuK1FRiJ
 EJq0XQMpAxOAnmB9UYe7pb6lfwM8LurOcufoC1rsECNogHKV0QgC+qW
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

mds_peer_reset() sends a reconnect when the MDS resets the session's
connection.  If send_mds_reconnect() fails to build it (-ENOMEM, or
-ENOSPC with too many caps and realms), the session goes back to its
old state on a connection nothing was sent on, and nothing retries it:
requests for the rank wait until the rank restarts.

Treat it as owed, as after a move: set NEED_RECONNECT, mark the session
RESTARTING and count the failure, so that delayed_work() retries one
short of memory, and one that can't be built past up:reconnect closes
the session.  Not when the reconnect would have been skipped: the
connection was closed since (whoever closed it reconnects), or the rank
is below up:reconnect.

Tested by evicting the client from an active MDS without blocklisting
and failing the reconnect with a test-only hook; a mkdir with a 60 s
timeout follows 15 s later, twice:

  +-------------+--------+----------------------------+---------+--------+
  | build fails | kernel | session                    | mkdir   | umount |
  +-------------+--------+----------------------------+---------+--------+
  | -ENOSPC,    | before | stays OPEN, 1 attempt      | timeout | hangs  |
  | always      | after  | closed at once, reopened   | ok      | ok     |
  | -ENOMEM,    | before | stays OPEN, 1 attempt      | timeout | hangs  |
  | once        | after  | retried 2 s later (tick),  | ok      | ok     |
  |             |        | denied, reopened           |         |        |
  +-------------+--------+----------------------------+---------+--------+

"before" is the same with and without the earlier patches of this
series.

When the connection was closed meanwhile (a test-only delay holds the
peer reset while rank 0 moves to a new daemon, whose reconnect goes
out; the peer reset's reconnect then fails to allocate), the new
daemon's OPEN is taken and one reconnect is sent.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 35 ++++++++++++++++++++++++++++++-----
 fs/ceph/mds_client.h |  5 +++--
 2 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 44ad954d25de..0036316c4a54 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5520,7 +5520,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 			      struct ceph_mds_session *session, int why)
 {
 	struct ceph_entity_addr addr;
-	bool was_needed = false, unregistered = false, stale;
+	bool was_needed = false, owed, unregistered = false, stale;
 	struct dentry *root;
 	u32 epoch = 0;
 	int mds_state;
@@ -5802,7 +5802,13 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	/* unregistered meanwhile: whoever did it set the final state */
 	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session)
 		unregistered = true;
-	if (was_needed && !unregistered)
+	/*
+	 * mds_peer_reset() asked for this one: it is owed from now on, as
+	 * after a move.  Nothing else would retry it, and the session
+	 * would stay as it was.
+	 */
+	owed = was_needed || why < 0;
+	if (owed && !unregistered)
 		set_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
 			&session->s_recover_flags);
 	/*
@@ -5811,7 +5817,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	 * only when the rank moves on, as before, not on every map or
 	 * tick.  A move during the build (-EAGAIN) is no failure.
 	 */
-	if ((was_needed || why == CEPH_MDS_SESSION_RECOVER_TARGET) &&
+	if ((owed || why == CEPH_MDS_SESSION_RECOVER_TARGET) &&
 	    !unregistered && err != -EAGAIN) {
 		if (err == -ENOMEM)
 			session->s_reconnect_nomem++;
@@ -5842,7 +5848,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	 * CLOSE does, rather than leave the session RESTARTING, with every
 	 * request for the rank waiting on it until the rank restarts.
 	 */
-	if (was_needed && !unregistered &&
+	if (owed && !unregistered &&
 	    test_bit(CEPH_MDS_SESSION_RECONNECT_FAILED,
 		     &session->s_recover_flags) &&
 	    ceph_mdsmap_get_state(mdsc->mdsmap, mds) >
@@ -5877,7 +5883,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	 * After a failure that stays, only if the rank moved on meanwhile;
 	 * a move to a new address has queued it already.
 	 */
-	if (was_needed && !unregistered && mdsc->mdsmap->m_epoch != epoch &&
+	if (owed && !unregistered && mdsc->mdsmap->m_epoch != epoch &&
 	    ceph_mdsmap_get_state(mdsc->mdsmap, mds) >=
 	    CEPH_MDS_STATE_RECONNECT &&
 	    (ceph_mdsmap_get_state(mdsc->mdsmap, mds) != mds_state ||
@@ -5900,6 +5906,25 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	 * way, an export target's too (its session stays OPENING).
 	 */
 	mutex_lock(&mdsc->mutex);
+	/*
+	 * A peer reset's is owed from now on, as in fail_restore, unless
+	 * the main path would have skipped it: the connection was closed
+	 * since (whoever closed it reconnects), or the rank is not in
+	 * up:reconnect or later.
+	 */
+	if (why < 0 && mds < mdsc->max_sessions &&
+	    mdsc->sessions[mds] == session &&
+	    session->s_state != CEPH_MDS_SESSION_CLOSED &&
+	    session->s_state != CEPH_MDS_SESSION_REJECTED &&
+	    !test_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
+		      &session->s_recover_flags) &&
+	    !ceph_con_dispatch_stale(&session->s_con) &&
+	    ceph_mdsmap_get_state(mdsc->mdsmap, mds) >=
+	    CEPH_MDS_STATE_RECONNECT) {
+		set_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
+			&session->s_recover_flags);
+		session->s_state = CEPH_MDS_SESSION_RESTARTING;
+	}
 	if (mds < mdsc->max_sessions && mdsc->sessions[mds] == session &&
 	    (why == CEPH_MDS_SESSION_RECOVER_TARGET ||
 	     test_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 0087a904113f..5c85d0ae0e53 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -315,8 +315,9 @@ struct ceph_mds_session {
 #define CEPH_MDS_SESSION_RECOVER_ACTIVE		2 /* the rank went active */
 #define CEPH_MDS_SESSION_RECOVER_STOPPED	3 /* the rank was stopped */
 /*
- * Not a step but a state: the rank's address changed and no reconnect
- * to the new address has been started yet.  Changed under mdsc->mutex.
+ * Not a step but a state: a reconnect is owed to the rank's daemon (its
+ * address changed, or one after a peer reset failed) and none is under
+ * way.  Changed under mdsc->mutex.
  * Unlike s_state, which a message still in flight on the old connection
  * can change, only check_new_map(), send_mds_reconnect() and a forced
  * close touch it.

-- 
2.53.0


