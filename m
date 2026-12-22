Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955795;
	b=Ce3kiQL/+gfiGVt65olxWvmbv8DSPLLnHqrrA4Pwp60y3NY1M+0SVCVTfWPOlc+dQJRU
	 0cQTARKCZEhFBe4s39OyIMPnWj1w1uwYYCrQ+WB4o4mqsX5+ykkUPGcHTbB7lkti2Yegm
	 cQjP+Yto70KvIF5b410x59zKnAvUJAb9ErGonG21TiKKrF3FfatjOzZ2HqXO8uV0Wjw21
	 A9U3PnHw77ACelQJtKZCjEEtkdzVuM9PQ0Fna5JC/BQzsbS2/LvdWJJbPNvM7/FbsKfuH
	 9fXU/B7aESs0Wg4zPTdlrGqw9PwtDObi0REKQESW9PkBalzwPJYSUW6NcXwpBI+ovLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0tHN35FccvhH51fY7cyGNxKrgXfTOoPtJKCCTy/yyKY=;
	b=iGouGEhPG2fe6nlQS4ngyDETB2BblBdvjFIfAiMc59Repvs0hl05SOQ16sSWc4YOY9Lu
	 i4zOszFxrTIP+Pavu33AxdQ7jGjhjnLNoiWdXtNm40PQcY19ZRVqtA9+TrOGGxPBpiySq
	 aM6MwlWUMP4gUbkKL7ngUNc8Kmf521of+MV77anKyAsHHyiSDf0MInFTVaenb+9mlXQke
	 P2fwJioNst37BipMT5XuWZ4dSe72/74tr6ENBT3/xVMO6HWUmR1u5nqkAMfaDSu6PZbFj
	 CX/Od/pRHXmUqc/hEbTbH71Ev8YpAugExelIwp6WDA17b63Y7ZGw6wCnjrAgXdqK/gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnHtr3iz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E2760A3839;
	Tue, 22 Dec 2026 16:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnHtr3iz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955794;
	b=y3qPg/HBG3kXy3B9lbRY1yWY9tSofLbeAIngXH3TYRLQRV14yACEzaTfhA4Mhq42cDKT
	 scB8r2ZEVtBmubXIULZZGgSK2x2bbv0gzN2MIQ7JSmyTNJXmIg3o3OUDkHyf8mU5C4UmK
	 cDAEwCMDfE3p53LV3zVVgectq0c0pn+23HjOsCU2e5+1N6Q132fthpZtPi42Li0RNrmiI
	 h+9AcOALykOWMGbMRBe7BHFA7ucZ8BlFtKIkUgK6jD7gIihgdbb2Z7ADiHC7GGa5EHPKQ
	 K2OTLsx/ndTIS1d2+kdCzenSAzg/gexqDYRHgNTeTSqnVxs7sJ4kLacaTwOLv+e/4lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0tHN35FccvhH51fY7cyGNxKrgXfTOoPtJKCCTy/yyKY=;
	b=bscW9LNuvNkixzk8EAse+W6EY7Ted5CxSNbEHYODTjDaSPR4cqMoJzsiOwfUzeqmCjNh
	 nhjC6T7jA6hBKZ4GmsfvRfDjbQ3rmGSBhx8AIm8SHS3yBScP9zFICCyIT66O6oHfGhCVn
	 tLCplLN5xrN1KxRFF4ohc0lRxlanxgMCD+xWgJVwXg3YIgkD/CIAeFfdBsflCQ6WoX4+H
	 15r9urXtkN93wQ03UQMPXNQyMnhg9OGKC3PL31+BdJlGr6/uEnY3rmPnwIcwyx3gYJJrk
	 eu+9I62FwFXxjNPHW6FGJQV7l9BuOuhwfPaSM0YFXZuf46uKZq+qTYqIQm0OMOlyCgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31C631F008B4;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955794;
	bh=0tHN35FccvhH51fY7cyGNxKrgXfTOoPtJKCCTy/yyKY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LnHtr3iz+BnRWhkZPeK5lG8RNgo/qBiIPhd8Ks22B68OwbWvcWCCIvL8T+cvoUwa5
	 orFaANTUMWgiXaG28uBVHU6sg7JGvRyOW75vDSAQ3jEUBCb6I0q2dsQW7NXOaGn3Vv
	 uDzAUhLAJehNtvgC94LRM1r/pzu+GM4eOHB42C0SehzQAtmzxklCoS8Icg1F6kGk8r
	 qjZ6jbyxca9wmr2VdWON7CW3lsOtCONWSmHpRUrAiM7ew/o7jMux2V82s/zmvr386e
	 hSQBooj4VsaI+GNSztekfpdsDb77vGT91eP5rO4SsRH2hZH+JYqGZDtBmzvWEq3zPF
	 MJKzx9BpyfwJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5ED756886;
	Tue, 22 Dec 2026 16:09:47 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:05 +0000
