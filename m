Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526811;
	b=4R1GghFoxYYhYC7hGuFn+O4QMgw5CxueDRA7E+Pi438eBI2Df+XJLu7oHRNfsQW04jVm
	 f2J5BI+e70IE4Xw+jodId0YbSusa7lm4+3Uylq1R2zmClJwcbbTtK6P5HBO3y4iEiTmC/
	 Tzxe6+6dayp+Du0xA4rDKslTFQ2G1nhqmhu2GFNMidoUEC8R4NEWkxrE7N3e6uVY3ic5Y
	 ZobfWLp8Z2Af8NOJ+fRJ061saPyZ+6EgbQi5p4vz6lLi6tP+rKRNSeKxuKjrj2NnvORUg
	 JsUXAYunHsYDLzEr9m9YvrgymJegJrtLWv5z+RZbLzvd5FP7Z/CpQv45pvKbfX/59Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
	b=V6dN8bdW+Ph5DjgqMG23DkGxeis4JXM6ahKt6x09U1zoztwiotkdQLFKVqqGxTdRDM0r
	 ZDL4S9nVYPd2DdwdTgqgnrA+UNyzU1a9Vcq8LBpg8ZlD2JmfR25/AyiMQYHgn+PI0P3m5
	 0lNIat2My1Gyo9/eUnYmsxCmUxSE0WJ1tl2UNlXWbq2atK4kceIqPRdjWdhO02+weRMHv
	 xnoMtSiftvCsPhjnSf4j2uz0+N6MWaYgS3dINKQ1s34s86uPzzTbVUqCszcWvgqyppY1D
	 pnImcS1q9S61fhHlyETtLPU1uqHOIXaXRVu44cfDfbUNBamRPp0wNtcxz6c3fuusMOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZtWPMC79;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF6060A2620
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF6060A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZtWPMC79
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so800155f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526810; x=1798131610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=ZtWPMC79FmYFR8ZV/ULHce/vsRwz10vom7wnvfkqSENqunYOg/s4LERpxmMji9G0Q0
         F1+p4ltHhd8f+2O1ipkZG8e4fUXTh0iyQBMRyBECxgl0qT9G8l60qz4nVpLd9iLD3KjR
         AbFyXCP45xzmSvqIFKyrBu3b6oGcy7CK/kWIiHfmy6gKJHLXnL59q3N9aLXoBBB7SNJ0
         JWshkOM6xMWRKoRPAPliZD5h+W0zYVReDNxT/bNXrPZV0z3U1kqG7Vx5Hazszp51od0k
         ZN/beYwnvAUL/cBktnm/xGJKBKbrTvpiSnwvrIc8FH2PlZfKtWP7J2b9AthyvtliTVKD
         Ec0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526810; x=1798131610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=e9GjE6gRva17dlwoVxwcRY08qiYKKnWukx/1xbb56PvnBFsJpMkUfrF+jCq9YnD6IN
         U4ZP1UigeOE3OclLRMizcV8fzG4ojHluFVAc1FneirMfbw+AIgPX3cxsMknt9Rtd3xTU
         bxEjjffb2pXxxAW3h47w4TeKlGpP2wDDEJx+KbkltY8yOXpa8TqaSXSsPhMynA7wQ4cU
         41Y6r50hfILTs03SwYSiv0nAneY0v4GkZ7W7qzweJmdaNAX4ki4JuqOeTRUSXKAgqzgT
         pZmFva5v01T3OuSkINYFV7yzU5bnXjCWr+vVADoB1CCK52yPG6fbUVqkEUEOABqHhrD4
         UTzQ==
X-Forwarded-Encrypted: i=1; AL+hErHhfskA5XXALFrPNV1jxt+aAgD7BJbT21zIF+Zwh6EHCjZ22Rojw+tjIzZk+Bt9UjN7TuO0kRF6JHHz@vger.kernel.org
X-Gm-Message-State: AB4q+uFjrTLcL0EgORNIhzVsnRi/RnFPqBpj8s2o82JucaSG/mfuJezY
	4xb8hqMS/FlxeL2APbGzLcCOr2hyX5pUyjJKI/pS08nOD8rpccoSAxr07wOBzXWhWsc=
X-Gm-Gg: AZFdTZf8SankI8uNyF7U28X623SIuGQlhbrUZUYtRCgKKTgH1iaqadqx1vDbS4jPlQL
	U3pLeY/8ADgB2BvYRG/xFbY0YwTX1wZOL0BXP5FaMPqupONvxevLjqvNdgiqmdf7hZ+KX/FASxC
	6rYn3ofVRmRkgVtYVGrPTaHB8rGPNevVi+WaVfwCqn0YHV5yX7YsS0NM9YadFXftIh7D/sDqERE
	Du/Sx1rppY3lr4pgyd+SJDV9Svg+ucqjO3Diqea3GRo8zX6M6ZpVSJhhokaBxO3MpgKG6sxsyAS
	DWNnnoswk+mgFT018ChElpro8lAh4+NzinjYNE3WZB+pQLyNXNjKgtpldG9J9KCZpaAGKivtt16
	QWvuwD8r4fsKne1wktmN+zMLWaMNmz2p+MfDfueDasPKfpw6IIUlYXQkrDyiv1ez2Lt8fx86fy6
	v4kdW0UNe2M1LNzT3bO1NcxZDpmdsJe1u671WvHhxAikjtN03oQaHdC8mF5wMhccgTkXv6r+vLv
	XgniHOlfPG2srt2d6/OpU20C8+000MXn3W2DfNWXRt+MyKLgHbUYKuiTKD6cW23WgCQa2GsGZiS
	prAt6ae53qg174RIWjoGY/+BHUlgwZG2I6ppbVNWYHSDZMqUaLsMkf1nFqyTreu4CjzTZGqviyy
	tagMEiNlNfgPxaFCVLkVIhr1tQHxT++Sma6I23t8VwlpM06RDt209G5/zzvv3HW2Qk1V+V1Uh
X-Received: by 2002:a5d:584e:0:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4ec2001b14dmr4749897f8f.35.1797526809610;
        Thu, 17 Dec 2026 09:00:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 07/43] ceph: fail the new inode if an async create cannot be submitted
Date: Thu, 17 Dec 2026 17:59:19 +0100
Message-ID: <20261217165956.2732454-8-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index 058f53e24967..941cb3717de0 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -943,15 +943,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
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

