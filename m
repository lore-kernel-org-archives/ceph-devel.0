Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864555;
	b=HS3JbzuoMg+vACpdjDt/IqZGGRrpZ0YqmCXBQDMzvlrEh+GYB3LQOWdTxwSx+0M9e/+q
	 aLyQgWo7EGDnMyiMdcr7Wi0mCqlW6w8akQQ87GaCdjkWcEQxxr9h8n1QoUsfoYJlhNHjY
	 v50MlLRR4eqfEbn32U5SoZ5HKgxbSIiQB44NYMyNt8O1YJdPlbVyqu4CnNRulV2kLOrhf
	 7DgP6fSWS4BSCypyctoGuIVdHpXcVnJBVfBYG1iuFLvmLB5nBW+3mBnaEzG5wbo2vZVe/
	 OlXgaEbbAT/xq8mLIZaN7G6UpqdiY76UAQxQFAVbGN74eBZDPkYHYVjVuyicPJ8BUDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864555;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p/gqr1QQH9oNft1bJxUNk2XgzCwlRaqrvtuPbohT3WM=;
	b=jLdTCVT7qi4iH/VCZD7na0DtxeqRSAr9ijs22kYxtYhU5wQa6LdFoS9VybZcGswDpzkS
	 HdET3jXfStF9/rbt6XpOsudMfrHBZqho9bWss5BbS094sSJdbScpc1u1OBoeQbkxX8zPd
	 RBn9su294VPPhvYhRE0QZzuOjNSG9mhWHeXfUa9CL86EuwgF+RFAAS2rk6IenBU5KW8tb
	 7bu/eA4jS5fvLRhCRgPkbPjSGa2BkhiljAOwqPKySiMtrrScsZG0HU8IBZec2JWjZzaMA
	 2A7vfAWBZxFSToRuBpo/X47v/sEvtTy2fQbyPjM/ZUFcfF3TbkxZghGCwnKf7xycp4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASSQtpwa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438E5606A685;
	Sat,  2 Jan 2027 04:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASSQtpwa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864555;
	b=Mtu7f3rXTSs/oxohYj4SVlKvjita0CY6UOJA19G9eN5CywKT/tetN/Mowb9pjFTW0A9/
	 P73BSEubIzvwGufYHfHgjv+YFNbj2cBWL6OxLpaWbKS6WBuzhuyscW3MH9LdTzcnL0Zuk
	 cKi5eDUwU/9AEqig+sWaEjEr9p/xSHM+BYSvcZXalMW9+TPZ1oB4A8jZGxbJJ1VvRwwx+
	 VloRKLZvOTtm5d/qOrR3Dh+8oFzJ1+TnBM2bAYdznXSaQhQouHr++a1ax3yHG92MxyETV
	 uFf4UFrsYRp3QdkoT7hLV4Lq27v5wx8QsktIUPUY5q4UtVsaYoYZ6bJoZIdCrKj/rGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p/gqr1QQH9oNft1bJxUNk2XgzCwlRaqrvtuPbohT3WM=;
	b=f6VVIrDQFIHbvfajlXDwAc6iBJOQuMV6i3FeHX/xUyWWwFX287TsQ0uoPPGaHrsakR3N
	 gpLLp0QCpwGD/XvIFOsB3ToWG4xoBohA3zMZ1xDU/8W0IOvdG9Awya1jqH5mG1mKs+3uQ
	 3Ge33Loch2heNk9cbm86bYRgbqGCOsdn6HHIj65wNhMx0RHsW3G/np/bEhiTMGDNV18XF
	 bgGJIth+IQc0PVfa485eboSEMlDZhlvn46NezDPgJia9JU7qlGimhwQ+OyMVhKGjuFC10
	 bAWmEtE/feJqxW/XG5xz8miiP276l9XcSVuplR1BK4vTLU9Q50aUtEN0hCZrovNdHQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CAB01F000CA;
	Sat,  2 Jan 2027 04:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864554;
	bh=p/gqr1QQH9oNft1bJxUNk2XgzCwlRaqrvtuPbohT3WM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ASSQtpwaLgE7flir71QREnVck9kIWxaPVVL15X2oa03yhw7f51NBdWtqBMfVHS08D
	 Zl1DhFo49JzTCSsEnIAVToXibBT7wTGQUxlPoKPEcJFUhcKZ47Mqb+h112+1w4Xgvt
	 su5TwsWaNKzr7LIc+nsMlyYtUGvekK7kWpbBusD/lrGPfa0YboMGfesa5oTkslnD2J
	 EIYiDp6lma6AEMFXtmG8ouQPi/ygRFfqO7hd4ksvtlAycxksQeV/P28sFa4dmesVyu
	 IpibExCyCS9Bn9wwC+n39CmFIGnLrRxiODDoKEztLii+nIlRVTtxLgnjHXis8Z6yCu
	 YtlC50U1C7dyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA7085944C;
	Sat,  2 Jan 2027 04:35:53 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 05:35:32 +0100
