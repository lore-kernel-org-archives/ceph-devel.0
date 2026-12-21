Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851149;
	b=Ehw0LeHSN1/5DS1HktinLt+GnH+y7d3qyVHXKsMs8VLvewi9fogBFG8dvzTUeSToQVag
	 N/FdI447cQ0dXJJ+SJql0IBcme6A6husJNUbcJEXSbZT8DdaFFDCl0CFoYCA9eUW+GQpY
	 rw12tGXuWCuszKSI7cGiIlBBlIndSO7KXQ//6jbLqH0EyTL+Ga01t0j1sCdA5JcQkOecd
	 OcIdzSqhVCKBQP6t7WDRyTK7vh7zuFwij7U6nIGErYVazj2O8fhEXNvIyaEebJ6qKu+Zv
	 C21cSBbeYLTgYeQ4FYksgatpep+8LuI75PXhZ3ExqGxUsYaZpC7GwU1wX7pfXf7wCqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1EnXWefQP2L1BDBeJcnADfhv8Ogjg8SEjsM4ao+Z/lA=;
	b=dIcKL9b11pq6P+Mp94nPdj0DUey44MvW4XensJ3/RODinrETPohj3Lmw5kfg6w/bjrYz
	 PaCh7Ivch5tsdNqrIVRf0Li1ahyaPIO1PCV+Epi0e2cbZvgvYWBa1ue+sEyVj0LxnW/Vu
	 xcAHumQjX6XKUh3nBobLFT+KWjqfV0C4rVMwgOYw2PbTvm7WN3Ia8SZn/WCd9x428oFzg
	 GbB9X1ilFNDWD/21iYt5dFcK+uZX489iQp7c9P5AOZspwnl3mGFnHMUj2hmT2LfL0ioTO
	 SdvLiaigqENg/ISsynrvS0GAASYiz2dC5jlzlupANR3yqowc+BUXsxLFfAuzL3PR9NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ma1lI93a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B50B606A6A1;
	Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ma1lI93a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851149;
	b=SY4GqHnD4S0xvQbj7Ex8qGSz6ULJSgs62P+qHJqWKMS9KImFD/SADkej1I/jyw4KdEDo
	 +noqpwBVErZg+c2nH8+aASvCushjFEViERoJE5FUXy8YRrt9xoER8+RUR3o1DqPxy5mqi
	 hLhxVKxnpJKXBfwTK+wniKsg/oZwrJ2W14qPZ2yIRh2Y5McPaCsh6VgSfChfElTYD3dHQ
	 RT5zGtPq2x5cAJcilVayU24awKWZOJX2C619gt7Y0EJdhMVumPk2tXLPfZmlXl5YCb1BJ
	 PS08hGASxVHEppX1rxkHdzCJ1BzNEVZ+an2zclDqKza01lMzu6uh5XXK1Tllk3ikuPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1EnXWefQP2L1BDBeJcnADfhv8Ogjg8SEjsM4ao+Z/lA=;
	b=LVdjZP9JskGC1Zl8NFN2aYPd+HSB5BVDO3yh8zg4Cucf+yNl48gzNcYAeNFQFDJNfuCs
	 3OwLIlJFjtdPPnKK5rl52+lFUw1Bu1gFxh+t3I1RksG2Ut+eH3dpIqATzKcKoqVJy2FLQ
	 dsMUS5qYZWe1jqA3VKB99lwiV/sFkZn496vdZKGueUYzV+95ZAD3PSjr1BqYIvThI89R/
	 AocYolJHtJR2f4kb1mDU6VNjFb1GLOUqsmB6baCVWX5w7+uV9WWiTNChVg+lZUmCos3mq
	 ZEumJzCJS9Df3awE7+JO7iJQMboX2uTIXix3trLIsy5rpKfyaIRVYgwIglP+7p4aJNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A24B1F000E7;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851149;
	bh=1EnXWefQP2L1BDBeJcnADfhv8Ogjg8SEjsM4ao+Z/lA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ma1lI93aqRyiglWfPWyn4PtiUxUpJ5ZkrStcqq5Y5sY8Q4LXjPVooQhGDORElU6vj
	 0Quiq02TMme1k8dE9tok78wgnbvJF7erb/ut2FlVkTKo+n8/L5EED/B5Cy8ISCmCj0
	 FX1ran+6Kb73/nVintCmJ1Dj5BIOu8bwy1Ng5dtJ12LUYmox7B3TB9BL1JxGN/ipf6
	 Re2qY16Gh3lG//gL8Pu/IWGJ2TVwxCXYwSUu+uwzDQUMyW9V/4MkSbsF37iTCWkUJd
	 Ftq7HyOguDs7XV/liUlz7DndYJsS3lnFbzwZ96lcAwVhAjkK9J9QGmAn9IYOgJ1R7X
	 eHR5mv8dJmhoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB92A561E2;
	Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 12:05:39 +0100
