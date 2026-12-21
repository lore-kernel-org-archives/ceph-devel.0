Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871089;
	b=qHk/tHsfPc6exMWsdFuU6nGoE/lIs5P47AlgiDb9BBDhSXCOjEcqLV7Ys+QJK04jb3cQ
	 KXcPnqoBUm085Ftw/3EsyvABw9UXesl0xGTCRAMUiA5a81bV1LuGRglTWzzGefddIlNgF
	 bMYLo5rYV1Vpw3k7mBZrsCPvu1XwrzLkIHoi2j4dksCulJUs0rhiyrORACuSn9FUUq9Zk
	 MXNShN6WQrZQ/MTIH8eMCC6Ih0k2BsZKxmhkqk2zQmKc1szNSpKCnTTckmcMT8AhDeHvp
	 NCfqtTcnpqdYEGpJcAbJyKTzyyoQ3Qn1CywmLAsdWNuCWJbVF/ssoKZMHzYf+439YEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+wyALO+4JJcr9wDUdwrhcN8X36rsGJ/WZmD+KfU/cJs=;
	b=gUzqQHH1LGlBCKQtKS2dX79KTtz7LUwMnPz0jiprOFpCgb4PGTusFIpE86husffbEOYu
	 T+HywXOc2WpEMz1BtegLo56FKvVSWSgv925V7Abwd++4GQhmE6pjs2oFv0w2PI8HTSJJb
	 lKtWHH8YmiffrSBtPmKRo9sFrK4ZlhKbt0yJU9HZbsNwARCGheXTRBzyD3P0nU1OW/VOW
	 qu5kgA8JYwMl1adtYYwdJJVD5DofErYb4ORMCPbxhnUfQZMle5e9TGBcyxeTsNL3udepR
	 M0QZ+Spz5XJ6y9njgA4NKBGe9VU83ebUdJpsCB7i1UzzDjjm9CpBxdXXrOluANfLyuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6zqD4n1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C5460A5BE1;
	Mon, 21 Dec 2026 16:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6zqD4n1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871088;
	b=x54E+/Ah57vct/cdtvoExE1BmMsOcsR8QnsVW/iXEk1JWF3P2WWNG+OitV479zrVW9lx
	 Jz7tiBp9wEMzKpI5yMshdJpoXyDc5PuFA+dGJ6pGWxUow3XWNlPX9QV000R2xfrdoRDf5
	 HAIdKBu0We5Ybn6U3PQyVP123uWDVIP93J0q7zh5thtRp+LQsLYxmFUPWO+6hMR/sZv0Q
	 cPTEqvnn8CXOPJ2OT8lAOImE0BL9IUQ2lIx9eDBosX8B6OZr/3yYEFGigWgD1lPrp7EnH
	 7l8UPYXyK7jOQzJTI5vgIL8V52KAZV3JMMzCgSpMKXTKoWANffT2KrHMJUOjO7hX2FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+wyALO+4JJcr9wDUdwrhcN8X36rsGJ/WZmD+KfU/cJs=;
	b=rYuIe4ADgT4PYjnAuz8o951DyI2vmHA5gPprNiMr42x2H+GMtNGZwbg83JFNI/WweEJl
	 xqO8rfhkEyrCO7EXkJbO05kno1VVMtPOUyZnlZyl7dUdlamvWJg62NXBeeVHfZWFtMCxC
	 BCL4Nakp4YPP5QG5ytycNG0KciCW9BDDSQ2/l07IUkc614IPzrOQyhQh3QQJfPZdghPD5
	 T6bIXGDAw0zE+GC7kqs1Qwz1UkTiNgVYhWVDeQc6cXrj0a3sko4Z82opfIW4JbIffUgSP
	 fkRyjXVtEOysodO7l9oLEvvzcW1HBDKBReKWrjyQrQuwDYfg2cO5xFeb5q8WLGT4hvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 926F61F000D9;
	Mon, 21 Dec 2026 16:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871088;
	bh=+wyALO+4JJcr9wDUdwrhcN8X36rsGJ/WZmD+KfU/cJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L6zqD4n1OMAVBWL20qA2T5gIoxnMHz4+uWlzNypMxUtJwIxcByqOrLunbcDuehgeb
	 ZHllaKllhyyJbSJ18kG2UGUWU8nnby2qU7KEavEey+iuMJ1EGirbDMVXkgtcE+j93q
	 FsB2Wd/sA3b1mKReQdVe5tJB4mFRaZBk6kfKRnbGY5cj23Ns5K5XJsUSurvfNJ2bcZ
	 U1UT0ahTGEgIraP7B+JViaDU7rMYIEKM0fIAqEk6vRclT4J5nYk05bs6lHRBfOH6ar
	 5Z8xTqSxni2uIm+47FygyKaE1WciUheA1g+CxuPpP9Ik1gl4jOjVeVkpIlVNQqHuwA
	 0vQVfFRbecmlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B16B56384;
	Mon, 21 Dec 2026 16:38:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:16 +0000
Subject: [PATCH v2 18/30] ceph: read from the primary when the object
 version is needed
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-18-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=1884;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=hvixllbnsofynOUevU4gVrGaN++NQ8hLttNpcgMXH64=;
 b=gVZAqlATgz2Z7uHu2vx97ntU5fScKUJycN9gCKE6We47Rte5WWNE6dE+grASs0AzX3+HOD0UQ
 xSUp1FYHWvmCVk6EO15aWkauINbc1y55vLtrbcUA8c1nWlbq2uz2KuT
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The fscrypt read-modify-write in ceph_sync_write() and the fscrypt
truncate (through __ceph_sync_read() with last_objver) take the object
version from the reply to a read and assert it on the write that
follows.  With EC direct reads, added later in this series, such a
read can be served by a shard other than the primary or split across
several shards, and the version in the reply is then not the object's.

Clear the replica read flags on these reads, so that they always go to
the primary.  That takes them off the replicas of a replicated pool as
well, where the version would have been right: they are two reads in a
truncate or a partial-block write of an encrypted file.

Written with the help of Claude Code, an AI coding assistant.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 fs/ceph/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..f36bc8589c12 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1137,6 +1137,11 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 			break;
 		}
 
+		/* only the primary can be trusted with the object version */
+		if (last_objver)
+			req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+					  CEPH_OSD_FLAG_LOCALIZE_READS);
+
 		/* adjust len downward if the request truncated the len */
 		if (off + len > read_off + read_len)
 			len = read_off + read_len - off;
@@ -1889,6 +1894,10 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
 				break;
 			}
 
+			/* assert_ver must come from the primary */
+			req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+					  CEPH_OSD_FLAG_LOCALIZE_READS);
+
 			/* Something is misaligned! */
 			if (read_len != CEPH_FSCRYPT_BLOCK_SIZE) {
 				ceph_osdc_put_request(req);

-- 
Git-155)


