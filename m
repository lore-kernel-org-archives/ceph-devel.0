Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950497;
	b=C1XB1lJ8RpRFnAwn3Wj1LEtQ8jhjqdJWXJ6KfKwy3xvZ2iydXs+EPAK3qgUATkLdgmzS
	 cWXAognSyzBZ+EunN3vhURY3Pl5O0I5lH8Dz0xgvRQVFysDcwppyv7hLelsADz6QKLCRJ
	 d3BKo8JeGpq2KooFVg3sEHNMq4K6+K+bkEkb6EbIfNKEGDpcSMdejUgouJGYDO+8Tg1Pl
	 ylozJYpnQbalNTPvkiL8oC991EPqVdtf6IMCdRSOmfUhzVdQIjqVXpg3Qdt/bGuhPMPTJ
	 6v/Fqnln+/g9xV0r64RUeYPlE3c1SGppZV3y9nR6w/LvhI56JSWu2A64NWKV0kgRunw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950497;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZWGfqzLgUDsTbgSBv6t9CZndPO/SurnwC1+6qcPWY+E=;
	b=pVOzlixt6WqJeDLYa18CbdmHSxy40b+fWN3TmzMN0Ij2EUADWd7Aj/Yjir8QACmLLR6/
	 HrS6HP7aXXpvlmj/Iw2hQ7noNL3QgOgIGu90OneK6bzCYvBo6bhW4IHsLVYAPkLmyt4VT
	 S0NHy1U/OUA3gEV+Uge8UUGqsO3dGdvTI+HtTvZh4N+dJPgt7q6ZoLvPFn2zD7wlhZbdz
	 By7ALCWbI3tDuwWYbDGieh6lye1evSSuPMWWJ1yIHcvt+wsk+CcMipcTukxS5Y3Fvw0F4
	 OtlN6IJb+tlSJ5yKR325sA6L2iqbEV0SaRaI7RBw98dGYKY2cAW2H/LFQngyMKjF5ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaTW98VL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285AE606A325;
	Fri, 11 Dec 2026 00:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaTW98VL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950497;
	b=YDhc2MmjkUWDnZJR7FHgt5PvKVaEHy8Z90J2GndExohfNFrIpZTRb81lHvUkOHDjBEiM
	 kdajQweMlxQYVbgHlz6wHmqL0Qc2qlChKee8247p6Er4i2had+v0BLVKM0q/f03jr7t79
	 tnRyvFgVs+sSuBQpg7H645ZNwnWt03LVMimIvR+sZA2awhGduL1rQMUOKDgUcyh0RR+XN
	 W/0J7bWxOozqVwnxJNm0fM2RkXiPTjVdDMumpRHLGWEoAB3p+6tmlYwDeQRtPimzYadrr
	 TKaZVAg+QT0SvqSSur4mqygc6UYmd8uwu+bnnSI1t3bH+rzXc97pzN7E/5cMwahmOfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950497;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZWGfqzLgUDsTbgSBv6t9CZndPO/SurnwC1+6qcPWY+E=;
	b=i9sGZC9VbWINUbYvPM2Muz9kQB7jr9iCCaIHy/z89FVNgSCO/aEbNyPwTnWbK2a0vdbt
	 uxvmlHzacVTD+sK9/8SjmMjVE+ogy+wFezOACue6idRZR5zllThR6A2Kr4qqfuoI4GioM
	 96ukBXKxz+suoAK+IGwl+ZdmYxO5mritehw9pYCweu65OvNt0K1kcP93ePH+CR7keLKkT
	 LYEb3z9Jb6UoZ6gPHkFcpOq/tDdfhqQcve7XD66c+h7Q0FhF4naMj6F4VsWaRPniqY5Lr
	 AW5uCO3t091Tgmn0l4CJWGKFy7DRXF+xdQi2M8ZZ44Fc2DiYEFERe6ctRTu1eNnV3tA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B9CD1F0092B;
	Fri, 11 Dec 2026 00:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950497;
	bh=ZWGfqzLgUDsTbgSBv6t9CZndPO/SurnwC1+6qcPWY+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gaTW98VLF4E3kTloBV5/dtNtzPVr3jce9uBBjXkhlg+j+zWjzKvxbCsXAjOm6BWhJ
	 kyYqG85k3nNEuiS67wXf/Ny5kE/fauzmkUv9A0/27gQjECtOj98gUH9kyBwzR0dJNq
	 ITZaVGUhjQhhZwMGeALW41aPqHpqh//4/nWc/QlwGRDfUvBmmF6+MNz1BIqK2ySFq1
	 o8vIt3zz3LbGlDxh23lGqAkU2Y7hAreuKazgm7DUg2ad2GVseXNFUQH7s9Uslv9wWT
	 1tH79zLuFxkz5jl5kGwpN9Ql6JW5jncPFYg1QVjxGEUqW9PvisVeOsSMHmkL1nM8Uo
	 GYl3nialWx2Gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FF1D523E9;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 01:54:53 +0100