Subject: [PATCH v2 3/6] ceph: handle replies that come before the session
 open after it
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
Message-Id: <20261221-ceph-session-reset-fixes-v2-3-1e25b17ed818@clyso.com>
References: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
In-Reply-To: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=16550;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=SjtpJt/jz7uBnHckn8fnb0egW8k7LHuR3GDwWT7BY6c=;
 b=4ILAkiA/Uj++kTyPp0JNULJgcLQ8Lugg+1p6SGluLkFeCe0FNTg01MqDLhEJc+n2/Dij0Caz8
 fotCsJQh1QIDD1amKxg4cVI8/Z+YzlX1tTWCuQrY4miB8laxXmkzbgG
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When the client opens a new session with an MDS that still has its
old one (e.g. after a manual session reset), the MDS can keep that old
session and send the replies to requests of the old connection on the
new one, before it answers the session open.  The requests were kicked
to the new session and wait on its s_waiting list, so handle_reply()
matches them; but s_features is only set from CEPH_SESSION_OPEN, so it
decodes the new-format reply as a legacy one and fails:

  ceph: problem parsing mds trace -5
  ceph: mds parse_reply err -5
  ceph: got corrupt reply mds0(tid:67693)
  ...
  handle_session: mds0 open 00000000b2d1d9a3 state opening seq 68

The open came 28ms after the bad replies, with the old session's seq.
The request then completes with -EIO although the MDS did it, and a
safe reply also unregisters it while it is still on s_waiting.

Such a reply should not just be dropped either: the request would be
sent again after the open, and although the previous commit makes that
a retry, which the MDS answers from its completed requests, it is
better to take the reply the MDS already sent.

No request is sent on a session before its first open, so a reply or
forward that comes before it is always for an earlier attempt.  Keep
those whose request waits on this session (at most one unsafe reply,
one safe reply and one forward per request), and handle them in order
when the open arrives: after s_features is set, but before the session
state becomes OPEN, so that no other thread sends such a request again
meanwhile, and before the waiting requests are woken.  handle_reply()
and handle_forward() take the request off the wait list, under the
same mdsc->mutex section that unregisters, completes or resends it:
a request that got a reply is not sent again, and one that is
unregistered or resent is not left on s_waiting, where the next
__wake_requests() would find it freed or linked twice.
handle_forward() now ignores a forward for a request that has moved to
another session since, as handle_reply() does for replies.
The kept replies may issue caps on the session, so its cap ttl is set
before they are handled, as the open sets it, rather than leave those
caps stale, with no wakeup for a task waiting for them, until then.

The handling of the kept messages widens the window in which the session
can be torn down before the OPEN takes s_mutex, where the OPEN leaves a
session that was torn down CLOSED (see
"ceph: don't add caps to a session that has been torn down").

A cap, snap, lease or quota message that comes after a kept message
is kept behind it, so that, e.g., a revoke is not handled before the
reply that issued the cap.  Each kept message is handled only if the
session is still registered, as mds_dispatch() checks for every
message.

If the connection is reset before the open, the kept messages are
dropped once the old connection is closed: the reconnect may reach a
new MDS instance, whose features they may not match.  The requests are
then sent again as retries.  They are dropped too when the open is
rejected, since a rejected session stays registered.

