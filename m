Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816711;
	b=TkK/hqTOUHDUJQtlvLxh6hZHI/tIioZdqvMVg8RfL1LgyEyPXgDlx6c+YtLdbNazA4a4
	 Oj7V5yufJtxBNs9IybR2sE9TMO9uk/8EObUpgexCY0TSbTvFsFBLDtiIeL0dlSfPtX2Aa
	 0D6+FNjkJJXQuAZWRUWRpZJy/PFkGivgj2HnEHHGCM5L1ANfY8t/Gnch8TKs24G1a9wEn
	 XRi7Zrh9K9TwkTbH8byNmEO+eP+oo2JIPxQvWek/UonG1y1Gp4QLyqZq7X3700pXzvKe9
	 Zg44mA2AIbwynAaaorFDh1NWOPxMklr5BbuuGoZb0jh/Ug5Jrs3410Jvtb3O0KiG+Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=69fSzdf9hrfciUffnEGOCVIkpu3ZnihkqwS1UEc3h1c=;
	b=hjGpYCo98LMBp4DNFH263uuLBS8W+oSTWAWGaN/xFQj10rz0HTJ9t/MbfFyea5Oq8qrC
	 CTmF5AffLyWADXf+uacsNfECTJ1xr1K3WswPuUtU8UOxlrkg5kNa4z8PNi4jUctpNtYLh
	 SPmEtH3oz8jyyOzBSV7Kiyk4HdeL5BIasAvmZoSZVxOQmAeV1P96YeOwB5YiRWOT4qNtz
	 IuQvCHDDYsVGvMFrGv0+09xhiFTMsYA/dyYJeTaWt2RYXbYPIRn3sBMn6xFWcrCFsczyH
	 sTHA5aQFhUzkxIF0L0o65bOKMRpXgwoa+NiGQq5tvMPyd7g2ZtT9gkLRcqsDziknbvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KO3cXNeD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40C160A2606;
	Wed,  9 Dec 2026 11:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KO3cXNeD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816711;
	b=DQeKH0jljicpTLrk5YaupWkjiYqqKIgOsEkk+UoltYGnAS7NA5CltsqCjLK1NvE2jkbn
	 JQHsu7dDL08K4mRCj3mIFnuRreSybBW+Ioby+nYw4PFr+fSjLGTRTvzmxIzlgrl/nRiQx
	 o1uGv/FT+pV0u5hHmWK8X7deR9ItARfvOagHs1/h2517TEQCs3OrdYURhpA97NVFmgXhQ
	 ockzV0hs5ClMBCw1i9RwY1khPNK6kYDyJW5Z1G7rGqPXuRw7KBdEYtkUy0HOhGlJzVIOh
	 SB0V6wwqYpcHur8+Bu8v3kqzWElDWrCCUQA/ZitdtdiivGXpOvz3jnQu7kgvvVTsGcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=69fSzdf9hrfciUffnEGOCVIkpu3ZnihkqwS1UEc3h1c=;
	b=vCLDesacBQENZ4BivwSCuj0OBwclJsXI2irK1pTnwO1F2ydzujtpB/Y0AznlQWWghv6B
	 HtmUs2RDsvJ/9mcxctToY4+37LOvXBPxO77BqDpwlbfDkUaDPByAccdXwmaT85DgmZVax
	 Vhopr0WV2obV49cDzoP6TX1ILi1jMKzWIYe7NGrn8KZAdnW1g0m+/kRyCzBqbViDAz6P0
	 Kdsp6+M4rOA8EinZ56srijgwf4OjUQTibICyTQwD1XJg/3JWgkD1P1L+CFDr86NpJy1Yk
	 Cpe80YbifEaq/8VYmmjr39QywV+5iYMWwwvok3+sj4rkxVEShK9ij96G6T4rdyJjZ+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 992891F00936;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816711;
	bh=69fSzdf9hrfciUffnEGOCVIkpu3ZnihkqwS1UEc3h1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KO3cXNeDl8sFUNczm+AEHtMhIoOZTrBioaxqnbKO1JsQ3TPp0xoIhSRmRa+IriMqU
	 FfZyHwIsTE+AFQb7+C7/Bh7lzQ+PQ1vpJ4rkd5c0I0AS5cb6LQd8evkCd9znMaBqDA
	 JSQDgZpQ8lwO7braSQqEwCBUnNZ62nWEO5ItRzl+KKBCduN+sDkXaUMh6Uim71VP1K
	 pqV8xZgxQT9DNCLCO1WuDC03co32tdv/7VVC6y0elzrq/NxnSlO+3s8pepmL6AuPIo
	 A6MwEpVmjWeToqf3QOBoZZK3TT/qz+WBaNdxZv9PmN3u27klXSo/Lh46Eb1nPLm0GX
	 Io31FYHZQjq2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3FE5518C5;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:44 +0000
Subject: [PATCH v2 5/8] libceph: don't receive a reply that was revoked as
 it was handed over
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-5-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=6176;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=8eCyOrCrmKPVE/s1e7ou390CAyO4inDAe0ZY2Ym4HDA=;
 b=wBxCjKZxcV1xfB5StZSgkHKG1Wv0O2GVCk1nFm91eIp8XJvcf3LOfB8+GJ7mLiRIMlALJBYFm
 qWpYjqakxX5BNkIeE+ydsyKYbv35zdM82RPY4z13EhkaWi2JpN82p+q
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

