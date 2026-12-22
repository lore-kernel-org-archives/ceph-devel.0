Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955804;
	b=K3Iv+BviKfwgc1kaaotl1X0NfKOP19UMh2KY3nhxh5716CSuIPB6Y3QPZEiYxKoLKNBh
	 unQKpTQ4dLu4g2bSECFGehm9tc3BDSuKUBRZHVto64Y/42VpJgw7Oo07tTFiS9FA7x6Bv
	 kuFLQ/HQBsNXgRP+yNiAJ10HZtrJObq/APu/Vn7vlGka7lRSUZCNQk5D75V5J0CGkAVBp
	 wtC/qOQu+hYUxTVW7SoWbCu5RtFrkxELSztIX25AYHFPYUTB97dm/FdFzGOp+ejV4UWIm
	 /Mc1tcXzjPIU03B2keMrT8PzP7NsD2YbR6wbDhVX/W+dzT9DO2HInKx82Kp9J+vATNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955804;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5MKnycaXDoQ/TafmQcIUKt6FzCcYvyNKZYL4gNW4Tk=;
	b=BCyZcfMxPljkw+zeh+/YMymw9SCQM0i9xZzreELLNCP/w+bu49xJa/YtPBZ4c8wxjRHc
	 qcI3mfSHySJe59EN64WD/UOSiIoo5nBZPTjpw4b4RtlB32szSoQ+o7mJ9/Fh9UaFUGt3G
	 v77yoOF8+xB3o7qzqBSnj3br1CR9B7rNtAtgoPFS1SxwJuo3AY2h6b1Dns6Oxr6zSSTnz
	 ZRnEIrUAboa/JYLe9W7g1FDIU8+GgUmWczeOT30gT/LM3Z6H2YQELb6DlRfakUJ2jams5
	 tVQdgIkqoFN8nJuYhAdNmZKK+W4foMddoRI3izCUJHrJzf+uwtS62cI/468fYiw2ikg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCJ7Rjh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F32C606BE92;
	Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCJ7Rjh7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955804;
	b=196p4nF/syB39HVysTLvm0hxaENhW0AGlPdLZaKHPUNlU52znRuCN8E9uL0a4c4fvs0x
	 aUewd34jsKufd5Z646P3GViJJOpX+KekSWENDmRPCTlYBx+S9Lbs+UrKn3DnWM+aLVKL4
	 qroDFksIQMOhXYAqQArFSxgrRGs0iTC1PZkHPDHQyUKQRp21reHFzpYfggbRIiRpOULuy
	 T6QNM5qGxxEkRcZOdn594cKapT4qzHZhFtoy88TTvnGJOWUu64SHcTMfEtp22TV6H5hU+
	 2L17z0Il7UlMP6WfE9f8cmCV5ISCMHi4AIb6cMOIG0lXdlgsn04ZjclY+9kNvgYa1dQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5MKnycaXDoQ/TafmQcIUKt6FzCcYvyNKZYL4gNW4Tk=;
	b=ovSjP4JRyPuMWAiUPj8UYvQVOa7X/Tb+SyBeeZrGiVMMGgL/ZaqIQveAw2IODby/kiCb
	 AVKth99K3pRk+h3Ct/sSKcouTwNxvLH6rXXsDwc/4DuklqHf0mQpJAvLJevJNhDGWLZ9x
	 QFG7u4MQ2j5KqMTlHNrD234A75EkmEvQ0I9cpn7AEGZVpp1ijrm+4mvBg3egb17cPsO8e
	 6rgROk04Mwr4gnkJrN5MreVR9ak9fIFCaS7RZMIZbZoAlxFbqqWas1qSD5YXVqK8J57/M
	 b9r3YDumpP93XoHTf8BccENrhF7RU0cjDR2e9rXw5VKzcBthHC8ORfFOMDWIXrL62bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF2A11F0154D;
	Tue, 22 Dec 2026 16:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955804;
	bh=O5MKnycaXDoQ/TafmQcIUKt6FzCcYvyNKZYL4gNW4Tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hCJ7Rjh7axtAkU96FdMCqTHOunRCeUOGIRUSU8kSvBkai3llq3AjuUcm8ruIFj6zp
	 Z0aShNlWpy7+AxYPN/g2Lx/YC4uGkVpLImHr2tQp5I96aGSgj+Jdu8OXsY6FTMEpt8
	 0oeEUNXZbyyg9QiNJrZpJyO5nHggQxpyWlOT5emSeb78ZX2l8K3Op9LaLl/GPQ3obs
	 yTjW9UweUiKI1VmGAmR0mx4fnON+ryCQ6ItW+sZrBNwIc/WGJuqxhnHx7G2Jrik2/g
	 ereE9ZQ1B3Hho5uPXKi8cVJ64D/yWa20tjfPfrdmva4p1TLATtTi+AuU45/+fiuLY/
	 SFn96XAjEH6TA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 28213568CA;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:23 +0000
