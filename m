Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016152;
	b=zaTAWE59eXhZO6ATNj8KalINHg8yq0DABF5MZwI4f7XEsMs8504fIGRjL0NHIMnRU724
	 BTcDZ48ytBCAvjChCHg5Du8JrfC7qgcq6+xY31bIbq3Jg2iJyi15NFPeAjuulOJJCWmkT
	 hf6srFf4JPiql3NkFhU2G88HTbMYtIGo0k2KGRLM0O5NNsSd3eyogU4PKFkqtCbJFFFZe
	 uJpzZ/tXCmfjyR/tbKs8LUZI/6CMr+VsZhTM/Vo/dei+R9q5wdKJk+tDg27PhO0pD6+U4
	 R/7AHpsYtnMdltWgTn7VMAWY7dKcNV/7pfdSYDdvquljFDSC6KToL/ZbRlVXH+LIBFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016152;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/gu9PRjaPA//qrcoZH72OQ/1ybvyfAQ6UK0gjyBCEQ=;
	b=5ZQstIzSlTsycAxuemfFziubRdJP708cBrTruQFXV1YJbsOtQcU+26wZRvGktae5RGEC
	 s4OnuTLI5vhC9gQbwNYkVF9CXso+MZNpluT8uvx5fM3z8etmO4bU1lDWWFH2OZ5B914iH
	 0GBz6h2S/iikt2djEw3Evcyp5mCBDLrgsc4JhVYs2sIjIfOiLcIruH/1utu5gfy9amwh5
	 DxL8y+8cQdSvmAYEoDehbtFRo14vTlncnJ5ZMpzcxbkU5ovmLZp6nIvF7nUZxJIkHABZn
	 q8NI1LHDU9YyM/uEEd3+q3HndOCXd0xertW3uwQEKFj84zJwhUmh3+iRzxZHMks6LzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmxaGfAO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3932606A33A;
	Wed, 23 Dec 2026 08:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmxaGfAO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798016151;
	b=q0QVb3F7rVMagh8JyDh7kb1nmUHA9cxDyeqCsIYIJPAjOmX+AgqAnXa8NJx4dP2h+D2f
	 AjVk51Iq/VkrMtd898KrsY8KXNzMVgF16OWiqk/YXzDHyr7y0voyEXRP6E4isE837AmG3
	 icBED0woX5XTT3yyuL3bjoJE4fq7u1+zKB3zb2+UuavpvqRrheErqsKwKYoCYI2ftBP4a
	 B9U9yNVbo6lMLTjbNoHBXzK5AS9l9KuVrJfTURzXtM4P08pCsxXJEq66Y1fnGoPsocE3x
	 lOX2lZEWfWs5SoN+0kRJrYLXC7Tze65FazU2gl5aRYOKkUd1q9Hb5+xpLDkrXK0SmHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/gu9PRjaPA//qrcoZH72OQ/1ybvyfAQ6UK0gjyBCEQ=;
	b=KZvz69a2dWV3GATf9FpdTCb7JTZdhaAUUv/r2svBBolen1Jekd63Jw9UTXVWyvoSovxr
	 bLcOiIf4aFJs/gJ2N10Cy3AIuQ4zys9X1zk+xixqwx4mJCA2sC88Aow3g2mssJiD6pOCd
	 lDVfB2o7wfDPePSKMZVr4ffr2mkJoaNeHZCfs3DMGR/fLKw2TPWU+ZTGnpP1h7xIPx+rM
	 Tkn6FOaAHgHJhUDN8UDF/5L4QsaWDEnNOl4dgbQ37mhS8jhIsMiIHdLPFjcKQqHHjBPdS
	 B7uxwLO6ug3B5OAZjI3uHERDGW4VHtKRvKUZeME04N2H0vAdZtPgVesPld+L7befyxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D25D21F000DA;
	Wed, 23 Dec 2026 08:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016151;
	bh=X/gu9PRjaPA//qrcoZH72OQ/1ybvyfAQ6UK0gjyBCEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mmxaGfAOGmG6NUNtDugm0PtF6AUkCgcUa7AAodagO1gJZnewhLW6VV13rnf4O59R/
	 ooScVdQWel6jZOmWWBz1muYag5Znm0RHmqkSIkKj/wccP8OO8XBRRgDDJ18R1gc+bN
	 4ZCRnZMw0UmWquKQdeShV09KdXvGo7aXoVpI7Nq5FJGWEyS/ZYIBlUjdx/Mi3yeFMm
	 pEfpGBBASVA1V2CKJ1Nf8xCGdoso3LWCjUK/LF/B0wF6ZIw1n9oxS/ueJkNeMXvLqG
	 0GudNd+weQvC2shIhJFOIJ9LuueYLvR3hjbzMh3vT2JPWIZzV9d7StH35IhE6gqmFZ
	 3sSo+Xi2HB4rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FAB256EBA;
	Wed, 23 Dec 2026 08:55:50 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 23 Dec 2026 09:55:40 +0100
Subject: [PATCH v3 1/2] ceph: handle a NULL oldest snap context in
 writeback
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
Message-Id: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-1-40b4e2512a43@clyso.com>
References: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-0-40b4e2512a43@clyso.com>
In-Reply-To: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-0-40b4e2512a43@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>, Sage Weil <sage@newdream.net>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016148; l=5383;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=5SUgxNdJSLjy5KaPshzE1N7XV2blaUk1AdoUXHWSvrg=;
 b=aEqskQOWN+PxAymqWCaNenoKDFrV2YbsVBwiPQc2C4xrXgVZB+b6hfAtMwFRObLzDILR+Kt8P
 F93C2AHc03eBsPEcO+pVd13B9pbfbnXYLP5f0Q7Pof0qhojSQ10eNYp
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

