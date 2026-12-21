Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871084;
	b=baZzZ6WbBfhlnhbGUvDsSoSVx0OqozwdnKYbxWbP0ByRFJOr86flbjTzs3s/bT4g7u0P
	 ce+45c/d3XjwKad3qjeLelqJUYOeUcfu8aWT0kaEqIFIHv4O7OGANWCiDueHftWcvBjke
	 SIaAkGk5Ym63BarvEXWgPRAlaC28ufDarX60/AoJjroqbxzOVDF72yHZ8fAW6gNyYZN3J
	 GkLjyqveMcSrpFrxfChHm3oRdS2IcWVPWVaQI6WCV3WpoS6om5Yn2ohegoVzkgZGn37KT
	 BJrb2nnt2iUg6+jPi9izjn+VNYWAE7noCrBzQPODH1g8o/31ApU1MCg20xyJjusqJkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871084;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6H8fHpQ+amKcLQ3S2BOf8SARZD2yp7PZdbAjsnXgSRM=;
	b=CmpoDqaePDNZhCgh8tnLe91sVNxAKbHNv+NNUiwhd/5tfxAFULlEAis/Hl7DhP2BzMJo
	 0K1LTyvF5SRvs56FJK8Bge/2LUUyvBc6bw805dC44Anjr+y1qlvtAkegodqVNk3YpOJm6
	 0YaSlJ25z+oh9GlpT5kObzmjz5w74oZ02h76s63cUDojIX3Zfv9/iRwJn4D1eDRE57t0Q
	 mTMEw1Keg/fA4mqjHo41k3jUzTFT29sT68d1WMnYbpGa9x0QzWADug/xop84q1wB9lNV+
	 Rjw0WyQJDr5d+U6fH8pZhtGYL7HBRwAOClbPaAG7s5ctWuUUimtKtuPRBcihkMNhr0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdDkEKYW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43757606A6B7;
	Mon, 21 Dec 2026 16:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdDkEKYW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871084;
	b=K7OkD9nRE4MYmd7ld0tlao0aUo9pK2XU1ql/3IthJklM9S3CnIycvL+iTjkJ3pdd0R3E
	 SXFlTx89GBxNnQIb6zB1xp8Y20+48T8pt/ysvAMFp3thwYM74M1kYAY3y9exevghoAO/X
	 mzvmMNtg6suYFIuYE2HdLsjhLIr9kMbX5rXX3ROvyNfQbn7G73IUEcRhOSRCpTnT0UVtB
	 IDthQZcauzDzcn2X/skGzqO50tzLQwR1jXbf8DC6xHV0b30YaqcSma9RX9I2ZeQcDXzbr
	 2ow/lXBeQs93MDFTHzS8/R+9BILo6yurruGoo0HjmN4iljmRhUvQNMhw7Vrvi4UFr1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6H8fHpQ+amKcLQ3S2BOf8SARZD2yp7PZdbAjsnXgSRM=;
	b=WRYzs+WTEpyJSnBss/t/ATgZqihC1pgYDHJKmnDvtNHC7dvEFln/XW8gvTZMyIB4wMto
	 +YQlHoGA/kiL/d3wXQfdrvLYJ7CX/DzB0Ax/zgOH7IdCW7ODbiyw7Yb6T8u1/vUVCw/X2
	 r5Sr9WRi7HY0CJ47S1frBsWbLzJklHQmV8a5LnipTiPxil1tFbSEtKLrMmTlLOQrvkQZG
	 oq4u9roM7h/Korkmo8JvOlruCfTYFPveSiXLEZfWfnkn6Oa3eiKy0ly9Sb7ls8xu0CPcx
	 kmjWEdighFTwzAtYCbN8U3J5ff+8lif90os5Rz3sIWhqB1O6wnW6TpWBgqXzQ7fgHcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 667511F000D9;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871084;
	bh=6H8fHpQ+amKcLQ3S2BOf8SARZD2yp7PZdbAjsnXgSRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PdDkEKYW5P6WE/0PlqjMzW1MJNsRe38+hn+M4bGNQFfvdKled/39K2Vhgd7ktc98H
	 xoAD2aKGAGftRQYhxltXTUwEv5iCE1BKeSIby9AnKkc9f7SmZCzuJtO6nKWxaw3s3u
	 HJuRKto6Zfx2R4mfeXUbwhxl3UYE19cSIZQuaGSMowfscIKbkWgBvVgkTFD0SXcytT
	 XvrcExwJ26WGQa0VjVPyYvmfVNA/Gm44X6vH/EwvtfqYXDn0TCK6TLMiQcSGYYq0K7
	 lfMi8toF6543JnP7S9q0gAOImIyCHgsG8Uaom5LlszUqGbBsBnmAPv5FSLjSCJVM8v
	 p+PAVZpu/7btw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF6DB5635E;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:05 +0000
Subject: [PATCH v2 07/30] libceph: decode pg_pool_t v32 and v33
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-7-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=5063;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=18ymiNRUGJCp9SWwj5CTp2oGHm72ffl95SRpgUPgmtQ=;
 b=DpM9XwUUIOMLm1Yul718taT8h6pVf2lnYWJTZ3WGfLHK0yVTQEZiscI68jLyNqEQeKdGAen1T
 R4tzic9EF3rCHr5VP2cn/U92/HijQrrfpABFshL8X3/8xkPALpibnlq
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

Tested-by: Xiubo Li <xiubo.li@clyso.com>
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
index 5fb0f247f0ab..b7ab2969ca41 100644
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
index 340f3e14bcdd..63152e030368 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -820,6 +820,21 @@ static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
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
@@ -986,8 +1001,9 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 	}
 
 	if (ev >= 12)
-		/* stripe_width */
-		ceph_decode_skip_32(p, end, bad);
+		ceph_decode_32_safe(p, end, pi->stripe_width, bad);
+	else
+		pi->stripe_width = 0;
 
 	if (ev >= 13)
 		/* target_max_*, cache_target_*, cache_min_* */
@@ -1084,6 +1100,41 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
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


