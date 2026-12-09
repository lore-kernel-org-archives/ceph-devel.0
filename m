Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823662;
	b=jz9I21IfrvxN93O5K7zejJKwyjhGX4WepUKbFiMKYxmJ4aokr3R1qq8drLTsMEkwmXOL
	 MRqzp9LrkHICxKAN4EqfchPclDlxeTT8HZ1XvneEJ18nLP0XvV6y75HMRN2qxnS0J53Pe
	 6Pv3t2nSn863554iu+OrR2mQ0pw88HIsren83U29tDrPvml28zV24lNq/hLQDuswr2O4p
	 n+tIWW1jYtotsxMWqlpPi4TMJHaW3jZjqQPDZm+hFnqm5vpuG95ZBXiWHqat5DJEnzvzv
	 ABN56ws2ymx+4+n8YTMspgAcKN6QPjl5mqDnI243sWreHAz9iCfbuizmDOYeuy52ejw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9N7i59aH1xGUVLBlhIL9xdH/yJisOXooNWuzyh+NHj8=;
	b=q+vlNoJ9GCE4fpJnq1/wbwOXvLcIvP1qug3zIZfWFS4ecV1KhIeCuMLZdJrCrbfky0uY
	 KhPLgMAIC5L2tdpG/mQ2GP65hDjFps0QbPCg50++jAJgzLYRRYKiU1J0Mdh4Ppl5Zqxgz
	 mL/mLztlEXPpLMS3YKtbvpzYmhJWoYkyTsmqHRDGHzJX9qGJAD21/z1Ch4EI5/ikk/IMs
	 FkgAUNn7Si0qD7/hRbUdvMwiCSg8qukqihMJeX56Cp7jHw0Crz6Gq3jeqJUvB8fcwThyK
	 WdhFa5zjpM47W3sb8/b0W06jH7Pc5MZIKaQU7myMGKalSJFrFp/VfHKLmaQ1wnzyLBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EH/LDDXR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7EF606A693;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EH/LDDXR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823662;
	b=BastQ8hJPqpxpqDnrWnnBibF17wbv+UNdFuUY2vqRi8uTU08fDl1gcSp2e1VEM7xh804
	 Uiw1kLjSV/2hwnU3OeObFiX1ukR3GV6mxUg6kxC9Bv4na4bo+mSKGuELUSzBoX7lGcNSm
	 rTrs3iehmkw8OZ5n+wGBPuyHBmnuqmMPw4WSaJqq8KiG+AL0iTJAmBOxa/aCw3Z4zFO6l
	 V60PeZSOhWcMU7p0RbN4jwJVNEPgRDyRcsIfQKgvP0DxY5+yZetJxtVbzqBTpNhV3OH+f
	 0Sb6stOPZ0dntvOQLvPOZZPJ7ZkfTdysKSBmKF3lqlbms2XADzEQoR4XwOL6JKvJzJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9N7i59aH1xGUVLBlhIL9xdH/yJisOXooNWuzyh+NHj8=;
	b=QFKLSm6PgkQZA3z4Y0cPunxT4hXjhKAR/62SH10z+RXxNgI28pDAmlr1c/7G1HD49Jur
	 E/0IM1U4gCu4flhlRCBkRnZVVbL1JapGzFp1ZdPzYEdXPP9l8QKZKMwp58BRJJ/lgD8DL
	 5VPaldx3jpNgq9ouC8dGUQdjWF9TDY7uoC+bRaaEYEYlJCX783vn8So+T9p4GdluARxyK
	 CWb+IpCty6fHA+hhdzZTIYCgz2Xe1uEKi7wg9lNZyjXbH1ZMT6TwB8n5JypqvVMtfH5pu
	 7tuZQvxcVeDs+L6h5UFuEUQSQESvY8lUwxjDQDIsrFQK10fF+D3ZC1hAMS6TyzzdLLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A42701F00A07;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823662;
	bh=9N7i59aH1xGUVLBlhIL9xdH/yJisOXooNWuzyh+NHj8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EH/LDDXR6HuCZbKhQODDCi2Un+fDwMrWgzmuTIaEZaseyyXEVBjdFpzoatH5xIMi1
	 dFQaWMyIfcUB4gWZ2hIjk+PFbymhcYnCdUko2A18Asysx5gAd5lnD1NTfKVpHfuMxK
	 Vl/tS6jt+XGNFEzpPxw4BFuTl7hNLbWZUgaib/TI2WkyZps5RQuPFQKuqvEpM9cg2k
	 MuuXUNuQFGVEKmaDb90RaK+esgV+DrUiIkrFwAjkYlhJmPIHGEwKGewR0Q2CkuoNxJ
	 nIUKZMPKYzY3r5bZlG5zaSefjhX83p+/WwL7CrY8d1LWxJRMqPqef8+zQzysZW0rwb
	 IVyil7QCMJSnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33B0951976;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:47 +0000
Subject: [PATCH 04/25] libceph: decode a pool's tiering and dedup tier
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-4-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=5683;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=2efs40/SczNgAM8HMkGU9PFyGGfftAsERNtJOVNQYJs=;
 b=0OZN6FRe0XmjAg3QGbeomwclE5SH1+VM0QUp6sYYQi7YP+Bwu6bkQ4+9G5eRDQJs+oPlF60Wq
 LT/x0sPHBB9AuyAFpEGN9TVMBnYqE8d6EpGCswYhCyXfAUAZ2Mpgf9z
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osdmap.h |  3 ++
 net/ceph/osdmap.c           | 90 ++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 87 insertions(+), 6 deletions(-)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 578252473532..643ed30d1ef7 100644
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
index 66a69eb8e5ad..c7f7f57ca7fd 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -811,11 +811,84 @@ static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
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
@@ -873,15 +946,19 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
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
@@ -948,10 +1025,11 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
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


