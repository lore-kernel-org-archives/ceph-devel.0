Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823668;
	b=tX2/2tuloDycQoX5mU53Ou+AYtnp5p0EOuF9ZwX5LcQrX6ARgtY+U55v4Z6f21yDSnH3
	 rF/JRCJs5AeP5CkZLpRM0Nfh0XGr1l5fb5jztFgCoa8Q1MjyuOjdXKcpNs2byoqHwGJdV
	 d6Bef0YDwcF23Tje1eatcpo6C8Jk/J3uDGgU3OD1Ova6cyZO32PMZfJdJ1E2B+8WW4ktm
	 T5i9N53MXJNY9R+qT8iBzEEQhgrmSoUcpkvHZaCs8eYMTbs/XWA1NgPggHXtAYyW7C0zt
	 FEmFGfJ9K8+m5eBEYlB+jrC2beqBupjWCdyXmYwbMfHeCvMDWR5inQVHH3yGp6BUVbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6JQJaV55fyzXToWjPoVwxcsbfGM2+DPkiEzYnJq0spg=;
	b=S9E9k8Q0TVwQsJiMdYzQvwZIw5cvw8/SKkOSNF2MNMcTPz1WO3vWivyyJAI4LEB6fKHH
	 rc6g6qdHbod8HOn8b3jUkK/M13K24BRmyjfS21kJkojw7nOp7IsaNE2mYxWUjSfvO+pQ/
	 7g6flb1UhlX3/tN7RZ3w87Ix4yh8sw3RCLmonvjW/BPLFsMAtu2YJCrDH5MT6DhDCncpo
	 9KY9Aj1ISKzzWNsQTaX0yUBcDLaIR3Z8a8ptDbY+K8RQTlzzTc9HiJuOp2WVx3I3obIhN
	 5aJ8uMjPkXcjhkCWCr6Q2PYVDEnwNhbdBEzU/w+FYdQsqwn3r0lCK7w4jXM93tZS+Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYrI3wyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDB260A5BEA;
	Wed,  9 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYrI3wyB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823668;
	b=anYzN5rhHBPj8NvzylwpBYehPiAHo8uv/2Yhj993RPJuUf5+xoGefAoiX6oqObC2zTvR
	 Ir1maCfXGKEpjsSNgUN0z3Pugfpp3OUmAfoqlfbE5r+4LEjc/eBTVlFBL3oCDw4oGSFUl
	 mYodj6/XZjWGW1X/YRDMa5NdhTx6tQorA6aPmpxtB63kloITT8BBmjPvQ0BlIMWWhua7p
	 nZqxgFs+hybOrjbua+SL/HbruBLuqsm3/jQu/wa+CZaL/QQEsBD8glEuckd2LTOPkVc7C
	 d72ae5N4S561ftgynVzudoGtacyLPV14xxosCSzW7LRDZErkVQr+58QjXThQumOa2Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6JQJaV55fyzXToWjPoVwxcsbfGM2+DPkiEzYnJq0spg=;
	b=LsgIMcE+5gY/KJuMVQ9MJzsVycWIrolAjje2wRUEy5qu/MfL8Yjipq9YCmk4AiNgzwIe
	 bkWI9Ht8aNVL896igkIs1NYbmugAWajrFGNBq1wZOcXaisKSqAALtNTqgc9XIm1WW4eWZ
	 M2/kmlSPbflm65/sDHxyB9eQ32KTpZGKtnQJDVeIFXBQTza4+PNwC2daKrIb4hSR1P7D+
	 wBOO1H2wNk+U12nAZx883dCDmw0KlScZcalA8scHkR+M5/p5B3p5qbEEeFJZSlyl/boXN
	 iF6fcvtih5IjgJ7CQp8b5GHRrutLAw/iM9RNeaLdQ7BNUCukXnyDKeCUFZnq8GtHGDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20AE01F00A12;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823668;
	bh=6JQJaV55fyzXToWjPoVwxcsbfGM2+DPkiEzYnJq0spg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cYrI3wyBaI/mdm63ZmnDBXOIKeeMuHgjmEo8ZAaaFWNOjipKaARjU4bUytYvFsTiK
	 1hqQNVK/B4gKf5rgFg0LlnCdwsBq9kyJi8ppEe5rY242Z34zsyi3U136zk+/d83q6z
	 akA/ImS+xE8ZW3FagG2SZZiZ8iuOizGd8dbmqmvW6G0jcmfNHj/HwmYcE8iPw1PEsz
	 ddr/uMQhkjNPv+1S3S8iMirNIziN/vY9x5eehgrZf5XxvXELq5bI3zQxAbaSJb0/Ts
	 xBJ654ferRUDTlWD6NhlcV4n3WkwU7FdJrw4K1TU90cG1uMxXd7e+xDXgwsk8UlVtQ
	 QrydAREAH8T2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 965D651993;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:55 +0000
