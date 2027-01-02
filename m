Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864556;
	b=mvafDVfNA9JztyoFdmkI/bXT148PlyDFG+0TwW5v088XwSM6Slz5J2mXLHOCkxdj3Zjo
	 BBHuFZcuXO5svchCacFLXnDiBxTv6N23/G5NQUbsrnW6THBdEuiWsJfj9oEIT4IDS2Ru5
	 Da/XAjU3Ha5aVFqKFwZsMU/+M43/clkH3ClTc+/P52jnb9Duf68O6xvmeFDDqceXVPpvE
	 P/L1Iv76vHt098YfyJQxfOjxLY242xxIJ2uOwfrV18giXSKZhcY2C4PUPHHAwOMgws7nX
	 a0j+5BJDlrTpYOhBLOFTMUHAH019NJ+CtBRAYN3p0AFZXtJUuionDjEHdERjtl9C3IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1SEf1c01Rt3SghI6C35DWPg55UIm4JC/hO+4W3JIek4=;
	b=OadzB/FiZbcwxT1KK2OI7Ko5wSfPOtoDdFFJGnwvODD8V27RayvFSKZS78I+QTfwkTov
	 nx63duN1sgqLLGlqsYTIQCH4qRPJ1ihahwOPIqUIDUcRU/leWkWYoJMiTnD+fpWbFv4Ry
	 Gd/JJJ4tQ7NoejfIGzRMgysvVZ6y7XAYtYtnkelVa54CmW4xOZsAR5mkZZPRJLvce5DFN
	 S+8Vdcx7+qBz0D/MTLIAhre+ao+6UmyF+zABjJPX11L++neQLpwpLTecinjWjJzBzEWnw
	 PejPQ1ToB7BXGZoHoPMm7phisMwwBigxmcjZ1SnV9EW2oNyGfX3Hz8KSoCYa8mI+p9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kxz+9//w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14631606A696;
	Sat,  2 Jan 2027 04:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxz+9//w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864555;
	b=mjt8tgJe+a7+J8agMDdYYrDcx/1BIuEGbs4v+plFJhgwfSA62VsaHw1K0Ela33gywCF2
	 pXOzYKKnn/nXuD18LM87HBVNwt7kYvdaLPtfk5xX/WMNxSvo31Fgj1JyaucBZN/IH4Tax
	 vx69+8DkIatOwhlUrNW+k/HOtRSN7uOOmpjT4s6BqMIrfNNP7Wd64kHdIfZi4kwVMXoYo
	 gZZyx6a9pogYHEdRNpfdU0KUSIzaIFTQDlYzZ/9f0v6lp1IgzdQdqkK3RP6/cF/Z9uCON
	 h/HUhk1PTLjKFV8Aq6qJshA0DVTZ5QVqS0IsHn2Ztvn60JHcSRxJWakAYAciCilthXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1SEf1c01Rt3SghI6C35DWPg55UIm4JC/hO+4W3JIek4=;
	b=KiKWDoFjLPE2yPtt5i0hDIS68gMpYjOFaqqn2r5ptvknJH50Jdf8VaAGrSatgzzChyrh
	 Vqx8ajTO5p095uxR7BT6WbfyJy+t1SyK07nTuyPvw1rnZ4E0qaUWQY0VQAJ28BFiMMa+B
	 ylUWDtNgdldNSTq3QeVXckSEny11RPaRr8Wcqa7ITyS15rf2PAwHmLeNasJ881hjDbcx0
	 +OQFJ/HEWLmJcNoWjaNTL72NAdFn3LjjJSIz1h9PgR7vlZpcPiUzOks7iHo93Z1VuspGO
	 53u1pSCMd/jiu/RH8fcy1LKpfCpZDV+UPLwkghrnoU/vlcaQexlz6w7n6+EnoKgopoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B050F1F000D0;
	Sat,  2 Jan 2027 04:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864555;
	bh=1SEf1c01Rt3SghI6C35DWPg55UIm4JC/hO+4W3JIek4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kxz+9//wJ7pF5+QnXPFNsarcxqtkTHjvXwCJUPYdHnfXQGS+Y6/LFPPC38Mcj2uFD
	 6/B0GmazWKxuk3ryJJgf01VkirVdc+Z/HhLt4xRF2QveiTa8BD9TR3NfOwCK/Hw/tb
	 TnPMg+WniZtlyENUa2VMS9A27mfdlXYTG5Jsb25k5NDpOBNMWws8mECdUbqM/6cRM0
	 97W3C5/Vpi/I8jQ/hZjLy5uxXsWL7ckfB2aAAdxhsf0unm0YGYIpXurTZm61aNlTl+
	 LKddQR1RTfl9maSgCWlSqBQv1188qiqprfHUz0VsshmSmOfPW5Fn6aUW/hWB/YXjJ3
	 k3o1y11C9heDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A7F55944F;
	Sat,  2 Jan 2027 04:35:54 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 05:35:33 +0100