Subject: [PATCH v3 22/30] libceph: decode pg_pool_t v35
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-22-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=8613;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=LH5omnHPRMmW6gnSewLmPfbLwUDTKV1x6nkWc5PFf/I=;
 b=XFTTptACSN9nvnl0l1A9/CrT0l4X5JO/xzrMMC8vYXCPqQORoBGhH2JLw2EQAT/KVM5t8ikJV
 /mDqmJRogZRCe+chS3v8mfci2yNchQb8vPZrbYV99UL+t6Nt9/sHPkI
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

v35 adds the number of zones that a pool is spread over: a pool over
zones holds a copy of each shard in every zone, shard s of zone z being
z * (size / num_zones) + s.  Decode it, and apply it where the shard
layout matters: the non-primary shards are those of each zone, and the
number of data shards of an optimized EC pool counts one zone.  A pool
whose size isn't a multiple of its number of zones, or of size 0, is
taken as a single zone, as these divide by the zone size and walk zones
of one size and of at least one OSD.  As on the OSDs since ceph PR 72643
(PastIntervals::is_new_interval()), a change of the number of zones
starts a new interval, and so does a change of the osdmap's STRETCH_ZONES
flag for a pool that peers over CRUSH buckets.

The monitors encode v35 only for clients with OSD_STRETCH_ZONES, which
libceph doesn't advertise yet.

Written with the help of Claude Code, an AI coding assistant.

