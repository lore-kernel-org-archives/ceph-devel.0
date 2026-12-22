Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955808;
	b=OovRNSi7bac2VXS3XSLL9iVKIvKDsXxJfv4S8FkJy3LyGhEjl9kZaZ9zM/1qgoa/purp
	 tuYi4NBKHX4jJlfJAhQA4lfD9FRptpKnNJwYt6aF6eKNU8HfnQd+LpJ1YASs9T1ocLvdG
	 V2armVM79vNY7BxWEpzMe1JksnfVdtZulmQFnFCLxCktPczt6mUH/RutrBphNWxxJYUJT
	 NKYdUfKJ/5J86auwQ7fx6J58ysp4uu584gi1zO8pWEOQN8DRRySYvDAbiKHxuIlAJ+GPN
	 lphjjhnZOA5At7mw7nMWW2fzRZASWkUcMHliErsi90qek/OmYB/zX+UmBRE6lu3Kr1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955808;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vcBfJ8VSDPOurX76eBGq4tbA2eTJ+735eyLp0sho4U=;
	b=Luf4/ivdJjtXPJfBbedAStfoUesIZurQq/d+8Lzof3V4olINxQxamjCOTNEAttfra0+w
	 G1FUmkaI61R00NZP3J6cCvu6Ly7ZVAzquKYd79oLYi0SgSpG22Ebqf8Wno+YBAbadKZXU
	 5Mfl3cVeuGiJ8k60lijHhxgJr2FQS4ND6Yir3kA/Iom7KgorfFbmtfxatlSL1kq/AtMT2
	 BSjTdvG/LMJuIp5pen2H0pTLhOBYU00r7ETKTlZVH0MJQs64TCRim4nCHF/M49MHKvyJI
	 VAKx4aYKc2/ti3h4pkw9Q6aLSmilFC9exy9Fs2cOJmLAFcoDdjUorGaGagR0v8XsnQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k52Zq1M9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B11606E15B;
	Tue, 22 Dec 2026 16:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k52Zq1M9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955807;
	b=dOrKkJYRZXwE3Nmj5W6RPCDBcJLCG99WA6iPlPOOP3y6pZjx/v8FxrFk9RtLr70hB/Zo
	 Cwr4xq/MCRPuP+4n9T6Ny22neifo9a5jrB4jzC0dlBrCFX2gVUx+FM2sQkZvJoNxVIJ6g
	 NMtATfeqv+XD+KitH3zL3rnFnGkbk/BB5g+VyXTs1laD2SH1y+V+OVXl3ATcySljFZVgn
	 trI3mrhjxIAhtN8idY3KjgdDVZRn/5EiABEWFsfi+2ocQEXUzJ1joiSFFrRM0OVvSwsAi
	 29uJe87L4PB6kqzWfUGEy+VNNOrAJC+ahQprPCdGXYXyz1DtowCzuWcA9IuU2R5Hr+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vcBfJ8VSDPOurX76eBGq4tbA2eTJ+735eyLp0sho4U=;
	b=C6xR2x19MQd7l5wRe4zrO0JZz1G8S7SggXpeB/yRZ4+7sbE7lOZT9hmLEjO6TzTv4QVT
	 PWxrqAxpINpE/AmRCW7wJvkXqUdXYeRe4oKNfIgjAYZVsghs2NmDKDfZysHTtHHjSpTma
	 NDlSx5C43vsVyxmmFUAh0huwhvEdFe4f4X3SkYMBxLDpejqn3cz7nBqu+T23qhAEbm8rm
	 b45zyiwoHgCaK/jea3L/vey4KAkinXRXCHPNYrFFF2UYSB5P8kTnxJ681kX4aGAhQ5CsL
	 CYELrgMRT8ShlAWFauE5Q/3soYVVTUmoD0jkwCcAIoNt/Z+u4fu7qoI8AMpQGVBJLew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B4551F000DE;
	Tue, 22 Dec 2026 16:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955807;
	bh=/vcBfJ8VSDPOurX76eBGq4tbA2eTJ+735eyLp0sho4U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k52Zq1M94KBz5K7aWMDsyY7NwnEMUIKjCTmjbG8be6nKy1BxC0sEzqpUs+SdANxGD
	 xt/Y0tM2+uyAVH558H0zCM7p+LLuaaEvVGWxO5Tn3SM5hyovjisX7ILu/rkICqhoJP
	 jnFXkMyHuYD5PwhHdDlXFr1ws9TnPYs/DcC3kp/HQPSLZL2FaCIi2hpblvmi3eikWW
	 TZNqZGjn8DdFfPjtXxGC3TuvhuvoLxuIHTa9Wr5WzNzDgx49S3AMJM82eFiPwbbiBv
	 d2YCAXOMpNwKUXCXEzlPqZv7qFjZcDnSYbvy1s483XkCiaKzgtxI4amHhAJ4cpRtby
	 72qDateYEkyCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A396C568D0;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:25 +0000
