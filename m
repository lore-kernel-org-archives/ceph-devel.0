Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666852;
	b=PfEe0tiUgML16OMPc8GIQW2c8m6DRxXbbMA8bD+2R/34bSUpuiZPYxzqzULRhlaEtiT3
	 hJ9AcS7mhawDCM7MvnpwbOzurtwRcyRmmWQCSmi4EwzxO02G57SS0xr/+YZFwWNgh5jb2
	 AJjo/jir0giCMxGq2KdjeS2u9rgP625VnXqW4U85Gczs2ochzL+6olsHR4nwHNuOu196q
	 9qaM/n8rAj+d5nIQAYDnrZOjUF4vAIdOpnT18g9k1Q7TkLvvMPaNXUDR99eTMGO3IH4DI
	 hwZwCOlHX1FrI5eJ2O/GkbEGvmHNWVeK/y92tH+MeCmhqlCJZqALKtgt/i0/FO1hLag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWR4A/rZBX6k+falV8p7hEg8T6gISu+HCMoCHJqrXcY=;
	b=0XSN+MsLOgvALwuSZPkoQUCNDAgzRKD+DKSGci+a4HsOPdL4E40MWjD6qNr7Egdrkc4P
	 43ihygFcZ1IIp+B4ue2lNjUwUVJj8qwpw+RbCutT6+q9dBE+L1IBvsyJLvS7ECS05xMgk
	 ELpD3TWAbl/PhESFTuH4LlRP9CBOyU7jvNdyrxszW9vU+UK6WZkHIKkCJrSJx+i67catb
	 ZIJVcOIHW0wgKabVhuY++IiBCzowWGxluf/w8CvCHovWmVwwAw9L5zchAvA4/48z1w25e
	 phomXrjaMB8ZoL4GmCGGN7y1lhC96PlxLqIHfmX6x68W+Krhfp3m2XCAl/l9K4IHgYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbpDD4s0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE6E606A69D;
	Sat, 19 Dec 2026 07:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbpDD4s0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797666851;
	b=D6lMrcYhtUTHRCNO6UVYl/MZ0RO0EPySPurrwiQ/8o9CUl23gwAzPEorRVo2LZlrZ3re
	 P9Xr/AnzJ2IDL+7JLSa53BS+MaWVDvPvKjWeY74W7sFuiHjt6on7DgENNa3sR7f1/L/1f
	 0KjK21751WZr9aWmNrKWmznhMEoLhRXlwJvAF189V1hF3dsvHNtgtOslQo28gQbsT7fHw
	 dJalChGI+U3OBSF3xfXIJQ7wMI7hy2pzCzVtmSLX1lw0icrtRJbYIDtP/1Yn2OnrktVn1
	 Dx2p6J5LHL/dutz6qXczfnt9vBPdopVswNrULZU4sHE9AWjGnVNUxqvgnwq4wiFT4Vw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797666851;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWR4A/rZBX6k+falV8p7hEg8T6gISu+HCMoCHJqrXcY=;
	b=DLuG9bQuYRxMmQqRFdQR/X1BmnSbdFo4zpXQKhTpsUo6N1EySf5taz+0GRDipSTCygIq
	 1m50fQgBWwS90zjVYoq+8mK2XBmVsj8TWdLwYtYLHulOsAJQ8TWYgu6bEN6lQgOwc3NC8
	 v6m5sldAaNsv89cubloG/4D2657EcN5sXOpNfh5XFPcKgd1ljYQfSbg49gm5Q4K6glOs/
	 sSPbOoVM/BYZ2WJmQ6gyzQEURboi400dqelW+yQrYv6MrJsfadcjZaI/r9nuy0gi4+nPx
	 3T854A2Fx6zI1XyFzUhErkh/t8AKSDWtOa7u+vEgrZEE8BKz+NEbGJspjdpizO+tgEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D758E1F000E7;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666851;
	bh=NWR4A/rZBX6k+falV8p7hEg8T6gISu+HCMoCHJqrXcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HbpDD4s0Kf63fSuL57FKQlrU/rhFo8pkwOy8BaV7MHlbKVn9H3ggB6q7dY/9jnTD2
	 sozKIJKKK3xuYiDoMq952OcFNm1tfwc9KfJ3KFR5Zv/Ihh8SeOMw3sUrhJ0t2S6tRW
	 6cRjuqd2mCK84J98IwMW1h7ebRKCVCqtUpgg/171m37TUsZxgFxCv7WLC5C3v2V75i
	 IdNKXHXjsE2BN1cXbTTvm9rrS03Xg+4r6IJBGs5Vo8OH3OHnNS2rAQvHkCB17ZYMyD
	 OfKaGDuuJSw0Lw4rSgZkDjXHQ3w6sS7ScoPnZgoURO7FPs8crtJzpjoQt+OgcQdsea
	 SR4/ZIT6tu9JA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6377255760;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 19 Dec 2026 08:53:59 +0100