Subject: [PATCH v2 2/3] ceph: don't dirty the pages of an AIO direct read
 in the messenger worker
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
Message-Id: <20270102-ceph-writeback-fixes-v2-2-1563148144b2@clyso.com>
References: <20270102-ceph-writeback-fixes-v2-0-1563148144b2@clyso.com>
In-Reply-To: <20270102-ceph-writeback-fixes-v2-0-1563148144b2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864551; l=8215;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=t6AkmAR6SvwI/6kLrrxbKCr1H6nSX0Vz9fPTdQ1FZfY=;
 b=XOhbZdEPfgHBXbPc8JGxOBZi1eX6cQhVOHVr3wvtGDp2g8JG/KvwTBcITgfJV3NYReD97M/cq
 dm6xCHM7z2RBz+9F5reQM759iEmFeMylZ06W6JoYKQQeK5h8O4eUwqW
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The completion of an AIO O_DIRECT read runs in the messenger worker of
the OSD connection that got the reply, and dirties the pages read into
with folio_mark_dirty_lock().  When the buffer is a shared mapping of a
file, that takes the lock of a page cache folio, which writeback of
that file holds until the reply of its own OSD request: ceph keeps the
folios of a ->writepages() request locked until writepages_finish().
If that reply comes over the same connection, the worker waits for the
folio lock and never reads the reply that would release it: the
connection, and every request on it, hangs.

Dirty such folios in a work instead, on a workqueue of its own, as it
may wait for writeback: on the inode workqueue many of them could hold
up the inode works of the whole mount, cap revokes included.  The
requests of one AIO request that complete meanwhile are queued on it;
the work is queued only by the one that finds the queue empty, so it is
not pending any more when the last request frees the AIO request.
Buffers in anonymous memory, the usual case, are still dirtied in the
worker.

Tested on a vstart cluster with one OSD (testing on a KASAN kernel,
this patch on KASAN and release kernels): the file mapped is in a data
pool of its own.  Pause the OSDs, submit an AIO
O_DIRECT read of another file into the mapping, make the PGs of that
pool inactive (size and min_size 2), start writeback of the mapped
file, unpause: the read is answered, the write waits at the OSD.

  testing          the messenger worker waited in folio_mark_dirty_lock()
                   for good; an O_DIRECT read of a third file got no
                   reply in 20s; the AIO read was not done 30s after
                   the pool came back
  with this patch  the work waited for the folio lock; the O_DIRECT
                   read returned 4096 bytes; once the pool came back,
                   the AIO read completed

The folio is dirtied after its writeback then.  If the dirty caps have
been flushed by that time, there is no snap context for it any more, and
ceph_dirty_folio() drops it and reports -EIO to the next fsync(), as it
did in this test.  This is not new: without this patch the same happens
if the two OSD requests use different connections, where the messenger
worker waits but does not deadlock.

Fixes: 85784f939598 ("ceph: only dirty ITER_IOVEC pages for direct read")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/file.c  | 84 ++++++++++++++++++++++++++++++++++++++++++++++++++++-----
 fs/ceph/super.c |  7 +++++
 fs/ceph/super.h |  2 ++
 3 files changed, 87 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 09993acee60a..6d2c517186c2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1396,6 +1396,10 @@ struct ceph_aio_request {
 	atomic_t pending_reqs;
 	struct timespec64 mtime;
 	struct ceph_cap_flush *prealloc_cf;
+	/* completed requests whose pages are dirtied in dirty_work */
+	spinlock_t dirty_lock;
+	struct list_head dirty_reqs;
+	struct work_struct dirty_work;
 };
 
 struct ceph_aio_work {
@@ -1451,6 +1455,62 @@ static void ceph_aio_complete(struct inode *inode,
 	kfree(aio_req);
 }
 
+/*
+ * Dirtying a page cache folio takes its lock, which writeback holds
+ * until it has the reply of its OSD request.  That reply may have to be
+ * read by the messenger worker that runs the completion of this read,
+ * so the folios are dirtied in a work then.
+ */
+static bool ceph_aio_dirty_may_block(struct ceph_aio_request *aio_req,
+				     struct ceph_osd_data *osd_data)
+{
+	int i;
+
+	if (!aio_req->should_dirty)
+		return false;
+	for (i = 0; i < osd_data->num_bvecs; i++) {
+		struct folio *folio = bvec_folio(&osd_data->bvec_pos.bvecs[i]);
+
+		if (!folio_test_anon(folio))
+			return true;
+	}
+	return false;
+}
+
+static void ceph_aio_finish_req(struct ceph_osd_request *req)
+{
+	struct ceph_aio_request *aio_req = req->r_priv;
+	struct ceph_osd_data *osd_data = osd_req_op_extent_osd_data(req, 0);
+	struct inode *inode = req->r_inode;
+
+	put_bvecs(osd_data->bvec_pos.bvecs, osd_data->num_bvecs,
+		  aio_req->should_dirty, aio_req->pinned);
+	ceph_osdc_put_request(req);
+	ceph_aio_complete(inode, aio_req);
+}
+
+static void ceph_aio_dirty_work(struct work_struct *work)
+{
+	struct ceph_aio_request *aio_req =
+		container_of(work, struct ceph_aio_request, dirty_work);
+	struct ceph_osd_request *req, *tmp;
+	LIST_HEAD(reqs);
+
+	spin_lock(&aio_req->dirty_lock);
+	list_splice_init(&aio_req->dirty_reqs, &reqs);
+	spin_unlock(&aio_req->dirty_lock);
+
+	/*
+	 * The last request frees aio_req: it is not touched after the
+	 * loop.  The work is queued only by the request that finds the
+	 * list empty, so it is not pending again by then.
+	 */
+	list_for_each_entry_safe(req, tmp, &reqs, r_private_item) {
+		list_del_init(&req->r_private_item);
+		ceph_aio_finish_req(req);
+	}
+}
+
 static void ceph_aio_complete_req(struct ceph_osd_request *req)
 {
 	int rc = req->r_result;
@@ -1533,15 +1593,23 @@ static void ceph_aio_complete_req(struct ceph_osd_request *req)
 		}
 	}
 
