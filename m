Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827601;
	b=2+BCGEk470FJqqab9wP+5WhF4r7mM3+4O8vc1LX/QgkeU1cNCi2Xb5rDulGQnqVUUjp9
	 0Y3tRgzPEL90F7/M4hAnJggbicQhYu65Gqj4Q2zwIMTlIIS22lA2Wa6xTbLh2DWXoETV0
	 I/Nlmqsh1cFfSvbVUrroP+R8250CimdiUN16rwx629Tm1JJck3pFe01VbXDek1Ti/3wvv
	 4+OiaPXS3JhAshPJPlOA9FUGe4gRIu9H3nwIzWUJRGNRUtkBKSfgFsi8gE3eiB7fc4zxl
	 KCwoQosN/6bC4pAjNGx/Yet8yro3w+ofjK1C79kJSQd8T1iFhuCm8KbKTP58FALCmXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKzF+zzPs1FGVY/MUKKJop/onJfOlHrKTKhR3AIq5uM=;
	b=fHo3ymZIFP3QSPt7T7MXRCvZ8Ud5XZhK4DDQigEtO/+XlWiMD/hXBDtojVzzI8JIlwx1
	 YgFvzbCUeJljyn+j2ir+lyMPRynciDDitz29tsLYxe4/L53a0nsI0zuJJ0k90nEO7slPc
	 9YpHSAeiv8yT3c0KIMfsguKAutEiWsnIGBqlwi6AEouk6H5hfM/Qv2UIu5Pmh9hnJqPor
	 eXXV2FZ6dPdUomFAB5Px9rb3N8F9iO91zYATINtFtQ9gz4ZfTk9hAf99zomKAuVEca+W0
	 OrNx9ANvWrzSJdBpela9A8Kk6ad7TDj2VtMpurUi8WqJ1p5ZUtLbMKAgqQ+HlkA4FVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ms+oxB/l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70B0606AF8D;
	Fri,  1 Jan 2027 18:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ms+oxB/l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827601;
	b=ZjUduNY+ZxtxSYKgD1k7CpbdcfDWw5XK+BbGLpkIDKdklatmuSJovFnlS0KcqfKiFKs4
	 zdjRwqTdkGq8bXL54pmm4cy014JHxWHDuVDri5scWLoBN8xpALNkQ1kwziXt7T1mzgscH
	 TS3j2Y0+CW8sNgvyxzo855ie6rCMk8TgNRxbRH8t1SZq+wBJxnmiKYwyFKMLj8BFerOW0
	 fC5SlrpPmiirYBzn6a+S0quzXAotbXM3tnPqi3NPpViRZK+ymWgaiP25tv09fwuUiuOTP
	 CRjGZY6/DnEF9mosMMxgsy/RKIQfkaCfM+eBoCpLomZdR8BZNjx0pMoIXbGpMbxB89w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKzF+zzPs1FGVY/MUKKJop/onJfOlHrKTKhR3AIq5uM=;
	b=pav0URgSRBtIOFGKAkEUy/+UXnZ+Z8hWCjFDqEdcVCjWFVDpPs2/rSMG/h8mzLBODPPu
	 blEiiD6KjYqLwmx+A6E07je4EVgIx9Er9Myx7lWAGqy2PiEARq4zEp+EmV376uL/fg3cc
	 Degm8q67uyO4NJZeE3W6cRIdT4ub+N3TnXZ6EMy7HcEMXkCEA8yWDsu1s9jCQWZuYcOfo
	 WUSnm3ld78PLDODFi9hdEFaIA798Qxr1r6sJYDY1M7g1atKRwKjZ/LovaGEaFkMdLVSXX
	 I+2zj9LA7/FMLHc4J6X7AXsg/Jd4pFLMCWRYOUbmC3gAijV1MZzhltsBld0mcm0q83w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED72C1F000ED;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827601;
	bh=xKzF+zzPs1FGVY/MUKKJop/onJfOlHrKTKhR3AIq5uM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ms+oxB/lAKOsQP4IYBEmKThKvE6MZGGigO7pSYwSBh9hDS9ea8AfSArWxstn695Pr
	 d+iiQ1g3UQy9Fd2ZD/vCdDSs8UKHKIFPkk5VNcAmQZDwiHCwUD2x5PJaeUQ28hzIKA
	 2c0hoWxRtMStkB4SYDgYDxTZFvgJykyEwHWSwGqR2SdXTtFNnIHoli3SU3/uhajfEr
	 hZmGuacbcyvOqe9CzCimSbX1lcvz+Z1hD13ckexSQKanW1iD14PSo5L3WOlWFEFmJT
	 2t5I7ALws7ZLQgN50rWbjrzposyNtXxvZIOmzHl5HfWsdCuakBrwzdUNUNaNnKmCHp
	 UgKp2Ow3vkPXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8281E5516D;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:54 +0000