get_oldest_context() returns NULL when the inode has no dirty capsnaps
and no head writeback references.  That is a legal return value that
context_is_writeable_or_written() handles explicitly, but
ceph_find_incompatible() and write_folio_nounlock() dereference the
returned pointer without checking:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  #PF: supervisor read access in kernel mode
  ...
  RIP: 0010:ceph_find_incompatible+0x75/0x1d0 [ceph]

Skip the sequence comparison when there is no oldest context: with no
dirty accounting there is nothing for the folio's snap context to
conflict with and the folio is writable.  In write_folio_nounlock()
also fill the writeback ctl with the inode's current size and truncate
state in that case, since get_oldest_context() only fills it on the
capsnap and head paths and the uninitialized ctl would otherwise be
used for the EOF check and the OSD request.  Read the truncate state
under i_ceph_lock, as get_oldest_context() does, so that a racing
ceph_fill_file_size() cannot pair a new truncate_seq with an old
truncate_size.

Such folios are left behind by a session loss: ceph_purge_inode_cap()
removes all cap_snaps of the inode, but the dirty folios referencing
their snap contexts survive in the page cache.  With the NULL
dereference gone, a later write to one of them writes it back from
ceph_find_incompatible().  Once the session has reconnected and the
inode has a new auth cap, ceph_put_wrbuffer_cap_refs() then finds no
cap_snap for the folio and trips WARN_ON_ONCE(ci->i_auth_cap); so it
does when such a folio is truncated or invalidated, or when its
writeback was in flight across the purge.
Nothing is left to account for in that case: drop the warning.
ceph_writepages_start() still never writes such folios back, as it only
writes the folios of the oldest context with dirty data.

Tested on a KASAN kernel against a vstart cluster (1 active and 2
standby MDS).  Orphaned folios were made by evicting the client
without blocklisting it while a cap_snap still had dirty pages, then
one of them was written to:

  base:        NULL pointer dereference in ceph_find_incompatible()
  this patch:  the write succeeds and writes the folio back, its
               writeback finds no cap_snap, no warning

Fixes: a6d37ccdd240 ("ceph: remove the capsnaps when removing caps")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c | 21 +++++++++++++++++++--
 fs/ceph/caps.c | 13 ++++++++++---
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..70710bfb1960 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1089,7 +1089,7 @@ static int write_folio_nounlock(struct folio *folio,
 		return 0;
 	}
 	oldest = get_oldest_context(inode, &ceph_wbc, snapc);
-	if (snapc->seq > oldest->seq) {
+	if (oldest && snapc->seq > oldest->seq) {
 		doutc(cl, "%llx.%llx folio %p snapc %p not writeable - noop\n",
 		      ceph_vinop(inode), folio, snapc);
 		/* we should only noop if called by kswapd */
@@ -1100,6 +1100,23 @@ static int write_folio_nounlock(struct folio *folio,
 	}
 	ceph_put_snap_context(oldest);
 
+	if (!oldest) {
+		/*
+		 * No dirty capsnap and no head writeback refs: there is
+		 * nothing to conflict with and the folio is writable.
+		 * Fill in the ctl as for the head context, since
+		 * get_oldest_context() only does so on the capsnap and
+		 * head paths.
+		 */
+		spin_lock(&ci->i_ceph_lock);
+		ceph_wbc.i_size = i_size_read(inode);
+		ceph_wbc.truncate_size = ci->i_truncate_size;
+		ceph_wbc.truncate_seq = ci->i_truncate_seq;
+		spin_unlock(&ci->i_ceph_lock);
+		ceph_wbc.size_stable = false;
+		ceph_wbc.head_snapc = true;
+	}
+
 	/* is this a partial page at end of file? */
 	if (page_off >= ceph_wbc.i_size) {
 		doutc(cl, "%llx.%llx folio at %lu beyond eof %llu\n",
@@ -2308,7 +2325,7 @@ ceph_find_incompatible(struct folio *folio)
 		 * context!  is it writeable now?
 		 */
 		oldest = get_oldest_context(inode, NULL, NULL);
-		if (snapc->seq > oldest->seq) {
+		if (oldest && snapc->seq > oldest->seq) {
 			/* not writeable -- return it for the caller to deal with */
 			ceph_put_snap_context(oldest);
 			doutc(cl, " %llx.%llx folio %p snapc %p not current or oldest\n",
diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..748bcb69469e 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -3667,10 +3667,17 @@ void ceph_put_wrbuffer_cap_refs(struct ceph_inode_info *ci, int nr,
 
 		if (!capsnap) {
 			/*
-			 * The capsnap should already be removed when removing
-			 * auth cap in the case of a forced unmount.
+			 * The cap_snap may be gone even though the auth cap
+			 * is present: a session loss removes all cap_snaps
+			 * (ceph_purge_inode_cap()), but the dirty folios
+			 * referencing their contexts can survive in the
+			 * page cache.  Once the session reconnects and the
+			 * inode gets a new auth cap, those folios write
+			 * back and no longer find a matching cap_snap
+			 * here.  There is nothing left to account for.
 			 */
-			WARN_ON_ONCE(ci->i_auth_cap);
+			doutc(cl, "%p %llx.%llx snapc %p no cap_snap\n",
+			      inode, ceph_vinop(inode), snapc);
 			goto unlock;
 		}
 

-- 
2.53.0


