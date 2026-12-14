Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233093;
	b=yDRvPh0pNhJMz34LxtSnP+AY8DxEfYWh/tgKqcLeiHFTF7MtvCADY6RvFozIo7z6iz/1
	 j+4BE6Uvb4UtICUhqyhVbL+iYptQJBOGP+eHnjsbTFe2EsYp/JuiHIP3uTgL3cIyX4ga7
	 /Sw3EfIUaavhQE5blqctZ/kQBLM4EdHfQ7qxL9YxEMoFuMBlel7s6fRsTVcanRto/URuj
	 Df7zA8SZBXVvSbwqNFhNCQNbR7zqOyjq2Od0Wk9/1zY6wkr6OylaCcQFfBLEpCOUOv3SL
	 MrsLAgDuufliV9kb9d/GT2l13Pa0MwFS2U6NBZ23K7rYbBnyIPtJFa1d1QfFWYtgf0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=315naglYg/iRY2kLy/T9LU1Z3CflQ1k+ViIC1vO+8eA=;
	b=jrUz3vN0M6DmblsS5ruiLNbBmYGw4jwALybfiQGQBGQE677z0I3L9iruu+gt6FGu/rJi
	 zvgenBqIvNUG6d+MtoET7eJgq7jvLxRhJ7T9G+T+CnKh/b/MGHlYslwQWHQj7tnJPujkh
	 pvk5hzTo4IMj1sQcQEeZNMNhHG1BkQeRLUPJS1usCQjzeTbDsZmtmpQwoW0Tkauujegwi
	 hukyY8NHijUfmpks0yiQFyqFGTSsUMex9RwGzKZoPmCroxNklbfg62H1Cw3g15iuIfcMb
	 gBPN6K2bTimHlNpjqZGLEeJwROUx0UiU9iisc5tLf3xz2/FTdB3mT07x3mJ2uw6PgAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYYyiR8P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12E8606A334;
	Mon, 14 Dec 2026 07:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYYyiR8P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233093;
	b=nM0tYc8X8QRp9Ll+f5ODO/kYUvDcDwlEBlhULfc4HVKcrtKD5cQsq8bgpSUb1AX9q+Ym
	 8WNt88WRMUIIJBnXplxrhyu0dkVZEQ0VxQGQNEKDLekmRU/G/SsH+7mxM+s5FNDs8/0GZ
	 44f9HxmnCKMnJb1obL73M7pZMkK4Y20UDfHGW00ryjvvjzifVnIIovt3c7mo2st3w/e0u
	 vBy40stpJU7VOfnkkKa7ELZu2Oarud/ghP8FGa5ZMgkHvEVWkpEQW0LUKQbGMzViF3JnV
	 f7boAAJbQph17AsRN2epGQDTkQtpastIksFmqAMuqLQXj/dCumvcYB0Sf51PQNidk2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=315naglYg/iRY2kLy/T9LU1Z3CflQ1k+ViIC1vO+8eA=;
	b=ZY5tmlZoUoXvqRXcCSJl4p10EjcHXy19PV1oMtJBoIFjZzpOrJL7hSc4kTR+8mL+tUnk
	 yNQe0KWDgTP2Cdho1cIMwCPQ2Kne5W1FyH0hvHc49jpkwHGxwnqe2lY/sJunODaaDievm
	 6u36zRsv18221a/huw5ug4zCtPrFVu7E2NYiqoNHp3gegbkHtta7GO/McPYABwK1wG4h+
	 bE37+5MWcG0jDlGZKYrOjLV4GzE2tc1DoL+2EiDqe8kjw11IAp2E+kG+7NflQcUTduCpc
	 BpJ3i2HApSd6GbP80old7j+31bC47MAezbLnVgEe+VCeap9SueZHpoa/KSnP00W2SNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B36ED1F0156A;
	Mon, 14 Dec 2026 07:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233093;
	bh=315naglYg/iRY2kLy/T9LU1Z3CflQ1k+ViIC1vO+8eA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZYYyiR8Ph4yiXc5A4TdhdRpNf+3SpMhxxujC+4g7F/FaNzHaGjPPiMhoUsgSNao9y
	 WC4Q6ZQSQkuC2L+UsW8eifNyXs87JgxIwZcn0MthZipHOIsq9fxqmD1G5B381ZcNXS
	 NovQm+NMIrj4YQEhlnAQkJFcCLCV/L1Hmh/5CJWZKDjwzUue71oCZvxiN3XrXYu6Zy
	 Fi25wWvilcOIfWeyGkcm7HooEMzbzqjEL0utzAkw+fCZEsq4C/lGES+gguRzDHa57b
	 i/5W/N73KNndPBBgWKzeSKEGfCBOkzfK0hjnent9AGO73p0jfHKLiTT/0mc3t6lXgR
	 EfFU1CbEI8TlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D98053A1B;
	Mon, 14 Dec 2026 07:24:51 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 08:24:44 +0100
