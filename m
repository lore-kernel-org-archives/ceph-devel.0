Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174500;
	b=vLZ4CT7CfblXzHjoscgQo0Xk4JD7UuPZS2R+/TQRCGIlxjC7s3US4JjqquFf4oZnYGVT
	 XAm5Z954hZhN99JFJmQlUz/RA65WiufaGKMvLCWDJ6NWnM+lGmUCKxMRsCM+gBJY6b51M
	 My6Xw6Ex+eFNOulLF/F06nrfPMrT06PXiZToJll3UQiw8i4AluTF8E4/3OAPYnCfzJmQs
	 U2pFteJ+aQLpaDjxg3QlnqbsEMNxjKrLs5TBWeCbii23pJqZ6Q/1nE/n1FVKXbstED3ne
	 M7ZUVoC2awdebIWg9vUkbVNPqBDWWLZH2PFJLMF/izX4VyPgjab4OLZuvGOrEGtsJvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174500;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z3FpExMZbxpxNknEZjQfkZsEZK2QPsB6p4VbkbTWU3g=;
	b=k/hSSg94oDjw/LxJqn5nKAcyLaRPgRK6NX4oNzMOID+RTSInmFtLvHekwuIejtsSrIBi
	 9cHvlcifP3ByNR9hOMrI9I7ht+QBCfweKaJiZvoPfKS/5RS9XQTKpVf1W6mX06ZUY70mu
	 +z3VqfXZ7PXJHPkgGGYUXol4RmC7mAZbgnRnmx96cWwkv0PiLHi7HA+4vg8DIswDY+KWn
	 OCsmsWy/qeuyo8ihv7uLLHpYhcRass1Knc9NjrrAYrAAIdOo0LSVCJk9KCLnNdulPqt1d
	 U9PJdfFgQRy9WalD2/EEf/tSxNIyCNuCKYlfhMg5UZuhNc2rW1+oumk27o5ci3jQk/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNduQjSb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD3C606A687;
	Fri, 25 Dec 2026 04:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNduQjSb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798174500;
	b=WSvVgG25Ul6jIJIlxhGzvMlwVuqIoE/ZFNrWJOZD6C2ef9fp9CMOYbjqvpLBaiI08jKJ
	 4jyrifXPEqDn7phy9HVjMmsbJNTwnU5iDuJidSmab4DcXhzp/Ikn1RVxOAxpnLhO7HH26
	 8iD531z5r9LJqDHHuym8Dfae7LJVPN75LwIQUL1eIcBKgiy/AaKmEXcbLD99GkpyHXdMd
	 kqW113y7UpE8vpGrRVuTJe1hc6634SyJP6Ms2hp248iHWNxHRq07ddn/BM4GtDvF3U2y/
	 ORZweUyMaBQj1/1FwKkoxw+Muc/veJMrb2wl+WvTj/kJDQjMh8ZGyTN3fLUcvs8lLmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798174500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z3FpExMZbxpxNknEZjQfkZsEZK2QPsB6p4VbkbTWU3g=;
	b=ag2FKjH1KqcZn9yMFND6r9QMGqQSrDTIjX0dbXfkqpjOTPgUV1HlUNz84Mxna2GQy1iF
	 WC0xehEPIMgKPudMLiEbV7NcS0yUkUg+amdwDPqGo2lZPBmul/0BVgL73BSdo3tkWj/hJ
	 5xG65Md3tiJRvFSpS7X2crmPeQHSITiVFluMinIpUbHeUEaHmJ5mwrNfsZ2Veuu9gPP3x
	 KuR3d+VmcYdIDrtZNb6DhDad+V9kTq4ZXyB8tUSBESC7Xa1FDDQT3zuX0ZwkaSw8cm+3K
	 iIa/rWZAMwNPLO6Uo91BB3tsxnxAq1oe412qd1+qFmH5nOo1lGWYHp24M7KTCkJXl6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70F951F000E4;
	Fri, 25 Dec 2026 04:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174500;
	bh=Z3FpExMZbxpxNknEZjQfkZsEZK2QPsB6p4VbkbTWU3g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iNduQjSb8AO6vH6hpkPue9ClDfCU2rN9BRad48637jVytmKEQaAxyNTqTmMwOH/kJ
	 MLFT2lcuy30C89uy/qd1ZOgPjtxPqBmxUjinDKK0iNQ5EgeDX9+5Aqtzwtupc6Zpn5
	 Ml+YISflM9paOeY0RRpPdsEZjUw9GCeGhDEz6DD4HW8N+l7l2GlHLZbSFnm1m1Jrjp
	 l4/y7bS/cuTRFn+JR1iXqN9229BJKwD7pc9TTSmLCkjS0LAq9hw4rVk8G7/H+r4+nd
	 X1ZvTZAQ3htqlDuzx6e1n5hcfONXF6+cvpE+KFh6ikZ5LiZbkJx20qiU+hA86y7Wge
	 8kx4JIXKmBFqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC7F757838;
	Fri, 25 Dec 2026 04:54:58 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 05:54:52 +0100
