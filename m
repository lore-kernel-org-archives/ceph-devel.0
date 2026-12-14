Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250700;
	b=F0+iuI8cR5IrSKMVqG3r+Z27T0enjSnsFM1oKs6WK2ZeibCyMZxh50SkAtBzJGJpFB99
	 /4QC66EpqJ87P7zY+bnRetrbuuPns0mBVP96dda6EJPSOXuB2uHakk6rAg87y+gCoGkSO
	 YaSAIc0JrJk9fUdrWzbNWI5eGhMj6aWyfB9kj1oIkwVEjAfqx3Vkq63d17o7CbYOyS85r
	 AcqNpsh7uezJu+IK98xJtpW8p91tpKEfQxfXQgdVDysaLDsboJfkDgBCQm8LNpLXdLYIy
	 opq+eQsrITW5Q4T8E9cAaiVK8QaYyQvYOZNeX9+EnCfG44EIvKCQWmU+Ur+EQGDB0Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250700;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zAo5roXcZQ+G9Y2bmbU+UWZnKqFZbF62UlD6F0lE1Pk=;
	b=QQbHESik4PKPrVnJgbrEERvs7zwGV2aAsRPkq2jcLQeY998DWUY8wHLJjTHw50ZxY7Vj
	 Sm0CCFbeoBZjuvS0fRoN1JjqUfYCXCXgpSeCXcoRWQFgi3tJ0gQrKnMyxjcy2mDhlNMI9
	 HoaJ+1kGAPDteJ9ZTfcC5yhRXfgrpmJ6LHUWBoxXZB+EC+q2DuW+lOESBkAJS6CGwjOG3
	 gxYr2qe08y5tKlEsOhDSJnTCMFpRMhmsz0YUBmLCb2WbNQgJn/9+o2uH+PSqjIGXb4xgz
	 SdtFoxJOwMmZQy022+CrcxWm2kBF0VF26pBkyjp58g+Z9dZNkHWsxzw7LRxYOTsB8KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNhsbvyc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF041606A68C;
	Mon, 14 Dec 2026 12:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNhsbvyc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797250700;
	b=nCiFulxcA3LE41ztKm3O05r6hzwA7ypK/FO+IqhTP5vaWq5b1s5OJ1OgPmJ3k8P8+J5e
	 oKcqteK/1WoNaNAW3Y3ULlkqo8s9gUDRQckBxmlw8lDuxGkFABxyk7cSlUYfefxOwTc+m
	 9IDdJGGgfEMDEpZoIpuU4EN0KXp80/P465rrr+Y77wws/6kL7EMm/OauZOh3w0L7l7lCr
	 WP+NjcoeZ/Z9aJUqYwmvxyLKl7o41qLSgYPjuhMv7aOTWNmNPpuMfxDzxGGsxxrdtg7FO
	 iaePKioRkC0UAzZ15koqH9liUG1LePA60GXBbCXZBn3cEdeIFQnDwF9vhNGx9874p9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zAo5roXcZQ+G9Y2bmbU+UWZnKqFZbF62UlD6F0lE1Pk=;
	b=kC3j/ppAGDcNKEVi4syywxhq5O0/eU++9IwTM8ri5MNtQemIrt8Kf5xGYvL2Vk1YLK5c
	 08v+N+zMfSREtKkxShqNyE31VRQIiSuazkdFXrTAhw62KDCE7opmdCIW11r15zp77g97X
	 ca/fefFWXLt6e/GOwfaQ9Ipzn2RAQYPeWjOfbj2IxsotuJqELZ/4yntV6ljFdulxQcWyW
	 UBLBKu4sG2IEAIjy1IbeYbJikLiPKnb1DKXGTWNRUMZlwAC8Qf4UzwsZdlw8qyZwjZ+cq
	 bEFoVj9GF9Tm8BlQBsSeOqN3ujCUwXLsndva1wdL4o7INR9jeW+D53XNFnuX6iXW7rQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D6FF1F01566;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250700;
	bh=zAo5roXcZQ+G9Y2bmbU+UWZnKqFZbF62UlD6F0lE1Pk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mNhsbvycqzfm6++5uWc0OcqqwKrZG3jDbYmZESYe81hemzGVaAjxOUAhIVE5lj3gp
	 dJlYdWh0yN9fZGM/lpB27/teHnaGeuWU9c5RGCKk4GLaIkjjeK+/GyJiHmPnIAEuIK
	 fzbYeKF6yfiNKi+cvqlvgUbZ+SwScA6+NY1vc/1ec6PSasDxDsp2AbIs4jum4iWNy/
	 Wei45OrpmYiNnrQESNZiW1r8QDYxtGs5itz9nyqJv/v330Jg0tAgqRNonEXaIoDVWt
	 +Kg+63UWemUvaH+d2jPU90DWyuiSIhTxbR+FVGc1wept7ORCa4jbmVHg/8NcRYMQ/G
	 jZ/ci4pVESJmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8FD053B84;
	Mon, 14 Dec 2026 12:18:18 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 13:18:12 +0100
Subject: [PATCH v4 4/5] libceph: decode and apply pg_upmap_primary mappings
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
Message-Id: <20261214-b4-libceph-upmap-primary-v4-4-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797250693; l=6873;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=K7cijy3qOU2YJF3t0y1Y5gMtYHlXyzPgz/QIhfkDCvQ=;
 b=P9N5q10ivOLrhQ6MhDcFZfudClcyA75PTDAPrzbZ3CFFgW4fdbdB/Bg5iY2Tai47ZiBxCQZ2c
 vovfEoWLOpbDoSP3f6QaGmiXKuwQ2onODb6BFh48ixdrsKDCFERr7QI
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
index 46a674532dc4..c75deb356eb9 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1195,6 +1195,7 @@ struct ceph_osdmap *ceph_osdmap_alloc(void)
 	map->primary_temp = RB_ROOT;
 	map->pg_upmap = RB_ROOT;
 	map->pg_upmap_items = RB_ROOT;
+	map->pg_upmap_primaries = RB_ROOT;
 
 	init_workspace_manager(&map->crush_wsm);
 
@@ -1237,6 +1238,13 @@ void ceph_osdmap_destroy(struct ceph_osdmap *map)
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
@@ -1724,6 +1732,44 @@ static int decode_old_pg_upmap_items(void **p, void *end,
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
@@ -1858,6 +1904,23 @@ static int osdmap_decode(void **p, void *end, bool msgr2,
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
 
@@ -2173,6 +2236,23 @@ struct ceph_osdmap *osdmap_apply_incremental(void **p, void *end, bool msgr2,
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
 
@@ -2711,7 +2791,7 @@ static void pg_to_raw_osds(struct ceph_osdmap *osdmap,
 	remove_nonexistent_osds(osdmap, pi, raw);
 }
 
-/* apply pg_upmap[_items] mappings */
+/* apply pg_upmap[_items] and pg_upmap_primary mappings */
 static void apply_upmap(struct ceph_osdmap *osdmap,
 			const struct ceph_pg *pgid,
 			struct ceph_osds *raw)
@@ -2770,6 +2850,23 @@ static void apply_upmap(struct ceph_osdmap *osdmap,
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


