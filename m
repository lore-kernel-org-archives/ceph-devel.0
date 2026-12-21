Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871094;
	b=FHVGTZ+5y0Aln/TzGoQRXy0CrOxbFz7Vlkd1xbYy8mYFJzwF3Cu9ZwUgGmNfhYfmBx0a
	 rrzWarFObmmD8nv50pNnq4M48F94G0lW3h8VQvxqS6hb5BnnBqXzrA98wmhM0ftuQw9Pg
	 /C9r1pTnJ8zLO/7gw7OiTSn4Mx01tU1xOe6AxZeh1LPgjixOFC/KQzJHqAkUY4HK6tmw2
	 jS0SBagQQK5ihYV+g7qF9tt7Hl9Y4W/3+sIbDV8eGYRD/mfb9phUDkhpLc36KR5Zs160y
	 h7U3dI1SX3Lac+L3FONSAAWXNWZqkLMWn0XmvXkW4PAVm44/xDXLILNwuavaXhUT+OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871094;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qLcHdozINGLzKU/ojrkbbocKGthlp/WvahdyTFaUYp8=;
	b=hGIro0sFRoYOdylb+ZuogfM8xPQGv+hOs5J4fQRvyKBC4jydTztwNfZNEgdAZ8GwofFs
	 8wU/IR2o4RfvuU7BNkXwOHPXs589Srz9rax1Xbse7r43/LjugvldKCeffyDuWqWoYagIu
	 qbxZjJJvAKDIF+yUCHoHuRSJPqysIzfSnj8efv3g8SmixB3TgmsRdYdwTmoWqDHHNf0sy
	 M1wftWa2gzSyHG1Hlz4C8F7lZFJKpSUzGDU1OCweV7dd504xBAYBizKc4HE1MSnwiL5hz
	 EZW+Qf9MrFO0/EfqO4HFfAksr1Wqco7rOyF0V4MrjKRBFZ3tPSkzhplZB9uZUkKt42g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AH07/v+0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA906606AAA5;
	Mon, 21 Dec 2026 16:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH07/v+0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871093;
	b=LCbk5h4C22mUVUKHN9OsYRcCGnvXbhwGPm5lOaRg5xNcxcQ/s+ebPcjl+MQ+dRdRwdap
	 /bBgQzxuFWAj2kCJuAifkpSoowvTjWGjXWJ7GbNDZYVJA9RZgHj34q+yqdkSRrYWCidEw
	 i5eZjQJ/R25S1iFdej/CPN40JPlpaIEGe9Yly5eH1Q3VbKYyDNshOx78Hy6wcqCob/B7B
	 1HxghH7KqVi3+1vaS+TzkRqDj3KkbgkSpd3LKJxghBhcYnAouNRsZV0RT8/uK9SIraksx
	 cfWe9rGBAcXYzaUsh5qclsSmIcxnjnurhwU+pvrryICV2weqrdqxfNiFNCeTMXN1klQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qLcHdozINGLzKU/ojrkbbocKGthlp/WvahdyTFaUYp8=;
	b=F3NEb/hsjRvMEdXzJKLgMhUVdIIPBVnGp9gsGYi0VVw5l+Be6tgvVW0u94IkZDVLv6Y6
	 dLVKw+fmPL9BSwGTTmxaEpUJXXzw9pYOkkybVVO1dwYR4o4d7O7k7/nWkjp9mILqqLNv8
	 eudOKfgTo0IzufD1D/pkKb/ystpwZWOFb0ThY2XmhcxLOfyqmOO2dtZcguccTV4wl9R/V
	 dCLsKiAYkgr6TP/cY/l2PfBjY0H6kD9OtvxuPvWYWmIojH6hOONxEUVr0ejla+dungqvQ
	 YcQem4kKhuRW9SI28KmY3N5kFtjDZccO3uXBh0P3UPwsQ6Qoya22LHxMNXUWFynb0JQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 421D41F00AE7;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871093;
	bh=qLcHdozINGLzKU/ojrkbbocKGthlp/WvahdyTFaUYp8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AH07/v+0RVf53mFGOhbbbLf5BqxEC4V7945XIxLaTiGxADL+JXpzPG8ymm/ROme7b
	 o2lj4oVavyj3OG4Ic9ZrE3WpD5MpDPxroVcT1JndugwvRgxCry4WrYjt3UhJOYT0YF
	 R5r6hr0YAmZzTjqck7QqYC8crTJSW8E1Ddmq7pvJBc2GSmeMMvuj54mANqLS+eMYLO
	 CJloqlTLdc/46Q6lbs6IlA9t/roKxofuXCWj6iJFIzaHjuy0tiKzQyo3i+wcwBPhZs
	 DE0mVb/+o1Z2HJz61cFvxsLP0NCdY/zdACH2U1FGgU3lh6Rv1VVQKOmwjO7c9XAhDW
	 S+zobgo5Cu4vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6DE356370;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:10 +0000
