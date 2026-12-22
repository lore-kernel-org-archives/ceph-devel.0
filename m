Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955788;
	b=a7R9RfCnLEozKwVURRv4mlBezwOL2wuKF9mFQQLqFq/B3U/yvCMxpAMrU/n3tOWn+f7i
	 aneYBHZrtYlNhFeN7SGqd1EpadKWWCvprsEImaGVfUY92scYD5esWtu88vSrJm12efgEj
	 N+g11rFZrhNGEGD8NVqv89tsipxASCZlK/YM1rXamQdHL+3isy8PRhO32ZKRMaNnO2rYm
	 /kEqqA+rPWSsOBMPAgY+TXv0ak6qd4RRIURHuNdxuil+fLTA2TBt1V4PDJgShOlaw24uN
	 vBTF5ywbexATnaViktiG2nxN8ZZmiDpcHCbXRmhyo5F5M6qTqcJ4CrzndLTVrLBxh6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955788;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cnj+MyfaVFGSv5FhrYUjTkx0drP5gmv3ByKYExMpfDg=;
	b=pvsvJJ7PScswu0H2R/cY+8xGj5zXBmRKhc3lXO2hvcjGGm4ljOosOPI7FaTbTkIbabkB
	 J43sTBHSNV4Vr54UKgUbKfl5lafQX9OwcCS834+Gxwpm6BdPC8LnjnlkI8aCb56YeEuXu
	 k+acW2JkwWJgsc3EKE2X6UbLaMaqBaxtt0DFJzyYl5jNq05MNKrvqhorSLtVxuHGJ14A1
	 iDxd196Fx/pyYdnANrtWqQB2juwiDYHQeCrnlihPa3QEfGKeexsyqXwLzmrC3kfSk0Gtc
	 yFxXbxV9sNmOlvQi2MBMnyFqj9bf5nRTXr6vCnNdATmKr8x2agoGG684GzBttOcV4mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLzfQKEb;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7B9606A31A;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLzfQKEb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955788;
	b=BUtet5XrlzHXRbvjsSqu/wKS8ysN83uhhjr/2SyzvkkYvjQq8fCqmi+zciN0lEArgxtn
	 HO/FYqFukPFOqa8LuJXuuYhtQnIZT4mLz3GcMxXp+A3qs4TVaExlj+FYzj6xfCXMR49aR
	 30E8l9o70HNXuW8mwi79+V8z7ILpy7cYPxtzUyH36LXmAboPx6BxC7AHd6+IqBaUicTTs
	 LfNALQveo6FEiC3rZ18hpfR+XBEc+eznORvb6KUZV9w+Zkm5todDmVYF4YBpRSlmDArxT
	 hdkezFZcyByNdDdjpU5UgWMPX7MnecU/2PSmyIsaSxC1Fe/+KGDfsPuQl1v3ehfUGuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cnj+MyfaVFGSv5FhrYUjTkx0drP5gmv3ByKYExMpfDg=;
	b=DvQ7n5lbvntUrXr94ZqcqWH04OcANGnhQ9UEEkcJvH11UBrQvd8JcNXDpcNN6sMpv2fs
	 jsMvjF4Pgp//RLLfVEWE7r+bqqm+2OyluUiiGcyPNKB7+8zR6KSe/yfxUp36TpTJEgrpc
	 cwnP8NRhuf+6t05Nl7CrPhOHEYGq7N1R200JpqsshWrdtC1CZoOYyVuxaGVb64tgTSILi
	 mpeXdo6j8VqASUvagmXuEM5Yfpa8UgfLvS3JgJ8tiaqos+ZYD3r6p4hMkJ1Bq+BLi41lW
	 DjqN0bMweEHIXdlshGwbIE1QUXB8rh3haiNXZmIuqjbAIMjgtfB4an2JThrgRjEMV8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B139E1F000D9;
	Tue, 22 Dec 2026 16:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955788;
	bh=cnj+MyfaVFGSv5FhrYUjTkx0drP5gmv3ByKYExMpfDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RLzfQKEbF+nfHWZUWNxN1OAo5jJVhFvaEyBcUHADf+WwSlFP98Yxjfx55G5lrmO8r
	 oPpzV5ZcKnx4RHE7DyoQWjpziKI63lfsuMdUXXK2Baq5DggdF+Dd6U4oBQFcRzoO2f
	 bcL/69L0FhrEuN4xnHNbt5Fpwj0FGAvEMERoH3SxvDlpC8jk4cPc0X9Pw9mN/RyDF1
	 OOmYivPOyT98e/lkblXTzerPlBIhd4scsCy4mx9QbTGzXBcG1CwnzR+1//WJw06Y6n
	 VBXzlpF2cdqiYry+OdgaYAsRhRcAO1wFVa2ilnap1s98bIrMhPctu0DKB9YebfhXLP
	 KSJBLq55lZA6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 415465687E;
	Tue, 22 Dec 2026 16:09:47 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:03 +0000
