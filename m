Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955804;
	b=ZFZ9mfp0uYczd5fQNREHj7mvaRppPVDFHKrljDSriC601A5b2H+WdsXO4cv1zOJJfMQD
	 Hbv5rv7WqbuIYlqGdW+/jZ0cnzvf8eErRzyaS7AZcAWUtoEXcFNGnSttnILSJOZw+6tCg
	 Gjxdgdq9BVXKN239tp4x7F4ynQ1Guvqtv3aWYnEP3ykVYFOzgLJe5LlVQvPWRW+WP8Vpb
	 0qpgptyfyDPlQ/CRvRMlgAxThGKOr0QETYlS8Kj/fa681Pq5OJ5JIAD0Sg845oiaHJEHF
	 qodnMZWcE2cSzOiYV4A0JCzxihPf1Pxau0CyIfbzHiNn02iAKzlzVYKP1MPgjPgIUXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955804;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klWiVhIk8n+pupRZpxAVjRtYILQtzq4SstxfVvG0js0=;
	b=QIlJWU5orNOSrz+XZiSlxG5oxZfmoODYCUnb/yugTmronTyKEIYrSYu/eH8FOnX5Tehq
	 +EfnOkeSHipJAeWaFQE6D49LZTVHgcBSo7Z1lfEvJSgcU3wW0XfFox6pzcJVK9/6qjqUS
	 ZtNwrrKsy7tlnZvYwXmiQJ4yM9Xo6qASYVgMppYtaO13xuX4oXfbP5pMTLInx8EYTLzIz
	 /fMdlsLLD/rV74EtKLeSjylc2wUfhE4aHlyvMjS+ZqINTkd7K4dStag26x4XBlOhKvcbd
	 lURjP5rYeMXTQ2uXRgZ05Oj9GydbLj1Lypf3CaKaVgfy5nBHygYHFRakMdbE9rfn5MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLGSMMOg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9C4606BE89;
	Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLGSMMOg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955803;
	b=AWF0/onBMZH051RlYypgNUu9gMjweTGVVUb7pY4li+cO4Uwm7xvgSOYiMWYrM8IEO2Ua
	 JWONAXs6frMQzoktqAZWp9ZFTdz9/M78yTb1Wd1zz7TinUR8b4h62kx8njCTDzVyR7rjc
	 jThS2AC9fxXckCzqCBaNpOISz65SvXpuGMrK1AqONLbujgwc6mtGb0d+MkAs9B/tPK8sP
	 oLEUouB3/KOA70FuI8ewnIgHa3n+GljHjKw52rvrzafmKr07cRxaCAi/Xv0KvG2e57Uo0
	 5+hdyaGScwvpdHbCPwvlRNh7iI2kYpc7g2NPNK+xx5CAFalVvBj5EmlOZsF8osXSH4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klWiVhIk8n+pupRZpxAVjRtYILQtzq4SstxfVvG0js0=;
	b=nzTyFQjPS141OELXFzhL+VpBiyZad48C3ZyLi21UVFZdSztUEpaMdG74O1QpMJCkcxsg
	 oCZ6D4MbRk0NQSmQkIpzNRs3dGoopnbd2jlGNT3z0sastOmXd1PITwFHMaCL4ciOvmkkj
	 RpF6Yt1BQO//Ilft01AgWTUFNezJnmGWDys/2I9aMmDM1Ga9ZFa/qyqcXMgOkQzMV7kuc
	 sSrjQNC741c4mvkuVfhiplfeaosqVwHjEtxUc9yz2+h+47+w7500CNSDMOp/XrKDLcIa3
	 xriM8gpX+GINJ6Lmhqm69x7YKGPsQ7lMmiuZthi05X2tNfQUlOO09VPLkyxgKgmWALQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E91DE1F00AF0;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955803;
	bh=klWiVhIk8n+pupRZpxAVjRtYILQtzq4SstxfVvG0js0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nLGSMMOgY/DindgyP37CJ6YuWN4yryi7jMeaNzAlbIAVekwfuyZDCBz9AJtMAnJfX
	 kTFQcG7Co6nIo+CUDLIfdJ+Vg/Lmbf8QUayTC7dl6vML4nXSfHR6h2xqB3hDy2CVXs
	 YwjqtakIwVuXSVbhdWEhrZGYq1RTZY4QXGVAek8rrSpBUCxy9w/+TT/L8w/vhsJCtq
	 AVkT4H914WMjSxDDAw4Dy5pIxG6z4AdkALIRSxy2Hv/yI7mnyz221mn5WjpNX4YRfv
	 Gn8QuYrwb4Kcwdp2z/jX1Aa6od/pORHGmRPPQU5yM9jipR7DYgL4xnSXkA4X0lQYb/
	 dwEQub5TDjsew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6583568B6;
	Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:18 +0000
