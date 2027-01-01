Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827593;
	b=KWEv86hYDefLfD1Fi8HBzsxvtPPOdqj0IeOE56nOBID3Hoc0JfYcHgP3pt0Nx3JU6X6T
	 t3clKpLlz1C5n4vM7Eu9ChoZ7nwO4mcCgRZsjvBSf1aAtJbANWfIig24OQunpR8yJxbG8
	 Ni9aT3KU4+PkagXeBnaeXvHeVLZUMSyefoZKOBxkN1SfDTsa06iVgREhrpDmTzssrIt2q
	 KWtNo5y/huGb7OyyK47dx2KIa2IblmU5WKGav70SnfjDd8LyW59xcN7bkmLsfsacKfgIw
	 RYLKt6vw56nl+wCD7h9XwNLT4CK7MzCbX3sgMVybRUyrUuFRM2OaUwtA8YilU6rY9Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o+PktvX71FyBrGmLv7FPF7WWRthKzl4HHnQuXPiv3fA=;
	b=YbgQz8N+0WZrNQf8nuxK//Op5AYdbnnAuyKxah/PFwcsgmU7IuNG1CPSmotZIHSlekEb
	 1drRpNrtKJH5Y3+Y8QQp2M5zWTLEoQU2lQQsuanHT1l0VWjrhnbV4+HTvwlJPFW6ZG0l3
	 5IZ6v0WGbIkNDB+ECSNGL1zfAqfk3U3QODFfqhpmOKPjlQUFoOo//6n0jr+8yPMt+zNqA
	 HKukrNXH9xupBryFuKkR0ZdjSNd4u2ZGIPlH1qFTutffEAT6SShko7w3Gsz4QUBLPl3+V
	 MQZAjoXBBwCaB5phBK0RwYdjbhMI4dEtvgt6LFuXzICcZEvk+QFKA2K22Ed2szPF7GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4bC8iSk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A276A606A6B7;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4bC8iSk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827593;
	b=m9rUJpLNqiJBeKFfWfjdPGsq6qMfVbHopWwVedrgwenb7RbwWy9d9m+NC367wfzW71CX
	 KtSwu300ni3m9VUOIOj92dh9eujD4p3QadYia8xgVWl+kIDygWs/7gwy31a92LPGh6u+w
	 JbdIkRni96vOnTeSRk8wsxu11C9FzJBPd8wleZZ+XI3usR/CbGkJRRtKtZnm4TdbcNVEt
	 x3ik1Jwza1WSSRRMzXeBFnx0l+3+xTZPHpCkx7OZfQnyrEftDcag0GQtUgHFQmkUHjBa6
	 qzt83d2VqG+6EF5vOPrVN7DTTyybIahHrEJWM1V6Ylkx0uYE1g4ZCTTxm07wxPaLVhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827593;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o+PktvX71FyBrGmLv7FPF7WWRthKzl4HHnQuXPiv3fA=;
	b=xgTFGt6heHf3Feg+E+4KPkH/5MZIiB9oYH/3AoNjt6pYRGIMQhr5+S2iHQg7zp+Zuxva
	 LHFn9JptQmCr1qwuvZE6i+tWgLxOHKwvY7p9BqEmmMporkBjIEDz0rn9PjqXedJNX7h1d
	 AZPH+UI/TRX+DZonVNLpIKj8UEEfs8GY0lyN49mBYCCTByPk2TUaeUeZ+Y8gRjPTyQnOn
	 muSnUhQDZLO1x34caO0zP6KfkPqI9oJwtK5jwAXu/MIIlSJCxVacRKDIejOlCcROG3L+g
	 Ayl8yZTrdoSoTxv0gZ7yaaNOz4N4yKG4625CZ58OXPNb9Oo7hoQYGIUTdaaFOOZM2xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3D451F000D2;
	Fri,  1 Jan 2027 18:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827593;
	bh=o+PktvX71FyBrGmLv7FPF7WWRthKzl4HHnQuXPiv3fA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c4bC8iSktQdCgWdTF7c3Lr6WwNsQw9KuezKOEfrHQtXF4qDMG5XzCp8onzkEY2EUf
	 t5wKlG6vv0+yXL4T2KooNFSIUXEHp42kxFxM20tRxZlmI1tFQT8S2qUSCdazRPELH5
	 qI5b5HKnu6TJzj4GELiv1AjddOcBHeSkK6yfk2kgmkwMBNEWsH7gafKH4v+Ou322YE
	 8CbS5t8dXacZw0qZIAUkSEu4aIZbyRUhjOudU2OwpGzRJxC1/DSlN5o8tpDtt3fCYM
	 VtB3NlQt3bKWyPFF/GfJ2oGtfhqWyGxUGjivCm4Q30etnSnSeWgcT1kei2MS0Pw3J6
	 grRRJdl9Jt0NA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C70555128;
	Fri,  1 Jan 2027 18:19:52 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:32 +0000
Subject: [PATCH v4 05/30] libceph: read from the primary of a tier, a pool
 with tiers or a dedup pool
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-5-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=2325;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=Nb7A8RNfABx0wquVcctzes86O9EEyZM4jyN4uoyB5ro=;
 b=jzUxbipBMMKAGSWikOWIh35JtDHOSZ9QoJ42g5BkpSVHrBke1dlu5CiWhMpYS7Xd60SwFwBPP
 PiOHxg5c8gNCj3ohME7tXB2vBhTbeoiXlbrIUdNh68fbnkRWvOPDCe2
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A pool that is a cache tier, has tiers or has a dedup tier relies on its
reads going to the primary, which applies the overlay and redirect
logic.  A read that a replica or a shard answers goes without that
logic and could return the wrong data.  With read_from_replica=balance
or localize libceph sent reads to a replica all the same.

This is a data integrity guard, not support for such pools: cache
tiering and dedup are not supported with reads from replicas or shards,
so those reads are turned off for them.  Clear
CEPH_OSD_FLAG_BALANCE_READS and CEPH_OSD_FLAG_LOCALIZE_READS in
calc_target() when the pool a request is sent to doesn't allow reads
from non-primaries, as Objecter does since ceph commit 52c64257587
("osdc: Clear balanced and localized read flags for tiered and dedup
pools in _calc_target"), or when libceph couldn't read its dedup tier.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 3f6b7582a5cd..163f52242f69 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1623,6 +1623,12 @@ static int pick_closest_replica(struct ceph_osd_client *osdc,
 	return best_i;
 }
 
+/* pg_pool_t::allows_nonprimary_reads() */
+static bool allows_nonprimary_reads(const struct ceph_pg_pool_info *pi)
+{
+	return pi->tier_of < 0 && !pi->has_tiers && !pi->dedup_tier;
+}
+
 enum calc_target_result {
 	CALC_TARGET_NO_ACTION = 0,
 	CALC_TARGET_NEED_RESEND,
@@ -1699,6 +1705,11 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			force_resend = true;
 	}
 
+	/* a tier, a pool with tiers and a dedup pool need the primary */
+	if (!allows_nonprimary_reads(pi))
+		t->flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+			      CEPH_OSD_FLAG_LOCALIZE_READS);
+
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);
 	last_pgid.pool = pgid.pool;
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);

-- 
Git-155)