Subject: [PATCH 4/4] ceph: drop a folio read without Fc before a store
 dirties it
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
Message-Id: <20261219-ceph-writeback-fixes-v1-4-8acecdbadf26@clyso.com>
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
In-Reply-To: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797666847; l=10216;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=NlRdbAMrRnaW25dUcYinuWJcwlk9iFxKQVP9EuN1ZXw=;
 b=pDz4rU1OTs2FB5KJNXuB9zKUFvRwAbheAWH7j6tludStBo8VK8sqEJdLZXDgscGYJj4JRI7wp
 PeO7I78piW+AXJWReKTHfu30dtPmEXOHXpCFICpZNIj1LK32U/F06GW
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A shared mapping is faulted in from the page cache also while the
client holds no Fc, the file being in MIX: ceph_filemap_fault() only
falls back to the inline data path if the file has inline data, and
the read for the fault also reads around it.  Nothing drops such folios
when the client gets Fc and Fb later, so they may still hold what the
file had before other clients wrote to it.  A store through the
mapping, or a write() into such a clean folio, then dirties it as a
whole, and its writeback puts the stale bytes over what the other
clients wrote.

Mark every folio of a read issued without Fc (the rw context of the
fault has no Fc or LAZYIO) with PG_checked.  page_mkwrite() and
write_begin() with Fc drop such a folio, writing it back first if it is
dirty, and read it again; the local cache is invalidated as well, as it
may hold the same data.  Without Fc a folio read again would be marked
again, a folio pinned for DMA has to stay, and a folio that cannot be
dropped (its writeback fails) stays too: those are dirtied as they are,
as before.  The pin is checked with the folio locked and unmapped, so it
cannot be pinned between the check and its removal: a new pin needs a
fault, which waits for the folio lock.  Reads through the mapping or
with read() are not made coherent by this.  With fsc, a folio read
without Fc from the local cache is not marked, as netfs does not ask
ceph to read it, so the stale data this caches can still be written back
over other clients' writes.

Tested on a vstart cluster with two kernel clients (testing on a KASAN
kernel, this patch on KASAN and release kernels): B maps the file and
reads page 0 while C holds it open for write; C writes 16 bytes at
1000 into the page B faulted in (a one page file), or into page 5,
which the fault read around (a 16 page file), and closes; B gets Fb
and changes byte 0 of that page, through the mapping or with pwrite():

                   store through the map   pwrite()
  page faulted in
  testing          C's bytes lost          C's bytes lost
  with this patch  C's bytes kept          C's bytes kept
  page read around
  testing          C's bytes lost          C's bytes lost
  with this patch  C's bytes kept          C's bytes kept

With a test-only delay after write_begin() decided to drop a folio
that was dirtied as it was in MIX, a pin taken in the delay through
its writable PTE keeps the folio, and the bytes stored through the pin
reach the OSD.

fsx (mapped reads and writes on) passes with this patch on the release
kernel: 3 x 20000 operations with another client holding the file open
for write (MIX), and 100000 operations on one client.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c  | 114 +++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ceph/super.h |   3 ++
 2 files changed, 116 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index b1786c9c1a7f..94db45387b22 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -617,9 +617,27 @@ static int ceph_netfs_prepare_read(struct netfs_io_subrequest *subreq)
 	return 0;
 }
 