Subject: [PATCH v2 12/30] libceph: follow pool migrations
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=13443;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=pnfYnX+4WRvp1eHPR6jjT+HriD8gBKkid5A1cwj+/+4=;
 b=Fhcy/qyvo1F/P4wbv16CaErn+lilCuslr1Z/Qpz0eUbkh8hRcwPZtpeSTQTN6AkA1/LyXtZWS
 mVRFRDl5YbNBbnrT6d61qCrMKtPgS8MMtPGEvaIOvp6F13pH6ai6c7q
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A pool migration moves the objects of a pool into a new pool, PG by PG.
The target takes over the name of the pool and records the root of the
migration chain; a source keeps pointing at its target, also after the
migration has finished.  With ceph PR 73794 the cluster requires
POOL_MIGRATION, bit 54 (shared with OSD_STRETCH_ZONES), of clients once
pool migration can be used; libceph advertises it at the end of this
series.

Send each request to the pool that holds its object, as Objecter does:
from the tip of the chain back to its root, on to the latest source and
from there to the target once the object's PG has migrated.  Requests for
the objects of a PG that is migrating go to the source, which redirects
those whose object has moved on.  A read for such a PG still goes to a
replica when the caller allows that, as in Objecter: the source's primary
tells clients that an object has moved on only once every replica has
deleted it, and a replica that knows it has moved on fails the read with
-EAGAIN, which sends it to the primary (ceph pull request 72783).

OSDs start a new interval for a PG when it starts or finishes migrating
and when the pool starts or finishes having migrating PGs, so resend
requests then too.

The monitors also make the pools' requests be sent again each time a
migration changes where they go.  The source may have applied such a
request by then, with the reply still on its way, and the target cannot
always tell: an object's last request ids travel with the object, and an
object that the request deleted was never copied.  So a request that its
pool has sent again goes to the source although its PG has migrated, as
in Objecter with the pool migration fix pack: the source answers it from
its log or redirects it.  A write keeps going there until the source has
answered or redirected it, as the epoch that had it sent again may come
in one osdmap message with later ones, or be skipped by a full map.

Check the force resend epoch of the pool a request is sent to as well as
that of its base pool: once a pool has migrated, its PGs are merged in
the target, and the monitors set it at each step.  This takes in the
cache tier a request is sent to, which libceph didn't check before, as
Objecter does with the pool migration fix pack.

Written with the help of Claude Code, an AI coding assistant.

