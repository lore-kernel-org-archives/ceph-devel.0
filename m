Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823670;
	b=diEef6uETvOLRbHD+uPI8OgPeIMxPlSsnFc+nZcsdc8uuXYFKDBEEFtDVfSxZoyGMBlv
	 gzPQVBaPiLTCnzIFu+D4AEJAsQnsDGevL3CG0kVJE/tjRqLhoXax/AJ4bfnzWRD4+POsO
	 gqW+ujo5b3RaI8sGw/HWARaJTKJ7Vm2hTxY2VLoV7vf1rxYIshXQfUVs3/LTGklj8+Vmh
	 B1H8w+ltvzRczenkA93mAZOWDAPUAHB0KctIAkPxYj4wWN+uzN5zpb/UuNKVwxjU5yAFS
	 HzJ2wDsGfTbt8NjzPEnuIDueAu+/QmnoDGbPExfRCKfnUsBQWtcL4YNK/t3Kqk31NDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823670;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W8SJSBc8ve+c0+CCQ6YHPg2CzQ/5B/+0BkbJnEIPK6w=;
	b=TS7gG9RgT8Zbh4067Le+INiHG4PbD45ks53LFc8YdVBJzau4kO5AbrDPUpfRTS10/cr6
	 fAw17D7P5b0NTxkYRfgiZ20wReTG85YKmv50IsNjlPBp3Y/o9ryAmtuCLLjfZZ9zGGoaw
	 pkqDuU5WjeHflIKJFa7NuofN3XOE1Y+36VKPa/OrTBJrhP4D9LCFaP3+ntquLMzXVpZ35
	 5tr0V5N0j//1ZFmpPE1K8Ob/Fc+EutNTcmQxDEqhQakliLSpmBq5oeiqP9X288hZAoxDN
	 2FaB7IVXNPKg/wzeaRcfaykTwIdiPPGAwpiyrs6YGx6K4jXRXmKc0jgzGWPpQJoMZqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AJ9PU/7T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4630606E2D1;
	Wed,  9 Dec 2026 13:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ9PU/7T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823669;
	b=pdP6CvIOrRw3xu5gKJ0lrh6D3MnXzU1wT2mLT0tFAwVRm9EQVSRassnW1vHDkL/uQTqo
	 7FbnjZ1K1HAdxu2QcVhWH7inlFgSotw4l/KAcoYbbhE0r5kAoUA9p5aK2ulHGgHYGDB+2
	 iX+wtLk1C4YLWFqaPv5zFq5UBT2OVGGvH+20kKv6QQOyRFIyjNguKoGppvJGKeqO/755B
	 0KR71mKKy/+LiGGHJ7xYQxQL38dR7BJeIgk/K/oq9LjQ/+fzPo1S2QUU1Xk5XNzLOawYO
	 ChI8KHJuYDDCMbb7ab3yI1ixxixPpvraW370UyDDiuTIuzB6tA/aMmgCJFE9MZqA90w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823669;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W8SJSBc8ve+c0+CCQ6YHPg2CzQ/5B/+0BkbJnEIPK6w=;
	b=IK39cAdZMvRZ124kfcPvwY74gS19HJ8nkB3/ZwWLTRIi5uBBQRMwUdhiyrBNtD3bAxx2
	 UVc/OCuAmRaBEsTR80eP+pTUbQczxvP2CEaHN3dRT+1cKsw+E2cG7MEKZARcoExyA54Nm
	 JMhRBssVXrWpQ+n9qyR4Uho9uqZ378Im0v44abc9OyVl4Oc2aftE3+RnEmKcANo6gM2B0
	 YGZZQmcurpu35FkDnAZ5iCCbNayBEYUnFgYbJGF93tJcFL2SS+1kKtV+bVcVQ+JtTKb2w
	 VaaD5vawKuSWh2CvAq6ar3Zui//utWWqwl0AQ+Gw4+rfg993NqYDmb3PsEUj3kSMlLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D91091F00AC7;
	Wed,  9 Dec 2026 13:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823669;
	bh=W8SJSBc8ve+c0+CCQ6YHPg2CzQ/5B/+0BkbJnEIPK6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AJ9PU/7TWLvEEoQ3eY7DZ6iOO+r/9anVkHzgJ/IW1QirOKw7OmbrHYi9YdAhBabcC
	 6vudPXbhHjWPMaKIaWqDcc0yC2Zw5LOg+FCz41oNa7FwqjzB5wODDSSfAhsNerZ4Sw
	 4jOc69ORq6KNwRFtqlGB5W/Sw0KauKiueEbx7dnScKMyjbIEIwvS0LTEVFgAl6WSdh
	 gY5hgy+teGxKZd20WxclVtbUeZ/tCi+Drc9d+7bpUP5rqUhsnaT7NwKAxTCsnq8hPQ
	 gsN30tXzPSEa8FogeaGrAWKhpnLpZjlMogsgIOR/0uREgDfAUAeaMLlr9Fg3/hj5JE
	 nBUOz7/Dy4otg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61796519B6;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:05 +0000
