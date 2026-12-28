Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425655;
	b=ebOXrmM/nJl802N7EJANJ4lVcSmfSj0t2GdzwWjmr8s8AgqLj9DMIVpordQUCSadjryy
	 bbZAT3+b6zSC/3MtFQtm6Vz0aLjrFduejyJh7eQQkiOsDYamcZBKMocaztYeV2bT3B4/O
	 zfntGfnRET8mUAXhdw5mk5Yfrgt6a2lSga/SBhuybWrhip4/9yWkL7xygMnZPXm9+hBgP
	 Fo7qE9PVO4RL/5NvJj6Igz4CwQbmc3UKumfB8e5GC9rPHSCzanLwXWEDG0VJ9e1TbKEYd
	 rOoV0Vcd343lfena+BSIitBix6sqpzW/iDx+nsObZLnJ6DcAehph3Zh4RRrJwQMOtNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425655;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=0sG+RvS/DL0Q8APrMEQPQHwmTB8ZwnBVlNyfCMj4aQo=;
	b=Prqs7uehfp5MOVN5jL8wiiJfOkL91YxTf5Asi9Vxf0qkiUqNLtioPKoLv9c14kEufqJA
	 Mki+xI+avxelsNS2ZkEd6mD5EWgQdyrgAKBze0f8KPzeXjlvXW3+XElOy0jUiqYRH6xeI
	 VQnfV4JXk/ykOFNRi0FjMtpMYVhj9IEvPji2noCB/vUmzSJJ5C5r525JnyF9GIVjiaBM6
	 wBM2ItV/mHdv6qfgQNj0LtIVrdX9AJuVrKOtXYOklnfhRwBAcKxU9uoOHXPH0Zi8K9tt5
	 vlgTPHG6PXNhOywGX1kKkTLRrT65RSLWZwmQ/xi1XZE4yET34qKuWdg0sc3rleRHcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E03F606A686;
	Mon, 28 Dec 2026 02:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E03F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyLDc0G3Bz22rr;
	Mon, 28 Dec 2026 10:40:48 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v3] ceph: re-pick stale writeback context after concurrent truncate or snapshot
Date: Mon, 28 Dec 2026 10:40:47 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
References: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 10:40:48 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31CC2F.011 by FangMail milter!
X-FangMail-Envelope: 1798425648/4jyLDc0G3Bz22rr/6B31CC2F.011/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798425648.6B31CC2F.011
X-FangMail-Outinfo: 1798425648/6B31CC2F.011/4jyLDc0G3Bz22rr/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798425651.6B31CC2F.011.4jyLDc0G3Bz22rr@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31CC2F.011/4jyLDc0G3Bz22rr

ceph_writepages_start() snapshots the writeback context (snapc,
truncate_seq, truncate_size, and i_size) once in get_oldest_context()
before scanning folios, and reuses those cached values across the entire
writeback pass.

This causes silent data loss in two concurrent scenarios:

1. Concurrent shrinking ftruncate() followed by buffered append writes
   (without an intervening fsync()): an active writeback pass started
   before ftruncate() can scan newly dirtied post-truncate folios and
   submit them to the OSD carrying the stale pre-truncate truncate_seq.
   Depending on ordering against MDS TRIMTRUNC, PrimaryLogPG either
   clamps the write to the truncated object size and returns 0, truncates
   the newly appended bytes off the object, or leaves oi.truncate_seq
   behind so subsequent writes physically truncate the appended range
   into a permanent hole while the client marks those folios clean.

2. Concurrent snapshot creation followed by a shrinking truncate during
   an active head writeback pass: once cap_snap takes over the pass's
   snapc, the pass still has head_snapc=true (size_stable=false), so the
   EOF checks read the shrunk i_size and drop dirty folios belonging to
   the snapshot beyond the new EOF, losing the tail of the snapshot.

Simply refreshing truncate_seq in place from ci->i_truncate_seq is not
safe either: if a snapshot took over i_head_snapc, applying a newer
truncate_seq under the old snapc truncates the object on the OSD without
cloning it first; and if another client shrank and re-extended the file
while local vmtruncate is still pending (i_truncate_pending), pre-truncate
dirty folios would be stamped with the new truncate_seq and resurrected.

Fix this by tracking the last truncate epoch actually applied to the
page cache and re-picking the writeback context via get_oldest_context()
when the head context becomes stale:

