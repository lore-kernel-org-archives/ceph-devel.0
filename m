Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971798;
	b=MEJrr53B19gs/Dqz+f6YcuPK8d/23rau4mGevJMuY/haHdGr2Cf21kTK4c0Ln11Y6V5U
	 w4bmvzTlgsfmsupiYHXtSaZ49IKULvAUHGD+Y/RZG+auDv5xwgQ/DeduF+vXxE7GON8Fx
	 XQHHqPuRqkh43CBJdxs80nKVGnt6I2xe8u29aEWO2NX2+ddDvzC+cIwYluWz14LuU3HqQ
	 9jZRq/tsmtzeaCRJcNnRt1ONS1REZi/lsUU3/Y57yI2JamUgMJnKUYoNRuTmzkzdB3a+X
	 gLJ/Oo3RG+Q3yKujZtRTPSVhf4w33ikew4Qcp8PweOgaW6cyamPWGJ81athzOSeLSHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971798;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L4WXccsRfzY+kXlM9FK0MdLEYJi2Emkpb/Nbrht7YNA=;
	b=PgtmCHKjRDR0RTued74SqsRWuvNgGTaAaV+60hvWmqvVe/R1Q25H6FicvtJpCPKcM0q5
	 Qa8UWFPWc82wDVpamOI9wZQAAWKCCyqB6q1I5eCQZATGRRTIqImKW3jQXPGLcipEYBrZU
	 6nFDUXZlOvcjkvZTNbAbmWpDz2jMD2FXZcm3v6LuIfT/KytaDWv6SUQcjrXnlc+YDzAA5
	 9AiL0j/7Q6dw8L6O1JcWwoZ9hBgsrwuUhiWG12rURH2PnfLzMGVso52tXOPpXgJIQ6hYw
	 akDd2kWKvabQHmDv0rk3eeganJmc9RC4RUcKd8yNFXVrFcYmjf4hGyUsVcbbTdqQVkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9y2t6O9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C65606A31A;
	Fri, 11 Dec 2026 06:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9y2t6O9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971798;
	b=KR130HCn/n45RKn6MNcuW37X+3aJKCNNLSZAt6X08XSBbPl6ityk1lJkker4pPq6Nno+
	 qfP9rz/r5h6h3tRw/rPBoyPGliZquLsdIdqdiTjVDrYnJBYP1vT5EE0dnc/RmJAnANhPY
	 HdqCk8bGqH95ZIhf3JweTAsqU+V1Q1hWR+sMeLaK0EdefIy2oVA/5Qop3yV9taIgyg/pF
	 9JN0VlcIlmCVdkbDNnDLMBDlwIXznPHn2bs85Od0ax1FRCJdCPQtcqHmvrI0SiISo5+h0
	 e/MoxwMRzB71ko5YqEo7g/3q6Lo2a3S1AJUD8mLHgGWYdg+6s5cm7PhOCT9cyLmIbSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971798;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L4WXccsRfzY+kXlM9FK0MdLEYJi2Emkpb/Nbrht7YNA=;
	b=b/mta8yXJeXPWd8MJZvgUrxdzg7C2kzUsd9e8bRpZc7EmSWnpXCsJUls6u+pG+RdkQFC
	 +NvNjXoq5/+imfdoeO03vTeqJdsslaI9m6U7JLtUQ5BfKZlZU9Uih1o0hkpdh72o7oSqD
	 CW1kauZGABVfDCIsw6RfaXiJ6BhN/FEyBF4PQagVQHPDPy59c8bwld/9ud+8QEdHT7l8Q
	 qog0GPuTROEGS+VknNzwpXblBbFMWPaUJ6lAuZeo8cOuah3BdfasiT6QyJXVvClM/MB2N
	 +y5V3CHPjb5WtTpv53NKvN2a1cgZJLjWo3rKktmG10E6Fw5jAbBksoTp2hLDX4O28sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B2C61F00A04;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971798;
	bh=L4WXccsRfzY+kXlM9FK0MdLEYJi2Emkpb/Nbrht7YNA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O9y2t6O9rFBg9sFiqqcZ5FKCUMVXrjSb5ndDrQZ8OSKiYyz8Xmbk2JuE53PnAdbrt
	 IbAj2wLawtGL+ypAIf9QtABGF1mpvYrcYtmUdcI09Ioi73LTSMcccJf6LNg7n5OLH0
	 PdtSAs0lVV/BUAZOIJ4nIUhbfjh6PBOMPcvlSSmk9bfgATN7g9Ww0OjeYP4iAwCdPL
	 mPz+mjfLmBz3+ZUd/Hn/ExTj3dGnQPc/X6+OVGNtvtOjj7D8L+9q8HFBJ0QMDoqtIf
	 147xJGegSgznNT2hoBg8kzk/Iyc9VF2agivCd+E9T/61KpRKr66rjWNGGuyq+j7vNE
	 dDEM1XNLfGsOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24D7B52597;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 07:49:48 +0100
