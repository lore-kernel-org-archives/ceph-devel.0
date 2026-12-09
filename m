Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796816711;
	b=QjpU5KSAQb1UOWm/yXhBgOYh0HyRSWhSQoD5I01MBlQYdB/H2p0PgDA/O9tRB0eR1nof
	 kFM/YLC4RIOLfgtSraX6wWXNhMZDVwBxY1kJMd2omDwDGCXRjXdigb17SqauBzN3TM8s/
	 KpAKADplr2NrZ8k8EcWdzQpNPH1yzDPll5L90TljxVIXCNQd9D8KlfWSbec63cI7eEo46
	 Un9+ualxYTABn/YVp+BhA1m0HSx5M1KC6oWQ+LYd6JgiakvIf+GJS0W+NRNv9uE59plIK
	 RM6PCDbmNlk/oOkov932bBRC9ukk51AOwh70JEZOLBtRrFY309IMsz/MK8Tz8JHZiIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RFsb/QadDXFhXVRAwF1X5l8O78Cs/xXgCj4GSFpndtI=;
	b=j9aquih5wspLKp+Lewf3fDVh5GmpBn7euhRtOsCIvK/DguPcK2g0k7vx3BDri3eYv0/I
	 jXRRw9x6QoSdEuYTThUx3Bv/gPGnGB5bp6vF1jOmYc6i8rx91g9Sq9VuTum74svZ69v52
	 BJua74Qt2ZsSmswZexQ871jsjlfgMBuATNGgl2Ctylc2w06at8Nd9G7ur+oTjBFJAhf/m
	 GjvldUxGsQF7GRUY+evlQ+sflFqpN6V4jRb20AG8Bq/8waqB8FdQobeT+nMBApOkqCyr7
	 6pLAFpGweZPSfVKZ9ChKoPBKnY1N3Pf2srsIe8X88ng0Gc1P0jpWiPOGKk0zK9fX2ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icz3h2e5;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFD7606A6AB;
	Wed,  9 Dec 2026 11:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icz3h2e5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816711;
	b=sGPkaJmeFjqlhkGZ4CVAhNTBAGbsVj2UKkAs/QSCjuugTfuTu4RFjdAP9RFn5iyX8bcE
	 1MjTOvYv5eLN9Cmh5ez4ZQ77VrHSzQfwBEqku9PxMDNY+dZYC96W8qIvZtg9GJncq1ce/
	 buEwl4LQymCPG1SU5aCST4qCG+R91O99u13RosMMCwBAKk3e4MUYiWXEOdFIh3OgsLSan
	 JigZgp2aHXdmQP7V2Pvat3WWjliiJwCwPDzGwIrUFus846sRNxGV2w+SqpQ8STnXrNcsB
	 egghCSt4gpGTxtjwbf2P1K6qPrDyc/O9t/mLBdVy1ptLttu2VHa4ezvjN3pP/EWOM/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RFsb/QadDXFhXVRAwF1X5l8O78Cs/xXgCj4GSFpndtI=;
	b=emOsz+IcvIo8pxCSoeC80Upj4mqOxl8IvTvULURAnBY9lbB+VQsf7ELCnNfqKOkYvZ4w
	 X0L/6ipx/sMHBQWaY5pVQ26jFi/C6pyesscpWe4XCYlj9mXBKS6sS/JLJThPKBTcsvALp
	 X20y5/qJ84YbS0qqKvKkY5SiI+XUupEo40Vm91GedRsRBNLlha+/wj6ynl08dj0axLLzK
	 CRoI9EZA7Lc9QL40Fk1JfjWnWZibMsDT/4tRA8rrRVAMwaLo31TkF2tUAelev+FFW7LNe
	 1BohuO0Gkpab6oWWbmorhWHfM0+8MCO3M19jKLJe/bdfuUQun2gb70ONi+2xi1Q3A5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 210FC1F00A06;
	Wed,  9 Dec 2026 11:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816710;
	bh=RFsb/QadDXFhXVRAwF1X5l8O78Cs/xXgCj4GSFpndtI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=icz3h2e5cT6CH016Z4FKcIfTv4IAi8iT241wpH7YC3sNAavW+tNDQRaONNM0oVsS7
	 Mp+WQwKJoSvnOcUY2qUE1S5mb5QPTHz/6SiKhD2Y5rHV3dwY/1bkl+gTc3pB6U8NJ8
	 HiZ9yjefiE+lwY8FoYmR8Z6BwNo+E4WkKWSg4eB34oCHoYQFu/mYjCZxJVfS/QESKo
	 bSI6e7FYfXCPy9NfcYeK2gtlq4Y78SpaecgrxkFUFjPRyqpVPrPmBrWWfVNHjxwaNx
	 7wOETu0P17TsbJmcJPSmmTo9ce/9rVH5dvUHsO/olH+u/UzsRXqYFZlev+6bEkCJ/6
	 dxbi3ufrX3c4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17D46518CD;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:46 +0000
