Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823667;
	b=o3lGJiU8kXjk/MO67iwclR5R7OnFJ0hrTA+DZ/W3KwZu9w3zDbrSO4mC4u20fZUsij0r
	 xqpWhc/hrRhGhSfUnmG0K1Etdu4SE6Qru7NDQQrarazjQKuE3x0IehYp77lo++jYY3R97
	 qSXPy/zJ4wD0lMchRxi70/us/y7PopaDLFY+nl5aOya4WAu8Vu4cEI8br8L8TqyB89Kvt
	 HJqlnaXyrJloS96c64Evf96NY5o9ODin9ZgCtBU1++zOpH11HiQC8pFgnSD9a7QqrRU7M
	 e4+/OJUgjfWqKN6KtlZPuC/hEhDl2izczfIka3ZC71IAaFyPoGQH3i7Td79fFdLPLFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823667;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cbCLkeF4jphNnRcY8ujFOQETlof596Nsu3LbWTyIdAs=;
	b=wIV6r7TuwD1IrRyXx4GrrV6h3QVevJjOHlcT7h/nxGC/GSRrJmRcNiMDaElkupClTOq8
	 5gDoT4ZJmhqCZGSzoiMfUTpDY2KTM1U6zz4z3kCazdHa/QgbF7ntzD4/oG1s0STr2LWtQ
	 61s5lB6AqqrDvgPc31A6Hia4Pe6Zc1X/nD+Sq5lRdO5SGg753kJ35yc2VSCiJLk/Xi9DH
	 y+g5Nw30qDXrPoyat5cKDAIk4QLY6nhmQnad58SzMj3cz3zJJ4pnuqw50Q8ZveEuFsejD
	 C9vZQiTmKcW8pz2e1GLj6EhijuTX1mF0WvJBUSRFTAah69fXscWAjOmoRIpEHRMF1rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW5lhCnP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C237B60A3833;
	Wed,  9 Dec 2026 13:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW5lhCnP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823667;
	b=J3SwJZX5MA9OBx3JahWzzUalZcE+j9rWePjKIHb1WmietePqGLsl0N8eSwrZV2Vd0OZR
	 abT1g9jWEL6tLnH1VvtOBX2Ok59U7CpGqSrOrGWPppIqzsJTVobGkpSyG04pX3/d8gooI
	 qlfGqFAy5crcwEXTE45fBxPIqXMym1yWR8bpDzbiWjwTyKaSlnvFse2Mpt1+v7xzO7pFY
	 NqsrmmPd1Eja4pigx46EPLQiBN4ozX6WlJO+7tQNkvYi/JJeJD8hZ6f+ooZK3uzGlQj65
	 /YxFZpDw96M8T/kZRRJRk4a73J5Uqa90NauhQteXAxHkRhnUDhUIDHRlsfWXrY+PYrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823667;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cbCLkeF4jphNnRcY8ujFOQETlof596Nsu3LbWTyIdAs=;
	b=ljsSWne/Ez2oR0CoppXwVtekqcAFQX+91D94LZxZZF6KiSACAPmxUYV9se3q5p1jGoW2
	 9Me74EBRy1YXOD2yxr6pKm309YNPs05HAXTzZNuXBRBiA1+SrAP4Xk/3MqpCbMmZn1uXX
	 HExUEO4uC3WJ8Xw93u9nkKL+5fpR1iMtdlykZz3sqzRGWqdjDwH6Uj1E0Pfsyy03fttvx
	 cI1DuzTqgM6kkh0TE+ocwvt3MCEZP6JfCyCgVBc5T2pP77JB8+O9c+1PfQYGMH++vXrcd
	 V5RKOO7Deybyr/0dX7GmF6qgR+f3y8h7MC9e+6PfzmIAqqLfzjTk1JXHcTCiSJ+o0yA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D7731F00A25;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823667;
	bh=cbCLkeF4jphNnRcY8ujFOQETlof596Nsu3LbWTyIdAs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iW5lhCnPLwcHw06c44HB83+JZ8sQKuiBoFfBq9O08JvF3MNv45iPyw36nVlOB2P6f
	 YcG6iWSCEN4pYysu24z4DuNgw31C6uQZpEj04gd50VnwXl3nEfZti0ZUkgya7o3Zzj
	 u3W2uaLmZcfQk+uYMt/1KKP4Rn1fQr1ZHfDi7xQi/2n60EFA4JpG4XkC8D9dyKAdqa
	 YHgT4VUp70ajFHGumHkD9PN/q5S6OKxgd040vwt7xnVPsNms4YQJ/xewe0X6Dqcj2D
	 prz5vSHHFu7bXC6YZ6qNnCtwqICa1rjmeHJDkjP83tO4rgO2zI+my0PbHNtX4jJcG2
	 8UwYJrd34Ac8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D198F519AB;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:02 +0000
