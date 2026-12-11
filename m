Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971800;
	b=W/3xzfT8F5DrNuqLNJP44dbM2tlVuO9fJLhcEi/nclCgn1NrFkNwap1sdwad261dcuu7
	 C7JZQ0IvbbpK2UGsjaeRkcTl/8qaHowsQ04f1mUR9M8UTgpmrodqgZUKYaicI0F2xoGwG
	 8GAKCi7FDV9YI0o+yrm72KQaGn0WdlGfomYUhl15PPwuqvPXDuJDbQO6dD80YZapwktuK
	 gXArilpbzWe3osLDDzEbh7LNI9SiFXy+DPEjvA93mtdA0g0Bvt01+HWVGy19FYOxNR8SA
	 Km3u3U8/RoCr5YRTXBn5OgO/y+F3CkKX0AMkYQZ+QxjDfcAyfd/G6s9vXpl+Bsy7hnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971800;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hnPVpgbW8ehzIKj+9zCph1TfCnKut7JhDwyT2XRkcIw=;
	b=jEjpLykvhaI4Cn7AuVoc1AoTccAfHCe0OF2DvmwAnSIzerROrQIBS76vKyXha5ixj/wY
	 0fpYBZS9lMk7x/EcxduFTL0h+srF7Y5s+PQsgBtdnB2++lkfNdVUVA1CYOIpGNuLm2F/i
	 PVF//ctklVIZD0VN6xYpf10dhloPQm2UkrE4qI3CojlAV9mIAQsV6azc+yvBC229feRj+
	 JugnNggSDORDQ/TxI0fdw9ZWKUBnjFb0UTQ37/84kr27j/3jTLv+82mgfKbS4Pp62jwI2
	 W8zS+EsLFSGb3oJtYpW5vyk/ggfcVz1scy0laPPB5Kvj3FlqOnlR28gvM5UbqAspcYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca8mxmS8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9D7606A6A1;
	Fri, 11 Dec 2026 06:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca8mxmS8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971800;
	b=xIFBToj7QvH+C3TX+XHYlkpY48NWkWx1Vb2otJTKxstu2iDhyPiUbpk5kURTCyCJyLWk
	 2F7SVfuogqj2JtbzEx4NlaE2Cqnl+Jfazz2NpxzzGIGiZOeIQBPS8SRBAIVE7up7KxJQP
	 tlPQREhbFG3GvI9Az+45xxl9JNfZIJ0GmfdvIEvJOd2J8n3uNXSXB1hLDv2wqUn9fjMvf
	 nsPLxoZ3s2L5u8Pzn5eWyNTI8Z0zLLkegLixuzyeruz1BhxGSZaY8W0vVX8eTLSyYzvdn
	 OgYGD0jshvhPc1ENrbqn1dq7y5MdihNzwIvattw7KecNbNCbpXw+NTtCL2ISUsqB9sA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hnPVpgbW8ehzIKj+9zCph1TfCnKut7JhDwyT2XRkcIw=;
	b=GhAf4YRQ1UMS3bdZRN+CqEQ4DJJZE4C5kIcK+lIqXgNU4vA1E1vrZQo6P4ssW51Z5ICT
	 wGiWT1Sz23nd/dJFponOalYdgU3rFQ0nj8ejkYA6GGpV7rk6f3Z5hUUqn/+gfo6b8+KIZ
	 exQETrJNSBGNtezA2qAQi9N0xztGFD3NI83PdJajQPRnNuUt2hHLRPOV7Fi4Md/Cs3EP9
	 x6qrGEfoTFr9HG/EPrNgXgMbhOig0NYth+OreTnX3cCEVPL5GOvQbqFbLHTR8WuUBZ042
	 sm+8eqWhq5F8VYOdYpiso0eeA8nJbKqFf30JuivdXsAs6W3wYcbvdFMmVDdQGm0kgdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 048B81F00A11;
	Fri, 11 Dec 2026 06:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971800;
	bh=hnPVpgbW8ehzIKj+9zCph1TfCnKut7JhDwyT2XRkcIw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ca8mxmS8lJcjecQckwtu9z5I0Mf4oWqr4gjPmRXo5/b1T7XMDOzkYO0pwlucu5S7X
	 mXuutN+6sS634zz2Ie9JyOs4eK29AwacY/XRiteT3+Z4FKEoQ20bNkWa1EZj7Xb4hG
	 1f7jH4D8C+aT1sZlFymZV3s1gUYX2q7R3a9+gPMWhClZegwnlCLDFdzlOt4BXC4Wd7
	 ZPDa1K3JL1MmNnE5Ir4Z4u7+kNW6IYzh6/jwmml7V2TSsvf3MY0DuTn4dGvbkpjgPI
	 7lVejHvEm+s/8AEdS7wXO9YHWya7cmXocypmjq8Wi5FmWGJeMRmoyZ1Mxjw5EZ5RJ6
	 QJ+ihTlvltUfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0D5C525A4;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 07:49:52 +0100
