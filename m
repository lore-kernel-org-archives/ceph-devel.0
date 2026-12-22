Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955792;
	b=SbzCuedc5XC1oQKlizugx9Re+roIFCoWs5eXRDGx4X05wcuzZJHYzj7H2ZIheNUutOwM
	 VwRkWySeH5TQ/8uSIKAXgGR7idR0Kcf50974fzDk2lmrmIerlZCTfH1sDBhy3ROYDAD6Z
	 EBmm2BAIBSUok+D5VUmO4Sd/YRYZG4TMQlEqOHJ/j7Vr8OO8aoPOnHiUxA2km699RlJgm
	 QpKD5p1AMKjNzeRLmphRL/nrBrO4fIMw+wzgTa8R6TWmtuDaeOC3UVFI7WeDoAxZZqWHR
	 FNd37jXwp3kZsA+foAAnD4Vq8jsH3BWIQfAaMAf+1TmKqzzW2e8maobYnonbA9+9eeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cXWGpIil2x4CWWhIidxYxg/NFncJc7h0yNEAldu4jvE=;
	b=JAM3Oy1OB+QdeFItPjekO0eswVcRboblp0+Y5NOLqV2Plk22WF8qGNoyk3YRfprBaGgy
	 QtrTro9mfZW1RMXMsC0qQ8z1RW0bPTCEtfbTw3q9s71mi2V8M1fAbNbdlIhxuIy+RpknN
	 gnZZtwx8RKxFFonIPFwo4jYOTiRHEh8lgeruCIB3o3SObvEJ+EDK/Z5aGGC/LCGVSBT/b
	 rcNFlJEBx2UswjUBPyV4ggJP4WyIbE0HY7crzUnLeL/JH5tI4+/DKJcYfKCQGxp3Bunpt
	 h674DxkxmcJ6k5CFrFtUG3hB/fPuZbRcNYT6Sfd6T2MbcFZ+hnqH+YzI9H4HdhPrXEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0kwlths;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EDA606A6A0;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0kwlths
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955791;
	b=w4Zaz5WX3I2ElgtxHI32l8jkLSYrq7+hfR5DpQnyKK4yANHfnQ1imsLSjn/e4YwQNDG7
	 dd+GLK+5tgyo/sk4vIWqW1wrEoyrAUAGSt/5sPu7nu2bGcohOCfwPat7blzzky2eAWzsp
	 hU7nRz2K08EZYq7Lfqphlz+BCc0xptQ3L1nOCKVemxR/p3YhGoiVRKiq0fP0i+rxwVO6Q
	 ZIV7g503z3ROmSG1EK/GyCSjU74cnfXkfaf3JAakIGyws2dIkB77CvE5NnX2kYvXXmKw2
	 RcOKTUvuzcWkfOE8rb0xFgrTpGMkX8rkyFsnYpQBIV3hsrklA7j3NvyLY68hWf5ULfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cXWGpIil2x4CWWhIidxYxg/NFncJc7h0yNEAldu4jvE=;
	b=EDzXhMRiHWBB2Fxr3o9maaIYkBK9bmjhH37OvCqnJeTysAB1qXmx1/51dwnUPIwh8OZZ
	 DIFDFBSKtBJ1OmFK8L3iblDgbwgo8u/pfRsPDZaMfswZwddycygRNFHtrz4DPkLPc2aek
	 YGjTa7WPx/H5gK1ujIDOolj1rxY7Q9Bl8zIiTU9Gfkh/+KRFSOA5f0TrcIfYzXI0tQ2fp
	 H/Mu/XCSJ8EIVL6UTxJUBPeAbCyaw/sY5qK5z3mqLcuBKfQz6HyL/gazDcru1bvTGMGMU
	 ZdY5dTCMHUi9VooMVYLuH+E/QU9XwKqfkQnrkGWwFawROZziel4W3mFHVZEVoMZovnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B902F1F00AF6;
	Tue, 22 Dec 2026 16:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955791;
	bh=cXWGpIil2x4CWWhIidxYxg/NFncJc7h0yNEAldu4jvE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b0kwlthsylumir7EHjKKhQZ+4ROjFCf5RZs+xtKPHcYAGGVavhwcYHQcvi7HI+EyL
	 d44QfG/vosFMxOAFyUj7RWBzqb75xSWMfpdCfeuJetp2jzGGVDZ41QZfFiZK3yHxaG
	 NnICfs18tbVvAc1y4jbhMcpTS0qfx8sKRMk2fDiXy7vv0hPM5RrYP1mvVDSMKurCJh
	 ogoflrMl7oL0+VC3hy41btIAyJIuyO0jndc2BkV4SH4Sn26NGC4kh54+/ZjipNO1fP
	 WTVH6+D+EKnU28cslvDs3IMeydsmyt8OQUhec2GKoIxE3i1O3GhHBgFjOdi02i88Uy
	 pc8oiM8c4LFPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 374115689C;
	Tue, 22 Dec 2026 16:09:49 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:11 +0000
Subject: [PATCH v3 10/30] libceph: treat enabling EC optimizations on a
 pool as a new interval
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-10-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=4664;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=UzDY3cvov6uusG/y1HsCepk9oo/fl2aq1qerZM3R0AM=;
 b=RjczWw7c+TvMzjusRnRa40Ro2hqOfV/MkJtQzVcwWc4BNtuJgrk595Wew8sFNddrUixdYE9F/
 aC6x5wX9Y2ND7orfXvALruVF1aOEbWYioAc6LW88Rri55tv8gLHp7zo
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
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
index 20061559b1f0..78800994a383 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -323,6 +323,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 234bde5c667e..953c3c722b49 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -453,6 +453,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->ec_optimizations = src->ec_optimizations;
 	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
@@ -1653,6 +1654,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
+	bool ec_optimizations;
 	enum calc_target_result ct_res;
 
 	t->epoch = osdc->osdmap->epoch;
@@ -1699,6 +1701,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);
 	last_pgid.pool = pgid.pool;
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
+	ec_optimizations = pi->flags & CEPH_POOL_FLAG_EC_OPTIMIZATIONS;
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* an OSD drops a read that it got as a replica in an earlier interval */
@@ -1717,6 +1720,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 t->ec_optimizations,
+				 ec_optimizations,
 				 &t->peering_crush,
 				 &pi->peering_crush,
 				 &last_pgid))
@@ -1752,6 +1757,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->ec_optimizations = ec_optimizations;
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index f625c0e5cfcd..8eb3f2eaa4d5 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2652,6 +2652,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
@@ -2665,6 +2667,7 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       ceph_pg_is_merge_target(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
 	       old_recovery_deletes != new_recovery_deletes ||
+	       old_ec_optimizations != new_ec_optimizations ||
 	       memcmp(old_peering_crush, new_peering_crush,
 		      sizeof(*old_peering_crush));
 }

-- 
Git-155)


