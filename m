Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174501;
	b=DQDVv17FwJvatzpteedlEcJZ7LuewWlM/E7o2SorlX3C0UDCvFmJjQ+5deESTrsNYZkX
	 FiLUlMBHaEdg0S6BZePgPqOky2SVx85B4p0ILCnPCrsFpX72ru77ND7nFCaukCK3cGks7
	 KYnsBZvRGpmExjmrOQeT954e4M+PDdi838gkXNL8Yt/Aeme0kU49twDNaKF7h6ACL8gg4
	 Rk9vWGQM1h0qJe4LEtMJIC23HwBeI+NgS1etugF7970b4iAk+x18Dw4OIFJkOm5SeYTl9
	 sSOC4KeA8ePwTkW4jmb+WLaNwEetJuyGE1XSB32P87aGTTQAqFj0hu06i7397JovX0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174501;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dslh//67f/r6xVMZT4yjFmPjzELyR3TJ4S5imb1uMHc=;
	b=juRb6SSl9E2ziLWrQbZmCJ+mM5COev6TY13jiN/Xs2NkBRYPUzvVX9Opbil+8QVepJ1V
	 WjO3YIqjezNyEwzPdXYP1VWUPw41/kXkm3eit8h65P6j9YjqoBCsQL4CF+7ZGlOpV2gDD
	 WdQhX1OoJ+UI1P9oBtQ6mzz+elFYoBKIsNag8SG5LUI45RoF8NVn+u//EIRxqnJwW5tiF
	 9kK8MzynKIUKB3VIMC4pyEEt0+pTFwafIsVT7KuM1e0uG34O+bI7NSpnyFyw4EGjCaJtd
	 RINPm6Gn6nm/V8iHZd0BI8+oX7XI9YY4GgiD6XSqGq9ZCXWZs5YXMsgDyPPozIebO8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EH5ZKz+G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414BC606A33C;
	Fri, 25 Dec 2026 04:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EH5ZKz+G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798174500;
	b=OPa4O5MRLpmEyjxXBhHxTrmgLLUm1BluMe54mUsZtrw86QZ0rNg6ePewmjXFW/oYDqnS
	 p8ywgOpPdOLmLNYyMaaNAwgICISrmxnvmFMMbdzgvQ6sdWbWfIEMYyXtbhxX4pD3TY+Iu
	 5mppru5p+S0ePCgN21Xvsy2c2cTEaPDTSgX0jomjaLavpOBt5YLuMzsmzwrydQfdBZDkz
	 PCskhTdPzeXL9WMM4APm0Juf9SXMhnPZdQjAb4R/7a8YL0TGVQi8UGarBN79R7XwUWYGi
	 Lf6eOCd9UIVuTlQjoCQpOradFQxaqll9pSCQt/V6RbojLv11L2cuHvH4oe93u8mDSFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798174500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dslh//67f/r6xVMZT4yjFmPjzELyR3TJ4S5imb1uMHc=;
	b=Rc7hLFnnkQBYNQYbkCTq1RWuJz32c40TDRnCx9F7voMZFWqa/yt6oRSsybYe6T6/eo/J
	 BYkpnmewsQXx+t4XkchI7KXkqoXU53+zoUApevmv73A0NYVpVMhYuCERdrTv8z11tkVxQ
	 ROXA0zpl5vs3fuk1X7Qu5gAwUk9pmih123NBDfb68m7VVRNiU+9BJNDkCm8VL3efM7RE/
	 m94eGWR1r0GDuA8dTsx7z9i/IqunZVULzBmvh5mLJh60cWBoH37nnZLzfEB8SK3T9rpoI
	 33bZmeiys0h3svO9EJ45rbodhPm/5B6+G+walN8gdU5Q5pt2G2bujJclOp4r6hG83cA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6D331F000DD;
	Fri, 25 Dec 2026 04:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174500;
	bh=dslh//67f/r6xVMZT4yjFmPjzELyR3TJ4S5imb1uMHc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EH5ZKz+G78PqQSRavhouyDYe70gO4jBgGCAzkLjVnVkpGT5U5NYJIE1v6FDh4gywc
	 IwR4LIRKKXACMNgxw9O0R7fzjLN5LmgD/05Obq215H8WtcZX8ctnTdfGzynoS8o1Sq
	 ssjxAmXg1yKmMjEz7eGtQsCduPz/nDnHe627jl3SxZPEuzB43y5ruiJXX84dPgC1Gq
	 siWDZ5Lu61H7vB9QewoiZp+RtIj81yKpqoLfZW1Hd5hR2/SRL9IqwI2gTSD9QfZ5yQ
	 zMWM6gdQxledFL2PiOVFZ903r59IibLWhqwg1x3aUDYvBbMfwMYkZS8IxgH9LMDoMa
	 U+loYSX/rNFxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FF6957830;
	Fri, 25 Dec 2026 04:54:58 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 05:54:50 +0100
