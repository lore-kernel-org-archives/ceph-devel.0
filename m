Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797670540;
	b=MZW42Y7k3lMCVQrpBC1TlBqBLa1X6lBM2+RwIUodgHKJy92KhwdkHGkMtscI8nEP3+Ct
	 y8OijfvWpX0GtyzhPwoinkLVzfCQ/L9o6b4z4eTOaJtuT3CpEZtZsS1IbtgD3ukt2sxxb
	 IYsmoQIC1AbY5ZBPjJfN9ghni3EE6MGmrjR//V/UcoN64EROpcN0AKsPJA9A6EtEDL7CB
	 5dubYEtZVmKAM3B8IXSp99Nb6LCHravyeTfT74mdXI5Us0+iWnu1lwyBD2zXgG4mOhRMu
	 /bf/wCHOKOInUccTFST6JogwCsws66xGoZn+Qrw3Qq9/ZicinPhJCVcXH0cQ4QP7+VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+sxZO90Nbk0oOzQ7nl9QgYeg/R/NpSw/w2zecEnFTcs=;
	b=FSEF2Dq2kFflSAmpvPfL/9oDtg2ygJMjqz9ghfKbh83mWOnO7t6USK2TK/3xWhyPoUPj
	 K7FdOToPvIy3unQU0bRBVPIS8DZbr7MvyK7KPOi6WQ68N+oGQhKqMkwxWF2gTseFA8NHi
	 X2zop4CTfRYW1BBJzJ3aHInTHRidq2ogVQHvKxem6ZAAU80eLRWH06yvia8ifrY3mQWKF
	 8ZZzeCawcHe3D6D7LOkegvmM8qt/MlpYv4tlfNRlHQo/4ILkDLd0Hekw2hkqq5q5EY7bl
	 OgwofIe/vvkpXJyK/JuFfxtRkTjDrfB2hqQDAxhjeUnaj3+CWmW052fFka5gYF8KkJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCISR9hs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A47F606A33A;
	Sat, 19 Dec 2026 08:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCISR9hs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797670539;
	b=hV7JCCHq49jzGjD9pZZyPHDgl+tyr7ciZRc3gRj0jDYLTj3bd+K9CIO54Ch5r28YWmbA
	 7WiSYBGVWPfkTcdwEySPvGjkqAT/MgBWSvmczola/UXSi/Thol0boGRwciqlT009ZwW0V
	 Dnw0eN3qSJdCClMwhGnD55c2kazGTwrEe3CA4xz+hjyMYeosjKhn+9E7mkvbHniMX7XVO
	 zuUSmEh/vIhFAPka1sZRbx3mqpsJCZQTQA4wJaB0xFY4O0fGH1KRA9P7aFWj2QsnW2whb
	 ueIn4HgVWAGgkT4oTP0F56iz94GufwHY92+tRoCifqjvew9FdOHsYcQeGHVRWsOJ3ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797670539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+sxZO90Nbk0oOzQ7nl9QgYeg/R/NpSw/w2zecEnFTcs=;
	b=XvlfzQZZUmRvKJmZfuwY2biAQbqIl9VqEwb44INwaImC/YEIIjec4dinJ12ZG43aTl3u
	 Gzgv/2FC8d2UuukzPNg8hRLvzHh8EgPcMz4Y0vjN+4Za7R8TXGIYJMo/Zrshjzo/GsbzC
	 ZIOWG6U7wLsUTNsOIbcgzkjTx5SDw2EZvglK06LC+01tEbtm6IMRnw2DWQB77TKzFjmOC
	 0h/6OScAAa2Agsx+rJn37HFdj9jK41aIQg9pSqbJ+3Byw9n7CI1QRKcLsTwjXKbWZyAfK
	 t8lYt3NdZ05/H1PecI+Q6EN3mo+xFDByt98tHDgNUHmzv3csexSnJqzu+IX0JPIidBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1015E1F000DC;
	Sat, 19 Dec 2026 08:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670539;
	bh=+sxZO90Nbk0oOzQ7nl9QgYeg/R/NpSw/w2zecEnFTcs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BCISR9hsA6tLEJOpyaowty+xaTIdobbxuQ2BvzMZGvvYglUdsm4uLV/W0+hAW3gqh
	 5aOBs+7AkI1Jtt5BvoKsLQxrhdqoehnqSFXHvqoPz8T9SxLrhCzhPfcpGdiiwed34t
	 dgqk8PQbIVezudVn0PqcqokKYSZ2os5XzYuB4oRN1Cm0GG4gAyzaKDoTHx3S/z2x/S
	 5aVXzjrbX4A4M7m5yn70FNZzsTWCwDimseVXGh5evY28+tMjsH6iBbtMV2GlWIVbVb
	 aqteVzqLQtnCu0BdU/8xzSmYepwLGWNKTwDk6Gnbm07QzkWET0OL2YgVu2a7yFBzk6
	 hBlg6KfYuwVwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F17F5578E;
	Sat, 19 Dec 2026 08:55:38 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 19 Dec 2026 09:55:14 +0100