Subject: [PATCH v10 5/6] ceph: publish a request attempt when it is queued
 on the connection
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
Message-Id: <20261211-ceph-mdsc-mutex-optimization-v10-5-ce044bae2619@clyso.com>
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
In-Reply-To: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796950491; l=7002;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=l64rTscGHQBn0tGL5qVU++jWtFcljny8N00Bkhcmt4A=;
 b=h5Fw1l4dxTUy5wZV1zkl+ALyc8QPdzk+LfBk4ymla6Sh4PZy0fNDt4X60FFz60UD1ZbcUFMRF
 4L5aA9tGuR6AMnXWUJHI38tk5eOQG8iedv31A1x19MQIHLJkfuIYlkQ
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The lock interrupt path, the oldest_client_tid stamp and the
SETFILELOCK wait flag use r_session, or the time the message was
built, as a proxy for "the MDS may have seen this attempt".  That only
holds while the message is built and queued in one mdsc->mutex
critical section.

Add __queue_request(), which stamps oldest_client_tid and the
SETFILELOCK wait flag, sets CEPH_MDS_R_QUEUED and queues the message,
all under mdsc->mutex.  Clear the flag wherever an attempt is dropped
(handle_forward(), cleanup_session_requests()), and let the lock
interrupt path test it instead of r_session.

One visible change: a SETFILELOCK that was parked on a session wait
list and never queued is now aborted when its waiter is interrupted,
instead of being sent with an interrupt request after it.  The next
patch builds the message without mdsc->mutex and keeps only this step
under it.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/locks.c      | 11 +++++++---
 fs/ceph/mds_client.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++------
 fs/ceph/mds_client.h |  8 +++++++
 3 files changed, 70 insertions(+), 10 deletions(-)

diff --git a/fs/ceph/locks.c b/fs/ceph/locks.c
index 4ddf38d88f80..c6dc22922a87 100644
--- a/fs/ceph/locks.c
+++ b/fs/ceph/locks.c
@@ -193,10 +193,15 @@ static int ceph_lock_wait_for_completion(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		err = 0;
-	} else if (!req->r_session) {
+	} else if (!test_bit(CEPH_MDS_R_QUEUED, &req->r_req_flags)) {
 		/*
-		 * haven't sent the request, so the MDS can't have granted
-		 * the lock: abort it.
+		 * The current attempt hasn't been queued on the session
+		 * connection, and an earlier one, if any, was dropped by a
+		 * forward or a session teardown, so the MDS isn't waiting
+		 * on it and can't have granted the lock: abort it.  The
+		 * attempt is checked under mdsc->mutex again before it is
+		 * queued, and is not sent.  r_session can't tell: it is
+		 * set as soon as the target MDS is chosen.
 		 *
 		 * ensure we aren't running concurrently with
 		 * ceph_fill_trace or ceph_readdir_prepopulate, which
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d6b6053fef9f..62dca8eeac43 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1949,8 +1949,10 @@ static void cleanup_session_requests(struct ceph_mds_client *mdsc,
 	idx = 0;
 	xa_for_each(&mdsc->request_tree, idx, req) {
 		if (req->r_session &&
-		    req->r_session->s_mds == session->s_mds)
+		    req->r_session->s_mds == session->s_mds) {
 			req->r_attempts = 0;
+			clear_bit(CEPH_MDS_R_QUEUED, &req->r_req_flags);
+		}
 	}
 	mutex_unlock(&mdsc->mutex);
 }
@@ -3651,9 +3653,9 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 	}
 	req->r_request = msg;
 
+	/* oldest_client_tid is written by __queue_request() */
 	lhead = find_legacy_request_head(msg->front.iov_base,
 					 session->s_con.peer_features);
-	lhead->oldest_client_tid = cpu_to_le64(__get_oldest_tid(mdsc));
 	if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags))
 		flags |= CEPH_MDS_FLAG_REPLAY;
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags))
@@ -3673,6 +3675,51 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 	return 0;
 }
 
