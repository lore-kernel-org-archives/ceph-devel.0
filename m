Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823665;
	b=bWiPhvd6RwV8yvkIsAlXE7z3VRi4ZDMvUp/ZFbFJodnOkOf0dO0uj0w3eF/VYz/NkXT+
	 +VYZABab/3g2i5elfD4AWAqlFd7L4eth9RR/+mhK9qQ+3oiTYGQpDxPGVTvpPWh5sSg9o
	 XC3Stqx90qWfyJw3lUoaZ4D4WSouXiGTyjX1SWmR7jQ8TH6fE9G5k+ANzJSg++uD0P08O
	 5e2qILxCdSEh5mQBOz+u7PGEnZkEPnwfPu0LsCvEAL7+WiSgyJkuOVpjX5wW2z2gQ8vuZ
	 rXnA08DIkP5arXJqzhZ3blepirfL+VipU68x/SNYDtXJlhp1dpWlbn49Vy/+viqSnQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rFMHEadXSJjwHgHQYdYOkLsQfjELH83e6Fq0QFohnX0=;
	b=jYNmQtgfHxzBWyNBoFOcW5k5RczsN8+YecJ1hRBEKY+EDOyScQofP+6c2ua4ZPu7+Xrv
	 bcRqbflpJ3bLItYLeK+JBrnYNckICBlNS+9O74qojaJUeMWCPzncYvL9CnepWwaTWU8yl
	 zK9w9XZJR/YY72+Q6+eiDUSgXTV9UDYn4kYs8HBGCtrfnh98uWGuAPjV1ek2EdjWZ+5D/
	 TPDLOnH7dehUEuYFlHq4rNxWYGpD+xFniU6BQ3Ozw9bCGjVy1MHuwKNT5kqTm/ATcjtcj
	 wN6EyJgykfCdEJ9YLA4BqPHx/dEjHlRfYdAN6VU4XTUPxq791LS+2Eth4WLywBA/Pkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJIZVE5u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5D1606A68D;
	Wed,  9 Dec 2026 13:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJIZVE5u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823665;
	b=O+ypbd7+zshOmjXVzHMHg7H/FXuvrIpDFLyPh4XXAoFmH07ayBn9xucWqa1cIPX33xBc
	 SLcUQt14lNELekNAQm/NLIjSRMz/ip62WMJKZ/F4HD0pA2XSAHkQ/HFWcyHwQQMhyCaEj
	 JWAaxoVYvTy9YS3oq3BEcs0+f9Ym7pdpCY/2ABeBZiBJZXvL4ZNmmHDwpIH8TeDd5mm2Q
	 +qmfD9WvnqTrJv+qL4n9HwBYyrLgyHbXVHrRf/A80XVUWS9LkVprMsDtoYBASMxKW3/Oa
	 +vLRTXcLkqtefqjcparnaeYygehyCo84TJgZYfC63QICUZFxmYf9Saw8PeIJFLm5Oww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rFMHEadXSJjwHgHQYdYOkLsQfjELH83e6Fq0QFohnX0=;
	b=wW46/Isv4c3pxv7mqRjZCgNsrL74Bh2BaaqivxSSAKJAWM84pE89g2S/IT78ztTUbbaT
	 5DFpfMtlvb+aYlZHwL7LRBW0vuWle1Ij2NDPcp3wGnAIfChulRPKsrUYIbPMRZNr8pTdH
	 LHGIdonVwPILcAVHIroIDqrZ6s0Ox2P+iBSpdiqROEpJYWQf9aens9RLQNrAbpw5a6GKX
	 mYDCN21FLLd5fZ6KR5ZRI+Tz5CeZ97CcSKjHltaoZ/azcv4Jo4ETDZzP3Uv+roeccEJXu
	 MfFzMlTibLbonp3axbPTxvnFO9J/pPUg+F2N38NpEx5QjyVhamSWcki4R2nyl3Q/IyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3323D1F00A10;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823665;
	bh=rFMHEadXSJjwHgHQYdYOkLsQfjELH83e6Fq0QFohnX0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jJIZVE5uBkZUQYajDuJT/XAgMLMMNxu0P9LBs+zQu+IAuI73Qto5i50xu79eWHqf/
	 4zkDjAz1F276VkOTPMRDIgtMwoPzXO6HmVN59pzm58jnWFgK9llDGQcpiIgJpuNZX8
	 5LER2OKRdCzixl6+eMVuLMktGXazAnRaQSohE8s/vzLYDXRdVrEmVWOkr6M9Q5MbU3
	 MTvLEPgPj5X+HjS2AlEExvBYk83hnkz+ozL4rixRDssPkr5ew+gbqX9XfO/ojheaY/
	 ZBPCQdiWpq4fF8apAkdSb/vRdt/SoXNRvrg42jEV0ATnkAdiFAlWRr+FRqZUjTXoWP
	 Pn3tOpduCNpOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2FFB51982;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:50 +0000
Subject: [PATCH 07/25] libceph: decode pg_pool_t v32 and v33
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-7-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=5020;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=d+aeb3lAyeRVqVNGaaGwg+Ln7IiXui7ZRUA6P0sg8Ro=;
 b=MWGn0z6VQ2L2FIsnYX3KlJcojBgUcwOJw0kPD+wsbqOytoUV1Yqhwt33jnba1XLLvffJZkyNB
 6lbWE3vexPGDNiIkob6n8h3dfocKymdqN9bRu1L46CksZH/qdZw/Baa
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Decode the pool fields that later patches use: stripe_width, the
non-primary shards (v32), and the shard mapping and the number of data
shards of an optimized EC pool (v33).  A shard mapping longer than
CEPH_PG_MAX_SIZE is recorded only by its length, so that it is never
used.

