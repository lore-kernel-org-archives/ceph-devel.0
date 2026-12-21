Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871083;
	b=NM1dvjD94FtfDklFGJpmWqfpUY9L9QHPH6O6eBsi/1cvwhtTNkbYRUvKP8owgq8FAQsk
	 zevvnVD/KbX7JmELElBVc328X0RZhqYK7NaU8TvXNC+/a1PGqbjzTChOWoOeogwZZfj7q
	 bUedAyKAn+HAOiMIBTfSoEv0AQJKLLGJHRFB4ZUKKdizGLGuj5dXLnLoLR5CqyGOPrY8w
	 PYHmgaHWsYsOj+D+bMs7HrNX0Gf7CFikqX4BBXlWLB8LZE3fJYVN8jrYOreakZP8FZAhm
	 QtcxbBn4jgefmna+i77ADcDvYnaTbYD78P8At1hGc5PoeHKtQBehBQ1AVkjIa0f4Jpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871083;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SEv+akXMLkhV7Lel1CTaGFllBsWxeFC5E7A8qpFsIgk=;
	b=RHn1HeJN/egc6oh8E+TXWpH6DSiV3c/zDKoHpCVbeo+CMlPp6V5NcM6U99peAShQbQGZ
	 4YHT/KMs/XNIe1e4N1bhy8YhFiubn8X7F/oi8B2nAswv2cAsj2afIB0KXmEkORsjD76cY
	 CvWul+juB0joSSOMjHhujtn4yKedC55IYBqkgV7OqfSbfODY5f+oC8UKo+AMB0zSe1Su6
	 UqSptX/D9dJH8ocgnr8Thei4LtQo57WZQgz2TzjnFNdQ/8EwXpynVPaVRjPma0REISBjJ
	 wV9gZO/UegVMGgDckSo1gWGcsonRvm+KvQaSAtZFEIDFH9g2lRXWRac3pvFSLS9yXhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsQBrRa+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D41606A6AA;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsQBrRa+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871083;
	b=Ah1uzzWtwEcXk+mKR5FXgLzsgBznB13afGArbyX18A5vM+kAk7x+Noz12WV+cNr5iICE
	 wb9+u2/Z4JWlxESWqGLfVvoug1DedobPOn8fufD3ge8+2qSzUFO52j8emE0dPmJdKo47S
	 8ZgyRIvZIP+6B9SP7Zh/li6KVpVD04ODbGRPx2FsXT/klMDcPNMvYBTWEckyBHx1ot+IJ
	 8WmAi/XL+4GnrhdCpkc6+lJ/GVx4cVo+Uph2CchqOTGoJgYfVPPTY2pkfdkRwirFmxIyU
	 F71/Po/AVPg31w3UZ1SuxmubyA62pj16nKZtXcBH8vUinBMdnZ8ayCxF3sm/cjkObhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SEv+akXMLkhV7Lel1CTaGFllBsWxeFC5E7A8qpFsIgk=;
	b=NwfpxLbCbDnG+LpnJ3RFitqwiGdCU7etWL8D/FgdqGYUwrKhvhCJdJWw0H6v2MyH7M/7
	 3OxmX/6/hobWUVI+m3zvYamflknoZe62+UzIpzkr2Qj7ciSJRYj9xuETDT8I7A6RUJRne
	 7UYK9MyUC/14obuWFLHKJOyxfTLPaForwQ1ZsWp85mSL4z16nkbMNidPyo0ZtaSUzb2J6
	 TwnzgDvgNyapFzB63wtVitgSJnF5NJYXFOBN+TKEXb3Q6NAN+uRnXchIMGIf/Na9/Hcnr
	 ptl2yJlzyl7/b4u8lwQxDz8UsUpNjROInozT0bqaQUIzlYcTTnIK7H+3pz0pQ6tKQEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8CB21F000DA;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871083;
	bh=SEv+akXMLkhV7Lel1CTaGFllBsWxeFC5E7A8qpFsIgk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hsQBrRa+H5d2/qQpXh0JWrmDwueyyPqjlVs9nm9s5o/R0HhmpuK2+NBtpi2Czb1iY
	 h+MZmIj7Xcuc/t+gkqOd0qf2k7N4Y2dz1XV4kuRom/QxaIbMGoM326okeozSvgUIV/
	 6gEKRPAhKzpFSpjraGwB+8htrdHlrSSzE0GyvYuQPf2PRttzCLnmIYG5yOaL9MoUhd
	 wcjC6RZiEesYGwC1dIWP6lQ52sP9iBC5U+5ljPaWm6pxxtGkdU4hujSEztraryOhUA
	 u4DDmlW2RrBGgtYb+gRlPeb6vYyCzY3skyW1dP8cvvU9MKyBaY820nY/x3VltFAr/D
	 jimf/Xw595liA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40E1A56357;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:03 +0000
Subject: [PATCH v2 05/30] libceph: read from the primary of a tier, a pool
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-5-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=2281;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=19WgeLFodBm690JXcx6iAgz7zpswYadXTO8Cds8UNAU=;
 b=XLLFNNMQJtY3QoYHg4dmzKmUdQG02dBhiUWyzJmYGnZVFrbfNY/qidKe2SdTykkPhBrUC09nh
 xzzMEgLrbM1A1Jcw/KJYOWXvXfVmv0H4pzS7p5JXZEEVmroO3mT+93W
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
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index a5f003a2dfa2..234bde5c667e 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1609,6 +1609,12 @@ static int pick_closest_replica(struct ceph_osd_client *osdc,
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
@@ -1685,6 +1691,11 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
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


