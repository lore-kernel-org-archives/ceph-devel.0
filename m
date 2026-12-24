Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096842;
	b=bZMxIr5VvT6V9I1epCADduYuWn4jKoHgart+f5tl80gPdEUD7lwY93WWtw29CVUU9HbC
	 PO2r6K4Mvm4zo88gXT9BkZZV8xhSGPmfe6CzKXVLDADJMgpG8yQkvC7UtJ4gLXxPfXCD7
	 K9IhboMJoDWF5Q3ChNsK1Ybg2GIY0Aetc6pCP9POCeJjbhw03ogSN0OeVHaeVROK6fd9r
	 TChebGB8mCHbl6r5NMtJgw0faU/OMojMlAvj/2ZgoM2XZKHc08olXphRVtsNb3d84eTl5
	 n+nhCURhDG3VZlWyJyFJv6EoUxiOOIDHg5uQPINMFy1zianYcHuWVnAbWeUUFAiMSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096842;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=GhPG3aQ/Zr8zG8NtOW5kGVBAqpSO/xv2HqtNxiRKNOA=;
	b=ljX44DPn2GLgK9Aolr1CZ+KtwIGfxgwXcjpMVW9ZNJwKjz9GYq35cq5Y/ZDwdajbvqEg
	 wZAgKaeFqQYLtyixD3Nrt89wPdguFjBNNNiip6lIMQ9wzouWzVbctuDJ5j87f+MNNwfug
	 sX+Bv9lwtt1sUIlyRe+qvqSExqZhAHrjRFnbzaA3cP6SDO9j+CzAQZYATDKpgD21ej8AO
	 myM7q2UsdJAORXDcsI1Wz5gVM56btDacqVbSdan/BkvSDZKNSQ2PIMnNfsBFqWYUil21Y
	 1XmOpKN9C0IH5SojaThNGMMxvc8C1q/VFZ/rSKVVVQCqrjoBip9JkcaIyjlbgJO5r8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573A1606A31F;
	Thu, 24 Dec 2026 07:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jw0dH1B73z49lS;
	Thu, 24 Dec 2026 15:20:35 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] ceph: refresh stale truncate_seq during writeback after concurrent truncate
Date: Thu, 24 Dec 2026 15:20:34 +0800
X-Mailer: git-send-email 2.48.1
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 15:20:35 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2CC7C2.002 by FangMail milter!
X-FangMail-Envelope: 1798096835/4jw0dH1B73z49lS/6B2CC7C2.002/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798096835.6B2CC7C2.002
X-FangMail-Outinfo: 1798096835/6B2CC7C2.002/4jw0dH1B73z49lS/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798096836.6B2CC7C2.002.4jw0dH1B73z49lS@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2CC7C2.002/4jw0dH1B73z49lS

ceph_writepages_start() snapshots ci->i_truncate_seq, ci->i_truncate_size,
and i_size once in get_oldest_context() before scanning folios, and reuses
those cached values across the entire writeback loop.

When an application repeatedly performs a shrinking ftruncate() followed
by buffered append writes (without an intervening fsync()), a background
writeback pass that started before ftruncate() can remain active across
the truncate, pick up newly dirtied folios from the post-truncate append,
and submit them to the OSD carrying the stale pre-truncate truncate_seq:

  1. If the MDS TRIMTRUNC (with the newer truncate_seq) reaches the OSD
     first, PrimaryLogPG::do_osd_ops() sees op.extent.truncate_seq <
     oi.truncate_seq, clamps the write to oi.size, silently drops the
     appended bytes, and returns 0 (success) to the client.
  2. If the write with the stale truncate_seq reaches the OSD before
     TRIMTRUNC, the subsequent TRIMTRUNC sees a higher truncate_seq and
     truncates the newly written data off the object.

In both cases, writepages_finish() marks those folios clean and uptodate
in the client page cache while leaving an unallocated hole in the RADOS
object.

