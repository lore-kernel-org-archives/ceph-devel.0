Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798880604;
	b=jrC2pJH1RHpNT3WiVpU87G30J1wXL2b2OdDFmnZ4S9lw8KXn/dn4dJYtneDdvvNq63wr
	 Gt/aPArxz1dyH9cRnG8LRROPa76Fvw/6avMTJ29sa8qUNIEQWlP58vTLnG+Y2kAfbM41t
	 LP6G1YKFXgZ5s9BCa4qHFgaetbA4LW1Ik6czXWS2VBccyc4INv7RodNPSGFzfqa+nM1uu
	 BdDUSoquAvii2yeD5xJg2JAFnJNkvsa73zBZ4HpChJ+vXBi8NQ2trwRsFc/p9hqoST1Xh
	 Hk/gA0OvsSeQd/TUidWlBP3EV+lonJehmYIKVVn7sbO+SsoioVW4FY7E3mntNg1+pZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eUTBbnyRHGE0eY8P5NyMYg54UKdIB1YcFpIED+/RuHk=;
	b=16usmsUxCv89+sThlmC4O6en9Ad0vfEuqfo5TXe0Lp3R3fRL/5kGM1+dc3Z2AmYaSUTL
	 emYFqfNDTUFuvmvPm1h7E+6RZoMn+mXL+ZOIglXTvZ7lXv+5buvPKCh5hOGnTGAeUW+tN
	 bEJjg6m6Ip/wltPoLVLBFEIpm7rtKq+mojbcIH9G3h2BwKvnh6jkoANDlo3tFoztv3P83
	 nxf5Brt7c6IUtx9jAAZFs24/MxZaCCPBiHQ8ESPQXrfqYKmXUYCo2zThROCka3TrCBFLs
	 O6PdWN7aSm+8lREbPfoSg8Z67ZGgzW4qNwbFoQf1g6FeCNc1kGJZ6N8oy5s1C+HQuLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp5QCXi6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE059606A31F;
	Sat,  2 Jan 2027 09:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp5QCXi6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798880603;
	b=xyUifngKqEypbSIoMzcFLRarYOheWhL0CZScYrcGIvxhG1mQspYnAp7qdqudbtb13X45
	 jKvlETOdjcNJjFeph/UG4qY1q3O9gYp50qR2Fyklt9nqa1rPbU4gsOw1Ep6xLvQBEypxA
	 WatUj4gxhmXHVpxlS9AoVgUcxg68AVmCor1lxx8nfNSggQY8oWvVeIsBD3v5HuH+vb10G
	 EcdWM2MDp15MvxFonAIPlRH4yqaOKpY8jDo2wAN+eccTj6tuQL3LQPnp1g7vxnd72ghT9
	 RikhTuOm7otrPx+dkgnv+BP3CZUX1dxiuZ8o8JV+OfiRpu3Mdxnou2ts946rH4syh5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798880603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eUTBbnyRHGE0eY8P5NyMYg54UKdIB1YcFpIED+/RuHk=;
	b=sjuiEnmoQgyeQ5KtyoZxFXRofgpSEr2sKjCmJ8yxOxYIIKVvWdU0KRQqZSOFpD6zS7gu
	 lT0XXpZnH4KaLPutQZiwinLgl0jshQuqzzWupEM5usst0E/N05rLvoL8DOu1k3oinbrlf
	 rJf80zqQdiTMy7kBF1gVmqFH2Vr5vbvffQRNxrbJfF0P2Le04UPskGPxkNySSeBiN9T87
	 hvc2nmsaTjKGtc/R/DRnMo1UANZKboWiHn0PeQ3EMxC1H60bVoof8KyPltK/74SS8WBBr
	 hB7GmtBDmMGZpIuKO8APK0F8c4dORufrDByxQirnKH5L+Nu2hhVDK00m+236nukyYAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A5AAD1F000C4;
	Sat,  2 Jan 2027 09:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880603;
	bh=eUTBbnyRHGE0eY8P5NyMYg54UKdIB1YcFpIED+/RuHk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fp5QCXi659gFC2ZXH8m+AyrokDBZFtKdPpkbjWbe52jL8+DHlbyYk/n7EIXeWy7Yi
	 xUM6IzAuoMVbHvB8kZgfqIxygLY12MxIFC2bw+8UufDTkdzeB7WJVm83QLLTqJRZwG
	 SptxK/aqjvhTnDzomn5Hf3/fCW0WRuFldM1rrdogMg4JcuMrDpZHXVJHmZ5UTIAnH+
	 zWp3sRpC1ET1xjjjtL6U7b4Iz3QImhZNteA/AmW2F+uq/nn1TIOgOi0GGFwSu4PNjZ
	 bxbJndUMUpENJpj7u5lk3P1gdRe7RYF8EXgjFFRwtdXfWkb4+MbxPFE6v15fXwhdrm
	 +3c0t8/W9Ntig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0050C594FD;
	Sat,  2 Jan 2027 09:03:21 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 10:03:17 +0100
