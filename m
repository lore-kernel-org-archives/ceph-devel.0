Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827601;
	b=K4OzeMvltQvTFuNmNXccBjXKOFDQ7ytiltkS6ZN9+LxoaRy6ZHPzs2XmRfRMImDP1Btk
	 Uu+JIItFD9SFyR5JMv9iE2AsdGQOnQD/DgsvjDiw2LlYpVe0xkE+DeHhHnZKM+JuYMSjv
	 9bF6Ln7Eo+t+2eLIEuK0/Jaz3PN5QbqUaet66CdgbRf1EQB6Jme4E7Omq3G4W9VO68kWm
	 7OJpWFpnyEQug7yqS1c1IxS8fzcDyNooHCsFNhTzJVeITYRKbfF2mPSsHk/e25Vgscwxt
	 XrVL0Fjuqoy818HF2zIabYCbuPYTtjQMAtrqfdTN2swS/M63jnGIsEBvOktIpj1nLTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BquLefYS8RW4o8MqISQ7pzGVanvYiDShlp/KS0aHR60=;
	b=Jki2V7S2Roh1o50P+TD+W3wKnqCn4sD+NWgolQmRJyugdF/8gQDPyN/TYsXob+mF4FFE
	 oNbum8wmhnaMpG94Gp+wCmqIz+Dz58LCEkssIMwHXf/LBhAl+n3gNPKYbCO6RQvTUqM1O
	 iFfl5+XqZO1OLHrLW8oUWDqIa5deVgYcztPO8jCGDEYuHGNCXEwZMfKHkARHhN0XAX0uD
	 9sV0UI8qWFMAIA7llG0ocIXxeouEAWeQHNXSqxIzI6jA4+2CknO7VLWQbx/heukn5DWe5
	 dSjge+lrHHHTgZefPP/zOVAzFNVY+Z0s2QRXw6V8teYF7/na5XLkPm4eUgV+f/kWZXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NktqeLxR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D19060A6F60;
	Fri,  1 Jan 2027 18:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NktqeLxR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827601;
	b=gL583wEeIZBft0ZZR2QGxhxlbYynEGhnE8iTCfsxEx3PAfAasKIp6vro/xv0CPcgW6X+
	 PgAs+KT0BHeRgQEY1PVCLddXVBXaOwDcV7SOf+bfo6cinDYsuP3MUP+utsZsWM7azVHrt
	 pMvSMjVBN9idrxMYAm7yxM2/mJv0/bu0sL4VH1sCMd2R99w4hmWmZxJUSxSVTAtAOyKDp
	 WYfRzSKAiLpTmVbhMhB9cnBAzby/cWv5AdtzP+Q0Pebtrkn90gW2hjZVzOa35hyfE496i
	 uVaKbUOagAvrr7rm4JEmShquCNq0OCsLpR4pM363AtrePoDmaVzSRJ3f+ODqp8KEj9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BquLefYS8RW4o8MqISQ7pzGVanvYiDShlp/KS0aHR60=;
	b=VhPMnmQITz1W56MRNCCDgar1JG60cCzoHBcsjrhs4ENFpdcBk6z7MsmpArKlyrZ+RMO8
	 dcFlCjQRyNhTW/9kNMSq4k8gT2sFUvsKtzojdD0uTB7CqUqoBTGaswthQcZSD9S5bhYw7
	 +MCmG17PxYAGQp8NnLkGkctOoZeyFaRM3AB62KfB1XPnqoHBeLLHngge5AqnEMACDBl5P
	 qSzlHz4WneAJ0Wojv3dl+wSdJ+z3NkhMwAHo2xjc9PFnTtJ5sD4jiJ4pHJ3zCN4XzO8Xo
	 bCRGrd/uG9911M5xYk9GwJxAmSIdccYs6UYA/XLUATaIKwqRBE0eYN21qGWb4UCuSLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E3B81F000E1;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827601;
	bh=BquLefYS8RW4o8MqISQ7pzGVanvYiDShlp/KS0aHR60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NktqeLxRXr59NAuN5n3Doq3KHYzDAD0rN6K0Iz1CejoOHSaKbmMtyl/KVfpUqo6et
	 rX9TdrdyOgOlMVY8zbdrmkGsmXOMH1oJnfyO+nnjNTVe41qqCwTM90lIV02dBO5D76
	 1zzwt6z2uLg2sUa4OthMZlwpV6WbwaliZ/51D8O3829SalNFAuoJ2eUBvViUQxDjts
	 Ri/kLe7WP5LZtaZagpJYFEY7CkZGoAMpkYPBPJxen9bSE+VKcbMLNPURG8CzCpUBhk
	 PDky20KsmPX8a3Sa9SJ06oo17mtskFtYdwvEKgWP1bAeeoDfIcIE/SPNcNJihsE1p9
	 ty+u0lgxQ7IGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6A5155165;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:51 +0000
