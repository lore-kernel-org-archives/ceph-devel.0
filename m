Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839553;
	b=2KYzF2CBcoAD88FLIBsCL6GbycekoWiDIkfAozINzIqTWBbU3ZACUQaMV+Li9nW+u86U
	 L/5zW0Nuh3N/VC/gRxFruak/nV/jFz27IX/RQgN9bkD8lneZ0/d58SzN9pLV0/pJpnM22
	 JBafcgkBS4CzS73FvkeNjTaNuwrRyuzBXwo28vUWc8VrWddmVtFX84Rsx4AloEFGKM3RM
	 AeBzcPVxjEzgLl1dFyhkYB9IU1KoZSwpPflBkMhWtocvuSTlAzUae5DcqdZauREomO3+9
	 4jyxukCTDeLKhex0y+9g3niz4yOGOEklNkISpGQqTNzLJEb8+jF43vr8pgROIzq469A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
	b=rt/lhF3hkHM8qXdUqJDhsUlUMxgjiztE3EIG6S8YeIsWjU5Lq4q5UqLk5eFF14X3PeOd
	 XzawA33PeGb3v/aKDKKN6YiIjiDfW667REokjGkK6EupmugF5oPj6RxkpmLSgutULuiB/
	 aAZreXFSz5FevGYu8e8KeDqe1bHNjILFJrMvN/efI7nDJNeQd50Ah6sPU+edyp58HTUm6
	 Y52Q9DpTiaf8F/pzN33uCd6ynukOEZxQXUpgWUE4TynbtW18wJqm45qTmLjyyDvP0S7Aj
	 QiUOoKFnRnS4AyYk46WEsBS7DzRlQhwPiTfmjMfr2kNaD7WNueCQkCYeOaNx0QAp/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UEKBUt3+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E5B606A6A7
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E5B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UEKBUt3+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760070f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839551; x=1798444351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
        b=UEKBUt3+AZXyCj4Em3U/KwxIwbCuSHCcbYhqDrObxOlkA4m2B7V0i7epofR3kkFX3A
         xEwB4c3OT2U7m6ye7ceXMrPPukHMVIexUh0EHwtOZqBbSAueegAe25E97zNtq4zMqyIc
         BnUgQNqXsuyqo0Rxddv0j2ybIHYiSv1B1PaZJ1/yV+LiFWm9FAiyFAXoMVxCmBGSFX7k
         X+cUNrqYaDsxvRZmVYwP64V6hBTsV1mO/op0GUqJQF0CyDOgi1c4ALItjbf7TvCWZWZX
         WZazQNOR2NKBJXtjWiC0/21mgLGvVhSszaLTBwOlCHqdTB0sDjAb7dRALaxnlX5eEdBb
         XI1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839551; x=1798444351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
        b=CMGfh74wJOQioJKabSFRHVcZ0gsC5BF477wlCCfaBRpf1kSzqvQkwFefgO+Zc/CNWa
         n6t+5+L5g5pV8MKM5+pDT1p3XgknmwmNSHXzLkrcZBwBorIW/K30uV5Tt1JCqler0Jbm
         P3Q0T2c9JxGQO0xx6K4HREAP10mSerfFmd6JcdiwyVyg9Ou6yT/It3YSD1bOMcKZpNz0
         aI/3os1DSiVwgnPQJE2DLXuy/jeAXrLMh/ewqfRSABRsqRPt3gF7k3gfQzRarOlKlPIC
         3xGlXvk6DPUBR+2dCCf7VgjFnTTq2AwaStD4uL/pdQM/ac6g45C40ygruZWV4V/Bh5/E
         r42w==
X-Forwarded-Encrypted: i=1; AL+hErGaSJQRj0KWHiT0k4KdECwmTCR3wolVGoZHJuradhmHDegOo+aShfAEEyIdWeh3Uh0MC9cCZiugs2g9@vger.kernel.org
X-Gm-Message-State: AB4q+uFQfPZ9eTCjrckwSldOhpl9TpxH4A+NllRzrXYxiRTqd7c720D1
	UqDRr1fyN2NADoc8D3znX28wKwOu77L03XzWBOOcADFLpivQ5Wf00uBwZlVDwi5BnWs=
X-Gm-Gg: AZFdTZcA85AMnEOokMuLpLkykqINLYGZwm1e/PEegm9WEGjZAm5cZ1FSbwZB3oWSXHT
	23Wj5ze4rgcRLskbHMVtuUgtj9nliW+kgoVyoFCzKTWDdsdnfv8Ur6v18adK+J6GBCpZpa3xr72
	hxwLDa8EOb5NaEIkiO8wx0foOWusqVtkJnOXMiy+qyfF+GlnPmMHac4wtl9+5nsmQnbZqhfk3GA
	ziA04NIsCdJP2rnNZW2wkTgWMngHNUgJG9SdNA1iZ7NKKT1wYwtBCm+VYd/PCf7gxz8DKESNJXT
	/67RD8gSarB47ZAW4oxBDuvipOC9H/k5EkaALev/kZPKHAzzAsrN4xzXedEddJopQcijdSOe/Pf
	astmE1cbk8woLJmfJs9ltSMTHWicn4scXAjJRMOYrlnOC5dL59Oi7EFNGohmRzODmkXzKoaHE/w
	2w6wfGW7Jppd1VnWjh8Uh/5Ky6r609ogXR133ZLFmnP1PUwxPq/EVGA0qSRfKbgIKI32t9VzQhs
	/LJlP4PxFkjCCnz8dgLFQlYn5V/kI+hlk9DqW4MzFZxWAJMOTdgdlSGl18q/y8kh8/f/4dgQFMi
	wT4N2LjWgcO5zh5hnqqB7qcc4IhBabSLBQsi5vl8e/ATRfsEv8xW6rEjIDQRJrEou58JHt8lXNZ
	dGJv6CLCdC4rEjWdJXecJ4p2KO204mokxZPDeEiP63g0arQ4hZA==
X-Received: by 2002:a05:6000:5ca:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4ee52caea75mr14091232f8f.19.1797839551421;
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 08/64] ceph: don't take over an existing inode for an async create
Date: Mon, 21 Dec 2026 08:51:13 +0100
Message-ID: <20261221075220.308494-9-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an async create under the
delegated inode number before submitting the request.  If the number
is already in use, e.g. because the MDS delegated it twice,
ceph_get_inode() returns the existing inode and only a warning is
printed; ceph_finish_async_create() then fills it as if it were new,
and the error paths discard it like a new inode.

Fall back to a synchronous create instead, without returning the
number to the pool.  As the number comes from the MDS, print a
rate-limited message instead of the warning, like
ceph_parse_deleg_inos() does.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- print a rate-limited message instead of WARN_ON_ONCE()
- fall back to a synchronous create instead of failing it
---
 fs/ceph/file.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 3eccf3b03ce1..700e7e26795c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -930,7 +930,20 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto out_req;
 			}
-			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
+			/* the number is in use?  Create synchronously. */
+			if (!(inode_state_read_once(new_inode) & I_NEW)) {
+				pr_warn_ratelimited_client(cl,
+					"delegated inode 0x%llx is in use\n",
+					req->r_deleg_ino);
+				iput(new_inode);
+				ceph_mdsc_put_request(req);
+				ceph_release_acl_sec_ctx(&as_ctx);
+				memset(&as_ctx, 0, sizeof(as_ctx));
+				new_inode = NULL;
+				try_async = false;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
+				goto retry;
+			}
 
 			spin_lock(&dentry->d_lock);
 			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-- 
2.53.0

