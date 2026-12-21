Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871081;
	b=JK8+DP5uMAUD66Hy6I0lolFnIDUMOT2hms6g2b38sX497tErkdPjc9kRVEC0p3RLZQ+g
	 An8RLbuuuxCQFnMlg1e5kbyZESQx0WgYhTIYc7P9Ymb1xPrdcwPmCDZc2+Zau86P87END
	 /GpXt/Ht4jWhGybyeMDK/+zbDgw9YKuX+59Jx73C7fqhwWcjLJm7LRM2LqfNIu086AyOu
	 msMY/3ZduFcIMbfAb66fwCI7wgFOR4vROlr3jqy7BOZ5xiNK1O5XV2THmuBCNRM91yg0/
	 q2DFssodkVjruN0l3tJ5bY+cbChCFaU8odvdyyh66y5JxKcEZaUM/9jWjmbhSMxTeww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871081;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ya4r4y3JvYfH/m6IICZ9j3Iief6V8HQ5ODuvCooYMhM=;
	b=TN7bxbYPURuL/CYfjb6sexziY+PHGS6t68TTesxPrVkRA8WShHguCNgkMa5Er7swSFFH
	 ilciIQM5EOylUM6fi4dJzUF/xRRMtfibKDtNXR7SQomhuDlgrX0sq6SLzky0JIx6y6hTk
	 jIPQeClBwjfak6MnKO9+fU2Dz2GMc+LlZGE2oOe5+TsoqtcROz8bTVeeESAHon6o6hDS/
	 +quL6WamYfrhFRfX8HjSoQDDSd/2mO3QZXCVS4W90w+AoZLIyALUV1cN6wXIQuR3lIYmT
	 sLmxRA/4D7/bD4wfnIrNlu3OuThA2z5gSPaNLFszYffWxFZlI+kzAzPlKee43ct/12w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWoVLVJZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857BF606A31A;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWoVLVJZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871081;
	b=BxFJQMeigP5DHmrYLuMlVQ1pMCtmzAkzHDwTv7grw9cFCN4OVPhPUkhXYPm9jEkamC3z
	 aTpNaxr0HYOhE1Kh1yN5r5HEjWYmOFQQm9xXGG2YFYZ783Utbvs1Hc0GaCMyvcPLQjZXz
	 YqXB3VTxq+fLx4hIwztaYRu0LXQNDefM5BrEwP4K2BwyAb6wvj06MOykTFkvufk+F/sXU
	 aJKXO8zyKKHy5sA4vKeCt/NM4JMuBG/dlMdBVM62/yiMcOmaMQhhCHuLEIog7Bw48Xc99
	 4yS9bjLhcPpzvhJJjYlzKkXc7fvAZZy5+G5265QNeBoaUINkQiGLHO1STCrXU43J3YQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871081;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ya4r4y3JvYfH/m6IICZ9j3Iief6V8HQ5ODuvCooYMhM=;
	b=hlt41apADtOzYdSl55udoWwza/AaOiXM2l7ka212SBXn5cl6NXwZBLEnKdPqdHc5y+tn
	 6hz2yxVVZ4jxxL7ARQSXHsBNBGY1fDsKJ4qr1KzGsf4XHUvV/tHy2e1fHYlw8TOhrsVai
	 MtW1wghJyEACF2x9MHfrGUlqmHwLyZWOXqynAf0mSB+RjKjfSPGrvCRHmS9WuS9pK5b86
	 31UTXsHLcg5h0U+c0gXIbRx4AuXfTh4iw/iYQghD0EKd21vH4AVQS8XGV+pkSjB4KFpno
	 NX8dr+sC9nFZzuhdNAnNzM2LCmnXqEQ7lmfnP0GN9TjKJaspVTIi+rxDknRFRtoE6WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C66341F000DA;
	Mon, 21 Dec 2026 16:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871081;
	bh=Ya4r4y3JvYfH/m6IICZ9j3Iief6V8HQ5ODuvCooYMhM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oWoVLVJZrGVCQyoKIBAGq/QPHailsCBOuQHhqkR5nnW4ePBfDyQUgd7iNllmiHnM1
	 tS6nXH45Ik9Mn/OUBQIcAeE7RaTjRZAxK/ZcmPmaSLsBK9XWoXxirkeaQrb0yn2Vii
	 VIlv4sFcMERFLCEKORl28dsF9f/+sRURGNejyb3UBRcrIPom+8uPvw1x9b7erYU3Dp
	 ijV+eXcr1cKIb0gezJD1ZleoJMl+UpoyYkiciv+Hfwdmo/TSV8wws+OJG+4O6boccT
	 HFNRErIKyAxeulVRXDH1+yIZQqHf61ZSK4WI4WhgPG+uwAF7Y53cRUsiez2wIEPJZ+
	 LAtscs1EioBzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 532F25633E;
	Mon, 21 Dec 2026 16:38:00 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:34:59 +0000
Subject: [PATCH v2 01/30] libceph: check for a new interval for a read sent
 to a replica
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-1-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=1430;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=bHkXlM79D5eyT341GFZHwpLpW/311IUuL/g+a8xHfmI=;
 b=0LQWBWZn+xOeBjasDmZo3exSATYpaj+/4IrYp6LvTpO6d0s8oqMk3gG6Lxp1pnRzSbl4sGNUx
 E6ssAIFjdUKD2iB4Dch0Uda/028SLUjKef73HCsuzXkDK9Uq7qRaUhc
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD drops a read that it got as a replica in an earlier interval, and
the client has to send it again.  calc_target() looked for a new
interval only for linger requests; any other request was resent when its
acting set changed.  A read in flight to a replica when, say, the pool's
min_size changed under the same acting set was never resent, and waited
for a reply that would not come.

Check for a new interval for every request that was sent to a replica.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 3de4da9f2aef..e52b5966179b 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1678,7 +1678,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	if (any_change &&
+	/* an OSD drops a read that it got as a replica in an earlier interval */
+	if ((any_change || t->used_replica) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,

-- 
Git-155)