Subject: [PATCH v4 1/6] ceph: drop the folios cached without Fc before
 using the page cache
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
Message-Id: <20261211-ceph-append-excl-v4-1-33158ce731d2@clyso.com>
References: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
In-Reply-To: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anthony D'Atri <anthony.datri@gmail.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971794; l=11345;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=e9pr3V1nsLAqbzXMy/g5PqS+higLkgbln5H/a7xei6w=;
 b=OEyJrQO6NMYPPaDusBfQ0Kn1c9ypq5MnxlFbCmVO/CTZVzAAqz4aFlyftQCig2eIlYSg5OsvM
 977rc9P8oE4D5xqfkCz//EqOXsKW5bo+DUDWiDinHPl/IAIazglyuEK
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Folios can enter the page cache while this client holds neither Fc nor
Fx, so other clients may write the file at the same time: an mmap fault
with Fr only (ceph_filemap_fault() lets filemap_fault() read the folio
and the folios around it), or a read_folio() called directly.  Nothing
drops them later: we do not hold Fc, so no revoke of it invalidates
them when another client writes.

Any later user of the page cache trusts them all the same.  A read
under Fc returns their old data, and a buffered write, under Fc or
under Fx|Fw|Fb without Fc (as an O_APPEND writer gets it for its turn),
updates such a folio in place and writes it back whole, with the old
data over what the other client wrote in between.  Seen with an mmap
reader on one client while two clients took turns appending to the
file: records of the other client came back as zeroes.

Count such fills in a generation (i_nofc_gen), bumped by the read
paths whenever they may cache folios without Fc or Fx, and drop the
page cache of the inode once per generation before trusting it: in a
buffered write, in page_mkwrite and in a read or a fault under Fc.
Dirty folios are not dropped; they hold this client's own writes.
page_mkwrite drops them only while the client holds Fc, Fx or LAZYIO:
without them (the filelock in MIX) every fault counts a new generation,
and dropping the folio it just read would fault it in again for ever.
Such a write was not coherent with the other clients before either.

Tested on a vstart cluster, KASAN and lockdep enabled, two mounts each
appending 3000 records of 64 bytes with O_APPEND while a third thread
on one mount maps the file and touches its last page in a loop
(ceph_filemap_fault() with Fr only), interleaved runs:

  +-------------------------------------+------+----------------------+
  | case                                | runs | records zeroed       |
  +-------------------------------------+------+----------------------+
  | only the readahead refused (no Fc)  | 2    | 22, 7                |
  | this patch                          | 2    | 0                    |
  +-------------------------------------+------+----------------------+

Refusing the readahead of such a fault is not enough, the folio of the
fault itself is still cached.  Those runs did not finish within the
30 min limit; the zeroed records are counted in what they wrote.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c  | 89 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ceph/file.c  |  7 +++++
 fs/ceph/inode.c |  2 ++
 fs/ceph/super.h |  9 ++++++
 4 files changed, 106 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..0ec0c4e48dc6 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -744,6 +744,7 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 	struct ceph_file_info *fi = file ? file->private_data : NULL;
 	int got = 0, want = CEPH_CAP_FILE_CACHE;
 	struct ceph_netfs_request_data *priv;
+	struct ceph_rw_context *rw_ctx;
 	int ret = 0;
 
 	/* [DEPRECATED] Use PG_private_2 to mark folio being written to the cache. */
@@ -780,7 +781,8 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 		 * ceph_read_iter() and ceph_filemap_fault() hold caps and
 		 * register an rw context before entering the page cache.
 		 */
-		if (ceph_find_rw_context(fi)) {
+		rw_ctx = ceph_find_rw_context(fi);
+		if (rw_ctx) {
 			rreq->netfs_priv = priv;
 			return 0;
 		}
@@ -830,6 +832,9 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 		}
 	}
 
+	/* see ceph_drop_nofc_folios() */
+	ceph_note_nofc_folios(ceph_inode(inode));
+
 	priv->caps = got;
 	rreq->netfs_priv = priv;
 	rreq->io_streams[0].sreq_max_len = fsc->mount_options->rsize;
