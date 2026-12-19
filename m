Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666851;
	b=FjHKbhXWtu7ynYvc/tshYO0G8rcgg6fhn4Zjbl1OkVMN1NejZOV0RlHKy/FY8NRQedhB
	 pSYCitMnj08DEtjL6KeemBjicAJCy8EVAyBXcqUd7Im/HxwBhulS5/gW4qWH9bFf9/u8F
	 R2+drOrkdw8zEqJkfjzj60vMtPi0phENcPPoxAAWI3dAT1tF8aZhKhPbqvCeH6//I9m9i
	 EP1+Q5+Z+xPqzMt+dShhxUwCkxZyr8+lscI2OkC+qqXlLrdrooZVOpzrig3TD+5k0YSvb
	 ThPAlOTKUSVkmJ6p76iK+tr5qnBN5Krh7oKKUt3tUzXF2qRl9zDntnhBVlZCrHbvNHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666851;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3HQAo8TcR0GlgIk/eTmhnFcGesthaIdfbrzypMNMNeY=;
	b=ZBgVZI3uXwcQnKNXjOgSnf4wdj028NKbgwsh6F4R1xUFAzHHGLcrm+HAnUM8/ESYSkJ1
	 vLrvaEaFOdlDmPkObkcmwSAhFhndlUDmdQLeGXmbNOJj+7IEh5Ud0xF9WeA/biPr7ofsc
	 2nwR7V6GCH5S2+Y77TKwYd64QWCFgx81kbg1SkX78EjdYJeU7pyrt+AhUAgyd2Ug0pHN0
	 6AWWRFzZ2Mih5UA4XBKMFkfe6MVLDy71K4HHSt5LA5L0guanp4hWGHvDQEprlSd/QnoSz
	 Johys75an8w1nzQwjoOSyl5llcTgxeUpxAHArFngogflZ7G/RvjI4SaY4qqY1pHe1pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gp5IYArx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA76606A687;
	Sat, 19 Dec 2026 07:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gp5IYArx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797666851;
	b=OM27WrvJk9ASVCQ/IcLf8rEA2R2UJltg3Rkm1/sbAnnn7jhAdOO+3NzZaxL95lDPXTPK
	 RdDZrqjdDthGgvI107AqLCB4KfjACiuqYTBRXKkza7yjeChnrj/T95sL5Uk+rs9sQ+bOL
	 MKA36aNdqPURW4ZY4fFuVg/5wqFKx04RddwxeNPeBndgoDLA97jQwv5QF2nGbfj5aP77R
	 wwI1KtAGnRb14vxfIhQzzwlI94p6SOUdUr79nXUNFUaWg1V5ZaH2fjc1e+TKm4KyfS12D
	 sIAE4sNde1J7PbPyOEQi3Uiu8lA5rB4DqxYoPHjXLk4CShkwZ7Nry6un1+rcnw98uvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797666851;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3HQAo8TcR0GlgIk/eTmhnFcGesthaIdfbrzypMNMNeY=;
	b=c0ihg0HlKgbMSPSw1U+ErKXpbc2YuUYQRVWoe4i+KsANaXd0TxJruzP4va46X/ocr8kd
	 alCYPjuSLu7WUwqMvSuKzrRMNnW1+nRfNlGzuSWf+oUh162prjYlMp7PQl6Atleb8k1Xm
	 T5ynTIVec4J2+iYFtdq0OJ3Jz/DiVLxsLfDvdNbZgYXKGKbyL/pP/PmN3vwa6bw+ZDSkJ
	 n+cTSc7EXzP5IdyVcFt91f7ppegY4mSTRC4ogOcKzIjd/SwkLnVEjBWVuPQZP0RI9ZSUu
	 wj35w7Z7kEePwCIctFfcdIlUdFhzpVK5XzJWUqeU04zqDbRhrRKyy9a2hVlIUGE9dfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68B7A1F000D9;
	Sat, 19 Dec 2026 07:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666851;
	bh=3HQAo8TcR0GlgIk/eTmhnFcGesthaIdfbrzypMNMNeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gp5IYArxWQzW5L3dt/zBsVNw0j6YmVbtoaPwBefR8VeTUf+mfaN6SwDHblCxz45wZ
	 SaSkMN0+t3nfFdXOhFoFrXnplsCgO0o/qTMI42IcJbtctpQ3zgaJcZJuQW4RsLrP1y
	 cFycxZz7CTw+UXPqG8VZdaI7RK/x5xS0maoSjHrulg5K1x6dHFdxHvedJrUe+QwzBv
	 VRVmou/jee9wbvP8Zv5WVfPdnUUvDMqStcWoeKz36RJYEkZdM1Rv14F98wMAZqtZ6+
	 ZMv59Bo6S8Dr2ozgi2tAx3DM+CWDgzMkOwL4QKK5Pp1xU4P4SzzO7cz02GhzfuNt0L
	 Sa2G/j8PAQl5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4D5155758;
	Sat, 19 Dec 2026 07:54:09 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 19 Dec 2026 08:53:57 +0100