Subject: [PATCH v4 24/30] libceph: stop attempting EC split reads against
 pre-V2 OSDs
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-24-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=4081;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=O70Oqy5p0HETSqWtq7VsZscLmQNo2nROhw9+Cwpak/4=;
 b=XNNLesoYynvyBKmRH6emUHDiNdibzb/ocMyLWrw0xDvXcG61UOgLYfO53z8u99qi4t5FqwWJC
 swx66mCWfQqB3O2mJqWrwZ+DGZMIJtxG+Y2HXfaXPYKWjuQLibUlU6g
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD from before GET_INTERNAL_VERSIONS_V2 fails a split read's version
op with -EOPNOTSUPP, and the read then falls back to the primary.
Without a latch every later split read re-attempts V2 and pays that
extra round trip, which matters when read_from_replica=balance is set
cluster-wide and the client is upgraded ahead of the OSDs.

Latch ec_split_v2_unsupported globally on the first -EOPNOTSUPP and send
later split reads straight to the primary.  The latch is deliberately
not cleared on new osdmap epochs: it lasts as long as the client
instance, so a new mount, or an rbd map once every image that shared the
client is unmapped, re-probes after a cluster upgrade, which is far
simpler than per-epoch re-probing and good enough.  Single-chunk direct
reads (no version op) are unaffected.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  1 +
 net/ceph/osd_client.c           | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 39ff413a1c08..a4d7b24449aa 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -448,6 +448,7 @@ struct ceph_osd_client {
 	struct rb_root         linger_map_checks;
 	struct rb_root         migration_wms; /* PG -> migration watermark */
 	bool                   asks_source; /* a request may have ->ask_pool */
+	bool                   ec_split_v2_unsupported; /* an OSD lacks V2 */
 	atomic_t               num_requests;
 	atomic_t               num_homeless;
 	int                    abort_err;
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index ab2f911c26cb..add9663f841f 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3822,7 +3822,7 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 	bool sparse = sp->subs[0].req->r_ops[0].op == CEPH_OSD_OP_SPARSE_READ;
 	struct ec_split_map map = {};
 	int i, ok = 0, enoent = 0, abort_err;
-	bool done, absent, resend;
+	bool done, absent, resend, opnotsupp = false;
 
 	for (i = 0; i < sp->num_subs; i++) {
 		struct ceph_osd_request *sreq = sp->subs[i].req;
@@ -3831,6 +3831,8 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 		     __func__, req, i, sp->subs[i].shard, sreq->r_result,
 		     sreq->r_ops[0].rval, sreq->r_ops[1].rval,
 		     sreq->r_ops[0].outdata_len);
+		if (sreq->r_ops[1].rval == -EOPNOTSUPP)
+			opnotsupp = true;
 		if (sreq->r_result >= 0 && !sreq->r_ops[0].rval &&
 		    !sreq->r_ops[1].rval)
 			ok++;
@@ -3838,6 +3840,18 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 			enoent++;
 	}
 
+	/*
+	 * An OSD from before GET_INTERNAL_VERSIONS_V2.  Latch it for this
+	 * client instance and send later split reads to the primary.  The
+	 * latch is not cleared: after a cluster upgrade, a new instance (a
+	 * new mount, or an rbd map once every image that shared the client
+	 * is unmapped) probes again.
+	 */
+	if (opnotsupp && !READ_ONCE(osdc->ec_split_v2_unsupported)) {
+		WRITE_ONCE(osdc->ec_split_v2_unsupported, true);
+		pr_notice("OSDs don't support get-internal-versions-v2, EC split reads go to the primary for the lifetime of this client instance\n");
+	}
+
 	done = ok == sp->num_subs && ec_split_versions_match(sp);
 	/* extents that can't be merged send the read to the primary too */
 	if (done && sparse && ec_split_merge_extents(sp, &map))
@@ -4077,6 +4091,9 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
 	if (plan->first == last)
 		return false;	/* a direct read of one chunk */
 
+	if (READ_ONCE(osdc->ec_split_v2_unsupported))
+		return false;	/* an OSD lacks GET_INTERNAL_VERSIONS_V2 */
+
 	plan->count = min_t(u64, plan->k, last - plan->first + 1);
 	zone = ec_read_zone(osdc, t, pi, &t->acting);
 	for (i = 0; i < plan->count; i++) {

-- 
Git-155)