Subject: [PATCH v4 5/6] ceph: keep a mapped write from overwriting O_APPEND
 writes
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
Message-Id: <20261211-ceph-append-excl-v4-5-33158ce731d2@clyso.com>
References: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
In-Reply-To: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anthony D'Atri <anthony.datri@gmail.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971794; l=9968;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=GGd63KG4oTHFySEcH6Me5/fzuS/8/XPEOwtgCgfUo0M=;
 b=Um0L/r3GdTrNMcJW8Wxibk2F79npH2Lzbi3Fk4WguhoaR0xE3xaMbt0NQ5MnRb/q/hEsGSTDi
 xDlHpTiZCuxAUYVkDltn+1+DqhOpGrHGyegKDdcvUx+BHcPkCCAoIcK
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A store through a shared mapping while the filelock is in MIX dirties a
folio without Fb, and nothing kept Fw for it: the revoke of Fw was
acked at once, the MDS gave the next O_APPEND turn (Fx) to another
client, which appended to the folio's range, and our writeback then
sent the folio whole over those records (zeroes past the EOF we read
it at).

So with an MDS that serializes O_APPEND writes, keep Fw while the inode
has dirty folios, as Fb is kept for them, and write them back when Fw
is revoked.  And have ceph_page_mkwrite() read a clean folio again from
the OSDs before it dirties it while the page cache is not coherent (no
Fc, Fx or LAZYIO): the folio may be older than the records appended in
the turns since it was read.  That read needs no flush: the folio is
clean and not under writeback, and a flush could fail the fault with
the error of an earlier writeback that fsync() should report.

This costs a revoke of Fw a writeback, and a mapped write in MIX an OSD
read per clean folio; a failed read fails the fault, as a failed read
fault does.  Other writes in MIX (pwrite() past EOF, a client without
the turns) can still be overwritten by such a writeback; that is not
changed here.

  two clients appending 64-byte records, 1500 each, while a third
  process on the first client stores a byte through a MAP_SHARED
  mapping of the file (one process per writer):

  | version            | runs | lost records | time    |
  |--------------------|------|--------------|---------|
  | without this patch | 3    | 445-677      | 64-93 s |
  | with it            | 4    | 0            | 7-95 s  |

Link: https://tracker.ceph.com/issues/7333
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c  | 37 +++++++++++++++++++++++++++++++++++++
 fs/ceph/caps.c  | 33 ++++++++++++++++++++++++++++++---
 fs/ceph/file.c  | 43 ++++++++++++++++++++++++++++++++++++-------
 fs/ceph/super.h |  1 +
 4 files changed, 104 insertions(+), 10 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 0ec0c4e48dc6..b5e86d9e15d8 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -2947,6 +2947,34 @@ static bool ceph_have_dirtyable_caps(struct inode *inode)
 	return ret;
 }
 