Fix this in ceph_process_folio_batch() by checking ci->i_truncate_seq
under ci->i_ceph_lock after locking each folio for the head snap context:

  - If folios are already locked in the current batch (locked_pages > 0),
    unlock the current folio and break so the already-locked batch is
    submitted under the previous truncate_seq first without mixing pre-
    and post-truncate folios or blocking a pending truncate_pagecache().
  - If no folios are locked and a vmtruncate is still pending
    (ci->i_truncate_pending != 0), drop the folio lock so
    __ceph_do_pending_vmtruncate() can complete; stop early for
    WB_SYNC_NONE (preserving writeback_index) or wait on ci->i_cap_wq
    for WB_SYNC_ALL and retry the folio.
  - Once ci->i_truncate_pending == 0 with locked_pages == 0,
    truncate_pagecache() for the new truncate_seq has finished, so safely
    refresh ceph_wbc->truncate_seq, truncate_size, and i_size.

Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
Note: The WB_SYNC_NONE early-exit via ceph_wbc->done = true relies on the
companion fix "ceph: fix inverted condition in has_writeback_done()".

 fs/ceph/addr.c | 66 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 4f9cc784a88d..1d7d488b52e9 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1712,6 +1712,16 @@ static inline int move_dirty_folio_in_page_array(struct address_space *mapping,
 	return 0;
 }
 
+static bool ceph_has_pending_truncate(struct ceph_inode_info *ci)
+{
+	bool pending;
+
+	spin_lock(&ci->i_ceph_lock);
+	pending = ci->i_truncate_pending != 0;
+	spin_unlock(&ci->i_ceph_lock);
+	return pending;
+}
+
 static
 void ceph_process_folio_batch(struct address_space *mapping,
 			      struct writeback_control *wbc,
@@ -1731,6 +1741,7 @@ void ceph_process_folio_batch(struct address_space *mapping,
 		if (!folio)
 			continue;
 
+retry_folio:
 		doutc(cl, "? %p idx %lu, folio_test_writeback %#x, "
 			"folio_test_dirty %#x, folio_test_locked %#x\n",
 			folio, folio->index, folio_test_writeback(folio),
@@ -1750,6 +1761,61 @@ void ceph_process_folio_batch(struct address_space *mapping,
 		else if (!folio_trylock(folio))
 			break;
 
+		if (ceph_wbc->head_snapc) {
+			struct ceph_inode_info *ci = ceph_inode(inode);
+			bool seq_changed = false;
+			bool pending_trunc = false;
+
+			spin_lock(&ci->i_ceph_lock);
+			if (ceph_wbc->truncate_seq != ci->i_truncate_seq) {
+				seq_changed = true;
+				pending_trunc = ci->i_truncate_pending != 0;
+				if (!pending_trunc &&
+				    ceph_wbc->locked_pages == 0) {
+					ceph_wbc->truncate_seq =
+						ci->i_truncate_seq;
+					ceph_wbc->truncate_size =
+						ci->i_truncate_size;
+					if (!ceph_wbc->size_stable)
+						ceph_wbc->i_size =
+							i_size_read(inode);
+				}
+			}
+			spin_unlock(&ci->i_ceph_lock);
+
+			if (seq_changed) {
+				if (ceph_wbc->locked_pages > 0) {
+					/*
+					 * Flush already-locked folios under the
+					 * previous truncate_seq first.
+					 */
+					folio_unlock(folio);
+					break;
+				}
+				if (pending_trunc) {
+					/*
+					 * Let __ceph_do_pending_vmtruncate()
+					 * finish truncate_pagecache() before
+					 * adopting the new truncate_seq.
+					 */
+					folio_unlock(folio);
+					if (wbc->sync_mode == WB_SYNC_NONE) {
+						ceph_wbc->index = folio->index;
+						ceph_wbc->done = true;
+						break;
+					}
+					wait_event(ci->i_cap_wq,
+						   !ceph_has_pending_truncate(ci) ||
+						   is_forced_umount(mapping));
+					if (is_forced_umount(mapping)) {
+						ceph_wbc->done = true;
+						break;
+					}
+					goto retry_folio;
+				}
+			}
+		}
+
 		rc = ceph_check_folio_before_write(mapping, wbc,
 						   ceph_wbc, folio);
 		if (rc == -ENODATA) {
-- 
2.48.1

