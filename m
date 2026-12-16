Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410238;
	b=CtD1ZJRvD+yFG+Pr4w0fTrNJ2CZcWggq2zQn45ywJej138QqZwsh3PihA7iXKIr893cQ
	 Rcw1RHnGuPTjlfV0nW5LWGgCsPc37ceRZ99HqsCmO9+++HlsAMXvTq5KmAyqYgaFHCmQy
	 /xIXml8Vu6Sow7QcKTxw/1DZf76+vMDoR95op/AwisrV+iDBiotrUIMS0ifye0yGdUqOz
	 palHWN2WGbCVNOP1lanYm6syWjDHA4IAyL6SMvLDsUliNiz24Nt+07rz+95lqQC19fOp+
	 hoFAhP+d5dIei1GhTT/QXH4ihru1A9p3P4jsFeaeozBBDYnH5oNXqR53kNkRYl7DMIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410238;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6I0OWj5yKlEo7Povvis4a4+2+LWUwwfEkhNqWSVckMw=;
	b=32DJkQDcp2/7UacPsKpPAY+LbBa8OqM9vmvYXWAC6jo6FkFhTw5wAdZLFVAf3IbTdKJb
	 WZRXgRIQSXs3If1UDL9Z8ZPzUL5ocoFv5jUSaXN+mrR7w+HdwTlpr5UIlTgfsZrceRAne
	 Pb4+ZeVLvpmC3SRzepPJ+/w2kIG0Wt1P4KUaVsdMV4d096FdSkLHoIuLw+R7n3xPnGmud
	 CNHXY/4OhvuDP9EEcwbdpy1GaWBg/BLuBcEvx8jGuNXjO6YhC65BAxs70rT0KNs8NaTT+
	 kjjT0a2Bt8T1Q0/V/XVUNdO5u4I1emQmteIwief/eao4VNu0jAvT9yfKd7bOWbjxdKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UK7C0ZTC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FC9606A321;
	Wed, 16 Dec 2026 08:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UK7C0ZTC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797410238;
	b=VhhsS8Q1AJwVQnCI6ubLA0yv4rg+NVAUDTxeUA1sJaZFg5I8bQOrjzhKe6yNEpgymCjy
	 OP3J6KgrSm6oxnJW53CsTg98oF+it1rhLPEaKYVsKVRspPOR79DdHNlAcQTEyhqpjf8jA
	 ycd0QZhlGNsUanT2+ewq73BMCchKmdWeTPp7fzCZp1Lhhd4Rqqdlz3MEyXP5IEomlRH1W
	 +jniBQIZOhhahIHpqDagJ7uwlgZfCxZX9G1BgF7BVxTQx901BPlobU9Ct0g34zCuIPWq9
	 IpeIzvWN2dbyViEqwgfeqmcBDs91IuXszn+USdunNT2RPgEeOWLcw5hxAk3ohbARmVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410238;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6I0OWj5yKlEo7Povvis4a4+2+LWUwwfEkhNqWSVckMw=;
	b=gO8sobhN6IhkRi0gI3wBoOKMNiydhaZa2e1p4yn0Z61inzDPPFsGrw74+B5e0Fm/UJ19
	 e8WdNK68JZo+V7ikhzhHo3H7UqYE9CQcXwk/uhUCyMmsN+OIIE7PYq8DVW+ZawfsQdyUj
	 c7l969Gef7Kd00c6kaSnE6VL+WKx5WtKrWW2KzAYlt1FNhrolu7nZtgYXqFvxNskaMwNq
	 68EurPJURrUEdrjf+t44jb9KQbW7XC0U+MuWm2Edo/ktUgMjBBHLvd02tHSV/1ykbapob
	 cYzw5mo4GU9/TabLyo8VXm0bMZ8oMh4T5SJ4BQJeXgj268VcXlq8lB52jMoOySweEpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C28921F01562;
	Wed, 16 Dec 2026 08:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410238;
	bh=6I0OWj5yKlEo7Povvis4a4+2+LWUwwfEkhNqWSVckMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UK7C0ZTCMjRlbqTOugqstMejGTWB2Yp46b++iORs6c+jyWppAVqyMY3NVV4Mbc69d
	 mwoWYw5g8ZFJXuyhr21gUIZBYYd2koJQxb8sfx+3zRZZczIknqEttrr/Zvg6qOOlXz
	 Chh3bNfJ4IZuzSSQU3NmE2RalIbCPpEZl+B45xP/t4Y21oNHRl6bktaL4L2arGnn6U
	 1CTnTam+Dp8neUHvdTkj3nprLMSzTqO3VDSqw1bHzzNq3U1/5ulbHSd0SQJSwBzvgv
	 b+IrvBlDZo7nVjs2KBPmKvANqrq+uf3NlELRswNMB4rsnJo7CpuvmBNefxsyEgRLXK
	 rDrRSmmG24bLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D99D5458C;
	Wed, 16 Dec 2026 08:37:17 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 16 Dec 2026 09:36:51 +0100
