Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827593;
	b=t+RgqtNfjGUE5Ge1I0WA5ZY6kVKcjXi+tosiwg8r7mcueW0lvWAEj/Tr8m/ihaGbsCDW
	 oZtfTvKX3e8DmIVot6OGHmTqS+qMCXTLwXljxU9tDBkjsU0M0ny2rmtWhfBHclV5Wn+ea
	 br66dCPHN+ohPxl/41V6EtmT5Tu3Y3vfjey1IJiYIOZ9TnPMZsG7c09iMvKbn4ORvLMHY
	 DuM9aHgT7FD4NcA+/ZnLNwjfm2271tekEjxlL+BMFohoNqymyZI/ph+GQ6p8SQ6giyqKp
	 3cdX7HpZOlf1MFI9yBid+OUWpvg7PEN6qbMLmxJHLP3+4fXcKzT3RfD2D3ghr8qVmGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6HW2OSBgxAude+8MuC3r0XNdVDZX9J5YWaVhPimeD14=;
	b=f0Q8PJ+KYuBlXz4Z9rr8V/6jp0YftggRBIOakweaFvDPUXGhvrk6d4eVulnh4PtsoCfi
	 jsH07Y3p8BAxb8G00CjS/Bruy0aHc7TBV0v1wipFJqI0P7bZyQCyO68PBZdjLRri62NZL
	 x2Y6bQvu4v8mAVf3/qL17AN7Fjz0h9bDyz28kn5y+YK+7ct+McdqYmaaJGJfebdwkn5YU
	 7UK1VBI5f1KZV14LhXgZ5GRC7bwzr64JU0CJq6HpzqCFQV0ypUrTIwkBUbc0lM9svHKB1
	 QC42/+aEKCV5u5R5btpyNt5NIx6CWzQ+lspWvjTZjNslurP2Df0rcrk1fyBRfbpiFHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH3Byr+k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE64606A68F;
	Fri,  1 Jan 2027 18:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH3Byr+k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827592;
	b=B+4XKuG+NqA5M+hPI0agxxSvzH49Kzel4ytX4i/Jt8ANFp7qcFbwxYNoWixR1WJ444it
	 Sa4yrvlX8BzAmFLpCBKg6bXtk3uGhdkVAltzGczfKHFaaKJTGY+pZiFbN10l546ZWMLLq
	 x/o/sIm9RMfKn5fhaSPBxHczkHTYq5pGr4SAdQ4GPDmmWXawnAIbgS6QCgggVu7iQA/Nw
	 t0HEqi5cKGSM9LNsczl6dc5Vj+4Q44rV59pLO/SSxe+qXvD0O4K42HHNgq3o572Q0tSR/
	 qhOUNDB3ed4rJdL+8D+ypNEv/19hCbbMqEEod+OqXIbQcaofOSt+ueSO5ckImGdPhZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827592;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6HW2OSBgxAude+8MuC3r0XNdVDZX9J5YWaVhPimeD14=;
	b=fwRQqVKFha2MlZ5v5YZsjs57NT/GTqJoPVQjzl2wfbTYCPY+yDPZYFMGfQbCJQezJHDQ
	 g4357gfV+tcQOLN2/rmi9Zy9S/mXosYGdh63BHANWV95dIishdClJXICaEI6TP7eYuIGQ
	 tPcBguzXsBwFDQKkgcv/4ndSyVuqe/fcaYjJKrI/mOBl99o881MFggvkFRSIyxqcDUHih
	 xb/N4B3pJtZTYnPxsJBxJmXSKWHdPuBLGjd7YRJS5uvnv9Ffh/KRs+9KYlpPqOvA1y/Sr
	 qaX+ZWOA6GqOUzEMa3DtMBQKNZRWf9Eg1Nx1QckHn5k6nzBoUOk6O864Qqal2o1NT/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A32DB1F000D1;
	Fri,  1 Jan 2027 18:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827592;
	bh=6HW2OSBgxAude+8MuC3r0XNdVDZX9J5YWaVhPimeD14=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JH3Byr+kiYlVfHUjXO/vu4CU9cdDof7G1CTQG5c4R/M/uO4S5lyv0nXZKU7JOctLz
	 mY25/cFi+xPefbF7sCveGyhjUXsO+QEpNK2pe0LESSHmEQdzmS62+5gGu/G8D/bgvf
	 zXUUKARjyG8c36HEeDjhLRG97Xqd2ZYLPp3Vgyt0m+28gv0fyYryeRAx9jky+UehcS
	 ZHYhNf7VbR539w/Y6hxCgO3JYomAhEX7kKQKPA33DbBbvcUrQyzBYot2UDQtJXDDLN
	 nK1fQPmDu4xyngyqFx2QxeH/DfdPOuKmWi1AH+Uj/EcvBveaK8xq4vShVcaSG5wlQA
	 2JcSp9Ek/NB8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F0705511C;
	Fri,  1 Jan 2027 18:19:51 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:29 +0000
