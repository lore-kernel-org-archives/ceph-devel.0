Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955793;
	b=3CFaGM/XuCq/fV9mn5tiC+DQBrKieZJ+fmqXILCEu92QqLgaEj6d83+OcYlclOhaqVOd
	 Y0Sg+ZcZjw4prWryTLHoIkYHPiFtpaiG3Ijv/nIGCGchKgZ3GFrEHYUj4PRBwIi0O3VQt
	 IFdF44YGMBE3WUDnC9RRYcqgealR0vMYT5Uu8GJ15IwzZUVPE2ATy0Py8CVk0v94DJm1u
	 3rmDPtI3BqLstdv0ggRkEAsbXvcP5q1iOKozMgMUAiQPm8/+F0+nMtodfQzxTHoc2NXl/
	 usYLbN3Jy4+F/aqky+6K2TO8i3WZE6bre8X6A4NPfjLte6K9sIQQIziQmjoAQR50shQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/NrPbTMUD8mHYsCnXshpDUtQY8FLT0t2KceGEcenVA8=;
	b=VRxC4Ue9SFvawq46UXSn7L07PwTXne0k5Jwt32RxK39efyBiD/RQ5kmfY62WWRDgxSHZ
	 tILR9RLktqIQsENtdMp6xKFIwdwJU3AI46L/6INCGv6Ee8A4cf5cPkyoTUrN2Ys/nsg+x
	 l+79Qb2hmB3xqLtgI6Jw7uwP97slDDOJHl+0iWa5zgAa5aO82hw8GdGG8XuGiiamhQxn6
	 gnAPwkv0GNvWC921a+vCN+mk6pJSDArVdbn2oG+cs/4QLhJiH3UDuW9FKXktGaR/h9CO+
	 PiRUY/SAKcU1TYLGjKuY7giTnFkUWYYNA+uyHZ1w3zsRTXZkc35heTqp2Q/M/Q9KWgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1QkN3aR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE60606A6A6;
	Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1QkN3aR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955793;
	b=jkJf5oxDpwfS2BNtYyj5GDKdQAVCjGztWIOn+2S/ihu/ojS5aypH0KL8nN81zH0mEhpa
	 t7egPtCjTH4dyV8fBsClxoBB9QUjKXN06/lFW9baibB738QuN6L4xAATW/BMpSQyHaRLY
	 3E4Rg+cFzjHc17B9T3oabWgCk6AK4/CvY0ND85vYFl7ic+1+ynC9tVYqys89HYxXfqA5n
	 7qisQdkUlNbUt85J3jlilky1Mtm55hBGmVgaY1l4srxO1u57PW7jwyp0i8OBplzVwiLP6
	 qJuvczjV68+EpzO1llPq+Uu9Q7/IwStTFLxveT0V34xuvT7lJytmK9hwrS2dr3MyYRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/NrPbTMUD8mHYsCnXshpDUtQY8FLT0t2KceGEcenVA8=;
	b=BP9Pt3DlUEjOIy1iPy+nqiJ31FC4du/5EI/XRPJrBhETiToKya5AkyrgcYOiVZZPWEoz
	 2p5vgvIt4ApC5TYVNPiWUfvD/BwLT/N+KfyblzoviBiMYq/w+F0jGD/XmH3zvQHNMb9W9
	 9SeNG1VRgMZ5X+CZeZV+KvVNwn6mRC5PNom0UCZnbT+Sd1vQAo5PJTBWj4m1bwciKnMAg
	 whIIUBTJDUWk5M4p7dk3WjMEi+XEMmxUus1+G3Gbr7VYIJokXEJyslpWfQcwmCQRT9N6A
	 pSzH7ZCfpl00GTyiAFwKrAmOM+CdGG1sP8gVSsY84vv2ugwYFmSqaJfLeQz9rRrzeOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 236AF1F00AC4;
	Tue, 22 Dec 2026 16:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955792;
	bh=/NrPbTMUD8mHYsCnXshpDUtQY8FLT0t2KceGEcenVA8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y1QkN3aRvii4nZ4w5i25TuUd587FJYDxuvPbWaz5GISmWNXJtYA1qxn3eORB8pZFy
	 azkB0cFUET7z7TyOpA1vf7Stw2dVoumekJwVUw3C6YalZXCJ+aAhIo7CwNPrN55Bn9
	 lzV6eykv5KK8PSCTR69Xs4EyhwYnoqVXGBkKUTlrRcST6kjLDnCFiv3JK+9ipPTi2D
	 uL68VsnQgoZjB1nUtyU2lRMupCp0u+1QeSz40sZiuacNmw0dKuo0eDbMdBkM1WOr7M
	 saoOuxr2QXf95pPs3HbpTUjEZnfKe69zzV83CulHo7r+q2yhMhtryvD9QyhESayTLp
	 vfpGis16pe5Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7406856891;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:08 +0000
Subject: [PATCH v3 07/30] libceph: decode pg_pool_t v32 and v33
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-7-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=5107;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=HLBYDm7x8dN9fjVyNnfnWa2iaGpXDZLVeMbkaJqMcKM=;
 b=vt15o0k3nBvBYViomazyeVXNkzrzMvdGJ4rvwrUYAPes8MUHM70W7wjvTFu6hfWkHvHQMMJ9X
 EnNsT7u5haFAe6GDYyxtVh/yqWuSz3BflscDuVnlDB26KQQIOvfHfO9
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