+/*
+ * Read a clean, locked folio again from the OSDs before a store through
+ * a mapping dirties it while the page cache is not coherent (no Fc, Fx
+ * or LAZYIO).  It may have been read before another client appended to
+ * its range, with zeroes past the EOF of then, and is written back
+ * whole.  With an MDS that serializes O_APPEND writes no O_APPEND write
+ * can come between this read and the writeback: it needs a turn, we
+ * hold Fw from here on and keep it until the folio is written back
+ * (__ceph_append_dirty_caps()), and the size the read stops at came with
+ * that Fw, after the last turn flushed its size.  Other writes in MIX
+ * (a pwrite() past EOF, a client without the turns) are not covered;
+ * they never were.
+ */
+static int ceph_refresh_folio(struct inode *inode, struct folio *folio)
+{
+	size_t len = folio_size(folio);
+	ssize_t ret;
+
+	folio_wait_writeback(folio);
+	ret = ceph_sync_read_folio(inode, folio);
+	if (ret < 0)
+		return ret;
+	if (ret < len)
+		folio_zero_segment(folio, ret, len);
+	flush_dcache_folio(folio);
+	return 0;
+}
+
 static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 {
 	struct vm_area_struct *vma = vmf->vma;
@@ -3046,6 +3074,8 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 	spin_unlock(&ci->i_ceph_lock);
 	if (coherent)
 		ceph_drop_nofc_folios(inode);
+	else if (ceph_has_inline_data(ci) || !ceph_append_excl_supported(ci))
+		coherent = true;	/* nothing to refresh */
 
 	/* Update time before taking folio lock */
 	file_update_time(vma->vm_file);
@@ -3063,6 +3093,13 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 		}
 
 		snapc = ceph_find_incompatible(folio);