+/*
+ * Queue the message of the current attempt of @req on @session.  This
+ * is the point at which the attempt is published to the MDS, so the
+ * fields whose value depends on what has been queued before it are
+ * written here, under mdsc->mutex, rather than when the message is
+ * built:
+ *
+ *  - oldest_client_tid: the MDS trims its completed-request records
+ *    below it, and takes 0 as "trim them all".  The value must cover
+ *    every request queued on the connection before this one.
+ *  - the wait flag of a SETFILELOCK: ceph_lock_wait_for_completion()
+ *    clears r_args.filelock_change.wait under mdsc->mutex when the
+ *    waiter is interrupted, and decides whether to send a separate
+ *    interrupt request from CEPH_MDS_R_QUEUED.
+ *
+ * The replay of an unsafe request keeps its original message.
+ */
+static void __queue_request(struct ceph_mds_client *mdsc,
+			    struct ceph_mds_session *session,
+			    struct ceph_mds_request *req)
+{
+	struct ceph_msg *msg = req->r_request;
+
+	lockdep_assert_held(&mdsc->mutex);
+
+	if (!test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+		struct ceph_mds_request_head_legacy *lhead;
+
+		lhead = find_legacy_request_head(msg->front.iov_base,
+						 session->s_con.peer_features);
+		lhead->oldest_client_tid =
+			cpu_to_le64(__get_oldest_tid(mdsc));
+		if (req->r_op == CEPH_MDS_OP_SETFILELOCK)
+			lhead->args.filelock_change.wait =
+				req->r_args.filelock_change.wait;
+	}
+
+	set_bit(CEPH_MDS_R_QUEUED, &req->r_req_flags);
+	ceph_msg_get(msg);
+	ceph_con_send(&session->s_con, msg);
+}
+
+/*
+ * called under mdsc->mutex
+ */
 static int __send_request(struct ceph_mds_session *session,
 			  struct ceph_mds_request *req,
 			  bool drop_cap_releases)
@@ -3682,10 +3729,8 @@ static int __send_request(struct ceph_mds_session *session,
 	trace_ceph_mdsc_send_request(session, req);
 
 	err = __prepare_send_request(session, req, drop_cap_releases);
-	if (!err) {
-		ceph_msg_get(req->r_request);
-		ceph_con_send(&session->s_con, req->r_request);
-	}
+	if (!err)
+		__queue_request(session->s_mdsc, session, req);
 
 	return err;
 }
@@ -3806,8 +3851,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 				trace_ceph_mdsc_suspend_request(mdsc, session, req,
 								ceph_mdsc_suspend_reason_rejected);
 				list_add(&req->r_wait, &mdsc->waiting_for_map);
-			} else
+			} else {
 				err = -EACCES;
+			}
 			goto out_session;
 		}
 
@@ -4451,6 +4497,7 @@ static void handle_forward(struct ceph_mds_client *mdsc,
 		BUG_ON(req->r_err);
 		BUG_ON(test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags));
 		req->r_attempts = 0;
+		clear_bit(CEPH_MDS_R_QUEUED, &req->r_req_flags);
 		req->r_num_fwd = fwd_seq;
 		req->r_resend_mds = next_mds;
 		put_request_session(req);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 85091a4a78df..ee7c9bb10977 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -367,6 +367,14 @@ struct ceph_mds_request {
  * submitter still owns whatever r_callback would have released.
  */
 #define CEPH_MDS_R_SUBMITTED		(11)
+/*
+ * The current attempt has been queued on the session connection with
+ * ceph_con_send(), so the MDS may act on it.  Set by __queue_request()
+ * under mdsc->mutex, cleared under mdsc->mutex when the attempt is
+ * dropped (forward, session teardown).  r_session only names the
+ * route: it is set before the message is built.
+ */
+#define CEPH_MDS_R_QUEUED		(12)
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;

-- 
2.53.0