+/* see ceph_folio_may_be_stale() */
+static void ceph_mark_read_without_fc(struct address_space *mapping,
+				      loff_t start, size_t len)
+{
+	pgoff_t index = start >> PAGE_SHIFT;
+	pgoff_t end = (start + len - 1) >> PAGE_SHIFT;
+	struct folio_batch fbatch;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios(mapping, &index, end, &fbatch)) {
+		for (i = 0; i < folio_batch_count(&fbatch); i++)
+			folio_set_checked(fbatch.folios[i]);
+		folio_batch_release(&fbatch);
+	}
+}
+
 static void ceph_netfs_issue_read(struct netfs_io_subrequest *subreq)
 {
 	struct netfs_io_request *rreq = subreq->rreq;
+	struct ceph_netfs_request_data *priv = rreq->netfs_priv;
 	struct inode *inode = rreq->inode;
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
@@ -637,6 +655,11 @@ static void ceph_netfs_issue_read(struct netfs_io_subrequest *subreq)
 		goto out;
 	}
 
+	/* marked while still locked, before anything can dirty them */
+	if (priv && priv->no_fc && subreq->len)
+		ceph_mark_read_without_fc(inode->i_mapping, subreq->start,
+					  subreq->len);
+
 	if (ceph_has_inline_data(ci) && ceph_netfs_issue_op_inline(subreq))
 		return;
 
@@ -744,6 +767,7 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 	struct ceph_file_info *fi = file ? file->private_data : NULL;
 	int got = 0, want = CEPH_CAP_FILE_CACHE;
 	struct ceph_netfs_request_data *priv;
+	struct ceph_rw_context *ctx;
 	int ret = 0;
 
 	/* [DEPRECATED] Use PG_private_2 to mark folio being written to the cache. */
@@ -780,7 +804,10 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 		 * ceph_read_iter() and ceph_filemap_fault() hold caps and
 		 * register an rw context before entering the page cache.
 		 */
-		if (ceph_find_rw_context(fi)) {
+		ctx = ceph_find_rw_context(fi);
+		if (ctx) {
+			priv->no_fc = !(ctx->caps & (CEPH_CAP_FILE_CACHE |
+						     CEPH_CAP_FILE_LAZYIO));
 			rreq->netfs_priv = priv;
 			return 0;
 		}
@@ -831,6 +858,7 @@ static int ceph_init_request(struct netfs_io_request *rreq, struct file *file)
 	}
 
 	priv->caps = got;
+	priv->no_fc = !(got & (CEPH_CAP_FILE_CACHE | CEPH_CAP_FILE_LAZYIO));
 	rreq->netfs_priv = priv;
 	rreq->io_streams[0].sreq_max_len = fsc->mount_options->rsize;
 
@@ -2472,6 +2500,67 @@ static bool ceph_folio_write_leaves_gap(const struct folio *folio,
 	return start + len < dr->start || start > dr->end;
 }
 