Subject: [PATCH v4 27/30] libceph: look up a pool migration chain's root
 and an object's current PG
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-27-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=6273;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=D5hlk7miW9O97+PFbGyBCpDEx1UO833hkiLMAf/hpyU=;
 b=0LBBrWyB6TccuNWkoX8XBbrSZvgtJatbry5NzPRI+MvZdQ43ZBHOEY2WSc08afEJq1/MJxBcf
 rnknQDxAlg7CSqWlX0qJZKrv93+e3ok0McscYKVYs1wrhxzVcdiKNmz
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A CephFS file layout keeps the id of the pool it was made for, which
after a pool migration is a source stub that holds none of the data,
while the pool's name then gives the migration target's id.

Add ceph_pg_pool_migration_root(), the id that names every pool of a
migration chain, so that a stored id can be compared with one looked up
by name, and ceph_object_locator_to_current_pg(), the PG that holds an
object now.  The CephFS layout ioctls use them in the next patch.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  4 ++++
 include/linux/ceph/osdmap.h     |  4 ++++
 net/ceph/osd_client.c           | 38 ++++++++++++++++++++++++++++++++++++++
 net/ceph/osdmap.c               | 29 +++++++++++++++++++++++++----
 4 files changed, 71 insertions(+), 4 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index a4d7b24449aa..6edeebcaff25 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -486,6 +486,10 @@ extern void ceph_osdc_handle_map(struct ceph_osd_client *osdc,
 				 struct ceph_msg *msg);
 void ceph_osdc_update_epoch_barrier(struct ceph_osd_client *osdc, u32 eb);
 void ceph_osdc_abort_requests(struct ceph_osd_client *osdc, int err);
+int ceph_object_locator_to_current_pg(struct ceph_osdmap *map,
+				      const struct ceph_object_id *oid,
+				      const struct ceph_object_locator *oloc,
+				      struct ceph_pg *raw_pgid);
 void ceph_osdc_clear_abort_err(struct ceph_osd_client *osdc);
 void ceph_osdc_abort_ctx(struct ceph_osd_client *osdc,
 			 struct ceph_abort_ctx *ctx, int err);
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 669887c8a071..c3cde81dd38d 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -403,5 +403,9 @@ extern struct ceph_pg_pool_info *ceph_pg_pool_by_id(struct ceph_osdmap *map,
 extern const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id);
 extern int ceph_pg_poolid_by_name(struct ceph_osdmap *map, const char *name);
 u64 ceph_pg_pool_flags(struct ceph_osdmap *map, u64 id);
+struct ceph_pg_pool_info *
+ceph_pg_pool_migration_tip(struct ceph_osdmap *map,
+			   struct ceph_pg_pool_info *pi);
+u64 ceph_pg_pool_migration_root(struct ceph_osdmap *map, u64 id);
 
 #endif
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index add9663f841f..b8548cd67382 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1826,6 +1826,44 @@ static bool has_pg_migrated(const struct ceph_pg_pool_info *pi, u32 seed)
 	       !is_pg_migrating(pi, seed);
 }
 
