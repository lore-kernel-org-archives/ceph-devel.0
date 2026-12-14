Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254911;
	b=uvEm5ddmgPAcegw0tZwXxQC4uXjmP2ytHw3AUyWPXfJPZXWC8zPt1DAqeyr8O05xwQjx
	 csohL69pZaWjYpEXuzqLS2JhbSZH1mGCjSkx0LaWhy9co7Avy26S3JMYLC9yn08OCs4+H
	 qLss+SZ99TFb1kzqy7i2Hfp6hIY72cxUraRufvuDpRGKdjn/ivbKAYMfdWuPOQpDwbXVI
	 kyE7ruKOgfIxSM+/kuE/PE92chrDYm1K4kEiVtQ1iD3LoH4xWUuFhWy94U9zTYqzU08rf
	 iuUuyhtD6PD8MleUwh/CsSdY+Z7tCmeS/n6fPPc7DK3W6JEDJZ69eAn6AeyvcG5ijGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UIBkIiG1vK/WEpn1poYfilt0MtOauLegXOLliLVuIOo=;
	b=Adxq+oZVKs74C7e7DV0SN9tLwpaQhffq2368Ebe+4bxrdfjuj8mOnd8HPcrvME8UbTqH
	 Y3kJxE/QvpsDmEclDyXSSi7YldRR/SvmAwwg6Lc6ZX5rZXn0RLCuMX9PYbPmjSTIzy8LT
	 BmKGDAwlHBTqqORFXsznFhnX6VQtj/jfc1yO+izOXDHcOytVmUWMJEAeWwph+1uxPnrV2
	 0zq+FZutQM4HJcdh0OZhYOgGScbj+ztLTnffmZ5c/B81juHb32lKYixv5wW70UY558pPo
	 I1RSJq1Vb/7dRwyugcbc5xI2AwYbU+RuCYPNQn/ygLfcu71rQICj7Z2gFkEow7vKzkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VDKxqP+1;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572D1606A31D;
	Mon, 14 Dec 2026 13:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VDKxqP+1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=UI
	BkIiG1vK/WEpn1poYfilt0MtOauLegXOLliLVuIOo=; b=VDKxqP+1mjJp7Ygh/n
	nT/OlC1JQl+DQKNvhLwIC1ybx7w2e1DeFxu/Kpe1S7gE5/XYFpoMJToxo7/g5OrG
	OZIV3JvfN79eg+qU314NZZE96JFDzLQplDkdQmy8+y50Zx0FFszC7HedPn6agBMw
	mdFG7Czt9eLhdgOrOiy+zXprQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wCnj7_o7h9ry4aWOA--.17136S2;
	Mon, 14 Dec 2026 21:28:08 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ceph: fix xattr leak on decode error in __build_xattrs()
Date: Mon, 14 Dec 2026 21:28:07 +0800
Message-ID: <20261214132807.227939-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wCnj7_o7h9ry4aWOA--.17136S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1kAr4rtF1fKw4xKF4UJwb_yoW8Gw13pF
	W5Wws5Aan5ZF1UCry3ta48Aa45C3yDtFs8GF47Cr12vrZ5X3WIqrWj9rya9ry8Xry8XrWq
	vFZ0yFs5ZrWrAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07ji4SrUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QmY6Gsf7ukg8QAA32

In __build_xattrs(), the decode loop starts with while (numattr--) and
passes &xattrs[numattr] to __set_xattr(). When decoding fails or
__set_xattr() returns an error after the decrement, control jumps to
bad:, which only frees xattrs[0 .. numattr - 1] and leaks the current
entry (xattrs[numattr]) along with any other unconsumed entries when
decoding fails partway through.

Loop with while (numattr), index &xattrs[numattr - 1], and decrement
numattr only after __set_xattr() succeeds so bad: frees every unconsumed
xattrs entry without touching entries already moved into the rb-tree.

Compile-tested only on x86_64.

Fixes: 355da1eb7a1f ("ceph: inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/ceph/xattr.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
index 84790b560b37..60d43d039820 100644
--- a/fs/ceph/xattr.c
+++ b/fs/ceph/xattr.c
@@ -843,7 +843,7 @@ start:
 			goto start;
 		}
 		err = -EIO;
-		while (numattr--) {
+		while (numattr) {
 			int names_size, vals_size;
 
 			ceph_decode_32_safe(&p, end, len, bad);
@@ -863,10 +863,11 @@ start:
 				goto bad;
 
 			err = __set_xattr(ci, name, namelen, val, len,
-					  0, 0, &xattrs[numattr]);
+					  0, 0, &xattrs[numattr - 1]);
 
 			if (err < 0)
 				goto bad;
+			numattr--;
 		}
 		kfree(xattrs);
 	}
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