Subject: [PATCH 1/3] ceph: clean up the page at the old EOF when a file
 grows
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
Message-Id: <20261225-ceph-eof-page-v1-1-67834e1d1060@clyso.com>
References: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
In-Reply-To: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Max Kellermann <max.kellermann@ionos.com>, 
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798174496; l=11966;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ALNDrr+bCiIL6DCph+FPrvLDwqMUvk1F8dUX1RmFMsc=;
 b=b+QLuIH2yhKN+K/M+L4aNabPhft1zBWzhp8SNwZKp02+CVYeTxBXS/hPGa2cCXNKSlHPn8+1m
 Abcpy3sT2JaAPeDkeFk/Df7xNXKcS8vjhNhsyW77a2MZiY8m1loV21P
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

An application can store something after the EOF through a shared mapping,
up to the end of the page.  If the file grows before that page was written
back, it becomes part of the file, also on the OSDs, instead of zeros.

With a snapshot, data gets lost:

  - store to the last page through a shared mapping, take a snapshot
  - ftruncate() up
  - store to the same page again, after the old EOF

The page was dirtied before the snapshot and is still writable, so the
second store doesn't cause a fault.  The page is then written back as data
of the snapshot, up to the size that the file had there, and is clean after
that.  The second store never gets to the OSDs.

Other filesystems use pagecache_isize_extended() for this, but that does
nothing unless the block size is smaller than a page.  That of ceph is 4M,
or 4K for encrypted files.

Clear what is after the EOF before ftruncate(), a write or
copy_file_range() makes the file grow.  Doing that afterwards is too late
if writeback runs in between, and could hit what another thread has stored
since then.  Look at the size with the page locked and write-protected, as
other writers may have changed it.

When the size was changed, write-protect the page again.  The next store
gets to ceph_page_mkwrite(), which has the data of the snapshot written
back first.

copy_file_range() doesn't lock the inode, but compared the end of the copy
with the size that the file had before.  If somebody else wrote beyond the
end of the copy meanwhile, it made the file shorter and that data was lost.
Read the size after the copy.

The size is changed by the completion of an asynchronous O_DIRECT write,
which can't wait for the lock of the page.  Do such a write synchronously
if it leaves a gap after an EOF that is inside a page.

The next patch relies on this: it clears the page after the size of the
snapshot when writing it back, which must not hit newer data.

Files with wrong data on the OSDs, on a KASAN and lockdep kernel.
Writeback was delayed by 250 ms in the snapshot tests:

                                                 before      after
  store after the EOF, then grow by
    ftruncate()                                  6 of 6      0 of 6
    write() to another page                      6 of 6      0 of 6
    write() to the same page                     8 of 8      0 of 8
    O_DIRECT write                               6 of 6      0 of 6
    asynchronous O_DIRECT write                  8 of 8      0 of 8
    copy_file_range()                            8 of 8      0 of 8
  same, with writeback while the file grows      18 of 18    0 of 18
  snapshot, grow, store: data lost
    ftruncate() or write()                       12 of 12    0 of 12
    asynchronous O_DIRECT write                  8 of 8      0 of 8
  write beyond the end of a copy_file_range()
    that is running: data lost                   8 of 8      0 of 8

fsx of xfstests with "-e 1", which stores garbage after the EOF as in
generic/363, failed for 5 of 5 seeds before.  With this series, all 5
completed 6000 operations.

What another thread stores to the page right after the file has grown, or
appends during a copy_file_range(), is kept (48 of 48 files, with delays
added to hit these cases).

Fixes: 1d3576fd10f0 ("ceph: address space operations")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c  | 77 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ceph/file.c  | 27 ++++++++++++++++----
 fs/ceph/inode.c |  6 +++++
 fs/ceph/super.h |  2 ++
 4 files changed, 107 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..6c40a5a870fe 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -4,6 +4,7 @@
 #include <linux/backing-dev.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/rmap.h>
 #include <linux/swap.h>
 #include <linux/pagemap.h>
 #include <linux/slab.h>
