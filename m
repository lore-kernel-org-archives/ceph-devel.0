Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823668;
	b=rBkmduePV7iLadsKD/QIc8BgM+N1xnjZliPPlaEfQQgBNC81mD7HaDQqZPIcbslVUKiv
	 O4U6BvJALZy9VSCwSgLzXfyf54anlLFuEH2i6fxtVxdOJqDll44uJf9HSJksJS6PRqJb9
	 t+Bgh91F7J+RViuHqlTrGy5qi27dqV+jEQnA8yS5VbUkdEtg8vs30or0z/z8kJOQvIKTE
	 BroLqbTxmq49ncmjHXgiVdaI0EPgZ4EDepKjy8xIqsJTno5B43Y8hqYZJaTnLARILbe9d
	 ChmssnUEw+SNfZzJvjqMnRTA8eWRSbGiHutgRn8muDwZbzz0Jw/OTweKWfaf5pVB+9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UBdpQnvy+3Ekom85vSqkEW8zDfKVx5n730cAAByN2ZQ=;
	b=EoJtAjU/KGMo2f1+ItImEhkshpH1Nop8qNDNdtcVCra3QMvSLen/3i/FH5CZ6U4smYpf
	 QB7W6ik8ZZpG6qvLmPtyrBgIGAw1A9IDIGo7eFFF7hsPmHjv+2Q7bep+UMfHwkpdbtYd4
	 BAFaOhF+FfAls9+n5o4d59HfFU8u5u2ddxUCS3LbP+aL/e0G55f99SSak9zO4uzTdb1VI
	 HdSjAZQ7BY6WDGKEdVtuBJiqYYOC69OpreLQQO5Gk27lNWyEoZHqc3+S8DdyZpsS/FFdx
	 z35sIM+SRbgg8v4VHFLHRkKSGy3FPAk/u/nEmQ7mWqn2Su880cpXraJkcSPI1HGhXIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcONIfRX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D39F60A5BCE;
	Wed,  9 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcONIfRX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823668;
	b=ShO+BEpncC4I7iKl6WutiCqcO8CICrJFk1Jm/lX/+haYlGiOYQ/O6YucczUKf3OW+MPF
	 m9jAzMSJCELpeNzbQzrD2WcCZ5eUrJar1Y1qfsCILLr7KkWhO2j197C/jIO0uaWmMpl/R
	 s/O/yh+MoCqDO6WJe6fXTsRXXiK33L0ljClonE+jZvI2NWcFzivr9/ZaBndUIfdbNBNaH
	 9YxAtibP+9hy7tZZRIBzY+JmcR72MlD5MKkzL8AkpgpavQVNK1laigQBAjtyYy2rsLDGC
	 1q76qvhpcIvu2mrfD4nzjP8PbZoo+cG1y832foyqHXSMNfQ4HYt59+X6usYZiJ3RxPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UBdpQnvy+3Ekom85vSqkEW8zDfKVx5n730cAAByN2ZQ=;
	b=ceVOrJj5AUGZyubf64178mnKe0tIv5lRHd4Y4FsJoREHu9p8eNwmNtNKlSGxQw9Pmok3
	 acfD2ggPQa/JGB1SNDwFlwkic3PN0HH/G1NSIQgoNaQmy3dfseKekv5dLxFtYj3XWuRqK
	 VlN25q0pHpjk1QhQBuf1Y7ODL2s1JXDQplSvxEtz5xD2N3W0I6BonrSZq/vhbMed3E35e
	 XTmKTTSLoAvESylvnp/2g3Oll9v5u7YNH0KD3tPgbtV9RqjXJhWFdTkvwwp+Iuiu+5fpK
	 vSBMQvzhGHc7tkKSwayrCTo/jqz3rjsnLMT4AMS2yTVtClxh8kk+HH9Iw2R2M1Kvdvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4067D1F00A06;
	Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823668;
	bh=UBdpQnvy+3Ekom85vSqkEW8zDfKVx5n730cAAByN2ZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hcONIfRXHmd2yyhhhWGdxScLrNELb6udQZ2+8eyPNy6DYM9PZqOs/LEd9dj2t4SsV
	 Rp/mS2vu6E6SEH17SXFIM8kXZ/yxuQMNCKzSxvT7dMymHRZ8GXF1QQZW5wT6QjMVaM
	 whWur5g6rGoroKED+vtDOfrEfxSLT3HDEcTdowjUrrESats+fKYRxxXhAqdI6EK9aV
	 dziF476yyYqDl7zTQmsO9yhAE7QEsnLOg90NIJkx8p4FdPTLSRsnDrwHoYB/zmOvAQ
	 /O9gPtWVF4JskzZ3/BNyG6Ked4QTpbZ10mLvzWDlWcg9uNQlylPvj0HCkP88412FwH
	 f5eUXozkfksMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB562519BD;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:07 +0000
Subject: [PATCH 24/25] libceph: stop attempting EC split reads against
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-24-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823657; l=3917;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=OVbCv5vTDO+lufjtWYSqzXupQ7pfIOiqPwdv96qKSHM=;
 b=omexwtiNc8uj4O+78WOE1sYPVAIdoet/62DtrsHiYw4z/w7Ni8Jm+SGT7UC6Ih4YUUdZq2MAv
 AqVaCGu6vEyCqc3ktKvmsd2un79ZEJQKV7bXCAem91ZON2fG9jKkBor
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  1 +
 net/ceph/osd_client.c           | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 8029bfcc7c09..4d1fe36e5795 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -442,6 +442,7 @@ struct ceph_osd_client {
 	struct rb_root         map_checks;
 	struct rb_root         linger_map_checks;
 	struct rb_root         migration_wms; /* PG -> migration watermark */
+	bool                   ec_split_v2_unsupported; /* an OSD lacks V2 */
 	atomic_t               num_requests;
 	atomic_t               num_homeless;
 	int                    abort_err;
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 8d032710d359..fb8832b0ef61 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3627,7 +3627,7 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 	bool sparse = sp->subs[0].req->r_ops[0].op == CEPH_OSD_OP_SPARSE_READ;
 	struct ec_split_map map = {};
 	int i, ok = 0, enoent = 0, abort_err;
-	bool done, absent, resend;
+	bool done, absent, resend, opnotsupp = false;
 
 	for (i = 0; i < sp->num_subs; i++) {
 		struct ceph_osd_request *sreq = sp->subs[i].req;
@@ -3636,6 +3636,8 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 		     __func__, req, i, sp->subs[i].shard, sreq->r_result,
 		     sreq->r_ops[0].rval, sreq->r_ops[1].rval,
 		     sreq->r_ops[0].outdata_len);
+		if (sreq->r_ops[1].rval == -EOPNOTSUPP)
+			opnotsupp = true;
 		if (sreq->r_result >= 0 && !sreq->r_ops[0].rval &&
 		    !sreq->r_ops[1].rval)
 			ok++;
@@ -3643,6 +3645,18 @@ static void ec_split_finish(struct ceph_ec_split *sp)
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
 	/*
 	 * A sub-read that libceph aborted or timed out, not one that an OSD
 	 * failed: the read would have been aborted or timed out as well, so
@@ -3883,6 +3897,9 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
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


