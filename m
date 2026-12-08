Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705535;
	b=CB7ed9MVcDEMdcb7JLL0vnzOTOHNd3Z+Etszbg6YotDI0sAtjFkSGANou8Wbita6xW0u
	 IZ09oVnRvOoJkPQ/tQhr1m0xoeMlEjq4Ex5T62RXv9b6Vd/wijtNnSBwYCweb2+no86MA
	 NdRRRyp/7/w85cDcpw3IK4rHoRvVZBbD4armkkfUcxXC0BSRVNpBkb+GC+JOWXXGOn3FN
	 XUwSmb41JwDfNoqefWiQjcgaOb1Y0coevGGuwnVHLgq0uiN8D61OKdgRmA5xvVF1ouThz
	 zZzs+uDBV4aUvAbbqnT2+aE5XGjfeMAwNPJJwn8FtuH0/9A5ukPTBdkkCU9t7pBai3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705535;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5EC+6uISttsvDFvc3L3L1magOq5Xv2XiEIrtb0w2pkQ=;
	b=U+gbx/CV+VRZcDJlZrAHYp9CWRncJfeXMrQqIqWqaGH2XNt9WSHxEmi8kSK3nQQlSMDr
	 vLD0shP6xnExzlbewgo+JpdzmKDtu5MXn4ZDCEKKniv481TXVwQAW3Q4i9OqCxy3oh9Qk
	 jYIlmemwX80z6W6I6CSQBX9U5D5n7IEbPP/RT3U0C4smYcAPd+gtnOhqJ7x4IZSNKtu1h
	 YHYidYyoKPVwBKc52lS36kPouLoxbENCwZQ4vxlDh3NRav0ZSnOruzyGArs6ipm/himor
	 gv6/NVEJcvU7AmG7m/C+T8FHsyBkeulOBV9EjKaDaM0JnDbpqpLw9APCWtijaB9J9vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZtB7MaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0494606A338;
	Tue,  8 Dec 2026 04:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZtB7MaA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796705535;
	b=DLvkogpBR7J3gRe0rSALP12/DipXRO3Chwk3ht1FZxCloh/PKYA2W4MprlluLOfYgKHI
	 52zBaNkTA4bpwN/JgnFH7rPl5hAh9ACovlNB+zDNKdCHmYUFy6KD3/l5wTqMRy3SwFLQy
	 yMFVSqbcJKYV7raqqnXYUATAuX2eAG3MeyV4S8TzEVGS4SsVSwrsJEj3+cN5s6C1130Lh
	 JfWLgDS5zM0eb1OgePMQEidXhna0zEGxR6EiBnlZcuDwxGvg+uvWFZd22h0F2ZPHTQd7v
	 MgjsEsC41eX/RrxPfWRpNWTVfB3WByfrsCzLOYu8BZoUCz4USCES6kFq6J/wYzXnYLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796705535;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5EC+6uISttsvDFvc3L3L1magOq5Xv2XiEIrtb0w2pkQ=;
	b=nD1lh94vlG0gHh3QTT8Iq3c4pd5ZBve0Qmo3gA7jZx/sAXg/4CKv+1FAVDFVj7Ma2rKF
	 lfsx3dNCOEbr2kLeTxoMOLMZ0/XNtvVzKTuAuPHpQ24ZwLAkBPC5VuawtVlPW6qrE8hsn
	 uOwC7nVbgOftzpWRUkTIwsS5hiiG4ZpGgwdWPEfVy6f/WXBgSyTk2HwfQfhUTCnMM+Gd3
	 xdtIYrNNKFdVvKVIn9nz14KpuHbZXgztJ1H3aSGtwP6Qdu4oQQVPfbLi3UD4/uH4XmW4v
	 DIe7sxO8cTU20mj8ZwI/8LDThwmiSRIvzMWCznZDb+kKjU6xRQCAdlYv/oXF27fH9Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F5BB1F00A04;
	Tue,  8 Dec 2026 04:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796705535;
	bh=5EC+6uISttsvDFvc3L3L1magOq5Xv2XiEIrtb0w2pkQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QZtB7MaAGr3uSe87etnA/zleQPfLjEVLTISRhoZE4bF95p/qfen37wTUic/jaRBRR
	 1b0kusDUDkNkYG8LxHzn0a7QB3I5caH/YOqvn146qLapfgsce0gdHjXTygmzxj9Tb+
	 +jhQnvC68ZTrW8IfkZuskUqoZvUCHFsCPNABDTK1gHqn6r1aeB6v0CMztCKGO0vAJH
	 vLa1fGfQIQKhxO/Kgrr1/BdSLpcn7Vb+vRBMzcWPVj1GjXfKcOK7pEPH1LJaEPvfpm
	 sjD81mt2I+pM2EZ80zvw5dVZMMjRO0DB9fmyOIQ0VW3QHnHwpXnafONSheG51fHixL
	 67vFgkkPf7TdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DBEB5113A;
	Tue,  8 Dec 2026 04:52:14 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 08 Dec 2026 05:52:07 +0100
