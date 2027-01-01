Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827595;
	b=dGYpfpm+qmYQ/c/ofz+tY+JbYYkeD3ZB93W1wnmkaP8PQn+wR5TFeXAjGKB3dBHihrOZ
	 BSd+jZkb88V5a6qn68CTL8V/Qywt0sl5WymnUL+JRd7ywbDTraWj/aD8IWWaaKP7RBw/E
	 0ruoKG3wdImL7DN7ryTKFBkRjU9T9rlMkYtO2s3/M96O6HnJk9XgcxYKfzQOuJuyXAJrh
	 b5J6DcaIpcINJrjy0oNOYTIJKZYxrLo9ZcvyOfSkqQN7i1ChryTLBjpiPyf7y3ydYMHaL
	 zNgNRU/ohlL7o6RvQ0fAEOPAYJzurDYnU/K4Cia2+XltTg6zZqeDFLuM5cNwwrS0GPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827595;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2btQCZWWV1mUlJpvIvrEKIG3trNq8Gd9JwFGKR9AAHQ=;
	b=ldth7DTiojpvQdFXFDPBbdWy/HLDEHgVpfHFtbPn0y1EkSzTSsDdXQB+lcD25C20pHcc
	 bZrIwWKRPJx/2s2Q6utMujJobK0vMJXGDfhghjGLhKnhqtsMu/4W8LAhSz5ybu8zK/Jx8
	 +v6hFkaf4+JdUeZU6D0n3TNbgumWPfnfWBs3oJYlnliBP+DHF168QcWrufxbh67tnAaox
	 L7vuhlYi7Ozci4Xy45rxo3D3eg1guwWC6T+frePUXAZoHM/fyvGO+tStZdfmixgqzV29g
	 Ez3D1T3TU2WToZmN5oiPSu+1fJgBdiYCfQGwuPNnbxCBwnPGt4SOThDr1OB6tlqbPMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFlH8Tyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC029606A6B0;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFlH8Tyt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827595;
	b=3taTUpvwnTnCBaIn/YngJS6GegP9BjMPpqxUB1q1B8eN5LPTM7wvdG0MYfGLuffD078v
	 x7qLywfrLGpTo77EKsvLcTPaOmocsV2URsVWpzd5jKRVLKBUvPiCe/gJi2nvzkR59mbTH
	 Y+yhDFY5oqJAWYpeGlSkOeVB1q+L22KCLVjIXxgJ+2Fa7yCk23ttj3oumm8Og0xodSHb2
	 wrj/Uy6squibHrrZQ1ifgqvi8pAVxU1V3ETTEk+lZqP56mdyLF02xqBNWE6p9y9DXroTr
	 WMo92A0rIpTl/Tm6wfhrOH6Yh8TfAzVi8GZamkq1JF6RhkolyEFRwiv8I0pxGdqSgTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2btQCZWWV1mUlJpvIvrEKIG3trNq8Gd9JwFGKR9AAHQ=;
	b=iUNYWOC5Ug1nRzn6GBsPG7zg62K/PkDSRZSMjALzsf4kAJknWUFIyQ7ARJAVsYYfsEhf
	 E6jZgE29mE/eNIAGXQq7ijSBRR7goh9EdWdfb2bbT8NimPF3g4x5tGtj1KJU2c8XwEU4H
	 57XYb08jYsVOR94PdrugJBmVYg9ABUB4klloSHjpt2Sqm102oKy1g5D6PD1ZBRmvcgZhA
	 tzMPdnRzG9CqOT3uv8itHLOKWwX8XLua9ymBGuKsiFbQYoP0E+6tnAwu8EezRhUkGtwSH
	 hI5vhSiJgpt6CyyPFB1f7wvB3wLuuXnYVOsGsHKZvylWnlBZMmoXlxNzfJpDTqPAo0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B16B61F000CA;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827595;
	bh=2btQCZWWV1mUlJpvIvrEKIG3trNq8Gd9JwFGKR9AAHQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GFlH8TytDceoDlIoSVzXGxr11cD1ClYl4twHfUXbAOKxcWC2SeMY4yT/XS2+eUOkI
	 J1ArVB7e0yX2p5D1q8TdDLGLlHLZf02KHMbnltn96UhhQRcgmuZNyKNYIpwCtEs0HF
	 jUp/RXDGh9AF1Mn+Xy6QhrM4VPU2VyprQDbEjeQy80gAbjLfPGTolK3TZ25LnXk+nb
	 BRlOx1c2YbkD2Sd1ChZrSeU0IUkVPBnfqU/SiVxvcbyBBdNtI/jP9DrSTEkeIqu5wW
	 oB0E3tWHi76tDULMiQBen/blE29Fk75BlZzRx0nMnCaEp1cIomYyPWeLJLf+hrPCWF
	 RpyWmgdzEfTsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45CFF55132;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:35 +0000
Subject: [PATCH v4 08/30] libceph: decode pg_pool_t v34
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-8-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=3998;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=5gkXkD0vin5aUa9dRdtl678WtkUix/Ie2+UQ9LzW2PE=;
 b=pKZF5Wu/XFEBE4/GoP/dZmTHDhHC5kEj5yQ6XDxJrEC1Yivg2zDeICVw6iikfNqNqLp4DPfVP
 zCyct8VCk6tDl5cGP2DSmpLXlWzt0lgD9PLwdr+BnRwRWAtv0L2agMf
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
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
index 002ec0ad4d3b..d6df3873821d 100644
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