Subject: [PATCH v3 17/30] libceph: let a reply carry data for more than one
 op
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-17-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=8870;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=jKt9DvA5Uzgo6NJCnJoo9SyfXyziwmIdk+E3+8kLiyY=;
 b=7r8fEyy5COOqZfCzaI8lYkcSk922GidLZJs5RfgwZg1PInsjm8kdSwfsDH663+jft0vLXaJD7
 E1tQOQ6TsqVCjSw7gi8Tu+kvVgA02qWYxjFq4o+nr8w+Vb8Wyi8miul
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The data of an MOSDOpReply is the concatenation of the outdata of each
op, which libceph receives into the reply buffers of the ops in turn.
That works only if every op but the last fills its buffer, which a read
cannot promise: it is short at the end of an object.  The sparse read
path already steers the data op by op, but only for SPARSE_READ.

Let a request ask, with r_multi_data, for the data of all of its ops to
go through osd_sparse_read(): SPARSE_READ ops as before, any other op by
taking its outdata length from the front of the reply, receiving that
much into its buffer and skipping the rest of the buffer.  EC split
reads will use this for a read followed by GET_INTERNAL_VERSIONS_V2.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |   5 ++
 net/ceph/osd_client.c           | 144 ++++++++++++++++++++++++++++++++++------
 2 files changed, 128 insertions(+), 21 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index d0dad7127c98..c3f93011bca5 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -48,6 +48,7 @@ enum ceph_sparse_read_state {
 	CEPH_SPARSE_READ_DATA_LEN,
 	CEPH_SPARSE_READ_DATA_PRE,
 	CEPH_SPARSE_READ_DATA,
+	CEPH_SPARSE_READ_PLAIN,
 };
 
 /*
@@ -70,6 +71,9 @@ struct ceph_sparse_read {
 	u32				sr_count;    /* extent count in reply */
 	int				sr_ext_len;  /* length of extent array */
 	struct ceph_sparse_extent	*sr_extent;  /* extent array */
+	u64				sr_plain_cap; /* plain op buffer size */
+	u32				sr_plain_len; /* plain op data size */
+	bool				sr_plain;     /* current op is plain */
 };
 
 /*
@@ -285,6 +289,7 @@ struct ceph_osd_request {
 	ktime_t r_end_latency;                /* ktime_t */
 	int r_attempts;
 	u32 r_map_dne_bound;
+	bool r_multi_data;                    /* reply data for several ops */
 
 	struct ceph_osd_req_op r_ops[] __counted_by(r_num_ops);
 };
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 59268f9b8d4c..c8f9d2e9da33 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4023,45 +4023,62 @@ struct MOSDOpReply {
 	struct ceph_request_redirect redirect;
 };
 