Subject: [PATCH v2 1/3] ceph: don't pass a NULL wbc to
 folio_redirty_for_writepage()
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
Message-Id: <20270102-ceph-writeback-fixes-v2-1-1563148144b2@clyso.com>
References: <20270102-ceph-writeback-fixes-v2-0-1563148144b2@clyso.com>
In-Reply-To: <20270102-ceph-writeback-fixes-v2-0-1563148144b2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864551; l=5415;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=sNep0Wd0n4jpw9lIU5BUG6Aw5Sp+QeabpEMYYYzUiCs=;
 b=dk7CA4zOPu5QATBkMZHutglkz4dlZxzLWflzpJ4C1wJANVINcMvOTfMUqxwsPIxx6en6IEiEU
 l7H+6l2UM5WCVR6WwSwKxhwpPez00pvQYjY+bUDF/Nr6AQaHnwYOkgc
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_find_incompatible() writes a folio dirty in an older snap context
with write_folio_nounlock(folio, NULL).  If allocating the OSD request
fails, or encrypting the folio into a bounce page does, the folio is
redirtied with folio_redirty_for_writepage(wbc, folio), which adds to
wbc->pages_skipped: a NULL pointer dereference in write_begin or
page_mkwrite, with the folio locked.  Only the error path after the
request had been sent used a local writeback_control instead, and that
one was not initialised.

ceph_find_incompatible() is the only caller left, so drop the wbc
argument and use a zeroed local writeback_control for the whole
function.  The error then reaches page_mkwrite(), which fails
an -ENOMEM with VM_FAULT_OOM now, not SIGBUS, so that the fault is
retried after the OOM handling, as with vmf_error() elsewhere.

Tested on a vstart cluster (testing on a KASAN kernel, this patch on
KASAN and release kernels), with a test-only hook that fails the
request allocation once and one that keeps the new cap snap from
queuing the writeback of its dirty folio: dirty a folio, take a
snapshot, pwrite() into the same folio:

  testing          KASAN null-ptr-deref in folio_redirty_for_writepage(),
                   the writer killed with SIGSEGV
  with this patch  pwrite() fails with -ENOMEM, the retry succeeds, the
                   snapshot and the head hold what was written into each

