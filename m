Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823662;
	b=VE/DTbmA+Yyl4khthnzB3KH5q91Y2ZtEzu5gDmJNEKHU7fP3asKkH4k4Oo1O8si7s4bO
	 lpa+sMn3M0RKcKYKlFiYij/5TiIilOAzbQfhUW8GoAAg708Ip1xBrJstBj3qMjNkMxL/B
	 KHvYsiGKJWSjCkqhhZix3VRaEXg691euVoBZr7g/AmqD6x4GDoMdHIZGbX/fLHZG7lPK3
	 QuNZ74+AzBOTKoNnD0DZN6FWs0Au/bm5+7yJoRR8sGBSCfcxQ3t47cJqCa+eUtktLkenO
	 volzSXl0BrE2QmpTO5BeQICWyLnn/62LFMoVjAcq3UrRNFnyoqERXZPDYGwVraCIxUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QpVZDpUR6nG5I8woREN2xdlRlZkiw5Es2EhgkBsoKDk=;
	b=KoEzKOXhSbBECv/zIriyv9WfBeZr6aQZSqlJqKIGehcyx14DtG/nIu4tSBo5yoUrdHjX
	 P4kV9/npMAdbppuZlg1cMPQPNW529L6ScvmNwA+JHGLCsPIhF2zyeFvhErYOM3ITcUYw6
	 BjZi7/pyzZjHzgSIprB/Soup4Cqwe94QgNO78EQCUAumoMPwPEqWCN8vVKLtW8mAM6Ix1
	 eggD4Ha2nZZ2kHpHLKh4FeeZDPI73sLnFfpP0oCukBVP0Voep8mj3JaODsICqBqy3QbMA
	 IGODUOfgPJD2jBEBCgbQoyxK+3sEMy5l0GKjJX6IgPeSxhabhy0ZYwRyw8IVGNdEmtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJF2QGRv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE69606A68E;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJF2QGRv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823662;
	b=zbp29+suwpyhdntWiYR9phelCl5NT9dRNam/51DfQOBH53vcPSg7Sm/h/Zlr68sjNvyu
	 h1+zCh6IRLVyGmN2QnVjjQdpHv7zAxqEABuNqW3g69/RSh8vr83xp2r0lKEYJL+867X2E
	 oHSRDnQLnQqNeJQJSArzNtm5g4vIMHl1QJJKHKMLwGJJrjskWZIvnViKMwybokT+jMKIC
	 CP+p4G3mVRlUnt/JwnhJRAJCgBlb0YjsVl7TfPRbiLfrCwJIujM+r9UJwmXk5GtwwJm+B
	 VjiIu47rPLCyA4O0UDMzPBnhOlcNWwN1uWv+ffBit/dh+NzL7exSazbg6JF0bNtsMkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QpVZDpUR6nG5I8woREN2xdlRlZkiw5Es2EhgkBsoKDk=;
	b=gYeYrA20hr6kZvy+t7kq4DSLU1ZVvXl9Umljr66k5nBtbyoc7E9XhCk0mLkD5PT0elZK
	 zIHAfywwxJpHN+Pjz0xXz6bUjFSe+E0Dm9fWSsoQ9KmUpzezGAeOMfi7N6kxUOGrPGxi7
	 X06zT6tE7gKtVwrmhFbWPDr7/u8uIkPV/GANXS97qCoJw1n/6W1iLgSK2WiO1gLepcV1H
	 85Xkmsm1dNTIbGG+/gro2VXLXTR7E8kUAXIlegCdwaHPsnqghgZ8sN1uXu+aSMS+wOjgM
	 mq8YzGc9DlUiJsz8mdA3GwtmPP1ptZ5VpqPpezoX7qXWhKdd+53RZcChl9axmEaIfhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE6781F00A06;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823662;
	bh=QpVZDpUR6nG5I8woREN2xdlRlZkiw5Es2EhgkBsoKDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OJF2QGRvVUTOn2mC2314+cjy8Q1WWeMEzUBplCbv3YJ9bbYSmB+rwbLTmWtigiPDM
	 dvmmTHMSJWm6czkgMJMG5qZKpahZMcxyTjuddJhFF3e1ssrRGiS3nPToOaYJOyVOQ9
	 5IJPe8H/MUEP+chfnrztH5sj6TNj12xAbbXyYc0nExjbMwHNbiUy6HeZ6ELERszfpX
	 iJ8eM7NTWLDLejph535bj7ZRMUpmw8NwbRAC7q8l3y9HI6IyBl8EQ1MQR5BP1aPIvb
	 OgsoU9Cf1KBPrV97LQt1NAefeRHHyhvc5c47F9nGjNMcFBnm5KyqP/A1PVD63JqmXP
	 kyVg3Ak3V5Kgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DF135197A;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:48 +0000
Subject: [PATCH 05/25] libceph: read from the primary of a tier, a pool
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-5-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=2219;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=C3wkUNGxd/hSjisO8Ye043pSVhfwDUrELuQ1/C1KBuI=;
 b=w8WSVEgsOowNlfaJVWDLQr9Lp2pnqr+Xc0JpNCYeLOBiI03BD6JcAHGNT36xZnWDqDPObwUBG
 ESvu2yz4GNsD1eVrPKbL+h43i7Z73TF5cbt8poc1CWT1xbW4xnIzjvL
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
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 5db6ecf1cdae..46e5ad810a85 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1596,6 +1596,12 @@ static int pick_closest_replica(struct ceph_osd_client *osdc,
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
@@ -1655,6 +1661,11 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		}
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