Subject: [PATCH v3 04/30] libceph: decode a pool's tiering and dedup tier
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-4-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=5769;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=9jOm6KCzoCNdorR3y8SSKx8wXDUOTUimHmvMIHDsddM=;
 b=xy0Dyx2qOiXjzHLbL6yZDusOcrLLA5ZM5BFUh89fK34EwAfCWLBoO5VI8Tir8kpBTX8EFCiHC
 9om9YJJlOoYC2/Lhz69w6dfKV/1WaZ5Yn2PfxLIfmhjyihRsI7MBJ2M
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

pg_pool_t::allows_nonprimary_reads() refuses reads from replicas and
shards for a pool that is a tier, has tiers or has a dedup tier.  Decode
what it needs: whether tiers is empty, tier_of, and the dedup tier from
the pool options (pool_opts_t), which were skipped.  Options are a map of
keys to strings, 64-bit integers (32-bit before struct_v 2) and doubles;
only DEDUP_TIER is kept.

This is not support for cache tiering or dedup, neither of which is
supported with reads from replicas or shards.  It is what the next
commit needs to tell such a pool, so that it can keep those reads away
from it: a data integrity guard.

pool_opts_t doesn't encode the length of a value, so an option of a type
that libceph doesn't know can't be stepped over.  The options are
bounded as a whole though: stop at the first such option and skip to
their end.  They are encoded in key order, so dedup_tier has been found
if the option comes after it.  Options that can't be read otherwise, of
a type before dedup_tier, of a later encoding or cut short, are skipped
as well rather than fail the osdmap, which only skipped them before: the
dedup tier is then unknown, and the next commit keeps reads from
replicas away from the pool.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osdmap.h |  3 ++
 net/ceph/osdmap.c           | 90 ++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 87 insertions(+), 6 deletions(-)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index bdfb79d91c4c..5fb0f247f0ab 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -65,6 +65,9 @@ struct ceph_pg_pool_info {
 	int pg_num_mask, pgp_num_mask;
 	s64 read_tier;
 	s64 write_tier; /* wins for read+write ops */
+	s64 tier_of;	/* the base pool of a tier, -1 if none */
+	s64 dedup_tier;	/* 0 if none, -1 if unknown */
+	bool has_tiers;
 	u64 flags; /* CEPH_POOL_FLAG_* */
 	char *name;
 	struct ceph_peering_crush peering_crush;
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 9cadbafbee4e..340f3e14bcdd 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -820,11 +820,84 @@ static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
 	kfree(pi);
 }
 