Fixes: 3459bd0c55ed ("ceph: redirty the page for writepage on failure")
Fixes: d55207717ded ("ceph: add encryption support to writepage and writepages")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 7ded6c7d5bc8..58f1320f1efa 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1081,8 +1081,7 @@ static u64 get_writepages_data_length(struct inode *inode,
  * If we get a write error, mark the mapping for error, but still adjust the
  * dirty page accounting (i.e., folio is no longer dirty).
  */
-static int write_folio_nounlock(struct folio *folio,
-		struct writeback_control *wbc)
+static int write_folio_nounlock(struct folio *folio)
 {
 	struct page *page;
 	struct inode *inode = folio->mapping->host;
@@ -1101,6 +1100,8 @@ static int write_folio_nounlock(struct folio *folio,
 	bool caching = ceph_is_cache_enabled(inode);
 	struct page *bounce_page = NULL;
 	u32 alloc_hint_flags = READ_ONCE(fsc->mount_options->alloc_hint_flags);
+	/* the caller has no wbc, which a redirty needs */
+	struct writeback_control wbc = {};
 
 	doutc(cl, "%llx.%llx folio %p idx %lu\n", ceph_vinop(inode), folio,
 	      folio->index);
@@ -1122,7 +1123,7 @@ static int write_folio_nounlock(struct folio *folio,
 		/* we should only noop if called by kswapd */
 		WARN_ON(!(current->flags & PF_MEMALLOC));
 		ceph_put_snap_context(oldest);
-		folio_redirty_for_writepage(wbc, folio);
+		folio_redirty_for_writepage(&wbc, folio);
 		return 0;
 	}
 	ceph_put_snap_context(oldest);
@@ -1169,7 +1170,7 @@ static int write_folio_nounlock(struct folio *folio,
 				    ceph_wbc.truncate_seq,
 				    ceph_wbc.truncate_size, true);
 	if (IS_ERR(req)) {
-		folio_redirty_for_writepage(wbc, folio);
+		folio_redirty_for_writepage(&wbc, folio);
 		if (atomic_long_dec_return(&fsc->writeback_count) <
 				CONGESTION_OFF_THRESH(fsc->mount_options->congestion_kb))
 			fsc->write_congested = false;
@@ -1192,7 +1193,7 @@ static int write_folio_nounlock(struct folio *folio,
 						    CEPH_FSCRYPT_BLOCK_SIZE, 0,
 						    GFP_NOFS);
 		if (IS_ERR(bounce_page)) {
-			folio_redirty_for_writepage(wbc, folio);
+			folio_redirty_for_writepage(&wbc, folio);
 			folio_end_writeback(folio);
 			ceph_osdc_put_request(req);
 			if (atomic_long_dec_return(&fsc->writeback_count) <
@@ -1227,14 +1228,11 @@ static int write_folio_nounlock(struct folio *folio,
 		err = len;
 
 	if (err < 0) {
-		struct writeback_control tmp_wbc;
-		if (!wbc)
-			wbc = &tmp_wbc;
 		if (err == -ERESTARTSYS) {
 			/* killed by SIGKILL */
 			doutc(cl, "%llx.%llx interrupted page %p\n",
 			      ceph_vinop(inode), folio);
-			folio_redirty_for_writepage(wbc, folio);
+			folio_redirty_for_writepage(&wbc, folio);
 			folio_end_writeback(folio);
 			if (atomic_long_dec_return(&fsc->writeback_count) <
 					CONGESTION_OFF_THRESH(fsc->mount_options->congestion_kb))
@@ -1246,7 +1244,6 @@ static int write_folio_nounlock(struct folio *folio,
 		doutc(cl, "%llx.%llx setting mapping error %d %p\n",
 		      ceph_vinop(inode), err, folio);
 		mapping_set_error(&inode->i_data, err);
-		wbc->pages_skipped++;
 	} else {
 		doutc(cl, "%llx.%llx cleaned page %p\n",
 		      ceph_vinop(inode), folio);
@@ -2348,7 +2345,7 @@ ceph_find_incompatible(struct folio *folio)
 		doutc(cl, " %llx.%llx folio %p snapc %p not current, but oldest\n",
 		      ceph_vinop(inode), folio, snapc);
 		if (folio_clear_dirty_for_io(folio)) {
-			int r = write_folio_nounlock(folio, NULL);
+			int r = write_folio_nounlock(folio);
 			if (r < 0)
 				return ERR_PTR(r);
 		}
@@ -3014,7 +3011,7 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 		folio_unlock(folio);
 
 		if (IS_ERR(snapc)) {
-			ret = VM_FAULT_SIGBUS;
+			ret = vmf_error(PTR_ERR(snapc));
 			break;
 		}
 

-- 
2.53.0


