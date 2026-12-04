Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366352;
	b=bdEupXF4TyZEQEZlCzqg2vLqpH186AtrkVjbW2b9dif7VzMaZ8lpJhuL2i4RLt7BoIdw
	 SES2dm/CStl9+4BKYodRI7ITMWpF/rRSmbpGuAIMRq5UAcQzXIs555jPW+QYJ3RN06j9Z
	 ac481FEvzjjJasFoRmp7DYohVvjjyIAVGrlgZA4siqYMiuzO2NaAJ/lJWpTdo5BBqZcpZ
	 sEvNzbtuuW0IlLaVOH4eIuez0kpPv1401iddrwTMiY+O7L3KhAjbQNKpc0bxo0PPH71pr
	 al2jCZ8ZfIWqsbqeBHzeweLhH3oC3dLpMmoBDb8PJf02IqLf6a5wEVr5FtGVt4iG8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366352;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WCDEbWYpdZXGSd9Aa98YvUhMcVl3lA1X8UGKtXUwmFQ=;
	b=qCQV9TOKWwvYtK4KqlX7UMrU5ONUDMpPk+ObYs2DleH9eutG6nWydtXLfcmZvKSPDaaj
	 sVdNL/exa+xiOzotM5mOrLdXUtwcmmEEBJ7JqxqhJCdD+gtvDhCyuZcYQynQSrlu2jnV8
	 642+XeYhTbnH03pTYQ72aWiIckGWLkQhbY1YmBbNHSf9nttI5uCc1cVDV6eH1zZk4QG/m
	 CgMM6rXVwZVvQrbc1gtahJzh/UKjaxlq2NjKEwVdGGh7t1kPwE1AK6Ali994zyCOgRiSm
	 Islx/s3eSG2B8m52ZoDHFRr+Gi218IvI2vXpBLCBMVan63CkKq0HXVojz/I77CyekwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=S3iHlD8t;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Y4d84yGb;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D845A606A322
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 06:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D845A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=S3iHlD8t;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Y4d84yGb
DKIM2-Signature: i=1; m=1; t=1796366351; d=alepacheco.dev; mf=PGIxYXVqeHd2
	eTR2bzJnNDJvaXhiNWpvNXR4NHFweTd1amhuZ3ppYmRvdmxwYWc2cDM2N3FAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:cWVuRigXJb6JCZd5Zuff4Jsv1osE5ptxN3ZRJTu/MYbMzr9MkyF3
	qjz6bJvd+03x5Tnn7VKbU6GHxPsPhi5KgZFnIdNv5HGXJFT0XguElST/TSjEF55BpmYmKPOq
	MU0Uggr2xxaKAh8hxq6jhnfnyAjI3tcQtPstlixflLbOcnCIaKlOW93vDwbbHkzy3nLbHik1
	DWP0uX90Wn8tuBjOrh6BHBI8lmTU9NjIjTEqBeM9I3v08C8BZpLT4aFTgRasLU1PgB6zll95
	wfmRBySVFKKDE/h6xTPDH4mHDHXX2E5da9GoHYQTkMO+BkmPi3DCnsJUu+LcSTs5UffsnO3o
	Cw==;
Message-Instance: m=1; h=sha256:H1m2SfErBqZ3+BaFuFZV7w9U0d1JK7Q8p1tMCJOi
	63Y=:WFwF1Lujo9P8q0ASR7okGOs3gAPfjlJMBBmpGrPx8c8=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796366351; x=1796971151; bh=
	WCDEbWYpdZXGSd9Aa98YvUhMcVl3lA1X8UGKtXUwmFQ=; b=S3iHlD8tFpfCNTCn7r7G+N1tiQB
	uPAK38sxSNGtfPHKf0CYXEWvFxpqBiCaN0eNBawuB3c8X1OigfLG8GDhsPoBKMxvM9iOlfm1f/j
	z+FW4Hm2RFBJcV0ZbC0aXbytb302k8mwxr2eMb0Q+zc0oRAQMtxS+Go5ynDV3CqDG0Nq5+4887+
	ObX7pxRkeLTe1FPLNVH/2Ka5kTESWMTO2FS+rNh9YUf++X0IiDC9t3kc7l0sWK62kdXeWZcRAr5
	uAeOqu53UbO9/YPLJ/KHrCglRs4U9UHq0ESvKTi38rFFA/+3cQ5RbNvuMvg2k0HaIGpqoP0qL5v
	Z0IW5aRzuh/4Icg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796366351; x=1796971151; bh=
	WCDEbWYpdZXGSd9Aa98YvUhMcVl3lA1X8UGKtXUwmFQ=; b=Y4d84yGbYkR0tTSQZtezbnko5FO
	xUaWfXkH7/nWyX0U/BgNTLRzxsY0zyvUkXoCfDTTOFuKQKFCByP50hfOfBq7hUnRZLwtCNR8JSG
	+wY3dIB50cwnXUb1/7LPs8Smp/qT6omjhpt3667XtpynYwUDdMHZLUPAQJo5If80iTMCOSxV6CC
	enVYhFxDQxLTsRophqgIOmsK+b1f8KrrXv2Tbintwwjh8/piNFduluQiIw0qvwuBgShjE7Q9mdp
	pmw235MdNXp1v9pdUbZn/ONzqJEf7GPdeSFijM+FRWt9mTKBK4DQOQl6UFUa1sfnIoqJ7+EmMKe
	MsAwDqbND8tHI+Q==;
