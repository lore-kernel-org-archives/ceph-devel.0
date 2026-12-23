Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016151;
	b=MwzBMbFnRTwVvImdVgAgYaifq/iTXnHmk6k0gp76B80V5rArLdu3rEZMmdL1iVukpgc0
	 uLMaHXuXTb5W0XVdRG+ZWJXMweFRWyfvNtpSRjp8IWsl6sRMfDcJYYf01ayz8kRXa7Y2+
	 cAqWsvdKUwIGuHDnVnYBfHYma/rdbmfIhGNlq7sTfaFLg8/chyyZS4+YyYWOMrxhxKyJd
	 QNJocCPkMqgxO7EKcGashJwUyQH7ByCi/HI6ZXoCXWYFiCGiZmn7J0u1R8YH7ORzxmjmT
	 j9nMaCqS2RU3b/7Q2r3KFJApo1j6sDyHsL1Xlez+alsx7M0Km67NGW0OP4EeNpRgZqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016151;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OZLB+N1BO89S14ORyXDILinkmuuO2OzToJZrngPZgBc=;
	b=jeTqlwOrLE4/ENMf/zmOLb/UYPfJaE3whPJESSQEyUMG3v8mR34o8wXec+l4yh4oWkfi
	 4clPf5PDWQ5ut5nhEYjaspnh8DK1QIJIF1H3hNQHIvPceErGRHekWhk1k2klJkmBSshCN
	 RFp6sfznjj8N+bQHkTxcQTkXsj1+ONofpIzEmHCZ59BXr4Vf6uDBHGIBpNdfZbr1RRNMP
	 On+mugTLfDjtkJA/wnbKW9Dhs5zWKExLnRiKpm2kDPViQW+6CFXFwsKS0gwwLNmzdbkyq
	 qKzQkczdL3KATk6yG7q3yp9y6BV715NbYHMb5RnU1LpeH8IpfBEB1WWX6663nBatKkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmlL9F+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFE4606A31A;
	Wed, 23 Dec 2026 08:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmlL9F+n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798016151;
	b=RsgQy8OIIHnjn+5oOjCB9rgnRIzBY5YQpw68JHNUqz6HmjZqPiH0NF3TfR2mjH06FC/F
	 nvOVkQF3O1MUjfJSy/yIQ50D/HtE8i1FXoxcgfAiC+ioxZJbneKXhuaIX2BLFzEOfTKt5
	 kEfVmMRGNZUeGYexk7GeaKPeKTg73darrWKqeKpIMvdpULlUmyR5AEBlD69IQcLRM7ctU
	 sLrP7Y4y7RUnq+TWdAeJWNn0BHab9xGBubGLDVjWj6/XNt891FaF26WK2EX8UgUZ7YUkt
	 vSJcs+Ug4gjoZVglcIaMAqmOIyzvOqGZnX/qWkTRL22NYTQGAx6kpr48lAhUR1F63Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016151;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OZLB+N1BO89S14ORyXDILinkmuuO2OzToJZrngPZgBc=;
	b=PAPB9NBiV3QAiPNr4tA8tCNuZGn4v74ldfppUyQ3i8powUxp0kacwhth6/XEhU+Wh4TD
	 eUkjebqpziXEcfUarGlzAkJj4h544lCviF/AEBinNIOynb6mMW0tOb92EWOCsldGuT4HY
	 r0QboeSIhhwDNeoMGZFa3q57SmrApwJ7YHzNY/a+e5qWEH+6iOoysLVVhPa50fqcyBhNT
	 TShE9grDxdIyETQXWsTmqSDY/RUhxr6J8NXVFrRJ2GtHIqVcV0Zr7Iz92YvVSxkdQs8bP
	 VrIPF1zF3nMGQ9LlkDMKyqZqfyaK7gOroQBwbj1UCSR/6OdlHgqZj7W9y8x7WXRycqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9F631F000D9;
	Wed, 23 Dec 2026 08:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016151;
	bh=OZLB+N1BO89S14ORyXDILinkmuuO2OzToJZrngPZgBc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dmlL9F+nADS7bmLgou3PU5vO0cnHY631LfJ0Z+l68FWb+ZFRXcn4T//1FalfcDejI
	 +zkafuFc5ZYxFHvlHSDxaEqVgt3JPQXVQ0V+w1DwqVU0YbGCIkt0TliWnk2RcYDyev
	 GwQkp7hkKXj4251rkpU5q253+xXeixyuiCXY7BTCcpFU1SAa5tTorjC7F4WZ52RiX7
	 0o+oxVebSjNNpxuaO8GkwUX7KNidPYH1GW42g0C9T/8dSsV4yL4KBPuIDoKoEjYFZr
	 4jiIbChwbYiQsOPMI7g/Sfw9nAa+QJjkmZQfF0s63hdIT47r89P3CmYp0/NEYrgyQ4
	 h9UYDt94ODFLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1984B56EAA;
	Wed, 23 Dec 2026 08:55:50 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v3 0/2] ceph: handle a NULL oldest snap context in
 writeback
