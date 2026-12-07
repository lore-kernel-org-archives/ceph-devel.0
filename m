Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684586;
	b=ddvEOdxjGhPHgs6jnXXTQoC+G6nYTMiT/117Giqkc3NxiQjeRYHXpN96h+DD40+QPp4k
	 cZBy33XJ2Fzf2LfrvCwroxyEipNy8qvvrSHqLsP4KirQwHjLJkTp15I/sMwFuzK6VHToO
	 GYAGVI403Nd/oODaCTPm+kY+T7F3TRVEQzbgAS0/bkNXPD5cOkXg4NiiNqtO6CPiqj6zS
	 zPBDLJak4JyP228XYPykGUpje+xE9pvUH476aFYVXYtqpq315tQKG70lVgtGjRq2uW7Ok
	 SKIE1y5pS6ohtmmxf3zS701Oq9s7XGhtk/4h4D5tWhQurXEo89mhEGIBOdwXHbsAxIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xvisR8pVQEfsmFO/F4dpM36VDtK6xhWOPZxpgRfmlDU=;
	b=LVHj5tJcrulbr0XQZHXhQ1l17FayxIi4+xaAeL7ZefWxC+daGSd1r1siEVe+Yqdr14N7
	 RRzxHi39KRnvyN3n+SUr4EkapPH5t4ZftT3atX5Y7c3j3GsUsPLqMl0zbOF3fx1MBvFpS
	 fumSpTwFjvC5DPOC14XPglgUuOl4eT3VhPbus9RzAKEuBiI4fviuJolvuypaCWWv9875E
	 RuUydWrZQlmbW/AdUuj3CmrnbVDkzRldTVowKq6XwZG+9AeMdngf/Rjp5DT8J3fbUfn3B
	 xpdgF2YNX9xLkWvfqrVptygW1Xhvc7dCXHFTrZxhr8thNEBgzZieGjfarRmSVqsl7dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7X13rX1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9B1606A6A0;
	Mon,  7 Dec 2026 23:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7X13rX1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684585;
	b=h7oG8kG8x3IN4BUyTOFKCtXjfar7ldXItkiZEib9Dd/8UGKug8+0l//kulPZc60d/ech
	 KYMFdrQDZm7hZzUVxjnFtUhKpN+7sYtIu4FrQy4bP+eYhgEj1yjzdSEit8BUIR9LV95xW
	 PSxKvQlu4TDqQBPOpbdbYROgSMjZUAvvGIUXGd72wgmkJeZLS8gR/9FF6TT+8OIFseyYe
	 9vcoagGSE1ReZBxtSyQMlj0rkS0jJJaF9XHy5dNi+Oj57LZkfSiUTYUrzvBUyjTI04b7K
	 uKJs8QceaPp4kCGP7HMeBtwb3oElWEfXN0bbG9SahVp25T6Z/kw323I5Dgj+H0nUhuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xvisR8pVQEfsmFO/F4dpM36VDtK6xhWOPZxpgRfmlDU=;
	b=Fk6DVYlKM9h+qF1H0GiLgebbSTz48eD11ubFOGBbvI4olXv78ovbTlI+g8ven9efgeIh
	 NHt1TzVYwrjzo75nZWJlC3MlwFx9zeKXvM5FN8NRNtgc7F5WEz+3/SBU9wV0hb8lu95FD
	 B94IhPyKeMHZreAZuLGuTFYGP9EZPAJ84C7Zy8kz1Xe7bYebEJ0S6B9rxevtRKmM0NEAW
	 9AuJA1gWLLQf45Bswk3XhFyAy9Wlrn1N2yV61st3rCNN3zxa0pudb6kL+dbpagBltBa0t
	 oGFGO6WPQJVqeMBPYf6UycMX1AWjB39U/QzGr28xzplz1OpUsDL2tQgITbkFIUKqtTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF7151F0093B;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684585;
	bh=xvisR8pVQEfsmFO/F4dpM36VDtK6xhWOPZxpgRfmlDU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U7X13rX1uPDzXWYnLIpF5pZkJow5wnC54FOy66SZuyZUFhMTbKlHUfT98ALEdHivV
	 k/ZKFCnqb9e+aG5v7kdnnLdWpfd3C7LzUbLo5LPbJ/l6DfStVAWhABOXy1vyuRxN+3
	 BTukIkCu9w11vPrsXbC10Jav0ajSRrgmQIEXXcKVUa55xDo2lBzrWl2kV+WsKaLXh9
	 FJMlKo3aEJ1EKux/G/9/NhKOefZn1V6mXOlgtofSMnGN1Xni6HN1Z0b1LeOunKlr0R
	 NTUZzEJsGAJj/5fqsF7h9Oo9Zwcyz4dEwUM4zn56sbjRTi4XNHHrEOIVT4U7Cia+zB
	 wp2XIiqUCb03Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 070C450F97;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:57 +0000
Subject: [PATCH 7/8] libceph: revoke a request's reply before unlinking it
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=2993;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=iKFtPAS7kl1ILjbqRQ7ci8Cg3iRbGwSpK2cKoGXePuc=;
 b=/eIGER/3nrxNXh6oCQVKC/8zdKWY16rgVFEVawqBC6kw5SZd8X+n5C5XTHHXfRwCOFwa1fts9
 wwmGGcuizCXBeOQNZNoCmETzg420qx1E1LiOdQQTLJsCwuusSdln8wQ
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