Subject: [PATCH v5 4/5] libceph: decode and apply pg_upmap_primary mappings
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
Message-Id: <20261219-b4-libceph-upmap-primary-v5-4-91a551b848f8@clyso.com>
References: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
In-Reply-To: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797670534; l=6873;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UIMLN1SNb4qHGnVYdIp8sVWun3RBh5yxI1TwngMuq1w=;
 b=nNVvkHE82QTOw4PH26FSeqRKTekuBXh6HWVJ5LokyHjCBiei8c8kVtS/nN9lGyEiawrgIKaw3
 gXjG2GJI4maA8fqbIT30f1Jsy5oSj0Et/MLG2ccrPVpupsQHzDoG8JA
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
index b3bce1b03fb5..6629a0fee4a4 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -176,6 +176,9 @@ struct ceph_pg_mapping {
 			int len;
 			int from_to[][2];
 		} pg_upmap_items;
+		struct {
+			int osd;
+		} pg_upmap_primary;
 	};
 };
 
@@ -197,6 +200,7 @@ struct ceph_osdmap {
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
index 21990b16e76e..939a9393cd75 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1204,6 +1204,7 @@ struct ceph_osdmap *ceph_osdmap_alloc(void)
 	map->primary_temp = RB_ROOT;
 	map->pg_upmap = RB_ROOT;
 	map->pg_upmap_items = RB_ROOT;
+	map->pg_upmap_primaries = RB_ROOT;
 
 	init_workspace_manager(&map->crush_wsm);
 
@@ -1246,6 +1247,13 @@ void ceph_osdmap_destroy(struct ceph_osdmap *map)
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
@@ -1733,6 +1741,44 @@ static int decode_old_pg_upmap_items(void **p, void *end,
 	return decode_pg_mapping(p, end, &map->pg_upmap_items, NULL, true);
 }
 
+static struct ceph_pg_mapping *__decode_pg_upmap_primary(void **p, void *end,
+							 bool __unused)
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
@@ -1867,6 +1913,23 @@ static int osdmap_decode(void **p, void *end, bool msgr2,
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
 
@@ -2182,6 +2245,23 @@ struct ceph_osdmap *osdmap_apply_incremental(void **p, void *end, bool msgr2,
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
 
@@ -2720,7 +2800,7 @@ static void pg_to_raw_osds(struct ceph_osdmap *osdmap,
 	remove_nonexistent_osds(osdmap, pi, raw);
 }
 
-/* apply pg_upmap[_items] mappings */
+/* apply pg_upmap[_items] and pg_upmap_primary mappings */
 static void apply_upmap(struct ceph_osdmap *osdmap,
 			const struct ceph_pg *pgid,
 			struct ceph_osds *raw)
@@ -2779,6 +2859,23 @@ static void apply_upmap(struct ceph_osdmap *osdmap,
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