Link: https://github.com/ceph/ceph/pull/69112
Link: https://github.com/ceph/ceph/pull/72783
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |   3 +
 include/linux/ceph/osdmap.h     |   5 ++
 net/ceph/osd_client.c           | 127 +++++++++++++++++++++++++++++++++++++++-
 net/ceph/osdmap.c               |   6 ++
 4 files changed, 140 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 6942ea68d169..8340aea2227f 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -224,11 +224,14 @@ struct ceph_osd_request_target {
 	bool sort_bitwise;
 	bool recovery_deletes;
 	bool ec_optimizations;
+	bool pg_migrating;
+	bool pool_pgs_migrating;
 	struct ceph_peering_crush peering_crush;
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
 	bool used_replica;
 	bool paused;
+	bool ask_source;                   /* see calc_migration_target() */
 
 	u32 epoch;
 	u32 last_force_resend;
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 78800994a383..f20ee58c75aa 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -41,6 +41,7 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 #define CEPH_POOL_FLAG_FULL_QUOTA	(1ULL << 10) /* pool ran out of quota,
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
+#define CEPH_POOL_FLAG_EIO		(1ULL << 16) /* fail all ops with EIO */
 #define CEPH_POOL_FLAG_EC_OPTIMIZATIONS	(1ULL << 19) /* optimized EC */
 
 #define CEPH_POOL_MAX_SHARDS		128 /* shard_id_set */
@@ -325,6 +326,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_recovery_deletes,
 			  bool old_ec_optimizations,
 			  bool new_ec_optimizations,
+			  bool old_pg_migrating,
+			  bool new_pg_migrating,
+			  bool old_pool_pgs_migrating,
+			  bool new_pool_pgs_migrating,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 545af7a2c660..9dcda792f16a 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3,12 +3,14 @@
 #include <linux/ceph/ceph_debug.h>
 
 #include <linux/module.h>
+#include <linux/bsearch.h>
 #include <linux/err.h>
 #include <linux/highmem.h>
 #include <linux/mm.h>
 #include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/uaccess.h>
 #ifdef CONFIG_BLOCK
 #include <linux/bio.h>
@@ -454,11 +456,14 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
 	dest->ec_optimizations = src->ec_optimizations;
+	dest->pg_migrating = src->pg_migrating;
+	dest->pool_pgs_migrating = src->pool_pgs_migrating;
 	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
 	dest->used_replica = src->used_replica;
 	dest->paused = src->paused;
+	dest->ask_source = src->ask_source;
 
 	dest->epoch = src->epoch;
 	dest->last_force_resend = src->last_force_resend;
@@ -1622,6 +1627,97 @@ enum calc_target_result {
 	CALC_TARGET_POOL_DNE,
 };
 
+static int cmp_u32(const void *a, const void *b)
+{
+	return cmp_int(*(const u32 *)a, *(const u32 *)b);
+}
+
+static bool is_pg_migrating(const struct ceph_pg_pool_info *pi, u32 seed)
+{
+	return bsearch(&seed, pi->migrating_pgs, pi->num_migrating_pgs,
+		       sizeof(seed), cmp_u32);
+}
+
+/* a PG of a migration source that has finished migrating */
+static bool has_pg_migrated(const struct ceph_pg_pool_info *pi, u32 seed)
+{
+	return pi->migration_target >= 0 && seed >= pi->lowest_migrated_pg &&
+	       !is_pg_migrating(pi, seed);
+}
+
+/*
+ * While its pool takes part in a pool migration, send @t to the pool
+ * that holds the object, as Objecter does.  The tip of a migration chain
+ * carries the pool's name, so go back to the chain's root first, then to
+ * the latest source, and on to the target once the object's PG has
+ * migrated.  Ops for a pool flagged EIO on the way are sent to it, for its
+ * OSDs to fail them.
+ *
+ * @force_resend: the pool has @t sent again in this epoch, as the monitors
+ * make it do each time a migration changes where requests go, or @t is a
+ * write that was in flight in such an epoch, or across osdmaps the client
+ * skipped, and the source has not redirected it since (->ask_source).  The
+ * source may have applied the request by then, with the reply still to
+ * come, and only the source knows: an object that was deleted, for one,
+ * took no record of its requests to the target.  So such a request goes to
+ * the source although its PG has migrated, to be answered from the log
+ * there or redirected.  The epoch alone is not enough: one osdmap message
+ * can carry it and later ones, and then the request is sent for the last.
+ */
+static int calc_migration_target(struct ceph_osd_client *osdc,
+				 struct ceph_osd_request_target *t,
+				 struct ceph_pg_pool_info **ppi,
+				 bool force_resend)
+{
+	struct ceph_osdmap *map = osdc->osdmap;
+	struct ceph_pg_pool_info *pi = *ppi;
+	struct ceph_pg_pool_info *tpi;
+	struct ceph_pg raw_pgid, pgid;
+	bool migrated;
+
+	if (pi->migration_root >= 0) {
+		pi = ceph_pg_pool_by_id(map, pi->migration_root);
+		if (!pi)
+			return -ENOENT;
+	}
+	if (pi->migration_target < 0)
+		goto out;
+
+	tpi = ceph_pg_pool_by_id(map, pi->migration_target);
+	if (!tpi)
+		return -ENOENT;
+
+	if (tpi->flags & CEPH_POOL_FLAG_EIO) {
+		migrated = true;	/* failing all ops */
+	} else if (tpi->migration_src < 0) {
+		migrated = !force_resend;	/* finished */
+	} else {
+		if (tpi->migration_src != pi->id) {
+			/* cascaded migration: start from the latest source */
+			pi = ceph_pg_pool_by_id(map, tpi->migration_src);
+			if (!pi)
+				return -ENOENT;
+			if (pi->flags & CEPH_POOL_FLAG_EIO)
+				goto out;
+		}
+
+		t->target_oloc.pool = pi->id;
+		__ceph_object_locator_to_pg(pi, &t->target_oid,
+					    &t->target_oloc, &raw_pgid);
+		pgid.pool = raw_pgid.pool;
+		pgid.seed = ceph_stable_mod(raw_pgid.seed, pi->pg_num,
+					    pi->pg_num_mask);
+		migrated = has_pg_migrated(pi, pgid.seed) && !force_resend;
+	}
+	if (migrated)
+		pi = tpi;
+
+out:
+	t->target_oloc.pool = pi->id;
+	*ppi = pi;
+	return 0;
+}
+
 static bool target_force_resend(struct ceph_osd_client *osdc,
 				struct ceph_osd_request_target *t,
 				const struct ceph_pg_pool_info *pi)
@@ -1648,13 +1744,14 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool is_read = t->flags & CEPH_OSD_FLAG_READ;
 	bool is_write = t->flags & CEPH_OSD_FLAG_WRITE;
 	bool force_resend = false;
+	s64 checked_pool;
 	bool unpaused = false;
 	bool legacy_change = false;
 	bool split_or_merge = false;
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
-	bool ec_optimizations;
+	bool ec_optimizations, pg_migrating, pool_pgs_migrating;
 	enum calc_target_result ct_res;
 
 	t->epoch = osdc->osdmap->epoch;
@@ -1698,10 +1795,29 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
 			      CEPH_OSD_FLAG_LOCALIZE_READS);
 
