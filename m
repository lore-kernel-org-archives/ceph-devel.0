Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199744;
	b=gKMZTG+ssLnpmv6ww2bzbXTh3tFzEZiTH/O47QpuzU8hAp9RE+tvuaMfi1V7p1J+ncwr
	 f5ISu0K8X7bBS1PrFIcBR6Zu3zadiQP63UQ0NKDZppkxHwA/91HDxsePonCSHKiH95DOy
	 vK0VHMmn36A73t8Go4ET7cmwQ1zStA5cuRHu+LVJEee+DBoC76OQfHBqR4CU2ZzxkaOp1
	 BZxcunJDGPbObsbBEcv5ooQ/PEHyygwk0RRoB6BPlMTmdCpFqckYbrC5Z+1QKHXZDINeu
	 WP25Tzu4FA5ExYxY/LTGq/k+ZjQgTRtsvPyNSgQ3TxeuXWsBwkvlyj/ZlqmXdFIv5nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199744;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ccZYu+PXjJOMHN4fN+dRjtwssFt4+G278w75lAgmuSg=;
	b=KQs9uXfr6e/ruN8FPhsTS9tr125wDL6uKs2BCElngaCOBooLzOEYsehTzRfqIWIsfHsn
	 gM6ofBI0co4dK99hRRx/uMuA44SjTQ5O4es/ysbv1ZAeDEqY1cRC9aaY3ajoli8+hTAig
	 dpRxqBZvQsPf32LZdQQVi7AXpl2XUfVx8YEY6wiXXZp9J2vQOgKUwA5fA1dqsPnDCrS/N
	 8cF5sbZTnZ2tYSU/NQ7obeZwc5mJd49wKWaaBo3x3D+FYUbz5Md6izsbF83VKB82sr5Xh
	 1keBK2uyvkOeCJUxRE2u5DCgp93ZyXIj4uKxiaVTswtrPb4l+8GGIk8OfuMR3QoA5Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvCGEYQO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC74C606A322;
	Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvCGEYQO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199744;
	b=qdNObZxdhhQ1/TepN+wtzCNzMT1MRM+/mwe5Ep0LnzKG6jYlm6SXalmxU2cktwwHBX4F
	 m4yFElwzNOpWx44QrL+k3RdsPRnGFPeKE59zAgbujYDJGCvOSRjDJCVXF34CEeNGOBZD5
	 EOKVQD6bC1HpavLqOiTKfUeyo10KynpXlVByOK6/UymNvohW8t6N4v/xOCa/fyt1CAeA7
	 41U3gN5Yw80K/rN+6eVbHNmxkxzHi2dM9PKWelG/iMK7aLWDG0Jewgp12yJA1ZeExY+co
	 6e1zphnVydvm26B7micG/LhTinRciQPJYP0cHaN9/EZIygREjbPTAX/4yBt4qu2ddUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ccZYu+PXjJOMHN4fN+dRjtwssFt4+G278w75lAgmuSg=;
	b=XfXlas/VUZPu6KP/ZBCH6FjZw4i/g+NMurL1712MN0yhY2o7Jx246UpjrZ0pe6+jiU3O
	 wdOh+l5z+SKXU6ekrvlCYgdp2TgJS6SDxJ1F+c87xoZkDLyAflGtniTq7GHRB8uAgoZdY
	 qe8aln03q29MiiojgpydaYBpaZO5wgVtjhy926WXBi70DBWVGKucWbWSUiwnsLRxhSrLF
	 /+x4pZ2ocfqGhytbhiR5h/oPZQNEfRFZYdgKjSUFADg7KtkDdMGisU19HU1wXxopClHQj
	 UZ8DqijUhxliE4QtqSnC7jwG44B/dRO6i1bBwphJsm9TsMIf8MS0r3YK4d9WqRtPTWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CFE71F00AC4;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199744;
	bh=ccZYu+PXjJOMHN4fN+dRjtwssFt4+G278w75lAgmuSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jvCGEYQOmqF+seS8UWWLaYfrvxwKpPQcWB17QG4ixp2ZI2j+xDczyk7IdqDNlKoiO
	 m+JEu26QG7GUGrr2+B9HmASCeALKDHmeHrvP58rGRE0/wNu6hX3I7aRUYMy9ANR5av
	 nHYoHsAUfU2sqPc0mYkXFJ98wS/b0wZDcqmPjtsDy9a3T0Dlz6BUQ0EVYlhmGxn3Q6
	 88Fgh0I2A2FKI8eDDZtQIfnMNLr6tVaUG4OJnj7keqRYv07XHDQ2/Nr/wItk5pmqM5
	 3nRxKlWKeTnuyLuZ/rx5MrxJS1gM5Q2mZw/tBXA7J6pBUd84MvGEaQNQ/9jBTLRAzp
	 1tBJBjCb7v3uQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC2C357958;
	Fri, 25 Dec 2026 11:55:42 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:33 +0100
Subject: [PATCH 07/11] fscache: report that a write to the cache failed for
 lack of memory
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
Message-Id: <20261225-cachefiles-state-v1-7-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=1275;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=2xyATCaAS9eTme4fgw5ZlSv2fY+IBWGw8o3gmJuPtFQ=;
 b=37I7Zm4vin7PwCpX3JaqSriDl9whEnFwnsyrdry1Z7Nw27VKgufaGWV4VdL2tWjtmNEuuNWy+
 UX7eyMEVjJZAOPRJ/PwxzmZUbXEPt7qGlQfIHuqg35A1VnaKPTm6XUL
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

If the allocation in __fscache_write_to_cache() fails, the caller is told
-ENOBUFS.  That means that the cache doesn't store the data, and ceph, the
only user, ignores it.  But the cache may have older data for that range,
which is returned when the file is read again.

Return -ENOMEM.  ceph then invalidates the cookie, as for other errors.

With the allocation made to fail while overwriting cached files, 8 of 8 had
the old data when read again before, and 0 of 8 with this patch.

Fixes: b6e16652d6c0 ("fscache: Implement higher-level write I/O interface")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/netfs/fscache_io.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/fscache_io.c b/fs/netfs/fscache_io.c
index ea0b11807034..aa06f26bcc7a 100644
--- a/fs/netfs/fscache_io.c
+++ b/fs/netfs/fscache_io.c
@@ -224,8 +224,11 @@ void __fscache_write_to_cache(struct fscache_cookie *cookie,
 	_enter("%llx,%zx", start, len);
 
 	wreq = kzalloc_obj(struct fscache_write_request, GFP_NOFS);
-	if (!wreq)
+	if (!wreq) {
+		/* Not -ENOBUFS: the cache may have older data there. */
+		ret = -ENOMEM;
 		goto abandon;
+	}
 	wreq->mapping		= mapping;
 	wreq->start		= start;
 	wreq->len		= len;

-- 
2.53.0


