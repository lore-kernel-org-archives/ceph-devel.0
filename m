Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162372;
	b=GITcWfrEJrr+dJGgn085n1IJkxgpEWt1W5YG+X2+vg/umjqbsF7Z1TcCXT9ceULC/Wqw
	 vbmuZalMI8gT8chkPISFvIQJOqy3QVKjFoQajD4lD5ACgajSJuGhx2CtJBZxeIir0c46r
	 WIBdlnpI4RRnqy2XQ4ktMkolBJGaX+jidz8ZX0/1vi+X29UhvvQ5XKTVhw4pJSDSxX22s
	 nggSZQ7Nvg+eYiCEMDe9czVB9jcixoe70hKYZCMrXN10177g2JEcchrTTVMm352z7QjQZ
	 ZvKtcdAqUn1Fx7MLRddah1IFddX+EL5izZwl823MrCu27QxdhyzhU4QuzPCbDE0ijjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162372;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=6bMYoWXh0DkMNG+NDt/Y/hK3IsJMDussbXnnJp5Fpeg=;
	b=mZ+KSIJ2Zf7XM+53It7UcWspOPPmiomIty3RL4kY+lt5ybi4WojXusegMPmhhQZ2uykP
	 Rx7qv8OstlRKwVETJsbEw8gcTdSOAJ1Bg18HssGSSQlbifwY4zc6CsJIw6+iyTe3+F4kK
	 nDDQa/EvSk87vgwF5sovDGBHcaS8Iblms9PjmkWSS/XUmMkPHdFYCc9MFaUucAVl5KGFM
	 7O0LAVrhTRNhLmqMnpfbd364x/nnsP0hZK3ELK2NmsxaaGk1mRVTFTQW0SiufzQ2Qh8jP
	 PnysX0HAXGfZe8pmjKhFbhrOVqCQfO/lV7kF8qhIJSA5BAR/zAVJHBsCcLy/QxoNLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CA1606A333;
	Fri, 25 Dec 2026 01:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CA1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwSsP1wgTz3CNs;
	Fri, 25 Dec 2026 09:32:41 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2] ceph: refresh stale truncate_seq during writeback after concurrent truncate
Date: Fri, 25 Dec 2026 09:32:40 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 09:32:41 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2DC7B9.001 by FangMail milter!
X-FangMail-Envelope: 1798162361/4jwSsP1wgTz3CNs/6B2DC7B9.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798162361.6B2DC7B9.001
X-FangMail-Outinfo: 1798162361/6B2DC7B9.001/4jwSsP1wgTz3CNs/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DC7B9.001/4jwSsP1wgTz3CNs

ceph_writepages_start() snapshots ci->i_truncate_seq, ci->i_truncate_size,
and i_size once in get_oldest_context() before scanning folios, and reuses
those cached values across the entire writeback loop.

When an application performs a shrinking ftruncate() followed by buffered
append writes (without an intervening fsync()), a background writeback
pass that started before ftruncate() can remain active across the
truncate, pick up newly dirtied folios from the post-truncate append, and
submit them to the OSD carrying the stale pre-truncate truncate_seq:

  1. If the MDS TRIMTRUNC (with the newer truncate_seq) reaches the OSD
     first, PrimaryLogPG::do_osd_ops() sees op.extent.truncate_seq <
     oi.truncate_seq, clamps the write to oi.size, silently drops the
     appended bytes, and returns 0 (success) to the client.
  2. If the write with the stale truncate_seq reaches the OSD before
     TRIMTRUNC, the subsequent TRIMTRUNC sees a higher truncate_seq and
     truncates the newly written data off the object.
  3. If the target object does not exist yet at truncate time, the MDS
     TRIMTRUNC is a no-op. The stale-seq write then populates the object
     while leaving oi.truncate_seq at the old value; subsequent reads
     using the newer seq return zeros, and the first subsequent write
     with the newer seq physically truncates the object back to the
     truncated size, turning the appended range into a permanent hole.

In all cases, writepages_finish() marks those folios clean and uptodate in
the client page cache while leaving an unallocated hole in the RADOS
object.