Subject: [PATCH v3 02/30] libceph: hold a write while the pool it is sent
 to is full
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-2-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=4968;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=4ciF9nReKJP3sjYwZCSW8t/1NuP1a8+d30Jp0pU8JQA=;
 b=JZS4dRGet3J74zsEmq6rj5KJhMIY8H6AYPpLMSo16g2lDDH4s6HYYGLnRqtCQZVbEmE4Gc4En
 CVFSMmGPDNEAGfEhA0reUWfFo/72Y1XfXHAS+nbJGhLlXRjMzioieCj
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

calc_target() pauses a write on the full flag of the pool the write is
sent to, the cache tier of a pool that has one, but __submit_request(),
abort_on_full_fn() and scan_requests() looked only at the pool the
request was made for.  A write to a full pool that isn't the one it was
made for was sent all the same, for the OSD to drop, and with
abort_on_full it was not failed with -ENOSPC.  The other way round, a
write that __submit_request() held for the pool it was made for went out
with the next osdmap, as calc_target() found nothing to hold it for.

Look at both pools in all four.  A write waits for the pool it was made
for, as Objecter's does, and for the pool it is sent to.  Keeping a
paused write back when an OSD lifts a backoff is left to "libceph: don't
send a paused request when a backoff is lifted".

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index e52b5966179b..f4ac215db9e7 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1528,6 +1528,17 @@ static bool pool_full(struct ceph_osd_client *osdc, s64 pool_id)
 	return __pool_full(pi);
 }
 
+/*
+ * A write waits for the pool it was made for and for the pool it is sent
+ * to, which is another one for an object that has migrated.
+ */
+static bool target_pool_full(struct ceph_osd_client *osdc,
+			     const struct ceph_osd_request_target *t)
+{
+	return pool_full(osdc, t->base_oloc.pool) ||
+	       pool_full(osdc, t->target_oloc.pool);
+}
+
 /*
  * Returns whether a request should be blocked from being sent
  * based on the current osdmap and osd_client settings.
@@ -1539,7 +1550,7 @@ static bool target_should_be_paused(struct ceph_osd_client *osdc,
 	bool pauserd = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSERD);
 	bool pausewr = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSEWR) ||
 		       ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-		       __pool_full(pi);
+		       target_pool_full(osdc, t);
 
 	WARN_ON(pi->id != t->target_oloc.pool);
 	return ((t->flags & CEPH_OSD_FLAG_READ) && pauserd) ||
@@ -2505,7 +2516,7 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 		   !(req->r_flags & (CEPH_OSD_FLAG_FULL_TRY |
 				     CEPH_OSD_FLAG_FULL_FORCE)) &&
 		   (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-		    pool_full(osdc, req->r_t.base_oloc.pool))) {
+		    target_pool_full(osdc, &req->r_t))) {
 		dout("req %p full/pool_full\n", req);
 		if (ceph_test_opt(osdc->client, ABORT_ON_FULL)) {
 			err = -ENOSPC;
@@ -2514,7 +2525,9 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 				pr_warn_ratelimited("cluster is full (osdmap FULL)\n");
 			else
 				pr_warn_ratelimited("pool %lld is full or reached quota\n",
-						    req->r_t.base_oloc.pool);
+						    pool_full(osdc, req->r_t.base_oloc.pool) ?
+						    req->r_t.base_oloc.pool :
+						    req->r_t.target_oloc.pool);
 			req->r_t.paused = true;
 			maybe_request_map(osdc);
 		}
@@ -2733,7 +2746,7 @@ static int abort_on_full_fn(struct ceph_osd_request *req, void *arg)
 
 	if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
 	    (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-	     pool_full(osdc, req->r_t.base_oloc.pool))) {
+	     target_pool_full(osdc, &req->r_t))) {
 		if (!*victims) {
 			update_epoch_barrier(osdc, osdc->osdmap->epoch);
 			*victims = true;
@@ -4016,6 +4029,13 @@ static bool pool_cleared_full(struct ceph_osd_client *osdc, s64 pool_id)
 	return pi->was_full && !__pool_full(pi);
 }
 
+static bool target_pool_cleared_full(struct ceph_osd_client *osdc,
+				     const struct ceph_osd_request_target *t)
+{
+	return pool_cleared_full(osdc, t->base_oloc.pool) ||
+	       pool_cleared_full(osdc, t->target_oloc.pool);
+}
+
 static enum calc_target_result
 recalc_linger_target(struct ceph_osd_linger_request *lreq)
 {
@@ -4064,7 +4084,7 @@ static void scan_requests(struct ceph_osd *osd,
 		case CALC_TARGET_NO_ACTION:
 			force_resend_writes = cleared_full ||
 			    (check_pool_cleared_full &&
-			     pool_cleared_full(osdc, lreq->t.base_oloc.pool));
+			     target_pool_cleared_full(osdc, &lreq->t));
 			if (!force_resend && !force_resend_writes)
 				break;
 
@@ -4099,7 +4119,7 @@ static void scan_requests(struct ceph_osd *osd,
 		case CALC_TARGET_NO_ACTION:
 			force_resend_writes = cleared_full ||
 			    (check_pool_cleared_full &&
-			     pool_cleared_full(osdc, req->r_t.base_oloc.pool));
+			     target_pool_cleared_full(osdc, &req->r_t));
 			if (!force_resend &&
 			    (!(req->r_flags & CEPH_OSD_FLAG_WRITE) ||
 			     !force_resend_writes))

-- 
Git-155)


