Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872013;
	b=PO3hm+sSpTHQhEEKO5YzRzLIAOPxh0Peqr5DBn268WbT4SLP3fEJRXuQxDqfcbSSFOn6
	 2OXsllFIwdxkopC2vmmTxKz8elv1SZXuTCRwrKztj758I+5F7oXNo5wOzkWs90np83Sit
	 M8zh/wN8Exahy82PGDPR5jL1MkB6DaNtvauJyZc5CtZ+DB3XPH6nfOIJbMWiL6cJ0oKhA
	 JhXYE1Ru1XiTOra2xkjbMgvJsh4ja0n4FC5yn5yhFOxSjd63IVRADzAte1KslHtol7Uzn
	 9G6WV4Ssirpknvb3HSBi/pOnPd2X2HKg5ElFrzTTgAy3/VivntryQsusSoHU/aYhKcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872013;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gVx40bCdoq/R2M2a37UwaSQE6rW6SACR56m2p8iQ78E=;
	b=Voo8q8PbGNQvIdSP1J5+Z7GRGtvqxjhHeJ/ZGRIYWOyNuKqWWzJqEd3tKGXDeYwqVnNz
	 O9oaITYUiMn2KzMTG4TJKvA3m41Zy5N8iqVz5BVSrz7Hz29PHkjj0ndEq6jmqrPcDDK3Z
	 SNh9MrK6Gx3F/BrV4OhiO7sDzVHKY9M503SXZ6qk1NWP3/gICnPMCIcGtw7/5kyBwu8QH
	 dY8stLqWX67wwdFH1G9f4aTzGj9DXPjVE4x8mLnU+ZwyiS47/sK1vcLo8VOGxq8QPFiQs
	 ZBiRY1HniZ1NGitMTOHqMK5t+8ey6nZ4dNuY1KniR0xb8RqLlYf+5k45TxT9rNJPaZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPZym4Fn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72C1606A68A;
	Thu, 10 Dec 2026 03:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPZym4Fn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872013;
	b=AmRc6Od76H1xlufE3KTVhNHTp6qmOik+QcQfwiooi/RAJQxac4ecrjrxelOqDZXWmPF/
	 r4tWzIetYu3+t2t+hbAJZwT7yQbsPbparhEiKN6SjY6wn0pS2RevUfWYo4GutN0N5TnAV
	 8ECCX5/YJMvlZOH+KkQWpSOAhJASvOZ+QrckyYfezt4H1CS7hXGNDEvxLuq737T6MnPlI
	 aCUka2AVS3/FrVKnOMU6SY2C0f8lSumhxEsiG7VpiGt66rFv+g91wxi9IGhR6C7MaiAdW
	 lJkJqDqtufitOEfvo5QAePCwH6n8HxpbVumfYLNgUJsdJlF674Tg/aI987Ef1SBjfqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872013;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gVx40bCdoq/R2M2a37UwaSQE6rW6SACR56m2p8iQ78E=;
	b=SYulrgwYvXT8ifMNFe9gKHSKLvHCTmkCUKNNx/X7EFO2ovmLIRIa8fG4Z7GZ0RFTSP0h
	 rTV6RvuNoIP92ERYsBjooUE9wo5IiMANffNOcnXzfqeaASqR2ZcY7PkKoVGEqn54x4FWA
	 gSrVw7cgKMSK3xkhN/o5LWzQINRAauA9zJyM7if+2LKitNzxaOdSuCPgk6mMaoGqwdiTI
	 Z5s+Mqur7g37i9tObjabV6R82FXKzKZ0LW5U+lhRI0GYFS0JhJXJrVjQ6WwX9moMP5gbk
	 bohSBG711vEjBNWuLqw6q5bQAPXvia5AthIGqrskiHnLUb0d3J4PcZ9np0cjVHv2lfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2BC61F0092B;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872013;
	bh=gVx40bCdoq/R2M2a37UwaSQE6rW6SACR56m2p8iQ78E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HPZym4FnzoJ291ZQ3S5+D6jqC1BNKUarKPqnnPS/QOVeUHPF12bobdJHm514CObDl
	 P8qIAt2X407diMAbZISpNzBGMS/JtbjbCNbB9V5jMHeL3QAtTjNw1mg1IdKxNNcFwv
	 DH3j8BW/16EqHbjRrKYkHVzcnQ/pwy3mmiu14Jn3111vX7gB8Ni3eec0r6FfnqSF/E
	 Ftsts/8jcy04mZ9oF+QdPAks7w/X9dt4ZiX1atLaFgvgtZTfAjrL1SW+Ppot+ssPfp
	 t81zFzwLKN6lpvcODFAbS7KkMD4gmkwLLG7naswk0BbH+hn3Cg+a+bfoL3nHWv6NYi
	 eBcu/1QExmI+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 412CE51D51;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 04:03:30 +0100
