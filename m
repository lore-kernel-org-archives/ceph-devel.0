Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679267;
	b=RgghnlcZU2h9wHJ9Tb9gHUmtukbb1KIaPxeVS1UxtVDx8/BDYO14Ul2/94kAPvz+A8ZW
	 8N+lWoK/jSmqtpLSHYKJZGkeT6nQXp6Hk0sdGxFmvFNsugdfYfqAD6XHJXwMmuYAL56pu
	 r/d4oyhtijqqPCi92EIl05TMCkdpbwBFsBu3RvvXRPmuVnPhiYmfrP4zYlFMFOerFF65W
	 vDjtvLMfGjNqlnFkaA5iTPlDZazmsLXTp3JAuuGBPCc+vBSGE/TI7Wnoy1v8HOsbFH9M2
	 KEZjQkJQS4DT1qCRK+OTbA0N3vgsogCX+XIbcnpz6891bYQr8LNKmTMrPBklQdv2Eig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679267;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b0bxbgFPIewDhGYrUkUvmoiWoAi+FFqhDzkdgb4qiEE=;
	b=3+ptlhVMbBkiX78psb8w9xmp2We6DtHKcvRAeEB0fwQ689ApGrCv4ujtJOVhOCZKebVl
	 D85rTwGFb0RegorzeQW8/ariEgcJeTK/u6HCkE887acL3npF9BJr72nAZkWGqrtnYrVF7
	 pCH3kPhlF9UdFONiVe7D4QjfCUnMHN8XEqYx9PRshJ4pwZhOPxs0r5rVX9AkmyqAaWRBu
	 CwjgkcSrTd2yzizJKaaCBi/X+zXRtxUcS6pGeQP8Ijh/jGbsQn3o8KRVAd+DaHm2iSHpo
	 JtfzKYMB5TTYlY2UCQWs+DC7pctXDXiVEQsbpNAIqanD4+u4Piq5Xzjrygn3DegDvbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzFug+Si;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391C6606A684;
	Thu, 31 Dec 2026 01:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzFug+Si
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798679266;
	b=bras+vSdXu91MgEX+xHGhrxH4CRIohmHAqcGnxk4Gc2FVoEgjju+ZHUGGfchAbG59wI1
	 Qx4eMkErlNnrID6fO25SZLsArwEw9I35Iesj1IHQKoguSVwwBfk58yMWExXFJ2vmPn2uf
	 YzIZ1F9KST4iH30E/AI523iqPPP7oYm6t8nl2EHTWyZUaLo95H63q1DRtal2DgJ8UNtkO
	 A8Hito87QDlmGbEEuR1FIYRQQyi+vTeZUoN8YF4Gk2ovLLB/V0xWzg+PtyGPVtap+OyVe
	 yBfqlb2Cb8BltcpIdVdqNbKOkVpMshzhYfWrFs94wSmviKbRm5BUZy3BnhDRI3v8G9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798679266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b0bxbgFPIewDhGYrUkUvmoiWoAi+FFqhDzkdgb4qiEE=;
	b=x8LOBoZwsF0PbF5W6OvuujlJKq0I6TWCUpfiM2/bn5bppXNaNqHf7l3SEp+WrGRebBa8
	 rGQi+mI5KssExnKp2cCKTU+6hQPCfKo+FfZnZUHbPNsuoNEyfOTmM3ch3juCSfzQKPJg4
	 5RFk9zDV6MkFX7WAVzrFadOyFkSkHTfU8YAFuqGtwGpITo2FITi97UkuykjoM8gZKQFrk
	 MGwWNUoi5DAQPGfCHk4RJWrSuG6r6EXixUzNoysdEaqX+xdsSjUYLQ94fSzbf+hlxR+hJ
	 vLFWT7ZkwripwmdLk6qrfzLgTREQqNDOlUjtC1FtWyl2alC5brsNaZLN1FIs8ACGmgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 419981F000DA;
	Thu, 31 Dec 2026 01:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679266;
	bh=b0bxbgFPIewDhGYrUkUvmoiWoAi+FFqhDzkdgb4qiEE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DzFug+SifabbmwUIszXrePyREUzi4gco+qtRSBGSDNY38de/VtdRWsxGT30LTjeIC
	 j1wT9bUk6YQIqbMzHY2ThvstnUHVVug69RSE4TYm4Aa2+aq49OS9ePAeseLgOyz/Ie
	 P+fCQGAG5EqDLKmvWdUZVCLHchHNocf7RSaCrgLO5XJJPr+tPVeZKo2SDU1aJAuC3p
	 YXiqRhK+D40xohiIMbLuerqzW1CDmpPUqH6loKHafJvm3RC3eTP2VE2JYeIFs8NO5s
	 lo9LmxSYcQQQ3q41w6kqxOn1uAsAMwnIkOkole/Skefy3Xm23rqaj17OjCDWOSNiHC
	 7/pMNCq8OEdHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95E4458CFB;
	Thu, 31 Dec 2026 01:07:45 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 02:07:40 +0100