-	put_bvecs(osd_data->bvec_pos.bvecs, osd_data->num_bvecs,
-		  aio_req->should_dirty, aio_req->pinned);
-	ceph_osdc_put_request(req);
-
 	if (rc < 0)
 		cmpxchg(&aio_req->error, 0, rc);
 
-	ceph_aio_complete(inode, aio_req);
-	return;
+	if (ceph_aio_dirty_may_block(aio_req, osd_data)) {
+		bool first;
+
+		spin_lock(&aio_req->dirty_lock);
+		first = list_empty(&aio_req->dirty_reqs);
+		list_add_tail(&req->r_private_item, &aio_req->dirty_reqs);
+		spin_unlock(&aio_req->dirty_lock);
+		if (first)
+			queue_work(ceph_inode_to_fs_client(inode)->aio_dirty_wq,
+				   &aio_req->dirty_work);
+		return;
+	}
+
+	ceph_aio_finish_req(req);
 }
 
 static void ceph_aio_retry_work(struct work_struct *work)
@@ -1728,6 +1796,10 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 				aio_req->should_dirty = should_dirty;
 				aio_req->pinned = pinned;
 				INIT_LIST_HEAD(&aio_req->osd_reqs);
+				spin_lock_init(&aio_req->dirty_lock);
+				INIT_LIST_HEAD(&aio_req->dirty_reqs);
+				INIT_WORK(&aio_req->dirty_work,
+					  ceph_aio_dirty_work);
 				if (write) {
 					aio_req->mtime = mtime;
 					swap(aio_req->prealloc_cf, *pcf);
diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 75b24417809f..bed26b32c69d 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -930,6 +930,9 @@ static struct ceph_fs_client *create_fs_client(struct ceph_mount_options *fsopt,
 	fsc->cap_wq = alloc_workqueue("ceph-cap", WQ_PERCPU, 1);
 	if (!fsc->cap_wq)
 		goto fail_inode_wq;
+	fsc->aio_dirty_wq = alloc_workqueue("ceph-aio-dirty", WQ_UNBOUND, 0);
+	if (!fsc->aio_dirty_wq)
+		goto fail_cap_wq;
 
 	hash_init(fsc->async_unlink_conflict);
 	spin_lock_init(&fsc->async_unlink_conflict_lock);
@@ -938,6 +941,8 @@ static struct ceph_fs_client *create_fs_client(struct ceph_mount_options *fsopt,
 
 	return fsc;
 
+fail_cap_wq:
+	destroy_workqueue(fsc->cap_wq);
 fail_inode_wq:
 	destroy_workqueue(fsc->inode_wq);
 fail_client:
@@ -954,6 +959,7 @@ static void flush_fs_workqueues(struct ceph_fs_client *fsc)
 {
 	flush_workqueue(fsc->inode_wq);
 	flush_workqueue(fsc->cap_wq);
+	flush_workqueue(fsc->aio_dirty_wq);
 }
 
 static void destroy_fs_client(struct ceph_fs_client *fsc)
@@ -967,6 +973,7 @@ static void destroy_fs_client(struct ceph_fs_client *fsc)
 	ceph_mdsc_destroy(fsc);
 	destroy_workqueue(fsc->inode_wq);
 	destroy_workqueue(fsc->cap_wq);
+	destroy_workqueue(fsc->aio_dirty_wq);
 
 	destroy_mount_options(fsc->mount_options);
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 0012f4868eb5..a204c5d497f7 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -170,6 +170,8 @@ struct ceph_fs_client {
 	bool write_congested;
 
 	struct workqueue_struct *inode_wq;
+	/* dirties the pages of AIO direct reads: may wait for writeback */
+	struct workqueue_struct *aio_dirty_wq;
 	struct workqueue_struct *cap_wq;
 
 	DECLARE_HASHTABLE(async_unlink_conflict, CEPH_ASYNC_CREATE_CONFLICT_BITS);

-- 
2.53.0


