Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347873;
	b=iHJmNlubjJQ1GSscbboXyIx7m+DCwoVvc1FXqb1D0brcIrtuipMIEOw4v9p2RHYaq7c7
	 V019Q+2RGRC5y3QneC9GNmeV5hE6xerOOqfWnYgfUqvZmHo2yC9Duu2S3MR/6Ku7lwqtQ
	 2L//pwPLCoex/IN6cbD9HorPtpPwMG/R46jHEPUaoQLrvS6J3/WXcJ1r84JSMGZ7hqGOc
	 hIrxi4x02ani032NGFPfjKUm1ltuLe5aHQx/1ITouJOcUmVokN9sK2FNvMwEGK6zK7ON2
	 YLQyU/H9hbF0hUyesgtNWuNqb5dOILf7wG+24VUnqqX5yvbtyVqWEqu3i4iS5nZ0Bcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347873;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ItgU71x0tRmJ7RSRlsFufQ+qRt9RmvaJgWAbx5taNe0=;
	b=29eCQx5by2EUWy/tVGx0eHPRbSBFyjnU/2rAmaU7GUwEDKmCXIIg/6cllnWXafcNV9sS
	 CM0r6E9wEq9xPH0/fACI6KsrJy02s95je5+EMBM3WdErV5KOlY4dTD3+cod+pvgeUaPop
	 c0TqPFaSTBpl1+LCbIROjqcCROWMkm1ckuSpNLSQF49VH+d5MrS+cqH/vZpV1MaiLEgjC
	 BY2DLy+vcVtLR6YGC+tKeZhMfK1q4IWDKVUAoAcKReeZKDBIus/tNc5feIJ1OVdC4rnSb
	 DcNPVjZEdSPgy5eFDbzMW5NG5nJgbu9JGW+Bs4IPNr6/9ke5q9HV4YIPGB1f7gDpI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=B+qA5XHn;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=GSnIaSPk;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D110606A32C
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 01:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D110606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=B+qA5XHn;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=GSnIaSPk
DKIM2-Signature: i=1; m=1; t=1796347871; d=alepacheco.dev; mf=PGIxYXVqeGZ4
	ejM0aXVuaXl6c2p4ZGpydmxwbm5oNWdxcGh5c3BmNmJtdmZrY2J1emVsZXFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:QSF6xHjLRrk+n+vJ0vSoBpzTpmgaKItOPDBA7vV/BUsTrEqMjGAZ
	63dCWFC6ipgdH+JLn9dn9oe6Gtbu0mfQKZj+eyNu7eXABnopg9SaN55UhHkhPlPBNNLNTyD0
	l5zVyQvwRuf4zlcaxBe9rX7KsoZhHVj7aAI9bq+noUTMeyLq7T7zL8bV6nlaaJRxutWQOwp8
	2Sr7Q88/vAvsEPgsY/uZVgOT6rObuTnnPhMGfT+0p9jQeuRtWFRL/ZWoqKyKlNC2eyvMtfUO
	Rzi81o8/pc94lt0JkHfUWdQ2JDnxRLptpc6v/VrCg4C16YlKIDR7bfF/mowcZW9J68gury5N
	Vg==;
Message-Instance: m=1; h=sha256:HveV/bP20f1y7mgFjtyHzxCB8Vg2pNO/ulMhqNEo
	Cu0=:sNdjbV9uQ3QpCZGWS24peeVXgNQF0J2R+EDyOyTWyYw=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796347871; x=1796952671; bh=
	ItgU71x0tRmJ7RSRlsFufQ+qRt9RmvaJgWAbx5taNe0=; b=B+qA5XHnPHvSncsX2xSN8M6eoGp
	wzbL937o4m16gFh2NqbK1owiybnAzGHjYqNZ4Vb/06fJy4K7bW5FSu/18MoGk9mvEFr8ElBdvmf
	74l/OuKQCjVM5LEvRraOmhYeIQdLV24VbDyirWsKyNaX3kUB832d+22WNYF7Fct5UYgqRBXJoql
	iSYtGRbBnqcqo2baA9YFu/3BvdnIG4/OcUsnsPKcyDWc0cVr/AOnUBaDvlnbH9+LI0ftG9wTyKq
	twYNOXQbEf1u/yM8rhte/MgCyINq+Yt7K12ay+6TraSNsW1xZy/su0bcI7HQqIhuFCfk/wEXcfe
	+Ol0V+dUANm0KMQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796347871; x=1796952671; bh=
	ItgU71x0tRmJ7RSRlsFufQ+qRt9RmvaJgWAbx5taNe0=; b=GSnIaSPk54r+9NdRvHjizpEDIJY
	oJL+pNtpRl1OmeoeaZG/21C6pDIx/f3L7W/ZX5toMD5DJJg57bZVRTouXe16Wwy1mnAnYC+WDJR
	pVxkbEqbeVAlplEscWBxTq0J2XTOqD8S5+fOuI5mzQgm9X+JEzhSa+FcYbikYnBDVHUBvdDMBNb
	AnDnbg4/UUAHCj2kKd7tSJVZiZ0fQGgBUvgpx7gxvVfMCRCvf91b7rXDkDuXwdyoXJCaaKm5hUV
	3qY5Oy4eQKWKPG7ilTUy652/noNgLga+1JjTqKYYzHymHAfqHscY9/GaHD0ulQcFXNoRmQxRhqw
	THQe3OZSneuK/8g==;
Feedback-ID: alepacheco.dev:5:5:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <pd0tifl4cmVsJYvhLtXKDQAUwW7f3ntTg3E4@alepacheco.dev>
Date: Fri, 04 Dec 2026 01:31:01 +0000
Subject: [PATCH] libceph: validate CRUSH tree bucket node counts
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
64 items) decodes and places PGs exactly as before.  Not tested against
a running Ceph cluster.

Fixes: f24e9980eb86 ("ceph: OSD client")
Fixes: 5ecc0a0f8128 ("ceph: CRUSH mapping algorithm")
Cc: stable@vger.kernel.org
Signed-off-by: Alejandro Pacheco <ale@alepacheco.dev>
---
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