Subject: [PATCH v4 02/30] libceph: hold a write while the pool it is sent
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-2-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=4940;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=8Ehz6PRYpn+dNdTBhkxfwlx3Kypx7BpPw0VXN0f22PA=;
 b=V89NOR0Ft0ayQvVf6d9f6Aklkbm59UoocqQcgdC+Ig68ZWYPLq+OdBFxcmXqRyzn3Lbd+Hf1t
 JWIlsqbjSZyCpCsb7vtub7upuOzd5pPLtA0LN18rhH9jfh/5p6p+pBZ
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
index fd587dbb6c0a..5b789078f720 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1530,6 +1530,17 @@ static bool pool_full(struct ceph_osd_client *osdc, s64 pool_id)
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
  * Returns whether a request has to wait (or fail, with abort_on_full)
  * while the cluster or its pool is full.
@@ -1552,7 +1563,7 @@ static bool target_should_be_paused(struct ceph_osd_client *osdc,
 	bool pauserd = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSERD);
 	bool pausewr = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSEWR);
 	bool full = ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-		    __pool_full(pi);
+		    target_pool_full(osdc, t);
 
 	WARN_ON(pi->id != t->target_oloc.pool);
 	return ((t->flags & CEPH_OSD_FLAG_READ) && pauserd) ||
@@ -2522,7 +2533,7 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 		maybe_request_map(osdc);
 	} else if (target_respects_full(&req->r_t) &&
 		   (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-		    pool_full(osdc, req->r_t.base_oloc.pool))) {
+		    target_pool_full(osdc, &req->r_t))) {
 		dout("req %p full/pool_full\n", req);
 		if (ceph_test_opt(osdc->client, ABORT_ON_FULL)) {
 			err = -ENOSPC;
@@ -2531,7 +2542,9 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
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
@@ -2749,7 +2762,7 @@ static int abort_on_full_fn(struct ceph_osd_request *req, void *arg)
 
 	if (target_respects_full(&req->r_t) &&
 	    (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-	     pool_full(osdc, req->r_t.base_oloc.pool))) {
+	     target_pool_full(osdc, &req->r_t))) {
 		if (!*victims) {
 			update_epoch_barrier(osdc, osdc->osdmap->epoch);
 			*victims = true;
@@ -4061,6 +4074,13 @@ static bool pool_cleared_full(struct ceph_osd_client *osdc, s64 pool_id)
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
@@ -4109,7 +4129,7 @@ static void scan_requests(struct ceph_osd *osd,
 		case CALC_TARGET_NO_ACTION:
 			force_resend_writes = cleared_full ||
 			    (check_pool_cleared_full &&
-			     pool_cleared_full(osdc, lreq->t.base_oloc.pool));
+			     target_pool_cleared_full(osdc, &lreq->t));
 			if (!force_resend && !force_resend_writes)
 				break;
 
@@ -4144,7 +4164,7 @@ static void scan_requests(struct ceph_osd *osd,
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