Subject: [PATCH v3 4/5] libceph: decode and apply pg_upmap_primary mappings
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
Message-Id: <20261210-b4-libceph-upmap-primary-v3-4-8d0bedf164bf@clyso.com>
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
In-Reply-To: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872009; l=6876;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Dsgn2GMdYzP4Fx+wwRe3P5tp8fYJfISdM0ip5J8DRdo=;
 b=q3SCj9yxaMWXWRHNHu+fnHXb8SZLOp8hr8f0I0TCJMSuzSH1SoUhT5qgsdHit6Wf+zQDQRUV4
 lD/jz5GYGrMC5KjmuqMBLzxf3S5GdbZmtbzdGS2SWXUFjUhFo06I/YG
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Since reef, the mgr read balancer and "ceph osd pg-upmap-primary" can
choose the primary of a PG explicitly.  The mapping is kept in the
OSDMap as pg_upmap_primaries (client data v10 of a full map) and as
new_pg_upmap_primary/old_pg_upmap_primary (client data v9 of an
incremental), and the OSDs apply it after pg_upmap and pg_upmap_items:
if the chosen OSD is in the raw set and not marked out, it is swapped
into the first position.

libceph stops decoding after pg_upmap_items, so for every such PG it
computes a different primary than the OSDs do.  Decode the mapping,
skipping the crush_version, removed/purged snaps and last up/in change
fields in front of it, apply it in apply_upmap() the same way
OSDMap::_apply_upmap() does, and list it in the osdmap debugfs file.

The monitors and OSDs send these encodings only to clients that have
the SERVER_REEF feature, which the next patch advertises.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/osdmap.h |  4 ++
 net/ceph/debugfs.c          |  7 ++++
 net/ceph/osdmap.c           | 99 ++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 109 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 0644a410b4c0..66493bb5705a 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -164,6 +164,9 @@ struct ceph_pg_mapping {
 			int len;
 			int from_to[][2];
 		} pg_upmap_items;
+		struct {
+			int osd;
+		} pg_upmap_primary;
 	};
 };
 
@@ -185,6 +188,7 @@ struct ceph_osdmap {
 	/* remap (post-CRUSH, pre-up) */
 	struct rb_root pg_upmap;	/* PG := raw set */
 	struct rb_root pg_upmap_items;	/* from -> to within raw set */
+	struct rb_root pg_upmap_primaries;	/* new primary within raw set */
 
 	u32 *osd_primary_affinity;
 
diff --git a/net/ceph/debugfs.c b/net/ceph/debugfs.c
index 79c9714cfda9..4039f8a5d001 100644
--- a/net/ceph/debugfs.c
+++ b/net/ceph/debugfs.c
@@ -139,6 +139,13 @@ static int osdmap_show(struct seq_file *s, void *p)
 				   pg->pg_upmap_items.from_to[i][1]);
 		seq_printf(s, "]\n");
 	}
+	for (n = rb_first(&map->pg_upmap_primaries); n; n = rb_next(n)) {
+		struct ceph_pg_mapping *pg =
+			rb_entry(n, struct ceph_pg_mapping, node);
+
+		seq_printf(s, "pg_upmap_primary %llu.%x %d\n", pg->pgid.pool,
+			   pg->pgid.seed, pg->pg_upmap_primary.osd);
+	}
 
 out_unlock:
 	up_read(&osdc->lock);
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 32826282d87f..0df0f58fa7ab 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1152,6 +1152,7 @@ struct ceph_osdmap *ceph_osdmap_alloc(void)
 	map->primary_temp = RB_ROOT;
 	map->pg_upmap = RB_ROOT;
 	map->pg_upmap_items = RB_ROOT;
+	map->pg_upmap_primaries = RB_ROOT;
 
 	init_workspace_manager(&map->crush_wsm);
 
@@ -1194,6 +1195,13 @@ void ceph_osdmap_destroy(struct ceph_osdmap *map)
 		rb_erase(&pg->node, &map->pg_upmap_items);
 		kfree(pg);
 	}
