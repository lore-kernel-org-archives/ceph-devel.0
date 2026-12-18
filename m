Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596741;
	b=D3WHE0kEolzQFkoUIOIyLHlhjXY3Jx85V/JQt/tfsxeJqHyEKMnpMUXFPazzt1oNaqYf
	 D1AZZG4wIOf6ezMAWbCTPGnyGD3RKf1bN4Nt5K6Y+yqJq3CbcH6jQfjAiBWNZ7k8dN7n5
	 3a+hD+//hdBsd8pC4YHG+eush4FE0xttkTEZK2ADRsj8Yca6mUWKcPBd6J3v2vbOw/bz9
	 ww6CWspf+G/mgBsKpmOdK6xk8IWReVhBBrilDlH/+GylEcj65FexXfmXZvGkl4lGlA4dY
	 z0JNApWBec/VM0j771y6ZfInZB+3bu2TdMUSqW7c4MXZsp62v+GwLtB92vCjHdjg4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
	b=OS2VGGEr0CXN1sHJ6BeHCBFrMT5VrVgVCWjtPNuFlgB/XH7/C1crw68Qh/Mw/N9WfXh8
	 2dHFHMiKeC/p+34Qp7gS6HuiF905wQBFww/T780o9cu2OWCtq2Rcdfqp+45Uu2IUbk6xJ
	 IbJcstNTB3h19+pPFQcETD+RvUUFgFYwMjZDz0c5jIg6PMGDr7kO5/wG2tpownnASmcak
	 RWwTXlunAWgXhvvSsHXgh1bROSstDCTnrDVK/tgSojCOmNjGfyCOsQLX83IR2IdTm5YBM
	 UHdztMAWAl0BhFXY+fWCRWW2aD0lWDIo9vm3wzQskHK4XNJArKlbiXU9UxYbBf6rKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=caWepACy;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4851B60A3812
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4851B60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=caWepACy
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11315965e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596740; x=1798201540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
        b=caWepACyrbhTbSeuV5Au5c1rzBR2itVUjS1M52N4+JUyNabWcYOM9XROEeVXTraYVY
         gaCeRVMJMb9LsNoXMW69UhT5tqcGm52cYp5kaY50U5eR6L+L6l4EoRxy63HN1WM+wCTa
         SzgFkEeV6xnV9okWSMoUL/CBdnIwlThdciVLdH9gFjiZpIjqPuEowTv4mHfj2iU2W5zW
         srw6ktrQ2McpmyzfFQMG4VGuQ+U5Zvy9Vez7AjU0EFKi6MS9sQ7hL9g8HgjfjTuqi7uT
         tKUzIv5Xo1DKFvOc6ZbKL1tPtJHFaIEk1ceAJ+LHTishZJyBXLcRiAxXbgrLCOZ8DpO+
         9zXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596740; x=1798201540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
        b=rpkW81lPKGaDp2IUpgmR3kvkdm9pqbzHH5I3xr0dAM/zR8ZhRbtOnjEgvLCrvoaghQ
         nfyax7/QIIX8SrbBSwwpCwRkQ6V7fsDmR/m/rOkP2/ExLIuTc0Tx8j9X/a5FRv8iPjeu
         dY8PPu95qbiPpHh03pLryC7uo+Vf2inJzVlnXe6QACe/dpz+vcxuZRA3SUf5eL0hIAwo
         M4/M+yusfmRYyRmrumgHt2lN4A5h1DwkNxSS3cffne4xH1nKmn8dfdnxlnAE++iyjiwZ
         qLAKoFRqo5k0JcXSnmYXouwDsZSPk9nnrzPIKRkgZD46YxQ9xU+fQuPG0e9AJlkIx2Tj
         95cQ==
X-Forwarded-Encrypted: i=1; AL+hErGEDnK7x6pj6ywopReqXoLHyAR2slU+11vj6R1/HWT3qfKbUYRJ4vMlSy71J2o+bFQBs19CV/3zb5YB@vger.kernel.org
X-Gm-Message-State: AB4q+uF18WebQ+byHspqc2juG5sjORQy1BspW8NJjPWZn5Kn2HHZYV4x
	Cnqj1RAfry9M+8cDmDDBNLoU9HhSN0laCaWTovOL0yS5TrSlwZF51X8qmihx0M9nu78=
X-Gm-Gg: AZFdTZc/1Mh8UK3BEuSpKrWI74NsM3qu+1LA+5XNwIeT/X3KzQiRMURHMozDwLGg+eG
	vd7XEwCKoiGCR62NooxlUDmW6DG0wIL+Xx6xyBYMeEznoF/6clvv1Jc3v8ofpPJcE7qbwWupv8x
	v2rNK5jA0ISjRQeO/gWmml64gpZQZ/EI9f4qrpSrQhgjYLB68YbbBMUCtfU9QjI6bjfEamorIAh
	IP9qcV00Gl//0C55/cu6yH3m75rj45bu+SwOYdrSVnkfIfDwml9kG1e4Z6hw0nS/wKDsPEsT1ax
	cInGRHgdD18WGedGU45zLlsJzDsd4FVVXl7AAtR1jE9Cd82UA44Fmih+DC59Elnro1eFpNNm6lL
	nciMcZtbKRGM7caup/+mYByj4Ybg2dDUTUmI5AZ9Hz1HB9kTMhd4fgA1aPZY9MsNAy3awIvE2Hn
	V7Sr08snDHYqqfh4wY+h+3EWoKFL04CUq/85AYieGzpjLEXMby8cVaN/K6Uim5qt1l5+EVtQ2Ig
	bwiolfQbYfCknu+eoiqcAHJp94Gg1MYWZwrpJAsIWf2WAqcDtfyk7qVqLySslLedTy7thc5UQwP
	IJA3PAu9cSmrkSOrmsLxyLFCLQyTCPDWKEFnzNfuZ5o9jzZsVJwSqHe/9WwDq7qME2efvzfoNUo
	Yx2PiXnzYRL5/lxJnhMOfHQtJlRs3AkW6mV4JyhYuxAGBhLW8Av0=
X-Received: by 2002:a05:600c:1d24:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bd9e0efd9dmr93196365e9.7.1797596739837;
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 09/51] ceph: fail the new inode if an async create cannot be submitted
Date: Fri, 18 Dec 2026 13:24:43 +0100
Message-ID: <20261218122526.3429257-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
wait for it forever, and the final iput() warns about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index d01ea72e959e..7f2e2f9e6722 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -950,15 +950,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0

