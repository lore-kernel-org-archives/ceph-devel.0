Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797761558;
	b=qOhb5FXpRrqJx4fixKgixqzlhx7k9xoXCUjsyUzUxgNAyodVZura34xX8RCXLnUIb8oE
	 cl5KoOlZBp//8Mv4QHQyY/bh4V2dr6xGovh32bABGAVwx5+b4zCMh8sR3BUvOA4K2lOrh
	 0VBoy7tVfttE1m12E/ULNOS6H71o9HlUe2lXpkosOgf3yvg5djns4mN6Z9KeSvTeehG0H
	 RfyK016pVbW/b8IBtQkeIAII5aqdSA7R/gsx7tIvL1AhTEOs8T4THy3UiURb80Yjq7Y7/
	 uDKmDnWOHVR6FrE1P6GywS3DCtkB+caNa3WPNcch+9onuMHWRFzlygcdMBg2f7NM+bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=arDzyo3l09eNAZM3TTqL/TUCKcHe0Gna51Ss1bXfDEg=;
	b=qp0ULym2Qf5CY4QgcGspZ1n+x8UgeSq5ynLzl7RDvSDkfEgjCItgSg/rA26aFtUpzCay
	 krO8Z0ZoUNdNRCAS7OpcvZ2AdDbn/yGgEwPvdlGQdBzgn4cc+dpeifWiMWpdfGbNJQe1w
	 P6ifZtKpX4yhwHXX9DBLlcnDE4LF0M8Snuqo+tLQR5cjqIV4wd2OEwU0Rbemkibm2CMza
	 zM2lE0JtizbN+NsLiJo+Z0/n2J5CEjoMvyhLnNU+6tpNwO3CIKCr3HMPL9TDhnsBivE2u
	 lPbMjAozLZCfr8mlSSwAHYmcr4a0/S357kDUDjPW3TC/tz/EHQmqzwK1J697DFdjRyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IO0fev5j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53320606A68E;
	Sun, 20 Dec 2026 10:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IO0fev5j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797761558;
	b=RZaLILwzRmJTjfRraTfRIHvAzvLGWpXj535xjIo2lPpEHOF4sAFkMqlFkTCfpkpmasyw
	 RPJUl/VVECxVHigREGyeFOIcOTJOXlExbXmFadC4P9SL4fuc/LY5KwWFZsClmBl4H6tDk
	 rQMG6D0bgF8vJcDdquxc5I+l9r/AiZP2tDmQfsqjKl8srC8s08BwkbqfyIICeaMg4FB+w
	 AkQxziXjjs14yMrLSbReZyh7jncCaJZqg2PgGaibzxq1QLQ5tgll7Jsn9DIhVHvTIgy92
	 IU6dc4oj4zETHgt+j0eINDD+6Y4gUOJNTH9xrhG6z9lrBuA34VCA6isrNf4pDsB0sog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=arDzyo3l09eNAZM3TTqL/TUCKcHe0Gna51Ss1bXfDEg=;
	b=KpDbaC32vA4YbrdCImeT7IV55/ZIm01w5oOL9OU13GqktrFmWuwG20fMF3yrZhgA05zp
	 v5s4EVjlivK+vEWe7E6sgBDRlX3indX56qv+p1ZZujaSibz4JpbXzAVoTAFN7RBL+8Lp7
	 xjqrG0MEh9JEAqoldeccNoNzf75waLyk3oW9DsGnjg8DWrDt2l5tHvPsrfY1viNnKboAn
	 d5j9FPM8o+uRtzuhuycQKD3CZtuvnN4zl2hKRW7nUbryINTuht7yNzgforpEcuxZoMMgB
	 cqEC0wMuzJMIWjNUu/0DYkPtOWVJ07bFbY8ug+vqRDPnWlL3Thh+bio3fncfL2C/KJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70F2C1F000DE;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761558;
	bh=arDzyo3l09eNAZM3TTqL/TUCKcHe0Gna51Ss1bXfDEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IO0fev5j5sqOYHjMMHU4a/RtMMJS2VxM8XEHa0KzsbEkG6WA/9I/Co7dpujOWv+3x
	 /zksXk/4zz9D5re1F/wHg+rN1RoDBhMVUMlWjcvZtKNXeOiePBCCHitdnvtrxRr/gT
	 PdSEq/upNbURqm1R4QlZZKfpbwWkWpRzX6TE/r3ygHo7zEANsAbMmRYLDLIar82hoW
	 4NnHiI6BWictL2A4C2OEEZ7L9J9MXp8owgtTvGioTPRV+c5Bi+DsKXQhd9/1833+1X
	 w7h/9Z20BN9xtECBp0DZnWvwJJMcxmT3jjXxqlmIABxeVuCT14Kgqu4lhheX65DjlU
	 NXAK+pQSemBUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8F2855C5B;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sun, 20 Dec 2026 11:12:31 +0100
