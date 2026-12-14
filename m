Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250699;
	b=EW+YbUohHv5C5Ft7uA+GyEaLURAqi1UMVQkb/wTAEibuOjurHzBev6JbPjjLouRCtDRT
	 fR55chWakjHDQVyEF8mZXGeLbAL2aEWHK+830hICOKI9l7pxTU6JjNB2+quclSdNtKKrz
	 ljWBxcYb7m/Vlu14x+iXeIMM0IW4ow8Oaojs9zsMhylbp/m/TWeDazu6eZ0LfdcNmi5nB
	 yXGNPT0rLq2817V3uCoUBOi40qpvZ6AIIgAQ9QfkC0WHjgAWn+j6kKzA5RmVoLdWmac97
	 GM1zdmO6xdDR9CIEjDqOlvfTYl1SZnv1Uxpi05E9WJs8DAi7yNg5S/eOnhWDzv+CP1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250699;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=03QEPzsgLPnWmEkjvy8IhExcev/qSKLDo4qyHR8ays0=;
	b=ZPXJrXR0itFTGo9X8vD81J2iCG4OE9KhnT01njVIbQhFLLSqrCV1168tDWuu7/On3+Wu
	 Gepql4Rbar/XS/HyxvLAHotWH7BgmlgaY3TAlaR/KydCb9p3tBKzohDj1gaiDHJ0Yxim7
	 R89wARmkSZ1EXxHtfW2uCar0A5k1m5yLxe2rG78rS/PRENh6u/oEZwppWrNX6KwPNJ+Pd
	 Y199hnGqWYZuyJVwXCCSuet7HJYj9dufWR9YXJqodMgbfFN/91/BXblznJJVGTXit5I1M
	 BwVyZbAn74/D9I0RMzLkXdKzCV5tYPkWp6hv81SEWN5o/cHhIfdJEb/XUijbGZdGIzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5LuLO2B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B194606A32D;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5LuLO2B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797250699;
	b=Wv8IlELbbSHsmAkwqdX7XozAcFkQrRFwBlNBPYK8NY7SVWMkhLWcmtTkTwmLB/hzpVM1
	 b3wXjzVM9Z0SZtKRHv2Vz7KoInmu1EbdqtAd5VMUhUgDUtWctf0sQAEuZL07hC+ViesZf
	 HZgG5FoTgjXEl6l4uUzah1oTsmjignmTPbxd8l5qi73VPQpsjj+d40Cmu8xfb6TSZIo5s
	 a/iqxzPqc8TADkxM9x2HamHaLNby1+CNlZ0B5enaoTVrfItVG/A4ZfxFzFezhXWQXxzlB
	 xAuYfjVjg0MzMpgBTFrAtl/wXPjuiisB8DESNlqX8/xGaW8DGNgZnsohROmw0gdR7gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250699;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=03QEPzsgLPnWmEkjvy8IhExcev/qSKLDo4qyHR8ays0=;
	b=ptvo2GP1doM4wzybf20C24NHlhPasKq7VZIsc46aoZoUY+lDF+obU28zv9+nK4+zb6Er
	 /rAFD1SKJpOwTiJmRXNS0gddqkRH+j7ickx1VZvKctICRCpkUn5DbiVOEAgaZ3MTYBmsJ
	 5vqsjCstqThI0EWPF9pBlD1UE2aDwimaxx1GzN8vjAiquHYM9xQGkGK3baM/zNDTQ79dc
	 wthuFRU0k7Q/8zEUqedWjx4KjSVlCz6HfOo2RUJa0Zymb+h1QVuVyfZfIcmojjL5SW6XJ
	 3LkfJjwSGp33u0my04i8L2wPKbMWLorNoINqvdNhb9RD3Ghbm41KvQPDXxb7xlpxpfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 024AA1F01563;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250699;
	bh=03QEPzsgLPnWmEkjvy8IhExcev/qSKLDo4qyHR8ays0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q5LuLO2BRSSQET1qapNyOsvlPQxxqHBFDtuN96gQAi4ljCE7LHibleRo2K/a/dpMV
	 gg8clINFWmoIGVvg0E/40xMavbpjXGR4yGMw0lwtyR6NEhBTCI1iPx3SYgPGowoCN7
	 Ml8AAChHfD9TaP7568Tm28l/XOTFBiMrQah9YlNqTjMjqshMtfR/7pFNXQ+eyPLKH4
	 k2lthJLBNlC+/ZF+0QSq07e4dN4sRZ6dSAoAAj8GnOhCp+sgxSDGM/4Hrm0+DZwhuq
	 kuLFwIdSajbDLeaZnhR1ETUxlePBWA7YcSWOxdyltPIVZ/6kETSklB2I0EoyPZaUX5
	 zypgfe1+Ok4wA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80D7453B7D;
	Mon, 14 Dec 2026 12:18:18 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 13:18:10 +0100
