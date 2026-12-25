Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199745;
	b=zWzf6hYgqG2bQ1qx0OB+/vQDjeTCzYmxT2IPcX6BrSseB05REamUpjaiAA5D6TCFtxS3
	 c6fwJArebYumnAEioMJgTnpElItylpb4emCLxK4C1TRFhCzkHG1IJA7XZeaPIOZHNR6VI
	 EHgXOZdko8dVtwt0DVJ75lX+BVMUTu3AzXfj/jr7vmNTsL5ka1oJIfR3CW/J6YbLDELhS
	 Raby9+dbSx/LqTh/8VBGT3DIO8fa7ggoMWQ1dsi0g50Zqs+t/F6RfpzZ8nFufk515TSLA
	 ADIwxUodF2QjJKuiDZu28VYKbXkP4eU/NqrES2RzpKXIkyDKml2n231T+lirwrmoIfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wGRqoV0L5/osfd6vCqGAUbrAQ91bQVr/RLnNypltp38=;
	b=iqtQEMVodxilXFPjMMImUo2pqMyX38dgK7LwdYfiTkQ4FHwls7UrJ+iUci6I2rRc1YZL
	 zYG0zrWP3aUiEsO7NWmM8tndQO5qlmj0BaGkSCuQT7WoU5Dxaih3p/feSEm0LhAMOjora
	 iwRpqp32l+dQgdlizOdQjtwMM97FJsGyU9WaiD+8Gzw4CoLJMU2KAjXphI9sDKpjAdPoe
	 frssK9G+4C1DNgBKGnLPrOox/mhaLeAGiZadLxHDOyuAnMNSeSxV4fJTJgWZ2Ui5PSp/Y
	 K0cFknnCYfw3A9yKBTqKKpx6G/nHDsXrOzlom5wWjml2u/FOCAvbTPndaKsCZB/Fuuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCMi368t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2674606A326;
	Fri, 25 Dec 2026 11:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCMi368t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199745;
	b=19W3H7CCyteBbxcuy6I8jKoUJ+nfzV5PfgIJCibIXl22iDMP7PKYLjL2Fz916KQ0hbD8
	 txjbu8DdDQQWwfWlPsIKhHfz7e9jJbljYTE8y7kU0BfCjXUB1iunFVT5CAZBu1984bOkV
	 wNSI9cKf4lhVAeIYfKD8i+AyqqeHA9Rf+HMxsHyQiKQ4f3MgDN5e5y+sxR4goIlO5Hcd1
	 kUkEi4ZeQYjYRDNLE87XvbkLvyr9J/qIn/4Nmc1TnsaL6jZsrfO5k2YhFBI2Pc0lIkVxv
	 R4Q/B+n3l7x118BvCiSK8bR1SyYR7Up3858eAeITYnQYPArarq5fdrSlevWEy2mba6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wGRqoV0L5/osfd6vCqGAUbrAQ91bQVr/RLnNypltp38=;
	b=qvZe45RZm+vngmjY6O9pM15D5Gcmpi/qYts2FBN9xl6pBqXeI4nC6Pf1LLyTW7UuaXI/
	 5u1PdQync+2Fy6SaNomnFQ+aaKcXOeVIcoa9oYu3rVIsik3DGLr7ZAInXkHn2U1LytIB+
	 iBHTfj42bI5ICh0W4HgzxDEoVNntetOvMe8dRuYJKzq9biMvyznBGADkoYkghtJLlP1h4
	 1sNFSKmkN9i8uz3mxV7V7znYg0bw8S0vf0Q0adNg9YPrt/KV+exBHgh2IZ0NTGXJ3lLTk
	 kAX+bz16hi+OQWg5/yqijAL0gkDiapyspuaFAqucn7dMD2o7fxX1phWwZYp4284Q41A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 805E01F000D9;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199745;
	bh=wGRqoV0L5/osfd6vCqGAUbrAQ91bQVr/RLnNypltp38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eCMi368tyKuCn8GJzmc+YJKisQ3GzuSWt4xGVYLM6WGjFm4WVKBFE14nC1frLtFW8
	 rD3fPGjjq4THwMXMCIHqxUu1enFPWfgu61RvbXpsoNiZ+G9wwk3/mS21r/0h8bIysj
	 +6txll9qpGSsMyMgVmWlvjlkUSZJ1YwMnKU71/qK1u4CRKw4o6fQr4FkIu/mDDaejz
	 92YQ4A1vHJIliZPFBgzVSrF6Zs217BV9bE52qnIlfVPYcQxGTcGdGuT7MC27AKJcU8
	 YNlZxQHcT+0BGsHs7WiIHEB6d9Mrqc+UoVKVc4cdk3Reb4lKrSg7NSp/em8BRm+lsc
	 oERjgYe2ZTx9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07D595795C;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:34 +0100
Subject: [PATCH 08/11] netfs: read from the server if the cache can't be
 queried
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
Message-Id: <20261225-cachefiles-state-v1-8-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=1700;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=6CD7T4v2zNsf9kHETL8YSkVJDEyDv1+Qm+w5NXRVL1A=;
 b=am2FwjfqFVIfzBg8hyAmiUwTRQuxrUtCOShxb6PVZxCtbHM4WwAwfHpiv90sWbuH2DkkfaadH
 FvAQmP02CehDjvviENS3zK3BGjY51ES1kzNR6SHfczXOy0ZuuO5hnm6
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

netfs_read_to_pagecache() asks the cache what data it has.  If that fails,
the error is returned to the application.  For example, the lookup of the
cookie is still running when the read starts, and fails because the cache
has no space for a new file.  A read, or a write to a part of a page, then
fails with ENOBUFS, although the server could be read.

Read from the server in that case.

Found with random I/O on ceph while the cache was running out of space.
With the query made to fail, on a KASAN and lockdep kernel:

                                    before      after
  write to a part of a page
    fails with ENOBUFS              24 of 24    0 of 24
  read fails with ENOBUFS           9 of 9      0 of 13

Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map for most use cases")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/netfs/buffered_read.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/netfs/buffered_read.c b/fs/netfs/buffered_read.c
index d229e797ef23..d91785b5c5da 100644
--- a/fs/netfs/buffered_read.c
+++ b/fs/netfs/buffered_read.c
@@ -319,9 +319,15 @@ static void netfs_read_to_pagecache(struct netfs_io_request *rreq)
 				continue;
 
 			/* Get new extents */
-			ret = netfs_read_query_cache(rreq, occ);
-			if (ret < 0)
-				break;
+			if (netfs_read_query_cache(rreq, occ) < 0) {
+				/* The cache isn't usable (any more), so read
+				 * the rest from the server.
+				 */
+				for (i = 0; i < ARRAY_SIZE(occ->cached_from); i++) {
+					occ->cached_from[i] = ULLONG_MAX;
+					occ->cached_to[i]   = ULLONG_MAX;
+				}
+			}
 			continue;
 		}
 

-- 
2.53.0