Whether the session has opened is recorded in s_opened rather than read
from s_state: a session that never opened can also be RECONNECTING,
CLOSING or REJECTED, and a CLOSING session that is reopened goes back to
OPENING with its features known and requests in flight.  If the session
goes away without opening, the kept messages are dropped and the
requests are kicked to the next session as before.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 219 ++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ceph/mds_client.h |   8 ++
 2 files changed, 223 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b80e5dbc4e5c..dd2f25e2f2ec 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -66,6 +66,9 @@ struct ceph_reconnect_state {
 
 static void __wake_requests(struct ceph_mds_client *mdsc,
 			    struct list_head *head);
+static void __drop_early_msgs(struct ceph_mds_session *s);
+static void dispatch_session_msg(struct ceph_mds_session *s,
+				 struct ceph_msg *msg);
 static void ceph_cap_release_work(struct work_struct *work);
 static void ceph_cap_reclaim_work(struct work_struct *work);
 static void ceph_mdsc_reset_workfn(struct work_struct *work);
@@ -1141,6 +1144,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
+	INIT_LIST_HEAD(&s->s_early_msgs);
 	xa_init(&s->s_delegated_inos);
 	atomic_set(&s->s_num_deleg_inos, 0);
 	INIT_LIST_HEAD(&s->s_cap_releases);
@@ -1172,6 +1176,8 @@ static void __unregister_session(struct ceph_mds_client *mdsc,
 	doutc(mdsc->fsc->client, "mds%d %p\n", s->s_mds, s);
 	BUG_ON(mdsc->sessions[s->s_mds] != s);
 	mdsc->sessions[s->s_mds] = NULL;
+	/* never opened: its requests are kicked to the next session */
+	__drop_early_msgs(s);
 	ceph_con_close(&s->s_con);
 	ceph_put_mds_session(s);
 	atomic_dec(&mdsc->num_sessions);
@@ -4210,6 +4216,14 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		mutex_unlock(&mdsc->mutex);
 		goto out;
 	}
+	/*
+	 * A reply kept from before the session open (see
+	 * handle_early_msgs()) is for a request that still waits on
+	 * s_waiting.  The MDS has it: don't send it again when the
+	 * session opens, and don't leave it on the list when it is
+	 * unregistered below.
+	 */
+	list_del_init(&req->r_wait);
 
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
@@ -4428,6 +4442,7 @@ static void handle_forward(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *end = p + msg->front.iov_len;
 	bool aborted = false;
+	bool was_waiting;
 
 	ceph_decode_need(&p, end, 2*sizeof(u32), bad);
 	next_mds = ceph_decode_32(&p);
@@ -4440,6 +4455,26 @@ static void handle_forward(struct ceph_mds_client *mdsc,
 		doutc(cl, "forward tid %llu to mds%d - req dne\n", tid, next_mds);
 		return;  /* dup reply? */
 	}
+	if (req->r_session != session) {
+		/*
+		 * For an attempt the request has left behind.  Log the new
+		 * session under mdsc->mutex: our reference to the request
+		 * does not pin req->r_session against another reset.
+		 */
+		doutc(cl, "forward tid %llu on mds%d, now on mds%d\n", tid,
+		      session->s_mds,
+		      req->r_session ? req->r_session->s_mds : -1);
+		mutex_unlock(&mdsc->mutex);
+		ceph_mdsc_put_request(req);
+		return;
+	}
+	/*
+	 * Likewise for a forward kept from before the session open: the
+	 * request is resent, or ends, below; it must not stay on
+	 * s_waiting.
+	 */
+	was_waiting = !list_empty(&req->r_wait);
+	list_del_init(&req->r_wait);
 
 	if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		doutc(cl, "forward tid %llu aborted, unregistering\n", tid);
@@ -4457,6 +4492,12 @@ static void handle_forward(struct ceph_mds_client *mdsc,
 		req->r_err = -EMULTIHOP;
 		set_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags);
 		mutex_unlock(&req->r_fill_mutex);
+		/*
+		 * A waiting request is not resent, whose __do_request()
+		 * would unregister it, and no reply will come for it.
+		 */
+		if (was_waiting)
+			__unregister_request(mdsc, req);
 		aborted = true;
 		pr_warn_ratelimited_client(cl, "forward tid %llu seq overflow\n",
 					   tid);
@@ -4512,6 +4553,144 @@ static int __decode_session_metadata(void **p, void *end,
 	return -1;
 }
 
+static bool early_msg_is_safe(struct ceph_msg *msg)
+{
+	struct ceph_mds_reply_head *head = msg->front.iov_base;
+
+	return le16_to_cpu(msg->hdr.type) == CEPH_MSG_CLIENT_REPLY &&
+	       msg->front.iov_len >= sizeof(*head) && head->safe;
+}
+
+/*
+ * A reply or forward that comes on a session before its first
+ * CEPH_SESSION_OPEN can only be for an attempt sent on an earlier
+ * session with this MDS: no request is sent on a session that has not
+ * opened.  The MDS may have kept that earlier session (e.g. after a
+ * manual session reset) and send the replies to it on the new
+ * connection before it answers the open.  They cannot be decoded yet,
+ * since s_features is only known from the open; and rather than drop
+ * them, and send the request again as a retry for the MDS to answer
+ * from its completed requests, take the reply that the MDS has sent.
+ * Keep the ones for requests that wait on this session, and handle
+ * them right after the open.
+ *
+ * Returns true if the message was kept or dropped, false if it is to be
+ * handled now.  A cap, snap, lease or quota message that comes after a
+ * kept one is kept too, behind it, so that it is not handled before the
+ * reply that it may refer to (e.g. a revoke of a cap that the reply
+ * issues).
+ *
+ * Called with mdsc->mutex held.
+ */
+static bool __hold_early_msg(struct ceph_mds_session *s, struct ceph_msg *msg)
+{
+	struct ceph_mds_client *mdsc = s->s_mdsc;
+	int type = le16_to_cpu(msg->hdr.type);
+	u64 tid = le64_to_cpu(msg->hdr.tid);
+	struct ceph_mds_request *req;
+	struct ceph_msg *old;
+	bool hold;
+
+	switch (type) {
+	case CEPH_MSG_CLIENT_REPLY:
+	case CEPH_MSG_CLIENT_REQUEST_FORWARD:
+		break;
+	case CEPH_MSG_CLIENT_CAPS:
+	case CEPH_MSG_CLIENT_SNAP:
+	case CEPH_MSG_CLIENT_LEASE:
+	case CEPH_MSG_CLIENT_QUOTA:
+		if (list_empty(&s->s_early_msgs))
+			return false;
+		doutc(mdsc->fsc->client,
+		      "mds%d holding %s behind a reply before session open\n",
+		      s->s_mds, ceph_msg_type_name(type));
+		list_add_tail(&ceph_msg_get(msg)->list_head, &s->s_early_msgs);
+		return true;
+	default:
+		return false;
+	}
+
+	req = lookup_get_request(mdsc, tid);
+	hold = req && req->r_session == s;
+	if (req)
+		ceph_mdsc_put_request(req);
+	/* at most one unsafe reply, one safe reply and one forward per tid */
+	list_for_each_entry(old, &s->s_early_msgs, list_head) {
+		if (hold && le64_to_cpu(old->hdr.tid) == tid &&
+		    old->hdr.type == msg->hdr.type &&
+		    early_msg_is_safe(old) == early_msg_is_safe(msg)) {
+			hold = false;
+			break;
+		}
+	}
+	doutc(mdsc->fsc->client, "mds%d %s %s tid %llu before session open\n",
+	      s->s_mds, hold ? "holding" : "dropping",
+	      ceph_msg_type_name(le16_to_cpu(msg->hdr.type)), tid);
+	if (hold)
+		list_add_tail(&ceph_msg_get(msg)->list_head, &s->s_early_msgs);
+	return true;
+}
+
+/*
+ * Drop what __hold_early_msg() kept, when the session goes away, or its
+ * connection is reset, before it opened.  The requests they were for
+ * are sent again, as retries, which the MDS answers from its completed
+ * requests if it has done them.
+ *
+ * Called with mdsc->mutex held.
+ */
+static void __drop_early_msgs(struct ceph_mds_session *s)
+{
+	struct ceph_msg *msg, *tmp;
+
+	list_for_each_entry_safe(msg, tmp, &s->s_early_msgs, list_head) {
+		list_del_init(&msg->list_head);
+		ceph_msg_put(msg);
+	}
+}
+
+/*
+ * Handle what __hold_early_msg() kept, in the order it came.  Called
+ * from the dispatch of the open, before the session is seen as open,
+ * so no later message of this connection is handled before them, and
+ * a request they are for is not sent again meanwhile: until the state
+ * changes, __do_request() puts it back on s_waiting.
+ */
+static void handle_early_msgs(struct ceph_mds_session *session)
+{
+	struct ceph_mds_client *mdsc = session->s_mdsc;
+	struct ceph_msg *msg, *tmp;
+	LIST_HEAD(msgs);
+
+	mutex_lock(&mdsc->mutex);
+	list_splice_init(&session->s_early_msgs, &msgs);
+	mutex_unlock(&mdsc->mutex);
+	if (list_empty(&msgs))
+		return;
+
+	/*
+	 * The replies may issue caps on this session: make them valid
+	 * now, as the open does below, rather than leave them stale until
+	 * then, with no wakeup for a task that waits for them meanwhile.
+	 */
+	mutex_lock(&session->s_mutex);
+	renewed_caps(mdsc, session, 0);
+	mutex_unlock(&session->s_mutex);
+
+	list_for_each_entry_safe(msg, tmp, &msgs, list_head) {
+		bool registered;
+
+		list_del_init(&msg->list_head);
+		/* as mds_dispatch() does for each message */
+		mutex_lock(&mdsc->mutex);
+		registered = __verify_registered_session(mdsc, session) >= 0;
+		mutex_unlock(&mdsc->mutex);
+		if (registered)
+			dispatch_session_msg(session, msg);
+		ceph_msg_put(msg);
+	}
+}
+
 /*
  * handle a mds session control message
  */
@@ -4675,6 +4854,7 @@ static void handle_session(struct ceph_mds_session *session,
 		mdsc->s_cap_auths = cap_auths;
 
 		session->s_features = features;
+		session->s_opened = true;
 		if (test_bit(CEPHFS_FEATURE_METRIC_COLLECT,
 			     &session->s_features))
 			ceph_metric_bind_session(mdsc, session);
@@ -4683,10 +4863,20 @@ static void handle_session(struct ceph_mds_session *session,
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
+	/* stays registered: don't keep them until it goes away */
+	if (op == CEPH_SESSION_REJECT)
+		__drop_early_msgs(session);
 	/* FIXME: this ttl calculation is generous */
 	session->s_ttl = jiffies + HZ*mdsc->mdsmap->m_session_autoclose;
 	mutex_unlock(&mdsc->mutex);
 
+	/*
+	 * Before the session is seen as open and its waiting requests are
+	 * sent: some of them may be done already.
+	 */
+	if (op == CEPH_SESSION_OPEN)
+		handle_early_msgs(session);
+
 	mutex_lock(&session->s_mutex);
 
 	doutc(cl, "mds%d %s %p state %s seq %llu\n", mds,
@@ -4702,7 +4892,8 @@ static void handle_session(struct ceph_mds_session *session,
 	case CEPH_SESSION_OPEN:
 		/*
 		 * The session may have been torn down since mds_dispatch()
-		 * found it registered: it must stay CLOSED (see
+		 * found it registered, e.g. while the kept messages were
+		 * handled above: it must stay CLOSED (see
 		 * ceph_handle_caps()).
 		 */
 		if (session->s_state == CEPH_MDS_SESSION_CLOSED) {
@@ -5359,6 +5550,13 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		shrink_dcache_parent(mdsc->fsc->sb->s_root);
 
 	ceph_con_close(&session->s_con);
+	/*
+	 * Kept messages are from the old connection, and may not match a
+	 * new MDS instance: drop them once that connection is closed.
+	 */
+	mutex_lock(&mdsc->mutex);
+	__drop_early_msgs(session);
+	mutex_unlock(&mdsc->mutex);
 	ceph_con_open(&session->s_con,
 		      CEPH_ENTITY_TYPE_MDS, mds,
 		      ceph_mdsmap_get_addr(mdsc->mdsmap, mds));
@@ -7312,7 +7510,6 @@ static void mds_dispatch(struct ceph_connection *con, struct ceph_msg *msg)
 	struct ceph_mds_session *s = con->private;
 	struct ceph_mds_client *mdsc = s->s_mdsc;
 	struct ceph_client *cl = mdsc->fsc->client;
-	int type = le16_to_cpu(msg->hdr.type);
 
 	mutex_lock(&mdsc->mutex);
 	if (__verify_registered_session(mdsc, s) < 0) {
@@ -7321,8 +7518,24 @@ static void mds_dispatch(struct ceph_connection *con, struct ceph_msg *msg)
 		mutex_unlock(&mdsc->mutex);
 		goto out;
 	}
+	if (!s->s_opened && __hold_early_msg(s, msg)) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
 	mutex_unlock(&mdsc->mutex);
 
+	dispatch_session_msg(s, msg);
+out:
+	ceph_msg_put(msg);
+}
+
+static void dispatch_session_msg(struct ceph_mds_session *s,
+				 struct ceph_msg *msg)
+{
+	struct ceph_mds_client *mdsc = s->s_mdsc;
+	struct ceph_client *cl = mdsc->fsc->client;
+	int type = le16_to_cpu(msg->hdr.type);
+
 	switch (type) {
 	case CEPH_MSG_MDS_MAP:
 		ceph_mdsc_handle_mdsmap(mdsc, msg);
@@ -7356,8 +7569,6 @@ static void mds_dispatch(struct ceph_connection *con, struct ceph_msg *msg)
 		pr_err_client(cl, "received unknown message type %d %s\n",
 			      type, ceph_msg_type_name(type));
 	}
-out:
-	ceph_msg_put(msg);
 }
 
 /*
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index cea88abd7517..78183427825c 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -299,6 +299,14 @@ struct ceph_mds_session {
 
 	struct list_head  s_waiting;  /* waiting requests */
 	struct list_head  s_unsafe;   /* unsafe requests */
+
+	/*
+	 * Replies and forwards that came before the first
+	 * CEPH_SESSION_OPEN, when s_features was not known yet; handled
+	 * right after the open.  Both under mdsc->mutex.
+	 */
+	struct list_head  s_early_msgs;
+	bool		  s_opened;
 	struct xarray	  s_delegated_inos;
 	atomic_t	  s_num_deleg_inos;
 };

-- 
2.53.0


