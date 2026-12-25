Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199745;
	b=xa4gK20BgCy0LPdq0R2mKhiAQDsbWF7T1Ibtvo+4rUW2ya1iXtJ1OPYkJDxMHHYeHNFW
	 Tdl4kl+hv+xDj3Nsk5lGYJxMKPmr4FVs1OuN43mSr783T1wKMg3Q9RODq6bfJkYAneg2N
	 zf6EnRxC1R7CEX35YFDj28ZXvaejB2rYTrfESaJl5cLnIq/nhjmvs19iLJH4SKCPS1xJr
	 ttOR7h5aXMyRpsodjK1yYOL2wtlE0GnHpZHRRYddBS17YElq5rS34cGVN5pJJoe42nS36
	 vePGAv815zxo7LvkWD+rg98pTV/QBDzw4sMylF7RhAidhe9psc0P0DZTye+GlbQ1jKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b+4nbG+t7ymRroq+UUSmH0A60F5tLakHsiFqcHzFafk=;
	b=aRa8vP1y0sD3yKJ4JzebNnzSa904yXS+8SpYkDy8pKzUv6Y2lN/P2DvvGIyxTS2YgoEt
	 Z76h0kbhXH3b3AqTxWGKEioQQCoP1qD3+cHvqvX7zyhMIrieQ4GQcK+EyUn/2QZM0Rhfh
	 Xbjxwn9ddSlnuAV3xUsStLGtf5OOLSvBUAhPl9J1WKUj+3X5xcJFWrPzCJ4pTrxBORRR6
	 SUhU6GBRWLL+E8E/FB3PnpkAa4Bvg2W1JvpyTirU9pPjRIhmihVeB9mXb/bSoRv9BH2X+
	 VxRnUBk8QXoznGd1rrKO6023nP1Wz7whlLIH3qMuAhpIEbJqDyJ5RDb99AN/KxBDH+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PonyarOh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437E060A260F;
	Fri, 25 Dec 2026 11:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PonyarOh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199745;
	b=oOTG/2g/L4lWSRtpf+XKmmKRc9VLVpZ6xuhnpRKZ1yhYlPdw54r/ol0WmAcX3pwai+zq
	 aXxdzxPfLir8QSCNxbqJWiEfSPr/Di7ZEzCGF0KRneqzfYH4VbcgO4HgfFVTYU2bH+gFA
	 ax5486ns9HjLOkibtq8sKWyBYnddJPtKNuZLbmmHu1kZ9GG69YX7rj4NoFpyC+e10YfBf
	 4ma5ioix4G+sbSheNokc7HWW69cjdcYQT0ZxFWY4/kph8LtrXwinK9jp6lEFZtGOdtcVF
	 MqxBdeoYQybiuUbfFXb49+uh74+ZTBygy2APmhUHBQmLCt5b0rTMVvEVeYXdWL+9/KA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b+4nbG+t7ymRroq+UUSmH0A60F5tLakHsiFqcHzFafk=;
	b=tCftwxof+hntoa9PHKM3zn/sT43CvJZaLGpU5uDs+wtgPUWkG6mvloyvzSesbOS4S7AH
	 3drenA2gh9rZShDoLhP2Mie1RcugFtc0g+wFY3g1ah2Y5fdUZvdGAxOkNBe8xXKyYqWgq
	 yafWUeIioFqA0f/+d0/8pOpGEWeYFyVirR9lKhyx5nKKrOTrhWniYlkNqOXeUQs/aI88O
	 vLjRjpyt3FpduHbf/wQQm9Uos+yJ3vfDgb6bElzLm3N/7mIBeSjpcN3I9ELoLsw8IyyWj
	 Qr/iBYCGJzUKJyoOGG1Mqlm0t0ZmDy8D4JmqzpfBjxssJEVodtcl2fcq6bAbTSAFgVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C0B31F00AEC;
	Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199745;
	bh=b+4nbG+t7ymRroq+UUSmH0A60F5tLakHsiFqcHzFafk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PonyarOhPehARD+Dwcam4r1UlCpVf+e3TYQ1+e+1tcXItc7CAy1+txar4mGhtq1wM
	 3M3RT9tWBaXlM7t9Gv6kqmXOXwvNu2Ff32nOTn5rldTPAAL1K0CoAIDsQ2I3n5oh6e
	 kbGKXo0MWZY6FnA4oCAxcl8FM/Ol4AZFZs3QNRlZkjnbTLRXNZrFTG2njx9xJS6zbm
	 xhibCArEdrtbHbHTp+hUT9N9QRd7NRmDBjvX9a5pwMaLY5w9f8Blfb12iIaBRFjg6q
	 rj9juy6vdxztKXk+NpQ+5JGm4vpS6OyzXe8K3vqhaT3NYI6HhOX9tKI0oSzjj/YQif
	 i9du5rVdQSvGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C537057965;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:37 +0100