Subject: [PATCH] ceph: fix error pointer dereference in
 ceph_handle_snapdir()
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
Message-Id: <20261231-ceph-snapdir-errptr-v1-1-29fc49c74299@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCMBBG4Vcps3bApFAvryIucvlrx0UMM1UKp
 e/eqMtvcc5KBhUYXbuVFB8xeZUGd+goTaE8wJKbyR/94HzvOKFObCXULMpQrbNyjzGfEeMQThd
 qZVWMsvyut/vf9o5PpPm7om3bAW0VQvl3AAAA
X-Change-ID: 20261231-ceph-snapdir-errptr-3efd8ebb6a79
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Dan Carpenter <dan@pereq.eu>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798679264; l=2244;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=YxyoecZg1utsQlIXxBIuzMWsA3Cp9bNyEfm1fYvPoFs=;
 b=n/Qyq/DC7Qa+yjP2VpsTka7mu8rC/VNcTrqbjwyKmjU2/YjFId63IwQNqiO/cfPE+NKGLwNRk
 9KDhvSteTx9BmQZHPRdEJF9EokhMtsOASMphgYwCryGasYIVtSMSmX7
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_get_snapdir() returns an error pointer on failure, for example
-ENOMEM when ceph_get_inode() cannot allocate the inode.
d_splice_alias() passes that error on and the callers check for it, but
the debug message in between uses ceph_vinop(inode), which dereferences
the error pointer when the message is enabled.

d_splice_alias() can also fail by itself. It has then already dropped
the inode reference, so the inode must not be used in that case either.

Return the error right after d_splice_alias(), which covers both cases.

Tested on a KASAN kernel with the debug message enabled:

  case                                  without patch    with patch
  stat .snap, inode allocation fails    oops             -ENOMEM
  open .snap, inode allocation fails    oops             -ENOMEM
  d_splice_alias() failure (simulated)  use-after-free   error returned

The allocation failures were injected with failslab. For the last case
the call was replaced with iput(), a delay with drop_caches, and -ELOOP.

Fixes: 38d46409c463 ("ceph: print cluster fsid and client global_id in all debug logs")
Reported-by: Dan Carpenter <dan@pereq.eu>
Closes: https://lore.kernel.org/ceph-devel/azT-VdZfKlScuxwQ@stanley.mountain/
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
This fixes the Smatch warning reported by Dan Carpenter. The error
pointer is only dereferenced when the debug message is enabled.
---
 fs/ceph/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 08030007c26b..d104f8d6b0ab 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -746,6 +746,10 @@ struct dentry *ceph_handle_snapdir(struct ceph_mds_request *req,
 		struct inode *inode = ceph_get_snapdir(parent);
 
 		res = d_splice_alias(inode, dentry);
+		/* on error, inode is an ERR_PTR or its reference is gone */
+		if (IS_ERR(res))
+			return res;
+
 		doutc(cl, "ENOENT on snapdir %p '%pd', linking to "
 		      "snapdir %p %llx.%llx. Spliced dentry %p\n",
 		      dentry, dentry, inode, ceph_vinop(inode), res);

---
base-commit: f5661c82a09311edac82bf05f08d74b188e8fc2f
change-id: 20261231-ceph-snapdir-errptr-3efd8ebb6a79

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


