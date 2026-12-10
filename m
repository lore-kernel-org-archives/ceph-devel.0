Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872013;
	b=i+Cn4A/HTb3YkdiYlT5h+Q2vGUxHiVAsnlf2wC2ZHSRigKtg4GUpA7k2skpvJKze1QHW
	 p1aEXspLF+F4n0BNhGgGTvZaxYCLLYw3YjiukQfKZIq5zlDSUDD78B7ZbQ0du376a6aKv
	 6gf4ZqFAPO52omrQhn4YbfVH9EXvmen/kI74LwR5MHVTCAeig53hKx5PcVAn7Pp5jecvB
	 dvlTfqLDJzPfq67rDihYVyGMAntLYnkxQKc5wHf6U4iz/61xuO796OQ1k44k0724QlPPr
	 1gauz7tVQJfgx4q0tjN/3V/m0HxL7wCoascjPlGK0pS3WizlNmWPSPVnYuer01PrUDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872013;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+wG5kFTa2g0Pj1RpOBAjaE5PCFCRs6HDVXskdYNnwQ=;
	b=es2OpHIORytVKBbM+CmddacVNXlziZXOXENKUL/PhjaNKoV6fYirI4pO+tRidNc3Hg+F
	 cChXibtXmN61kSzVioZL+5Yj63/tEaeGb6bgsaCjyrc5LbSPKBduNuKigK2Ft08P2geQZ
	 VSxEZSS/UyJKZJOErOEG0t/EC8QB4gdUTuKFe9IzFNvdPuwrK6ImDUgg1E482JHV7MQF3
	 WMoemkgDOJkbQ08JZOYol92W+oueVqRVfIqZpPfGCrbgGl2mBBe+b5/4TB/QxEcltidDH
	 o+V5mJjXL8LDSJXKRYixfKuS3yNnTvMSgXce117Ukf5BpC1qguJ6uNTBy0+En2g3w8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPeS+b4T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D037606A33A;
	Thu, 10 Dec 2026 03:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPeS+b4T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872012;
	b=e748awDWYhh6A1cwSmZ2FnjjGVLaVMKSvnSleY2EBDWgRmVeVkwWnO23/LqT/JFGOdC0
	 f0xBAqWY04jsy6RBHnmTac1CbMSSn+f8zXstXBuqdIHPGm895RpCbVbmnAepwZh91h6hX
	 O4yGhs0Qkc6o/I5Pne30IaqSYsIxvqvWx5z/nPzqWaKMRl3Rn/OzfCZHi2iMTWmylQTkD
	 cTxXA830bZJ7m3ONBxQ9j/BIxSd8G7ScL0iQpRMLfyYCVEhD00/gAHnY0NsMp+Hfg0f4M
	 p03akk+YNHbRuPjE8eu6afJbGSocJTZR+1NIDnflI1DvcQUWVRr4YHy35azBVBTOWEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872012;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+wG5kFTa2g0Pj1RpOBAjaE5PCFCRs6HDVXskdYNnwQ=;
	b=XeGZoT8Yw1CdDNXq1DwoRCfKNGR+WMxCVfBwUBrGjXUDbOGZsc4ao9ffy8d5yLjEE6Y9
	 qRo1lzDVvJPjfHF9MG3oWjik4k0WUWDIoLDAlaGcu+wK88VN5lzhq2kjFmrNvCWYe3EF/
	 xzGdPzp44b4sQrpHjJFDUx0d/7mHdiMyt359dtVWdW8kjgeCaMQoTqzsyg+9CUg1hqs7R
	 4cJeXOqFk1Z/EjXXjijKUZhfgIvTx/uWcYefZ5wi9UQir75wbnVNGYrHaW4qg4SJDtOaE
	 TX3T9bak9v3Ef35/y7ioL1yo81wM/CNvFcGztEROZRqMjzUIDyVkICIl5TgR97s4QoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C2511F00A06;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872012;
	bh=3+wG5kFTa2g0Pj1RpOBAjaE5PCFCRs6HDVXskdYNnwQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YPeS+b4T5n3kvixXohWFLGMpnwGHwsjEVPYbj1XneNZTIkYcnjNv5ekELx7zdNIqA
	 xDlKvffhGKEX273p0YGnUZqcSVIqfGWq+XXGtlgFxIKOS6E22BMZtE0pe/hCG6IyYR
	 uYnY/r6BJFuoAlP94N1YXwKyri1dWCR5vEtGnCPzbLAJzD9DELNARSF9LCGnTMLpXV
	 Hzf7TyEQS2j2wqjgDX2vCGSQvaXfIsLWqfsMWYi6hyQ7DaOu+30ZzN8tEll/cIM8zh
	 e/4fWWMrdDujoB6xPCGxQl5aDI4x/8ipZhsrPNWac3PUasYanRp2YXt87s5Mc5f9CJ
	 SkNu+895wvSWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC5C451D49;
	Thu, 10 Dec 2026 03:06:51 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 04:03:28 +0100
Subject: [PATCH v3 2/5] libceph: don't leave the OSD arrays half resized on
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
Message-Id: <20261210-b4-libceph-upmap-primary-v3-2-8d0bedf164bf@clyso.com>
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
In-Reply-To: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872009; l=2797;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=WRmaEyjivb47KTO+LCaNLDUMoial2MhUdTFYQ+JGY1M=;
 b=547Nk2UwWvUNfInhHkzZd7D6QlsJk1iyeBcg1oVPCFIsUqsqeWpfhq8FXhSgfCba9C54ZrP7C
 PMqcZuLQUJxDBaO4WOBdMb/jKmkn9qYhnkWxyCQl1zs/uvhhlta5MDi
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
index 0d418af9c5f6..32826282d87f 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1217,6 +1217,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	u32 *state;
 	u32 *weight;
 	struct ceph_entity_addr *addr;
+	u32 *affinity = NULL;
 	u32 to_copy;
 	int i;
 
@@ -1224,13 +1225,22 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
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
 
@@ -1253,14 +1263,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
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