Subject: [PATCH 11/11] cachefiles: don't trace a write request that was
 freed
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
Message-Id: <20261225-cachefiles-state-v1-11-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=2587;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=6IjwuruVkwYyZ4J7WaK3Bri1m4Zfs4NIkZQmfNRz35g=;
 b=eFe1OIm49cEDaxlodIzFqj3XEH/l+QkKirJoBEzitqS1t7fzUOggbLSpwfMQrylVQev8KE5qA
 s9SF/CtnXdqCDOMj5TBPMBPju1ljB+U7DyIlgK/hvmJvtV+uDfEJg1n
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

If the cache is no longer usable, cachefiles_write() calls ->term_func()
and then passes term_func_priv to trace_netfs_sreq().  That is wrong in
two ways: the termination function may have freed what term_func_priv
points to, and that isn't a netfs_io_subrequest if the write was started
by fscache_write_to_cache(), but a struct fscache_write_request.

With the netfs_sreq tracepoint enabled, a CephFS mount with "-o fsc" and
the cache being withdrawn, KASAN reports:

  BUG: KASAN: slab-use-after-free in trace_event_raw_event_netfs_sreq
  Call Trace:
   cachefiles_write
   __fscache_write_to_cache
   ceph_submit_write
   ceph_writepages_start
  Freed by task 9717:
   kfree
   cachefiles_write
   __fscache_write_to_cache

followed by a general protection fault in the same function.

To hit this reliably, a delay of 20 ms was added before the write, and
cachefilesd was restarted about every second while 14 processes were
writing.  That crashed within 30 seconds without this patch, and it ran
through with it (58736 writes, no reports).

Only cachefiles_issue_write() has a subrequest, so check the state of the
cache and trace the failure there, before the subrequest is terminated.

Fixes: bcb33f79e15d ("cachefiles: Add some subrequest tracepoints")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/cachefiles/io.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
index f96e5e6e04e2..0474e274485b 100644
--- a/fs/cachefiles/io.c
+++ b/fs/cachefiles/io.c
@@ -388,7 +388,6 @@ static int cachefiles_write(struct netfs_cache_resources *cres,
 	if (!fscache_wait_for_operation(cres, FSCACHE_WANT_WRITE)) {
 		if (term_func)
 			term_func(term_func_priv, -ENOBUFS);
-		trace_netfs_sreq(term_func_priv, netfs_sreq_trace_cache_nowrite);
 		return -ENOBUFS;
 	}
 
@@ -634,10 +633,16 @@ static void cachefiles_issue_write(struct netfs_io_subrequest *subreq)
 		return;
 	}
 
+	if (!fscache_wait_for_operation(cres, FSCACHE_WANT_WRITE)) {
+		trace_netfs_sreq(subreq, netfs_sreq_trace_cache_nowrite);
+		netfs_write_subrequest_terminated(subreq, -ENOBUFS);
+		return;
+	}
+
 	trace_netfs_sreq(subreq, netfs_sreq_trace_cache_write);
-	cachefiles_write(&subreq->rreq->cache_resources,
-			 subreq->start, &subreq->io_iter,
-			 netfs_write_subrequest_terminated, subreq);
+	__cachefiles_write(object, cachefiles_cres_file(cres),
+			   subreq->start, &subreq->io_iter,
+			   netfs_write_subrequest_terminated, subreq);
 }
 
 /*

-- 
2.53.0