Subject: [PATCH v2 2/2] libceph: re-target OSD requests on PG merges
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
Message-Id: <20261208-libceph-pg-merge-retarget-v2-2-7ea502e5aad4@clyso.com>
References: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
In-Reply-To: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?utf-8?q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705531; l=6689;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=YWjoY5jWxqhUIiotyCrgN5Fb/B7zwe/A6S/Pdv28YbM=;
 b=02MgdEZ/z/GlljMxG5TAnJkdEEKQt4Cupl18HoypbLhBvANOw5Du27tw7QGKu6I4b6hHQqkzv
 ZGLoenSJldYCMoqJIM0ORRtg+Mkd5SqcLnMS3FcE7hqpFsN2AEPzZIj
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 8bit

From: Xiubo Li <xiubo.li@clyso.com>

calc_target() only recomputes t->spgid for a regular request when the
primary changes, when the epoch being processed is the pool's
last_force_request_resend epoch, or when the request's PG is split.
A PG merge (pg_num decrease) is not detected at all:
ceph_pg_is_split() returns false when the new pg_num is not larger,
and ceph_is_new_interval(), which compares pg_num, is only evaluated
for linger requests.

The monitor bumps last_force_op_resend_prenautilus, which is what the
client decodes into last_force_request_resend, on every merge step, so
most of the time force_resend covers the merge.  But it only fires on
that exact epoch, and it is easily lost:

- When one MOSDMap carries several incrementals, a request that is
  re-targeted on an earlier epoch is moved to need_resend and is not
  scanned again for the later epochs of the same message.
  kick_requests() then calls calc_target() once more against the
  newest map, which is past the force resend epoch of the last merge
  step, so the merge goes unnoticed.

- A client that falls far behind, e.g. an idle mount, may get a full
  map and never process the force resend epoch at all.

If the merge target has the same primary as the merged-away source
PG, the request keeps the spgid of a PG that no longer exists.  The
OSD drops such ops, as it expects the client to resend them to the
merge target, and the request is resent to the same OSD with the same
stale spgid forever:

  REQUESTS 3 homeless 0
  260  osd1  4.173fada4  4.24  [1,2,0]/1  [1,2,0]/1  e451
       10000000231.00000000  0x40001c  12  read

while pool 4 has pg_num 32 and 4.24 has been merged into 4.4.  This is
easy to hit with a mount that stays idle while pg_num goes from 128 to
32, and then reads.

Do what the userspace Objecter has been doing since the merge support
was added: treat the request's PG being a merge source or a merge
target like a split, recompute the target and resend.  Also count
merges as a new interval in ceph_is_new_interval(), matching
PastIntervals::is_new_interval().

Cc: stable@vger.kernel.org
Fixes: 7de030d6b10a ("libceph: resend on PG splits if OSD has RESEND_ON_SPLIT")
Reported-by: Niclas Müller <n.mueller@mueller-it.de>
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/osdmap.h |  4 ++++
 net/ceph/osd_client.c       | 13 ++++++++-----
 net/ceph/osdmap.c           | 24 ++++++++++++++++++++++++
 3 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 5553019c3f07..0644a410b4c0 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -272,6 +272,10 @@ void ceph_osds_copy(struct ceph_osds *dest, const struct ceph_osds *src);
 
 bool ceph_pg_is_split(const struct ceph_pg *pgid, u32 old_pg_num,
 		      u32 new_pg_num);