+	checked_pool = t->target_oloc.pool;
+	if (force_resend && is_write)
+		t->ask_source = true;
+	if (calc_migration_target(osdc, t, &pi,
+				  force_resend || t->ask_source)) {
+		t->osd = CEPH_HOMELESS_OSD;
+		ct_res = CALC_TARGET_POOL_DNE;
+		goto out;
+	}
+	/* PG merges in the pool a migration sends it to */
+	if (t->target_oloc.pool != checked_pool &&
+	    target_force_resend(osdc, t, pi))
+		force_resend = true;
+
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);
 	last_pgid.pool = pgid.pool;
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 	ec_optimizations = pi->flags & CEPH_POOL_FLAG_EC_OPTIMIZATIONS;
+	/* the object's PG in this map: last_pgid is PG 0 at first */
+	pg_migrating = is_pg_migrating(pi, ceph_stable_mod(pgid.seed,
+							   pi->pg_num,
+							   pi->pg_num_mask));
+	pool_pgs_migrating = pi->num_migrating_pgs;
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* an OSD drops a read that it got as a replica in an earlier interval */
@@ -1722,6 +1838,10 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 recovery_deletes,
 				 t->ec_optimizations,
 				 ec_optimizations,
+				 t->pg_migrating,
+				 pg_migrating,
+				 t->pool_pgs_migrating,
+				 pool_pgs_migrating,
 				 &t->peering_crush,
 				 &pi->peering_crush,
 				 &last_pgid))
@@ -1758,6 +1878,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
 		t->ec_optimizations = ec_optimizations;
+		t->pg_migrating = pg_migrating;
+		t->pool_pgs_migrating = pool_pgs_migrating;
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
@@ -4160,6 +4282,9 @@ static void scan_requests(struct ceph_osd *osd,
 		n = rb_next(n); /* unlink_request(), check_pool_dne() */
 
 		dout("%s req %p tid %llu\n", __func__, req, req->r_tid);
+		/* a skipped osdmap may have had requests resent */
+		if (force_resend && (req->r_flags & CEPH_OSD_FLAG_WRITE))
+			req->r_t.ask_source = true;
 		ct_res = calc_target(osdc, &req->r_t, false);
 		switch (ct_res) {
 		case CALC_TARGET_NO_ACTION:
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 8eb3f2eaa4d5..b1c05d2f11dd 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2654,6 +2654,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_recovery_deletes,
 			  bool old_ec_optimizations,
 			  bool new_ec_optimizations,
+			  bool old_pg_migrating,
+			  bool new_pg_migrating,
+			  bool old_pool_pgs_migrating,
+			  bool new_pool_pgs_migrating,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
@@ -2668,6 +2672,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       old_sort_bitwise != new_sort_bitwise ||
 	       old_recovery_deletes != new_recovery_deletes ||
 	       old_ec_optimizations != new_ec_optimizations ||
+	       old_pg_migrating != new_pg_migrating ||
+	       old_pool_pgs_migrating != new_pool_pgs_migrating ||
 	       memcmp(old_peering_crush, new_peering_crush,
 		      sizeof(*old_peering_crush));
 }

-- 
Git-155)