+	while (!RB_EMPTY_ROOT(&map->pg_upmap_primaries)) {
+		struct ceph_pg_mapping *pg =
+			rb_entry(rb_first(&map->pg_upmap_primaries),
+				 struct ceph_pg_mapping, node);
+		rb_erase(&pg->node, &map->pg_upmap_primaries);
+		kfree(pg);
+	}
 	while (!RB_EMPTY_ROOT(&map->pg_pools)) {
 		struct ceph_pg_pool_info *pi =
 			rb_entry(rb_first(&map->pg_pools),
@@ -1681,6 +1689,44 @@ static int decode_old_pg_upmap_items(void **p, void *end,
 	return decode_pg_mapping(p, end, &map->pg_upmap_items, NULL, true);
 }
 
+static struct ceph_pg_mapping *__decode_pg_upmap_primary(void **p, void *end,
+							 bool incremental)
+{
+	struct ceph_pg_mapping *pg;
+	u32 osd;
+
+	ceph_decode_32_safe(p, end, osd, e_inval);
+	pg = alloc_pg_mapping(0);
+	if (!pg)
+		return ERR_PTR(-ENOMEM);
+
+	pg->pg_upmap_primary.osd = osd;
+	return pg;
+
+e_inval:
+	return ERR_PTR(-EINVAL);
+}
+
+static int decode_pg_upmap_primaries(void **p, void *end,
+				     struct ceph_osdmap *map)
+{
+	return decode_pg_mapping(p, end, &map->pg_upmap_primaries,
+				 __decode_pg_upmap_primary, false);
+}
+
+static int decode_new_pg_upmap_primaries(void **p, void *end,
+					 struct ceph_osdmap *map)
+{
+	return decode_pg_mapping(p, end, &map->pg_upmap_primaries,
+				 __decode_pg_upmap_primary, true);
+}
+
+static int decode_old_pg_upmap_primaries(void **p, void *end,
+					 struct ceph_osdmap *map)
+{
+	return decode_pg_mapping(p, end, &map->pg_upmap_primaries, NULL, true);
+}
+
 /*
  * decode a full map.
  */
@@ -1815,6 +1861,23 @@ static int osdmap_decode(void **p, void *end, bool msgr2,
 		WARN_ON(!RB_EMPTY_ROOT(&map->pg_upmap_items));
 	}
 
+	if (struct_v >= 10) {
+		/* crush_version */
+		ceph_decode_skip_32(p, end, e_inval);
+		/* new_removed_snaps, new_purged_snaps */
+		ceph_decode_skip_map_of_map(p, end, 64, 64, 64, e_inval);
+		ceph_decode_skip_map_of_map(p, end, 64, 64, 64, e_inval);
+		/* last_up_change, last_in_change */
+		ceph_decode_skip_n(p, end, 2 * sizeof(struct ceph_timespec),
+				   e_inval);
+
+		err = decode_pg_upmap_primaries(p, end, map);
+		if (err)
+			goto bad;
+	} else {
+		WARN_ON(!RB_EMPTY_ROOT(&map->pg_upmap_primaries));
+	}
+
 	/* ignore the rest */
 	*p = end;
 
@@ -2130,6 +2193,23 @@ struct ceph_osdmap *osdmap_apply_incremental(void **p, void *end, bool msgr2,
 			goto bad;
 	}
 
+	if (struct_v >= 9) {
+		/* new_removed_snaps, new_purged_snaps */
+		ceph_decode_skip_map_of_map(p, end, 64, 64, 64, e_inval);
+		ceph_decode_skip_map_of_map(p, end, 64, 64, 64, e_inval);
+		/* new_last_up_change, new_last_in_change */
+		ceph_decode_skip_n(p, end, 2 * sizeof(struct ceph_timespec),
+				   e_inval);
+
+		err = decode_new_pg_upmap_primaries(p, end, map);
+		if (err)
+			goto bad;
+
+		err = decode_old_pg_upmap_primaries(p, end, map);
+		if (err)
+			goto bad;
+	}
+
 	/* ignore the rest */
 	*p = end;
 
@@ -2658,7 +2738,7 @@ static void pg_to_raw_osds(struct ceph_osdmap *osdmap,
 	remove_nonexistent_osds(osdmap, pi, raw);
 }
 
-/* apply pg_upmap[_items] mappings */
+/* apply pg_upmap[_items] and pg_upmap_primary mappings */
 static void apply_upmap(struct ceph_osdmap *osdmap,
 			const struct ceph_pg *pgid,
 			struct ceph_osds *raw)
@@ -2717,6 +2797,23 @@ static void apply_upmap(struct ceph_osdmap *osdmap,
 				raw->osds[pos] = to;
 		}
 	}
+
+	pg = lookup_pg_mapping(&osdmap->pg_upmap_primaries, pgid);
+	if (pg) {
+		int osd = pg->pg_upmap_primary.osd;
+
+		/* ignore mapping if new primary is invalid or marked out */
+		if (osd != CRUSH_ITEM_NONE && osd >= 0 &&
+		    osd < osdmap->max_osd && osdmap->osd_weight[osd] != 0) {
+			for (i = 1; i < raw->size; i++) {
+				if (raw->osds[i] == osd) {
+					raw->osds[i] = raw->osds[0];
+					raw->osds[0] = osd;
+					break;
+				}
+			}
+		}
+	}
 }
 
 /*

-- 
2.53.0