-static int decode_MOSDOpReply(const struct ceph_msg *msg, struct MOSDOpReply *m)
+/* oid, pgid, flags, result, bad_replay_version, epoch and ops */
+static int decode_MOSDOpReply_ops(void **p, void *end, struct MOSDOpReply *m,
+				  struct ceph_eversion *bad_replay_version)
 {
-	void *p = msg->front.iov_base;
-	void *const end = p + msg->front.iov_len;
-	u16 version = le16_to_cpu(msg->hdr.version);
-	struct ceph_eversion bad_replay_version;
-	u8 decode_redir;
 	u32 len;
 	int ret;
 	int i;
 
-	ceph_decode_32_safe(&p, end, len, e_inval);
-	ceph_decode_need(&p, end, len, e_inval);
-	p += len; /* skip oid */
+	ceph_decode_32_safe(p, end, len, e_inval);
+	ceph_decode_need(p, end, len, e_inval);
+	*p += len; /* skip oid */
 
-	ret = ceph_decode_pgid(&p, end, &m->pgid);
+	ret = ceph_decode_pgid(p, end, &m->pgid);
 	if (ret)
 		return ret;
 
-	ceph_decode_64_safe(&p, end, m->flags, e_inval);
-	ceph_decode_32_safe(&p, end, m->result, e_inval);
-	ceph_decode_need(&p, end, sizeof(bad_replay_version), e_inval);
-	memcpy(&bad_replay_version, p, sizeof(bad_replay_version));
-	p += sizeof(bad_replay_version);
-	ceph_decode_32_safe(&p, end, m->epoch, e_inval);
+	ceph_decode_64_safe(p, end, m->flags, e_inval);
+	ceph_decode_32_safe(p, end, m->result, e_inval);
+	ceph_decode_need(p, end, sizeof(*bad_replay_version), e_inval);
+	memcpy(bad_replay_version, *p, sizeof(*bad_replay_version));
+	*p += sizeof(*bad_replay_version);
+	ceph_decode_32_safe(p, end, m->epoch, e_inval);
 
-	ceph_decode_32_safe(&p, end, m->num_ops, e_inval);
+	ceph_decode_32_safe(p, end, m->num_ops, e_inval);
 	if (m->num_ops > ARRAY_SIZE(m->outdata_len))
 		goto e_inval;
 
-	ceph_decode_need(&p, end, m->num_ops * sizeof(struct ceph_osd_op),
+	ceph_decode_need(p, end, m->num_ops * sizeof(struct ceph_osd_op),
 			 e_inval);
 	for (i = 0; i < m->num_ops; i++) {
-		struct ceph_osd_op *op = p;
+		struct ceph_osd_op *op = *p;
 
 		m->outdata_len[i] = le32_to_cpu(op->payload_len);
-		p += sizeof(*op);
+		*p += sizeof(*op);
 	}
 
+	return 0;
+
+e_inval:
+	return -EINVAL;
+}
+
+static int decode_MOSDOpReply(const struct ceph_msg *msg, struct MOSDOpReply *m)
+{
+	void *p = msg->front.iov_base;
+	void *const end = p + msg->front.iov_len;
+	u16 version = le16_to_cpu(msg->hdr.version);
+	struct ceph_eversion bad_replay_version;
+	u8 decode_redir;
+	int ret;
+	int i;
+
+	ret = decode_MOSDOpReply_ops(&p, end, m, &bad_replay_version);
+	if (ret)
+		return ret;
+
 	ceph_decode_32_safe(&p, end, m->retry_attempt, e_inval);
 	for (i = 0; i < m->num_ops; i++)
 		ceph_decode_32_safe(&p, end, m->rval[i], e_inval);
@@ -6018,12 +6035,37 @@ static void osd_dispatch(struct ceph_connection *con, struct ceph_msg *msg)
 	ceph_msg_put(msg);
 }
 
+/* The reply buffer length of an op of an r_multi_data request. */
+static u64 plain_op_data_len(struct ceph_osd_req_op *op)
+{
+	switch (op->op) {
+	case CEPH_OSD_OP_READ:
+		return ceph_osd_data_length(&op->extent.osd_data);
+	case CEPH_OSD_OP_STAT:
+	case CEPH_OSD_OP_GET_INTERNAL_VERSIONS_V2:
+		return ceph_osd_data_length(&op->raw_data_in);
+	default:
+		return 0;
+	}
+}
+
 /* How much sparse data was requested? */
 static u64 sparse_data_requested(struct ceph_osd_request *req)
 {
 	u64 len = 0;
 
-	if (req->r_flags & CEPH_OSD_FLAG_READ) {
+	if (req->r_multi_data) {
+		int i;
+
+		for (i = 0; i < req->r_num_ops; ++i) {
+			struct ceph_osd_req_op *op = &req->r_ops[i];
+
+			if (op->op == CEPH_OSD_OP_SPARSE_READ)
+				len += op->extent.length;
+			else
+				len += plain_op_data_len(op);
+		}
+	} else if (req->r_flags & CEPH_OSD_FLAG_READ) {
 		int i;
 
 		for (i = 0; i < req->r_num_ops; ++i) {
@@ -6364,6 +6406,25 @@ static void advance_cursor(struct ceph_msg_data_cursor *cursor, size_t len,
 	}
 }
 
+/* The outdata length of op @i of the MOSDOpReply being received. */
+static int reply_outdata_len(const struct ceph_msg *msg, int i, u32 *len)
+{
+	void *p = msg->front.iov_base;
+	void *const end = p + msg->front.iov_len;
+	struct ceph_eversion bad_replay_version;
+	struct MOSDOpReply m;
+	int ret;
+
+	ret = decode_MOSDOpReply_ops(&p, end, &m, &bad_replay_version);
+	if (ret)
+		return ret;
+	if (i >= m.num_ops)
+		return -EINVAL;
+
+	*len = m.outdata_len[i];
+	return 0;
+}
+
 static int prep_next_sparse_read(struct ceph_connection *con,
 				 struct ceph_msg_data_cursor *cursor)
 {
@@ -6382,6 +6443,10 @@ static int prep_next_sparse_read(struct ceph_connection *con,
 	if (o->o_sparse_op_idx < 0) {
 		dout("%s: [%d] starting new sparse read req\n",
 		     __func__, o->o_osd);
+	} else if (sr->sr_plain) {
+		/* skip the rest of the plain op's buffer */
+		advance_cursor(cursor, sr->sr_plain_cap - sr->sr_plain_len,
+			       false);
 	} else {
 		u64 end;
 
@@ -6409,6 +6474,32 @@ static int prep_next_sparse_read(struct ceph_connection *con,
 		op = &req->r_ops[o->o_sparse_op_idx];
 		if (op->op == CEPH_OSD_OP_SPARSE_READ)
 			goto found;
+		if (req->r_multi_data) {
+			u64 cap = plain_op_data_len(op);
+			u32 len;
+			int ret;
+
+			ret = reply_outdata_len(con->in_msg,
+						o->o_sparse_op_idx, &len);
+			if (ret || len > cap) {
+				spin_unlock(&o->o_requests_lock);
+				pr_warn_ratelimited("%s osd%d tid %llu op %d bad outdata len\n",
+						    __func__, o->o_osd,
+						    req->r_tid,
+						    o->o_sparse_op_idx);
+				return -EREMOTEIO;
+			}
+			if (!len) {
+				advance_cursor(cursor, cap, false);
+				continue;
+			}
+
+			sr->sr_plain = true;
+			sr->sr_plain_cap = cap;
+			sr->sr_plain_len = len;
+			spin_unlock(&o->o_requests_lock);
+			return 1;
+		}
 	}
 
 	/* reset for next sparse read request */
@@ -6492,6 +6583,14 @@ static int osd_sparse_read(struct ceph_connection *con,
 		if (ret <= 0)
 			return ret;
 
+		if (sr->sr_plain) {
+			/* the plain op's data straight into its buffer */
+			sr->sr_state = CEPH_SPARSE_READ_PLAIN;
+			cursor->sr_resid = sr->sr_plain_len;
+			*pbuf = NULL;
+			return sr->sr_plain_len;
+		}
+
 		/* number of extents */
 		ret = sizeof(sr->sr_count);
 		*pbuf = (char *)&sr->sr_count;
@@ -6578,6 +6677,9 @@ static int osd_sparse_read(struct ceph_connection *con,
 		/* Bump the array index */
 		++sr->sr_index;
 		break;
+	case CEPH_SPARSE_READ_PLAIN:
+		sr->sr_state = CEPH_SPARSE_READ_HDR;
+		goto next_op;
 	}
 	return ret;
 }

-- 
Git-155)


