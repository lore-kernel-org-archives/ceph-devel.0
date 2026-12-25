Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169442;
	b=JR2ALwrCSTnJ1fsKvlcidh0z/WW2aeIXn3k/A3zFtAw/PkaxSy7DRKGU9gKBsn4728UM
	 Ftfds6inFPlh9llHzF9fvNmsJfNn4xgrXpKDYPCuoNrV2FAGYWqAw2FjF8qp8NQlVdKls
	 Ippz4xHyA09XJMZabSRRPa/ltY1T7/4iYZNo9tq9q8S/r3zmznFs373PWHgCN7INqM8Xl
	 U3kuoyduBNF1afa2PXIbEO+NcuuCC2a+2dBNnEoKsKC7cXygS28T08kNsw17TgU9/v3i9
	 SS/fOgOnWd4+OhquUZN08o8l9oEk3X2X2624z19qe7V5Zuv4fz7Isi5AHDcBshuM80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169442;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=Niite2lRSwWsTaG3j7trvcbpx7zYSnEO1uk/9Gsdj4A=;
	b=y0jVgMWUjzL9Dp31UTlV0UgxiJSR96sv0MRZ4e/3X9mMhDiAvuGd7vyJV7zoW8z+xjaG
	 eFEfh/3FeD7kLFucSh1Ivxs3mPDZd+0xIdhQHRSPhGwaX+H/ogehYgEpQjUmCvhRs9rmf
	 SzkTa/FWBQbziWjCug/UAIWBsPfVD6mkLJbrcRkf+lkVPPfD1A8J+SMSJJ7giR/k2NhJq
	 +PDte1KxRQEqtW58HhPuR9fZCium1edTu+CcezdWw+WvOgKkWMawA76dQJrmNwOydl7gp
	 VzgPRLEMC385rRv/3+ubuAldDEvznJw1nME9my5upe8/UYc/qlzBp+/lGx1mPUZ4igQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431D1606A31A;
	Fri, 25 Dec 2026 03:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwWTR4s7Lzbr9;
	Fri, 25 Dec 2026 11:30:35 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2 1/2] ceph: do not clobber writeback error in ceph_fsync()
Date: Fri, 25 Dec 2026 11:30:33 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261225033034.350385-1-dlzhangak@isoftstone.com>
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 11:30:35 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2DE35B.001 by FangMail milter!
X-FangMail-Envelope: 1798169435/4jwWTR4s7Lzbr9/6B2DE35B.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798169435.6B2DE35B.001
X-FangMail-Outinfo: 1798169435/6B2DE35B.001/4jwWTR4s7Lzbr9/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DE35B.001/4jwWTR4s7Lzbr9

In ceph_fsync(), file_write_and_wait_range() writes back dirty pages,
records its return value in 'ret', and advances file->f_wb_err (consuming
any writeback error such as -ENOSPC or -EIO).

However, for non-datasync fsync(), ceph_fsync() immediately overwrites
'ret' with the return value of ceph_wait_on_async_create(inode). When
ceph_wait_on_async_create() returns 0 (the common case), the writeback
error returned by file_write_and_wait_range() is lost, and the final
file_check_and_advance_wb_err() call also returns 0 because the error
was already consumed, causing fsync() to silently return 0 (success)
despite data writeback failure.

Store the return value of ceph_wait_on_async_create() in 'err' and only
assign it to 'ret' if 'ret' is not already an error.

Fixes: 891f3f5a6a06 ("ceph: add infrastructure for waiting for async create to complete")
Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 fs/ceph/caps.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..9eebc8bc0162 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2705,9 +2705,12 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 	if (datasync)
 		goto out;
 
-	ret = ceph_wait_on_async_create(inode);
-	if (ret)
+	err = ceph_wait_on_async_create(inode);
+	if (err) {
+		if (!ret)
+			ret = err;
 		goto out;
+	}
 
 	dirty = try_flush_caps(inode, &flush_tid);
 	doutc(cl, "dirty caps are %s\n", ceph_cap_string(dirty));
-- 
2.48.1

