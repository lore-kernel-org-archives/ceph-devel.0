Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250699;
	b=tAzW1VcUGeFVgTDZut3kDA9sPD7J8oYaLww+xh7gdsM3K+Cjhwc9JKgCb6qIWgGu0VyF
	 0gE6GnqicmRvbe46uS4gmfKGto4TyEQbXfD6OeoON7JEU5ozLow0HfKG2DbiJBrqS1Fxj
	 jCNYs38X9omLBBrG3CCsuJbbaDmE9sT/5X6cGTgNFkdO3/aJ5nKJ/u8qBVBDBO7pVT3Vf
	 SzFijl0h/USJVpoDyBG9xI5lKmttP7Jq7kjkVqZtJUwqIjZtO5tvHft1ZqK+T8JLOCIh6
	 fvmV4+3FicA6wpJfCWe4R/ISzqPuJNVxdjUQ/EdyB0hTlMAOUvbcxbUqqVTrL6rYUGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250699;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PLMEWpTY52FeopK1plChM/vtYudsmJmubaOOaIZNJqc=;
	b=BR418xjt5ju7qeSIarsb3ce6kBkR7XYtSEOrD6AsLdSOpD2pMSUIyz6qPackkIOkQ93S
	 Nghf2ybAo0ZtORhpY8JdZZj7eLa9OsP7ckSCHoslJJZfeG5Swoeb4CaU3rd2NVFubatVH
	 YSMt7MIbqL0JX1Eu5MZq7HGk9QdZRw1oeOc4ZNtz2j0OozgcvStdxuIJB1uNAw8pSME/Y
	 6CCP1pkaSpSIkiwKOcvGoDKh9/ArtufXP9tQK79lqm8p147dwcTYxWKH1kLD7Y3Z/5kbf
	 GczjXKQ9vTjnwmILqr0n2+CyMcMyBJqLZ2LtQQmv8wYVITAoRDcwBg94PqvPY7XSqtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt02lbxu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF324606A330;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt02lbxu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797250699;
	b=LghgIKyBA76FWKq/ORNMX/8sRhBpJ1AG/XKUgmRCrOUBLY02rhc9hvR0dOyE5CAhPx5D
	 GJ6dVFBXOnMFItynvGO0JVUOwWD0zsGMt0tcAKZTRH4it1do5uFPdDLo9mnVshCHDXvDD
	 fXkqYrduR8vJ1nb9XJrD8aijlOqJUhXBVtueQMav0mZUCGFqqlQwLQT4yX3H5rWQ68hRD
	 PL62IZ3knX/rDiLC0J4AARyblWBS8TicEcGL086vY30AALRNah9XqSnFwoVOyaZtzy8b0
	 H0vRtAzNzE+VurZ3eRVJmB79kDPOI32JmSXwymEMvr1pymTDsS0Xf6CJU4XG3Jxvu2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250699;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PLMEWpTY52FeopK1plChM/vtYudsmJmubaOOaIZNJqc=;
	b=GHMklgZlOqCsik9ninmV+ngosPai3lXvAcDiez/4qWEya8P4FEpNb/C/7RBrAR6ZhTyK
	 C2WYjoN7OIOW7bC0hxHXFzWjWyw1qKxIFynE2STRLXEsjTI/3El3idOWT7ZRbPFGqXdpI
	 CyF/DD9NMbSNkWuKYXXW21rk1dh6+gSLMbPo7FRSZst62yHRWrcCHwCbzZBqZkYQ81psX
	 ifYPQjYoRHJqrzuUF/NX4OVZWmvPMNZjXSbSXPMWG3d0MM7PKwX5SuTbvXXwnWsFF3/Kd
	 46vhxfiQ+mtw6NvsQ3f7YHtHWhQXMPavpXKtix3JnU+0rZR3tgi9DBZGOepKutKK/gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3B271F00936;
	Mon, 14 Dec 2026 12:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250699;
	bh=PLMEWpTY52FeopK1plChM/vtYudsmJmubaOOaIZNJqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nt02lbxusd5jdDFTJEprTQXXcU2o46VVjFjdSnZTGl7eYkbD9UEOiuXkunF27WH3a
	 iI7M0NNaF48Jlx1jxxhi2WRXNmuxb0jK+hGtwxLEvNBVqatzVnly8m3psG1aN8yfan
	 NC48t7P0M+9Bi5umGtt0FImkCoMNlpnaDBj5RlydxF6KbxnfCKwgv0ZIgW4NLPSTan
	 TGS6qtofxKoAC7JsSu+vqsglY6T6kCc23+MS2cwgLIZMFeKTQD1QkDlTGBQPSighcq
	 0BTkx7TGdm/hysZEjJab1cXFzggNU+RfX1eczL3jDKzimKpUqfv//MIlhQvbrSmCU7
	 LOmdPR8Fud59Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D87753B58;
	Mon, 14 Dec 2026 12:18:18 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 13:18:09 +0100
