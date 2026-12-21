Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871082;
	b=ssZkq+YLpumwSrfBBxdoDq4QndfapayWP96OL5d65o7ctyT/aJrmQ23wU0cKy2UIuuST
	 2pDAFS7RlNFEVZh75zuP/kxvB2LYBVLwa48B1UjpjhlJURSOMWCj0+Kt47g+RjH1ItH0l
	 pmoiX5a81MR0+Uz6mjFHg+8iQyGz79aXFBTMJpyd6CgOCnjE5VbzQAt/CRfI/QkuUB9GG
	 GLo+43rbYm/mn/g+8Ob4mm/aHwEsO7nfiQbcCNKKyN1jwMYiACyg90FaaIW1GB7Davyyk
	 Rfyt4m292cc5HWPn7yXcfCDoKPImgBZ30CU663aWzyPaOy9Aoy2BsXTFfXypD+4BD3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871082;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=utt0OZC9IIAJFegm7gJxXpFLfe8yKPfXuBfhsRHdgN4=;
	b=tcAoxYTp5QVag8b5tf3XjWMdRzu57VsggaPiR47vp4lQ+mOtwPEGG+ZdJYLbwLKE8JHm
	 g3C9130/ENTj0iKmIm8YlCjaw2NUVRoh1ZwR/OGVv+liyOiUbg3M9B+DFS+8D+nHassOr
	 mavUITHCqMn5hyiq6R0oxBrBCr8qqjg0dmi8N86AOgNSDYhCRQEApmDmaXTnLOFP6+13p
	 ghCkldF2jqY1qQ1lfdg/EY0ar7SHvXhZ/AMUP4x9OaVAItqqc6fp3dVrJEb3hPgShKcxr
	 EvQnbiWgQlZ1dYaF7b9VfwrTy3fgdg8hADm8mTE7NDejxCSvwf3yoUYLAWyx8IaZIjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR2J4JeW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C959F606A68B;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR2J4JeW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871082;
	b=FaWicKjD9zvBdVmgaadISJBhjc7OIiQxkeSwKIlhHxsJI5V0uD3U3CMY8U0PqlynIae9
	 iKJRG0Qf5EO8HiAuF+DpAyfjwm+3RH8UlQcueW3Z4dBxbt7angC7N7YFQVA5uJxyl16rV
	 gE185dx5wZaWgld2oT666hDgfEAXZf31fkjbISNVg68N3rWqqo2UBbKgCMjNQcfh+/YNF
	 /Spte3zrJckoSPUsJcCAzN8dobYAKPPo25V5rZbolk7XRkNuIaXpGrbatynP4KZ/iA1QR
	 6MY9YT6eVR6GeqhcOX4YxqPMc3xHQ+Tq88IZ7Nof0VHjkKQUSWyyMDivileVspJemSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871082;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=utt0OZC9IIAJFegm7gJxXpFLfe8yKPfXuBfhsRHdgN4=;
	b=Hp1LSDW69kgpSXDUCYC7CZCbs2ndbQZCyzpPtUxToNNzEtWzbhoDDzVCv+bNY6kDrUFk
	 LDxoIF+HRqkS35KdTLwYmPBc2lSxpqFLBFiqqM5EhO3bdmjAabKnjElol4lHNzlO8NLdM
	 tZh32rUug+XtkfxiLubsDrF3tRJqIskdbv73Atwv7ZJkyZUg1CmllqNOHF4v8/zZzy0IE
	 ZtLMKjEGsLJeuC2ZK1yG9hQfqeiv7KCeHrdKC7xjCOzJlZL60FWbB30PLI4ePchtY+L0p
	 hYURzd83tfvgqJPHUYs+5RowDQyScm3PyqhKKbbUb55tpH5eNKDwQYncoyfzxnfg43g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EDC21F000DB;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871082;
	bh=utt0OZC9IIAJFegm7gJxXpFLfe8yKPfXuBfhsRHdgN4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WR2J4JeWSMNUCOuxZab3J/Bo3YZWaUW3S40wLyvovY7IchgDwxnpW1czQ4GIWIkMg
	 axPc+oV5ryTsVClCy9VCqp1X766S+wmvFoRr44MnOBbNO62bZtZTYLocZHlRmu0tmw
	 p0O0yMbvozP9QZPPVl+HBiNMy3Yk8RXyD9X41T993jLs5P8u5+YtIRhlaTo4Dz7w7l
	 IjetNV1RfmShOgFONg63Ejh5ZdP3Zh6IB4mDsXx9w2pe7xcEMY1vF8oHSKYdKOcjiY
	 URl3DxLheCBmVudsKpMb+F9LIFox/VZfW/2ouyqT0gEEYPgw9l5teKoR7nVReFko76
	 gzY/kFvHne75g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FD725634B;
	Mon, 21 Dec 2026 16:38:00 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:00 +0000
Subject: [PATCH v2 02/30] libceph: hold a write while the pool it is sent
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-2-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=4924;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=yy+MoHpHLk5U/8om348GvSfxssDwG+kNBytGdLaTmcA=;
 b=30661ktwKN36Ir1ldGxSHHOsAYEDwhHF5mkz54tfNdetlpGyrKbW7KE+liX0D6fKBsBPByull
 bGBMuTdt5iMDU7xL9dSzT9x21JSHQ1YIfaeO0cJur7mCUIPgMleDhop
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


