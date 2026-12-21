Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871082;
	b=N8qIkL53HzWqqcs2wgn4r1+EvAammAK4IuaBhpsWlMCpprI81x+xpmZfNZrgNrGtm6kJ
	 2jFrZ/PTGq70w+VmTQXdYFYBLlb67AO0EckJJFsJ2m4QgxoIC/yIHuUB39b3bRn2SNOr6
	 u0sEpnIGsPcTKOH9gwe98+9iXREnuCpD2MpBm7F05eHE5gBwwn6ekIyb6LgxBN2Jw46r7
	 jv7TG7KvhQqCmO80UJ/4XuQ/lL+F8Zc2olevj1PtwqWdtQ6e655sNVXxkHZc4/3jdTGGp
	 PWYJ7curR0DnMlR/tccy31UTa92f5QUooOxxL3wUSM6D51ZyLFG/28gvaixickhubUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871082;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A7RZPcxyJhemigxChzYpPgnXtF7XUWkXU5R4NIKpwzc=;
	b=ve2ViPQDJ8iBS1haRuvfVoZfboZEfu35aW+OW+13MYBdVaJGas6It+FqmQY3P1mTWJ/p
	 dwclvVf5c8BFPdVoLADU2P6MoTVYTNcheea9fUj8NOKQVC+ICsxb+6X4zOe8flr5HTqDr
	 sjE8NzMgCdIAQwPL37R1rKCeSkdZY+A53snjNuEdCyAlhyLPAU2YO+nr8bCdN0PoFyeVc
	 jTzoVq2QJOkJR3w+2usLOk6t4XeR0DZV+YsNIjVVlG+zzV4vnKmkRv52D+q6JZRydudEK
	 uK7PtjKTkrkvsGxF4hVnLRUUyfEsFJukdZoosd7PkKPeF3L0cZVrfrbK7OZdj/RXDqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGQXoyLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D0C606A339;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGQXoyLf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871082;
	b=NN4ZjIs0p3oiOOAiQy4BtWf4J7giCW37LTVzM18bxDZd7LTK0Fc19hPP/2sisRphzbF2
	 GF2Nf2OonwaW3v9WT/3hnkO8jIf428VuR30HJNuIiqsga/3UZBeN7Ido12YYhfubGg/SY
	 NLM82yClP7rbviQ8Z8pIvB9Ymr9XrfkwR6SfHqB/Dcu/+r9e5xL6GemxshqiO7M37pdSc
	 cFK3hUo32oS/dYl9oDUSZgvgTc9x6njChlzD94MZ+te5OgX80mHFBUgM/ETOa/Fl/5wq2
	 nykZ6DPfDn162+I9+SvC+BMT2CYvbC7z1qNavpUQee8wY2UhjnI5q9h6CeRyRy+05Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871082;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A7RZPcxyJhemigxChzYpPgnXtF7XUWkXU5R4NIKpwzc=;
	b=tLpUt47LlkjQFkbyoarv5K7aImH18EPevUEwj1O4Z4E1fsW3MGl+K37z09aoEHaCNUqq
	 71VFrXxi7CAHiHz+eoFqhqKTHS66UK5dZwiN/tX+lMbC7LmiiVTbCqWB6PkfCLpZBGT9T
	 kyVYDxTUJhfb9XrCqVw/GU8Ht/W5euooI0JjVtp57cVHHhyV0VeehwENFvKDra71N9kIi
	 bV9wl2eWfjG5tweScSby2WOuqWeMjOU1yOnZfvh/iGdUnNXZJC0bD8q2R0kghfuJwPMbF
	 0xByWqOoqWxHUeN7cStnx6hY73NfgrxtsgyGQke+orMZW6t6Pff9V28ycU7QPgmQBow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4391D1F000DC;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871082;
	bh=A7RZPcxyJhemigxChzYpPgnXtF7XUWkXU5R4NIKpwzc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LGQXoyLf5LJ1yoTneDd/V0m7Qg4qoUT3QyG4xL3dKZ9x6p0Jm75wQhqrNvyU1j+Fo
	 j9BPxTr28x5EypPZIZM0YT/CuqR38n2krhzzFafVz/EfL0hhqsWFprhq7ZLmlsfme4
	 JUiWoaf5XA4pqG98vYuy32AmXBTYiBJn4MXFGryp6PnyhNLEbTcayRecArp7MS72x6
	 wLRFsxxBayQs9fWFfZFnEKuEoQ4/+0K4btekY5uGLqy2ATANZoSL6C1fAxhUPWfyR8
	 lOA1z+EVUZqMgT0TpUkR/meLNm7iQ31I6i02la4NjcwPWh7p8regbLqprzko0jQjcE
	 oZWDIqjmfbB6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5C0C5634F;
	Mon, 21 Dec 2026 16:38:00 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:01 +0000
Subject: [PATCH v2 03/30] libceph: treat a change of a pool's peering CRUSH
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-3-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=6773;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=0OYsQ7IqLCWBn2O3qDWVsQUmeNL4QLxEYkSm0KWYGWA=;
 b=Se32S3weZwRvqyxlDD4d3+fCFemXzvBDSFe9uen3SaGF7M2KUq4wLQpTWl7TnYYwxRyGjF4z6
 sfTN/d80R1wBwMmBJ9ZO3r0hrd2RkbnDNh6Gr1OFcQhyF/kIMWipYo3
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

Tested-by: Xiubo Li <xiubo.li@clyso.com>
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
index f4ac215db9e7..a5f003a2dfa2 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -453,6 +453,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
@@ -1705,6 +1706,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 &t->peering_crush,
+				 &pi->peering_crush,
 				 &last_pgid))
 		force_resend = true;
 
@@ -1738,6 +1741,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
 				 CEPH_OSD_FLAG_LOCALIZE_READS)) &&
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index d8e065e83203..9cadbafbee4e 100644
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
@@ -2403,6 +2443,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  const struct ceph_peering_crush *old_peering_crush,
+			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
 {
 	return !osds_equal(old_acting, new_acting) ||
@@ -2413,7 +2455,9 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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


