Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839554;
	b=X1nHpdYTzqtlQOp5hHzbfUqGkfTPSnsWloFeRRBNgXjqBwj++yh46MJ+h+0xX8rMkkVm
	 71jDpw78rnjW6vmiI9N7XX2HGuW1sOCFaVIcXvSi51gmNJk+8MCsA4d8pX1/YXMQuT2RX
	 fWSvRXVpQ61V936QwIm8p83vD9DK6euO9Azbn/KJBEE1vhVfzCjPrgML2p/MoK5E1Lshc
	 MJDHeC7RiTSD90hTTXI1woiHD3tqsD91NCl+Y6U/68JkFhOc1Cg4scxQhYloNemX9ch3/
	 DqI0mT+W0YoNst7VeQOEGyp9Y8Mrd5+zxo1k5GiXhtrEQA4Jrs4fcQuzQomBYi/VBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bq0MCexL3CbUvqpGtW/zocgqfc1KaiGt/zd9S6BJSPA=;
	b=d3dYN5lN11GoWtA4GB5Yk0jbzG3VG6RnM52h0jKzJEf0QkTi/dH2/uPUaB2jDzucgmac
	 NZSj80sviAfgI1hKZCvwMHoFnl+uQBmSiGeZVSC+Turf4CdYlLjNyWcRE7gQfXUW1eBKK
	 Q8h3r3tYB8iCxBIAZ6jZHz93UIiYDyybduNa0e8aUHmsqSYD54mvFvox4kuxQ9gcaiWzm
	 DdVgs1bR9W5nbkNExEUWkrziuFxmfrKtfbebEt0Lzui9I5t3qNlVaycnUzIwh2uj3kCoI
	 8ZXqCJd2yOuuxn9KKlhjRNPYNzP51PiRZ8T0tJVtHnFbr3tpgJ3C7XGI6icvHqCZWVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cYQxqGtC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E8560A381E
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E8560A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cYQxqGtC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce145bd7so410894f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839553; x=1798444353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bq0MCexL3CbUvqpGtW/zocgqfc1KaiGt/zd9S6BJSPA=;
        b=cYQxqGtCYYYQYGg+XMEVbo5FoLBOp7IPcDKIkg6c4EUMYOJ2LcTaJTkvXgW9IRp/tx
         /dvywqFvIkz7WKuxJazZf08cqmv/oUralbseG20U815NydOkf6bedDPg4/Zxdb3YT04u
         JQKEX2Mhc3FPXmg1D2I6LmBO5lk1cY2BrWNiI+o70vDD+If29bQclXE+e30jYxSv62P1
         rgvXUfdjKoQt9QBlKGMQiL0orIqr7Vp276YRq68zojTESCjjF5VAhvXXcRFwFwN8s3iD
         TWQVcoxyeL3/lrmCAzUHYM+zUlCVBZO5eOhUXLZCSthOe94+o/V6z9muiu1x+FJv+mKg
         7qlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839553; x=1798444353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bq0MCexL3CbUvqpGtW/zocgqfc1KaiGt/zd9S6BJSPA=;
        b=2dvXChqQo/FAMKtMV2AjpwpTwxEoibquur48/EOCbl/4v8iBRf0zWmk3qGvpMHpLCX
         GHBybRmRHRMumgqZmanWqiPlY4Ldm44UCn9eZyo1gwuEHY3PMbb3JbH/tqXSE5CZYUa4
         DmjD9OsLegt44HVOTJzXm1+OHfowpNMNQbgRlRL1JT37EVLCH8/qiYy7XXlwpYMI2mDk
         r9o6n1ex5GF3mE/zYOkJmtByvQNSpI+Q0ooU1ia3evMFGHBQM5poT6Npuv/jGT/18WFU
         Rb+QB+MOAcpXUN1phgMiP6jw9gqhvT9lbBP06DbTKa/cK+zJRLvQikyPrcGRz4q+lcnU
         YywQ==
X-Forwarded-Encrypted: i=1; AL+hErH610/R5QNtHiP5auKrEY7sQ5+GXwv47+RPeFcGF29y/WVa7NDooyJvRAWH8abtlDBsXd+dvobTjrOr@vger.kernel.org
X-Gm-Message-State: AB4q+uGmM42pLwyKto6VpYtRrJidKqScmxHmC0uh7aW8N9ULqgTlF4Rd
	ljRo/U/zpCdrAUhtfHkvCBlL1PwARYaMAkyPNrAFqHFejY26u2W7f/Ai2PFFgOOZAMI=
X-Gm-Gg: AZFdTZdGs1PZR3Mt7NS5A/9kizGDm7TW2iOSj3Q1a8Ef+JBt0ttgx5cJUIXoDjiqA+1
	aRSfNczohqDStPDk6y8f0NmMWKQj8/62fS0dAgixgQNdKCdaY8pCTTnIxYHZP4+PQ5m9eegpTpL
	frg/VfSMkZ/oMOa0uLAXi8Ir+Vx2XN/AlZ0HW9LRAvChtdb5l0PdZx/2tXtDG35ldpXLahbYouA
	3QsOHEDNwWzNFp06Fn023W+5T9KA/iLF/3jsqN++G8jh9gFhKY3oybQCskDxLimt+33FUGglbwZ
	CeND86nXXutwyapKWMEWy5aEb6K2qAY+wFDYlM1vUHMdpvU+bQAsdVrTvmTztyK1inmyWSqQ4aT
	vny2Itodo842hqpEHQ/G2m1aumufRu/FBowp9vtL5Ao7oYHfVfyr9M7YZjWIXr+vBxPijeSrR0p
	ngpxo14uY6zxIi40vpo6M5on70xvRPUPUMGWIJZJ2kU1czgc1G1Y5ysgbudIsfstSbVFmpKw/lP
	R16Eme8yvagu/zF1w2LM52k1eebkazZHvOO/vFOBimHUJaV1UIagZNeyGn/Dc/+jpY5Z+DaoZYw
	BdrHsFTVTbOYeHiw9AhB1Uo6YyEt7o3oPErfx3qwktqYR9+pzifEU04mKB9TN8kxVeeoSGRbmDI
	7vZnmptbalElhb8m+L/cbPMGZ13gjwugonUQpVT0PbJ6+4CDKDw==
X-Received: by 2002:a5d:5c81:0:b0:4ed:d109:55b7 with SMTP id ffacd0b85a97d-4eede7b7688mr9891669f8f.7.1797839552959;
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 10/64] ceph: fail the new inode if an async create cannot be submitted
Date: Mon, 21 Dec 2026 08:51:15 +0100
Message-ID: <20261221075220.308494-11-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
that found it wait for it forever, otherwise the final iput() warns
about I_NEW.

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
index 4fc9dd88b288..40ca306bcfa2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -957,15 +957,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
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