Subject: [PATCH v2 7/8] libceph: revoke a request's reply before unlinking
 it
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-7-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=3079;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=p5zAibYCYqA7iNuPVLAZ7ptevPPwD9wwEP9/dAw4RUM=;
 b=U2+Fsez/LCMcZ8opcqvwdbXTFVSPyCi6D+H9SxLFsaimKD1SBGX4ryQSTOvlZrlw423tP73iu
 F3Ng8AoEYnMAEuj3ti1BmBcrLp+mJlZFyAoZf5RGVMBwBKx9W3AySlY
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A request leaves its OSD session when it finishes and when it is to be
sent again elsewhere: an osdmap that starts a new interval or moves its
PG, a redirect, -EAGAIN.  Its reply may be being received on the
session's connection at the time.  For a sparse read the connection's
worker looks the request up at each op of the reply
(prep_next_sparse_read()); it doesn't find it, fails the connection with
-EBADR, and the session is reset with every request on it sent again.
finish_request() revoked the reply only after it had unlinked the
request, and the other paths didn't revoke it at all.

Revoke the reply in unlink_request(), while the request can still be
found.  The callers hold the session's lock or osdc->lock for write,
which get_reply() needs to hand the reply over again.  A reply that
get_reply() handed over just before, and that the connection hasn't
taken up as the message it receives yet, isn't the connection's to
revoke yet: "libceph: don't receive a reply that was revoked as it was
handed over" deals with that window.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: f628d7999727 ("libceph: add sparse read support to OSD client")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osd_client.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index da063c24bf0c..5bf9fc6e8c17 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1475,6 +1475,14 @@ static void unlink_request(struct ceph_osd *osd, struct ceph_osd_request *req)
 	dout("%s osd %p osd%d req %p tid %llu\n", __func__, osd, osd->o_osd,
 	     req, req->r_tid);
 
+	/*
+	 * A reply that is being received for it is of no use now, and the
+	 * connection's worker looks the request up as it goes through a
+	 * sparse reply: revoke it while the request can still be found.
+	 */
+	if (req->r_reply)
+		ceph_msg_revoke_incoming(req->r_reply);
+
 	req->r_osd = NULL;
 	spin_lock(&osd->o_requests_lock);
 	erase_request(&osd->o_requests, req);
@@ -2504,18 +2512,19 @@ static void finish_request(struct ceph_osd_request *req)
 
 	req->r_end_latency = ktime_get();
 
-	if (req->r_osd)
-		unlink_request(req->r_osd, req);
-	atomic_dec(&osdc->num_requests);
-
 	/*
 	 * If an OSD has failed or returned and a request has been sent
 	 * twice, it's possible to get a reply and end up here while the
 	 * request message is queued for delivery.  We will ignore the
 	 * reply, so not a big deal, but better to try and catch it.
+	 * unlink_request() revokes the reply.
 	 */
 	ceph_msg_revoke(req->r_request);
-	ceph_msg_revoke_incoming(req->r_reply);
+	if (req->r_osd)
+		unlink_request(req->r_osd, req);
+	else
+		ceph_msg_revoke_incoming(req->r_reply);
+	atomic_dec(&osdc->num_requests);
 }
 
 static void __complete_request(struct ceph_osd_request *req)

-- 
Git-155)


