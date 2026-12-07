Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684585;
	b=B9nzVruTGCMPIXrUFSa3PFaihBTxIou58jgP3NJBC6KlFkGR7Eee33HrAo9oCZMKontg
	 XkN70ZEys4Mk0U6TF3M4J4mdg0NndFrb8Tj+UKbsW55XplcRJRgnHyhutnsVWf8mZEMY7
	 uB6LmiPk2ORFLvI8UC5Q9x8VdUI1lt55ySR02OxbJ8Af9NINGx3WK4klyXTA4ymYmg+2i
	 L43Fddpu9tV3Q79VvUaCfXzMP9abx4kbNylxndQuwIysHlpcuq0UGNXHeb0nOK2WaVgBE
	 2W/iJ686Gj01cuzfacrSN++0B5JJgSRHsv9ybGOs3590XkUZAXZ6KR9fQWFTCQcw8xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684585;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sEXnwwG5gGATHKrurN43Bp4an9HMXmIxOCkGCwoeFSE=;
	b=IjNgRIbTm6ePmg4NnTZYVdiXXADpIwW72b7jLHLM2juSKr22hxTTkong1/5RE1W7sVp4
	 39WS6tKZ16hb5eS2+NtsXI6bnzmrrjyEZyG8F2pL7Y6HZnPYbdXhX7lLBou5Np7Tiqau+
	 Yv3OHwMpCql4qDn7WjUI4+YjD/Z6spk610WOOgYUzzZlQzSlggACUnv4zucflg35IctR2
	 RD7doOLoaTGxUahxM27Zs0cWr2DoV6Yd2KdZoHbU3Mo3uxRlTo2iMUU/z1HUDltVH9p36
	 XbBG5KHIUP/F3KUAJrptkdUzSe45TsXGTGJv9vgQFGPCH0MX7m9oPq5VTUq+cYjyKdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQQ90heu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90ABF606A68D;
	Mon,  7 Dec 2026 23:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQQ90heu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684585;
	b=z9UECmq3alfv/+mHY8bT6aSCzxLPuGB3e0F5q2nHWExdBCDrtBI1vcWJBhdGN3qQIhAx
	 fvroIlibhUuMtJnSR7zTr/89endbO/RV8nssyS8JuO7tXhOaSoYAtV4/upn2G4R0g0I86
	 qJ2pfmpeSmzR8yy4hPQCv1TAawPqbV13m9CbKnqdqw6Wzixn5rZgZySgWhkn7wjjvVCTg
	 oxthBW4Hr6hQJd6QU1kB1LGz66gLxZ6huNd1JGsgO/xG83fcVLqQwfTZyTqWj8jhmSDUV
	 A+5y1cxuaNOeqY0CvO72iP30yj1So+Gsz7MsjdETWGosTZZTwmv2qJW4/YpfOtXY8gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sEXnwwG5gGATHKrurN43Bp4an9HMXmIxOCkGCwoeFSE=;
	b=p62skA3vF8sX7s1KS5mzXKaXHR7qjqLd2bUdU+eOtopQULo99nzKtdqzlyvlt0H+he+S
	 aB+r3Db3M6gyKgqo8vtekfW7vizxj5KtQte1J00bqAivR3xdIHBerdCO+alpK7DdX8/H2
	 Tttyu1q+qL1D14P6IcfrS8bWQDQxCQQS+SB/wTZzd0qvko8TPpCnVe/gf0jWWm9GJT9M3
	 K5ZkOsJot6eRKSO1pghTvDBV4bi61kJTO2aPXAiDKcWDf8BcvGjgeDQtUXFvgyMbgzOHH
	 xapVPgkVpAgBiWFzvtJs/0wTIYLMs0U3fzskRm7A+3QI9jqOdTYx5aC7HGrfYCE/KSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74F141F00A07;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684585;
	bh=sEXnwwG5gGATHKrurN43Bp4an9HMXmIxOCkGCwoeFSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PQQ90heuvVy5l/hKhFU9QaM6/q/MKs0Ue3u4hRj59PurvffBkon1RcRkTPjIzXEnI
	 giXl2Aumw/ThfZL40eZGb1vQZXvm8JDe4+yas6d6NiyPXMcdPkrkyHWe8oyA6Uji0p
	 91fuueygObumhAY2mf9FGDTdwX6TeXYwyzcKUYsTAZi8EMVOkoimnnB8BVd8gtrhg0
	 BPf8Hk+ZP3MyDsCcoN+n2dLEvR7YdWxzOh6wYTD8icnriIFmx8pebrpvlPEkZcxZ8E
	 52+cHrEv84xKTSrT5B+8YQotUN5jECAt8QQuLbHybJrcFMVxVHQ2X5F47ZKIbB+XIc
	 BSzRmiHuwu0WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE9F350F8F;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:55 +0000
Subject: [PATCH 5/8] libceph: don't receive a reply that was revoked as it
 was handed over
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=5199;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=QFRGVva3nV0Jl14ooRG9dj0vgP9PAqNzCc01VyUTCtQ=;
 b=gYw0fLvGmEb/98cBUC+NzlxPZnmUriVCe384nmveibb+Gj3u/kzJshAonzzuiuIV++TmFcuq2
 CDD8r3wI+9GDDFxdlSpvxJpFjTtnoNCs6COufk0zDes66g23k3leAGy
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