Subject: [PATCH 12/25] libceph: follow pool migrations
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=12875;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=bbQT9ULWjc2Lk/GqD9BdiTL4paclRShYRwZdGRzeXAE=;
 b=iGIPSnkGGIzrroI3quv9lSdeO/VEewtRYXb0h3quuutxgicF9MDPfgkMqUXiQdpVMkCleyCTO
 vuzXVvwRfffB2ITTU1iu8PaRZbXW4V+ZhlmVD9nH9z7kq0DM1MfTaDf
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
always tell: an object's last request ids travel with the object, and
an object that the request deleted was never copied.  So a request that
its pool has sent again goes to the source although its PG has
migrated, as in Objecter with the pool migration fix pack: the source
answers it from its log or redirects it.

Check the force resend epoch of the pool a request is sent to as well as
that of its base pool: libceph learns of PG merges only from it, and
once a pool has migrated, its PGs are merged in the target.  This takes
in the cache tier a request is sent to, which libceph didn't check
before, as Objecter does with the pool migration fix pack.

Written with the help of Claude Code, an AI coding assistant.

Link: https://github.com/ceph/ceph/pull/69112
Link: https://github.com/ceph/ceph/pull/72783
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |   2 +
 include/linux/ceph/osdmap.h     |   5 ++
 net/ceph/osd_client.c           | 143 +++++++++++++++++++++++++++++++++++++---
 net/ceph/osdmap.c               |   6 ++
 4 files changed, 147 insertions(+), 9 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 6942ea68d169..64ce3bb01472 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -224,6 +224,8 @@ struct ceph_osd_request_target {
 	bool sort_bitwise;
 	bool recovery_deletes;
 	bool ec_optimizations;
+	bool pg_migrating;
+	bool pool_pgs_migrating;
 	struct ceph_peering_crush peering_crush;
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index f056281b137a..f33471c669a6 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -41,6 +41,7 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 #define CEPH_POOL_FLAG_FULL_QUOTA	(1ULL << 10) /* pool ran out of quota,
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
+#define CEPH_POOL_FLAG_EIO		(1ULL << 16) /* fail all ops with EIO */
 #define CEPH_POOL_FLAG_EC_OPTIMIZATIONS	(1ULL << 19) /* optimized EC */
 
 #define CEPH_POOL_MAX_SHARDS		128 /* shard_id_set */
@@ -321,6 +322,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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
index 35417eec4bce..086d1d65b497 100644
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
@@ -453,6 +455,8 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
 	dest->ec_optimizations = src->ec_optimizations;
+	dest->pg_migrating = src->pg_migrating;
+	dest->pool_pgs_migrating = src->pool_pgs_migrating;
 	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
@@ -1609,6 +1613,112 @@ enum calc_target_result {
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
+ * make it do each time a migration changes where requests go.  The source
+ * may have applied the request by then, with the reply still to come, and
+ * only the source knows: an object that was deleted, for one, took no
+ * record of its requests to the target.  So such a request goes to the
+ * source although its PG has migrated, to be answered from the log there
+ * or redirected.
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
+/*
+ * Whether @pi's force resend epoch is this map's: the monitors set it on
+ * PG merges, among others.
+ */
+static bool pool_forces_resend(struct ceph_osd_client *osdc,
+			       struct ceph_osd_request_target *t,
+			       const struct ceph_pg_pool_info *pi)
+{
+	if (osdc->osdmap->epoch != pi->last_force_request_resend)
+		return false;
+
+	if (t->last_force_resend < pi->last_force_request_resend) {
+		t->last_force_resend = pi->last_force_request_resend;
+		return true;
+	}
+	return !t->last_force_resend;
+}
+
 static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 					   struct ceph_osd_request_target *t,
 					   bool any_change)
@@ -1626,7 +1736,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
-	bool ec_optimizations;
+	bool ec_optimizations, pg_migrating, pool_pgs_migrating;
 	enum calc_target_result ct_res;
 
 	t->epoch = osdc->osdmap->epoch;
@@ -1637,14 +1747,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		goto out;
 	}
 
-	if (osdc->osdmap->epoch == pi->last_force_request_resend) {
-		if (t->last_force_resend < pi->last_force_request_resend) {
-			t->last_force_resend = pi->last_force_request_resend;
-			force_resend = true;
-		} else if (t->last_force_resend == 0) {
-			force_resend = true;
-		}
-	}
+	if (pool_forces_resend(osdc, t, pi))
+		force_resend = true;
 
 	/* apply tiering */
 	ceph_oid_copy(&t->target_oid, &t->base_oid);
@@ -1668,10 +1772,25 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
 			      CEPH_OSD_FLAG_LOCALIZE_READS);
 
+	if (calc_migration_target(osdc, t, &pi, force_resend)) {
+		t->osd = CEPH_HOMELESS_OSD;
+		ct_res = CALC_TARGET_POOL_DNE;
+		goto out;
+	}
+	/* PG merges in the pool it is sent to, a tier or a migration's */
+	if (t->target_oloc.pool != t->base_oloc.pool &&
+	    pool_forces_resend(osdc, t, pi))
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
@@ -1692,6 +1811,10 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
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
@@ -1725,6 +1848,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
 		t->ec_optimizations = ec_optimizations;
+		t->pg_migrating = pg_migrating;
+		t->pool_pgs_migrating = pool_pgs_migrating;
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index fbea9630cae2..e43d02763192 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2623,6 +2623,10 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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
@@ -2635,6 +2639,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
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


