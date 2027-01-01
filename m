Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827600;
	b=ImASQi3taCIPU6n4Ba/H7U+PEX9H+gMaCZwQi0WVOErnWPQ9LkPZZ99RbCOl6T7SGP7z
	 7Z/fKVIzOJn5s9WZITJWXrX+n3IzBq9i3Z3Dy26DZ1rAHLZz57Kl0YB8nGtGIcuGUsk/w
	 lpxcRLZi+p2M4gCd7Knel1Sb1iY9hnrMMG/wBXjlstHWolAFHnu0d2kQy9vGRV4TVqjOl
	 4vnfc8t0uutzTVlKgR0g5sp2HDQ+WA+4leSdOCSLJg4rpNfjVGagkr2rscYbXeqSUPW7j
	 WMNAQ5+huqfOulWBpE/a5UYai3MJ7lMLKERGi+WhzCwz69w7aBSDVhq79cHouZqsPSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827600;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BXFrgI7RbM6O8QBeJHsOOvR3OSV75BgH1u8vyB2vUm8=;
	b=aOUNxytX3XQiHmRnJLKpW7OGO+8m0rJ8fA84ylUX1f2ClBE/ApPoBpgDfPgEstPhlDcY
	 1yxtQz2InySEZxmo+0n+NrsZKZmoYi/Bebr3Him1qNx34sqfF7Wi3xVIKxLhDVULbfiJo
	 BPVAemcg7iZZ2rvQg72QN+p9SA/YmElNICLwHqUW5sazu9o13e1sdjuTqqMMZ7X50Stpr
	 Matv9btUSPlskTmxkfEuGWRzYLsmmiCkZ8G3j5ACKo681p+P8NrQx0nqxFR5xSYgUBa2S
	 Y2UZIZWTj6GEGyx70GgrEWTwiZgoyD6PxfGveY3Fbpo7wG/1MpCqF0Xs9v3d7Se4PKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm38vzIr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3660F60A5BDD;
	Fri,  1 Jan 2027 18:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm38vzIr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827600;
	b=NxQBHfPo0H24nUV1QiI+kaOWM+xqa88L4B9abpFquyV2+EOSjhgArtEljcL4uPjMuUeM
	 mTTBuUu+gmsRmORIAueH99RoDcUb7Vu83i4Xdvn5m/ivR/uxPlEuGQoPlAcEgA352ukMu
	 2Q9JqAryTYbxRClNpHUfk451dXaAMB2z4/ALDNGUyTghkgRUpJ97EJYbIE+wYPzOu1Mlv
	 IEcEwtni5/BlnAOq9JeCnpqYAqX3D5aCs8nq7GDt7BDEfPGDzIHeiCasEMQbNPCXaZ/3G
	 U65qNzmmqVpBfNynSoGsQDMlGs/GOm93Sg7iYjZcMuVaddGHXymv5W5YGkFMfN/1l9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827600;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BXFrgI7RbM6O8QBeJHsOOvR3OSV75BgH1u8vyB2vUm8=;
	b=xzzJZB9PYuj9ngRmynnUJcGT+dugHgkFoxZR/l3OTmfvyVGkRyIUk60Eow5qjNU7U+lv
	 OG9qF/AV062N3VXAjGHtjUvdVCLwuAn4Bm766bBxBiUeYe3WbjjRi0gMJ/f7UQvJ6iA9q
	 Jx9Nv0i0cd9/Jsqcn0Y8pZn0aQZ2sxDLwwwKvxTGccHy+BG8S/skDc6vGtUK+kQnQoHUu
	 8JhRfBuPT4h4fK0cq2G/KO3T4CHeXiifQRscKEGJ6/xdfjSkgvO0YDor6yLd6IxrHoeEF
	 SCSwr/0FZpI1wN5pCyBN5chfK9O+vQzA58JYxGFx/XR4xMoDDj3mxnZg0J/gluDlerA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEFED1F000D4;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827600;
	bh=BXFrgI7RbM6O8QBeJHsOOvR3OSV75BgH1u8vyB2vUm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fm38vzIr3/0csPP134F2JUtrbFRF1N94lkNAB3F8n6kA53ldDFESX0ZTPrFEpm7Uo
	 MJhLD/Oq7Y+/mCV2avm2jOYSCsaarRvgVaVpgp3GWdzIhr3Un8QwkVNZv0Omm0sV9z
	 wfinzU9OEqCYUcF3USqJC6Jl6rWKFmt6UuVZeY/GPxbVaNylBNhdBS0hP01l2lAtq9
	 X0fbZIC3oCdWvQ9s9yN5629CwoNXiB6OrW6vNFuIHKx3ThEAV8uy5wJ8OeJXVjy81I
	 95fy4dXbwydne8ETuVWpTH8DYEneNFaUKupA2gAiZfWqPgJf4BVgvhpybj1cbmszo5
	 xS8DvTy6E/B0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 446E75516B;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:53 +0000
Subject: [PATCH v4 26/30] libceph: name a migrated pool's stub by the pool
 that holds its data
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-26-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=1730;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=6o5XnYWx9pOd8GtrOM8AA+IauQYNgv3erGnish+Q4O8=;
 b=ITql395oRX9SWMbg5p756H4qaNNBcO93ZNqmkdONDZAdZPope1osnr5/kGgd86vCnbUKNC+aO
 BlqET4IryZ/CPXeku2WIIF1qpsro75Ug5X5ndnxkMLO68wprdh4Tie+
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

After a pool migration the pool's name belongs to the migration target,
and the source keeps its id as a stub named .migrate-N.  Ids stored
before the migration are the stub's: a CephFS file layout's pool and an
RBD clone's parent pool.  So the ceph.file.layout and ceph.dir.layout
xattrs, and the pool_name in an rbd device's parent attribute, showed
.migrate-N instead of the pool's name.

Name a stub by its migration target in ceph_pg_pool_name_by_id(), whose
callers are those.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osdmap.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 54c913fe694b..6880bf70c3cb 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -790,6 +790,12 @@ migration_tip(struct ceph_osdmap *map, struct ceph_pg_pool_info *pi)
 	return tpi ?: pi;
 }
 
+/*
+ * After a pool migration the pool's name belongs to the migration target
+ * and a source stub is named .migrate-N, while ids stored before it (a
+ * file layout's, a clone's parent's) are the stub's: name a stub by the
+ * pool that holds its data now.
+ */
 const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 {
 	struct ceph_pg_pool_info *pi;
@@ -801,7 +807,7 @@ const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 		return NULL;
 
 	pi = lookup_pg_pool(&map->pg_pools, id);
-	return pi ? pi->name : NULL;
+	return pi ? migration_tip(map, pi)->name : NULL;
 }
 EXPORT_SYMBOL(ceph_pg_pool_name_by_id);
 

-- 
Git-155)