+/*
+ * The PG that holds @oid now, for placement hints: after a pool migration
+ * the migration target's, unless the target is still migrating and the
+ * object's PG in its source has not migrated yet.  Requests are routed
+ * with more state, the watermarks of the PGs that are migrating.
+ */
+int ceph_object_locator_to_current_pg(struct ceph_osdmap *map,
+				      const struct ceph_object_id *oid,
+				      const struct ceph_object_locator *oloc,
+				      struct ceph_pg *raw_pgid)
+{
+	struct ceph_object_locator loc = *oloc;
+	struct ceph_pg_pool_info *pi, *spi;
+
+	pi = ceph_pg_pool_by_id(map, oloc->pool);
+	if (!pi)
+		return -ENOENT;
+
+	pi = ceph_pg_pool_migration_tip(map, pi);
+	if (pi->id != oloc->pool && pi->migration_src >= 0) {
+		spi = ceph_pg_pool_by_id(map, pi->migration_src);
+		if (spi) {
+			loc.pool = spi->id;
+			__ceph_object_locator_to_pg(spi, oid, &loc, raw_pgid);
+			if (!has_pg_migrated(spi,
+					     ceph_stable_mod(raw_pgid->seed,
+							     spi->pg_num,
+							     spi->pg_num_mask)))
+				return 0;
+		}
+	}
+
+	loc.pool = pi->id;
+	__ceph_object_locator_to_pg(pi, oid, &loc, raw_pgid);
+	return 0;
+}
+EXPORT_SYMBOL(ceph_object_locator_to_current_pg);
+
 /*
  * While its pool takes part in a pool migration, send @t to the pool
  * that holds the object, as Objecter does.  The tip of a migration chain
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 6880bf70c3cb..f1f8e71ae5d2 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -780,8 +780,9 @@ struct ceph_pg_pool_info *ceph_pg_pool_by_id(struct ceph_osdmap *map, u64 id)
  * stub keeps its id but none of the data, and every stub of a migration
  * chain names the newest pool as its target.
  */
-static struct ceph_pg_pool_info *
-migration_tip(struct ceph_osdmap *map, struct ceph_pg_pool_info *pi)
+struct ceph_pg_pool_info *
+ceph_pg_pool_migration_tip(struct ceph_osdmap *map,
+			   struct ceph_pg_pool_info *pi)
 {
 	struct ceph_pg_pool_info *tpi = NULL;
 
@@ -807,7 +808,7 @@ const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 		return NULL;
 
 	pi = lookup_pg_pool(&map->pg_pools, id);
-	return pi ? migration_tip(map, pi)->name : NULL;
+	return pi ? ceph_pg_pool_migration_tip(map, pi)->name : NULL;
 }
 EXPORT_SYMBOL(ceph_pg_pool_name_by_id);
 
@@ -838,12 +839,32 @@ u64 ceph_pg_pool_flags(struct ceph_osdmap *map, u64 id)
 	if (!pi)
 		return 0;
 
-	return pi->flags | (migration_tip(map, pi)->flags &
+	return pi->flags | (ceph_pg_pool_migration_tip(map, pi)->flags &
 			    (CEPH_POOL_FLAG_FULL | CEPH_POOL_FLAG_FULL_QUOTA |
 			     CEPH_POOL_FLAG_NEARFULL));
 }
 EXPORT_SYMBOL(ceph_pg_pool_flags);
 
+/*
+ * The id that names pool @id in comparisons: the root of its pool
+ * migration chain, else @id.  An id stored before a migration (the
+ * stub's) and one looked up by name after it (the target's) give the
+ * same value.
+ */
+u64 ceph_pg_pool_migration_root(struct ceph_osdmap *map, u64 id)
+{
+	struct ceph_pg_pool_info *pi;
+
+	pi = lookup_pg_pool(&map->pg_pools, id);
+	if (pi) {
+		pi = ceph_pg_pool_migration_tip(map, pi);
+		if (pi->migration_root >= 0)
+			return pi->migration_root;
+	}
+	return id;
+}
+EXPORT_SYMBOL(ceph_pg_pool_migration_root);
+
 static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
 {
 	erase_pg_pool(root, pi);

-- 
Git-155)


