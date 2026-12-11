Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971801;
	b=Cr06ZIxPAvDjyTun4gMUHuVAcmgkGREmMv51KOQMwtSueYJPD+3JIL+CVx8ZfUHuNmRe
	 O5LukIBoKvVoFr3FU5jmtusrK+333LgHb59yCg/IHLS2XANlDg0kemwIwT+s5P13ZuUl3
	 yUSQek+cLtc0qtsLAhjh5Jako3clG7e/rsVayobGnWmgaAq741HH0DZ4bt7mOey11YLt+
	 iKASRcEEawP/b3HXqZZD0/wjDLYvuqdhj0lzWAJdedPKl7BYPbB/0zdTDjX4zjTHFnXly
	 DTiaerv2vYnLnivs8+78/hli5BUzEv2K3xbiF+bmEYQ320rDR4d3xZ5ZuAic9QWIwBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0kD4cdQD0wEYLvoG6wcaFdqcAasLpb+0JLe317oMWKE=;
	b=oRd2uz0IVcG98ts49+OdYWuI8lf41JwdnG/fZMmDR8qXcGQlwtiawfNPwL7JgvFxFG1J
	 EfNyTjV8RTFzU9mJgY/ltz/sJHop98oR2v2XXMHcnwm9WztshaYOzCj0Rq4W3pdvup+Rh
	 a0PPbu95ukBK1fXJ4IWduYIzK59cRMOsJoemgrcAsi8RyZ0RI8PkH+P2sqSVPAHtdYgoG
	 oeEX77DGoSKAHPPSIYWgKFS+JLeDRU91ujZQeqHJEjC88IanAY0GK58uiB100QkXZVNQL
	 uKIAI2w7+5VspHoUfnpIHMyJGY7NfWtCGL2FJVWCPHU5tdvARfuMhfLCseVPPLWbLRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRP3aROe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97666606A6AA;
	Fri, 11 Dec 2026 06:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRP3aROe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971801;
	b=RjLiEd9YZ60ECTYaywKNVtl43PPr+HM1YyCCc5PCFM5z9NaK0aYW7w/p0p4OuAU0inSd
	 NjmBY738wzzHcZrUc3XCfzJ/gKyIbz7004ASVnjWpqgN84OQyv6pIux4h6LvwlpbiSg+O
	 9/iU8gCA8QBxP6ETDnRrIG2kXpuT1aheATGdy08w/XGUmrI6qK+YRwDlWUv5mjEmsCyAN
	 0CMkkCa2xJ3BPJaceTqSWa3WdKEcdzFXoFlyz1oCQ1VFa7yctFLGzT1HdTdcn3hQznaop
	 g4h0oQMgxUlKKb8DZ5QbTd7TCAF1WCiwZUiwggZtsOjJ1MjPGcJzbhLyoJT+Dd67MLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0kD4cdQD0wEYLvoG6wcaFdqcAasLpb+0JLe317oMWKE=;
	b=BMMkWySnhj/dPiuRQ5VOSzOz8lgqovdoK0PJ1RQty1z98GWw8yWd8vecTD9DhEZoRS2k
	 8xAVoryYQYffwQoRlUpmHflJeRcQ4vwuT/9IArJIm4qZQxemz3sKQ9SJu2LmQTW1LheJC
	 VPfl4bdUl77TakY/QYxMK+FYwG2/KC80bnjg+EedfY9M1TUhwOV5W/RbkGt9ZftO1TocH
	 /1KL5bqQB76vWG+7nfjA2b/fwOW5wjfT/AteEhONdEO3yDjeC8MMO7UZEvY0fkHeTlFdO
	 T21/3gDNHefZfgz5euluj6vWVrtlVbt/Ls4N2gTtvp/c8PhwYthBB/jQMXNiuK4N/dQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 082CF1F00A12;
	Fri, 11 Dec 2026 06:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971801;
	bh=0kD4cdQD0wEYLvoG6wcaFdqcAasLpb+0JLe317oMWKE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kRP3aROewHZNoNH4mHXPT+oANps6215Qm1X1vGuTGTJjpjBQk7ZmDRKQFEnHhFrEU
	 v54jOMD0XLwfkdmhBCJnb3tdvVKqqKThHLVbsHe5UnVxllDlUlPo8RnYccbN7O+quK
	 v5JKBiiEsynBGEjU+WIgaH8RN2CR8SiwC0iQiE3US7T0mLxLBmgHz5TforlQoaJMyP
	 8s+2X+C2PzrUlITXTidi8vobACC6K+ACCbu78u/nno2pf44GxutPeIQAeruZ1IYI+l
	 gj20IOK76rx0mxOPZOFaoZMMGgyYqPMP7JGK0UfRgM0kyhWc7ovT7FP9weJAjZHKcc
	 XUjIfjv3KIHyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17924525A8;
	Fri, 11 Dec 2026 06:49:58 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 07:49:53 +0100