Let get_reply() hand the reply over with ceph_msg_hand_over(), which
notes the message in the connection, and have a revoke before the
connection takes it up mark it withdrawn there.  The connection then
skips the message, as it skips a reply to a request it doesn't know.
Both run under the connection's mutex, which get_reply() already takes
to revoke the reply's previous receive.  Messages that alloc_msg ops
don't hand over this way are not affected.

The hand-over is kept in the connection and not in the message, because
a request has one reply message and takes it from one OSD session to
the next when the osdmap moves the request.  The message can then be
handed to the second connection while the first one's worker is still
on its way to take it up, and each connection holds only its own mutex.
With the state in the connection, the first worker finds its own
hand-over withdrawn, or its connection closed, drops its reference and
leaves the second connection's hand-over alone.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 3d14c5d2b6e1 ("ceph: factor out libceph from Ceph file system")
Cc: stable@vger.kernel.org
Suggested-by: Yiming Zhu <zhuyiming@kuaishou.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/messenger.h |  4 ++++
 net/ceph/messenger.c           | 33 +++++++++++++++++++++++++++++++++
 net/ceph/osd_client.c          |  1 +
 3 files changed, 38 insertions(+)

diff --git a/include/linux/ceph/messenger.h b/include/linux/ceph/messenger.h
index 47abfe624be6..37ac7c21a922 100644
--- a/include/linux/ceph/messenger.h
+++ b/include/linux/ceph/messenger.h
@@ -511,6 +511,8 @@ struct ceph_connection {
 	u64 in_seq, in_seq_acked;  /* last message received, acked */
 
 	struct ceph_msg *in_msg;
+	struct ceph_msg *in_msg_handover;  /* see ceph_msg_hand_over() */
+	bool in_msg_withdrawn;
 	struct ceph_msg *out_msg;        /* sending message (== tail of
 					    out_sent) */
 
@@ -617,6 +619,8 @@ extern void ceph_con_send(struct ceph_connection *con, struct ceph_msg *msg);
 
 extern void ceph_msg_revoke(struct ceph_msg *msg);
 extern void ceph_msg_revoke_incoming(struct ceph_msg *msg);
+extern void ceph_msg_hand_over(struct ceph_msg *msg,
+			       struct ceph_connection *con);
 
 extern void ceph_con_keepalive(struct ceph_connection *con);
 extern bool ceph_con_keepalive_expired(struct ceph_connection *con,
diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
index 099cd82339fe..71def09ff362 100644
--- a/net/ceph/messenger.c
+++ b/net/ceph/messenger.c
@@ -524,6 +524,8 @@ static void ceph_con_reset_protocol(struct ceph_connection *con)
 		ceph_msg_put(con->in_msg);
 		con->in_msg = NULL;
 	}
+	con->in_msg_handover = NULL;
+	con->in_msg_withdrawn = false;
 	if (con->out_msg) {
 		WARN_ON(con->out_msg->con != con);
 		ceph_msg_put(con->out_msg);
@@ -1906,6 +1908,9 @@ void ceph_msg_revoke_incoming(struct ceph_msg *msg)
 			ceph_con_v1_revoke_incoming(con);
 		ceph_msg_put(con->in_msg);
 		con->in_msg = NULL;
+	} else if (con->in_msg_handover == msg) {
+		dout("%s con %p msg %p withdrawn\n", __func__, con, msg);
+		con->in_msg_withdrawn = true;
 	} else {
 		dout("%s con %p msg %p not current, in_msg %p\n", __func__,
 		     con, msg, con->in_msg);
@@ -1913,6 +1918,22 @@ void ceph_msg_revoke_incoming(struct ceph_msg *msg)
 	mutex_unlock(&con->mutex);
 }
 
+/*
+ * For an alloc_msg op: @con is to receive into @msg.  The connection takes
+ * @msg up once it has its mutex back; ceph_msg_revoke_incoming() before
+ * that withdraws it, and the connection skips the message instead.  The
+ * hand-over is the connection's state, not the message's: a request's
+ * reply message can be handed to another connection in the meantime.
+ */
+void ceph_msg_hand_over(struct ceph_msg *msg, struct ceph_connection *con)
+{
+	mutex_lock(&con->mutex);
+	msg_con_set(msg, con);
+	con->in_msg_handover = msg;
+	con->in_msg_withdrawn = false;
+	mutex_unlock(&con->mutex);
+}
+
 /*
  * Queue a keepalive byte to ensure the tcp connection is alive.
  */
@@ -2145,6 +2166,7 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
 			  struct ceph_msg_header *hdr, int *skip)
 {
 	int middle_len = le32_to_cpu(hdr->middle_len);
+	bool withdrawn = false;
 	struct ceph_msg *msg;
 	int ret = 0;
 
@@ -2154,11 +2176,22 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
 	mutex_unlock(&con->mutex);
 	msg = con->ops->alloc_msg(con, hdr, skip);
 	mutex_lock(&con->mutex);
+	if (msg && con->in_msg_handover == msg)
+		withdrawn = con->in_msg_withdrawn;
+	con->in_msg_handover = NULL;
+	con->in_msg_withdrawn = false;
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


