Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468226;
	b=Mpa0V8T+jnUKFfaXHAkEVDn7oaGmsxacInvqjgdXXjz1tjjgUWV85b870/5lS7xh2oPQ
	 hkBqiA9KAtfThUI3cYaHtxyaBmw03DUxzMV+f19Yh5G1QrTtMuQTCRganMlo4MXdHojd+
	 h1sr9SPDxa5yp0lybHrTVZl7Wwp+wvQtnxACrZYMNgVOj8gTskXnTwj4l2IeaPV/DjrGl
	 167EkhlHM3fnv4ZUMEjK6nFs/vrwVl9B4pPIWWlF6kXMSw8y3Dtr5FYhcYBEWTrVHucpq
	 LB37wBXVxfmcpCrZiVRnE+ARqM0HDlWoEYf1eGqb0pIJZ/cCZUCeN/K6ETpaeDgKd/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468226;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zyMDZQ9pkW7NHZ/mqb6WA1YhkyDYgMuIFpItWfNRmN8=;
	b=jzRqRr2o+KF2CFkzpFxdoITPGn9csR3DQjBcI8pHAC+x1Ks14kL98mjhz01BMPa6hGJM
	 qjmftKKqmATnlTEAp1GWJJ983ojim4quqhEowwqJ5VXO/XexoYySTAQWOU92TErnC25zR
	 osgMAmRnrS2458LkpUHFJHRPU3R/5eDN+p/TIN7FCUu6WTOO9ySPmUBgE3pbyHI620y+B
	 4DwHw+cw8MU2FwLdjX2UggakZAziBkl4ovPGzMfrV80aFH2dEa4unBp9rYK1W693jHjI2
	 PHFNAVT6pKegY/JrwaW5djakhpRJG+FaMPnR28qs/N1cJN5HNJZR6OFD0ygkMXUgDyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScAQbHC9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E342606A322;
	Sat,  5 Dec 2026 10:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScAQbHC9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796468226;
	b=WfOPJgKSk6rPLq91FfQ6q7pyOGB31M5N11a4TU1peRffmZ0YLNd+IzQ/vCzinE8oRscK
	 kNGKQUAJ42oOFehpcA19vQR+il4EXotNMQSHUJ9Ds4TPOzrUfH8DTriC6QW7Q8DTrz1nt
	 kJk0AGB1A3UNreM6LjwcvFJ40IF+qVJpef/CjJP611d/dX5XAX2gAuhu5cLpyl4uxdSMz
	 6xzDEsHBpoonBpzK93nvJqYFNXoP0dy6IhUdlhxbLqlb/fFHIa7xpwRhWX/Bj71psfO2c
	 fqU127RsDKpRLKfb95T3Ygyrl2MDjfzhhk5VkSRv47bF5MXehCe6z1j+KdrYF4zMAJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796468226;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zyMDZQ9pkW7NHZ/mqb6WA1YhkyDYgMuIFpItWfNRmN8=;
	b=Z2e9166ETHX8njP4rXW1+ftOV1vSr6WwJJWWDJo3yUZST4BLLdsRd2D0HyXbwwQgnijM
	 XjHUMoXQ88JezY/9kSRkUTCiIr7uDpbkh6RXKmffvPeO/PJCBYRs1yg+IIVbARyPEdlsc
	 2YqwuNnY1qsjbqmcsV4QX67yodTOdzyexq68f38/EZr2a1K5NVxOsWNCJotR8zcCnTB6N
	 mhnMVYfC+89FQh7vIah6nzOETmJv8E38HY8pcZwVqeem2wQvgIpu/kTuJJ1fzvv5CbT0b
	 X1WGNKAw9sWNliScbHAuwlWg71rjfAe9QKaFRjfAtLvQDLFC4lWVQjFVi8gT0RhFupg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B45E51F00936;
	Sat,  5 Dec 2026 10:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468226;
	bh=zyMDZQ9pkW7NHZ/mqb6WA1YhkyDYgMuIFpItWfNRmN8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ScAQbHC9J3oHdRiZ0RYPbG2MXhi5dOE4HEdMMkXMPHH/JL8LtHKAKxTFG1w+9DotO
	 OBmDt873nB1Ya4LuD7EcoJISY5MOb04vWc+vIHA4SgC8+U0pGLjGVzrlXHSaIKlyId
	 LebbMLimQ7phMdhMBN/k9gFiQyKpFFkGQ9fHg3xpLEqlF+pW8nl5IBJJv9r+ZbDouE
	 96bnoVyxsQe0VaNA+SpdV8KR8mmy086WAZFs02sC6UWCwa7bA3ian2uomqH0H0DwIC
	 YTYY8P+YCGDIxhZnzY6onXe1lTpsHei6SYFgL5IlgKismyrXsrpDQJ/b1su0S1lPg1
	 q+AgEaOpfY4TQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4837E502D4;
	Sat,  5 Dec 2026 10:57:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/2] ceph: don't let a mapped write overwrite other
 clients' writes
