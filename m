Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823662;
	b=iAwYxuW4PLEnqLmalCTqlFfOt+SQdhr8BYdTp4BtRH3j1fDII6VvqQAmf5+xKzmo+Nsv
	 GyDJaBp24xzTvKplSbHD5QOZEbXRvNVmWgGj4T79RzHIOrxvi8Au77k0P3cUoMMYe9pmb
	 3T6aV8VhgIX8oSxCUFNy39fJ4fzZOjELR06+zAnuv7uetMBC8dnMWZVtUwQiZt1JnM0Pj
	 Z26F75GEKDDznJwjT1LjHGgjRhvNyZeUhV5Xu/N4ENdKtc/CZzWLChRMytAOLX26RtoGV
	 J5oG3DUwTkJpyU+f28dNZ1vBgJ2z0XV24fMpsJz2+aH1bCzv6/vt1lnUDBtl3aTca9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GbpVJJF4pAqaWBScXePHFA1SxbqMx4C23y4gQMUgYw=;
	b=IUje68vR7T4UKxJxnqN3UK09BA6KIO/ynnaI/66emKRfJEuo50m57DVihvmy1drHG49y
	 FYLhLP0FxVRGvVT0DP3RvP9z+ZiFrELxKUbFQsJKOc2qAB7k5gqIrMVfEFAhF0/tsJNIu
	 y17UnUPIkm8rmibxoCdQqriNjYB5H4inmBR/c2uzmIIf5+3CotqCa/lUgO31+65mruhkc
	 2lltExQltQYFFarv6E5DVJHQjJ1BxwVb07dco4GbhxHjjcdGrG0pEmkTviUR4TrX2to7z
	 A5UJqHhlr4z6JPX9/sAx11AVbiaqC05fL1eoEZJgldgLLH2h55QzmuZDnsP9PqoJkGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7YTj2cK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D6A606A68C;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7YTj2cK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823662;
	b=Z8adfJ1+UT9H7Nam3iRh13kL64c6WWaHg8lKKsJytPHZdDxPRY5XgtbBRBDevSVYQK1E
	 jz0nGlETHTV0oc4pxn/1vCRNzT6+OJaeCMzNvapL/CoIRO/j94kE/SaYLq4Sa3wWxYWMH
	 B5dGUp4t3jtwtzzkAZbL/AqFRHaNN9lJZ68dYUc9L3Rf/buMI/zy/3uYf2axH2Y88x/Yb
	 UHhbinBBiYa8tmRD89o0yPhbkgwLt2keQw9qyj0iKEnls4thhQGN5Le9/+3KX+PWLjNZo
	 eX0VnOR/ouBonumCnzMwEnY9ulSDN9IXvUdKcSNuUYtm5h13PUcm7ojgmEZumTHkJWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GbpVJJF4pAqaWBScXePHFA1SxbqMx4C23y4gQMUgYw=;
	b=Wj5AQxKwhv0QdJ1RfkVs6R/T/jb2mhVNcWRdYmwmi3PEBRj2RGDVDUbxm9ooA8XtjC9N
	 u8UJ3MBAxGQq/hXdjKXkGo9H57zFQyoni55W1ylckYDZNXff8P/wECU4VgTm/jcG5lLHj
	 Q0ROFRslQ5cs4b50ZRV9zaD4RhWjuuMKj4pg4YxryEAwqsEW0u4jk2Jkk6L6ozRVY4rgH
	 laszRYOY/PsM+/ebJSvk46wQ8g+yt3iNPOljDVFKofJFKLeUQos1tvThyIC3QJFGEkrV4
	 Bj5BwVCSQHWuwVEmqJ81w+BdwpE/RHpHDl7Tp7PYw5AaqIzjJ53Kt1tNbzS4r51UrJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D3541F00936;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823662;
	bh=8GbpVJJF4pAqaWBScXePHFA1SxbqMx4C23y4gQMUgYw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m7YTj2cKzW5ibGSfPnNgPNgJdWon1VRqRxAiMuWsSSoq1atoJ3NHzGkfYzeBZGVmB
	 bKM4CkVo0Yr+unCtpHIpLNc9JAcfaXLM41BpsH11TW2AZnjW4HHRxMuUAnUplV4bUi
	 265T2gFplv6Nu7Ak9oJG88gcoWidKkNfZqCGknveOHxrOBBkZpqDma0FXnhPYKRzIV
	 vLsEeg03EyAc1lXKU5A4Z4x0I5meovDu9n/w65j3uEIsv3hNATM0xZCl5QnoeoM2TW
	 TvTNfE85Q6TExveO0W/mo6Xh/PABOKPMU+EAkbDR5M+sMakOPxd6oQ4xmt4oOCnWxz
	 mO9K+PGY/0E3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A6A451972;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:46 +0000
Subject: [PATCH 03/25] libceph: treat a change of a pool's peering CRUSH
 rules as a new interval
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-3-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823655; l=6699;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=aHdeCbt8gW5NtwR4b2GzR+eThIa6c8onZmIXnT+t6WQ=;
 b=730JMn1630CLKLlMSVYAEwlifBpFApwiWjEk/Tmr5puqaDQAtVaHRammuDwTi5rUa6WvTLT/p
 1Qie9Sj4bWcDKjnkcb6xgNlBRQjbMAG6P7EevyzACssiq+aXkxqQzJu
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

