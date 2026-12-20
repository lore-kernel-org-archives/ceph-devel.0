Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797761557;
	b=hjn0b6kxjBoiu0XA5nkn0nr8lDwiK2Dj+ow/DNlIyiDW35oE2xFjNbt7m6G2Z4hA1opw
	 fUQPAE7Z/CW6JlrZrfji2uzozSeq2zq6918e5oA6DGYWYKojxk3RReQX4hPtZIGUUmuqC
	 Z0aCc/3sGgi/IA11uSwEGqWg5wsJUzp/s0iqqwW1DtjCKkvkZNa7GY2J9vrIL8OWk4w3w
	 DOX1MDPex6q/ErZvTB3d8CGt4900JAHMmV5bsUNYa1FwiagWDHS1+PkK7UhKyLng2psYp
	 VGEJ3hAPbnW85I5hlCQ7n8UzhI2xY+pE4akFgjay1terNUvOn79Yy2UUWJ5V9AtBijA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MDc5LcoAXo8R/paORCiix3Qxd9d0xTWiiYmmYw2PmPs=;
	b=FBxpvXcSFxRcLLcBqAP+B3Cnfe+2kXBCaNalU5OF4Z9HDKQNucJWMxLN6zHTPb3u3OIi
	 TGjVf4us8qSCn5ZWmvVK42ABRONE7lnEqZBQmF3LGSmGz3MhA0ehGLKauBT9UTT3gHL/Q
	 0R2vZPP+bc7+9Wj7fmEO2bdAiX9/e+474JqCIKfaAVONspKWKzwyuuLFiBv4li1L/D5dN
	 cYRLvYO3m7GrWo2Wuqdx1H2P7JAxARZWDQE1DqVcnN27KAbWvNcXyyT6QdhSwCksUYxgE
	 HIvtRs9UVgqqRenMtUTAHOZIK0IlDRMNqH7484+3bj1P6SCMo4h9RLag+hl/S9vhEPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zj+WwL1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED2D606A325;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zj+WwL1W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797761557;
	b=EClLVSBfPVy+svtply6C5BamltpVX/HQUgJLI30KtbP4F2mBlee4mTnXAveFghEB0dWk
	 pPXFGl1AdsAS90Lb+8r2NM8sej27hBQDp6dAPZ8//pbhkg/wE077yYO426PczBz+sO10c
	 5FbS6HITJbesB5TcKLn5BKLsv6t4f2C7GI/annnnfsAaRBdcuW9f3fjqjPNfcN9ZxTz6f
	 h+oGmTVLrYnVUQW5WeuxapmNk6W1giao0p2H8YRQEOWoS6zya+Oi90b9/YWxt/Uasvp4O
	 gEc7D+h0386oH8XjZoKzTrxx/LajRpZlWQkPivkN+cYCtNLerOdUStg6GkLNsSwqRWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MDc5LcoAXo8R/paORCiix3Qxd9d0xTWiiYmmYw2PmPs=;
	b=KHUQ3LiOooxk57z6RxyRpzPqP5Ldi1Y2VJA3lreEWHVavZHOXiIfK75aNxd+0L3q2gnE
	 LReplL40XjQtFo6yu6Fhoqi0PURpCDH+ANPJJSofpNnCooJgktctkItW0LjTK89adLW+F
	 yLfkVC0bJP+v3apdaGJNufbXLxNjKMoBlCHdRrRm1YPKwy3fPr6e77p1qhrUYw15AC5/l
	 tOGpjNj9ROTEpV+gXHsmSF+Iq2FZcOBSxnm7dbMEoEkLGLcE5xwmFEB5XSeYoz7UW2MPa
	 PNSUSb0ajA0oTwy2gmcMz2vDbhJgCvNlU2W1VT5NqTgraugCt7M+7KrrRqLpy1ddhyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 690961F000DA;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761556;
	bh=MDc5LcoAXo8R/paORCiix3Qxd9d0xTWiiYmmYw2PmPs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zj+WwL1WiLPL/wAnfb87fxKIYUl/k4WKVFHhVFgaxGx5fzOMl2S87eD65cwvZzMG6
	 /BfbpX0n5ZcYQVfDp9+bUr6V6cC+OZ+kUbEJec1qEN81Z78xqr7RSDHiaePlU6PFD4
	 qxKTQrJ54ocKfpsyWziELGGvF60cKVzUUTcVHkXjKPUQIQUjMgnjNqit96BN2604bW
	 vka+SXbRnrRe28DYnCB79HGRrQYHjqY1OwJqrkyMZocIh5tQc6TGeHwFzrP2v5NLzL
	 gOPGjDC+nO0eof+Zrc5KbPW9LQ76zY10zgFU4JHKsHSeWEO3Pjw7NWAB5kH2eCbr48
	 tWcH0sgHZ6BLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E665755C4B;
	Sun, 20 Dec 2026 10:12:35 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sun, 20 Dec 2026 11:12:27 +0100
