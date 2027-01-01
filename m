Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798827594;
	b=XYhBXK/M4livYjSaX9OvyiWb/Q97lT4OI4KBB/eWdGV8D9GS6xgPGB3rHpQ/hMXdXF3U
	 lYZTnhku73Xw6c9sqPdibV7BAyaJj255komx/2F45DRQ0DRRUwERToRBr4IQxXo/iGocv
	 +pjJU6tPuCyH8h/3jlFda1mrV6WM9SllCY3+uuDM3YP6NZHl+dkKR5a/1ZF+DhD2bZK1Z
	 5DFTUvs7qDG7/jFrOFV8vqyhQp2bEEv8wswJDnIwdeBT3uZs059DZ1DdGvdnEjEX8Z//W
	 UAspbs66JN8StU9o9aFqixbkIm5UGSZCoWOI4VIgVlht3nRNrX5HAJSc50N7oSOuUjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827594;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vkzca3A5MRBJb7oyFzOE43lpAzrbUaCP+kJN92QbWn0=;
	b=bXCxidi3F5doJJFRLXXCQgtLSsdbO1UiJT29QXwWJ6Hqud2OwU6oC0u3XuZA+5HPbtWh
	 2aW1gtVAQtytD6r6G1ui0FRF5DSr7KbF3DZelG8djh8s8LtBlvAtBHuPoEPa9XvmmYUbS
	 xE08dt7vLZRuqhvrluWlpQaBoO+HAupyf6nRkGMfHI9DbIvOAkpkgmtyK6Az8XgQlRA5l
	 Ld68MT+1nqr/wykBYeTlHABcfl7trd9a5dpNev9cdjAdCmrn01PMG/jdxW9N/Xwp8/cvH
	 3GM20JYs9d9yIPj+h3+m7jvP7T4buwsRpAk4XiO3WPb4P+KB5oJ6BXTZFexIwm+f4Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc6OPOvt;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9063960A2604;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc6OPOvt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827594;
	b=kFMXd8ty/dgjuYXbfI42U0ft04bPOWIDCUbpqozol0bSVq0a/fI/icPUL1XmdpXlI1dU
	 LCqFbmnmuHbyLXPY9kKY+YdlgtcLD9Sx4HdxgbEOoS8+hwivOQ4k/ZPIoDCaaiXKbHFYE
	 01Kz30Uqfkd9raFhC1PTvvRywww9Qgurp2Yu8xhg1Uq8mb+8VEFxE3cShzoIMjrgPqeDW
	 X4VY6qEw/UWfuOLVP1WwDRNSYpzLcXy4ukvlWVNzexquHxAuSJ5TibXQCSeAT95hlVtnV
	 Xk5UypM6xSsyaZrq0xmUQuHDDH9QFuJ7ze81JnhEFuuRii2+fpFTFDfrTW9QL3/cBcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vkzca3A5MRBJb7oyFzOE43lpAzrbUaCP+kJN92QbWn0=;
	b=Y3rIBB4nujJ547KRMfiSloTAG7c0YUrT/J5pjdcZNS/peBoAxTZrMExoCI1if27ieRzp
	 cgfpeML7OJycgBJryZYV3DuLVjrbatkdPcrVznZwjtT9Lenxnk/khIW3czHOXcQlWNJw1
	 pD2jzqzrbTpl4/DNaKj84hMlRglsYTFjDKjSh7alSK8kC6cy+mrcm1zff1bG6tQalJtyX
	 f0XKrDg9BTQVVsjuuhVogaa4XdMrtNKvPrlKFxLK9R03JLjiQCB7+VojscAtNEdn93jPH
	 ttLL+b0t661zozfeed4cCKxp5gUsoFOgVOGKtiOOlkA92zY7+b0kG6+3MwxZT63dSuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F01F1F000E0;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827594;
	bh=Vkzca3A5MRBJb7oyFzOE43lpAzrbUaCP+kJN92QbWn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gc6OPOvttUp7DfsB9KOFB2O0I5tsSUxdjOLmH7U2DcJBDqUEUv2LgGOwwZHfwTcEP
	 Bwx8SoudmxIDD2Nll72fzT/h26ns9FFcCAD/wUwAJdwl2uCe9Pr2nJj55kC/tbooZ+
	 avHwdfPbxsdQKrd6FEukRq8WLQC8NVZMoikfiDzD+Pr2ODIZFXc6ezjtp7+r6NQJ6Y
	 PYZemRthZ9onMFeW+6gTgGF697BK+MpKQ67V/LMl8vMkffV9UCNpAJe6ZXWaIIqt0R
	 92DfFp+Hmli0rWt3ifKoQ9HkyFBdN8Do7TL5dUs5Ji2Ti5gu3yjmEC91+c945sUOyT
	 2rXu6HdMQR2DQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01E315512F;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:34 +0000
Subject: [PATCH v4 07/30] libceph: decode pg_pool_t v32 and v33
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-7-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=5107;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=fWepa2Zh9immBV/sTMYSFqZOyM2lrBIrTPUC0TqNR5I=;
 b=VkfQJlQFfsq29qGL9f/j+5otdDHMC4R11pLhxH3iKlVfua9296sr7drsziqsi/YQnVf+B6/Y9
 D4uL48zjBs0BuHwhfue1SxaGjkyN78ZNp3cJKtJi4lA7mjKVDe3b4Fw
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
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
index 81d2b8c1eca5..002ec0ad4d3b 100644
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