Subject: [PATCH v2] ceph: zero the holes that a partial write to an
 encrypted file reads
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
Message-Id: <20270102-ceph-fscrypt-rmw-hole-v2-1-26956780afc1@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhaQYwr72FY0GGwNUCbDqKEc
 HcBD+DyJe+/P4NwdCxwTWaIPDpxvl9BHxIgW/UPRlevDDrVRapSjcTBYiMUpzBg7N5ofcuoT0V
 uLmSyc2Zg3YbIjfvs3Xv5Y3mZJ9OwxTbDOhl8nPbjUW3ev49RoUJtsppMYSqd1zdqJ/FH8h2Uy
 7J8AfHUHHTMAAAA
X-Change-ID: 20270102-ceph-fscrypt-rmw-hole-2375b8cb464b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Zong Cao <zong.carry@gmail.com>, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798880599; l=8148;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=kXzgDMPSSzSopaMgn3dVc68u4IdxalGzwqIUQruiMcU=;
 b=W08XJQI6DSBri/WR4SC+bGPFBEevSGOt4KI1OdSQs7Mu2H3BETCjNFsRMNEcfAHTp+Zxbw81a
 Fvs7lPMrrR5AIf58YkeIOfg4k33Lf4E5WNzz46co0vcwicVsC3wm/84
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A synchronous write to part of a crypto block reads the block, decrypts it,
copies the data over it and writes it back encrypted.  If the block is a
hole there is no ciphertext: the sparse read puts nothing in the page and
returns no extent.  The code then zeroes the page only up to the start of
the block (nothing at all with 4K pages) if it is the first block, and
decrypts the first and the last block regardless.  So the bytes around the
data become garbage, which is written to the file: silent corruption of
data that should read as zeroes.

If the object does not exist there is no decryption, but for the first
block the same wrong range is zeroed.  What was in the newly allocated
page is then written to the file, unless init_on_alloc has zeroed it.

Zero the whole block in both cases, and only decrypt a block that was read.
Put that in a helper, as the first and the last block need the same.

The check of the extent only looked at where it ends, so an extent that
covers just the end of the block was decrypted as if it was the whole
block.  Check offset and length, as the read path does: a write to such a
block now fails with -EIO, like a read of it, 16 of 16 tries each.

Tested with a test_dummy_encryption mount, 4M objects and a second client
that has the file open, which makes the writes synchronous.  Each write is
compared with what the second client reads, 20 tries each, number of tries
with wrong data (release kernel, init_on_alloc=0, Ceph main 764a27d2e60b):

  written to                            without this patch   with it
  a hole in an existing object
    50 bytes at 100 of a block                          20         0
    50 bytes at 0 of a block                            20         0
    the last 96 bytes of a block                        20         0
    3000 bytes over two blocks                          20         0
  a missing object
    50 bytes at 100 of a block                          20         0
    50 bytes at 0 of a block                             0         0
    the last 96 bytes of a block                        20         0
    3000 bytes over two blocks                          20         0
  3000 bytes over two blocks
    data and data                                        0         0
    data and a hole                                     20         0
    a hole and data                                     20         0

With init_on_alloc=1 the writes to a missing object are right without this
patch too, those to a hole in an existing object are not.

Fixes: 33a5f1709a44 ("ceph: add read/modify/write to ceph_sync_write")
Cc: stable@vger.kernel.org
Reviewed-by: Zong Cao <zong.carry@gmail.com>
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Testing this needs "ceph: don't decrypt a sync read that found no object",
sent separately: without it, reading a hole can crash the kernel.  The two
patches do not depend on each other otherwise.

Writes over two blocks beyond the first object also need the fix of the
offset of the second read that Zong Cao found in the review of v1.
---
Changes in v2:
- Check offset and length of the extent, not only its end (Zong Cao).
- Add Zong's Reviewed-by, rebase to the current testing branch.
- Link to v1: https://patch.msgid.link/20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com
---
 fs/ceph/file.c | 110 ++++++++++++++++++++++++++-------------------------------
 1 file changed, 50 insertions(+), 60 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 09993acee60a..686b44c404a2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1854,6 +1854,38 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 	return ret;
 }
 
