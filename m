Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827593;
	b=CurOcUDT9RtTpql32Tf7Gas5kvvHjDE5EuhblPkmnAXjUfy97zdfS4/r9zHy7HxzlTwj
	 839ERvhK/IKIdMtpDs28Qs2URhv3rEzaZKBoECu3OXUAFAl2NRH4ZwQ8C/k+wpBUw7W1G
	 VEKPrXIA8gMkyizxQ4GYN8dcBHYa+xNFFqGipwjGUiXeVR9knd78rLffeHQxcKnjS0A7g
	 0gt+qUB88sW+AutWflKvvnjoLp/9N+UA0oBAu5J5m1azKKSZKRyt24OOSP+AwfzK2npNt
	 2hnIMvnuDsXBSNCcEF6Y2rfP2ITjeQVwdWHS5UwjYoEIcOGaVzU2kRmrvK+mXHDqf1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gE01RL27/orzAodawiI6LeDJoIB7YyXNUaOdZtmryJ8=;
	b=eu00JCl/eyvZIZkSoqj+ovgjEg2+PZVlBCqZ7G4U1sQBjtYKS2IhmF5CJv6jJDWSEZ4p
	 r0FtIExeXyok8+6gsWozf+4b38yTAvZHHVfXKCRM7UXeX5zJQwCwt9i6V6NYD6VASfBb7
	 eS86QpwU+9LFJWOeVxse37ybQQ8P+dC0R2mhdPx90K1XM+SEAwp/CplUgudhH+jr4Kl3A
	 c8ym6JNH5nPdNuk38/xNGNGZo0mOIuYB/ywkU6fTnQUK6Mr9s5t7PfD7sGkUdkgMdeJt0
	 8Jpil7U04FVpmc8sW+SArvIowpZqj1AdrLizjig2oie+y1t13mBF1iuRqTL+u5UxbSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfjtcQDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C04606A6AE;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfjtcQDR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827592;
	b=KiBAGaNzfHfhhRmyqz13gBUZ8QPa9UABFCf4/hViM3q4N7dV+htfHSPhP5dDiSaffUtU
	 RtN4qIdWYihjLAaD2QnsqS0oT171WGqeEFDwjpwm3Twsety8ThEH/3iRFKmIV0pX54RSL
	 ya7JRWluAhriAYdFcfdPdEQ90GtCMMx6FfKpajeYVGYi8XPaHGvIAIwMFFBlfZZzQPUce
	 OW3WtxFR4lYSCSZuEWBOcJUGk1DMblblKJs7RTxIKbi6sYc52LyicHl883DDYvtSDzjac
	 zzVTlJB/clNqEdjhMbE4vkc9r9ZHXeq0mnxzDu8/2UhehYm55LDsyu1yVwrXBKFx0yA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827592;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gE01RL27/orzAodawiI6LeDJoIB7YyXNUaOdZtmryJ8=;
	b=Y18F353bQ/me8sSPSU9h70/X/knMI6mUpQ1GhO2IlqNh+ndOZEKYUEKlOsHMbLC/UteG
	 eCburNRS8WGorx5TKtXMcgzicjqH1/9vMdS6YfY2uTuLrzl5XGmbcuCnWtb71UB2ecA9H
	 eQ5CFNKCovbpUdJ+QiGXyuHE9PEp5X8YsU+vm6txMo5dJeKWAgCkbqP3VTRLBa2e/07TT
	 qx8kMCpvBMvdDF1+7wNC14/8CdPM4mZbqdF7OlqZXkmuieuyyaXlZlmqxlzk+tRK64mpP
	 2J0JvKPhDGmyPcip81sbKeBKaqQi6TX3Ikg2oqwxzjh6Ew8JRoQgeN3N4y+t5XRLhig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F30A91F000D0;
	Fri,  1 Jan 2027 18:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827592;
	bh=gE01RL27/orzAodawiI6LeDJoIB7YyXNUaOdZtmryJ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CfjtcQDRtCFVLJJw7afDiTglN3ps2SjTrIsmZLxpdJgNpwoiu/QNFhkMt4PRX/Lb+
	 0vvyG7xJE+NsUw2OuDBBiGINog0L0MJ3ltSUIdkhwdTVUzZ/IpUQVpqPA769lrHJCp
	 thABBWjiC/Q7cdGGao/T0NZsRSuLmDdGyBsirfYMc5q+t3BGIVdDuvYLlAxt681ayh
	 gB58NSm0undblo2fuaeTBzdGqqQVDNH0PVa+VOGQpeqtCyTgFvx/wP+TiIS/miw+4u
	 5LZnAaihei1944R9u0KAV3Oaau8hwPh2s0gHAFSJKWzX9a568Z3I/HJ06LZVESrikC
	 Lf3bFygnCtLmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C45E55120;
	Fri,  1 Jan 2027 18:19:51 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:30 +0000
Subject: [PATCH v4 03/30] libceph: treat a change of a pool's peering CRUSH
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-3-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=6817;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=iJICJ2h1i6ttaJNNSnngISh51lWf7RP3Kvl2yCm33oM=;
 b=nwsI0rdWi6+NzOk2bo+e/9wyG/CEOx1wcSPtSDcGNDmUqIb3Y9H4/YQ6ohabyH2yXArAixbec
 mnpqTf6DSUfCOOYO8qUeyMDjt+hfr3RDWsQRaoZi8vvw9GsUzpHotLN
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  1 +
 include/linux/ceph/osdmap.h     | 14 +++++++++++++
 net/ceph/osd_client.c           |  4 ++++
 net/ceph/osdmap.c               | 46 ++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 64 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index c65e9a2e4ed8..6c09c6efac77 100644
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
index 0644a410b4c0..bdfb79d91c4c 100644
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
index 5b789078f720..3f6b7582a5cd 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -454,6 +454,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
@@ -1719,6 +1720,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 &t->peering_crush,
+				 &pi->peering_crush,
 				 &last_pgid))
 		force_resend = true;
 
@@ -1752,6 +1755,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
 				 CEPH_OSD_FLAG_LOCALIZE_READS)) &&
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index f7af3cf164e2..bc3e8f922f2a 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -966,6 +966,46 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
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
@@ -2402,6 +2442,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  const struct ceph_peering_crush *old_peering_crush,
+			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
 {
 	return !osds_equal(old_acting, new_acting) ||
@@ -2412,7 +2454,9 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       ceph_pg_is_merge_source(pgid, old_pg_num, new_pg_num) ||
 	       ceph_pg_is_merge_target(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
-	       old_recovery_deletes != new_recovery_deletes;
+	       old_recovery_deletes != new_recovery_deletes ||
+	       memcmp(old_peering_crush, new_peering_crush,
+		      sizeof(*old_peering_crush));
 }
 
 static int calc_pg_rank(int osd, const struct ceph_osds *acting)

-- 
Git-155)


