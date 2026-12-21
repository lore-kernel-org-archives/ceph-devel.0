Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871092;
	b=MXJ65ce4r8RqLV3fr5FhJtOytMCM1X9CinHwkL4bErw0Lep5RYpUMxQru7Am7kJJv3P1
	 bOKBDbyExqs4htWeku9CU4zcBiVZ8K2IWYDyzwZ3MKJYvnHziyztYoDagt50RaZKeGXRX
	 mJlZrP/IPCdAuAl+pd+sflNnhRSQ/3lc1j/xjw9fqoXTSZTV9gFc2Lnffic0qJhA8gv97
	 OKdw7KwTB9RwOj83Hooc09c3vx4LDJRa32H//x0MZYbQKuLA35uIdWG02Rk9Mmr1DA96M
	 XDIdWsuNty+ElbldA8X1qvo54PEF2lXyhIv/bUWr9MlyAWLydAsQU/Iq1MkEpka/yIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871092;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CUsQZ+fqyJ3w/Sp7+lSNEBOndqtsPOXld2s6XNkbtg0=;
	b=wFPf8VVpuXuwEV6Fr7kMt4Q3kKbAHuSHAciNJYDCyTYZQAAVN7wgGUdnMwqUgi2tXZxb
	 c05R6gUdCAUCczdiwNTPcFPZ0cPMK2dY+vFpfEaFmNglu9YxesdlZ6DxKbuyalPjZXh2i
	 mcuQM4SBTuoOxHcwiWIcnHthYxPaf9UQ4ED/MKS+qIP3bC35G14FXrBa4Y0XjpyT76HGp
	 hBnK/pAWx9Bfnx31e+TRyiwqOHJjRKEK4PtwDBQRw94qkRoqKyJ2xMvYNirg2FuzJrjia
	 vobFZ/jkK5qyONCzPXTszCrBSF4qY4nR98ZK5D6zzbM+fY3Fr1bfPEwETV54BHrt9ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0HNLxpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F927606E0AB;
	Mon, 21 Dec 2026 16:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0HNLxpZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871092;
	b=NSuGtW1aOmshVbJdUK0Ry9syhc7oXVHqG7WVR0qZzyCpE4UEUl5TJkH5iGD9l79yd5Fb
	 2j6061/vbyQbtWnvZW8o9ONt1x+JzptuLbBaMXHpxA6Xx/5eCPRpnIItEog2eaQGHQeqs
	 agsmI2+ehCR+D7IdLnWS5D5fgbgIwp+y5s6qybracM6R49+Hcvo6bOHLHFSJTRpowiOF4
	 H2bTRP0Hjh65SE2rw9KrhDrAWs2kg8rBHBsIeAu9KSHfgNgx268ltO9qqlh1pznpvCKwE
	 tMFMTw0ToZGMhcLLbKoqSRLBrpxUJ+jm1yX2JypfoVbOX+aTWEFT6Tk9mmV8b2ejZsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CUsQZ+fqyJ3w/Sp7+lSNEBOndqtsPOXld2s6XNkbtg0=;
	b=3V1FdFkS1pyVuQz4ILt4dg7LB9Ej3u8EPN8m8ArblrUrseqjZPBvfBTiTbthCmjmLuJx
	 UG3kBrwiQu2iyL4zOkPD6nGGE82uJaQxd8KNroPBrxA+YFjBH5VlCsRFSA6eVMqU7rh//
	 F0TQ+vknm83eCR94Q/co0FfNKu70Xy3mWi285W1qByZy8Go8zF+Clssrae6t41c5jaWUc
	 s+HfgEW1iozYt7b/T+KPx3rIf6QJOsZRP3Lb4Ir8timBIOWx+NnMA55zjo1DaRCmfioyf
	 8piMjk98YvEwNRY6ULyQo7YHO3jEqvIBJujc18p7OA4FLMlvWfkfeYa1dewhD9EEPHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CA491F00AF9;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871092;
	bh=CUsQZ+fqyJ3w/Sp7+lSNEBOndqtsPOXld2s6XNkbtg0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O0HNLxpZop7HMG6rTQlDcg5oy3+lo0CG/Urk/GyS6TLO2VGf2iTdZuIEpx0RsVDOX
	 PBc0xV/IuhRvxIM0VgN8AG2Q5pbahlQV98DwHIfZknloMrwxpmEOo0VXlQbPVe9BWt
	 GYLOMPN9+LIHKKrs7kIz3OWdBlymfC3m3hEWtfqU8rk5PBm/x70ZFi8gCbSvoOZgK1
	 FF50hD+gT0H87e+64FyM0Pf9QyLFK6C8oKt/agsH9agCuICYQZWxyGSJC8iYu0Kptu
	 ke/tFXrAWcZPBjhQSUdY3nc48imbxU91tMhNS0FDdzIW9cFtRN+LjBtak0aUVXC4rF
	 eS5h4c56VlQag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD3FD5639C;
	Mon, 21 Dec 2026 16:38:05 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:23 +0000