Ceph main encodes v31 and later only for clients with SERVER_TENTACLE,
which libceph doesn't advertise; with ceph PR 73794, also for clients
with OSD_STRETCH_ZONES, which libceph advertises at the end of this
series.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/decode.h | 20 +++++++++++++++++
 include/linux/ceph/osdmap.h | 10 +++++++++
 net/ceph/osdmap.c           | 55 +++++++++++++++++++++++++++++++++++++++++++--
 3 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/include/linux/ceph/decode.h b/include/linux/ceph/decode.h
index 8fc1aed64113..16d655130746 100644
--- a/include/linux/ceph/decode.h
+++ b/include/linux/ceph/decode.h
@@ -193,6 +193,26 @@ ceph_decode_skip_n(p, end, sizeof(u8), bad)
 		}						\
 	} while (0)
 
+/*
+ * denc varint: 7 bits per byte, least significant first, the high bit
+ * set in every byte but the last
+ */
+static inline int ceph_decode_varint64(void **p, void *end, u64 *v)
+{
+	int shift = 0;
+	u8 byte;
+
+	*v = 0;
+	do {
+		if (shift > 63 || !ceph_has_room(p, end, 1))
+			return -EINVAL;
+		byte = ceph_decode_8(p);
+		*v |= (u64)(byte & 0x7f) << shift;
+		shift += 7;
+	} while (byte & 0x80);
+	return 0;
+}
+
 /*
  * struct ceph_timespec <-> struct timespec64
  */
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 643ed30d1ef7..1c491c75d637 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -2,6 +2,7 @@
 #ifndef _FS_CEPH_OSDMAP_H
 #define _FS_CEPH_OSDMAP_H
 
+#include <linux/bitmap.h>
 #include <linux/rbtree.h>
 #include <linux/ceph/types.h>
 #include <linux/ceph/decode.h>
@@ -41,6 +42,8 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
 
+#define CEPH_POOL_MAX_SHARDS		128 /* shard_id_set */
+
 /*
  * How a pool's PGs must span CRUSH buckets to peer.  Changing any of it
  * starts a new interval.
@@ -70,6 +73,13 @@ struct ceph_pg_pool_info {
 	bool has_tiers;
 	u64 flags; /* CEPH_POOL_FLAG_* */
 	char *name;
+	u32 stripe_width;
+
+	DECLARE_BITMAP(nonprimary_shards, CEPH_POOL_MAX_SHARDS);
+	u32 shard_mapping_len;
+	s8 shard_mapping[CEPH_PG_MAX_SIZE];
+	u8 ec_data_shard_count; /* 0 if not set */
+
 	struct ceph_peering_crush peering_crush;
 
 	bool was_full;  /* for handle_one_map() */
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index c7f7f57ca7fd..46f9ce80fcea 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -811,6 +811,21 @@ static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
 	kfree(pi);
 }
 
+/* shard_id_set: two varint-encoded words */
+static int decode_shard_id_set(void **p, void *end, unsigned long *bits)
+{
+	u64 words[CEPH_POOL_MAX_SHARDS / 64];
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(words); i++) {
+		ret = ceph_decode_varint64(p, end, &words[i]);
+		if (ret)
+			return ret;
+	}
+	bitmap_from_arr64(bits, words, CEPH_POOL_MAX_SHARDS);
+	return 0;
+}
+
 /* pool_opts_t::type_t, and the one option the client needs */
 #define POOL_OPT_STR		0
 #define POOL_OPT_INT		1
@@ -977,8 +992,9 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 	}
 
 	if (ev >= 12)
-		/* stripe_width */
-		ceph_decode_skip_32(p, end, bad);
+		ceph_decode_32_safe(p, end, pi->stripe_width, bad);
+	else
+		pi->stripe_width = 0;
 
 	if (ev >= 13)
 		/* target_max_*, cache_target_*, cache_min_* */
@@ -1075,6 +1091,41 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 		}
 	}
 
+	if (ev >= 32) {
+		ret = decode_shard_id_set(p, end, pi->nonprimary_shards);
+		if (ret)
+			return ret;
+	} else {
+		bitmap_zero(pi->nonprimary_shards, CEPH_POOL_MAX_SHARDS);
+	}
+
+	if (ev >= 33) {
+		u8 present;
+
+		ceph_decode_32_safe(p, end, pi->shard_mapping_len, bad);
+		ceph_decode_need(p, end, pi->shard_mapping_len, bad);
+		if (pi->shard_mapping_len <= CEPH_PG_MAX_SIZE)
+			ceph_decode_copy(p, pi->shard_mapping,
+					 pi->shard_mapping_len);
+		else
+			*p += pi->shard_mapping_len;
+
+		ceph_decode_8_safe(p, end, present, bad);
+		if (present)
+			ceph_decode_8_safe(p, end, pi->ec_data_shard_count,
+					   bad);
+		else
+			pi->ec_data_shard_count = 0;
+
+		/* ec_coding_shard_count */
+		ceph_decode_8_safe(p, end, present, bad);
+		if (present)
+			ceph_decode_skip_8(p, end, bad);
+	} else {
+		pi->shard_mapping_len = 0;
+		pi->ec_data_shard_count = 0;
+	}
+
 	/* ignore the rest */
 
 	*p = pool_end;

-- 
Git-155)