+/*
+ * A folio read in while this client held no Fc (the file in MIX: a fault
+ * and its read-around read through the page cache without it) is marked
+ * checked: it may miss what other clients wrote since, as nothing drops
+ * it when Fc comes back.  A write into it, or a store, dirties the whole
+ * folio, and the stale bytes would go out with it.  With Fc it is
+ * dropped first and read again.  Without Fc it would only be marked
+ * again, and a folio pinned for DMA has to stay: those, and one that
+ * cannot be dropped, are dirtied as they are, as before.
+ */
+static bool ceph_folio_may_be_stale(struct inode *inode, struct folio *folio)
+{
+	return folio_test_checked(folio) && !folio_maybe_dma_pinned(folio) &&
+	       (ceph_caps_issued(ceph_inode(inode)) & CEPH_CAP_FILE_CACHE);
+}
+
+/*
+ * Drop such a folio from the page cache, writing it back first if it is
+ * dirty.  It is checked for a pin with the folio locked and unmapped: a
+ * new pin then needs a fault, which waits for the folio lock, so the
+ * folio cannot be pinned before it is removed.  The caller holds a
+ * reference and does not hold the folio lock.  Returns 0 if the folio is
+ * no longer in the page cache.
+ */
+static int ceph_drop_stale_folio(struct inode *inode, struct folio *folio)
+{
+	struct address_space *mapping = inode->i_mapping;
+	bool written = false;
+	int err;
+
+	for (;;) {
+		folio_lock(folio);
+		if (folio->mapping != mapping) {
+			err = 0;
+			break;
+		}
+		unmap_mapping_pages(mapping, folio->index,
+				    folio_nr_pages(folio), false);
+		if (folio_maybe_dma_pinned(folio)) {
+			err = -EBUSY;
+			break;
+		}
+		if (!folio_test_dirty(folio) && !folio_test_writeback(folio)) {
+			/* the local cache may hold the same stale data */
+			ceph_fscache_invalidate(inode, false);
+			err = generic_error_remove_folio(mapping, folio);
+			break;
+		}
+		folio_unlock(folio);
+		if (written)
+			return -EBUSY;
+		written = true;
+		err = filemap_write_and_wait_range(mapping, folio_pos(folio),
+						   folio_next_pos(folio) - 1);
+		if (err)
+			return err;
+	}
+	folio_unlock(folio);
+	return err;
+}
+
 /*
  * We are only allowed to write into/dirty the page if the page is
  * clean, or already dirty within the same snap context.
@@ -2486,6 +2575,7 @@ static int ceph_write_begin(const struct kiocb *iocb,
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_dirty_range *dr = NULL;
 	bool lazy = ceph_file_is_lazy(file), noread = false;
+	bool drop_tried = false;
 	int r;
 
 	*fsdata = NULL;
@@ -2507,6 +2597,18 @@ static int ceph_write_begin(const struct kiocb *iocb,
 		}
 		noread = r > 0;
 		folio = *foliop;
+		if (!noread && !drop_tried &&
+		    ceph_folio_may_be_stale(inode, folio)) {
+			drop_tried = true;
+			doutc(ceph_inode_to_client(inode),
+			      "%llx.%llx %llu dropping folio read without Fc\n",
+			      ceph_vinop(inode), folio_pos(folio));
+			folio_unlock(folio);
+			ceph_drop_stale_folio(inode, folio);
+			folio_put(folio);
+			*foliop = NULL;
+			continue;
+		}
 		if (!lazy || !ceph_folio_write_leaves_gap(folio, pos, len))
 			break;
 
@@ -2957,6 +3059,15 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 		goto retry_caps;
 	}
 
+	/* see ceph_folio_may_be_stale(); one not dropped is dirtied as is */
+	if (ceph_folio_may_be_stale(inode, folio) &&
+	    !ceph_drop_stale_folio(inode, folio)) {
+		doutc(cl, "%llx.%llx %llu~%zd dropped folio read without Fc\n",
+		      ceph_vinop(inode), off, len);
+		ret = VM_FAULT_NOPAGE;
+		goto out_put;
+	}
+
 	/* Update time before taking folio lock */
 	file_update_time(vma->vm_file);
 	inode_inc_iversion_raw(inode);
@@ -3004,6 +3115,7 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 			__mark_inode_dirty(inode, dirty);
 	}
 
+out_put:
 	doutc(cl, "%llx.%llx %llu~%zd dropping cap refs on %s ret %x\n",
 	      ceph_vinop(inode), off, len, ceph_cap_string(got), ret);
 	ceph_put_cap_refs_async(ci, got);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index a033cb7bd15f..9a09db722685 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -571,6 +571,9 @@ struct ceph_netfs_request_data {
 
 	/* Set it if the request is a random read miss, not readahead */
 	bool file_ra_random;
+
+	/* Set it if read without Fc: see ceph_folio_may_be_stale() */
+	bool no_fc;
 };
 
 static inline struct ceph_inode_info *

-- 
2.53.0