"ceph osd pool stretch set" and "unset" change the pool's
peering_crush_bucket_count, _target, _barrier and _mandatory_member, and
the OSDs start a new interval when any of the four changes.  libceph
stops decoding pg_pool_t before them, so with the same up and acting
sets it sees no new interval: a read sent to a replica before the change
is dropped by its OSD and never resent.

Decode pg_pool_t up to v31, keep the four in the pool and in the request
target and compare them in ceph_is_new_interval(), as
PastIntervals::is_new_interval() does.  The monitors encode a pool that
has them as v30 for a client without SERVER_TENTACLE, as libceph is until
it advertises OSD_STRETCH_ZONES later in this series; with ceph PR 73794
it then gets v35, which carries them as v31 does.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  1 +
 include/linux/ceph/osdmap.h     | 14 +++++++++++++
 net/ceph/osd_client.c           |  4 ++++
 net/ceph/osdmap.c               | 46 ++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 64 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index ba4618ac38b0..ecaffed2db45 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -222,6 +222,7 @@ struct ceph_osd_request_target {
 	int min_size;
 	bool sort_bitwise;
 	bool recovery_deletes;
+	struct ceph_peering_crush peering_crush;
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
 	bool used_replica;
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 5553019c3f07..578252473532 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -41,6 +41,17 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
 
+/*
+ * How a pool's PGs must span CRUSH buckets to peer.  Changing any of it
+ * starts a new interval.
+ */
+struct ceph_peering_crush {
+	u32 bucket_count;
+	u32 bucket_target;
+	u32 bucket_barrier;
+	s32 mandatory_member; /* CRUSH_ITEM_NONE if none */
+};
+
 struct ceph_pg_pool_info {
 	struct rb_node node;
 	s64 id;
@@ -56,6 +67,7 @@ struct ceph_pg_pool_info {
 	s64 write_tier; /* wins for read+write ops */
 	u64 flags; /* CEPH_POOL_FLAG_* */
 	char *name;
+	struct ceph_peering_crush peering_crush;
 
 	bool was_full;  /* for handle_one_map() */
 };
@@ -286,6 +298,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  const struct ceph_peering_crush *old_peering_crush,
+			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid);
 bool ceph_osds_changed(const struct ceph_osds *old_acting,
 		       const struct ceph_osds *new_acting,
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 29d739a6200f..5db6ecf1cdae 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -452,6 +452,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
@@ -1675,6 +1676,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 &t->peering_crush,
+				 &pi->peering_crush,
 				 &last_pgid))
 		force_resend = true;
 
@@ -1705,6 +1708,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
 				 CEPH_OSD_FLAG_LOCALIZE_READS)) &&
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index a946724d4ef7..66a69eb8e5ad 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -957,6 +957,46 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 	if (ev >= 25)
 		ceph_decode_32_safe(p, end, pi->last_force_request_resend, bad);
 
+	if (ev >= 26)
+		/* application_metadata */
+		ceph_decode_skip_map_of_map(p, end, string, string, string,
+					    bad);
+
+	if (ev >= 27)
+		/* create_time */
+		ceph_decode_skip_64(p, end, bad);
+
+	if (ev >= 28)
+		/*
+		 * pg_num_target, pgp_num_target, pg_num_pending,
+		 * old_merge_last_epoch_started, old_merge_last_epoch_clean,
+		 * last_force_op_resend, pg_autoscale_mode
+		 */
+		ceph_decode_skip_n(p, end, 6 * 4 + 1, bad);
+
+	if (ev >= 29) {
+		/* last_pg_merge_meta (with versions) */
+		ceph_decode_skip_n(p, end, 2, bad);
+		ceph_decode_skip_string(p, end, bad);
+	}
+
+	memset(&pi->peering_crush, 0, sizeof(pi->peering_crush));
+	pi->peering_crush.mandatory_member = CRUSH_ITEM_NONE;
+	if (ev >= 30) {
+		u8 present = 1;
+
+		/* v30 always has them, v31 and later only if they are set */
+		if (ev >= 31)
+			ceph_decode_8_safe(p, end, present, bad);
+		if (present) {
+			ceph_decode_need(p, end, 4 * 4, bad);
+			pi->peering_crush.bucket_count = ceph_decode_32(p);
+			pi->peering_crush.bucket_target = ceph_decode_32(p);
+			pi->peering_crush.bucket_barrier = ceph_decode_32(p);
+			pi->peering_crush.mandatory_member = ceph_decode_32(p);
+		}
+	}
+
 	/* ignore the rest */
 
 	*p = pool_end;
@@ -2372,6 +2412,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  const struct ceph_peering_crush *old_peering_crush,
+			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
 {
 	return !osds_equal(old_acting, new_acting) ||
@@ -2380,7 +2422,9 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       old_min_size != new_min_size ||
 	       ceph_pg_is_split(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
-	       old_recovery_deletes != new_recovery_deletes;
+	       old_recovery_deletes != new_recovery_deletes ||
+	       memcmp(old_peering_crush, new_peering_crush,
+		      sizeof(*old_peering_crush));
 }
 
 static int calc_pg_rank(int osd, const struct ceph_osds *acting)

-- 
Git-155)


