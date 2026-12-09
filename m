Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796823669;
	b=Wjcm79ZJpXtmO3BgDaGUR81xzDM/0vl/wlPX53oHJpILWEWBb/VaE7m8HZLu+vMV3Xup
	 FDOM1BqSeDWCSu6m90HMaaQ2vwRm6knOUjMZo1RG3r+VymvygxhyPy9I7Y7y5osWpVM/6
	 9XvSpTc5+ex7oAsbvLoZMXLHlaqMJNOVNAxsVNg2vy/bV5Foz8Eont3w2PCDBl3MBLAXV
	 q6eVBJZIyypSdqAJsiAvZmD0R5tzWAoGbXq+6smAAC7EeS8GopYZIqejEU4ZEMjm7bFlj
	 DpWoQAg/nTPGWBUucXLbRYXlrBg+MiJwXUxU7BZ7dLpCAu01A5gtGI0c28zJf1gboAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823669;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j2Xn2YyOmPoUcR8o9zGgRJV3+6PZEtmSPNWFWQXghy0=;
	b=4SSFREjniv9QGwdLZfH4B1Ttf6+XAPbv0s/jjder8hUtqhXvT7YiWEFoEaCvzHd4oSfd
	 OZPAb7pd4GxXI4Og8ub4pu1Z/Zz+JFYVmW5YGbNUz2R7bIkvaQ7zUCdI2KC75m/N2au0x
	 iw/ZHIwg/eoBcBaEk+LZyihFCsaOh0HlaI9bOZsGpN5In6bo0OmH6T3t8JdzCTyusmkv3
	 13CtFM+eIDYbJCTSw4PBGYEA9hY96Aaf2hA7pIXlabPH9vqebT08vZItcVDhP7KOJvdTr
	 b7foMoHUhG8DNvKz9IBRYA7bPLe7WA1X/Heu1kvRdeK2p7K/WV7hqLC/9z1AWvwJ4Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEOhMCpe;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50433606A335;
	Wed,  9 Dec 2026 13:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEOhMCpe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823669;
	b=HYf2YtHkn67gDC78kVk4jdVHkcnsTjJJuNO6yuE/jnyp7E5litzVpGYi0XgmQC2RQLff
	 ts5+w2mcEXrUlY0oxUd8603ciFSDlqds8USb4X1QIhQ0iufVp5RWmajyeB255Ri1zsLaE
	 wSVt0fLEBnD5ASRt+hhL7BUGo2zOH8ON99kM/x4kIbpSlg16DPD6e4ueXBeVoSkoPWQOS
	 bO67W0MGIl60UNUd2wWiM8YT6H9VYv8sQ8zZ2opFqbeI93yDimDpHtXoxud1nFADsGZ0t
	 5qgmtsLRhG6QWwd4817ZvdRcQH69v+zTMvh+bsh/gHvQ+lc6wHmtzBOwgt/0aqSRZKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823669;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j2Xn2YyOmPoUcR8o9zGgRJV3+6PZEtmSPNWFWQXghy0=;
	b=tkjF5phVtzZySMBZsPoxXoGX2dIGmZNuRfWOk/83i7atCiNWbmz9BmM+j4pjSl5nLpt2
	 PMWLSzFSCLPdhmO74aVzkTWT2ZItNM4E+4oFEFqiTdNymFq2qdCvjZxbZCABzgVLA5qsl
	 F3LrJOwZ/xvldNFWOtE/thduAJ3whuPJiBFQHmWzG+zWCpCp8HILTN5FR61Orqmv0Yn67
	 v5sYvf3qQL8D61BYvvqpSwnuOLllWEnEbFS8UEZQSI6O0m0/go+yXZ76bXam8LHSKaF7A
	 JeHCHwd+rFoAPdOIE+VivACPaJLaQqY6uG88Kgg5pFnjZEe+bmybG3AfG8I0kwsX7WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDA4E1F00AC9;
	Wed,  9 Dec 2026 13:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823669;
	bh=j2Xn2YyOmPoUcR8o9zGgRJV3+6PZEtmSPNWFWQXghy0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SEOhMCpeTgCTGzWY1hEXgBgHzy0JDBveUbuA3J71ruXkd9LTXxo4h0t2K7JHpoiww
	 4CUms/BavPBmrvW3JCsrYLMbgKmboGqPG/cqmrctHtCq740bHvT440rXeQ0BJE07kk
	 4XQH7mBUv0/2vWuFp+hkbJMkCMkAeg50/G/cPJHH9jXag3JU2vV5wXwcH0kT8APZI/
	 5odkQIEs9XEIh7m1ZHtVYaVn0PkLBWCZwIoeueSxue3FdlkX9zqfwAZC9p7R0vhyIH
	 rE5op3Ep8xzmG3iiJiBjTpqE2OMrrf8os4U0Wnmg+AyvqGLccDQCHIPBokl+B9f2xO
	 P/KVX2S3F4SIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EE71519B9;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:06 +0000
Subject: [PATCH 23/25] libceph: support for EC direct reads in pools over
 zones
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-23-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823657; l=5817;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=4Nygj0IcFlxjLn62kGSCi6t6GQNSuwgNhcTGB4V4qLE=;
 b=KsMzavQr45JNnhSfDFG5R6cx0Jfl4JMbz9adY6NGyIMHttL9iSZima97lacaT6TmYsjWc9woK
 gJdKvLb0OMBD/KlwdgjSnGLcl/PaJniMs7Vj4F3uVrZDC1ws/53IZln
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
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 101 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 93 insertions(+), 8 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 390a97d482a1..8d032710d359 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1631,7 +1631,10 @@ static bool allows_nonprimary_reads(const struct ceph_pg_pool_info *pi)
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
 
@@ -1660,11 +1663,89 @@ static int ec_raw_to_shard(const struct ceph_pg_pool_info *pi, u32 raw)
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
@@ -1686,11 +1767,11 @@ static int ec_direct_read_shard(const struct ceph_osd_request_target *t,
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
@@ -1993,7 +2074,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			t->spgid.shard = shard;
 			t->used_replica = true;
 		} else {
-			int shard = ec_direct_read_shard(t, pi, &acting);
+			int shard = ec_direct_read_shard(osdc, t, pi, &acting);
 
 			if (shard >= 0) {
 				t->osd = acting.osds[shard];
@@ -3757,6 +3838,7 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
 	struct ceph_osd_request_target *t = &req->r_t;
 	struct ceph_pg_pool_info *pi;
 	u64 off, len, last;
+	int zone;
 	u32 i;
 
 	verify_osdc_locked(osdc);
@@ -3802,13 +3884,16 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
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