Subject: [PATCH 1/2] ceph: return the existing snapdir alias from lookup
 and atomic_open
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
Message-Id: <20261214-ceph-snapdir-reconnect-v1-1-963eef9d7855@clyso.com>
References: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
In-Reply-To: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233087; l=4154;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Y1dMCKvUg2EIcpATdFPP+SmKUEN7D+oOl97Bkd1DF7w=;
 b=dj9DUksA6mVm/FJ/LXPCq0RiK3ZSz+U/3CaTo2EYN+F3jn/zzoSte3cYzupHQM5bE1kThxRLH
 5h/hUDCmS7UBvHaV6438y1CquSeMG5+XFAAivBoSl9bxOEpbHDpShmv
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When the MDS answers a lookup of ".snap" with -ENOENT,
ceph_handle_snapdir() splices the snapdir inode with d_splice_alias().
If that inode already has an alias, for example a disconnected dentry
that open_by_handle_at() or nfsd got from ceph_fh_to_dentry(),
d_splice_alias() moves that alias into place and returns it with a
reference.

Neither caller uses it correctly:

 - ceph_lookup() passes the alias to ceph_finish_lookup(), which sees
   that it differs from req->r_dentry and returns
   dget(req->r_dentry), the negative dentry the VFS handed in.  The
   alias reference is leaked and the caller gets the wrong dentry: a
   stat() of dir/.snap racing with the decode of its file handle fails
   with -ENOENT, and on a fresh mount exportfs reconnect_one() fails
   with -ESTALE.  The leaked reference makes umount complain
   "Dentry ... {n=.snap} still in use" and hit the BUG in
   generic_shutdown_super().

 - ceph_atomic_open() opens the alias with finish_open(); the VFS takes
   its own reference to the opened dentry, so the one returned by
   d_splice_alias() is leaked as well.

Return the alias from ceph_lookup(), and pass it to finish_no_open()
from ceph_atomic_open(), so that the VFS gets the reference that
d_splice_alias() returned.

Reproducer: take a file handle of dir/.snap with name_to_handle_at(),
open_by_handle_at() it on a fresh mount, then umount.  Before this
change open_by_handle_at() fails with ESTALE and umount BUGs; with it
the handle opens and umount is clean.  An NFS client that keeps the
handle of dir/.snap while the exported CephFS is remounted on the
server leaks the dentry the same way through nfsd.

Tested on a KASAN build of ceph-client testing against a vstart
cluster, each case on a fresh mount, without -> with this patch:

  case                                   without        with
  open_by_handle_at(dir/.snap)           ESTALE, BUG    ok, clean
  stat(dir/.snap) during that decode     ENOENT, BUG    ok, clean
  open(dir/.snap) during that decode     ok, BUG        ok, clean
  NFSv4.2 client across a server         ok, BUG        ok, clean
  remount (nfsd decodes .snap cold)

"BUG" is the leaked .snap dentry found at umount.  The two "during
that decode" cases widened the window with a test-only msleep() in
ceph_get_parent(); the logs show the alias returned on both paths.

Fixes: aa60cfc3f7ee ("ceph: don't use d_add in ceph_handle_snapdir")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/dir.c  | 10 +++++++++-
 fs/ceph/file.c | 13 ++++++++++---
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..d911ad0591ab 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -891,8 +891,16 @@ static struct dentry *ceph_lookup(struct inode *dir, struct dentry *dentry,
 		res = ceph_handle_snapdir(req, dentry);
 		if (IS_ERR(res)) {
 			err = PTR_ERR(res);
+		} else if (res != dentry) {
+			/*
+			 * The snapdir inode already had an alias, which
+			 * d_splice_alias() returned with a reference: hand
+			 * that one to the VFS, not req->r_dentry.
+			 */
+			ceph_mdsc_put_request(req);
+			doutc(cl, "result=%p (snapdir alias)\n", res);
+			return res;
 		} else {
-			dentry = res;
 			err = 0;
 		}
 	}
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..3a5450170539 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -963,9 +963,16 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 	new_inode = NULL;
 	err = ceph_mdsc_do_request(mdsc, (flags & O_CREAT) ? dir : NULL, req);
 	if (err == -ENOENT) {
-		dentry = ceph_handle_snapdir(req, dentry);
-		if (IS_ERR(dentry)) {
-			err = PTR_ERR(dentry);
+		struct dentry *res = ceph_handle_snapdir(req, dentry);
+
+		if (IS_ERR(res)) {
+			err = PTR_ERR(res);
+			goto out_req;
+		}
+		if (res != dentry) {
+			/* existing snapdir alias: make the vfs use it */
+			doutc(cl, "finish_no_open on snapdir alias %p\n", res);
+			err = finish_no_open(file, res);
 			goto out_req;
 		}
 		err = 0;

-- 
2.53.0