+		if (!snapc && !coherent && !folio_test_dirty(folio)) {
+			err = ceph_refresh_folio(inode, folio);
+			if (err) {
+				folio_unlock(folio);
+				break;
+			}
+		}
 		if (!snapc) {
 			/* success.  we'll keep the folio locked. */
 			folio_mark_dirty(folio);
diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 29973d467808..708aea5318bc 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1084,6 +1084,28 @@ static int __ceph_append_turn_caps(struct ceph_inode_info *ci,
 	return 0;
 }
 
+/*
+ * Dirty folios are writes that have not reached the OSDs yet.  Under Fb
+ * the revoke of Fb waits for them, but a store through a shared mapping
+ * dirties a folio without Fb (the filelock in MIX).  Giving up Fw then
+ * would let the MDS hand an O_APPEND turn (Fx) to another client, which
+ * appends to the folio's range before our writeback sends the folio,
+ * whole, over its records.  So with an MDS that serializes O_APPEND
+ * writes keep Fw until the dirty folios are written back.
+ */
+static int __ceph_append_dirty_caps(struct ceph_inode_info *ci,
+				    int implemented)
+{
+	struct ceph_cap *auth = ci->i_auth_cap;
+
+	lockdep_assert_held(&ci->i_ceph_lock);
+
+	if (ci->i_wrbuffer_ref && auth &&
+	    test_bit(CEPHFS_FEATURE_APPEND_EXCL, &auth->session->s_features))
+		return implemented & CEPH_CAP_FILE_WR;
+	return 0;
+}
+
 int __ceph_caps_used(struct ceph_inode_info *ci)
 {
 	int used = 0;
@@ -1631,6 +1653,7 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 	 * would otherwise do so.
 	 */
 	used |= __ceph_append_turn_caps(ci, cap->implemented);
+	used |= __ceph_append_dirty_caps(ci, cap->implemented);
 	dropped = cap->implemented & ~(cap->issued | used);
 	cap->implemented &= cap->issued | used;
 	if (dropped) {
@@ -2358,6 +2381,7 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 	 * with the grant, complete before the write took its cap refs.
 	 */
 	used |= __ceph_append_turn_caps(ci, implemented);
+	used |= __ceph_append_dirty_caps(ci, implemented);
 
 	revoking = implemented & ~issued;
 
@@ -2500,11 +2524,13 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 			 *
 			 * Let's queue a writeback for it.  The same applies when
 			 * LAZYIO is revoked while it was covering for BUFFER
-			 * (dirty pages exist, but BUFFER isn't issued).
+			 * (dirty pages exist, but BUFFER isn't issued), and to
+			 * Fw kept for them (__ceph_append_dirty_caps()).
 			 */
 			if (S_ISREG(inode->i_mode) && ci->i_wrbuffer_ref &&
 			    (revoking & (CEPH_CAP_FILE_BUFFER |
-					 CEPH_CAP_FILE_LAZYIO)))
+					 CEPH_CAP_FILE_LAZYIO |
+					 (cap_used & CEPH_CAP_FILE_WR))))
 				queue_writeback = true;
 		}
 
@@ -5645,7 +5671,8 @@ int ceph_encode_inode_release(void **p, struct inode *inode,
 	int ret = 0;
 
 	spin_lock(&ci->i_ceph_lock);
-	used = __ceph_caps_used(ci);
+	used = __ceph_caps_used(ci) |
+	       __ceph_append_dirty_caps(ci, CEPH_CAP_FILE_WR);
 	dirty = __ceph_caps_dirty(ci);
 
 	doutc(cl, "%p %llx.%llx mds%d used|dirty %s drop %s unless %s\n",
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index e74ebf3b3509..633fff2a2305 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1071,9 +1071,9 @@ enum {
  * If we get a short result from the OSD, check against i_size; we need to
  * only return a short read to the caller if we hit EOF.
  */
-ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
-			 struct iov_iter *to, int *retry_op,
-			 u64 *last_objver)
+static ssize_t ceph_sync_read_osd(struct inode *inode, loff_t *ki_pos,
+				  struct iov_iter *to, int *retry_op,
+				  u64 *last_objver, bool flush)
 {
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
@@ -1100,10 +1100,12 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 	 * but it will at least behave sensibly when they are
 	 * in sequence.
 	 */
-	ret = filemap_write_and_wait_range(inode->i_mapping,
-					   off, off + len - 1);
-	if (ret < 0)
-		return ret;
+	if (flush) {
+		ret = filemap_write_and_wait_range(inode->i_mapping,
+						   off, off + len - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	ret = 0;
 	while ((len = iov_iter_count(to)) > 0) {
@@ -1283,6 +1285,33 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 	return ret;
 }
 
+ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
+			 struct iov_iter *to, int *retry_op,
+			 u64 *last_objver)
+{
+	return ceph_sync_read_osd(inode, ki_pos, to, retry_op, last_objver,
+				  true);
+}
+
+/*
+ * Read a locked, clean folio that is not under writeback again from the
+ * OSDs, see ceph_refresh_folio().  Nothing in its range is to be written
+ * back, so do not flush: that would also take the error of an earlier
+ * writeback away from fsync() and fail the page fault with it.
+ */
+ssize_t ceph_sync_read_folio(struct inode *inode, struct folio *folio)
+{
+	size_t len = folio_size(folio);
+	loff_t pos = folio_pos(folio);
+	struct iov_iter iter;
+	struct bio_vec bv;
+	int retry_op = 0;
+
+	bvec_set_folio(&bv, folio, len, 0);
+	iov_iter_bvec(&iter, ITER_DEST, &bv, 1, len);
+	return ceph_sync_read_osd(inode, &pos, &iter, &retry_op, NULL, false);
+}
+
 static ssize_t ceph_sync_read(struct kiocb *iocb, struct iov_iter *to,
 			      int *retry_op)
 {
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index da38741a1c0a..33bcecf4a2f0 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1572,6 +1572,7 @@ extern int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 extern ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 				struct iov_iter *to, int *retry_op,
 				u64 *last_objver);
+extern ssize_t ceph_sync_read_folio(struct inode *inode, struct folio *folio);
 extern int ceph_release(struct inode *inode, struct file *filp);
 
 /* dir.c */

-- 
2.53.0