Subject: [PATCH v4 1/5] libceph: resend replica reads on a new interval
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
Message-Id: <20261214-b4-libceph-upmap-primary-v4-1-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797250693; l=10656;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Vtq5ATEas6uqZSiaT+/Iq7gav5Y4/P2K0qF9X4sVOnA=;
 b=QRW04DVdaIwwtFxvCRaJkBmCv3g2DTco2Hmb7dTVUvRPrCVlZY2NosKhljFLoa5eaW5wVsOWe
 FcY0xfh89vyAU/HNpbiRmsQ3aO0v6KD/ybtZFvzAFFDIoNBokcaEiix
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A replica drops a balanced or localized read that was sent before its
current interval started (PG::can_discard_op()), on the assumption
that the client resends such a read on every interval change.
calc_target() resends a read that went to a replica only when the
acting set or the primary changes, though, and an interval also ends
when only the up set changes, e.g. when pg_upmap_items,
pg_upmap_primary or a CRUSH change moves the up set while a pg_temp
keeps the acting set for a backfill, or when the pool's size or
min_size or the peering constraints of a stretch pool change.  The
dropped read is never answered and waits until the acting set changes
for some other reason.

Check for a new interval for requests that went to a replica too, as
is done for linger requests.

The peering constraints of a stretch pool (peering_crush_bucket_count,
_target, _barrier and peering_crush_mandatory_member) were not known
to libceph at all, and the monitor does not bump the pool's force
resend epoch when "ceph osd pool stretch set" updates them.  Decode
them from pg_pool_t, which carries them as v30 for a stretch pool and
as an optional tuple since v31, and compare them in
ceph_is_new_interval() as PastIntervals::is_new_interval() does.  As
in Objecter, lingers of the pool are then resent on such a change
too.  Of the other conditions checked there, a pg_num_pending change
comes with a new force resend epoch, and allow_ec_optimizations is for
erasure coded pools, which get no replica reads.

Tested with read_from_replica=balance on a 5-OSD cluster: with
nobackfill set and a pg_upmap_items entry, a PG had up [4,2,0] and
acting [4,2,1] (pg_temp).  Its up set was then moved to [4,2,3], the
acting set staying the same, and 40 4K O_DIRECT reads, one per object
of the PG, were issued from a krbd device before the client had the
new map:

  +----------------------------------+--------+-------+
  |                                  | before | after |
  +----------------------------------+--------+-------+
  | reads not completed after 14 s   |  28/40 |  0/40 |
  | reads resent on the new interval |      0 |    16 |
  +----------------------------------+--------+-------+

Before, all of the stuck reads were on the two replicas, and they
completed only once nobackfill was unset and the acting set changed.

And on a 5-OSD cluster with a KASAN kernel, "ceph osd pool stretch
set" changing only peering_crush_bucket_target of the pool (1 -> 2;
no PG changes its up or acting set), with 64 4K O_DIRECT reads, one
per object, sent before the client had the new map:

  +----------------------------------+-------------+-------------+
  |                                  | up set      | and peering |
  |                                  | check only  | constraints |
  +----------------------------------+-------------+-------------+
  | reads not completed after 30 s   |       43/64 |        0/64 |
  +----------------------------------+-------------+-------------+

The stuck reads completed only after a min_size change.  A pool change
that starts no interval ("ceph osd pool set-quota") resent none of 64
such reads, and unsetting the stretch values and setting them again
resent 49 and 41 of them.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Reported-by: Alex Markuze <amarkuze@redhat.com>
Link: https://lore.kernel.org/all/20261202131101.582425-1-amarkuze@redhat.com/
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/osd_client.h |  1 +
 include/linux/ceph/osdmap.h     | 14 +++++++++++
 net/ceph/osd_client.c           | 16 +++++++++++-
 net/ceph/osdmap.c               | 55 ++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 84 insertions(+), 2 deletions(-)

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
index 0644a410b4c0..b3bce1b03fb5 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -41,6 +41,17 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
 
