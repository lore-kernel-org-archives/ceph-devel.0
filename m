Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=118.184.176.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117676;
	b=Obxqh6J0/RmgW3zUvPzaEo6c/81/V9CF6g4aOCPU7uRStsDZXMgv70zAFZEY/cFI3daV
	 ybd21KVmXLAOxD/HWaRL2Frs2BxQZbjILXsj8euHNQH8CxDdpKNsc5Lh5L7yAVr7D+8Xf
	 afrJV9WzH4ZpLeQZ4mcYC/AGVZZLnI03DiC+GmLxzIuS79V88QJEjOtEGBzdP9jS4Ph9U
	 xtcOoz0QUt6f40+Wp3er7QxzbI2Xhxs6KAv5IkhlhaK2UTIF+RGb8jwp9p3OizBon8Tnl
	 i2IcbO7eg8oQFEXlEkgP4z1pk5NGQOX0Hup645MVoWkc1RTsAtJP6NbwxwVv5jex75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=89cbTc0UqulHj5crGxRxHUqMMRV9II3f+tb5SZ8AcS4=;
	b=V4hgf42/l0wbni44IaIn7/LrOgjSJyAxkIPxLWyE8XWB6wk3MxvtczdtVbUFxpx3h4V8
	 ZqVfcWa/iemLbUN46WGk3jfU7lYdhv0SqKfxT2bM1t5eTZw84aJd9miAoMe4heX2rMyNz
	 uPR7NKQtMrKXVwq9qmI7cv2a6IoOCAbkA4WpjinrbzDR9PjpaiEYhcFwkhmY9tNc0JDqT
	 4G2d5Q3EYn93d61Mqb7gZL2rkP155PSN6JvzxlGeR/D6R6HgsnQr3cloksMtg3g0R7AiC
	 vDTxtlRKzHFcbb0qEJfuFtNlHNYXm4Vd+NatyUsZeLMmHhaFaAHVJmTEEBMCEM4At5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pubyun.com;
	spf=pass smtp.mailfrom=pubyun.com;
	dkim=pass header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=ffU4L8AX;
	arc=none smtp.remote-ip=118.184.176.68
Received: from mta.pubyun.com (mta.pubyun.com [118.184.176.68])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6FF1606A31A;
	Thu, 24 Dec 2026 13:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pubyun.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pubyun.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=ffU4L8AX
Received: from mta2.pubyun.com (localhost.localdomain [127.0.0.1])
	by mta.pubyun.com (Proxmox) with ESMTP id 4AB4B30ADB30;
	Thu, 24 Dec 2026 21:07:43 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pubyun.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:from:from:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=mta; bh=89cbTc0UqulHj5crGxRxH
	UqMMRV9II3f+tb5SZ8AcS4=; b=ffU4L8AXK9eG0GVI3I+WtqYZD7CXzjZdlKgNp
	AT+srCAVI5e9wS4mM0DJjMmk6Rkcw55/nnMQ5xILZiHPF274u62jyzMCl3uuyWOy
	n5Oyw308JtaqirLPHm687RpV32POkxueys8ute8w7zEGj9R3yNuwb0oT6ozDVclq
	NNufRekaHaONv/15HT08IK7n6r3DpypFqvCGvTLhLBUgHQVr0Ddustgbf5a4NRtH
	w9VgQO0bp4WJMyBw93ZXqS44plOnpT+BIQ5ykmCTvUhR+3JqfTpp95TsqknMOGs/
	kLeWkJ8OmkYh1HT8vLqTOF44bGfOerygSaDYDFGjWC1IrPKJA==
Received: from pubyun.com (service.pubyun.com [118.184.176.3])
	by mta.pubyun.com (Proxmox) with ESMTP id 2090730ADB47;
	Thu, 24 Dec 2026 21:07:43 +0800 (CST)
From: Peng Yong <ppyy@pubyun.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: refresh stale truncate_seq during writeback after
 concurrent truncate
Date: Thu, 24 Dec 2026 21:07:43 +0800
Message-ID:
 <179811766305.876788.16788963310842109530.ceph-m1-review@pubyun.com>
In-Reply-To: <1798096836.6B2CC7C2.002.4jw0dH1B73z49lS@fangwg01>
References: <1798096836.6B2CC7C2.002.4jw0dH1B73z49lS@fangwg01>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Daolong,