Subject: [PATCH v3 1/4] libceph: let a dispatcher tell whether its
 connection was closed since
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
Message-Id: <20261216-ceph-mdsmap-dispatch-stall-v3-1-d0769f2d0cb1@clyso.com>
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
In-Reply-To: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410233; l=3923;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=2sUGcdAoXJRdnQ6BYwIZatfyhqOzyuRa7LX1C74Ly90=;
 b=F0hJIfqJrYXNirnLpdFjpxtInq4aLA7/LWuskv9uu8/j7qL2lz5tyU36cITsk9CH5e21Sby/n
 dG/PrEv6eqmCoXXPHmefmflVKohZnPh7t1tsLZmRTF5ulKC8U0kguZF
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The connection worker drops con->mutex before it hands a message to
ops->dispatch(), or a peer reset to ops->peer_reset().  A
ceph_con_close() (and ceph_con_open() to a new address) can run in
that window, and the callback cannot tell that the message it is
handling belongs to the session that close ended.

CephFS needs this once the MDS reconnect is no longer done from the
monitor dispatch: a reply or cap message from the old MDS daemon must
not be applied after the reconnect to the new one was built.

Count the closes in con->gen, under con->mutex, and record the count
in con->dispatch_gen when a message or reset is taken for dispatch.
ceph_con_dispatch_stale() compares the two.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/messenger.h | 19 +++++++++++++++++++
 net/ceph/messenger.c           |  2 ++
 net/ceph/messenger_v1.c        |  1 +
 net/ceph/messenger_v2.c        |  1 +
 4 files changed, 23 insertions(+)

diff --git a/include/linux/ceph/messenger.h b/include/linux/ceph/messenger.h
index 37ac7c21a922..52d96f5a6893 100644
--- a/include/linux/ceph/messenger.h
+++ b/include/linux/ceph/messenger.h
@@ -497,6 +497,15 @@ struct ceph_connection {
 
 	struct mutex mutex;
 
+	/*
+	 * Bumped by ceph_con_close() under #mutex.  #dispatch_gen is the
+	 * value it had when the message (or peer reset) being handed to
+	 * ops->dispatch (->peer_reset) was received: the connection worker
+	 * runs one at a time, so it's stable while that callback runs.
+	 */
+	u32 gen;
+	u32 dispatch_gen;
+
 	/* out queue */
 
 	/**
@@ -615,6 +624,16 @@ extern void ceph_con_open(struct ceph_connection *con,
 			  struct ceph_entity_addr *addr);
 extern bool ceph_con_opened(struct ceph_connection *con);
 extern void ceph_con_close(struct ceph_connection *con);
+
+/*
+ * Called from ops->dispatch or ops->peer_reset: true if the connection
+ * was closed (and perhaps reopened) after the message or reset was
+ * received, i.e. it is from the session that ceph_con_close() ended.
+ */
+static inline bool ceph_con_dispatch_stale(struct ceph_connection *con)
+{
+	return READ_ONCE(con->gen) != con->dispatch_gen;
+}
 extern void ceph_con_send(struct ceph_connection *con, struct ceph_msg *msg);
 
 extern void ceph_msg_revoke(struct ceph_msg *msg);
diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
index 71def09ff362..726bcfe1b137 100644
--- a/net/ceph/messenger.c
+++ b/net/ceph/messenger.c
@@ -611,6 +611,7 @@ void ceph_con_close(struct ceph_connection *con)
 	ceph_con_reset_protocol(con);
 	ceph_con_reset_session(con);
 	cancel_con(con);
+	WRITE_ONCE(con->gen, con->gen + 1);
 	mutex_unlock(&con->mutex);
 }
 EXPORT_SYMBOL(ceph_con_close);
@@ -1460,6 +1461,7 @@ void ceph_con_process_message(struct ceph_connection *con)
 		con->peer_name = msg->hdr.src;
 
 	con->in_seq++;
+	con->dispatch_gen = con->gen;
 	mutex_unlock(&con->mutex);
 
 	dout("===== %p %llu from %s%lld %d=%s len %d+%d+%d (%u %u %u) =====\n",
diff --git a/net/ceph/messenger_v1.c b/net/ceph/messenger_v1.c
index 97834245321f..64f1bd51134f 100644
--- a/net/ceph/messenger_v1.c
+++ b/net/ceph/messenger_v1.c
@@ -886,6 +886,7 @@ static int process_connect(struct ceph_connection *con)
 		prepare_read_connect(con);
 
 		/* Tell ceph about it. */
+		con->dispatch_gen = con->gen;
 		mutex_unlock(&con->mutex);
 		if (con->ops->peer_reset)
 			con->ops->peer_reset(con);
diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index 3e57db6e3e69..a2a6a46ad09f 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -2843,6 +2843,7 @@ static int process_session_reset(struct ceph_connection *con,
 		ceph_pr_addr(&con->peer_addr));
 	ceph_con_reset_session(con);
 
+	con->dispatch_gen = con->gen;
 	mutex_unlock(&con->mutex);
 	if (con->ops->peer_reset)
 		con->ops->peer_reset(con);

-- 
2.53.0