+/*
+ * The peering constraints of a stretch pool (peering_crush_* in
+ * pg_pool_t).  A change of any of them starts a new interval.
+ */
+struct ceph_peering_crush {
+	u32 bucket_count;
+	u32 bucket_target;
+	u32 bucket_barrier;
+	s32 mandatory_member;
+};
+
 struct ceph_pg_pool_info {
 	struct rb_node node;
 	s64 id;
@@ -55,6 +66,7 @@ struct ceph_pg_pool_info {
 	s64 read_tier;
 	s64 write_tier; /* wins for read+write ops */
 	u64 flags; /* CEPH_POOL_FLAG_* */
+	struct ceph_peering_crush peering_crush;
 	char *name;
 
 	bool was_full;  /* for handle_one_map() */
@@ -290,6 +302,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  const struct ceph_peering_crush *old_peering_crush,
+			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid);
 bool ceph_osds_changed(const struct ceph_osds *old_acting,
 		       const struct ceph_osds *new_acting,
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index ad1f4e2bf0d2..276e2a78c338 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -453,6 +453,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
@@ -1678,7 +1679,17 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	if (any_change &&
+	/*
+	 * A replica drops a balanced or localized read that was sent
+	 * before the current interval started (PG::can_discard_op()),
+	 * and the interval also changes with the up set, the pool's size
+	 * or a stretch pool's peering constraints alone, while the
+	 * acting set stays the same.  Resend such a read on any new
+	 * interval, not only when the acting set changes.  The primary
+	 * does not drop requests that way, so this is only needed for
+	 * the ones sent to a replica.
+	 */
+	if ((any_change || t->used_replica) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,
@@ -1693,6 +1704,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 &t->peering_crush,
+				 &pi->peering_crush,
 				 &last_pgid))
 		force_resend = true;
 
@@ -1726,6 +1739,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
 				 CEPH_OSD_FLAG_LOCALIZE_READS)) &&
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 0d418af9c5f6..9d742d3c77f6 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -957,6 +957,49 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 	if (ev >= 25)
 		ceph_decode_32_safe(p, end, pi->last_force_request_resend, bad);
 
+	/* the fields below are bound by the pool's own length */
+	if (ev >= 26)
+		/* application_metadata */
+		ceph_decode_skip_map_of_map(p, pool_end, string, string, string,
+					    bad);
+
+	if (ev >= 27)
+		/* create_time */
+		ceph_decode_skip_n(p, pool_end, 4 + 4, bad);
+
+	if (ev >= 28)
+		/*
+		 * pg_num_target, pgp_num_target, pg_num_pending,
+		 * pg_num_dec_last_epoch_started,
+		 * pg_num_dec_last_epoch_clean, last_force_op_resend,
+		 * pg_autoscale_mode
+		 */
+		ceph_decode_skip_n(p, pool_end, 6 * 4 + 1, bad);
+
+	if (ev >= 29) {
+		/* last_pg_merge_meta (with versions) */
+		ceph_decode_skip_n(p, pool_end, 2, bad);
+		ceph_decode_skip_string(p, pool_end, bad);
+	}
+
+	/*
+	 * Only a stretch pool has these: v30 is used for a stretch pool
+	 * alone, and since v31 they are an optional tuple.
+	 */
+	memset(&pi->peering_crush, 0, sizeof(pi->peering_crush));
+	pi->peering_crush.mandatory_member = CRUSH_ITEM_NONE;
+	if (ev >= 31)
+		ceph_decode_8_safe(p, pool_end, num, bad);
+	else
+		num = ev == 30;
+	if (num) {
+		ceph_decode_need(p, pool_end, 4 * 4, bad);
+		pi->peering_crush.bucket_count = ceph_decode_32(p);
+		pi->peering_crush.bucket_target = ceph_decode_32(p);
+		pi->peering_crush.bucket_barrier = ceph_decode_32(p);
+		pi->peering_crush.mandatory_member = ceph_decode_32(p);
+	}
+
 	/* ignore the rest */
 
 	*p = pool_end;
@@ -2394,6 +2437,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  const struct ceph_peering_crush *old_peering_crush,
+			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
 {
 	return !osds_equal(old_acting, new_acting) ||
@@ -2404,7 +2449,15 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       ceph_pg_is_merge_source(pgid, old_pg_num, new_pg_num) ||
 	       ceph_pg_is_merge_target(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
-	       old_recovery_deletes != new_recovery_deletes;
+	       old_recovery_deletes != new_recovery_deletes ||
+	       old_peering_crush->bucket_count !=
+			new_peering_crush->bucket_count ||
+	       old_peering_crush->bucket_target !=
+			new_peering_crush->bucket_target ||
+	       old_peering_crush->bucket_barrier !=
+			new_peering_crush->bucket_barrier ||
+	       old_peering_crush->mandatory_member !=
+			new_peering_crush->mandatory_member;
 }
 
 static int calc_pg_rank(int osd, const struct ceph_osds *acting)

-- 
2.53.0


