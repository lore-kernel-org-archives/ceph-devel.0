Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798858109;
	b=T293kWnVMjN7d4g4Hp5ruztBcGsMkmVHdwkKofn+dyoBOsE+V5zZC9L7pkt3GjnorkXN
	 hvjY0BtkL8uSdsPWnp/c4uiRRaGAt9Rh77uvjIiqp9qAOqSolp1fGy954kqw0QXGJtLEe
	 jcjcvyG5Wux/FXtyCOm/XfHJPEIzbpl772p385yWlS7i96GtpCJnzLbXfgZHnjdKE0Ew6
	 sSasNnS32GU8fyyjH3aJC988L0E73kQo070HHd5Q20Cy00oXyPhe6aHSxKRSW684N6CJQ
	 37hLRPXGg+mkl2EGOTAS0ZOoOY8Zv3geMQFXcYx/eInxKKKYO00DwuyHhUvXC6uNl+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858109;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hR2ennK2rnIajQ5jgp7bG58SBmWKlkaPscO/SP5o6iU=;
	b=IUcWtZFAZ1g4qkRTrW8tPWGdYZmWHlBK4Yas1K1t+JymF2ICjWYpJjM0XU+pC+c3+L8I
	 dp2uJIaRATE9gb8WqSf+mIG68y+Za+LhoIz6Twu3TuyXWhuUCmfrjW1IO1AvjPtro5qsS
	 D6MTinsLlPH8LplSR+iYgiphNExVhmcvlzOow6eiEbHEEMELpXrxBsyWAmclsAptFhfQV
	 HzMgCgdyds69Ydcc9T/9V2AQTcP2jUDuIDI2KUBknN2cYnAO9q6gXN2sheeOSWs1D4S1X
	 M5TR86okO6g8wkLvWJSA34Gzinvy0zbKzOQibf5nH1AIj0akkL72W8bjXVXVaL5BVEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlalR1Wx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0EA606A31F;
	Sat,  2 Jan 2027 02:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlalR1Wx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798858108;
	b=dEZO5vkT5qTJjgmk4yL2wDhwU5jYhoLDamoIDvwZUFj5YopG5pB2Nke4SiacYpP4KFXa
	 tGY1Mq58RVCoOkuvIKke2YLwg++PYTkcxCCj1BFSmVS2bTzPByY8tugWu4ogKNcwg7l3g
	 n6+EUPijLTDhFiTt7nVGgGJW+bbXswLX6KMrWPVUZicl/6ocK5331SFm0fISYAiH6Fu3z
	 oxLINj2ePbbkohmt64LG+wsoiEc2L6RgvuunKB2/0xhZysS7nA/8RjKIb+h+cpQGZUaDN
	 41nDICol572e8+elJb/q3WxdQNQuCndXe6qlBCDq9jVBEb9jnblxRzLojezhKliBY2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798858108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hR2ennK2rnIajQ5jgp7bG58SBmWKlkaPscO/SP5o6iU=;
	b=aaTw1Fj0fxzJtpXo22OB/pmHo5bgS+XaADeDxlxx2pEpkJhNGzi3+35M0Lx60IrWJcS3
	 FWXa6wdFPXnKXQBegt3ATcUZ67paccpFOX+CPVPwoKJkrFLu7eFeKwDJ0HbCmrmRsI14v
	 gCQSt+rc1JZ1yO4PAxDJSSv9+OgbLVqutnvAAjw9IC1WniIZhXZvgD8nkvegt34KLGafU
	 PMgLWM/2uIuPnKBL7eRgrEI19Krt/kkQNGLf7vTPy4hlOHDIKVe/bqNBQFNwoIH+XKJcw
	 zfgq9qImuM5+IOM9jYoXIkin651RxgoiUxUyWAmQ55K8qhtjj5M5pXE6hFBIzg7YU1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A88DA1F000CA;
	Sat,  2 Jan 2027 02:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798858108;
	bh=hR2ennK2rnIajQ5jgp7bG58SBmWKlkaPscO/SP5o6iU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TlalR1WxYj8dMwmFHIxMSQJ1Hm5UFnX2yJfCqe2ptJPF4y8p0g+9698nrmio52MaK
	 rTuloOHM1PVJCwOEHInIEg/fXOMnEE9wNbZl+rhWYG0oGiV9ll90d9jUEkHQgU+A5g
	 KfdgRDFVzXNXWS7Y0u8YcEM9/VZu4oiCuuLabnTQKSrSZXccgk5qrzPuD/wcyfKFRI
	 kmkwIUojszedKz25Ffyb+tKw0aTP0pruQa9+Jt5kf9Z4WzJo0KgvWpghX4xXyZwXUG
	 bJpPWIN/92PZzaCMoyzaeB3nUY3hKB6B1T2KRvkRzlC40UUFD4HcYTfpWjMUTaG0iP
	 vIJoVDm7uypZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F0C38593F4;
	Sat,  2 Jan 2027 02:48:26 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 03:48:22 +0100
Subject: [PATCH] ceph: zero the holes that a partial write to an encrypted
 file reads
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
Message-Id: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrmkyjCjGqxAWTi1OjcKkHf9Cu
 LujLr/FewsYq7DBoVpA+SEm81TQ1BVQPE5nRjkVg3e+c43zSJwijkb6Thn19sQ4Xxn9ptuGPYV
 21wYobVIe5fX79sPfdg8Xpvydwbp+ABePyKN5AAAA
X-Change-ID: 20270102-ceph-fscrypt-rmw-hole-2375b8cb464b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798858104; l=7353;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=VZThY7OsTNo229PwCpz5UWCtD377f089OW9N8qFjYC0=;
 b=5gtZ61u2Ay2Z7KKUzwSS0/tx9y5WfSbR/xNA0tXBiSPGxmAL2F9CQW8pgXv/jYbkuxZZQU9sV
 LcoChR50WDBCxX+o+TJc3nJTNshKA/s/bM6bHG2JKi38Jd4XdwSWPni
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
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Testing this needs "ceph: don't decrypt a sync read that found no object",
sent separately: without it, reading a hole can crash the kernel.  The two
patches do not depend on each other otherwise.
---
 fs/ceph/file.c | 109 ++++++++++++++++++++++++++-------------------------------
 1 file changed, 49 insertions(+), 60 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 09993acee60a..3b7cdc3577a3 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1854,6 +1854,37 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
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
+	    ceph_sparse_ext_map_end(op) != CEPH_FSCRYPT_BLOCK_SIZE)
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
@@ -2052,16 +2083,14 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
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
@@ -2069,66 +2098,26 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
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
base-commit: 5f079b892c317c89c2dbc0d0135e55b33d11a9dc
change-id: 20270102-ceph-fscrypt-rmw-hole-2375b8cb464b

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