ceph_con_in_msg_alloc() drops the connection's mutex while the alloc_msg
op picks the message to receive into: for an OSD reply, get_reply()
hands over the request's reply message.  A request that finishes in
between, cancelled by a killed reader's task or completed from the
osdmap or timeout work, has its reply revoked with
ceph_msg_revoke_incoming(), which finds that the message isn't the
connection's in_msg yet and does nothing.  The connection then takes it
up and receives the reply into the buffers of a request that has
finished: for an O_DIRECT read, a bio_vec array that has been freed and
user pages that are no longer pinned; for a sync read, a page vector
that has been freed.

Let get_reply() hand the reply over with ceph_msg_hand_over(), and have
a revoke before the connection takes it up withdraw it.  The connection
then skips the message, as it skips a reply to a request it doesn't
know.  Both run under the connection's mutex, which get_reply() already
takes to revoke the reply's previous receive.  Messages that alloc_msg
ops don't hand over this way are not affected.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 3d14c5d2b6e1 ("ceph: factor out libceph from Ceph file system")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/messenger.h |  7 +++++++
 net/ceph/messenger.c           | 28 ++++++++++++++++++++++++++++
 net/ceph/osd_client.c          |  1 +
 3 files changed, 36 insertions(+)

diff --git a/include/linux/ceph/messenger.h b/include/linux/ceph/messenger.h
index 47abfe624be6..f583a316d966 100644
--- a/include/linux/ceph/messenger.h
+++ b/include/linux/ceph/messenger.h
@@ -258,6 +258,10 @@ struct ceph_msg_data_cursor {
 	};
 };
 
+/* ceph_msg::handover */
+#define CEPH_MSG_HANDED_OVER	1
+#define CEPH_MSG_WITHDRAWN	2
+
 /*
  * a single message.  it contains a header (src, dest, message type, etc.),
  * footer (crc values, mainly), a "front" message body, and possibly a
@@ -284,6 +288,7 @@ struct ceph_msg {
 	struct kref kref;
 	bool more_to_follow;
 	bool needs_out_seq;
+	u8 handover;			/* see ceph_msg_hand_over() */
 	u64 sparse_read_total;
 	int front_alloc_len;
 
@@ -617,6 +622,8 @@ extern void ceph_con_send(struct ceph_connection *con, struct ceph_msg *msg);
 
 extern void ceph_msg_revoke(struct ceph_msg *msg);
 extern void ceph_msg_revoke_incoming(struct ceph_msg *msg);
+extern void ceph_msg_hand_over(struct ceph_msg *msg,
+			       struct ceph_connection *con);
 
 extern void ceph_con_keepalive(struct ceph_connection *con);
 extern bool ceph_con_keepalive_expired(struct ceph_connection *con,
diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
index 099cd82339fe..27300da8ed19 100644
--- a/net/ceph/messenger.c
+++ b/net/ceph/messenger.c
@@ -1906,6 +1906,9 @@ void ceph_msg_revoke_incoming(struct ceph_msg *msg)
 			ceph_con_v1_revoke_incoming(con);
 		ceph_msg_put(con->in_msg);
 		con->in_msg = NULL;
+	} else if (msg->handover == CEPH_MSG_HANDED_OVER) {
+		dout("%s con %p msg %p withdrawn\n", __func__, con, msg);
+		msg->handover = CEPH_MSG_WITHDRAWN;
 	} else {
 		dout("%s con %p msg %p not current, in_msg %p\n", __func__,
 		     con, msg, con->in_msg);
@@ -1913,6 +1916,19 @@ void ceph_msg_revoke_incoming(struct ceph_msg *msg)
 	mutex_unlock(&con->mutex);
 }
 
+/*
+ * For an alloc_msg op: @con is to receive into @msg.  The connection takes
+ * @msg up once it has its mutex back; ceph_msg_revoke_incoming() before
+ * that withdraws it, and the connection skips the message instead.
+ */
+void ceph_msg_hand_over(struct ceph_msg *msg, struct ceph_connection *con)
+{
+	mutex_lock(&con->mutex);
+	msg_con_set(msg, con);
+	msg->handover = CEPH_MSG_HANDED_OVER;
+	mutex_unlock(&con->mutex);
+}
+
 /*
  * Queue a keepalive byte to ensure the tcp connection is alive.
  */
@@ -2145,6 +2161,7 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
 			  struct ceph_msg_header *hdr, int *skip)
 {
 	int middle_len = le32_to_cpu(hdr->middle_len);
+	bool withdrawn = false;
 	struct ceph_msg *msg;
 	int ret = 0;
 
@@ -2154,11 +2171,22 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
 	mutex_unlock(&con->mutex);
 	msg = con->ops->alloc_msg(con, hdr, skip);
 	mutex_lock(&con->mutex);
+	if (msg) {
+		withdrawn = msg->handover == CEPH_MSG_WITHDRAWN;
+		msg->handover = 0;
+	}
 	if (con->state != CEPH_CON_S_OPEN) {
 		if (msg)
 			ceph_msg_put(msg);
 		return -EAGAIN;
 	}
+	if (withdrawn) {
+		dout("%s con %p msg %p withdrawn, skipping\n", __func__, con,
+		     msg);
+		ceph_msg_put(msg);
+		msg = NULL;
+		*skip = 1;
+	}
 	if (msg) {
 		BUG_ON(*skip);
 		msg_con_set(msg, con);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 22a793a4bdc8..1974f5b99cef 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -5542,6 +5542,7 @@ static struct ceph_msg *get_reply(struct ceph_connection *con,
 
 	m = ceph_msg_get(req->r_reply);
 	m->sparse_read_total = srlen;
+	ceph_msg_hand_over(m, con);
 
 	dout("get_reply tid %lld %p\n", tid, m);
 

-- 
Git-155)