Thanks for tracking this down and posting the fix. We independently
reproduced the same stale-truncate_seq writeback bug on Linux
7.0.0-56-generic against a single-node Ceph 20.2.0 replicated pool (no
quota, both 64-page and 2-page unaligned shrinks, with wsize=4096 and
wsize=65536), and tested a very similar fix (flush already-locked
pre-truncate folios first when locked_pages > 0, otherwise refresh in
place).

A few review suggestions on this patch:

1. Avoid taking ci->i_ceph_lock on every folio in the hot path

In ceph_process_folio_batch(), this patch acquires and releases
ci->i_ceph_lock for every head-snapc folio even when no truncate has
happened. Because we already hold the folio lock here, a lockless fast
path works cleanly:

  - Use WRITE_ONCE(ci->i_truncate_seq, truncate_seq) in
    ceph_fill_file_size() (its only runtime write site).
  - Check unlikely(READ_ONCE(ci->i_truncate_seq) != ceph_wbc->truncate_seq)
    under the folio lock, and only acquire ci->i_ceph_lock on a mismatch.

Any party that puts post-truncate data into the folio unlocked it after
ceph_fill_file_size() updated i_truncate_seq: write_end(),
ceph_page_mkwrite(), or -- for a partial page at the new EOF that retains
a writable PTE -- truncate_pagecache() itself. Our folio_lock() pairs with
that unlock, so the lockless read is guaranteed to observe the new seq.

2. Consider whether the pending_trunc wait / WB_SYNC_NONE early-exit is needed

For local truncates while i_truncate_pending != 0:
  - For non-encrypted files, inode_lock keeps i_size == T until
    __ceph_do_pending_vmtruncate() finishes, and get_writepages_data_length()
    in ceph_submit_write() already clamps the last locked page to
    i_size_read(inode), so stale tail bytes past T are not sent.
  - For fscrypt files, fill_fscrypt_truncate() already flushes the last
    block via filemap_write_and_wait_range() before sending SETATTR.

If the pending_trunc wait_event() and retry_folio loop are dropped, the
fix becomes much smaller, avoids uninterruptible wait_event() inside
ceph_process_folio_batch() while holding fbatch folio references, and
no longer depends on the companion has_writeback_done() fix to avoid
looping on WB_SYNC_NONE.

(There is a narrow pre-existing theoretical window if a remote client
issues SETATTR(shrink) immediately followed by SETATTR(extend) while
another client still holds Fb and has not yet run async
CEPH_I_WORK_VMTRUNCATE, because LOCK_XLOCK keeps Fb. However, that
already affects newly started writeback passes via get_oldest_context(),
and if worth addressing separately it could clamp writeback EOF to
min(i_size, i_truncate_pagecache_size) while i_truncate_pending != 0.)

3. Move the check into ceph_check_folio_before_write()

Placing the check inside ceph_check_folio_before_write() -- right after
the !dirty/!mapping and snapc checks and right before the
folio_pos(folio) >= ceph_wbc->i_size check -- skips the check on non-dirty
or non-matching folios, immediately uses the refreshed ceph_wbc->i_size
for the EOF check, and lets the caller reuse the existing -E2BIG
unlock-and-break path by returning -EAGAIN when locked_pages > 0.

4. Commit message detail on OSD behavior

In addition to the two TRIMTRUNC orderings described in the commit
message, when the object does not exist yet at truncate time the MDS
TRIMTRUNC is a no-op ("object dne, truncate is a no-op"). The stale-seq
write then populates the object while leaving oi.truncate_seq at the old
value (we confirmed oi.truncate_seq == 0 vs MDS truncate_seq == 2 via
ceph-objectstore-tool). Readers using the newer seq then get zeros from
the OSD read path (latent state), and the first subsequent write with
the newer seq physically truncates the object back to T, turning [T, X)
into a permanent on-disk hole.

Also, on the companion ceph_fsync() patch
(<1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>): note that Xiubo Li
recently posted a more complete fix on Dec 19 ("[PATCH 1/4] ceph: don't
lose the writeback error in fsync()", Message-ID:
<20261219-ceph-writeback-fixes-v1-1-8acecdbadf26@clyso.com>) that also
preserves the writeback error across -ERESTARTSYS signal restarts and
ensures the final file_check_and_advance_wb_err() does not override an
earlier writeback error.

Best regards,
Peng Yong


