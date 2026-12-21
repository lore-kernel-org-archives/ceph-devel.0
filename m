Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871093;
	b=swxWOylgzSAEIk1tkiambEdIY+3Wp+gDp9nk716KU8BgEInsIXDsVrznV8fKaqj2oGp1
	 xc3LUwmeqTUm5N0UtrImtoiuTSnblpHCd28HEX2YAlHaBTPwhFGiWR7MQ2zU473LB4rMl
	 S9yzd9DI6iyGH0zatEfybVILrF3NICEDdrDi/9w7yW8PdS06pK7/QuKddz+KCuYpcEpWz
	 aw5wQeefHukaj5cje2PMexYSK9SRUb0kAAt/+W9EMrXDqot4aLazg6IB6XFhvbjmuAZel
	 mJQOry51jNEZEpnrA8qAQJlxw2iL9rJE0IJ9o1s9AJ0SJRuMyZXdG9RgR6aO7hKRw9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qrniX8Qztr0cVGTgR1C+iSzZ+PpkAuTIhxAkyOG7gfs=;
	b=pHpAo9OE4L1H3dvRCy7xADZKDJri8nRNt43cSOIRW5oJtcwa5rsN8Pi6ykeasoQ9iQnq
	 dDXz3l8gs+0Uz9seQS0g0qJyumFLO7QAJK74U04yU/24NStlqw/bobUS44x9fOjJTT9zV
	 4OyU3SUFsttGq5S//lFoTFUw5u1rJ8QJEzrtUCT9chUATb8z6rqp+7hRa1ZbLMAjnpxTA
	 Qc4BWHNys2ZdOm/oyBSuGSOIYPzORXCXBybQdloyfEKqcIkGiDRb21FdIgrUtn/q8nBVD
	 3IY/7/N9Z7XKWR+U2pi79pKL9SMYXF1x+l/242UpaiXB1VhlAFblHb5hRh95TDMmnOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAAqDnkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CBB606AA9D;
	Mon, 21 Dec 2026 16:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAAqDnkG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871093;
	b=r8Lvmpq+fav1T/n1qHIbtldvjGOXIfLjfL4wk0/2inDueDde4KNBegUN+itSeypMU5QU
	 bHk+t79SVRJ6rIXjAB8ubVPhaZFz4WxnzRPuUBbWhnVmiLmwUcJvOjlLrBbaVvgGtjSg2
	 zI8e2tKPkN/KyKGb0gaFs7HIYq/nGbZvmTnxXF9EKH9x4+QONj/AcFgvAs5FUCgFyVUiY
	 hjPI0Ri9l1x4QT+YQ/xidQN+WRoC2FHyHnQdp2RTjs/TS8yfLbSxO3zpgQFcuCHlbNQXm
	 py5N/ztARL8FNJeogRmnhitDxoamvMmy+WzqDH+hMaD9eSeOOdGCs/G1TCVkNYfHimw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qrniX8Qztr0cVGTgR1C+iSzZ+PpkAuTIhxAkyOG7gfs=;
	b=0INgM56WiIsvIXZqU3OEcjlXHrzd3jwOI/sXBwJy1Z5W+dlrXsoK6/76JFm6Nz8xqZ7i
	 KnHBOObhffigpvvsJ2vCeU/PzwaLRjmL5Wp4vcSnR7N09HLKII6Wz2zt2igVoeePxYDM+
	 tIWQDwJkLs79XhMKVLjGwJGViFNjWznXRP54K/XGzH6ZLEdfU1TsQndN30MmLmOqXdl62
	 fEXaJpT8jIZzanEWPf7oq2vGBy8TIJdW0hJKOVQMkATWMEL8FDaIRXsTwY5ul2NIp652s
	 1aGts4lfKeAhkMN7r5U1qORmhkv6EWP1Vg1VDwcY+JcqFgFqV6IGDuY5X6UBLjDohQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20AA21F000DB;
	Mon, 21 Dec 2026 16:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871093;
	bh=qrniX8Qztr0cVGTgR1C+iSzZ+PpkAuTIhxAkyOG7gfs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BAAqDnkGYbDzjWpntZP8ZNGMBOh6gOP/w3j+DHpIWZK6De4hdGgWAbF0iGvy09T3/
	 P6OMF3xV3stFoU9FoLEOPgCEHftgmMauhqiuqPai6M1RswqbHlI2giUphlZIS0rhbb
	 L7GPj63x5psjfhr0vSpQ1Q3V0xXKmiq20UkNTA/560B0dlAhJ05X35eIgK41uv2vvm
	 9SmZeagg796Fof2eDb7gfm6NBHeML6jeQdf17cuCxyLqz2facBeohPAzs5CEDyA8+u
	 8Wp2c74UF2Jrg0SOnMz0WJz8pzsDuf37A6kbA+8jGKQi6/z32z9dF6CA1s/d/aGIy4
	 bsDDzesR3fyvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A54225637E;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:14 +0000
Subject: [PATCH v2 16/30] libceph: add GET_INTERNAL_VERSIONS_V2 op and EC
 direct read flags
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-16-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=1708;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=k3JbPPLknH5/Po65zQ9FLIkZcIxW7gbqKKU1RTnrpSw=;
 b=o7dlMV7+zNKMA6ZEMpZt+HUXeaC/ox2spjtWWwf06+Gl2BWqR9Dv1BkpNLZ+8WQfTM/NVXJ7l
 cCHIKS82RmkBk8BU2dVaCHyaG7qukkaPws6hL5KtMIudI1f866Z3WWf
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Mirror ceph.git: GET_INTERNAL_VERSIONS_V2 returns the versions an
object's shard has, so that a read split across the shards of an
erasure coded pool can check that all of its parts are from the same
write.  CEPH_OSD_FLAG_EC_DIRECT_READ marks a read sent to a shard
directly, rather than to the primary; FAIL_ON_EAGAIN and FORCE_OSD are
set on the sub-reads of such a split read.

Written with the help of Claude Code, an AI coding assistant.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/rados.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/ceph/rados.h b/include/linux/ceph/rados.h
index 5b5c33845301..31006b1ac54a 100644
--- a/include/linux/ceph/rados.h
+++ b/include/linux/ceph/rados.h
@@ -226,6 +226,9 @@ extern const char *ceph_osd_state_name(int s);
 									    \
 	f(LIST_SNAPS,	__CEPH_OSD_OP(RD, DATA, 10),	"list-snaps")	    \
 									    \
+	f(GET_INTERNAL_VERSIONS_V2, __CEPH_OSD_OP(RD, DATA, 34),	    \
+	  "get-internal-versions-v2")					    \
+									    \
 	/* sync */							    \
 	f(SYNC_READ,	__CEPH_OSD_OP(RD, DATA, 11),	"sync_read")	    \
 									    \
@@ -413,6 +416,9 @@ enum {
 	CEPH_OSD_FLAG_KNOWN_REDIR = 0x400000,  /* redirect bit is authoritative */
 	CEPH_OSD_FLAG_FULL_TRY =    0x800000,  /* try op despite full flag */
 	CEPH_OSD_FLAG_FULL_FORCE = 0x1000000,  /* force op despite full flag */
+	CEPH_OSD_FLAG_EC_DIRECT_READ = 0x10000000, /* EC read of one shard */
+	CEPH_OSD_FLAG_FAIL_ON_EAGAIN = 0x20000000, /* fail op on -EAGAIN */
+	CEPH_OSD_FLAG_FORCE_OSD = 0x40000000,  /* target OSD is forced */
 };
 
 enum {

-- 
Git-155)


