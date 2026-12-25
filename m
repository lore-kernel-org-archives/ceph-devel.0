Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=118.184.176.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175794;
	b=v9a9arDGPO5kfM9SQ8AYDub6tpnjhjkaHxXqZm5DkMnfnMwULn2eYX5mEDcyTc82iAZD
	 OEdkd8uHk0xDz1uLFlR5wh7ovnSgHMZwbduiiIlIIdY31j/qno1x+rXhegiTeSKFH+woz
	 oGblwMKiGjlg5PPLg5LRyeSl3rwbTlDP9GSfwkcIhGhPf6w0DDG3XkY2rax5/NSxWDdgt
	 ospW6zyuA3ympPm/4K0z3vzahICLiwiHcdsH5yrBjoAuJRHWIP6czCl0cf1LiNXvjj8os
	 jtyW5bx46p7mbZl1jOXeTZTYoEjibdYgm5Kb4an6KKikQVK6Uk+es9vBksSsnMx5sDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vESoz7PrVFNBVouDGEBa5mb1sXtu4lcBW4o/FoicxEU=;
	b=go7/L1C9qXx8kuTtudOWgBRjd738JQvPLQAEUobg+IG/TX9UxKINwOwf7dpTt+11rwNs
	 1Ka5b5p8RlUE4eC7o5bpwbdShBdkLu+AzbpbWGJ2KDVPtB8D9hE8GAdwzC32x+cH+YUG+
	 yUywS3Ob6RCzMWYcvK28qngrL66Ma+YMdkfV7kKk8+CYCDcEuGx3G2piSARsBLbor4jQB
	 MERVJT8Jp9UM9aWv6aHByjdq0C5utD0CXfSOE5ozWMy4KoTK1xkN8wUxNaoAFf0rutFxt
	 EsRAqjTJeJ+4MYKMPdPH+fIloT47NG99FJ2Bs9kgQJJBsD5LyP3Ot/UAQQTEilBIS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pubyun.com;
	spf=pass smtp.mailfrom=pubyun.com;
	dkim=pass header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=BaERUSJ9;
	arc=none smtp.remote-ip=118.184.176.68
Received: from mta.pubyun.com (mta.pubyun.com [118.184.176.68])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4424606A31A;
	Fri, 25 Dec 2026 05:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4424606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pubyun.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pubyun.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=BaERUSJ9
Received: from mta2.pubyun.com (localhost.localdomain [127.0.0.1])
	by mta.pubyun.com (Proxmox) with ESMTP id 461CD30ADB30;
	Fri, 25 Dec 2026 13:16:31 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pubyun.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:from:from:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=mta; bh=vESoz7PrVFNBVouDGEBa5
	mb1sXtu4lcBW4o/FoicxEU=; b=BaERUSJ9/d83BNoOF4vgNYMi3EoZdRORju3k8
	2n3N05nPx8pYpXzc7xQAIvBHPVL+Idqldhl/3OjR5p8CQuikk8Q6K6eryWbbAYX4
	mqn9NKIqUmWLfhJJRA2+GqmPZfk0zfym0evv7e3GEIevuIfBqUlfqcjdX/D3EgB/
	LK5AH1413i6bs/KKuiyw8zOx1mwp6jR7OivScQMUwrQ6j2WR1tlLgLct6LHobiec
	mFau0HuLdpF/NPZUYrCcqx5+nsEpayoiBe/fTbynGpaZBqrbSOGihtmQnINjofhg
	9kLbSR9x++6EbCDmhtKj+BaigIjbKmghxWqkleOV3lIHQWgKg==
Received: from pubyun.com (service.pubyun.com [118.184.176.3])
	by mta.pubyun.com (Proxmox) with ESMTP id 217F430ADB47;
	Fri, 25 Dec 2026 13:16:31 +0800 (CST)
From: Peng Yong <ppyy@pubyun.com>
To: Xiubo Li <xiubo.li@clyso.com>, Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ceph: refresh stale truncate_seq during writeback
 after concurrent truncate
Date: Fri, 25 Dec 2026 13:16:31 +0800
Message-ID:
 <179817579107.1228429.5662525755641584246.ceph-p3v2-followup@pubyun.com>
In-Reply-To: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
References: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
 <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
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