Link: https://github.com/ceph/ceph/pull/72643
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  2 ++
 include/linux/ceph/osdmap.h     | 20 ++++++++++++++++++++
 include/linux/ceph/rados.h      |  1 +
 net/ceph/osd_client.c           | 12 +++++++++++-
 net/ceph/osdmap.c               | 33 ++++++++++++++++++++++++++++++---
 5 files changed, 64 insertions(+), 4 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 05159a8e1a6f..26df7cdf0c32 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -236,6 +236,8 @@ struct ceph_osd_request_target {
 	bool pg_migrating;
 	bool pool_pgs_migrating;
 	struct ceph_peering_crush peering_crush;
+	u8 num_zones;
+	bool stretch_zones;
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
 	bool used_replica;
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 114613afff51..669887c8a071 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -91,11 +91,27 @@ struct ceph_pg_pool_info {
 	u32 num_migrating_pgs;
 	u32 lowest_migrated_pg;
 
+	u8 num_zones;
 	struct ceph_peering_crush peering_crush;
 
 	bool was_full;  /* for handle_one_map() */
 };
 
+static inline int ceph_pool_zone_size(const struct ceph_pg_pool_info *pi)
+{
+	return pi->size / pi->num_zones;
+}
+
+/* The position of @shard within its zone. */
+static inline int ceph_pool_relative_shard(const struct ceph_pg_pool_info *pi,
+					   int shard)
+{
+	int zone_size = ceph_pool_zone_size(pi);
+
+	/* a pool of size 0 has a zone size of 0 */
+	return zone_size ? shard % zone_size : shard;
+}
+
 static inline bool ceph_can_shift_osds(struct ceph_pg_pool_info *pool)
 {
 	switch (pool->type) {
@@ -334,6 +350,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_pool_pgs_migrating,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
+			  u8 old_num_zones,
+			  u8 new_num_zones,
+			  bool old_stretch_zones,
+			  bool new_stretch_zones,
 			  const struct ceph_pg *pgid);
 bool ceph_osds_changed(const struct ceph_osds *old_acting,
 		       const struct ceph_osds *new_acting,
diff --git a/include/linux/ceph/rados.h b/include/linux/ceph/rados.h
index 31006b1ac54a..cb4b8821cfed 100644
--- a/include/linux/ceph/rados.h
+++ b/include/linux/ceph/rados.h
@@ -170,6 +170,7 @@ extern const char *ceph_osd_state_name(int s);
 #define CEPH_OSDMAP_REQUIRE_KRAKEN   (1<<17) /* require kraken for booting osds */
 #define CEPH_OSDMAP_REQUIRE_LUMINOUS (1<<18) /* require l for booting osds */
 #define CEPH_OSDMAP_RECOVERY_DELETES (1<<19) /* deletes performed during recovery instead of peering */
+#define CEPH_OSDMAP_STRETCH_ZONES    (1<<24) /* pools may span zones */
 
 /*
  * The error code to return when an OSD can't handle a write
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 435fc5388c9c..0c8220af1532 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -464,6 +464,8 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->pg_migrating = src->pg_migrating;
 	dest->pool_pgs_migrating = src->pool_pgs_migrating;
 	dest->peering_crush = src->peering_crush; /* struct */
+	dest->num_zones = src->num_zones;
+	dest->stretch_zones = src->stretch_zones;
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
@@ -1657,7 +1659,8 @@ static u32 ec_data_shards(const struct ceph_pg_pool_info *pi)
 {
 	if (pi->ec_data_shard_count)
 		return pi->ec_data_shard_count;
-	return bitmap_weight(pi->nonprimary_shards, CEPH_POOL_MAX_SHARDS) + 1;
+	return bitmap_weight(pi->nonprimary_shards, CEPH_POOL_MAX_SHARDS) /
+	       pi->num_zones + 1;
 }
 
 /* The shard that holds data shard @raw, or -1. */
@@ -1840,6 +1843,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
+	bool stretch_zones = ceph_osdmap_flag(osdc, CEPH_OSDMAP_STRETCH_ZONES);
 	bool ec_optimizations, pg_migrating, pool_pgs_migrating;
 	enum calc_target_result ct_res;
 
@@ -1935,6 +1939,10 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 pool_pgs_migrating,
 				 &t->peering_crush,
 				 &pi->peering_crush,
+				 t->num_zones,
+				 pi->num_zones,
+				 t->stretch_zones,
+				 stretch_zones,
 				 &last_pgid))
 		force_resend = true;
 
@@ -1972,6 +1980,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_migrating = pg_migrating;
 		t->pool_pgs_migrating = pool_pgs_migrating;
 		t->peering_crush = pi->peering_crush; /* struct */
+		t->num_zones = pi->num_zones;
+		t->stretch_zones = stretch_zones;
 
 		/* a direct read whose PG changed goes to the primary */
 		if ((t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ) &&
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index b1c05d2f11dd..4cd5799e18dd 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1215,6 +1215,22 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 		pi->lowest_migrated_pg = 0;
 	}
 
+	if (ev >= 35) {
+		/* replica */
+		ceph_decode_skip_8(p, end, bad);
+
+		ceph_decode_8_safe(p, end, pi->num_zones, bad);
+	} else {
+		pi->num_zones = 1;
+	}
+	/*
+	 * ceph_pool_zone_size() and the loops over a pool's zones take
+	 * zones of one size, and of at least one OSD: a pool that isn't
+	 * made of them is one zone.
+	 */
+	if (!pi->size || !pi->num_zones || pi->size % pi->num_zones)
+		pi->num_zones = 1;
+
 	/* ignore the rest */
 
 	*p = pool_end;
@@ -2660,6 +2676,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_pool_pgs_migrating,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
+			  u8 old_num_zones,
+			  u8 new_num_zones,
+			  bool old_stretch_zones,
+			  bool new_stretch_zones,
 			  const struct ceph_pg *pgid)
 {
 	return !osds_equal(old_acting, new_acting) ||
@@ -2675,7 +2695,12 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       old_pg_migrating != new_pg_migrating ||
 	       old_pool_pgs_migrating != new_pool_pgs_migrating ||
 	       memcmp(old_peering_crush, new_peering_crush,
-		      sizeof(*old_peering_crush));
+		      sizeof(*old_peering_crush)) ||
+	       old_num_zones != new_num_zones ||
+	       /* which rules judge a stretch pool's peering */
+	       ((old_peering_crush->bucket_count ||
+		 new_peering_crush->bucket_count) &&
+		old_stretch_zones != new_stretch_zones);
 }
 
 static int calc_pg_rank(int osd, const struct ceph_osds *acting)
@@ -3103,12 +3128,14 @@ static void apply_primary_affinity(struct ceph_osdmap *osdmap,
  */
 static bool is_nonprimary_shard(struct ceph_pg_pool_info *pi, int shard)
 {
-	return test_bit(shard, pi->nonprimary_shards);
+	return test_bit(ceph_pool_relative_shard(pi, shard),
+			pi->nonprimary_shards);
 }
 
 static int num_nonprimary_shards(struct ceph_pg_pool_info *pi)
 {
-	return bitmap_weight(pi->nonprimary_shards, pi->size);
+	return pi->num_zones * bitmap_weight(pi->nonprimary_shards,
+					     ceph_pool_zone_size(pi));
 }
 
 static bool is_primaryfirst_pg_temp(struct ceph_pg_pool_info *pi,

-- 
Git-155)


