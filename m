Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016152;
	b=Xb0w24OmCs4vjPYl9ZoSWqOf9HEmgO34r33y52C0RCJfFU1ZwPO6n0pf6TUbxqXDkbl+
	 gkRsYrGS5xrsbP6dZaBzZCbVECzXhJaYMcvjyJr8AeHkLh3Nwm8H73gU5CgKd0xY329/s
	 Q5+XP9YADHWhmkfCdgiARw+fMadOYKDvHk9vT+Z25DkLchRmsRvUCl4sQzp1JJ9ABZarI
	 EcO9855425HggKH7k4hH5OZUGPi2HbsqhpDxbXPpbYh1CAmPSKSBWIEZmPTKpq/aJ0Apx
	 itLWijh7IQOHoDo9m3x4fJ7g980o9VcbR8YcbM50vDimvqbSYdcNPEzKU++tfqBeeIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016152;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hDAF4AtwwWn7J5PFwayk4HVrC2Yn8X6HbgbVbagi45Y=;
	b=HE+D3UIzgCFsku67A50f2K0qz3W6eep027MyNXMkhWRU1mf9gEt03cpePtDZdysZnDUZ
	 XhZtAkSr4etJTaW1LMTSjc2MwhGS+gkeLM8kNk+Mv/qaVZ7Atpb7Ep49RlpQ1npFm3838
	 wLA1gro3ClNidokVhAZz63z+aVSXAOugidXn1xF05eWaM+0SpyTyaU8PEw9jsdDZV0IK9
	 +qJ8ZSWAmdluR5jp4iSVhXlIJbPzKH5d4IsgcewwRChAXaDkorG2FYdXlfBcYrNreQD9W
	 83i+OX2ZPwtFo4ZG+IbDwganktmPEwVHqF48luYCES5P2LNucJL70ToSaZaC6Dakepw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgddzTa0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3916606A339;
	Wed, 23 Dec 2026 08:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgddzTa0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798016151;
	b=utqXzKlonszug/g/QXPdvIoD+MkMUXpFQKAF4Q98a/m3d0iyJAhFJC8Bhvq1/UBBji0K
	 QM+kLA6fFoIa+VkadbkEFIFI/jqXaKloAaYtRoCAj7nlciSFcP/s0XyBHeoZXaD8H7Dd8
	 7ZG5knHUJEbF7qVLCoYaU15yNDbe/R4mDJyXdMk4v62fCuji9tQH7W1lb2Ntu4FGaktWQ
	 OBtZTb4DQsDB6qdnkFWlBKulfgIif/b0E3XBzpaP+SAkaakgEi03JzAwxeEy3r7Jub9wM
	 uYLnoypGhiigCLkNVwAgEVSNK35lxeDFbuOzWWHFs7R6NQ2OFD5gtHKDEsmgCd+XGAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hDAF4AtwwWn7J5PFwayk4HVrC2Yn8X6HbgbVbagi45Y=;
	b=RUhTrjL+smQT9Pm4aAcWG0BLTKFAmL/+oKc5j1gdwyFd2XiFRfJtxRpl1urIBZzAsWqz
	 /f7ryCtZCjfhWDAkWA+ulAVVGlrhfVPZTos3q2m3/krqiGPavZr27ffNabZeoHViT1WHK
	 zLwqHv4vNVXLBEdk5pXzaeXDx9c9wZmORRfElcpBqKuAq6lzNFk2L0uiG52XYOsjGnx3F
	 PD33Idv4V4lqw0zz0EddjBk7yKYy0OZiOoM8A487VRVz1tGPkLLw+Ji8yIROCGUPHk3jp
	 IfggI8qdEa8LTYto0W6LnL775UWMEmIaSY8bpXnmqpFIEUFJ3r7rBL429aCNig0xCnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 205401F000DB;
	Wed, 23 Dec 2026 08:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016151;
	bh=hDAF4AtwwWn7J5PFwayk4HVrC2Yn8X6HbgbVbagi45Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bgddzTa0O+shLH7Kiv2FW+2QpT1zso/rGnVtiYIMQ/NdudV6rXLh9yI/mh6l7wWcU
	 5oCEv3xvvdSbQpVQFlywuUCm+t7yZO12Gmb/6uy7S0UsFyH9id8H4W4zM818HVW60k
	 FKxRLLJoDntWlvQPh7USYz7qSdHbzqASL6cbAnPf8WdcuBuk1dDgchD3bN5PxMybvk
	 zCJLFpKlR+FqbAu0mmzOa4fhCzaKbIK9IHX/L/epungUsQ1IDc9XOrK9dkpjlImgOF
	 XjdG5+LQuqnzc4y/AVzQ5BgCWEX5uUD2uESYseXk3EbibW2nQDkXsjz/R6QW7Ou0Sz
	 kHq5FF+UMLt/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1FEC56EBB;
	Wed, 23 Dec 2026 08:55:50 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 23 Dec 2026 09:55:41 +0100