+/* pool_opts_t::type_t, and the one option the client needs */
+#define POOL_OPT_STR		0
+#define POOL_OPT_INT		1
+#define POOL_OPT_DOUBLE		2
+#define POOL_OPT_DEDUP_TIER	20
+
+/*
+ * Only DEDUP_TIER is kept.  The options are bounded as a whole, so ones
+ * that can't be read, of a later encoding or of a type that hides where
+ * DEDUP_TIER is, are skipped rather than fail the osdmap: the dedup tier
+ * is then unknown, and the pool allows no reads from replicas.
+ */
+static int decode_pool_opts(void **p, void *end, struct ceph_pg_pool_info *pi)
+{
+	u8 struct_v, struct_compat;
+	u32 struct_len, n;
+	void *opts_end;
+
+	ceph_decode_need(p, end, 1 + 1 + 4, e_inval);
+	struct_v = ceph_decode_8(p);
+	struct_compat = ceph_decode_8(p);
+	struct_len = ceph_decode_32(p);
+	ceph_decode_need(p, end, struct_len, e_inval);
+	opts_end = *p + struct_len;
+	if (struct_compat > 2)
+		goto unknown;
+
+	ceph_decode_32_safe(p, opts_end, n, unknown);
+	while (n--) {
+		s32 key, type, val32;
+		s64 val;
+
+		ceph_decode_32_safe(p, opts_end, key, unknown);
+		ceph_decode_32_safe(p, opts_end, type, unknown);
+		switch (type) {
+		case POOL_OPT_STR:
+			ceph_decode_skip_string(p, opts_end, unknown);
+			break;
+		case POOL_OPT_INT:
+			if (struct_v >= 2) {
+				ceph_decode_64_safe(p, opts_end, val, unknown);
+			} else {
+				ceph_decode_32_safe(p, opts_end, val32,
+						    unknown);
+				val = val32;
+			}
+			if (key == POOL_OPT_DEDUP_TIER)
+				pi->dedup_tier = val;
+			break;
+		case POOL_OPT_DOUBLE:
+			ceph_decode_skip_64(p, opts_end, unknown);
+			break;
+		default:
+			/* its length is unknown: the rest can't be read */
+			if (key < POOL_OPT_DEDUP_TIER)
+				goto unknown;
+			goto out;
+		}
+	}
+
+out:
+	*p = opts_end;
+	return 0;
+
+unknown:
+	pi->dedup_tier = -1;
+	goto out;
+
+e_inval:
+	return -EINVAL;
+}
+
 static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 {
 	u8 ev, cv;
 	unsigned len, num;
 	void *pool_end;
+	int ret;
 
 	ceph_decode_need(p, end, 2 + 4, bad);
 	ev = ceph_decode_8(p);  /* encoding version */
@@ -882,15 +955,19 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 		ceph_decode_skip_n(p, end, 8 + 8, bad);
 
 	if (ev >= 9) {
-		/* tiers */
-		ceph_decode_skip_set(p, end, 64, bad);
+		ceph_decode_32_safe(p, end, num, bad);
+		pi->has_tiers = num;
+		while (num--)
+			ceph_decode_skip_64(p, end, bad);  /* tiers */
 
 		ceph_decode_need(p, end, 8 + 1 + 8 + 8, bad);
-		*p += 8;  /* skip tier_of */
+		pi->tier_of = ceph_decode_64(p);
 		*p += 1;  /* skip cache_mode */
 		pi->read_tier = ceph_decode_64(p);
 		pi->write_tier = ceph_decode_64(p);
 	} else {
+		pi->has_tiers = false;
+		pi->tier_of = -1;
 		pi->read_tier = -1;
 		pi->write_tier = -1;
 	}
@@ -957,10 +1034,11 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 		/* hit_set_grade_decay_rate, hit_set_search_last_n */
 		ceph_decode_skip_n(p, end, 4 + 4, bad);
 
+	pi->dedup_tier = 0;
 	if (ev >= 24) {
-		/* opts (with versions) */
-		ceph_decode_skip_n(p, end, 2, bad);
-		ceph_decode_skip_string(p, end, bad);
+		ret = decode_pool_opts(p, end, pi);
+		if (ret)
+			return ret;
 	}
 
 	if (ev >= 25)

-- 
Git-155)