Subject: [PATCH v4 6/6] ceph: write the dirty folios back when Fc is
 revoked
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
Message-Id: <20261211-ceph-append-excl-v4-6-33158ce731d2@clyso.com>
References: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
In-Reply-To: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anthony D'Atri <anthony.datri@gmail.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971794; l=2511;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=RTR4Hnq4ibQwkOBGT2+Gzqbz/SKJeGZ9vxJrnVwzMi0=;
 b=yy5yW/ZgWsVKBu2xbJTg1AsBPKb+hUbefgGbaxQOpSmIdOZWrRu3Y7vRrF/18afER/2g7DS9g
 GOpdvw/sk9BCubYPHHpBOg+24YoKPD5zpu2CCBv70a5gV73zhm+v3xK
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When the MDS revokes Fc, ceph_check_caps() does not invalidate the page
cache while the inode has dirty folios, and Fc stays in use for as long
as the page cache is not empty.  A revoke of Fb queues the writeback of
those folios, but they may be there without one: a store through a
shared mapping while the filelock is in MIX dirties a folio under Fw,
without Fb.  Nothing writes such a folio back then, and the revoke of
Fc is only acked after the flusher threads got to it, up to
dirty_expire_centisecs (30 s) later.

Seen with the O_APPEND turns of the previous patches and a mapped write
on one of the clients: the filelock stayed in SYNC->MIX, the MDS
waiting for the Fc of the client with the mapping, and every writer of
the file waited for Fw.  Most runs of the test below stalled like that
once or twice.

Queue the writeback when Fc is being revoked and there are dirty
folios, as for Fb and LAZYIO.

  two clients appending 64-byte records, 1500 each, while a third
  process on the first client stores a byte through a MAP_SHARED
  mapping of the file:

  | version                                | runs | longest write()   |
  |----------------------------------------|------|-------------------|
  | without this patch                     | 3    | 30.6, 29.8, 0.2 s |
  | same, with dirty_expire_centisecs=500  | 3    | 4.8, 5.3, 0.2 s   |
  | with it                                | 16   | 0.17-0.60 s       |

No record was lost in any of these runs.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 708aea5318bc..c4a8cbd08fc9 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2526,10 +2526,16 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 			 * LAZYIO is revoked while it was covering for BUFFER
 			 * (dirty pages exist, but BUFFER isn't issued), and to
 			 * Fw kept for them (__ceph_append_dirty_caps()).
+			 *
+			 * So does the revoke of CACHE: the page cache is not
+			 * invalidated while there are dirty pages (see above),
+			 * e.g. those of a mapped write without BUFFER, and
+			 * CACHE stays in use until they are written back.
 			 */
 			if (S_ISREG(inode->i_mode) && ci->i_wrbuffer_ref &&
 			    (revoking & (CEPH_CAP_FILE_BUFFER |
 					 CEPH_CAP_FILE_LAZYIO |
+					 CEPH_CAP_FILE_CACHE |
 					 (cap_used & CEPH_CAP_FILE_WR))))
 				queue_writeback = true;
 		}

-- 
2.53.0


