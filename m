Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080028;
	b=Zt0FnldDrb4VtMgNnfQzTB34Mo5ZqTqNmpMfIV85qln0uvreLgmLwrBfQsEpqtTwswxq
	 +nncLJRt2TtPpJbkJKWLN7qmxsqximNMxBgEpqffsoiYyz9pJVTFr0Z4xr9HYp5Gq3E4i
	 6vQsnPSP0k+zdQW1pozcqxDSDqGDqPWXWOA4+nj0j0bR4kKTFTRBcYCUvDLV2m9VKSbjX
	 m6WCQBf3hhtbA+x9OFJwLDD8xL+Mwy+wCuIrqnAN1pGnnonfFaYRcAnatMJsD5MKl7fq2
	 5nN263W6THH1ySkFD850hXWWHIu8dGPvzcsJvnLw4uDQUHUZIhs1cD1jrN5OKyy3Wzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080028;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=hJNSS9aNfR6tCUL/em6uRk2GBJHNQzgfI/06nI/fqS0=;
	b=DzibfZwDFpPPaviyw2e5DO6AQJ/FtRJni/EFZi8yd7Pqzf7omR3ItPD9jXKci/Mft6xp
	 c99TtzM6Pd3E489yx7HBjrt2BZhDn3Aih+mkhq3wck4Md36gkQD/L0L2UqZc0QW/j182S
	 SAn43iSoJRrL9dFRE9zGPG8JKXVqiq2Tc+sKUMn6gmwGMl0Iwd8OOJj1NvnqZc+SkTV2G
	 V8m/36Biww4ZrHtpVWifZ47oLeciv67kay2w4bIJPGZoGY/IgUuR8WQ0r9ahLd6w9agYK
	 9UXCfP+G6rMwSN3fZ5R5QTzQAklN7u1Sq6yZh4g10PSsTWbtWSYmq0nwbFrI8EW4odw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842A8606A31A;
	Thu, 24 Dec 2026 02:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jvtPy5Ymnz3jSw;
	Thu, 24 Dec 2026 10:40:22 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] ceph: fix inverted condition in has_writeback_done()
Date: Thu, 24 Dec 2026 10:40:22 +0800
X-Mailer: git-send-email 2.48.1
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 10:40:23 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2C8616.001 by FangMail milter!
X-FangMail-Envelope: 1798080023/4jvtPy5Ymnz3jSw/6B2C8616.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798080023.6B2C8616.001
X-FangMail-Outinfo: 1798080023/6B2C8616.001/4jvtPy5Ymnz3jSw/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2C8616.001/4jvtPy5Ymnz3jSw

Commit ce80b76dd327 ("ceph: introduce ceph_process_folio_batch() method")
replaced:

  while (!ceph_wbc.done && ceph_wbc.index <= ceph_wbc.end)

with:

  while (!has_writeback_done(&ceph_wbc))

However, has_writeback_done() checks:

  ceph_wbc->done && ceph_wbc->index > ceph_wbc->end

instead of using logical OR. As a result, setting ceph_wbc.done = true
when wbc->nr_to_write <= 0 under WB_SYNC_NONE never terminates the
writeback loop (in particular, for range_cyclic writeback ceph_wbc.end
is (pgoff_t)-1 so index > end can never be true), causing background
writeback to ignore wbc->nr_to_write and keep scanning the entire file.

Fix has_writeback_done() to use '||' so it properly negates the original
loop condition.

Fixes: ce80b76dd327 ("ceph: introduce ceph_process_folio_batch() method")
Cc: stable@vger.kernel.org
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 fs/ceph/addr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..4f9cc784a88d 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1508,7 +1508,7 @@ int ceph_define_writeback_range(struct address_space *mapping,
 static inline
 bool has_writeback_done(struct ceph_writeback_ctl *ceph_wbc)
 {
-	return ceph_wbc->done && ceph_wbc->index > ceph_wbc->end;
+	return ceph_wbc->done || ceph_wbc->index > ceph_wbc->end;
 }
 
 static inline
-- 
2.48.1

