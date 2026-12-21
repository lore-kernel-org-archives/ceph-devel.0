Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871093;
	b=B/3ixVxodwmq9/n6jLRSNdm9zi+NjEFIA5IWgKINEhoITnHroWfoNrrHARopFk/eopUQ
	 LLyfJpdmSvw9G41vipdeslisF1gF2GlwLOkuiDmoLuR/kTj7Izd0tKDzDmaekJQ9x3qB3
	 bZoV4MIgnIFoJicN9F7C8BZcvA8ihWiZNshvTYZIQT1UT1vrCGWhCBo70q5zYaA2Apy9t
	 Zm5qKMCvScWFZshx/CEu8UlVhs5tzh7/12RCKi22mgoarBrL5qt3PQ9PO/UdlGEzTCSs3
	 HOaxfTROTzBGiWYzAg7ihrC0SE9K+Z6J44h0yR8i9H9WSGdegVqIZWVXvhkBFO9MfuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Xd2kP+rduS1SwzzcTzVs8nQzSV8wNBvKZlmMq5INkg=;
	b=Zjq3B9t8vmto4imEd4uhUdLQ4Y6DicjxgCH5xvSDiVhtqAy2xJ+io1W0BJodOInkrWKk
	 CLzttcq7WQLE2QkW2yWqlI9cJe1V8iqLhPHvBtjeNsyOuyHcaNNM+T9tIrNNvMk7pTxeu
	 K66glnQNPv7GMlxSX4yv+G7PICJSu1t+8u55qXOdPOeyHtnpxWRLliyWhOEAfT+DNdbXO
	 Jagv3ySaSpr8K2kVEyIt8yEmnOZiDpVizJWB0kkUOfpK0+UOCJnwWxnFNxh2DU7p67tuJ
	 nu1sZwdkA+vm4KiwlVOUbZwlSyIHmbcwbkcFNzDLHDWEF8VD05U3RGeJGo5U+74qWSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA9csdx3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F268E60A261C;
	Mon, 21 Dec 2026 16:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA9csdx3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871092;
	b=ZZqzqGQZiDBKybYIJhgEh/2WBHF4SyU2vMnNgAkSSF95qIDGDwMplTYfS1g82cuK3CaF
	 ohK66vD6Q/qZjM9KUoxBi5w11mrtL5hVnNVVYfYIPYc4S3l6DhaYuKzMKRf9Rh4gCN30W
	 q1x8vp96yjPpWvoU9BO+pKKnTwg/s96hpORteFSimzHyqh4YmC7bWJS1Jf+uYh5PAQjp6
	 yTAXFPy3bBsYwEJ0e58gtsOE42wYZFKzeaKHYmxhG63ID1792mroJUnFkoDNx7YFfxhve
	 JqPKF1qMcy1pTugMjTesT50hSwki+DGYxNVxMNoujj5wlO4FNjfvjHoV64xeYFyxKwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Xd2kP+rduS1SwzzcTzVs8nQzSV8wNBvKZlmMq5INkg=;
	b=E34JIZdxORh+h2/mAktnzjRBvMilRzS9GpFIPKFqDhWTqv99PpQP0KmLjkSTBMwr2wBo
	 n+CsOLc+e7VrQVjvTiNeCmmD4eXtgiOm/65IKl8As/4T+/jyUtm3MvmHPh4tSaU1949+/
	 HDPlVNBVbngQGW5Bsoy79CTvKOgCOaES4qq6rV0F0vj60B1yHu1P6ylHb0F3KFO+E/3u8
	 yHED7Hg51nfpYPehh4SVS7+M2BMFqOev6SGVJ91jN0A1McBsny3yUQCHy+ncXEikHvrBb
	 yFPntCyfkkLmWkYIIgSiYhJUKgwwDu2tVazgnaifWPgtr56tlzXPYEzdjG5nH89rSNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4A5E1F00AF2;
	Mon, 21 Dec 2026 16:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871092;
	bh=9Xd2kP+rduS1SwzzcTzVs8nQzSV8wNBvKZlmMq5INkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aA9csdx3k03xaDdWBNWO+C5mTQ/L91FD2Ld6oDNmm2et7nawffz/xTfzw1H1v2uOr
	 g9xFpB5QrskbdWrIzGMv3qvC7KFwnSvC2+vvjJx1dM2BZfYcpRUpZlnKtlT7b3NeST
	 TgR2+Tp2JKn7up4puTHNDIBttxY7JKToXtF/njs4X5dDB315pC++0f88QjVskjqK1+
	 C+QEoOOYQ/Qf4ba3GkR6bHI/cd8dnoS1BIz3u6MpxTgu7ENUYb98VOvD5MZI1JshGk
	 tPbhJ6F3Cd+SvOhcIBedXOwSNOa0tWFz5JCG0x0qDFmEdKmRPAUf4b79HXwmWEtO5Q
	 LYp5yvtzDILzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4063456395;
	Mon, 21 Dec 2026 16:38:05 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:21 +0000
