Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822889;
	b=t16RFbXG9kpFNEO91UH+vVUwlUJhdFgfVm1kYmntvgfgDskEAGUoDjQty/amtGmEYcZR
	 wNsfGqkMgRl3pwzAOAKY1Dz70kBkME/e9EBQwW6lbb0aUPAtsO8BGXv59h6NzCe+4poqI
	 wZP+TbMYp3sZgJuaF7t3ikmw8QcR4CEBUVCA/eOHw8Y4kjY1nVOVJItLquZHCEt7jMj5u
	 w3Fo7dK8RvRQp3Jrm++j2U9+oiLe9rFMMgSn/CdMyhpGfKIoGXHHu6vPjnAF2zRUYI+z3
	 uto+ygSLwMVte9VTbRZNL7hdDztPn2H2R2LzwpDKhuvyIWvl7U33Q17RQ4J9jwut62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822889;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5n+qIrRudP0VYNiGbjDVFB+i1z+Qyyxk5OPK7v4o86E=;
	b=Tv5RRqe0FWv679zB/0H2ODPzcBcGmEmCCOEJlji+FfaY3pyIQVVF0w2JMIVP6x95p9cp
	 TSayz532qGfv/WZ5FqUvz5x8EuCMPOItq39nGRSe8El233/BYW9mgl1y/cBHisg14/0kp
	 CC5ovmYSVF0a5O7uCegjWVtKV7SRFHMgM1RH8rqcdPv+rMc1wvHmeN0Mv9jcwDUhKNEye
	 SOVy6TDM+VInkGDk7Ev+Ah+tAtyNmfteXYRICaupdyeJr0lRe08MHmA6eCPvwJrOPvNZv
	 3Ho/YkaO3gNIADbsObKlfczR4guHN2dJRrD2jJMYskicHpdyd2dgvHDn6RLeSm8c4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=TaTygAmM;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ATnUPPkK;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89080606A31D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 13:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89080606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=TaTygAmM;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ATnUPPkK
DKIM2-Signature: i=1; m=1; t=1796822887; d=alepacheco.dev; mf=PGIxYXVqNHpv
	Z3BhejZnaWpheGtncG1lY2Nid29scGU0cDd4a3F1anJ2M3I3bmR0ejdmM2FAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Dnq2hovOqagA2MzSCIJQaKd6OTZSxkK3R/z9aavuFPBvWJPIMF7j
	ZomxdIsFHKbpuspMoAv2R0G2qYJdks6CFDhxtsfEx4DTy+b/1RMVezr5BHqNumi0SFNCJkzp
	ZTr+u6k7gKoFj9E04mqeXbJVHLIZ1dxEsVI2yFjWuykT3Pt1tWJ7HJwJwW0qcMtdES8xemI+
	DR5sjTJHkqRXAsy1Jc16al03Iz8WMssFSO/7B+PmwShxHKJOC4e91FF5K4brnFFlLGFKpmVE
	S+6cG6P2eCFrjZReEGt7Kpel9nDVxosAEDHyaZZTzmBywhrMhyWaPEMGnAiSKbURhR3vBOAg
	Lg==;
Message-Instance: m=1; h=sha256:QCk8SZ9nLSEfW+ZOXiNC25TkaNL4d2sE/gpN0990
	qso=:uuWBcLDfoNJ6HoiT6NRF7GbrQNM7jmE3w+eFx2ooHGg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822887; x=1797427687; bh=
	5n+qIrRudP0VYNiGbjDVFB+i1z+Qyyxk5OPK7v4o86E=; b=TaTygAmM0KM26nhHrtQO4ebx1r1
	fctFoMlqfzTm6XTZCvx0CRsVufAGS7nlSgB8Klqgtn3iaQOBvVQNHZSHJqeJPVjyh3eGYY7Gm2e
	nPgTqHnU8xrXe8MmPFSpWre+RZ48HxXEUnEwK8Y9qHE1VIx/NBAtA3lTG0J4tSVPsQ8Gyl623Mk
	+KMHegRamUdS7yBzCyIu4EZxByriXZTU4Mram+wG329Bnr/PzoZrE2CjZWQVjTn5VSehwLB2ZCN
	ue4Xv02cdpOk/4mqp+UnweiEs4DBA6ov8oMfRgGmCn7tXbYM2BPPJ0vNKhBQgLNm2w/Az8RbRo+
	HEOsxzpH7ruILJQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822887; x=1797427687; bh=
	5n+qIrRudP0VYNiGbjDVFB+i1z+Qyyxk5OPK7v4o86E=; b=ATnUPPkK4KfDxR82YM5CffSCfeD
	NSO8XDOuvNhDAOb47dguxkLMx8BgmpI9YH8f+OrpkXOTCWj2vSYGIvSdYbPAq+VeE/ko/QKY4JZ
	pRV9HikGwq4HnWpC/guIYbOZzyeZra+aWxV6iJJ0/LjfeVVvlJIxMr3nEnmhEWf1oMecVbOLuX8
	wbPfus7tPVk1DcQj0X7KLqIELJZFcdLFwdAF2FMtdNqDueDvtnf1sJHEM8Sr2dBkiRkRLlJp/Ea
	x0D7lmNl4nTiOv+zGhEPwUH34rcnNWT1kseNVah7GfRx/q4TcJuyRNILLlkJsd+4wgASMY7N813
	/vmmR7e3Wfz9yUA==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <NDfs6yYplTIAnptvAEhCACDMvfVynaXccgjp@alepacheco.dev>
Date: Wed, 09 Dec 2026 13:27:55 +0000
Subject: [PATCH v3 2/2] libceph: validate CRUSH tree bucket node counts
To: "Ilya Dryomov" <idryomov@gmail.com>, "Alex Markuze" <amarkuze@redhat.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
In-Reply-To: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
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
index a946724d4..b30e8d1f4 100644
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