Subject: [PATCH v2 25/30] libceph: count a migration target's full flags in
 ceph_pg_pool_flags()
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-25-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=2587;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=ezq4VHBNXhk97074NVVvvOAosXWH10pq0T5jFcqE89I=;
 b=l6QLYV6h75GPl5adhjVAWyEblpPBJhQ9Lcrk5cVNEIW5y3cg+M2/0OYkzpfE3I9zFatFMLfUv
 zpKKxUeNBunB2JHG3RUaqDSmTwu1tSCI/mWXl0cuyqBbOkmJSyHhlz+
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

ceph_write_iter() fails a write with -ENOSPC up front, and makes it
synchronous when near full, by the flags of the pool in the file's
layout.  After a pool migration that pool is the source stub: it keeps
its id but none of the data, and never gets a full flag, which the pool
that holds the data now, the migration target, gets instead.  So while
the target is full a buffered write still goes into the page cache and
fails only at writeback, where on a pool that has not migrated write()
fails.

Every stub of a migration chain names the newest pool as its migration
target.  Add that pool's full flags to the stub's in
ceph_pg_pool_flags(), whose only caller is that check.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osdmap.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 4cd5799e18dd..53745f7aa9f4 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -775,6 +775,21 @@ struct ceph_pg_pool_info *ceph_pg_pool_by_id(struct ceph_osdmap *map, u64 id)
 	return lookup_pg_pool(&map->pg_pools, id);
 }
 
+/*
+ * The pool that holds the data of pool @pi now: a pool migration source
+ * stub keeps its id but none of the data, and every stub of a migration
+ * chain names the newest pool as its target.
+ */
+static struct ceph_pg_pool_info *
+migration_tip(struct ceph_osdmap *map, struct ceph_pg_pool_info *pi)
+{
+	struct ceph_pg_pool_info *tpi = NULL;
+
+	if (pi->migration_target >= 0)
+		tpi = lookup_pg_pool(&map->pg_pools, pi->migration_target);
+	return tpi ?: pi;
+}
+
 const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 {
 	struct ceph_pg_pool_info *pi;
@@ -804,12 +819,22 @@ int ceph_pg_poolid_by_name(struct ceph_osdmap *map, const char *name)
 }
 EXPORT_SYMBOL(ceph_pg_poolid_by_name);
 
+/*
+ * The flags of pool @id, with the full flags of the pool that holds its
+ * data if it has migrated: a file layout keeps the id of the pool it was
+ * made for, which is then a stub that never gets full.
+ */
 u64 ceph_pg_pool_flags(struct ceph_osdmap *map, u64 id)
 {
 	struct ceph_pg_pool_info *pi;
 
 	pi = lookup_pg_pool(&map->pg_pools, id);
-	return pi ? pi->flags : 0;
+	if (!pi)
+		return 0;
+
+	return pi->flags | (migration_tip(map, pi)->flags &
+			    (CEPH_POOL_FLAG_FULL | CEPH_POOL_FLAG_FULL_QUOTA |
+			     CEPH_POOL_FLAG_NEARFULL));
 }
 EXPORT_SYMBOL(ceph_pg_pool_flags);
 

-- 
Git-155)