Date: Wed, 23 Dec 2026 09:55:39 +0100
Message-Id: <20261223-b4-ceph-fix-null-oldest-snapc-new-v3-0-40b4e2512a43@clyso.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBQFr0K69pu2Vtq68h7GBZSP1GBLKKCEc
 HcLxoQly0leZt5EArYWA7kkE2lxsMF6F+F0SIipMvdAsEVkwilPqeIScgEGmwpK+wHX1zX4usD
 QQXBZY8DhG1KpFOZSoKCMRE/TYhyvjdv9x6HPn2i6RbwsKhs6347riYEtu39P7egNDBgUBcWzZ
 FKXGq+mHoM/Gv8iS2/gW6PeY+RAQbIyF1kmtE7V1jjP8xeUCl4sNgEAAA==
X-Change-ID: 20260827-b4-ceph-fix-null-oldest-snapc-new-6788eb74e401
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>, Sage Weil <sage@newdream.net>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016148; l=2961;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=e9y+h/Vh+U51NZmFRbYIlak4I9f5E6zfwbjmxZ2gwmA=;
 b=onO5K/f1lkEnBWp3Ozw6xfkEILOSvD+rE9PGHdO6s/iZVVQoe3Jvo3qLeEQUPX61jxfObUh26
 28ZRw4uGctTCduYLIn3Ad5lZmSuJrDPDk7yZ/krVw/iMD2Q/NVrJ9ZH
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A session loss makes ceph_purge_inode_cap() remove all cap_snaps of an
inode, while the dirty folios referencing their snap contexts stay in
the page cache and their refs stay in i_wrbuffer_ref.  Two places
cannot cope with such orphaned folios:

1/2: get_oldest_context() returns NULL once no cap_snap and no head
     ref is left, and ceph_find_incompatible() and
     write_folio_nounlock() dereference it.  A write into an orphaned
     folio oopses in ceph_find_incompatible().

2/2: the flush loop in __ceph_do_pending_vmtruncate() waits for refs
     that no flush can drain and spins forever holding
     i_truncate_mutex.

Not addressed here (pre-existing, unchanged by this series): orphaned
folios below the new size of a truncate stay dirty and keep Fb/Fc in
use until they are written over or the inode is evicted, since
ceph_writepages_start() never writes them back.

---
Changes in v3:
- [2/2] Keep flushing and retrying while any cap_snap still has dirty
  pages, and skip the flush only when none has (Alex).  v2 skipped as
  soon as the refs exceeded the cap_snaps' dirty pages, which drops the
  unwritten folios of a live cap_snap when orphaned refs are present:
  with test injection, v2 lost all 4 pages of the snapshot (0/16384
  bytes), v3 keeps them (16384/16384).
- [2/2] Fixes: a6d37ccdd240 ("ceph: remove the capsnaps when removing
  caps"), which made orphaned refs possible (was 355da1eb7a1f).
- [1/2] Fixes: a6d37ccdd240 as well (was 80e755fedebc): a NULL oldest
  context for a folio with a non-head snap context needs orphaned refs.
- [1/2] Read the truncate state under i_ceph_lock when filling the ctl
  for a NULL oldest context.
- Both: commit messages describe the removed WARN, the residual
  orphaned folios and the test results.
- Rebased onto the current testing branch.
- Link to v2: https://patch.msgid.link/20260829-b4-ceph-fix-null-oldest-snapc-new-v2-0-71fb4aa49968@clyso.com

Changes in v2:
- [1/2] Folded the missing-cap_snap tolerance in
  ceph_put_wrbuffer_cap_refs() into this patch.  The addr.c part is
  unchanged.
- [2/2] New patch: skip the vmtruncate flush when the dirty refs
  cannot be drained (reproduced under double-MDS-fail stress: a
  kworker looped for ~10 hours).
- Both patches carry Cc: stable.
- Link to v1: https://patch.msgid.link/20260828-b4-ceph-fix-null-oldest-snapc-new-v1-1-dd0e57179f9e@clyso.com

---
Xiubo Li (2):
      ceph: handle a NULL oldest snap context in writeback
      ceph: don't wait forever for undrainable dirty refs in vmtruncate

 fs/ceph/addr.c  | 21 +++++++++++++++++++--
 fs/ceph/caps.c  | 13 ++++++++++---
 fs/ceph/inode.c | 41 +++++++++++++++++++++++++++++++++++------
 3 files changed, 64 insertions(+), 11 deletions(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20260827-b4-ceph-fix-null-oldest-snapc-new-6788eb74e401

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


