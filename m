Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871085;
	b=GndKgEOF9OFdEIghNEiF3dqum2qlQzK+m0M5w6dMPjyi1R9vcGRUrMPr6tFersoATYAa
	 DDysCT1X6iMUcevpHvQJPjg/52kN0grn7OQxPXzef2gdlj4/Q36HbEIGWKh1FDqMT9tJv
	 d8cads8xlw7Omn3xCUa94IB7j/mpTBpDpL8FaSDd/FAZv4aeVLygrG4rEbTx4VUWP4bor
	 nKRyWjBHZBctwHoGiZxdpHwiG7vQ1vT0d85VupqZq4LBt0jXiQIt1HkZTFhmT1X3enmSb
	 IcahonsXmkdik2pNIPvOMH4VxVglfeBTiqGlvXq/RYuKRWiXiAxeHES70gKf38dPQ2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871085;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XNBthNkCuKW9LSQ4stBqvDmK8qnJvNPNBGqweHL8dx8=;
	b=j5Oq3nnFl1JaIJ+6EkRpn3gWtRvgTeM5kHCpJwy7w4xbWThJttQiLecBpUZWvu5+jxvb
	 MksXdcFjfe56g9GI1DnIkmbq8hu7l0ojPTveVLdojy94I5YklTwZ5PUGgUkz2Dc+ZN5HP
	 cK2V7aOCQQ20udkzUMJ3BI2FIE2KgXa2FsiF5LfRsO0YKDw+C7RhjzosAhJCUHOvxWwXf
	 own5TPhs0nfTeNmL+muR8TggU0tVUK9IPrjpLVJc7lXiaGmX/6IoWQ2L/XOWJdgS4dvrP
	 cmhypctrXiM4d686D1Rg1HkxV6+EcYwb3nNaEDUwgqzUBNy7+F0UI1LnfT4bD5Qzg0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE4ZoTaI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB1C60A2617;
	Mon, 21 Dec 2026 16:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE4ZoTaI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871085;
	b=av4e5G05xlyPZose/EFWMz7vWkdjR/U/QsgHUchAp46ogt3atsJoAWO9FaJGeBBR2Ume
	 zFl4EeeiytVaeoADXi6OI8+Cy85I5c+aG0lPwZwfJu9Rj+ztTjb5CleU+zpEEvYancGhg
	 ifimvQkVsR+X51R2vBimcoHMet+bWrUZN7aBiH/n9fFRUbNgHgGOfh68kKzpr/4zA1etX
	 SnXkZqj81ousmN+aD9pqAxd7KtOTJOZrh6N0x4ylNPcl2SgSAFQCkEMDaqc8mPV9trqMD
	 kdZFmDwUclNnwT68AC/1ji7qh8oZJ8h6Seoi5hsCKvP7bm/UlfOkQBtcaIdisQSLYfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871085;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XNBthNkCuKW9LSQ4stBqvDmK8qnJvNPNBGqweHL8dx8=;
	b=hNZDUwpn4sFLcWZK6Ul1cPwb/36qA229GhFspnwcV5nBpTjAEaJuWyG/hs5rJauy4fwv
	 YOngsy/zSUX2EYK2NFC5FspR24UJ6LvI10R2zkdC2UEAUIhlutHwPvztRqONT0m0+VrOi
	 IoQ8ZTL4xxp7vAs0VtGYLbpw8/258BoJ4dF9LqLLAoSxA5kXrpkyLgZei02eNXA6JhT+C
	 xC9q8McQ71sgHPWiDtLwjafLzgF1/1yM8sOyvIdKaZQ1n/QWfcz6CGHBqxMxA/cIX7ZC7
	 mUdVjsK7S1/Y4EYSF1ztbr3NjeX5aGlm13JfN9bWyAUPTck8iJNdgQXYlk8J9IvB0Cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E79F1F000E8;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871085;
	bh=XNBthNkCuKW9LSQ4stBqvDmK8qnJvNPNBGqweHL8dx8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LE4ZoTaIt1vLGw6KWe3dBDKlrGKf59PyaPc6Rlj2LtbEws1B4nnFy8ioFJp6oMPLQ
	 Sqov7pzt+XqXC20cUpJPECXG0ttHwE/8KLgleiNC8H+rJGQkuf7gHCjDRIDZNVkrta
	 j97m8YsEA8U8uqriuVotXa+5EkK4Sb5OlorWSuJ4yPPpoKguVPc5SRH7Jr0GbEBnln
	 9HnVh+5oBhCyOh/+sHvB9MiLsj9WByoGR+Lrc2GX/zJj91Int0AvZOOsnHiLVrhV6D
	 fmYQh4FYya6PSsWumKCpqTo6l4Q9OgiI7D1KzOJf3LVXEZO/qDnWBqip9kOYvJ7jzT
	 g4s03gwAtVdWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E587856362;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:06 +0000
