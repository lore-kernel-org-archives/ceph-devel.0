Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871091;
	b=tkMO9KD453Ij0VqrqCKQ2XQ8FdsyDGVz/Dadey36h7JKeOhcr/CaMsaZedPCdcfGn+KW
	 ljC9av32lILqMk6ObENpCSdCLSubVe7Hu6BeEJEuQUuWIfGQLcUQmREoLraBgzBbts+kl
	 ozts9t6rMyasQpcHasNCEf7cASCkYOOu1UHmK+XpVrMYRVGaJUqcP8S/z6fJqOofFntcE
	 Cb+3JbqwHm7VKf/vlDPStOPmsYHUHQes4fus8ahXy7XVbp9GLSrRcvfs8QDgJDSvR42+x
	 /7lNeqNVJNcRgsxAOLjQQ2dmhc1ex6nBJjM8bMl+xeJEYZQxaZA+YkE3GDkVRKWBZMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871091;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NV6WyLxsAl4kdjB3N1FwHb4PQSLIPY3vengPk8mM75M=;
	b=qW1OAw4JSU4jINYr2vDevXny40oePU32MlysAoJ7VLN5MoI9tyFuLtCHjebEBRDtFL1u
	 Z3yedS3WNkp7/Q5x6Ee+GoRkYPNegSH+FBLmN8pFNUwvyU+K5rI5FPu5v9EKyvVvAOMXS
	 FDvK9B0lh/sOm0oxKnVHRcjByCCcoEthb6Fd11wzJCfMdSJjON2ac41LDjRV/VIghDfi5
	 chYqhKm+sUKQVZ9jVD8FTPdGr+PBWibL6m05iyMpirBm4FQXU+B12ld3P/AOxEzwZwUME
	 EpjWuut7LNVVBn9CmATKMmb/aeNxm+vLjgtZegHagzF5Je7YeWj1mGBVYzzz/DCfHAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4AYNsHT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B16060A6F6E;
	Mon, 21 Dec 2026 16:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4AYNsHT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871091;
	b=ZYW0GWzl0sbq6f6SVmTgQL8SZEFyTu74adNunr9BaBJ359Nqh/asTmuy33HBVN3nOf5N
	 j2KviBHlXCtFb4cbxU0w58GdI5tZwz8LTRlsHyiCcxBWfle0YdzODXSR5HHS+GZ2p/2fl
	 qtokkSJsv85v/s08XErbcF/VWpTxmdKoRBV+anfhoJinMThC9VftlBfwRDUiorgAIEYOU
	 O92FTotukLpzPvllpgh7/+JQKQy2uH2b/siCgRu1lz0/J9Dvn3Sdna2YWyuye0vfp1Ghv
	 3fn5P0sjGE4B8nXci3FfCWp82hgvS44gEnB1VQKRCYIlo5/i/3Tpep9xFK0TAaiEJ5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871091;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NV6WyLxsAl4kdjB3N1FwHb4PQSLIPY3vengPk8mM75M=;
	b=n+tX3GCm8He+KyoJ3HmCr8LRlN55tvagYKo+pphZHFL76pXsAD1jYxMWDuz76GO0NkEN
	 h6qu1kfd0UWVLfypLqRE1tw+jg3HG7Tr7fevpC4J9vcn0Pgkae0hkeH2+sHvaj6WuEIHW
	 JrnckuKfqK2hdheNULYhD643D06iXOEiQ5lvJ3VBrT5n3ZpyUSowuBYjQjS59wLzGuwZc
	 hduhpIjP9MYMG1z0/PfgVSAYIpVTBDxmgbWak3XTqiRn6Ai6yxZ5G8u3o3GG+0LVOk/f5
	 PveOMxX1RRh0RY8nWLjG3w1PyZEQucPYqTtQS1raGWRtNnIf+VbZ2Wezk4ovP1rIa/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10ACC1F00AFC;
	Mon, 21 Dec 2026 16:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871091;
	bh=NV6WyLxsAl4kdjB3N1FwHb4PQSLIPY3vengPk8mM75M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B4AYNsHTQ6QdxKgvKoxATAuF8yTTxp384LMb5hupJuH2qGDt/3/ib8ls/WxRicDqK
	 cVAATP2D8b4KPxBnAyldLfcs1ZlEveuaReTNoAgZvPQ9WknRIRDndZwuS1qbag7/dC
	 paMsaVxivU+57MnMi9F4bnkftAb2t655jeQOtxqwuTA85dwm+RDfiSxMUf1umDMc6H
	 I4lsTsmAWnocoSrb8Q4GU7Sbtj/R2gEZjE8yeaO8UFVLLfnhcpceot73M9nq251slz
	 7CYOfa1btCx6w0XBGDjbDYklvsxf3ARI6fx4qgdHX94f+dg8mjVcRHKnV3bKN1tMQe
	 oIoaCjrNVWrqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 244D7563A4;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:25 +0000
Subject: [PATCH v2 27/30] libceph: look up a pool migration chain's root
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-27-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=6142;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=EOPgP+waXGG4XK4WNQQMPB4coUl6eBCWWPrexZ+DM+Q=;
 b=jfAp0XJ5fjNLP6f4PuJoNIp4y2X4Q9D0sRPc48WunNa5fUKN+zuBt2ZRWZ5tXfKgwT4alqMM1
 WZgV3SrKqg6BPQUVmgb7yoBH2/+WWR/PAYatBCpxWL47wSASC+2+XjH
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  4 ++++
 include/linux/ceph/osdmap.h     |  4 ++++
 net/ceph/osd_client.c           | 38 ++++++++++++++++++++++++++++++++++++++
 net/ceph/osdmap.c               | 29 +++++++++++++++++++++++++----
 4 files changed, 71 insertions(+), 4 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 39340c41e401..ecdee651e1d5 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -481,6 +481,10 @@ extern void ceph_osdc_handle_map(struct ceph_osd_client *osdc,
 				 struct ceph_msg *msg);
 void ceph_osdc_update_epoch_barrier(struct ceph_osd_client *osdc, u32 eb);
 void ceph_osdc_abort_requests(struct ceph_osd_client *osdc, int err);
+int ceph_object_locator_to_current_pg(struct ceph_osdmap *map,
+				      const struct ceph_object_id *oid,
+				      const struct ceph_object_locator *oloc,
+				      struct ceph_pg *raw_pgid);
 void ceph_osdc_clear_abort_err(struct ceph_osd_client *osdc);
 
 #define osd_req_op_data(oreq, whch, typ, fld)				\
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
index eca6cc76968e..6d8840ee7892 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1812,6 +1812,44 @@ static bool has_pg_migrated(const struct ceph_pg_pool_info *pi, u32 seed)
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
index aa09cadedc60..2a6da64a8c02 100644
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