Date: Sat, 05 Dec 2026 11:57:01 +0100
Message-Id: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CQAxFr2K6toYphIgr72FYMKVIjTBkBkcJ4
 e4CHsDlS95/f4YgXiXA5TCDl6hBXb8CHQ/AbdXfBbVeGSih3FCSIcvQYtdVA/YOXRT/9joK2sz
 apjZCNTOs48FLo589fCt/HF72ITxutc1oNYzOT/tzNJv39yQaTDClND8XNi0qKq78nII7seugX
 JblC0FooN/OAAAA
X-Change-ID: 20261204-ceph-mmap-no-overwrite-b4bbfd1e2dcc
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796468223; l=3188;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=erUi732yHwMq1S+FWr6Y18G/53LIGa4tCULBR2WPT90=;
 b=YUxZEhsXk+iya5PX+bBKg0oEZdaqWJGpXyAUSi3k3kCLpD/hyI8wep1p0/bxn3KnkHEUsJwYc
 Eud0WmXrVGzBHxrnMWcc53D+5wCXjLVPJX06MQ+2KIuxRR/2Vhaof/Y
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Alex pointed out in his review of "ceph: only check the caps of a clean
file early after its last close" that a MAP_SHARED store on a client
holding Fw but neither Fb nor Fc (the file in MIX) dirties the whole
folio, so its writeback can overwrite a write another client has
completed.  This happens without that patch as well; this series fixes
it.

Patch 1 adds the CMPEXT OSD op to libceph.  Patch 2 keeps a copy of a
folio dirtied that way, and writes back only the bytes this client
changed: as WRITE ops of just the changed ranges when they are few, or
else as whole runs of folios behind a CMPEXT of the copy, which falls
back to the changed ranges when another client wrote there meanwhile.

Testing, on a vstart cluster with three kernel mounts of one fs (A, B
and C), KASAN and lockdep enabled, 3 rounds, no splats:
- B stores through a shared mapping while C pwrite()s disjoint bytes of
  the same pages: before, C's bytes were lost; now none are.
- B and C store through shared mappings and A pwrite()s, each into its
  own 64-byte stripes, for 30s: every byte is its owner's last write.
- After B's own writeback, B's mapping shows what C wrote afterwards,
  and B's next store does not undo it.
- fsx with a second client holding the file open for writing.

Performance, release config, B storing 8 bytes into K random pages of
a 1 MiB file and calling msync(), 30s per run, median of 3-5
alternating runs, ops/s:

  case                         before    after
  MIX, K=1                       9403     9422   +0.2%
  MIX, K=16                      2072     2089   +0.8%
  MIX + C pwrite()ing, K=1       6677     6765   +1.3%
  MIX + C pwrite()ing, K=16      1513     1502   -0.7%
  B alone (Fb), K=1             11577    12254   (noise, +-10%)
  B alone (Fb), K=16             5289     5275   -0.3%

p50-p95 msync() latency in MIX is up to 40us higher, p99-p99.99 lower.

Link to the patch Alex reviewed: https://patch.msgid.link/20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Patch 2: move the diff run arrays of ceph_write_kept() off the stack,
  into a scratch buffer embedded in the heap-allocated merge batch (or
  allocated for a lone folio), fixing a -Wframe-larger-than warning on
  32-bit arm (1456 -> 568 bytes with KASAN), reported by the kernel test
  robot: https://lore.kernel.org/oe-kbuild-all/20261204215859.a5U1Zloy-lkp@intel.com/
- Link to v1: https://patch.msgid.link/20261204-ceph-mmap-no-overwrite-v1-0-323689b39a29@clyso.com

---
Xiubo Li (2):
      libceph: add the CMPEXT OSD op
      ceph: don't let a mapped write overwrite other clients' writes

 fs/ceph/addr.c             | 773 ++++++++++++++++++++++++++++++++++++++++++---
 fs/ceph/inode.c            |   1 +
 fs/ceph/super.h            |   1 +
 include/linux/ceph/rados.h |   1 +
 net/ceph/osd_client.c      |  10 +-
 5 files changed, 738 insertions(+), 48 deletions(-)
---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261204-ceph-mmap-no-overwrite-b4bbfd1e2dcc

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


