Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871091;
	b=BPfoYSse7MZ/oS/bRxGdGcVbMqBWYsY7S0jTrKVmuE7B9PJPMFSQ1alaZvFpz2k2pWDl
	 iQCCv0paBo2THdUtxF/FIS6237y6vmc0K65Uny6FFzi2JXSpy7DFQ0YbzVYnU9aimZQnb
	 ezi8M+wr2Qn2bFI7FYSk0LWvhQ19sKS8ztv0gUoVBdjUq6qc9OhVK9YpkSfFF/HI0OSAn
	 YcdDR9i8MqaTcvOjVLby+hvpDgyG27b6Y3HJHovStFsCwiCPw7XSNNmzMcb7L2bKKw1wg
	 HRbiDW2Bz8E+ye6HrSboXawdZSCVH1SGueh21UJNpqBm05QtK5d6kMKCZ8tEnvdhsAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871091;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GQ8XLKgwfI1X/DsO1/Se4TcdMHM8mK7l+jZNeDOnLIU=;
	b=nsEvR3u6bZWGYXMGiXCfYztfhkoUe41ckOVZMkV6439AcK1Ag+Mnr/MX6ejh3GGqDIbf
	 NIzdFNCQFrMxFeOHDXXJ7j3HFFNzIWlrKmdth6ljGx7j0+oG92XPwGKBJgaWANMe/MpXG
	 RYeU5qhTLZ25C4grD84Tyl4NsdZTVUeOfL6qwzAUfuuGPCoOzBE1KYBKtQedZgOoUJj8A
	 5wWpCrR0IEZWhkkTlQ3FO6qneUMMCQJMwpXhZ69didqEWbBQ4S0nBMsngyPvt2tD5V9a3
	 tI36lmH7DIGOHrm+mN+dpnDhbxaj/yTClt0ltgyyLioOPCWjYY0j2Z5qU9y0WwrkmvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HyA/P4rI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD2A60A6F5B;
	Mon, 21 Dec 2026 16:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyA/P4rI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871091;
	b=0IW4SRZzB2Iv4yjVec1vdOeHXwq4dyc6MXX2g7VK89k+GVMp+HV/0cyT43/XugIB2d14
	 aGkydq/4YGP5fFF4+fw4wS3vXF6NIXOonYcQJQ3IvFC05HeBWigBwmdyfoCXg97kg6oH8
	 ZRdrKp1Pz75DreqvXCqbUvpI7Aj36s4lXqrtK+UTYF0EAkWDuIMv65AU3pBBf5wTmjKoE
	 HADzVSM3hspOBd6dFXF5CAvaa8i8Q5WZFZVnmuKesG4E8cYgTxOg9BfXfSKdXWqfVeWFT
	 DEr3MAIi6FrsbjXRzxO88Q4UlyTE+PW4lLqBNdKwKuQ/OWiCttSSWoZqrYRTeWtOfQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871091;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GQ8XLKgwfI1X/DsO1/Se4TcdMHM8mK7l+jZNeDOnLIU=;
	b=I/RUWl6YqzETawG83OGG3c5XJBUVIo4bAS6BbDxOuoSsqmKOwL5K+yv9Kb4U1QDuk03s
	 VLpfhYS7G56nFRMzheubgzzMJCGR2zvbaUcUN4N/YHvtnFJLqxtjrzx1hSIpOsMCee9ji
	 mMiFtD2HjQ9+c8YXacBYG/6ds4GBs9rRgREIxvtu0/a0+LLiQ+jOEfTc2F8QOYkpNLTIG
	 3MqIBgynIc2MzctoPNrT7k00CRQMYWYPGWMWAH2ofrUyQzYYrZ6qyy6ZY5EdczpYkItVd
	 JfMdRDFsGgurArLpyY+garsBcfEOTCOvcnfCVTyVXDye459gQt5JwAoa5pdXu8WgxcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1032E1F00AEF;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871090;
	bh=GQ8XLKgwfI1X/DsO1/Se4TcdMHM8mK7l+jZNeDOnLIU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HyA/P4rIWePbCwpZS6AOpxnW9jknThTs7vKQ9DbcQXrQ5gyQJUMDPhblI6qlmqxUo
	 uAQ5h5P4est/7pocZXdNC+COgPwBiYah8dDuNfb+G4m56OOGDPtq5AnQPO37pe2Xg7
	 jS0FpB8QfhcXUTTyd2pCf8mzmUsN9oOyaz1ljLWZlEj4WWNsKUmT/alHoQqbVDkHH7
	 Rk8tp5RPxqMbPZGCFDG9nXHesPivMI7yYCFmLmjrR1K4Ik72hAx1RBODBrbvCFCNY8
	 Q4XthN4hL23f0YNA8lJ8NMzaJQgMD1qe+u1J+lbVbSEBHt2xRREA4ZFXjlAz7vyJJ1
	 AE8mYbn2fNFfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75FA356399;
	Mon, 21 Dec 2026 16:38:05 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:22 +0000
Subject: [PATCH v2 24/30] libceph: stop attempting EC split reads against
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-24-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=4000;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=42XJtKGwhiihCgq7+VsZYzZmHwwI4LhY4A2aonQb+zs=;
 b=sVx9w2EIfC75pzAWSrp/R+NLxRYMKpOZb9v71rYLJxEDbJEwinpDmeolsfu4qLoAuOEZosmqf
 +lTVhG+cvouCHo3EyqYZKeY9hZy8ItfUeNY9syjmmDlv8Waz9LdzT6g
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

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  1 +
 net/ceph/osd_client.c           | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 26df7cdf0c32..39340c41e401 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -443,6 +443,7 @@ struct ceph_osd_client {
 	struct rb_root         map_checks;
 	struct rb_root         linger_map_checks;
 	struct rb_root         migration_wms; /* PG -> migration watermark */
+	bool                   ec_split_v2_unsupported; /* an OSD lacks V2 */
 	atomic_t               num_requests;
 	atomic_t               num_homeless;
 	int                    abort_err;
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index a4b9521633dd..eca6cc76968e 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3700,7 +3700,7 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 	bool sparse = sp->subs[0].req->r_ops[0].op == CEPH_OSD_OP_SPARSE_READ;
 	struct ec_split_map map = {};
 	int i, ok = 0, enoent = 0, abort_err;
-	bool done, absent, resend;
+	bool done, absent, resend, opnotsupp = false;
 
 	for (i = 0; i < sp->num_subs; i++) {
 		struct ceph_osd_request *sreq = sp->subs[i].req;
@@ -3709,6 +3709,8 @@ static void ec_split_finish(struct ceph_ec_split *sp)
 		     __func__, req, i, sp->subs[i].shard, sreq->r_result,
 		     sreq->r_ops[0].rval, sreq->r_ops[1].rval,
 		     sreq->r_ops[0].outdata_len);
+		if (sreq->r_ops[1].rval == -EOPNOTSUPP)
+			opnotsupp = true;
 		if (sreq->r_result >= 0 && !sreq->r_ops[0].rval &&
 		    !sreq->r_ops[1].rval)
 			ok++;
@@ -3716,6 +3718,18 @@ static void ec_split_finish(struct ceph_ec_split *sp)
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
@@ -3954,6 +3968,9 @@ static bool plan_ec_split_read(struct ceph_osd_request *req,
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


