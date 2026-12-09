Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823664;
	b=U5iFljIUE7qbcmQ5+ItxYJFHwbjW3VzyGGtTPZ7bx4nyTaFhOnUUtdwizL8l26/fNxDP
	 5kRjxu1r6+KOD1Yi3kBI91IaLEt0xsMk6ibVCvtuOPfWBpGbXXg0fRcVE37hHZVEbnrda
	 e9Gtrb6OGamYkf92kE0ZWzjz/gZ6xZNhJBp8qgDE05sCfpCv4ZLjxDvtILSTJBR3f4zcs
	 kowh5BQJ85AOYbJWkrXWNVWAC53oBSLayBBIInoBR5bqY3UeVpaAHelYG5wu+tmoQXwv9
	 Y6utJ1aP7mCozlZFjdvfKxmQAu6Rs7qMQ8cRPWvzPV0VEDg0BTGu/CdzDJcZROVEwpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823664;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gk0mZ2FK65h0PdsJHQF1t90yPcATT1f4fG3WBmtD3dI=;
	b=OO283KFywZ/BvXmhRaXp+1DNmNzr6bF9WpypifsNuYb2JtolJgPGA3bI44COpn9KrXzu
	 Vcp70i8PQgNApKOSaiQD9YEPnD/bv/7l1qfkkiynmKiPrfifz1e03cCoGnrCQxiiNoxux
	 cz3/PyOknvJICioNvxFXgiw2Nagie5sOmKbVpxY+J6GbB7w8RWQ9lRf3OfegbWK9mR6YV
	 qFBBBucGnkZPfsYTm/pY0WB4JSfmRnNuoPfJAw1kTPUjidRF+INvO0WRe/1ROZrEKDFLI
	 a1jm1fTD11rOJKiEtVZgP7pvucyIAKxK47VjwHorGKHEqeWVG6psqIH5+LnhKlQ0CdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2fcpcpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590EE606A33F;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2fcpcpa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823664;
	b=xfqstQEuZnAKa1oa06VVUQUN2o72YJN7tK+xsoxAfjRINgDtmSoe5BRUUYUHN9ogjLwD
	 ir++NlxJpHEyVzjMetqHxC2JrN9mzeuTOfX8nQLtkZ66eog3cGTwiava+L+diVhkKhuKS
	 pZENuMx4E4CZjMlB1wpIRCCLoQkN1V1NoeMZmTsZJfpeR0QIe1bdD8V7vJOFfT18iWqQM
	 qE8CGTFxKZuUVJQHiUW9HKEWvl0H7dgIUYdW2rZyWyeI2fFukCEiBCxQohEOUkvMF6iov
	 nYo4pPI+CRuz9vLX4jB7mWSIRcIWZ/d0mDVWQ2/nzJoWyjp7mgQv3iQ2rdCc5NC6UTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gk0mZ2FK65h0PdsJHQF1t90yPcATT1f4fG3WBmtD3dI=;
	b=FJ+Yd++cqXxtQZZtzUeDSb9MMpHPG1I47lGSOFX034z5wSm1U50WrlWKGXwT8BNv4dig
	 iSXW0pO59mmsPYvaVsF5uPgAi2CQinCy1OdSxTkxCZ2kb7k+cRU99RSVPwijNOaVqeVVB
	 JkLfPw0K9pZh7Gbgnb+EV134fTlvMz7O8PKXgCRRZO10XedSQcQOCORjIhn4HpNL6nIy0
	 2VOJ031pPr/yPqv8XxSZtT0GolRkVSVDZqjDnpZFk4C+97J7gceqIWAu3byXgNg94LhVE
	 ZHNh1M24oEamx21UTV+adq5bzEHd9jpMeQvTEdqf7KE841sH2g/qfZ1mz1XgAo1wobA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87DE01F00A11;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823664;
	bh=gk0mZ2FK65h0PdsJHQF1t90yPcATT1f4fG3WBmtD3dI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=o2fcpcpap4i99oNT/LRRoF3/OB8CNNAZDvpe/eqRqCBvJnv0uByWma2WOr9/kxqV4
	 CLwU2CTiFc9YZexOmj2ydpLCT4j9p34MFobP5a433ZEs+pTXPRPzCC365u9qnrbtPS
	 IyAvacJBOUvmqL47IqVAPOvaokHGsNc/rY5IwqBGE/Hxvan6GEVAcGmUs2fAnh9hzN
	 LhLidw2Gu4BxvUH3gnMwG0Jq3UFAza2PVF+3DIpZDMHY31tIVUxIKEhpbF7RmNaq9q
	 pA8Y7xcJO1xtgKWkAfHll3nPPz+qfd+omityfgBuOWW88tvxBqjdpPl/ctUmjT+T1j
	 YMPAZ+P5BwoCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DDD2751986;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:51 +0000
Subject: [PATCH 08/25] libceph: decode pg_pool_t v34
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-8-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=3912;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=2L4K4DbTNB9+ppV3UPgeiby5HyJop/AsvmgCQ+7dAGg=;
 b=NyCrzcG1pVeUorHO4wPWjLhl4jDC3n6h1OQopw06U9SPyY6IlSvEz+QbdEthSEqXXy1OilEKs
 8PSs/GgomrLCejIQCdp0ei2ejt9oq2iRd6u+mrd3+loIm4HWuudx+iz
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osdmap.h |  7 ++++
 net/ceph/osdmap.c           | 80 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 1c491c75d637..f3fe04645f78 100644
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
index 46f9ce80fcea..d3b2e836e1f1 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -808,6 +808,7 @@ static void __remove_pg_pool(struct rb_root *root, struct ceph_pg_pool_info *pi)
 {
 	erase_pg_pool(root, pi);
 	kfree(pi->name);
+	kvfree(pi->migrating_pgs);
 	kfree(pi);
 }
 
@@ -826,6 +827,57 @@ static int decode_shard_id_set(void **p, void *end, unsigned long *bits)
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
@@ -1126,6 +1178,34 @@ static int decode_pool(void **p, void *end, struct ceph_pg_pool_info *pi)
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


