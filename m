Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898445;
	b=cpEFZmVnoW2eZOSTCIbCx/PXHmd/FKoHpjamXs54bIM7dgZG5GmiWYDyugULQIz7Q/8t
	 DGOoppaXWa//qwTEnvFsehfmrAG9fYRALtu0JkKrv2ohAzKbrIrJVnprPYfhjdtOtDvAQ
	 25cCCWlZzZs5NCgAGtK/wgJXYHGFMpdqME7ApinwiL7m5AZV42fb5n/HiA4Y48+ktD2Co
	 JaDrmoWz0j0qXPEtu6ThbmAaFBHsYUMbP12jtacsOdbgDEXatwenOwezZZ5y1lA98dIao
	 f8dui5YljCPtvqK6I0/ydL6LCHkmsarAfwvR0bHM4W67jL7Ch9XFNWkcOR9TBkKTwrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898445;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S7GeSXvMa/dG7AQ2wg3LsnFc+rIu6eZ1nvwFlP4Rilo=;
	b=1T0tFcrPakV0+Zs1qQgYyjilwbAUVuuA1rVnYRQEhp27gTlB2RSeKJpSo6co/yTFLPXE
	 msjMTNM119dMC4Aa0HV3rd5cXbYBlw6e8iU/KIMlo3Ea0r2Fugwgh1pP2eeictC65eDMu
	 9ywPywB3/TZbYPM493gZZtnh1YWrEkM+59yLMHGGF5366BHHaBcnScxsPaVlvf3V+KDJ8
	 5zdN848jXbCqjqJH4QnOx2o6LI9uAbgA4gPw3JpVZMGyWZCJBhOox8tB9L0bCFvV7Sw3I
	 MoUx4F7zDvretUbcN+uvP7ScV2clK6XBi5aqJFI2rkAXJHa3JeW4NuW0Oe5DumG/MNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=DxZo6Y31;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KPZTh7jL;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFC8606A325
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFC8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=DxZo6Y31;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KPZTh7jL
DKIM2-Signature: i=1; m=1; t=1796898445; d=alepacheco.dev; mf=PGIxYXVqNTI0
	ZnB0ZWE3ZmNkY3ptaXN2ZzJlaTZ6dHhhbXlydXZmdGRmeHZqendxbXY3cXFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Wb4avqZ5bxosZK6w7mkxC44LR4cJehZL+Y7j+YU6hKAm2UXjQGxB
	FhBG76CgV3sGUD0tZ6HBBfTvGnMEsj3suCSUMo5117EFx+3oZhew4ObtJVx/mqWm4y4u9OPT
	ar546d8rq9QQyu06RI7pgxik20uH3hUgk9ZM3kN/IgXdZK/f/UGwrMzi55Klm/8uPF/8NQsq
	/Otg7qgD/eeKAkDnQ9PFyMkaOAOT0Wft0N8gmPZaWHHYvT0XVsSft6YP4AnkrwtatNk6IMtc
	3g8vn0wNfTTiWIs8uYLlWBKrl5DQvEypE7ySRCu/5eNmWMRGE0x4d52g0Mmi4M54MeaVbC73
	OQ==;
Message-Instance: m=1; h=sha256:FhprKSvAKnWhvxLfcbfWbmPudHzf13ZCl8y+4ht1
	SOo=:4KCzcoo5W2A30cNwybdv6/DWAA+ODcmxfbAKtrPngls=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898445; x=1797503245; bh=
	S7GeSXvMa/dG7AQ2wg3LsnFc+rIu6eZ1nvwFlP4Rilo=; b=DxZo6Y31zscYiB7bMj8BitJ900o
	xY6XlMWrZDnXmk3VHjbuIyhA+ILUxs+H46D4TjKVjtU4WmqST7bATRCc/fwLbfmBItR5tfhOKNa
	HjEsTwPacEoE4wR6wx4SMVM4Z4K17K0Ot9Qmidp/6Yuk90MflMigtag0cn/Otu/evu+MjhMfqKY
	WFVtzhaDt5gJIbrrP4X6r9c5Lv/oAe9yaeHFc3iTQhe86tWLfk3J2DxF5rzL4NoEfrsKzlpm90A
	US5wl/Q+jXc16gBtq20II+Uiz0V2Wveq8inK3jL8JiuvoQSSWnQyhrIGDvOxUgbNiEjqIMIM2Pq
	XMOyM3Y8HEwAtsQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898445; x=1797503245; bh=
	S7GeSXvMa/dG7AQ2wg3LsnFc+rIu6eZ1nvwFlP4Rilo=; b=KPZTh7jLIFEU1KlAt0sXMtN9/kW
	+GIcyaRbnM8HiKBQWtHOTYLRtGvDQ7RS0S8moDcTPG7VdQG0jmYIYpf9NaKXvukkctyb9UT57DL
	SUak0ULMknEhUmk0Rv9uOnRnpPu3hjjQ9BJzAlvaiWZa7RzED4luPAVfwy5ZC2tJfYLDPuilfGU
	BwBZhLnI0OPJhTzIcfym4j7CE3vOwnKbzcmOWtUct4goWnqsjLCpWy/+QdlpH7gva/IYylEs7Bx
	fZ6moVFsuu9yK/jHOnHTCgYL/K1up59cGeDM9pg/lACzAreVCPEkfHFMIj6qVpQ50EV990gighY
	8fktxLi8qFD9+AQ==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <vHjWAV3SdLsRNgGeHzFdHlZ1DzWnxp5KKD1L@alepacheco.dev>
Date: Thu, 10 Dec 2026 10:27:23 +0000
Subject: [PATCH v4 2/2] libceph: validate CRUSH tree bucket node counts
To: "Ilya Dryomov" <idryomov@gmail.com>, "Alex Markuze" <amarkuze@redhat.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
In-Reply-To: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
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
Changes in v4:
- No code or changelog change from v2/v3; rebased on ceph-client testing
  (27102e1331bc).
- Link to v3: https://lore.kernel.org/ceph-devel/aOrUHg5lRM2U3HfM7Ioh20JPFp=
065RQ8ELce@alepacheco.dev/

Changes in v3:
- No code or changelog change from v2; moved to patch 2/2 after the
  initial OSDMap subscription renewal fix so the series is bisect-clean.
- Link to v2: https://lore.kernel.org/ceph-devel/HOS7shEqZmYFywmmpraekk264l=
IViqxNtVRZ@alepacheco.dev/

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
index 4815a1b24..2c1e032cb 100644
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
index 0d418af9c..d8e065e83 100644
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