- Track i_truncate_done_seq and i_truncate_done_size in ceph_inode_info,
  synced in ceph_fill_file_size() when !i_truncate_pending and advanced
  in __ceph_do_pending_vmtruncate() once truncate_pagecache() completes
  with the truncate seq and size unchanged. Have get_oldest_context()
  use i_truncate_done_{seq,size} for head_snapc so pending truncates
  (including stacked truncates and writeback started from
  ceph_inode_work()) keep using the last completed truncate epoch.
- In ceph_check_folio_before_write(), before the EOF checks, check
  locklessly whether i_truncate_done_seq or i_head_snapc changed for a
  head_snapc pass and re-verify under ci->i_ceph_lock. When stale,
  return -EAGAIN so any already-locked folios flush under the old
  context first; when locked_pages == 0, save folio->index, mark
  ceph_wbc->stale, and retry from get_oldest_context() in
  ceph_writepages_start().
- On a stale retry in ceph_define_writeback_range(), preserve
  should_loop for cyclic writeback continuing on the same head_snapc
  (avoiding redundant tag_pages_for_writeback() re-tagging), and reset
  the range to cover the whole cap_snap when transitioning from
  head_snapc to a cap_snap.

Fixes: fc2744aa12da ("ceph: fix race between page writeback and truncate")
Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/80704
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Suggested-by: Peng Yong <ppyy@pubyun.com>
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
Changes in v3:
- Replace in-place truncate_seq refresh with re-picking the writeback
  context via get_oldest_context() on stale head_snapc or truncate epoch
  (fixing snapshot corruption and pre-existing snapshot tail loss found
  by Xiubo Li).
- Track i_truncate_done_seq / i_truncate_done_size so pending truncates
  (remote shrink+extend, stacked truncates, and ceph_inode_work()
  writeback) keep using the last completed truncate epoch (suggested by
  Xiubo Li and Peng Yong).
- Preserve should_loop on cyclic stale retry, skip redundant
  tag_pages_for_writeback() when continuing the same head_snapc, and
  reset the writeback range to cover the whole cap_snap on snapshot
  takeover (suggested by Peng Yong).
- Add Fixes tag, Cc: stable@vger.kernel.org, and document the snapshot
  tail-loss fix in the commit message.
- Tested on a live Ceph cluster (6.8 backport): 30/30 passed on
  ftruncate+append hole reproducer; 0/25 snapshot corruptions on 64 MiB
  concurrent snapshot+truncate stress test (vs. 8/25 corrupted on v2);
  50/50 passed on 12 MiB dirty snapshot+truncate tail-loss test.

Changes in v2:
- Check for stale truncate_seq before folio_clear_dirty_for_io() and
  return -EAGAIN when locked_pages > 0 instead of taking i_ceph_lock on
  every folio.

 fs/ceph/addr.c  | 75 +++++++++++++++++++++++++++++++++++++++++++------
 fs/ceph/inode.c | 18 ++++++++++--
 fs/ceph/super.h |  2 ++
 3 files changed, 85 insertions(+), 10 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 7ded6c7d5bc8..02bb9ee1fad0 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -951,6 +951,7 @@ struct ceph_writeback_ctl
 	bool size_stable;
 
 	bool head_snapc;
+	bool stale;
 	struct ceph_snap_context *snapc;
 	struct ceph_snap_context *last_snapc;
 
@@ -1033,8 +1034,8 @@ get_oldest_context(struct inode *inode, struct ceph_writeback_ctl *ctl,
 		      ci->i_wrbuffer_ref_head);
 		if (ctl) {
 			ctl->i_size = i_size_read(inode);
-			ctl->truncate_size = ci->i_truncate_size;
-			ctl->truncate_seq = ci->i_truncate_seq;
+			ctl->truncate_size = ci->i_truncate_done_size;
+			ctl->truncate_seq = ci->i_truncate_done_seq;
 			ctl->size_stable = false;
 			ctl->head_snapc = true;
 		}