Subject: [PATCH 19/25] libceph: support for EC direct reads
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-19-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=8987;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=OgDedlnX3y7trCW3WS1Hx95uSHA3UbwprG14nBWBA14=;
 b=wBzuGgR0fwFBQFd0yz7cAkQ8vLbmUVzT4ql5vmcMUbS3KSgsHpHyK48DfUynd24Pu7AQ6E2W3
 7Oxwzg3Xa8sDhOUM2Q7D+TyDYBi+geR9QLvcadC3JrL30ut1RZMaRye
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An optimized EC pool can allow clients to read from its shards directly,
rather than through the primary (CEPH_POOL_FLAG_CLIENT_SPLIT_READS).
With read_from_replica=balance, send a read that lies within one chunk
to the shard that holds the chunk, flagged CEPH_OSD_FLAG_EC_DIRECT_READ,
as Objecter does.  If the shard can't serve it, for example because the
object is missing there or has an uncommitted write, the OSD fails it
with -EAGAIN and it is retried on the primary, as for replica reads.
A direct read whose PG changes is also sent to the primary, without the
flag, even when a pool migration moves it to a replicated pool: OSDs
refuse EC direct reads of pools without EC optimizations.

Not for snapshot reads, pools that fail all ops, or pools that don't
allow reads from replicas as pg_pool_t::allows_nonprimary_reads() says:
tiers, pools with tiers and pools with a dedup tier.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |   2 +
 include/linux/ceph/osdmap.h     |   2 +
 net/ceph/osd_client.c           | 123 +++++++++++++++++++++++++++++++++++++---
 3 files changed, 119 insertions(+), 8 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index f659e2972475..eb7183c36d3c 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -234,6 +234,8 @@ struct ceph_osd_request_target {
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
 	bool used_replica;
+	u64 ec_read_off;                   /* the read of a 1-op request */
+	u64 ec_read_len;                   /* ditto */
 	bool paused;
 
 	u32 epoch;
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index f33471c669a6..259488beb833 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -42,7 +42,9 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
 #define CEPH_POOL_FLAG_EIO		(1ULL << 16) /* fail all ops with EIO */
+#define CEPH_POOL_FLAG_CRIMSON		(1ULL << 18) /* crimson OSDs */
 #define CEPH_POOL_FLAG_EC_OPTIMIZATIONS	(1ULL << 19) /* optimized EC */
+#define CEPH_POOL_FLAG_CLIENT_SPLIT_READS (1ULL << 20) /* EC direct reads */
 
 #define CEPH_POOL_MAX_SHARDS		128 /* shard_id_set */
 
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index f7977c56a2d1..3125c6069dda 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -465,6 +465,8 @@ static void target_copy(struct ceph_osd_request_target *dest,
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
+	dest->ec_read_off = src->ec_read_off;
+	dest->ec_read_len = src->ec_read_len;
 	dest->paused = src->paused;
 
 	dest->epoch = src->epoch;
@@ -1611,6 +1613,77 @@ static bool allows_nonprimary_reads(const struct ceph_pg_pool_info *pi)
 	return pi->tier_of < 0 && !pi->has_tiers && !pi->dedup_tier;
 }
 
+/*
+ * EC direct reads: a client that reads from replicas can read from the
+ * shards of an optimized EC pool that allows it, rather than from the
+ * primary.  A read within one chunk goes straight to the shard that holds
+ * the chunk, flagged CEPH_OSD_FLAG_EC_DIRECT_READ.  If that shard can't
+ * serve it, the OSD fails it with -EAGAIN and it is retried on the primary.
+ */
+static bool ec_direct_read_pool(const struct ceph_osd_request_target *t,
+				const struct ceph_pg_pool_info *pi)
+{
+	if (!(t->flags & CEPH_OSD_FLAG_BALANCE_READS) ||
+	    (t->flags & CEPH_OSD_FLAG_WRITE))
+		return false;
+
+	return pi->type == CEPH_POOL_TYPE_EC &&
+	       (pi->flags & CEPH_POOL_FLAG_CLIENT_SPLIT_READS) &&
+	       !(pi->flags & (CEPH_POOL_FLAG_CRIMSON | CEPH_POOL_FLAG_EIO)) &&
+	       allows_nonprimary_reads(pi);
+}
+
+static u32 ec_data_shards(const struct ceph_pg_pool_info *pi)
+{
+	if (pi->ec_data_shard_count)
+		return pi->ec_data_shard_count;
+	return bitmap_weight(pi->nonprimary_shards, CEPH_POOL_MAX_SHARDS) + 1;
+}
+
+/* The shard that holds data shard @raw, or -1. */
+static int ec_raw_to_shard(const struct ceph_pg_pool_info *pi, u32 raw)
+{
+	if (!pi->shard_mapping_len)
+		return raw;
+	if (pi->shard_mapping_len > CEPH_PG_MAX_SIZE ||
+	    raw >= pi->shard_mapping_len)
+		return -1;
+	return pi->shard_mapping[raw];
+}
+
+/*
+ * The shard to send @t's read to if it lies within one chunk and the
+ * shard has an OSD, or -1.
+ */
+static int ec_direct_read_shard(const struct ceph_osd_request_target *t,
+				const struct ceph_pg_pool_info *pi,
+				const struct ceph_osds *acting)
+{
+	u64 first, last;
+	u32 k, chunk;
+	int shard;
+
+	if (!t->ec_read_len || !ec_direct_read_pool(t, pi))
+		return -1;
+
+	k = ec_data_shards(pi);
+	if (!pi->stripe_width || pi->stripe_width % k)
+		return -1;
+
+	chunk = pi->stripe_width / k;
+	first = div_u64(t->ec_read_off, chunk);
+	last = div_u64(t->ec_read_off + t->ec_read_len - 1, chunk);
+	if (first != last)
+		return -1;
+
+	shard = ec_raw_to_shard(pi, do_div(first, k));
+	if (shard < 0 || shard >= acting->size ||
+	    acting->osds[shard] == CRUSH_ITEM_NONE)
+		return -1;
+
+	return shard;
+}
+
 enum calc_target_result {
 	CALC_TARGET_NO_ACTION = 0,
 	CALC_TARGET_NEED_RESEND,
@@ -1803,8 +1876,9 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	pool_pgs_migrating = pi->num_migrating_pgs;
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	/* an OSD drops a read that it got as a replica in an earlier interval */
-	if ((any_change || t->used_replica) &&
+	/* OSDs drop direct and replica reads sent in an earlier interval */
+	if ((any_change || t->used_replica ||
+	     (t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ)) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,
@@ -1862,6 +1936,12 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pool_pgs_migrating = pool_pgs_migrating;
 		t->peering_crush = pi->peering_crush; /* struct */
 
+		/* a direct read whose PG changed goes to the primary */
+		if (t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ)
+			t->flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+				      CEPH_OSD_FLAG_LOCALIZE_READS |
+				      CEPH_OSD_FLAG_EC_DIRECT_READ);
+
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
 				 CEPH_OSD_FLAG_LOCALIZE_READS)) &&
 		    !is_write && pi->type == CEPH_POOL_TYPE_REP &&
@@ -1877,8 +1957,19 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			t->osd = acting.osds[pos];
 			t->used_replica = pos > 0;
 		} else {
-			t->osd = acting.primary;
-			t->used_replica = false;
+			int shard = ec_direct_read_shard(t, pi, &acting);
+
+			if (shard >= 0) {
+				t->osd = acting.osds[shard];
+				t->spgid.shard = shard;
+				t->used_replica = true;
+				t->flags |= CEPH_OSD_FLAG_EC_DIRECT_READ;
+				dout("%s t %p EC direct read shard %d osd%d\n",
+				     __func__, t, shard, t->osd);
+			} else {
+				t->osd = acting.primary;
+				t->used_replica = false;
+			}
 		}
 	}
 