Subject: [PATCH v3 2/2] ceph: don't wait forever for undrainable dirty refs
 in vmtruncate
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
Message-Id: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-2-40b4e2512a43@clyso.com>
References: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-0-40b4e2512a43@clyso.com>
In-Reply-To: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-0-40b4e2512a43@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>, Sage Weil <sage@newdream.net>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016148; l=4661;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Mghd57X0oOnymv7B2fXdn69laqRkrGRBxqydAEzMmic=;
 b=gCMkBEp46ywyuHDyl4zfqw9XFe9NPDq3OzOcCV+5EkylER/JRgcTKZpQwT7g74bkGb61aPw2A
 hiVJGOP/AoLDbSaHPF8Yunl3ZMRsS4FiOgN2f1NXIsiqADvbfymciia
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When a session is lost, ceph_purge_inode_cap() removes all cap_snaps
of the inode, but the dirty folios referencing their snap contexts
survive in the page cache.  Their refs are left in i_wrbuffer_ref
while no cap_snap owns them, so i_wrbuffer_ref_head stays below
i_wrbuffer_ref forever, and the flush in __ceph_do_pending_vmtruncate()
can never drain them: ceph_writepages_start() writes back only the
folios of the oldest context with dirty data, which is never theirs,
and with no cap_snap and no head refs left get_oldest_context()
returns NULL and it bails out with -ENODATA without writing anything.
The retry loop then spins forever while holding i_truncate_mutex,
starving concurrent truncates and unlinks on the same inode.

Keep flushing while any cap_snap still has dirty pages, so that the
snapped data reaches the OSDs before the page cache is truncated, and
skip the flush only once none has: then only orphaned refs are left,
whose cap_snaps are gone and which no flush can write back.
truncate_pagecache() below discards those of the orphaned folios
beyond the new size and drops their refs, which
ceph_put_wrbuffer_cap_refs() tolerates for a missing cap_snap.  The
ones below the new size stay orphaned; this patch only stops the
truncate from waiting for them forever.

Tested on a KASAN kernel against a vstart cluster (1 active and 2
standby MDS), with test-only injection that holds back cap_snap
writeback until released and runs a vmtruncate to 0 on the inode.  A
client eviction (without blocklisting) left 4 orphaned refs, and a
newer snapshot s2 had a cap_snap with 4 dirty pages.  The writeback was
then released and the 4 pages were read back from .snap/s2:

  kernel       vmtruncate                        .snap/s2 bytes
  base         keeps looping after s2 drained    16384/16384
  this patch   waits for s2, then skips the 4    16384/16384
               orphaned refs and returns

Skipping as soon as the refs exceed the cap_snaps' dirty pages, as an
earlier version of this patch did, returns at once and drops all 8
folios: 0/16384 bytes of s2 survive.  With a dirty cap_snap and no
orphaned refs, every variant waits for the flush and keeps the data.

Fixes: a6d37ccdd240 ("ceph: remove the capsnaps when removing caps")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/inode.c | 41 +++++++++++++++++++++++++++++++++++------
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..acfcae30c0be 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -2441,12 +2441,41 @@ void __ceph_do_pending_vmtruncate(struct inode *inode)
 	 * possibly truncate them.. so write AND block!
 	 */
 	if (ci->i_wrbuffer_ref_head < ci->i_wrbuffer_ref) {
-		spin_unlock(&ci->i_ceph_lock);
-		doutc(cl, "%p %llx.%llx flushing snaps first\n", inode,
-		      ceph_vinop(inode));
-		filemap_write_and_wait_range(&inode->i_data, 0,
-					     inode->i_sb->s_maxbytes);
-		goto retry;
+		struct ceph_cap_snap *capsnap;
+		int snap_dirty = 0;
+
+		list_for_each_entry(capsnap, &ci->i_cap_snaps, ci_item)
+			snap_dirty += capsnap->dirty_pages;
+
+		/*
+		 * i_wrbuffer_ref - i_wrbuffer_ref_head should equal
+		 * the sum of capsnap->dirty_pages.  A session loss
+		 * removes all cap_snaps (ceph_purge_inode_cap()) while
+		 * the dirty folios referencing their contexts survive
+		 * in the page cache, leaving orphaned refs that no
+		 * flush can drain: ceph_writepages_start() writes back
+		 * only the folios of the oldest context with dirty data,
+		 * which is never theirs.  While a cap_snap still has
+		 * dirty pages, flush and wait for them: its data must
+		 * reach the OSDs before the page cache is truncated.
+		 * Once none has, only orphaned refs are left and waiting
+		 * would spin forever while holding i_truncate_mutex, so
+		 * go on: truncate_pagecache() below discards those of
+		 * the folios beyond the new size and drops their refs,
+		 * which ceph_put_wrbuffer_cap_refs() tolerates for the
+		 * missing cap_snap.  Those below it stay orphaned.
+		 */
+		if (snap_dirty) {
+			spin_unlock(&ci->i_ceph_lock);
+			doutc(cl, "%p %llx.%llx flushing snaps first\n", inode,
+			      ceph_vinop(inode));
+			filemap_write_and_wait_range(&inode->i_data, 0,
+						     inode->i_sb->s_maxbytes);
+			goto retry;
+		}
+		doutc(cl, "%p %llx.%llx %d orphaned dirty refs\n", inode,
+		      ceph_vinop(inode),
+		      ci->i_wrbuffer_ref - ci->i_wrbuffer_ref_head);
 	}
 
 	/* there should be no reader or writer */

-- 
2.53.0


