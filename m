Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823666;
	b=OrjpiPlsNvt5zw8mV6V8oyQ0I7mHRkZVWPv8yrr7OBGNqAj8ZvA88zO9Vj5TYY4X2/tc
	 w1Bi2yMnsIXFe6h+W6mWIebbnTyy9X6AgfUTNVflfouJ23SaIQKeHfMx1fIC3+1/XlteQ
	 zF84Vpf44UqapEu/EGg8YLPWkKPAcU5RhyXFBHVAIK0UWhUFOr8ky476snezpKJrA/tM4
	 vUFAFb+3Zbn1AIFPq38e5K+3BxmkPqigQuCCaPt2rITmxo1Byt9oI5bIMTUB1Lz+MIxoh
	 Q3W1y2PwLiN3GK29185IFLQjZmokFFSWTmtmPMTzGJgKFbOu7UBRgY9HjK4xfUO4vDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823666;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gRnOql9dqhws18E2zKoIjm3rtvWiKgp2Y5dhPKBOEnM=;
	b=sLKa01GGVgWjroIgZau+o0XHc4MIV5n4S6O92+zrUTjuz0duaEcZbml9BkHmTDm3uDXV
	 ryKGLDb1gutJeX1ESIBT0zxuRgHzV9BDoXnCCfqYsy0M3ZrM+OAPk4DLY+CUw0qXf+a/8
	 WumLJT9lXhXnnRxzKqwj1V6G2xyWPWPsJYAuXNbaLAnursObvnWcUrkU82j6323sG8vyt
	 IV4etOYnEFthEXTjnDizHMMsmC3Z/NMivbqW0NnO6X7IcfN6DisDLlsbHgYUpsic1XA8X
	 yRzZO8gEwG3ZFl+slU8qWhwsijsxMbNlxTUvLvVC/gXh8lMmiss23HRbfVEDkbmOy/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itL+Vxuu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C7260A263C;
	Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itL+Vxuu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823666;
	b=oaooPSODxpPyE2xVU4+RILsKJCPFZkvtFLjCkV7+jXP0xMHdUkkLJ/AFxSCf4ZrAd1c5
	 Bu8XzNsjzvhrm06V1cNXzAKYhb6OBxjKjRXEMXAcM3TEw1tRA4O8x5jHnNn3VvSkCA7LI
	 CbfbYXEfOuooY4ZLScchg9ChSf+bL+tMfLy6Q0j6jAyI2EKntsEj2d0ZTcRFgMkUUVd0v
	 LHTaT34d7mlwdqP8/QMGUc7cJD1ThihZb9J4wGCyJZ5diTNCeSfWlhWu7eu+It4ajwGq8
	 iGADiXtKCsutR98AhHbZ0jYkpMEsCUGehV7/vQofB07g7lgT28hprBoOvMAc3cgaWiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gRnOql9dqhws18E2zKoIjm3rtvWiKgp2Y5dhPKBOEnM=;
	b=ZlklqR+M0cGQFkIRb3/L3ZVh6awd/wN5ZTtRe8gNvN4Nn0l0ksHJHjvqbAiKKc2gjxtd
	 kBmoT6D4SQP6AcoXxYyws+LfHPcz+n9tc3WJvjS3oeG8u0dC+eVX7CrvNdCyb18ErFp0G
	 QZ8nRk1BBU6jUBAPjAKyxGB4hoCde975P4rNeDSd9b7g9OcGwTEcAX4HPNWCl4xUF44gJ
	 iZ+BKCF6XXWHB1VvFotRBhpqCKQ6y0lndhq5SEMSvE4NAbw3w2kK3VJKSeJBuUouJyXRQ
	 rGtuLuGOl4AoBPLu4EtGtCKSmZKGL5VVq7wgKCQjJRiDi8EF4wdkGingUpkW9jW1OHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA3121F00936;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823666;
	bh=gRnOql9dqhws18E2zKoIjm3rtvWiKgp2Y5dhPKBOEnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=itL+VxuuAcFjszI49cvjesDPr4jVA95WmB+RtfM/vC285OHsx2FTI/tgeA32aKKKc
	 eCSTfl5bBcpCGf7NA/yQh7/t0djHpMIjCsCN9SnhT1pD+sFELSRpLRMkc3D3sY6J7p
	 Wjd02PBgvuQkplZ1h8u84cXk4WOSeeDXO1mfWCT2ScIhy9jQErGTQZ8t0w/zPBjjIr
	 PE8h48R3D/mpDVDevtWndqZsAzMsyoARorzQFhEyCJUi7Edmz/pjunR1ymjdjN9kUc
	 Yd4KJcNe/nuUXlmMsDYeQiyWmhic6i/tgr7xKOVIuox2nSrNDs2ZAXwS4yc1nTwDxP
	 FCJA6XUb422nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D2825198D;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:53 +0000
Subject: [PATCH 10/25] libceph: treat enabling EC optimizations on a pool
 as a new interval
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-10-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=4571;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=E9s7b+HQ7diErZ0qgOzqZtedjX+ZAzJHHnQlNtjkjpk=;
 b=DFLUgPKc0pMkjgm4l8jRrl3ReRSXKlbieu/89bIhCth701UE2RDqEQu08GbhfmxsnVtGRZ9/h
 iU4zziyGj7yB3bx+zVu9NuWx1OMPHk4klP+wa5IzPVuHu+GyDlFY5tY
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

OSDs start a new interval for the PGs of a pool when EC optimizations
are enabled on it, see PastIntervals::is_new_interval() in ceph.git.
Resend requests then, as for the other new interval conditions.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h | 1 +
 include/linux/ceph/osdmap.h     | 2 ++
 net/ceph/osd_client.c           | 6 ++++++
 net/ceph/osdmap.c               | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index ecaffed2db45..7b8d3df2081f 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -222,6 +222,7 @@ struct ceph_osd_request_target {
 	int min_size;
 	bool sort_bitwise;
 	bool recovery_deletes;
+	bool ec_optimizations;
 	struct ceph_peering_crush peering_crush;
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 63c2b3ad6fa3..f056281b137a 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -319,6 +319,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 46e5ad810a85..102a04f920f0 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -452,6 +452,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->ec_optimizations = src->ec_optimizations;
 	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
@@ -1625,6 +1626,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
+	bool ec_optimizations;
 	enum calc_target_result ct_res;
 
 	t->epoch = osdc->osdmap->epoch;
@@ -1669,6 +1671,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);
 	last_pgid.pool = pgid.pool;
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
+	ec_optimizations = pi->flags & CEPH_POOL_FLAG_EC_OPTIMIZATIONS;
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* an OSD drops a read that it got as a replica in an earlier interval */
@@ -1687,6 +1690,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 t->ec_optimizations,
+				 ec_optimizations,
 				 &t->peering_crush,
 				 &pi->peering_crush,
 				 &last_pgid))
@@ -1719,6 +1724,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->ec_optimizations = ec_optimizations;
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index c93f3b6b799e..fbea9630cae2 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2621,6 +2621,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
@@ -2632,6 +2634,7 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       ceph_pg_is_split(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
 	       old_recovery_deletes != new_recovery_deletes ||
+	       old_ec_optimizations != new_ec_optimizations ||
 	       memcmp(old_peering_crush, new_peering_crush,
 		      sizeof(*old_peering_crush));
 }

-- 
Git-155)