+bool ceph_pg_is_merge_source(const struct ceph_pg *pgid, u32 old_pg_num,
+			     u32 new_pg_num);
+bool ceph_pg_is_merge_target(const struct ceph_pg *pgid, u32 old_pg_num,
+			     u32 new_pg_num);
 bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  const struct ceph_osds *new_acting,
 			  const struct ceph_osds *old_up,
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index c3c1c290f14e..adad50bef296 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1610,7 +1610,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool force_resend = false;
 	bool unpaused = false;
 	bool legacy_change = false;
-	bool split = false;
+	bool split_or_merge = false;
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
@@ -1689,9 +1689,12 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			ceph_osds_changed(&t->acting, &acting,
 					  t->used_replica || any_change);
 	if (t->pg_num)
-		split = ceph_pg_is_split(&last_pgid, t->pg_num, pi->pg_num);
+		split_or_merge =
+		    ceph_pg_is_split(&last_pgid, t->pg_num, pi->pg_num) ||
+		    ceph_pg_is_merge_source(&last_pgid, t->pg_num, pi->pg_num) ||
+		    ceph_pg_is_merge_target(&last_pgid, t->pg_num, pi->pg_num);
 
-	if (legacy_change || force_resend || split) {
+	if (legacy_change || force_resend || split_or_merge) {
 		t->pgid = pgid; /* struct */
 		ceph_pg_to_primary_shard(osdc->osdmap, pi, &pgid, &t->spgid);
 		ceph_osds_copy(&t->acting, &acting);
@@ -1723,14 +1726,14 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		}
 	}
 
-	if (unpaused || legacy_change || force_resend || split)
+	if (unpaused || legacy_change || force_resend || split_or_merge)
 		ct_res = CALC_TARGET_NEED_RESEND;
 	else
 		ct_res = CALC_TARGET_NO_ACTION;
 
 out:
 	dout("%s t %p -> %d%d%d%d ct_res %d osd%d\n", __func__, t, unpaused,
-	     legacy_change, force_resend, split, ct_res, t->osd);
+	     legacy_change, force_resend, split_or_merge, ct_res, t->osd);
 	return ct_res;
 }
 
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index a946724d4ef7..0d418af9c5f6 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2358,6 +2358,28 @@ bool ceph_pg_is_split(const struct ceph_pg *pgid, u32 old_pg_num,
 	return false;
 }
 
+/*
+ * Returns true if @pgid is a merge source going from @old_pg_num to
+ * @new_pg_num, i.e. it doesn't exist anymore and its objects now live
+ * in one of its ancestors.
+ */
+bool ceph_pg_is_merge_source(const struct ceph_pg *pgid, u32 old_pg_num,
+			     u32 new_pg_num)
+{
+	return pgid->seed < old_pg_num && pgid->seed >= new_pg_num;
+}
+
+/*
+ * Returns true if @pgid is a merge target going from @old_pg_num to
+ * @new_pg_num, i.e. one or more of its children were merged into it.
+ */
+bool ceph_pg_is_merge_target(const struct ceph_pg *pgid, u32 old_pg_num,
+			     u32 new_pg_num)
+{
+	return pgid->seed < new_pg_num &&
+	       ceph_pg_is_split(pgid, new_pg_num, old_pg_num);
+}
+
 bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  const struct ceph_osds *new_acting,
 			  const struct ceph_osds *old_up,
@@ -2379,6 +2401,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       old_size != new_size ||
 	       old_min_size != new_min_size ||
 	       ceph_pg_is_split(pgid, old_pg_num, new_pg_num) ||
+	       ceph_pg_is_merge_source(pgid, old_pg_num, new_pg_num) ||
+	       ceph_pg_is_merge_target(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
 	       old_recovery_deletes != new_recovery_deletes;
 }

-- 
2.53.0