Subject: [PATCH 2/4] ceph: don't pass a NULL wbc to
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
Message-Id: <20261219-ceph-writeback-fixes-v1-2-8acecdbadf26@clyso.com>
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
In-Reply-To: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797666847; l=5415;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=JaVSuWPwATvSt2mO+5cvPcXECS61dn6yB4dziLmgeVM=;
 b=zW5GIBEuy9BUP14J604H78gJ8Dqlgj8dXgCRji6NzbhDsKCpXnpky9o+Bz3ki2A9/blGKtjUb
 rOxQdlz3979CusCYzNa2bEXEKrda5Vxe5wZM2zqpjwMG/9dVN9lSkon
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
index 66aeb41d0a73..b1786c9c1a7f 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1054,8 +1054,7 @@ static u64 get_writepages_data_length(struct inode *inode,
  * If we get a write error, mark the mapping for error, but still adjust the
  * dirty page accounting (i.e., folio is no longer dirty).
  */
-static int write_folio_nounlock(struct folio *folio,
-		struct writeback_control *wbc)
+static int write_folio_nounlock(struct folio *folio)
 {
 	struct page *page;
 	struct inode *inode = folio->mapping->host;
@@ -1074,6 +1073,8 @@ static int write_folio_nounlock(struct folio *folio,
 	bool caching = ceph_is_cache_enabled(inode);
 	struct page *bounce_page = NULL;
 	u32 alloc_hint_flags = READ_ONCE(fsc->mount_options->alloc_hint_flags);
+	/* the caller has no wbc, which a redirty needs */
+	struct writeback_control wbc = {};
 
 	doutc(cl, "%llx.%llx folio %p idx %lu\n", ceph_vinop(inode), folio,
 	      folio->index);
@@ -1095,7 +1096,7 @@ static int write_folio_nounlock(struct folio *folio,
 		/* we should only noop if called by kswapd */
 		WARN_ON(!(current->flags & PF_MEMALLOC));
 		ceph_put_snap_context(oldest);
-		folio_redirty_for_writepage(wbc, folio);
+		folio_redirty_for_writepage(&wbc, folio);
 		return 0;
 	}
 	ceph_put_snap_context(oldest);
@@ -1142,7 +1143,7 @@ static int write_folio_nounlock(struct folio *folio,
 				    ceph_wbc.truncate_seq,
 				    ceph_wbc.truncate_size, true);
 	if (IS_ERR(req)) {
-		folio_redirty_for_writepage(wbc, folio);
+		folio_redirty_for_writepage(&wbc, folio);
 		if (atomic_long_dec_return(&fsc->writeback_count) <
 				CONGESTION_OFF_THRESH(fsc->mount_options->congestion_kb))
 			fsc->write_congested = false;
@@ -1165,7 +1166,7 @@ static int write_folio_nounlock(struct folio *folio,
 						    CEPH_FSCRYPT_BLOCK_SIZE, 0,
 						    GFP_NOFS);
 		if (IS_ERR(bounce_page)) {
-			folio_redirty_for_writepage(wbc, folio);
+			folio_redirty_for_writepage(&wbc, folio);
 			folio_end_writeback(folio);
 			ceph_osdc_put_request(req);
 			if (atomic_long_dec_return(&fsc->writeback_count) <
@@ -1200,14 +1201,11 @@ static int write_folio_nounlock(struct folio *folio,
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
@@ -1219,7 +1217,6 @@ static int write_folio_nounlock(struct folio *folio,
 		doutc(cl, "%llx.%llx setting mapping error %d %p\n",
 		      ceph_vinop(inode), err, folio);
 		mapping_set_error(&inode->i_data, err);
-		wbc->pages_skipped++;
 	} else {
 		doutc(cl, "%llx.%llx cleaned page %p\n",
 		      ceph_vinop(inode), folio);
@@ -2321,7 +2318,7 @@ ceph_find_incompatible(struct folio *folio)
 		doutc(cl, " %llx.%llx folio %p snapc %p not current, but oldest\n",
 		      ceph_vinop(inode), folio, snapc);
 		if (folio_clear_dirty_for_io(folio)) {
-			int r = write_folio_nounlock(folio, NULL);
+			int r = write_folio_nounlock(folio);
 			if (r < 0)
 				return ERR_PTR(r);
 		}
@@ -2987,7 +2984,7 @@ static vm_fault_t ceph_page_mkwrite(struct vm_fault *vmf)
 		folio_unlock(folio);
 
 		if (IS_ERR(snapc)) {
-			ret = VM_FAULT_SIGBUS;
+			ret = vmf_error(PTR_ERR(snapc));
 			break;
 		}
 

-- 
2.53.0