@@ -2724,6 +2729,64 @@ static bool ceph_pages_retained_for_lazyio(struct inode *inode)
 /*
  * vm ops
  */
+/* do we hold caps that keep the page cache coherent with other clients? */
+static bool __ceph_page_cache_coherent(struct ceph_inode_info *ci)
+{
+	lockdep_assert_held(&ci->i_ceph_lock);
+
+	return __ceph_caps_issued(ci, NULL) &
+	       (CEPH_CAP_FILE_CACHE | CEPH_CAP_FILE_EXCL |
+		CEPH_CAP_FILE_LAZYIO);
+}
+
+/*
+ * Folios can enter the page cache while this client holds neither Fc nor
+ * Fx, so other clients may write the file: an mmap fault (and the VM's
+ * readahead around it) with Fr only, or a read_folio() called directly.
+ * No revoke of Fc drops them, as there is no Fc to revoke, so they stay
+ * cached while other clients write.  Any later user of the page cache
+ * would trust them: a read under Fc returns them, and a buffered write
+ * (under Fc, or under Fx|Fw|Fb without Fc, as an O_APPEND turn gets it)
+ * updates such a folio and writes it back whole, over the other
+ * clients' data (records appended past the old EOF come back as zeroes).
+ *
+ * So whoever may have cached folios that way bumps i_nofc_gen, and every
+ * buffered write, read under Fc and page_mkwrite under Fc or Fx drops
+ * them first.  Folios cached while this client holds Fc, Fx or LAZYIO
+ * are current and are not counted.  Dirty folios cannot be dropped (ceph
+ * has no launder_folio()); they hold this client's own writes.
+ */
+void ceph_note_nofc_folios(struct ceph_inode_info *ci)
+{
+	spin_lock(&ci->i_ceph_lock);
+	if (!__ceph_page_cache_coherent(ci))
+		ci->i_nofc_gen++;
+	spin_unlock(&ci->i_ceph_lock);
+}
+
+void ceph_drop_nofc_folios(struct inode *inode)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	u32 gen;
+
+	spin_lock(&ci->i_ceph_lock);
+	gen = ci->i_nofc_gen;
+	if (gen == ci->i_nofc_dropped) {
+		spin_unlock(&ci->i_ceph_lock);
+		return;
+	}
+	spin_unlock(&ci->i_ceph_lock);
+
+	doutc(ceph_inode_to_client(inode), "%llx.%llx gen %u\n",
+	      ceph_vinop(inode), gen);
+	invalidate_inode_pages2(inode->i_mapping);
+
+	spin_lock(&ci->i_ceph_lock);
+	if ((s32)(gen - ci->i_nofc_dropped) > 0)
+		ci->i_nofc_dropped = gen;
+	spin_unlock(&ci->i_ceph_lock);
+}
+
 static vm_fault_t ceph_filemap_fault(struct vm_fault *vmf)
 {
 	struct vm_area_struct *vma = vmf->vma;
@@ -2796,9 +2859,16 @@ static vm_fault_t ceph_filemap_fault(struct vm_fault *vmf)
 	if ((got & (CEPH_CAP_FILE_CACHE | CEPH_CAP_FILE_LAZYIO)) ||
 	    !ceph_has_inline_data(ci)) {
 		CEPH_DEFINE_RW_CONTEXT(rw_ctx, got);
+
+		/* see ceph_drop_nofc_folios() */
+		if (got & CEPH_CAP_FILE_CACHE)
+			ceph_drop_nofc_folios(inode);
+		ceph_note_nofc_folios(ci);
 		ceph_add_rw_context(fi, &rw_ctx);
 		ret = filemap_fault(vmf);
 		ceph_del_rw_context(fi, &rw_ctx);
+		/* again, for a page cache user that looked while it read */
+		ceph_note_nofc_folios(ci);
 		doutc(cl, "%llx.%llx %llu drop cap refs %s ret %x\n",
 		      ceph_vinop(inode), off, ceph_cap_string(got), ret);
 	} else
@@ -2890,6 +2960,7 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 	loff_t size = i_size_read(inode);
 	size_t len;
 	int want, got, err;
+	bool coherent;
 	sigset_t oldset;
 	vm_fault_t ret = VM_FAULT_SIGBUS;
 
@@ -2960,6 +3031,22 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 		goto retry_caps;
 	}
 