+static void ceph_fscrypt_zero_block(struct page *page, u64 pos)
+{
+	unsigned int off = offset_in_page(pos);
+
+	zero_user_segment(page, off, off + CEPH_FSCRYPT_BLOCK_SIZE);
+}
+
+/*
+ * Prepare the crypto block at @pos for a partial overwrite, after the sparse
+ * read @op of just that block: decrypt it, or zero it if it is a hole.  There
+ * is no ciphertext for a hole, and nothing was received into the page.
+ */
+static int ceph_fscrypt_rmw_block(struct inode *inode,
+				  struct ceph_osd_req_op *op,
+				  struct page *page, u64 pos)
+{
+	if (op->extent.sparse_ext_cnt == 0) {
+		ceph_fscrypt_zero_block(page, pos);
+		return 0;
+	}
+
+	if (op->extent.sparse_ext_cnt != 1 ||
+	    op->extent.sparse_ext[0].off != op->extent.offset ||
+	    op->extent.sparse_ext[0].len != CEPH_FSCRYPT_BLOCK_SIZE)
+		return -EIO;
+
+	return ceph_fscrypt_decrypt_block_inplace(inode, page,
+						  CEPH_FSCRYPT_BLOCK_SIZE,
+						  offset_in_page(pos),
+						  pos >> CEPH_FSCRYPT_BLOCK_SHIFT);
+}
+
 /*
  * Synchronous write, straight from __user pointer or user pages.
  *
@@ -2052,16 +2084,14 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
 				ret = 0;
 
 				/*
-				 * zero out the soon-to-be uncopied parts of the
-				 * first and last pages.
+				 * zero out the first and last blocks, the data
+				 * is copied over them.
 				 */
 				if (first)
-					zero_user_segment(pages[0], 0,
-							  offset_in_page(first_pos));
+					ceph_fscrypt_zero_block(pages[0], first_pos);
 				if (last)
-					zero_user_segment(pages[num_pages - 1],
-							  offset_in_page(last_pos),
-							  PAGE_SIZE);
+					ceph_fscrypt_zero_block(pages[num_pages - 1],
+								last_pos);
 			} else {
 				if (ret < 0) {
 					ceph_osdc_put_request(req);
@@ -2069,66 +2099,26 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
 					break;
 				}
 
-				op = &req->r_ops[0];
-				if (op->extent.sparse_ext_cnt == 0) {
-					if (first)
-						zero_user_segment(pages[0], 0,
-								  offset_in_page(first_pos));
-					else
-						zero_user_segment(pages[num_pages - 1],
-								  offset_in_page(last_pos),
-								  PAGE_SIZE);
-				} else if (op->extent.sparse_ext_cnt != 1 ||
-					   ceph_sparse_ext_map_end(op) !=
-						CEPH_FSCRYPT_BLOCK_SIZE) {
-					ret = -EIO;
-					ceph_osdc_put_request(req);
-					ceph_release_page_vector(pages, num_pages);
-					break;
-				}
-
-				if (first && last) {
-					op = &req->r_ops[1];
-					if (op->extent.sparse_ext_cnt == 0) {
-						zero_user_segment(pages[num_pages - 1],
-								  offset_in_page(last_pos),
-								  PAGE_SIZE);
-					} else if (op->extent.sparse_ext_cnt != 1 ||
-						   ceph_sparse_ext_map_end(op) !=
-							CEPH_FSCRYPT_BLOCK_SIZE) {
-						ret = -EIO;
-						ceph_osdc_put_request(req);
-						ceph_release_page_vector(pages, num_pages);
-						break;
-					}
-				}
-
 				/* Grab assert version. It must be non-zero. */
 				assert_ver = req->r_version;
 				WARN_ON_ONCE(ret > 0 && assert_ver == 0);
 
-				ceph_osdc_put_request(req);
+				op = &req->r_ops[0];
 				if (first) {
-					ret = ceph_fscrypt_decrypt_block_inplace(inode,
-							pages[0], CEPH_FSCRYPT_BLOCK_SIZE,
-							offset_in_page(first_pos),
-							first_pos >> CEPH_FSCRYPT_BLOCK_SHIFT);
-					if (ret < 0) {
-						ceph_release_page_vector(pages, num_pages);
-						break;
-					}
+					ret = ceph_fscrypt_rmw_block(inode, op, pages[0],
+								     first_pos);
+					op++;
 				}
-				if (last) {
-					ret = ceph_fscrypt_decrypt_block_inplace(inode,
-							pages[num_pages - 1],
-							CEPH_FSCRYPT_BLOCK_SIZE,
-							offset_in_page(last_pos),
-							last_pos >> CEPH_FSCRYPT_BLOCK_SHIFT);
-					if (ret < 0) {
-						ceph_release_page_vector(pages, num_pages);
-						break;
-					}
+				if (ret >= 0 && last)
+					ret = ceph_fscrypt_rmw_block(inode, op,
+								     pages[num_pages - 1],
+								     last_pos);
+				if (ret < 0) {
+					ceph_osdc_put_request(req);
+					ceph_release_page_vector(pages, num_pages);
+					break;
 				}
+				ceph_osdc_put_request(req);
 			}
 		}
 

---
base-commit: bdf85c3de6e273e7b5b17d71076ffaaeeb61f16a
change-id: 20270102-ceph-fscrypt-rmw-hole-2375b8cb464b

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