Subject: [PATCH v4 2/5] libceph: don't leave the OSD arrays half resized on
 -ENOMEM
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
Message-Id: <20261214-b4-libceph-upmap-primary-v4-2-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797250693; l=2797;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=1OT0KdudLvmH2TUwUUz+ck8GyDeLHLtFRMiHDsyIrbo=;
 b=TVk25BmQ3LcULKeLgB9HNui/yhMpOcwXkXzJRDRGc4d+H+/us+xKbt8Svi7aBvT1sQ8+7pAIS
 dA+uH/TMu3WCq62Vd4UcX30NRVXdUJO0WkZc+jUoQgyyTWxvE58j1Mq
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

osdmap_set_max_osd() replaces osd_state, osd_weight and osd_addr with
arrays of the new size before it allocates the new
osd_primary_affinity.  If that allocation fails, it returns -ENOMEM
with max_osd unchanged, so after a decrease of max_osd the three
arrays are smaller than max_osd says, while the affinity array keeps
the old size.  Everything that checks an OSD id against max_osd then
reads and writes past the end of them, starting with
ceph_pg_to_up_acting_osds() for every request, and the map is left
like that until it is replaced.

Allocate all four arrays before changing the map, so that a failure
leaves it as it was.

Tested by failing the affinity allocation in a "ceph osd setmaxosd 5"
incremental on a map with max_osd 10 and a primary affinity set:
before, osd_state was left with 5 entries while max_osd stayed 10;
after, all arrays keep their 10 entries until the full map replaces
the map.

Fixes: 2cfa34f2d67a ("libceph: primary_affinity infrastructure")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osdmap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 9d742d3c77f6..46a674532dc4 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1260,6 +1260,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	u32 *state;
 	u32 *weight;
 	struct ceph_entity_addr *addr;
+	u32 *affinity = NULL;
 	u32 to_copy;
 	int i;
 
@@ -1267,13 +1268,22 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	if (max == map->max_osd)
 		return 0;
 
+	/*
+	 * Allocate everything first: the arrays must not be left with
+	 * different sizes, nor smaller than max_osd.
+	 */
 	state = kvmalloc(array_size(max, sizeof(*state)), GFP_NOFS);
 	weight = kvmalloc(array_size(max, sizeof(*weight)), GFP_NOFS);
 	addr = kvmalloc(array_size(max, sizeof(*addr)), GFP_NOFS);
-	if (!state || !weight || !addr) {
+	if (map->osd_primary_affinity)
+		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
+				    GFP_NOFS);
+	if (!state || !weight || !addr ||
+	    (map->osd_primary_affinity && !affinity)) {
 		kvfree(state);
 		kvfree(weight);
 		kvfree(addr);
+		kvfree(affinity);
 		return -ENOMEM;
 	}
 
@@ -1296,14 +1306,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 		memset(map->osd_addr + i, 0, sizeof(*map->osd_addr));
 	}
 
-	if (map->osd_primary_affinity) {
-		u32 *affinity;
-
-		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
-					 GFP_NOFS);
-		if (!affinity)
-			return -ENOMEM;
-
+	if (affinity) {
 		memcpy(affinity, map->osd_primary_affinity,
 		       to_copy * sizeof(*affinity));
 		kvfree(map->osd_primary_affinity);

-- 
2.53.0