@@ -1455,6 +1456,7 @@ void ceph_init_writeback_ctl(struct address_space *mapping,
 	ceph_wbc->locked_pages = 0;
 
 	ceph_wbc->done = false;
+	ceph_wbc->stale = false;
 	ceph_wbc->should_loop = false;
 	ceph_wbc->range_whole = false;
 
@@ -1479,11 +1481,16 @@ void ceph_init_writeback_ctl(struct address_space *mapping,
 static inline
 int ceph_define_writeback_range(struct address_space *mapping,
 				struct writeback_control *wbc,
-				struct ceph_writeback_ctl *ceph_wbc)
+				struct ceph_writeback_ctl *ceph_wbc,
+				bool *retag)
 {
 	struct inode *inode = mapping->host;
 	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
 	struct ceph_client *cl = fsc->client;
+	bool was_stale = ceph_wbc->stale;
+
+	ceph_wbc->stale = false;
+	*retag = true;
 
 	/* find oldest snap context with dirty data */
 	ceph_wbc->snapc = get_oldest_context(inode, ceph_wbc, NULL);
@@ -1516,13 +1523,32 @@ int ceph_define_writeback_range(struct address_space *mapping,
 			doutc(cl, " not cyclic, %lu to %lu\n",
 				ceph_wbc->index, ceph_wbc->end);
 		}
-	} else if (!ceph_wbc->head_snapc) {
+	} else if (ceph_wbc->head_snapc) {
+		if (wbc->range_cyclic && ceph_wbc->start_index > 0)
+			ceph_wbc->should_loop = true;
+		if (was_stale)
+			*retag = false;
+	} else {
 		/* Do not respect wbc->range_{start,end}. Dirty pages
 		 * in that range can be associated with newer snapc.
 		 * They are not writeable until we write all dirty pages
 		 * associated with 'snapc' get written */
-		if (ceph_wbc->index > 0)
+		if (was_stale) {
+			ceph_wbc->end = -1;
+			if (!wbc->range_cyclic) {
+				ceph_wbc->start_index = 0;
+				ceph_wbc->index = 0;
+			} else if (ceph_wbc->index > 0) {
+				ceph_wbc->start_index = ceph_wbc->index;
+				ceph_wbc->should_loop = true;
+			}
+		} else if (ceph_wbc->snapc != ceph_wbc->last_snapc) {
+			ceph_wbc->end = -1;
+			if (ceph_wbc->index > 0)
+				ceph_wbc->should_loop = true;
+		} else if (ceph_wbc->index > 0) {
 			ceph_wbc->should_loop = true;
+		}
 		doutc(cl, " non-head snapc, range whole\n");
 	}
 
@@ -1553,6 +1579,7 @@ int ceph_check_folio_before_write(struct address_space *mapping,
 				  struct folio *folio)
 {
 	struct inode *inode = mapping->host;
+	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
 	struct ceph_client *cl = fsc->client;
 	struct ceph_snap_context *pgsnapc;
@@ -1577,6 +1604,31 @@ int ceph_check_folio_before_write(struct address_space *mapping,
 		return -ENODATA;
 	}
 
+	/*
+	 * Re-pick the writeback context if a truncate completed or a snapshot
+	 * took over i_head_snapc since this pass started.  Pending truncates
+	 * keep i_truncate_done_seq at the prior epoch so pre-truncate dirty
+	 * folios are still written with the old truncate_seq.
+	 */
+	if (ceph_wbc->head_snapc &&
+	    unlikely(READ_ONCE(ci->i_truncate_done_seq) != ceph_wbc->truncate_seq ||
+		     /* Re-checked under i_ceph_lock below */
+		     data_race(READ_ONCE(ci->i_head_snapc)) != ceph_wbc->snapc)) {
+		bool stale;
+
+		spin_lock(&ci->i_ceph_lock);
+		stale = ceph_wbc->snapc != ci->i_head_snapc ||
+			ceph_wbc->truncate_seq != ci->i_truncate_done_seq;
+		spin_unlock(&ci->i_ceph_lock);
+		if (stale) {
+			if (!ceph_wbc->locked_pages) {
+				ceph_wbc->index = folio->index;
+				ceph_wbc->stale = true;
+			}
+			return -EAGAIN;
+		}
+	}
+
 	if (folio_pos(folio) >= ceph_wbc->i_size) {
 		doutc(cl, "folio at %lu beyond eof %llu\n",
 		      folio->index, ceph_wbc->i_size);
@@ -1784,7 +1836,7 @@ void ceph_process_folio_batch(struct address_space *mapping,
 			folio_put(folio);
 			ceph_wbc->fbatch.folios[i] = NULL;
 			continue;
-		} else if (rc == -E2BIG) {
+		} else if (rc == -E2BIG || rc == -EAGAIN) {
 			folio_unlock(folio);
 			break;
 		}
@@ -2141,6 +2193,7 @@ static int ceph_writepages_start(struct address_space *mapping,
 	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
 	struct ceph_client *cl = fsc->client;
 	struct ceph_writeback_ctl ceph_wbc;
+	bool retag;
 	int rc = 0;
 
 	if (wbc->sync_mode == WB_SYNC_NONE && fsc->write_congested)
@@ -2176,7 +2229,7 @@ static int ceph_writepages_start(struct address_space *mapping,
 	}
 
 retry:
-	rc = ceph_define_writeback_range(mapping, wbc, &ceph_wbc);
+	rc = ceph_define_writeback_range(mapping, wbc, &ceph_wbc, &retag);
 	if (rc == -ENODATA) {
 		/* hmm, why does writepages get called when there
 		   is no dirty data? */
@@ -2184,7 +2237,7 @@ static int ceph_writepages_start(struct address_space *mapping,
 		goto dec_osd_stopping_blocker;
 	}
 
-	if (wbc->sync_mode == WB_SYNC_ALL || wbc->tagged_writepages)
+	if (retag && (wbc->sync_mode == WB_SYNC_ALL || wbc->tagged_writepages))
 		tag_pages_for_writeback(mapping, ceph_wbc.index, ceph_wbc.end);
 
 	while (!has_writeback_done(&ceph_wbc)) {
@@ -2211,6 +2264,12 @@ static int ceph_writepages_start(struct address_space *mapping,
 		ceph_process_folio_batch(mapping, wbc, &ceph_wbc);
 		ceph_shift_unused_folios_left(&ceph_wbc.fbatch);
 
+		if (ceph_wbc.stale) {
+			/* pick the context again, as a new pass would */
+			folio_batch_release(&ceph_wbc.fbatch);
+			goto retry;
+		}
+
 		/* did we get anything? */
 		if (!ceph_wbc.locked_pages)
 			goto release_folios;
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..db6a2b491e00 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -694,6 +694,8 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 
 	ci->i_truncate_seq = 0;
 	ci->i_truncate_size = 0;
+	ci->i_truncate_done_seq = 0;
+	ci->i_truncate_done_size = 0;
 	ci->i_truncate_pending = false;
 	ci->i_truncate_shrank = false;
 #ifdef CONFIG_FS_ENCRYPTION
@@ -954,6 +956,11 @@ int ceph_fill_file_size(struct inode *inode, int issued,
 		}
 #endif
 	}
+
+	if (!ci->i_truncate_pending) {
+		WRITE_ONCE(ci->i_truncate_done_seq, ci->i_truncate_seq);
+		ci->i_truncate_done_size = ci->i_truncate_size;
+	}
 	return queue_trunc;
 }
 
@@ -2421,7 +2428,8 @@ void __ceph_do_pending_vmtruncate(struct inode *inode)
 {
 	struct ceph_client *cl = ceph_inode_to_client(inode);
 	struct ceph_inode_info *ci = ceph_inode(inode);
-	u64 to;
+	u64 to, size;
+	u32 seq;
 	bool shrank;
 	int wrbuffer_refs, finish = 0;
 
@@ -2452,6 +2460,8 @@ void __ceph_do_pending_vmtruncate(struct inode *inode)
 	/* there should be no reader or writer */
 	WARN_ON_ONCE(ci->i_rd_ref || ci->i_wr_ref);
 
+	seq = ci->i_truncate_seq;
+	size = ci->i_truncate_size;
 	shrank = ci->i_truncate_shrank;
 	to = ceph_get_truncate_pagecache_size(ci);
 	wrbuffer_refs = ci->i_wrbuffer_ref;
@@ -2463,7 +2473,11 @@ void __ceph_do_pending_vmtruncate(struct inode *inode)
 	truncate_pagecache(inode, to);
 
 	spin_lock(&ci->i_ceph_lock);
-	if (to == ceph_get_truncate_pagecache_size(ci)) {
+	if (to == ceph_get_truncate_pagecache_size(ci) &&
+	    seq == ci->i_truncate_seq &&
+	    size == ci->i_truncate_size) {
+		WRITE_ONCE(ci->i_truncate_done_seq, seq);
+		ci->i_truncate_done_size = size;
 		ci->i_truncate_shrank = false;
 		ci->i_truncate_pending = false;
 		finish = 1;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 3eb052ac0423..30365643e517 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -500,6 +500,8 @@ struct ceph_inode_info {
 
 	u64 i_truncate_size;       /*  and the size we last truncated down to */
 	u32 i_truncate_seq;        /* last truncate to smaller size */
+	u64 i_truncate_done_size;  /* last truncate_size applied to pagecache */
+	u32 i_truncate_done_seq;   /* last truncate_seq applied to pagecache */
 	bool i_truncate_pending;   /*  still need to call vmtruncate */
 	bool i_truncate_shrank;		/* Truncate shrank the file */
 
-- 
2.48.1