Feedback-ID: alepacheco.dev:5:5:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <HOS7shEqZmYFywmmpraekk264lIViqxNtVRZ@alepacheco.dev>
Date: Fri, 04 Dec 2026 06:39:06 +0000
Subject: [PATCH v2] libceph: validate CRUSH tree bucket node counts
To: "Ilya Dryomov" <idryomov@gmail.com>, "Alex Markuze" <amarkuze@redhat.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

crush_decode_tree_bucket() takes num_nodes from the OSDMap without
checking it against the bucket size, and bucket_tree_choose() trusts it.
The walk starts at node num_nodes / 2 and returns h.items[n >> 1] for the
leaf it ends in, so for a non-empty bucket:

- num_nodes 0 leaves node_weights as ZERO_SIZE_PTR, which the walk
  dereferences;
- num_nodes 1 starts the walk at node 0, where height() never returns;
- a num_nodes larger than the items need ends the walk past h.items,
  e.g. with one item and num_nodes 6, node 3 is both the root and a
  leaf and h.items[1] is read.

Ceph's builder gives a non-empty tree bucket 1 << calc_depth(size)
nodes, a power of two with a leaf for every item (num_nodes is a u8, so
at most 64 items).  Only an empty bucket gets 0 or 1 nodes, and an empty
bucket is never chosen from.  Reject other node counts for non-empty
buckets.

The node weights can't be checked the same way: the walk goes right
whenever the hashed draw is at least the left child's weight, and Ceph's
own maps don't keep an inner node equal to the sum of its children
(crush_reweight_tree_bucket() only updates the leaves).  With three
items in eight nodes, weights that lead right at nodes 4 and 6 end the
walk in leaf 7 and read h.items[3].  Return CRUSH_ITEM_NONE for a leaf
past the last item; crush_choose_firstn() and crush_choose_indep()
already treat an item at or above max_devices as a bad item.

Found and written with an LLM coding assistant.  Tested with KUnit
tests on UML with KASAN that decode crafted full OSDMaps with
ceph_osdmap_decode() and map PGs with ceph_pg_to_up_acting_osds(): on
the unpatched tree the two maps above trigger slab-out-of-bounds reads
in bucket_tree_choose(), num_nodes 0 crashes and num_nodes 1 hangs;
with this patch the first three maps are rejected, the weighted one
maps to no OSD, and every tree bucket shape Ceph's builder makes (1 to
64 items) decodes and places PGs exactly as before.

The h.items[3] read does not need a crafted map.  Xiubo Li hit it on a
vstart cluster with a tree root over three straw2 hosts, where the
root's item weight for the third host (0.3) was larger than the host's
own weight (0.1), as a map compiled with crushtool can have: a plain
"ceph osd crush reweight-all" left the root's node weights at
[0, .1, .2, .1, .5, .1, .3, 0] (leaf 5 updated, node 6 and the root
not), and krbd I/O on a pool using that root then made an unpatched
KASAN kernel report slab-out-of-bounds reads in crush_bucket_choose().
With this patch the same run gives no reports, every read verifies, and
the client's CRUSH mappings for that map match crushtool's.

Fixes: f24e9980eb86 ("ceph: OSD client")
Fixes: 5ecc0a0f8128 ("ceph: CRUSH mapping algorithm")
Cc: stable@vger.kernel.org
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alejandro Pacheco <ale@alepacheco.dev>
---
Changes in v2:
- Changelog: add Xiubo's result that "ceph osd crush reweight-all" on a
  running cluster reaches the out-of-bounds read, and drop "Not tested
  against a running Ceph cluster".
- Add Xiubo's Reviewed-by and Tested-by.  No code change.
- Link to v1: https://lore.kernel.org/ceph-devel/pd0tifl4cmVsJYvhLtXKDQAUwW=
7f3ntTg3E4@alepacheco.dev/

 net/ceph/crush/mapper.c | 4 ++++
 net/ceph/osdmap.c       | 9 +++++++++
 2 files changed, 13 insertions(+)

diff --git a/net/ceph/crush/mapper.c b/net/ceph/crush/mapper.c
index 17b041779..790ebe2a4 100644
--- a/net/ceph/crush/mapper.c
+++ b/net/ceph/crush/mapper.c
@@ -219,6 +219,10 @@ static int bucket_tree_choose(const struct crush_bucke=
t_tree *bucket,
 			n =3D right(n);
 	}
=20
+	/* node weights may still lead to a leaf past the last item */
+	if ((n >> 1) >=3D bucket->h.size)
+		return CRUSH_ITEM_NONE;
+
 	return bucket->h.items[n >> 1];
 }
=20
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 619e61aeb..fc244ecd6 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2,6 +2,7 @@
=20
 #include <linux/ceph/ceph_debug.h>
=20
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/slab.h>
=20
@@ -105,6 +106,14 @@ static int crush_decode_tree_bucket(void **p, void *en=
d,
 	int j;
 	dout("crush_decode_tree_bucket %p to %p\n", *p, end);
 	ceph_decode_8_safe(p, end, b->num_nodes, bad);
+	/*
+	 * Items are the odd leaves of a complete binary tree rooted at
+	 * node num_nodes / 2, so a non-empty bucket needs a power of two
+	 * number of nodes with a leaf for each item.
+	 */
+	if (b->h.size && (!is_power_of_2(b->num_nodes) ||
+			  b->num_nodes / 2 < b->h.size))
+		goto bad;
 	b->node_weights =3D kcalloc(b->num_nodes, sizeof(u32), GFP_NOFS);
 	if (b->node_weights =3D=3D NULL)
 		return -ENOMEM;
--=20
2.53.0