Subject: [PATCH v2 23/30] libceph: support for EC direct reads in pools
 over zones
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-23-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=5859;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=4+7vwXwhHiDeLW2JA8xQ5j8EsZ2IsxY8y9JjiVQ+lwg=;
 b=WkKqX+grBcI/+NeDoZCUmdmRdPjyM1aKq2aGkmnmYp7KRCeSmGqYsX5A1tB44+DKsd51Ywodr
 drs3brbKUaZB8Ec4qZomPftpM6kgEwSgqfjCTWopSuT8WKz8X/v6IM+
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A pool over zones holds a copy of each shard in every zone.  Choose the
copy to read as Objecter does: with read_from_replica=localize, the zone
whose first OSD is nearest the client's crush_location, falling back to
the primary if a shard has no OSD there; otherwise a random zone that
has an OSD for the shard, for each shard.  Localized reads of such pools
go to the shards directly too.

Written with the help of Claude Code, an AI coding assistant.

Link: https://github.com/ceph/ceph/pull/72643
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 101 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 93 insertions(+), 8 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index fa5d3c254f6a..a4b9521633dd 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1645,7 +1645,10 @@ static bool allows_nonprimary_reads(const struct ceph_pg_pool_info *pi)
 static bool ec_direct_read_pool(const struct ceph_osd_request_target *t,
 				const struct ceph_pg_pool_info *pi)
 {
-	if (!(t->flags & CEPH_OSD_FLAG_BALANCE_READS) ||
+	bool localize = (t->flags & CEPH_OSD_FLAG_LOCALIZE_READS) &&
+			pi->num_zones > 1;
+
+	if ((!(t->flags & CEPH_OSD_FLAG_BALANCE_READS) && !localize) ||
 	    (t->flags & CEPH_OSD_FLAG_WRITE))
 		return false;
 
@@ -1674,11 +1677,89 @@ static int ec_raw_to_shard(const struct ceph_pg_pool_info *pi, u32 raw)
 	return pi->shard_mapping[raw];
 }
 
+/*
+ * The zone of a pool over zones that localized reads use: the one whose
+ * first OSD in @acting is nearest the client, zone 0 if the client has no
+ * crush_location.
+ */
+static int ec_local_zone(struct ceph_osd_client *osdc,
+			 const struct ceph_pg_pool_info *pi,
+			 const struct ceph_osds *acting)
+{
+	struct ceph_options *opt = osdc->client->options;
+	int zone_size = ceph_pool_zone_size(pi);
+	int best_zone = 0, best_locality = INT_MAX;
+	int zone, pos, locality;
+
+	if (pi->num_zones < 2 || RB_EMPTY_ROOT(&opt->crush_locs) ||
+	    acting->size < pi->size)
+		return 0;
+
+	for (zone = 0; zone < pi->num_zones; zone++) {
+		int end = (zone + 1) * zone_size;
+
+		for (pos = zone * zone_size; pos < end; pos++) {
+			if (acting->osds[pos] != CRUSH_ITEM_NONE)
+				break;
+		}
+		if (pos == end)
+			continue;
+
+		locality = ceph_get_crush_locality(osdc->osdmap,
+						   acting->osds[pos],
+						   &opt->crush_locs);
+		if (locality >= 0 && locality < best_locality) {
+			best_zone = zone;
+			best_locality = locality;
+		}
+	}
+	return best_zone;
+}
+
+/*
+ * The position in @acting to read data shard @shard from: its copy in
+ * @zone, or in a random zone that has an OSD for it if @zone is -1.  -1
+ * if there is none.
+ */
+static int ec_choose_read_shard(const struct ceph_pg_pool_info *pi,
+				const struct ceph_osds *acting, int zone,
+				int shard)
+{
+	int zone_size = ceph_pool_zone_size(pi);
+	int readable[CEPH_PG_MAX_SIZE];
+	int n = 0, z;
+
+	for (z = 0; z < pi->num_zones; z++) {
+		int pos = shard + z * zone_size;
+
+		if (zone >= 0 && z != zone)
+			continue;
+		if (pos < acting->size && acting->osds[pos] != CRUSH_ITEM_NONE)
+			readable[n++] = pos;
+	}
+	if (!n)
+		return -1;
+
+	return readable[n > 1 ? get_random_u32_below(n) : 0];
+}
+
+/* The zone to read from: the local one if localized, else -1 for any. */
+static int ec_read_zone(struct ceph_osd_client *osdc,
+			const struct ceph_osd_request_target *t,
+			const struct ceph_pg_pool_info *pi,
+			const struct ceph_osds *acting)
+{
+	if (t->flags & CEPH_OSD_FLAG_LOCALIZE_READS)
+		return ec_local_zone(osdc, pi, acting);
+	return -1;
+}
+
 /*
  * The shard to send @t's read to if it lies within one chunk and the
  * shard has an OSD, or -1.
  */
-static int ec_direct_read_shard(const struct ceph_osd_request_target *t,
+static int ec_direct_read_shard(struct ceph_osd_client *osdc,
+				const struct ceph_osd_request_target *t,
 				const struct ceph_pg_pool_info *pi,
 				const struct ceph_osds *acting)
 {
@@ -1700,11 +1781,11 @@ static int ec_direct_read_shard(const struct ceph_osd_request_target *t,
 		return -1;
 
 	shard = ec_raw_to_shard(pi, do_div(first, k));
-	if (shard < 0 || shard >= acting->size ||
-	    acting->osds[shard] == CRUSH_ITEM_NONE)
+	if (shard < 0)
 		return -1;
 
-	return shard;
+	return ec_choose_read_shard(pi, acting,
+				    ec_read_zone(osdc, t, pi, acting), shard);
 }
 
 enum calc_target_result {
@@ -2023,7 +2104,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			t->spgid.shard = shard;
 			t->used_replica = true;
 		} else {
-			int shard = ec_direct_read_shard(t, pi, &acting);
+			int shard = ec_direct_read_shard(osdc, t, pi, &acting);
 
 			if (shard >= 0) {
 				t->osd = acting.osds[shard];
@@ -3828,6 +3909,7 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
 	struct ceph_osd_request_target *t = &req->r_t;
 	struct ceph_pg_pool_info *pi;
 	u64 off, len, last;
+	int zone;
 	u32 i;
 
 	verify_osdc_locked(osdc);
@@ -3873,13 +3955,16 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
 		return false;	/* a direct read of one chunk */
 
 	plan->count = min_t(u64, plan->k, last - plan->first + 1);
+	zone = ec_read_zone(osdc, t, pi, &t->acting);
 	for (i = 0; i < plan->count; i++) {
 		u64 c = plan->first + i;
 		u32 raw = do_div(c, plan->k);
 		int shard = ec_raw_to_shard(pi, raw);
 
-		if (shard < 0 || shard >= t->acting.size ||
-		    t->acting.osds[shard] == CRUSH_ITEM_NONE)
+		if (shard >= 0)
+			shard = ec_choose_read_shard(pi, &t->acting, zone,
+						     shard);
+		if (shard < 0)
 			return false;
 		plan->shards[raw] = shard;
 	}

-- 
Git-155)


