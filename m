Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827600;
	b=xaJJwVuhncIHOEglo6dJgIEKS64V8MvHEAk0Jb4fDjRupowmLlkxFqxWrLvOcz7dW254
	 aRmEcn1/6C8QmBSatNrCbOKeDSuKASCAPw9x8VLuoLvkgMGLjFV/rw56QenoNOXjIUgo3
	 VTsVGvBa3kelztTXmAl4vVm7FzM7RCYEKvT0qL/Y6QARxI6IxlhsWK5TBDrzXtjXz15/9
	 u+57p4TOXLbiG1vZd+yAZjhiBnkHuBDlxsi6M+a7iPdMYkEO/Q0jZ8o7TAt3+nRCmnsvk
	 DI4CFQNxe6aBp+PezOKOMP4K3xzqlgHbCGjTk3oyJjFHHi12umTlEVuTW+mWie/Jiug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827600;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xS3R6uMn4MFGUvGsFGdCK8J8e+dektBEJRGWs17ZdEA=;
	b=L3soUuvdHx2zaVFa+rckO293ZB1AKw8D9ua5ZAgOyaHKaRmsS2i734idAQjAt5ekDfa9
	 AKCKP236Bw5R6zd0E1HyBm1Tb/8j4m5AjEeErf1A2sLzlO4G9et6uQoy5R1uZKLARcpT7
	 5KL50HlIEVjuGQIUExd0ATS5JyRwygLjTkcsSTYSIcsnKq/0YipmrcNZnFg9hfoaodsTs
	 zESFG1vEmmmAcOG5RsUmdUJhQrzmnCOaXdYO7XLCl3es4xXAPYUwSaAUC2oErV/IupnX8
	 VqLrjzUMyT61WESbONHe1jeNS+XShYAIzZ6l2w4KrpBFHoLRIocC+QAP9Z9ULIPUhKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH0JyhM2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E9860A6F44;
	Fri,  1 Jan 2027 18:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH0JyhM2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827600;
	b=v/Sa3MVymfAAaPTrGbF2wGx9q8b+xMaPoP2HaJ45pJG3cC5C8cJg0YVpkoS1K48wkf6w
	 eEMGBVYdGo4Rb/1WFRsj4daR/oboJBYRrPrsO2pbz5SKDemFMAbGhvaLk/xeT3mXh+5lb
	 HH9lByiP+hE41iukH/nTSrcKNyKSPTSBz6dHoJQbkUqbbZIdcnRxiEiQ0Al7AZWMllgQx
	 tIBUAp4Sn0k7E60PIhqLpfnZKUk9K7Rox2/cwODbm8fA8F7no1foDA3VLTCiPmDNjXlJC
	 syE4oln2OTuUk1VioK6ZsmSqjlAwXwRH9HOWmmmESj8rRxWLF+qfjFLcb48HOiKmEgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827600;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xS3R6uMn4MFGUvGsFGdCK8J8e+dektBEJRGWs17ZdEA=;
	b=HP4RqWCn9juvzeCxzdufBIk6r6WtblERyXenydbJ1Cvh1nLKJm7htA2f3314QCZxFLmJ
	 QJsvghiEPkBCaIR9QvM4O1by2qcFxwLUwJl+4u9iIrdiMmUTgN1WHYDs8eq/kILOYc/KB
	 g6RkMynGht2/1vs9Xx01s+3UvfVRL/M2m7KQCXFtdgMGyB0rMGEigPvjVmU9/QHzUnekr
	 B1kSL9SuEOrFB+6HOjSPwXVZ+PT9+QyHi+628/aU2zLcmgFomwm8/GglYzP6Av9/4fS3+
	 IrXYZ3aSPM4m5wj/2smtfhsELcigqvsWQ2QeZ8r6238BvB8kIJuYaSaqpDzWwHnRtEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1B331F008B0;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827600;
	bh=xS3R6uMn4MFGUvGsFGdCK8J8e+dektBEJRGWs17ZdEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JH0JyhM25MNr7lrhbR6ux1QIUKE6fRraFAZTna9EDZgodrmB7lqbHV8ODqfAl0Q/t
	 Bfenr4+xekBrwdfTWc0JI57Y380Hal8NsyEovfiQGpf/FitCLQyuwLF19ivO4wNUIF
	 TtbZTHn/ewy/wHenzjm5AMZhuEJjShSoAvdUUBWhiKRJNZV9Qt+SfbjCj9bb+P3KvK
	 NNkyUKJMZSlPj6Ry/ghZzn5efyGQy/v2RN8sffV46d518frpssILmkd3+mdF6go/zF
	 j6LdemaeIXklv4UtVX0SarhVfmE4DsMfb+qMCBZhMov8/Ho0R4t6xErhagC1ayqpGO
	 tVmTTs2XbJ1mA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66CDC55162;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:50 +0000
Subject: [PATCH v4 23/30] libceph: support for EC direct reads in pools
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-23-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=5903;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=cvbDdK1XK9cMuSygBhFOe1K02rV6ma5T+zGqx0q6BG4=;
 b=oHAIKsdmCb8rRAvlM/r6STo7hy0ja9JRf4SWineSQ95YULn8Rcfl0vkA5ruUfgEt7jwe4QOb+
 zt4OE1zOc+NC8ejjn7/QbBxc7j3uvgcGLJhDzDXY1isiDVMCHlIN75W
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
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 101 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 93 insertions(+), 8 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 728712401b42..ab2f911c26cb 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1659,7 +1659,10 @@ static bool allows_nonprimary_reads(const struct ceph_pg_pool_info *pi)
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
 
@@ -1688,11 +1691,89 @@ static int ec_raw_to_shard(const struct ceph_pg_pool_info *pi, u32 raw)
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
@@ -1714,11 +1795,11 @@ static int ec_direct_read_shard(const struct ceph_osd_request_target *t,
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
@@ -2081,7 +2162,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			t->spgid.shard = shard;
 			t->used_replica = true;
 		} else {
-			int shard = ec_direct_read_shard(t, pi, &acting);
+			int shard = ec_direct_read_shard(osdc, t, pi, &acting);
 
 			if (shard >= 0) {
 				t->osd = acting.osds[shard];
@@ -3951,6 +4032,7 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
 	struct ceph_osd_request_target *t = &req->r_t;
 	struct ceph_pg_pool_info *pi;
 	u64 off, len, last;
+	int zone;
 	u32 i;
 
 	verify_osdc_locked(osdc);
@@ -3996,13 +4078,16 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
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


