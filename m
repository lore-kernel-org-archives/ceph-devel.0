Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955792;
	b=QuyCyRCcd0YbdSzeYjpCmnalgMcZuCS1iTst+uo4hwMgtBRGkSBvzV/rgQnWSoeF5dBE
	 c67jZP3gzPaZ9rumgQotCJ9mtBCOoDlEeJ+QRO836BASYHDkKLKcAr5BTe5ULGf2HyytQ
	 jmz5HjDLkDZbWe5S8eUTxzd4yO5ngqSLB291KzZFOznJG9MPy++FAWXK5TVJZl+MmMq64
	 o3NSYmyC+kA/zBE9UxCKutK0BvyfRU3AkU2jAJWD2aOzFVxgQLVh+2A2yfhHP1T47n++F
	 C3w/1t2/H1+YfuQEIddkEeE2ZgD+yepHWmPnbDUV3UjtmT3V5xlnSFqZgi3CuSiDt9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CXvwyzqnKce1WAKZlsSJA7xn3FV5TRXK2zyU/j7Rpo0=;
	b=UmmhwUp0DX0+4Z7MbuWNIYxh5b8p0THR1FCcVUnFQlCKhldEzpK5NIeRy5s8cJt42qfG
	 BdCICCFUj8bIK7dqE2ZwpvdxS4eNAHLquh1UHfFAJC84UMg7ujvsxY7xIwOZ9wcvJU/Ds
	 xpbM3fpkfRs+KdOpDQCZtRRROKjHMW+GDoURNgQtXQHpiHQlnbaoaawCf0wzbL34lW/ur
	 ZgnqiIP9wJuqYgjpb9cBtlMECZE4G4LPNwchUZg8eaMtT7yoaEYvozt3uc14tMpF5Im8F
	 MRdvn0pBPd/qLFmvXTurJNSRWv1cfHYFj/u1eWKVqAvhtUQTe+fSA8ZNsyk7pWmknsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYidRZgJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8282260A261B;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYidRZgJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955792;
	b=L09J8EVjZ8d1FCNfYAzelutdL/QfNeKMr6QeIn9cq9aCVF2PDStXAOsYPN2oNnsIlkQm
	 Z/CukIf7q1xuRYylk04rCOYfhJCNrgfkGXTfYabRW2shUxsalUcGc0qIBZAXgpm6mMYEw
	 K4xlkskYEOF1xI+iV6GmLr1da9ou/ulCopRLLqvfKNJMQB9AO6spnT2Zhb5eAgxIlihwI
	 0xak5XKvmfPa8oEF74GZnsEiS4cviqm6ETZsJUrl9kFvWAtZ1b0ou/ohvPdjDMekNrVJ2
	 9t7grMNyFfADhS/YBEIae6sMn7Pz4kOVm+9D8xIOKjiEiBqnHDIagshLoGL7Vtoz6ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CXvwyzqnKce1WAKZlsSJA7xn3FV5TRXK2zyU/j7Rpo0=;
	b=du93htnTIzCAA93jUDMlPA+8OddzlBNdqUNTeweonOUS5c/qLBazTvly/u0LijXh2D2a
	 NnLh4O4I3sqDxpOxN0LCu7E508wpS+9nMmuN09P9XOxmwxKKqwr+PtUAZ17+uuMZY1sGk
	 jX4QWM0zEElFjtqAmt0Jcmkpliue7YL1ieUngLkt6kZS0E7kDngWOGPF+5WxZuDkVn51W
	 8zdJghAvbj0IpoysCSC1xVRElIyiVIn0XHJePPqRJtRA/4Fc//UyyIBT9DHaCVG4o0jrB
	 J1XClwStnZr5Ju7VbPxlq4gfBniIO21RqlIJ26jucIwbR7YuTEQblw+bCpxpynPLpbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2ECF71F00AF0;
	Tue, 22 Dec 2026 16:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955792;
	bh=CXvwyzqnKce1WAKZlsSJA7xn3FV5TRXK2zyU/j7Rpo0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JYidRZgJjtO23K+PfxVcduxPAfoV5wODtvuNdGFa7QFR5DCSd/nbUsfKHWkZAerJH
	 gZNuV/yjfhh6ou/EKX7vUaLPe5Yz1rqgWFJ72glMONWjB0uiDoTxEfytNwLaYuAGfO
	 k83tpAKCkFFtn1GSpAafuiut6C4HlX0vPA/3lc7acUD3TllPKQGTF9mjow73T7iOsH
	 YVwE7ZF419HvZm8pOkF8yDsFgo3brD6rKvY3zytt9m9M1Un7yJHReSDPVYzDIEwRLt
	 vUwPEq0TOUYHRc5cc3aMRYk5JwQv0VkuWNMBcasDMtCOxD88NyDZoNmW6QGLJMSmtt
	 cBYWzjDu4DA9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AED0356895;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:09 +0000
Subject: [PATCH v3 08/30] libceph: decode pg_pool_t v34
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-8-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=3998;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=cFg54Lwhhizndc77e2Csl4iq9tH8q/qlDWLVR3+KfqE=;
 b=77+Y7RUw2bPsMf0KtdqOnUFHLLOX5AwiUUtaFoL0HL3MTZhktbv7IJcZ+c+otCuuZPA2aiXbl
 RAZwWqwP9m9B7ByuA1kxgetXi0zCO+EjmFYWjBJGeb2OsXYN8cmWcEp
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