Fix this by checking for an updated ci->i_truncate_seq inside
ceph_check_folio_before_write() while holding the folio lock for the head
snap context:

  - Use WRITE_ONCE() when updating ci->i_truncate_seq in
    ceph_fill_file_size() and check READ_ONCE(ci->i_truncate_seq) against
    ceph_wbc->truncate_seq on the lockless fast path. Any path writing
    post-truncate data unlocks the folio after ceph_fill_file_size()
    updates i_truncate_seq, so our folio lock pairs with that unlock.
  - On a mismatch, if folios are already locked in the current batch
    (locked_pages > 0), return -EAGAIN so ceph_process_folio_batch()
    unlocks the folio and breaks to flush the pre-truncate batch under the
    previous truncate_seq first.
  - Otherwise (locked_pages == 0), take ci->i_ceph_lock and refresh
    ceph_wbc->truncate_seq, truncate_size, and (when !size_stable) i_size
    before the subsequent EOF check.

Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
Changes in v2 (incorporating review feedback from Peng Yong):
- Use WRITE_ONCE()/READ_ONCE() on ci->i_truncate_seq to avoid taking
  ci->i_ceph_lock on every folio in the hot path.
- Move the check into ceph_check_folio_before_write() and return -EAGAIN
  when locked_pages > 0, reusing the -E2BIG unlock-and-break path in
  ceph_process_folio_batch().
- Drop the i_truncate_pending wait_event() and WB_SYNC_NONE early-exit
  logic, removing the dependency on the has_writeback_done() fix.
- Document the third OSD scenario (object DNE at truncate time) in the
  commit message.

 fs/ceph/addr.c  | 16 +++++++++++++++-
 fs/ceph/inode.c |  2 +-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..4394875ee901 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1526,6 +1526,7 @@ int ceph_check_folio_before_write(struct address_space *mapping,
 				  struct folio *folio)
 {
 	struct inode *inode = mapping->host;
+	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
 	struct ceph_client *cl = fsc->client;
 	struct ceph_snap_context *pgsnapc;
@@ -1550,6 +1551,19 @@ int ceph_check_folio_before_write(struct address_space *mapping,
 		return -ENODATA;
 	}
 
+	if (ceph_wbc->head_snapc &&
+	    unlikely(READ_ONCE(ci->i_truncate_seq) != ceph_wbc->truncate_seq)) {
+		if (ceph_wbc->locked_pages)
+			return -EAGAIN;
+
+		spin_lock(&ci->i_ceph_lock);
+		ceph_wbc->truncate_seq = ci->i_truncate_seq;
+		ceph_wbc->truncate_size = ci->i_truncate_size;
+		if (!ceph_wbc->size_stable)
+			ceph_wbc->i_size = i_size_read(inode);
+		spin_unlock(&ci->i_ceph_lock);
+	}
+
 	if (folio_pos(folio) >= ceph_wbc->i_size) {
 		doutc(cl, "folio at %lu beyond eof %llu\n",
 		      folio->index, ceph_wbc->i_size);
@@ -1757,7 +1771,7 @@ void ceph_process_folio_batch(struct address_space *mapping,
 			folio_put(folio);
 			ceph_wbc->fbatch.folios[i] = NULL;
 			continue;
-		} else if (rc == -E2BIG) {
+		} else if (rc == -E2BIG || rc == -EAGAIN) {
 			folio_unlock(folio);
 			break;
 		}
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..1b8d20d6ba1d 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -908,7 +908,7 @@ int ceph_fill_file_size(struct inode *inode, int issued,
 		if (truncate_seq != ci->i_truncate_seq) {
 			doutc(cl, "truncate_seq %u -> %u\n",
 			      ci->i_truncate_seq, truncate_seq);
-			ci->i_truncate_seq = truncate_seq;
+			WRITE_ONCE(ci->i_truncate_seq, truncate_seq);
 
 			/* the MDS should have revoked these caps */
 			WARN_ON_ONCE(issued & (CEPH_CAP_FILE_RD |
-- 
2.48.1