Subject: [PATCH 1/6] ceph: initialize i_fragtree_nsplits when allocating an
 inode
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
Message-Id: <20261220-ceph-fragtree-leaf-v1-1-4e07e45bd766@clyso.com>
References: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
In-Reply-To: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797761553; l=2374;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=LWrtXiH8zBaSdpCrh58SkvH11L2H/zEXt5awD03U8yA=;
 b=EmwlDf5OYaRuZ5mK76hy6jiweuQ8zhk/pxatnTy2a1jUBGFKmPKLSQR6hfHFUZBkZTiimVJ/n
 vwHtUlDxMTlAgF7vEQy972dyg/y+Z9Ru9hqCR7P8RNVDfjb2pgMB8hU
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_alloc_inode() sets up i_fragtree but never i_fragtree_nsplits.
The slab constructor does not clear it either, and the field is only
zeroed in ceph_evict_inode().  An inode allocated from a fresh slab
page, without init_on_alloc, can therefore start with a stale non-zero
count.

ceph_fill_fragtree() compares the number of splits in each reply with
i_fragtree_nsplits to decide whether to rebuild the cached fragtree.
The rebuild adjusts the count relative to its current value, so a
stale count never matches again, and every reply that carries the
directory inode rebuilds the fragtree.  Each rebuild can drop the
leaves that record which MDS is auth for a delegated dirfrag, and the
next lookup in such a frag goes to the directory's auth MDS and is
forwarded.

Measured on a 7.4.0-rc2 VM (testing 52117d176e39) against a vstart
cluster with 3 active MDSs: a directory pinned with
ceph.dir.pin.fragtree is split by 3, then each fragment the first MDS
holds is split by 3 again; 1000 files in it are stat'ed from a fresh
mount, three times, with dynamic debug on for ceph_fill_fragtree().
To make the stale count certain, "without" sets
i_fragtree_nsplits to 0x5a5a in ceph_alloc_inode(); "with" is this
patch alone:

  +---------+---------------------+----------------------+
  |         | forwarded/requests  | ceph_fill_fragtree() |
  |         | pass 1, 2, 3        | dout lines per pass  |
  +---------+---------------------+----------------------+
  | without | 437/1440 435/1438   | 1846                 |
  |         | 436/1439            |                      |
  | with    | 6/1009 5/1008       | 4                    |
  |         | 6/1009              |                      |
  +---------+---------------------+----------------------+

Fixes: 1b1bc16d66a7 ("ceph: improve fragtree change detection")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..a81598a7f76e 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -660,6 +660,7 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	RCU_INIT_POINTER(ci->i_layout.pool_ns, NULL);
 
 	ci->i_fragtree = RB_ROOT;
+	ci->i_fragtree_nsplits = 0;
 	mutex_init(&ci->i_fragtree_mutex);
 
 	ci->i_xattrs.blob = NULL;

-- 
2.53.0