@@ -2705,10 +2796,25 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 	goto again;
 }
 
+/* Note the extent of a request that is a single read of the head. */
+static void init_ec_read_extent(struct ceph_osd_request *req)
+{
+	struct ceph_osd_req_op *op = &req->r_ops[0];
+
+	req->r_t.ec_read_off = 0;
+	req->r_t.ec_read_len = 0;
+	if (req->r_num_ops == 1 && req->r_snapid == CEPH_NOSNAP &&
+	    (op->op == CEPH_OSD_OP_READ || op->op == CEPH_OSD_OP_SPARSE_READ)) {
+		req->r_t.ec_read_off = op->extent.offset;
+		req->r_t.ec_read_len = op->extent.length;
+	}
+}
+
 static void account_request(struct ceph_osd_request *req)
 {
 	WARN_ON(req->r_flags & (CEPH_OSD_FLAG_ACK | CEPH_OSD_FLAG_ONDISK));
 	WARN_ON(!(req->r_flags & (CEPH_OSD_FLAG_READ | CEPH_OSD_FLAG_WRITE)));
+	init_ec_read_extent(req);
 
 	req->r_flags |= CEPH_OSD_FLAG_ONDISK;
 	atomic_inc(&req->r_osdc->num_requests);
@@ -4306,15 +4412,16 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		mutex_unlock(&osd->lock);
 
 		/*
-		 * The object is missing on the replica or not (yet)
-		 * readable.  Clear pgid to force a resend to the primary
-		 * via legacy_change.
+		 * The object is missing on the replica or shard or not
+		 * (yet) readable.  Clear pgid to force a resend to the
+		 * primary via legacy_change.
 		 */
 		req->r_t.pgid.pool = 0;
 		req->r_t.pgid.seed = 0;
 		WARN_ON(!req->r_t.used_replica);
 		req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
-				  CEPH_OSD_FLAG_LOCALIZE_READS);
+				  CEPH_OSD_FLAG_LOCALIZE_READS |
+				  CEPH_OSD_FLAG_EC_DIRECT_READ);
 		req->r_tid = 0;
 		__submit_request(req, false);
 		goto out_unlock_osdc;

-- 
Git-155)