Subject: [PATCH v3 24/30] libceph: stop attempting EC split reads against
 pre-V2 OSDs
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-24-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=4044;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=EQj32hDWe051bEv5C2QMSwuQV0BaX9EgnFaoAb31XhI=;
 b=qpFseGPHY/jCuzpZd1VeyDBi48zFPc6YbE9STKEvDtMHr+dwd6Ujz89DSyyc2GP/G/A4MSwrN
 FfwqOzLn+tfATOlHZlgirdsqnBWrs1Yf3wb1LV5Yar2azoj2o8HFVme
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD from before GET_INTERNAL_VERSIONS_V2 fails a split read's version
op with -EOPNOTSUPP, and the read then falls back to the primary.
Without a latch every later split read re-attempts V2 and pays that
extra round trip, which matters when read_from_replica=balance is set
cluster-wide and the client is upgraded ahead of the OSDs.

Latch ec_split_v2_unsupported globally on the first -EOPNOTSUPP and send
later split reads straight to the primary.  The latch is deliberately
not cleared on new osdmap epochs: it lasts as long as the client
instance, so a new mount, or an rbd map once every image that shared the
client is unmapped, re-probes after a cluster upgrade, which is far
simpler than per-epoch re-probing and good enough.  Single-chunk direct
reads (no version op) are unaffected.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  1 +
 net/ceph/osd_client.c           | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 26df7cdf0c32..39340c41e401 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -443,6 +443,7 @@ struct ceph_osd_client {
 	struct rb_root         map_checks;
 	struct rb_root         linger_map_checks;
 	struct rb_root         migration_wms; /* PG -> migration watermark */
+	bool                   ec_split_v2_unsupported; /* an OSD lacks V2 */
 	atomic_t               num_requests;
 	atomic_t               num_homeless;
 	int                    abort_err;
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 5998f724be54..aa8560f35507 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3700,7 +3700,7 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 	bool sparse = sp->subs[0].req->r_ops[0].op == CEPH_OSD_OP_SPARSE_READ;
 	struct ec_split_map map = {};
 	int i, ok = 0, enoent = 0, abort_err;
-	bool done, absent, resend;
+	bool done, absent, resend, opnotsupp = false;
 
 	for (i = 0; i < sp->num_subs; i++) {
 		struct ceph_osd_request *sreq = sp->subs[i].req;
@@ -3709,6 +3709,8 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 		     __func__, req, i, sp->subs[i].shard, sreq->r_result,
 		     sreq->r_ops[0].rval, sreq->r_ops[1].rval,
 		     sreq->r_ops[0].outdata_len);
+		if (sreq->r_ops[1].rval == -EOPNOTSUPP)
+			opnotsupp = true;
 		if (sreq->r_result >= 0 && !sreq->r_ops[0].rval &&
 		    !sreq->r_ops[1].rval)
 			ok++;
@@ -3716,6 +3718,18 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 			enoent++;
 	}
 
+	/*
+	 * An OSD from before GET_INTERNAL_VERSIONS_V2.  Latch it for this
+	 * client instance and send later split reads to the primary.  The
+	 * latch is not cleared: after a cluster upgrade, a new instance (a
+	 * new mount, or an rbd map once every image that shared the client
+	 * is unmapped) probes again.
+	 */
+	if (opnotsupp && !READ_ONCE(osdc->ec_split_v2_unsupported)) {
+		WRITE_ONCE(osdc->ec_split_v2_unsupported, true);
+		pr_notice("OSDs don't support get-internal-versions-v2, EC split reads go to the primary for the lifetime of this client instance\n");
+	}
+
 	done = ok == sp->num_subs && ec_split_versions_match(sp);
 	/* extents that can't be merged send the read to the primary too */
 	if (done && sparse && ec_split_merge_extents(sp, &map))
@@ -3954,6 +3968,9 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
 	if (plan->first == last)
 		return false;	/* a direct read of one chunk */
 
+	if (READ_ONCE(osdc->ec_split_v2_unsupported))
+		return false;	/* an OSD lacks GET_INTERNAL_VERSIONS_V2 */
+
 	plan->count = min_t(u64, plan->k, last - plan->first + 1);
 	zone = ec_read_zone(osdc, t, pi, &t->acting);
 	for (i = 0; i < plan->count; i++) {

-- 
Git-155)