Subject: [PATCH 5/6] ceph: initialize the stats and layout of a new inode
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
Message-Id: <20261220-ceph-fragtree-leaf-v1-5-4e07e45bd766@clyso.com>
References: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
In-Reply-To: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797761553; l=4233;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=6gNMU2wJ29c0VL8Vklg0x2ruValqr5BFTVBXijzSnfI=;
 b=/nSpllxNvJAtymJv1WgeFz61U0GfEykGOlNfHphA4ElU/BkebxA9G9pPUDeL3Ey0jiYFRf9YW
 qLNVfQqw8QODHwczUb8em5uJCqpg088rpO7plHLRQS5LOIccd6evd5O
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_alloc_inode() leaves i_files, i_subdirs, i_rbytes, i_rfiles,
i_rsubdirs, i_rsnaps, i_rctime, i_snap_btime, i_dir_pin and the
scalar fields of i_layout unset.  ceph_inode_cachep has a
constructor, so init_on_alloc does not clear its objects either (see
slab_want_init_on_alloc()), and ceph_evict_inode() does not reset
these fields: a new inode starts with the values of the inode that
used the slab object before.

An inode filled from an MDS reply does not show this, as
ceph_fill_inode() sets them on the first fill (the recursive stats and
the pin only for a directory, the only kind of inode that reads
them).  The snapdir inode is never filled: ceph_get_snapdir() only
sets i_rbytes, and __ceph_do_getattr() returns early for it.  Yet
for a ".snap" directory

 - getattr reports st_nlink as 2 + i_subdirs,
 - ceph_alloc_readdir_reply_buffer() sizes the LSSNAP reply buffer
   from i_files + i_subdirs, and
 - the ceph.dir.*, ceph.dir.layout* and ceph.snap.btime vxattrs
   read the other fields.

ceph_alloc_inode() has not set these fields since it was added, and
the ceph.dir.* vxattrs could read them from the start; the st_nlink
of directories came later with commit 8c6286f1c697 ("ceph: fix
st_nlink stat for directories").

Initialize them all when the inode is allocated: i_dir_pin to
-ENODATA, as the reply parser does when the MDS sends no pin, and
i_layout to "no layout" (pool_id -1), as ceph_file_layout_from_legacy()
does for an all-zero layout.  The LSSNAP reply buffer of a ".snap"
directory then always starts at one page, as for an empty directory:
a directory with more snapshots than fit in a page is listed in
several LSSNAP requests, each starting after the last name of the one
before, instead of in one request sized from stale counts.

Checked on a 7.4.0-rc2 VM (testing 52117d176e39), vstart cluster,
".snap" of a directory with 2 subdirectories and 1 file, on a fresh
mount.  "poison" sets the fields above to 0x5a... at the top of
ceph_alloc_inode(), as a reused slab object may hold them:

  +-------------------------+----------+----------------------------+
  | module                  | nlink    | ceph.dir.* / pin / btime   |
  +-------------------------+----------+----------------------------+
  | testing + poison        | 5921372  | 0x5a... values             |
  | this patch + poison     | 2        | 0 / ENODATA / ENODATA      |
  +-------------------------+----------+----------------------------+

Without injection, after evicting a directory with 30 subdirectories
and opening a new ".snap" inode 20 times, st_nlink of ".snap" was 4
every time on testing and 2 every time with this patch.

Listing ".snap" of a directory with 60 snapshots, more than fit in one
page, takes 4 LSSNAP requests with this patch, each continuing after
the last name of the one before, and returns all 60 names once, five
times in a row.  While snapshots were removed and created during the
listings, 201 listings with this patch (538 LSSNAP requests) and 203
on testing (544) showed no name twice and none of the kept snapshots
missing.

Fixes: 355da1eb7a1f ("ceph: inode operations")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/inode.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index c7cf9e117600..e2cedce01519 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -661,10 +661,23 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 
 	ci->i_max_bytes = 0;
 	ci->i_max_files = 0;
+	ci->i_files = 0;
+	ci->i_subdirs = 0;
+	ci->i_rbytes = 0;
+	ci->i_rfiles = 0;
+	ci->i_rsubdirs = 0;
+	ci->i_rsnaps = 0;
+	memset(&ci->i_rctime, 0, sizeof(ci->i_rctime));
+	memset(&ci->i_snap_btime, 0, sizeof(ci->i_snap_btime));
+	ci->i_dir_pin = -ENODATA;
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
 	memset(&ci->i_dir_layout, 0, sizeof(ci->i_dir_layout));
 	memset(&ci->i_cached_layout, 0, sizeof(ci->i_cached_layout));
+	ci->i_layout.stripe_unit = 0;
+	ci->i_layout.stripe_count = 0;
+	ci->i_layout.object_size = 0;
+	ci->i_layout.pool_id = -1;
 	RCU_INIT_POINTER(ci->i_layout.pool_ns, NULL);
 
 	ci->i_fragtree = RB_ROOT;

-- 
2.53.0


