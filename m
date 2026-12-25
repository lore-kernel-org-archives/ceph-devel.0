Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199745;
	b=LF2aE1bCdUJMfsm3ATK7z2OyiSZ/+ltdMJK4AINjkeAgKsgkfdpyNbz869kvQ11vZyJh
	 j3Ai2f708pgimmH9tx507JTyGNPFJIdDJqukFWAeP8SMq1EoCtkHSxN/LrOEoCoiotQhg
	 XbnCb2d2rAwpyWsuSqz0MmISNlM/8nTZQ/Kv+OvCqvfCQ5AzTI7Vxs8Y5kEEpiBn1RIUW
	 Kpm/DQcYsj1qGWAtQQlQU9qHKKZ20cKsC33XAXM/yoL9jqscopmX/lSvvQC4OWVylrPj0
	 GsuQ1Mnr7TT89LFMOGOXq2OKO4MXiblDIdiY4Nf1V9w5ogzskA/cbrMFGF0StuvwVhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hMkY658do9qwPeDh6QksU5EGP4j/L57+IHKtALZb7cE=;
	b=UkDfA3HiL7ksxxwRq1QRp3yWI56OmN/qROg0JPXnMG15Sm7yzFz59fjI/gpk3lc6StLj
	 iTKWBEx5fZ280GCmqRoHr4qqN9qt1TfBR0id4bWr6Y+yW0ZxsICAqTiIGx2o6fxuMUQ7d
	 z0RNnoXJYyu2yxniMjY42rCQ/P9XG9AHmStP9WIGW4JYJHfKXOGdifhofDwzmYINo1mg3
	 gxuo9XTUowOdxJk/IsF6k3CQ4D3kAjf0c0EHTSQBwLPof+PL9GAFHSvaTkSuyNUqh3pv3
	 VhIA+miMZWA/EtAgQe4mIycw5pkRo+WxfOPWB9xub8m8SQWYOj+eOHbPlUmTktm26HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwqeM7Fh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C39460A2614;
	Fri, 25 Dec 2026 11:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwqeM7Fh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199745;
	b=gOn/K0fom+72439WOSCeIkAtPzkH0f8chmR4Kl22JKMxtyp1vr6L7fRLiPDZrWm8C5Xn
	 dxHQS5mFLQxkWfBq1UBYlrkVWxFGqhz2aC2cPSUfX/Jq6GU2Mt0ZTeto6JDJYu629zkf1
	 orqzorK7nfNJDDsfyMuJY0oi/hwkSWpofPo/KsciZdVbDd4fDwBqB7uzlIMI4F6Jmo5ZH
	 /5W6c78siDXTdyNNuXuGp3DDAKjRtrOqsiKRrD/kk08spvMeonT8jNUyidu28bIzzyxJ5
	 NhZekihyvwTv6YSrcszdemw/sS6GOPX0ewUOBKTy6AsQ3jLK8HGXneR/4xziFMA1zPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hMkY658do9qwPeDh6QksU5EGP4j/L57+IHKtALZb7cE=;
	b=Pw8VLWg5naeHicJxbJp6Tb3Q6BE9RWD4h80tkN39xsCI4rFZNcwFSg8PH0d3DAlgxv5s
	 +UA2qCoBWyKpCy5pVnyU11LRDU7w9XuEXwpDsmD9E11NUtZcg5mx3Ki5USQyBA4VfYxey
	 S10UG2xlxxMGGjC02beZSNkCr1nxo5bvmR/tGWIpc62p0c1GAvQZ41CPE7bMM0OFD8ME1
	 TKaFnDHuYEBhgiLQ063PiHgC8WwVHs9TrioxP315EaRFneTTeWk02VDlx1B16zdzWv+bz
	 XSUguPdssjiNZEn3JEZHdtwpHn/Fvt8AGZkJOSLGru7gipcc13oyyB4sOmCXoiVOJ0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15C101F00AE7;
	Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199745;
	bh=hMkY658do9qwPeDh6QksU5EGP4j/L57+IHKtALZb7cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LwqeM7Fhkv/7YcxeE7IxGjwOH36jOmjwM6du5Y+knf0O49thkOBOrHb0AoDGjTztf
	 LrWUHKb7if9PAAVeAOoiwZ/AZSm2ULYHBu43vKN49WkM8QnyeV1o47AVZ3V/KW8BiX
	 oY++SumODqOteGGBbvn+q1mffJc1+q2bLLR6MgqU6rPraWgC0jL5LTpxFFOSA5TJH8
	 NRsnIw6x1T1HHBkkzoMNw10cuGtKTTRFkdqMN7OTmv8VRj4qVnF0fX5IPhda8X7Woz
	 ig3EOcW3+v2Uw8MEwMZQM683GS4NllSAfTo5O0nQuaVSKQ6bZkW/NuQFW712R5t1mU
	 1IQQVY/qYB5fA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 869BF57961;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:36 +0100
Subject: [PATCH 10/11] fscache: report a failed write before the folios are
 released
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
Message-Id: <20261225-cachefiles-state-v1-10-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=1979;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=De0PGAuzvBhfvlCDm1dcS8CAevmSW6nReZRoxoYrIcI=;
 b=1hxPH3rrC4fvPx+Fd83qFQdyaIc4YDnDVSuJ2yEj6GhAI3tM7i+S3wuEzUirUlRwuLcKj1Pxn
 Zpxx+APcZkvBoPyzYGrYhizgkTaDHevuxvLx7sOc8lFTbkP3yDOxO6Z
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When a write to the cache fails, fscache_wreq_done() ends PG_private_2 on
the folios and then calls the function of the network filesystem, which
invalidates the cache object.  In between, the folios can be dropped and
read again.  That read finds what the cache had before the write.

Call the function first.

With writes to the cache made to fail and a
delay of 400 ms between the two steps, on a KASAN and lockdep kernel, 15 of
16 files had the old data when read again before, and 0 of 16 with this
patch.

Fixes: b6e16652d6c0 ("fscache: Implement higher-level write I/O interface")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/netfs/fscache_io.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/netfs/fscache_io.c b/fs/netfs/fscache_io.c
index aa06f26bcc7a..8f5787b61786 100644
--- a/fs/netfs/fscache_io.c
+++ b/fs/netfs/fscache_io.c
@@ -196,12 +196,15 @@ static void fscache_wreq_done(void *priv, ssize_t transferred_or_error)
 {
 	struct fscache_write_request *wreq = priv;
 
+	/* If this failed, the cache may have older data there.  Let the netfs
+	 * invalidate it before the folios can be dropped and read again.
+	 */
+	if (wreq->term_func)
+		wreq->term_func(wreq->term_func_priv, transferred_or_error);
+
 	if (wreq->using_pgpriv2)
 		fscache_clear_page_bits(wreq->mapping, wreq->start, wreq->len,
 					wreq->set_bits);
-
-	if (wreq->term_func)
-		wreq->term_func(wreq->term_func_priv, transferred_or_error);
 	fscache_end_operation(&wreq->cache_resources);
 	kfree(wreq);
 }
@@ -260,10 +263,10 @@ void __fscache_write_to_cache(struct fscache_cookie *cookie,
 abandon_free:
 	kfree(wreq);
 abandon:
-	if (using_pgpriv2)
-		fscache_clear_page_bits(mapping, start, len, cond);
 	if (term_func)
 		term_func(term_func_priv, ret);
+	if (using_pgpriv2)
+		fscache_clear_page_bits(mapping, start, len, cond);
 }
 EXPORT_SYMBOL(__fscache_write_to_cache);
 

-- 
2.53.0