Subject: [PATCH v2 08/30] libceph: decode pg_pool_t v34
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-8-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=3954;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=ZyPijnMgrR5yx/hC3+OfCVWjujnMXBwLEOo2xMIuggw=;
 b=gaEuxmOZCX6knhpDe/chxHUZ+uyxt8z+SDvqOLn3MoYEiUT3mVTauXIrrSYqNSpKFL1MwlqPJ
 G+AiyilrZtDCjphchbJgVcZGYq8d5FcA8AExWoI1IBq3BBowBC+S/83
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Decode the pool migration state that v34 adds: the source, the target
and the root of the pool's migration chain, each optional, the PGs that
are migrating now, in ascending order, and the lowest PG that has
migrated.  Pools encoded before v34 take part in no migration.

The monitors encode v34 only for clients with SERVER_VAMPIRE, or with
OSD_STRETCH_ZONES (bit 54) once ceph PR 73794 is in, which encodes v35
for it.  libceph advertises bit 54 at the end of this series.

Written with the help of Claude Code, an AI coding assistant.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osdmap.h |  7 ++++
 net/ceph/osdmap.c           | 80 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index b7ab2969ca41..ef7ad5ba605d 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -80,6 +80,13 @@ struct ceph_pg_pool_info {
 	s8 shard_mapping[CEPH_PG_MAX_SIZE];
 	u8 ec_data_shard_count; /* 0 if not set */
 
+	s64 migration_src; /* -1 if none */
+	s64 migration_target; /* ditto */
+	s64 migration_root; /* ditto */
+	u32 *migrating_pgs; /* PG seeds, ascending */
+	u32 num_migrating_pgs;
+	u32 lowest_migrated_pg;
+
 	struct ceph_peering_crush peering_crush;
 
 	bool was_full;  /* for handle_one_map() */
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 63152e030368..82c5735ec57d 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -817,6 +817,7 @@ static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
 {
 	erase_pg_pool(root, pi);
 	kfree(pi->name);
+	kvfree(pi->migrating_pgs);
 	kfree(pi);
 }
 
@@ -835,6 +836,57 @@ static int decode_shard_id_set(void **p, void *end, unsigned long *bits)
 	return 0;
 }
 
+static int decode_optional_pool_id(void **p, void *end, s64 *id)
+{
+	u8 present;
+
+	ceph_decode_8_safe(p, end, present, e_inval);
+	if (present)
+		ceph_decode_64_safe(p, end, *id, e_inval);
+	else
+		*id = -1;
+	return 0;
+
+e_inval:
+	return -EINVAL;
+}
+
+static int decode_migrating_pgs(void **p, void *end,
+				struct ceph_pg_pool_info *pi)
+{
+	u32 *pgs = NULL;
+	u32 len, i;
+	int ret;
+
+	ceph_decode_32_safe(p, end, len, e_inval);
+	/* no more PGs than the buffer holds, before allocating for them */
+	if (len > (size_t)(end - *p) / CEPH_PGID_ENCODING_LEN)
+		goto e_inval;
+	if (len) {
+		pgs = kvmalloc_array(len, sizeof(*pgs), GFP_NOIO);
+		if (!pgs)
+			return -ENOMEM;
+	}
+	for (i = 0; i < len; i++) {
+		struct ceph_pg pgid;
+
+		ret = ceph_decode_pgid(p, end, &pgid);
+		if (ret) {
+			kvfree(pgs);
+			return ret;
+		}
+		pgs[i] = pgid.seed;
+	}
+
+	kvfree(pi->migrating_pgs);
+	pi->migrating_pgs = pgs;
+	pi->num_migrating_pgs = len;
+	return 0;
+
+e_inval:
+	return -EINVAL;
+}
+
 /* pool_opts_t::type_t, and the one option the client needs */
 #define POOL_OPT_STR		0
 #define POOL_OPT_INT		1
@@ -1135,6 +1187,34 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
 		pi->ec_data_shard_count = 0;
 	}
 
+	if (ev >= 34) {
+		ret = decode_optional_pool_id(p, end, &pi->migration_src);
+		if (ret)
+			return ret;
+
+		ret = decode_optional_pool_id(p, end, &pi->migration_target);
+		if (ret)
+			return ret;
+
+		ret = decode_migrating_pgs(p, end, pi);
+		if (ret)
+			return ret;
+
+		ceph_decode_32_safe(p, end, pi->lowest_migrated_pg, bad);
+
+		ret = decode_optional_pool_id(p, end, &pi->migration_root);
+		if (ret)
+			return ret;
+	} else {
+		pi->migration_src = -1;
+		pi->migration_target = -1;
+		pi->migration_root = -1;
+		kvfree(pi->migrating_pgs);
+		pi->migrating_pgs = NULL;
+		pi->num_migrating_pgs = 0;
+		pi->lowest_migrated_pg = 0;
+	}
+
 	/* ignore the rest */
 
 	*p = pool_end;

-- 
Git-155)