+	/*
+	 * The folio may have been faulted in while other clients could
+	 * write; then drop it and let the fault read it again rather than
+	 * dirty it whole.  Only while the page cache is coherent: then
+	 * the fault reads a current folio and counts no new generation.
+	 * Without Fc, Fx or LAZYIO (the filelock in MIX) every fault
+	 * counts one, and dropping its folio here would fault it in
+	 * again for ever.  A mapped write then is not coherent with the
+	 * other clients' writes, as it never was.
+	 */
+	spin_lock(&ci->i_ceph_lock);
+	coherent = __ceph_page_cache_coherent(ci);
+	spin_unlock(&ci->i_ceph_lock);
+	if (coherent)
+		ceph_drop_nofc_folios(inode);
+
 	/* Update time before taking folio lock */
 	file_update_time(vma->vm_file);
 	inode_inc_iversion_raw(inode);
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..94b17adc408b 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -2287,6 +2287,8 @@ static ssize_t ceph_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		      inode, ceph_vinop(inode), iocb->ki_pos, (unsigned)len,
 		      ceph_cap_string(got));
 		ceph_note_read_stride(fi, iocb->ki_pos, len);
+		if (got & CEPH_CAP_FILE_CACHE)
+			ceph_drop_nofc_folios(inode);
 		ceph_add_rw_context(fi, &rw_ctx);
 		ceph_stride_readahead(filp, fi, iocb->ki_pos, len);
 		ret = generic_file_read_iter(iocb, to);
@@ -2423,6 +2425,8 @@ static ssize_t ceph_splice_read(struct file *in, loff_t *ppos,
 	dout("splice_read %p %llx.%llx %llu~%zu got cap refs on %s\n",
 	     inode, ceph_vinop(inode), *ppos, len, ceph_cap_string(got));
 
+	if (got & CEPH_CAP_FILE_CACHE)
+		ceph_drop_nofc_folios(inode);
 	rw_ctx.caps = got;
 	ceph_add_rw_context(fi, &rw_ctx);
 	ret = filemap_splice_read(in, ppos, pipe, len, flags);
@@ -2633,7 +2637,10 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		 * are pending vmtruncate. So write and vmtruncate
 		 * can not run at the same time
 		 */
+		/* see ceph_drop_nofc_folios() */
+		ceph_drop_nofc_folios(inode);
 		written = generic_perform_write(iocb, from);
+		ceph_note_nofc_folios(ci);
 		ceph_end_io_write(inode);
 	}
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 151879b402c4..e26ab19f3083 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -711,6 +711,8 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	atomic_set(&ci->i_shared_gen, 1);
 	ci->i_rdcache_gen = 0;
 	ci->i_rdcache_revoking = 0;
+	ci->i_nofc_gen = 0;
+	ci->i_nofc_dropped = 0;
 
 	INIT_LIST_HEAD(&ci->i_unsafe_dirops);
 	INIT_LIST_HEAD(&ci->i_unsafe_iops);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..0986d5a5ef3e 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -524,6 +524,13 @@ struct ceph_inode_info {
 	atomic_t i_shared_gen;       /* increment each time we get FILE_SHARED */
 	u32 i_rdcache_gen;      /* incremented each time we get FILE_CACHE. */
 	u32 i_rdcache_revoking; /* RDCACHE gen to async invalidate, if any */
+	/*
+	 * i_nofc_gen is bumped each time folios may have entered the page
+	 * cache while this client did not hold Fc; i_nofc_dropped is the
+	 * last such generation whose folios were dropped, see
+	 * ceph_drop_nofc_folios().
+	 */
+	u32 i_nofc_gen, i_nofc_dropped;
 
 	struct list_head i_unsafe_dirops; /* uncommitted mds dir ops */
 	struct list_head i_unsafe_iops;   /* uncommitted mds inode ops */
@@ -1466,6 +1473,8 @@ extern void __ceph_touch_fmode(struct ceph_inode_info *ci,
 extern const struct address_space_operations ceph_aops;
 extern const struct netfs_request_ops ceph_netfs_ops;
 int ceph_mmap_prepare(struct vm_area_desc *desc);
+void ceph_note_nofc_folios(struct ceph_inode_info *ci);
+void ceph_drop_nofc_folios(struct inode *inode);
 extern int ceph_pool_perm_check(struct inode *inode, int need);
 extern void ceph_pool_perm_destroy(struct ceph_mds_client* mdsc);
 int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invalidate);

-- 
2.53.0