Subject: [PATCH 22/25] libceph: decode pg_pool_t v35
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-22-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823657; l=8527;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=ql1CTRGD9gx5NBDPRCrJ7wqmyUki95pNu/0ZWnmrIv8=;
 b=5QwjjtbrXq1taRlaaE1qQnLa1m8gulV6+zViijHeVUEQqd8ZwaGa+cifV0H/njf1urS7Jn08y
 2z1r14mRuA6BxV3Y9uHipO6F7CrcTnb6N8VhSSaIoGlBMa7Qs41KsGq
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
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  2 ++
 include/linux/ceph/osdmap.h     | 20 ++++++++++++++++++++
 include/linux/ceph/rados.h      |  1 +
 net/ceph/osd_client.c           | 12 +++++++++++-
 net/ceph/osdmap.c               | 33 ++++++++++++++++++++++++++++++---
 5 files changed, 64 insertions(+), 4 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index b54d38f516a2..8029bfcc7c09 100644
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
index 259488beb833..7b5e9ce4855c 100644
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
@@ -330,6 +346,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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
index 46b64f5d03f5..390a97d482a1 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -463,6 +463,8 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->pg_migrating = src->pg_migrating;
 	dest->pool_pgs_migrating = src->pool_pgs_migrating;
 	dest->peering_crush = src->peering_crush; /* struct */
+	dest->num_zones = src->num_zones;
+	dest->stretch_zones = src->stretch_zones;
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
@@ -1643,7 +1645,8 @@ static u32 ec_data_shards(const struct ceph_pg_pool_info *pi)
 {
 	if (pi->ec_data_shard_count)
 		return pi->ec_data_shard_count;
-	return bitmap_weight(pi->nonprimary_shards, CEPH_POOL_MAX_SHARDS) + 1;
+	return bitmap_weight(pi->nonprimary_shards, CEPH_POOL_MAX_SHARDS) /
+	       pi->num_zones + 1;
 }
 
 /* The shard that holds data shard @raw, or -1. */
@@ -1825,6 +1828,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
+	bool stretch_zones = ceph_osdmap_flag(osdc, CEPH_OSDMAP_STRETCH_ZONES);
 	bool ec_optimizations, pg_migrating, pool_pgs_migrating;
 	enum calc_target_result ct_res;
 
@@ -1908,6 +1912,10 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 pool_pgs_migrating,
 				 &t->peering_crush,
 				 &pi->peering_crush,
+				 t->num_zones,
+				 pi->num_zones,
+				 t->stretch_zones,
+				 stretch_zones,
 				 &last_pgid))
 		force_resend = true;
 
@@ -1942,6 +1950,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_migrating = pg_migrating;
 		t->pool_pgs_migrating = pool_pgs_migrating;
 		t->peering_crush = pi->peering_crush; /* struct */
+		t->num_zones = pi->num_zones;
+		t->stretch_zones = stretch_zones;
 
 		/* a direct read whose PG changed goes to the primary */
 		if ((t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ) &&
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index e43d02763192..48d2bfce76a5 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1206,6 +1206,22 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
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
@@ -2629,6 +2645,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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
@@ -2642,7 +2662,12 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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
@@ -3070,12 +3095,14 @@ static void apply_primary_affinity(struct ceph_osdmap *osdmap,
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