Subject: [PATCH 3/3] ceph: truncate the page cache before resizing the
 fscache cookie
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
Message-Id: <20261225-ceph-eof-page-v1-3-67834e1d1060@clyso.com>
References: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
In-Reply-To: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Max Kellermann <max.kellermann@ionos.com>, 
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798174496; l=2087;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=h5Cri0PldOUGZI8EGHHjee2bX7q/xpVHtJys1vJadw0=;
 b=O6ygdqEP1QROIktj+Au+142ecg1ZcxSRshKeeFhUn3GMRpwoBzepA/sUNnBHsCKdiBDvYpo71
 IR9hkEnar4SC+qsepWEQK7Af5D3E1pY2a4ecYJ1dwgqy84GaBOr6ZHM
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__ceph_do_pending_vmtruncate() shortens the file in the cache first and
truncates the page cache after that.  Folios that are being copied to the
cache at that time, after a read or by writeback, get there after the file
was shortened.  When the file grows again, the old data is read back from
the cache:

  - read 64k at 0 of a file that isn't cached yet
  - ftruncate() to 0, write 64k at 1M, drop the page cache
  - ftruncate() to 2M, read 64k at 0: the data from before the truncate

Truncate the page cache first.  That waits for the copies of the folios
that go away.  Also wait for that of the folio which is cut in the middle.

The above, on a KASAN and lockdep kernel, returned the old data for 16 of
16 files before, and for 0 of 32 with this series.

Fixes: 400e1286c0ec ("ceph: conversion to new fscache API")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c  | 2 ++
 fs/ceph/inode.c | 6 +++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 37b1c34d77af..44307999c4c4 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -325,6 +325,8 @@ static void ceph_invalidate_folio(struct folio *folio, size_t offset,
 			    folio_clear_dirty_for_io(folio))
 				ceph_folio_drop_dirty(inode, folio);
 		}
+		/* the cache may still be getting the bytes that are cut off */
+		folio_wait_private_2(folio); /* [DEPRECATED] */
 		return;
 	}
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ececb401d0c9..5003be04e4f2 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -2459,8 +2459,12 @@ void __ceph_do_pending_vmtruncate(struct inode *inode)
 	      ci->i_truncate_pending, to);
 	spin_unlock(&ci->i_ceph_lock);
 
-	ceph_fscache_resize(inode, to, shrank);
+	/*
+	 * This waits for folios being copied to the cache, so that they don't
+	 * get there after it was resized.
+	 */
 	truncate_pagecache(inode, to);
+	ceph_fscache_resize(inode, to, shrank);
 
 	spin_lock(&ci->i_ceph_lock);
 	if (to == ceph_get_truncate_pagecache_size(ci)) {

-- 
2.53.0