@@ -1048,6 +1049,82 @@ static u64 get_writepages_data_length(struct inode *inode,
 	return ret;
 }
 
+/* Write-protect a locked folio, so that the next store to it causes a fault. */
+static void ceph_folio_mkclean(struct folio *folio)
+{
+	/* see folio_clear_dirty_for_io() */
+	if (folio_mkclean(folio))
+		folio_mark_dirty(folio);
+}
+
+/**
+ * ceph_clean_eof_folio - clean up the page at the EOF before a file grows
+ * @inode: the inode
+ * @to: the new size, or where the data starts that a write puts beyond the EOF
+ *
+ * What was stored after the EOF through a shared mapping must not become part
+ * of the file.  Call this before the size is changed: from then on, a store to
+ * the same place is valid.
+ *
+ * pagecache_isize_extended() does nothing for block sizes from PAGE_SIZE on.
+ */
+void ceph_clean_eof_folio(struct inode *inode, loff_t to)
+{
+	loff_t size = i_size_read(inode);
+	struct folio *folio;
+	loff_t pos, end;
+
+	if (size >= to || !offset_in_page(size))
+		return;
+
+	folio = filemap_lock_folio(inode->i_mapping, size >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return;
+
+	ceph_folio_mkclean(folio);
+
+	/*
+	 * Another writer may have made the file grow.  Now that nobody can
+	 * store to the page, what is after the size isn't part of the file.
+	 */
+	size = i_size_read(inode);
+	pos = folio_pos(folio);
+	end = min_t(loff_t, to, pos + folio_size(folio));
+	if (folio_test_dirty(folio) && size >= pos && size < end)
+		folio_zero_segment(folio, size - pos, end - pos);
+
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+/**
+ * ceph_wrprotect_eof_folio - write-protect the page at the old EOF
+ * @inode: the inode
+ * @from: the old size
+ * @to: the new size, or where the data starts that a write puts beyond @from
+ *
+ * Call this when a file has grown.  If a snapshot was taken, the page may still
+ * belong to it, and what is stored from now on doesn't.  It is up to
+ * ceph_page_mkwrite() to write back the data of the snapshot first.
+ *
+ * Don't clear anything here, it may have been stored after the file grew.
+ */
+void ceph_wrprotect_eof_folio(struct inode *inode, loff_t from, loff_t to)
+{
+	struct folio *folio;
+
+	if (from >= to || !offset_in_page(from))
+		return;
+
+	folio = filemap_lock_folio(inode->i_mapping, from >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return;
+
+	ceph_folio_mkclean(folio);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
 /*
  * Write a folio, but leave it locked.
  *
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..20c9227ad063 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1546,6 +1546,7 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 	struct timespec64 mtime = current_time(inode);
 	size_t count = iov_iter_count(iter);
 	loff_t pos = iocb->ki_pos;
+	loff_t eof = i_size_read(inode);
 	bool write = iov_iter_rw(iter) == WRITE;
 	bool pinned = iov_iter_extract_will_pin(iter);
 	bool should_dirty = !write && pinned;
@@ -1630,9 +1631,12 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 
 		/*
 		 * To simplify error handling, allow AIO when IO within i_size
-		 * or IO can be satisfied by single OSD request.
+		 * or IO can be satisfied by single OSD request.  But when a
+		 * write leaves a gap after the EOF, the page there has to be
+		 * cleaned up, and the completion can't wait for its lock.
 		 */
 		if (pos == iocb->ki_pos && !is_sync_kiocb(iocb) &&
+		    !(write && pos > eof && offset_in_page(eof)) &&
 		    (len == count || pos + count <= i_size_read(inode))) {
 			aio_req = kzalloc_obj(*aio_req);
 			if (aio_req) {
@@ -2463,7 +2467,7 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	bool direct_lock = false;
 	u32 map_flags;
 	u64 pool_flags;
-	loff_t pos;
+	loff_t pos, old_size;
 	loff_t limit = max(i_size_read(inode), fsc->max_file_size);
 
 	if (ceph_inode_is_shutdown(inode))
@@ -2589,6 +2593,9 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	inode_inc_iversion_raw(inode);
 
+	old_size = i_size_read(inode);
+	ceph_clean_eof_folio(inode, pos);
+
 	doutc(cl, "%p %llx.%llx %llu~%zd got cap refs on %s\n",
 	      inode, ceph_vinop(inode), pos, count, ceph_cap_string(got));
 
@@ -2618,6 +2625,8 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 							 &prealloc_cf);
 		else
 			written = ceph_sync_write(iocb, &data, pos, snapc);
+		if (i_size_read(inode) > old_size)
+			ceph_wrprotect_eof_folio(inode, old_size, pos);
 		if (direct_lock)
 			ceph_end_io_direct(inode);
 		else
@@ -2634,6 +2643,8 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		 * can not run at the same time
 		 */
 		written = generic_perform_write(iocb, from);
+		if (i_size_read(inode) > old_size)
+			ceph_wrprotect_eof_folio(inode, old_size, pos);
 		ceph_end_io_write(inode);
 	}
 
@@ -3143,7 +3154,7 @@ static ssize_t __ceph_copy_file_range(struct file *src_file, loff_t src_off,
 	struct ceph_cap_flush *prealloc_cf;
 	struct ceph_fs_client *src_fsc = ceph_inode_to_fs_client(src_inode);
 	struct ceph_client *cl = src_fsc->client;
-	loff_t size;
+	loff_t size, copy_off;
 	ssize_t ret = -EIO, bytes;
 	u64 src_objnum, dst_objnum, src_objoff, dst_objoff;
 	u32 src_objlen, dst_objlen;
@@ -3282,7 +3293,7 @@ static ssize_t __ceph_copy_file_range(struct file *src_file, loff_t src_off,
 			goto out_caps;
 	}
 
-	size = i_size_read(dst_inode);
+	copy_off = dst_off;
 	bytes = ceph_do_objects_copy(src_ci, &src_off, dst_ci, &dst_off,
 				     src_fsc, len, flags);
 	if (bytes <= 0) {
@@ -3297,9 +3308,15 @@ static ssize_t __ceph_copy_file_range(struct file *src_file, loff_t src_off,
 	file_update_time(dst_file);
 	inode_inc_iversion_raw(dst_inode);
 
+	/* Others may write to the file meanwhile, the inode isn't locked. */
+	ceph_clean_eof_folio(dst_inode, copy_off);
+	size = i_size_read(dst_inode);
 	if (dst_off > size) {
+		bool check_caps = ceph_inode_set_size(dst_inode, dst_off);
+
+		ceph_wrprotect_eof_folio(dst_inode, size, copy_off);
 		/* Let the MDS know about dst file size change */
-		if (ceph_inode_set_size(dst_inode, dst_off) ||
+		if (check_caps ||
 		    ceph_quota_is_max_bytes_approaching(dst_inode, dst_off))
 			ceph_check_caps(dst_ci, CHECK_CAPS_AUTHONLY | CHECK_CAPS_FLUSH);
 	}
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..ececb401d0c9 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -2711,6 +2711,9 @@ int __ceph_setattr(const struct mnt_idmap *idmap, struct inode *inode,
 	char *path;
 	bool do_sync = false;
 
+	if (ia_valid & ATTR_SIZE)
+		ceph_clean_eof_folio(inode, attr->ia_size);
+
 	dentry = d_find_alias(inode);
 	if (!dentry) {
 		do_sync = true;
@@ -3036,6 +3039,9 @@ int __ceph_setattr(const struct mnt_idmap *idmap, struct inode *inode,
 	if (err >= 0 && (mask & CEPH_SETATTR_SIZE))
 		__ceph_do_pending_vmtruncate(inode);
 
+	if (err >= 0 && (ia_valid & ATTR_SIZE))
+		ceph_wrprotect_eof_folio(inode, isize, attr->ia_size);
+
 	return err;
 }
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..062b329bbf8d 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1466,6 +1466,8 @@ extern void __ceph_touch_fmode(struct ceph_inode_info *ci,
 extern const struct address_space_operations ceph_aops;
 extern const struct netfs_request_ops ceph_netfs_ops;
 int ceph_mmap_prepare(struct vm_area_desc *desc);
+void ceph_clean_eof_folio(struct inode *inode, loff_t to);
+void ceph_wrprotect_eof_folio(struct inode *inode, loff_t from, loff_t to);
 extern int ceph_pool_perm_check(struct inode *inode, int need);
 extern void ceph_pool_perm_destroy(struct ceph_mds_client* mdsc);
 int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invalidate);

-- 
2.53.0