On Fri, 25 Dec 2026 05:25:09 +0100, Xiubo Li wrote:
> Thanks for the v2. It fixes the case in the changelog, but refreshing in
> place causes two new data corruptions, one with snapshots and one with a
> truncate from another client.
[...]
> So while i_truncate_pending is set, the old seq is the right one for the
> head. When the refresh is needed, I think it is better to pick the
> context again with get_oldest_context(), as a new pass does.

Hi Xiubo, Daolong,

Thanks for catching both issues -- my earlier note on v2 was too hasty
and missed the snapshot takeover and remote shrink+extend cases.  Using
goto retry to re-pick the context via get_oldest_context() is much cleaner
and also covers the existing snapshot tail-loss case.

While walking through the incremental diff, a few edge cases stood out
that may be worth checking before/for v3 (untested on a live cluster so
far):

1) Stacked truncates while i_truncate_pending is true

Checking `!ci->i_truncate_pending` cannot distinguish whether
ceph_wbc->truncate_seq is from just before the currently pending truncate,
or from an earlier epoch whose vmtruncate already completed.  For example
(4M object size, single client):

  - A WB_SYNC_NONE pass pauses before scanning [4M, 8M) with
    ceph_wbc.truncate_seq = 1.
  - ftruncate(4M + 64K) finishes (i_truncate_seq = 2, vmtruncate done,
    i_truncate_pending = false; object1 on OSD has oi.truncate_seq = 2,
    oi.size = 64K).
  - Buffered append dirties [4M + 64K, 8M) (epoch 2).
  - ftruncate(6M) starts (i_truncate_seq = 3, i_truncate_pending = true;
    truncate_pagecache(6M) runs on >= 6M without locking [4M + 64K, 6M)).
  - The paused pass resumes on [4M + 64K, 6M): because i_truncate_pending
    is true and snapc == ci->i_head_snapc, stale is false, so the
    surviving [4M + 64K, 6M) data is submitted with truncate_seq = 1.
    If TRIMTRUNC(seq=3) has not reached object1 yet, PrimaryLogPG sees
    oi.truncate_seq (2) > 1 and clamps the write to oi.size (64K).

One possible direction is to track the last vmtruncate-completed pair
(i_truncate_done_seq / i_truncate_done_size), synced in
ceph_fill_file_size() when !i_truncate_pending and advanced when
__ceph_do_pending_vmtruncate() finishes (verifying seq/size unchanged),
have get_oldest_context() use it for head_snapc (which also protects a
new pass started from ceph_inode_work() while i_truncate_pending is true
in scenario 2), and check `ci->i_truncate_done_seq != ceph_wbc->truncate_seq`
in the slow path under i_ceph_lock.

2) Cyclic writeback losing should_loop on stale retry

ceph_define_writeback_range() unconditionally resets
`ceph_wbc->should_loop = false`.  When wbc->range_cyclic is true and
start_index > 0, a stale retry that re-picks the same head_snapc
(snapc == last_snapc) skips the head_snapc range-init branch and drops
should_loop, skipping the [0, start_index - 1] wrap-around.

3) Ranged writeback switching from head_snapc to capsnap keeping old end

If a non-cyclic ranged pass (range_end < LLONG_MAX, e.g.
sync_file_range()) sets ceph_wbc->end on the first pass and a stale retry
transitions to !ceph_wbc->head_snapc, the !head_snapc branch does not
reset ceph_wbc->end = -1 (or start_index = ceph_wbc->index), so this pass
stops at the old end instead of covering the whole capsnap.  It may also
be worth checking whether jumping back to `retry:` should avoid
re-running tag_pages_for_writeback() when retrying the same head_snapc
range under WB_SYNC_ALL.

4) Potential interaction: cap_snap taken while i_truncate_pending is true

Not specific to the retry patch, but worth confirming against the MDS/cap
protocol: in __ceph_finish_cap_snap(), capsnap copies the current
ci->i_size, ci->i_truncate_seq, and ci->i_truncate_size.  In scenario 2
(12M old dirty data, remote shrink to 9M + extend to 12M with local
vmtruncate still pending), if another client creates a snapshot and
__ceph_finish_cap_snap() runs before __ceph_do_pending_vmtruncate(), could
the capsnap record seq=2 and size=12M and flush the old [9M, 12M) pages
under seq=2?  If the protocol allows that ordering, it would be great to
test with the two-mount hook as well.

Best regards,
Peng Yong

