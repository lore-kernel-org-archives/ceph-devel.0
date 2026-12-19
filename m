Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797670539;
	b=16gQCgpVrejXWWdMb3KGjX527kRTXdpCYaieN4Zk0ZPgA4uHjjegvdrV9HVG8b+aEINH
	 DkqCDhMnsOEATOsR627yImyPP0nV8Jp8IUkys0E1Vn3Vx4biW/L+GtWIrV/sCiwWVzX1M
	 Mg1bz8ra+R7GpanmRwy4vMoY9UYiifeRt8l9Eta7widWreLPlG5wqYG40nL0rtKgo77UT
	 tLHWDOiJ9CjxdY/yYNlV5qMocEW4W9gS4mhjNC0AGMGEBYQHJuZt8LH5YnnA1eoiorQvf
	 RVK9BHj3pEFhc1DI14f6DI3xNx6J4GpvjQbLmjE0gaLPyITnWoX7kXMw4V3cB/oMI9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670539;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iyQSuWMEmNCpfEoynLCWGoUvGi74V3Hhdai+x3fQ+Bg=;
	b=X8FvBU5jl06vt+0fFvVHcHMu+b+yQY1Wps4L30LT6BPvm8+6M3rCh667n1tncdepVE5a
	 9LGKJYCnrE8kejTiuBwBlVx3F/gwklohWPWz26iSUDP7XP/X/UskPKI2BtV0DgOti1/pk
	 vYJx1IN5+zPHN0KuTuI/tyovuPEdxnuljN6Exn4hmuR/2P0Atsiduu9cTgCvCl4T40k+d
	 kGQxaiZtXOoG/znWgE5c2MzY6nnMAJXvZ1KXOlMGgqTb1v3VsWYIUSE2HY+x+plf1ScMa
	 E4jJM4ozxByULBZwEiJWB7SkCJvkgi/PbWXQjI9Bw4J2o6BVDj4ynjrAG2Tigjt64LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4ksfoQ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AFE606A32F;
	Sat, 19 Dec 2026 08:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4ksfoQ5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797670539;
	b=StA6M15gfA+osqXuSv1o0YN+t6qdQ0j2gt7Fh1r8MytVbShR2TOzkqEugLXQPBB1x0nT
	 ZfdD/eKoF4r7mn2eHNMaYxRvfb0s2gOJSRXdqVXilW0QzC8zXpm0RaOvfnkWmNJ+z5zOY
	 7uXpo5qFBwfd7uTSHIFLoVo7RHcPz/RchqKqUBLy5kqPGxHv+L0V2Su7CjpfIgsH8vh4s
	 XhzL08bvyjDPKPLSaenZ2zAilb8rdkn2mc/Pco0BN1AmTXsXnwH8z3HCQ4O/cqCltp12k
	 XlPnpJQfAKSN8YaeSYOjvsAo7q0yIo22J/v5EUhXusJWJypZ+SVMd0PA/c84s9jTcyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797670539;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iyQSuWMEmNCpfEoynLCWGoUvGi74V3Hhdai+x3fQ+Bg=;
	b=QV7PHTUPxDjs2knwZnIf1w83Py2N7Q1rrMQeu1IetHRlZrX/bds7EW6WD/wsqn1sVnhT
	 WNmYIJa7DIDyY+ixyaLst28JAd5fRXNmFcPCLvMusZkCyJ6T9rOOeDH0jmh5+oIDmgOTo
	 WoFxi6bPpjipr4gLBZWktl+kN1WU4wzjnXP6NbY3gLFkl/C1fpA/BeM5hgiouSIpL2N1O
	 uNzeR12ogAugLq/boZ99nEP1cE6Fc9PISih6cMZ5p5tfswV16EyVIVQ//gJ07BEn4vts6
	 vWNvaXseit5BwhTSr1PknHvHZeFiWXlawgUkWHkRw4DA7G9ZB3I1ww1TvUZiar/gDWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CD771F000D9;
	Sat, 19 Dec 2026 08:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670539;
	bh=iyQSuWMEmNCpfEoynLCWGoUvGi74V3Hhdai+x3fQ+Bg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g4ksfoQ5MP5efnNoufwTh/cXKMRGsHmVsIReTgqX5O7hWA1SpbIoeX5QJiA1FpSc+
	 qJrOSjhEf0igSAb4P41blTSXqBzrZOKGMltDpYBu+CdkEMn1UNGZdIlkbUjAaTeB86
	 WPi1GZzSm5JbXtl3lZiX8PeUU/rvl9TuJZettVFQ1sSpWHLV+JS3VwIzueX1nx51HG
	 f9fgDc4xp3gDa6q+y77todAJXvy2sHp72l25V2j4e5ae3+bXLqLsZ7/IsRbEHYqpJ0
	 ptvfF239m+unXyjbBYN5e81ngsIRDKW4epBcmmfzR60tvpVOcMr0n9iv70DNUfkgQU
	 kf4TUpgY3rV9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A36A75577E;
	Sat, 19 Dec 2026 08:55:37 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v5 0/5] libceph: support pg_upmap_primary (the read
 balancer)
Date: Sat, 19 Dec 2026 09:55:10 +0100
Message-Id: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwY7CIBQF0F8xrGUCD1rRlf9hXMADphhrCWhjY
 /rvA85iGhfNLG9y37nvRbJLwWVy2LxIcmPIYbiV0Gw3BDt9+3Y02JIJMGg5F4waSa/BoIsdfcR
 eRxpT6HWa6N7j3hptVNsAKecxOR+eb/p0/s35YS4O79WrjS7k+5Cm9/bIa+8fMyOnjILcGaaFB
 cfFEa9THr5w6EmdGeEPAiZWICiQ0ryx4HEnuPqExALiax+JCllmnPW8lcZ/QnIJyRVIFkgrzVg
 DgArtEprn+QeAJn17rQEAAA==
X-Change-ID: 20261130-b4-libceph-upmap-primary-9fc9dbab8652
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797670534; l=6746;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=GG9i1ncKZVFWckiZoD1Sl6cgXMixP/8kIBk01ZShAlI=;
 b=zwf5xpxS20j8dPGlUgzBRxyqHSugF9CbFYuuoXOXmDS1H1xJJ9H8irZLZQlfsBjSDNGoDgzTN
 +GcH9cfKCZLDNF5IhQANEDzaZmmJPXVrsPUJikRTyKtn+CGcXeBt2Qm
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Since reef, the mgr read balancer ("ceph balancer mode read" or
"upmap-read") and "ceph osd pg-upmap-primary" choose the primary of
each PG explicitly, so that reads, which normally go to the primary,
are spread evenly over the OSDs.

Kernel clients cannot take part today.  libceph does not decode
pg_upmap_primary and does not advertise SERVER_REEF, the feature the
monitors require from every client once the OSDMap holds such an
entry.  So "ceph osd set-require-min-compat-client reef" is refused
while kernel clients are connected, and a kernel client can neither
mount CephFS nor map an rbd image on a cluster that already uses the
read balancer:

  libceph: RADOS feature set mismatch: server's required > my supported 0x2f018fb87aa4aafe, missing 0x80000000
  libceph: mon0 (2)127.0.0.1:17300 missing required protocol features

Patches 1 to 3 fix older libceph problems that a changing primary
makes easier to hit.  Patch 1 resends a balanced or localized read on
any new interval, as the replica drops it otherwise, also when only
the up set changes.  Patch 2 keeps osdmap_set_max_osd() from leaving
the OSD arrays shorter than max_osd on -ENOMEM.  Patch 3 asks for a
full map when an incremental fails to apply half way, instead of
routing requests with the half updated map or taking a pool missing
from it as deleted.  Patch 4 decodes the mappings from full and
incremental maps and applies them the way OSDMap::_apply_upmap() does.
Patch 5 advertises SERVER_REEF, which towards clients only selects the
OSDMap encodings that carry pg_upmap_primary.

Tested with the series applied to a 7.2-based tree, built as the
libceph, ceph and rbd modules, against a 3-OSD tentacle cluster:
CephFS mounts and rbd maps work with the read balancer on, the
kernel's pg_upmap_primary entries follow the cluster through full and
incremental maps, and all I/O of a PG goes to the chosen primary.
Without entries, krbd fio and an IO500 run show no difference from the
unpatched modules.  The read balancer numbers are in patch 5.

---
Changes in v5:
- Patch 3: handle_backoff_unblock() does not resend a paused request
  other than a linger one (Alex).  A krbd overwrite with abort_on_full
  to a pool over quota, queued while the map was invalid, reached the
  OSD at an UNBLOCK and succeeded instead of getting ENOSPC; requests
  paused by an epoch barrier or by the pause or full flags were sent
  there too.  The map that unpauses them resends them.
- Patch 3: ceph_write_iter() looks at osdmap_invalid without
  osdc->lock first, and takes the lock for the FULL flags only while
  the map is invalid.
- Patches 1, 2, 4 and 5 are unchanged.
- Rebased onto the current testing branch; patch 3 now sits next to
  the sparse read check in __submit_request().
- Link to v4: https://patch.msgid.link/20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com

Changes in v4:
- Patch 1: also resend a replica read when only the peering
  constraints of a stretch pool change (Alex).  They are now decoded
  from pg_pool_t and compared in ceph_is_new_interval(); the monitor
  does not bump the force resend epoch on "ceph osd pool stretch set".
- Patch 3: ceph_osdc_wait_map_valid() keeps the result of the wait in
  a long (Alex).  In v3 ceph_wait_for_latest_osdmap() returned -1
  after a wait without a timeout, so rbd failed to break the lock of a
  dead client after blocklisting it.
- Patch 3: ceph_write_iter() no longer fails a write on the FULL
  flags of an invalid map (Alex).  If they say full, it waits for the
  full map, before taking the inode lock and for up to mount_timeout,
  and goes on without the check if none came;
  ceph_osdc_abort_requests() ends the wait.
- Patch 3: ceph_wait_for_latest_osdmap() waits for the full map only
  for what is left of its timeout.
- Patch 1: the new pg_pool_t fields are decoded within the pool's own
  length.
- Patch 4 only names an unused parameter __unused; patches 2 and 5 are
  unchanged.
- Link to v3: https://patch.msgid.link/20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com

Changes in v3:
- New patch 2: osdmap_set_max_osd() allocates all four arrays before
  it changes the map, so that -ENOMEM does not leave them shorter than
  max_osd (found while reviewing patch 3, older than this series).
- Patch 3 (v2 patch 2): while the map is invalid, do not take a pool
  missing from it as deleted (Alex).  The pool checks wait for the
  full map, kick_requests() links a request whose pool is missing to
  the homeless OSD so it is scanned again,
  ceph_wait_for_latest_osdmap() waits for the full map, and
  calc_target() forgets the acting set of a target whose pool is
  missing.  Without this, I/O to an existing pool whose new_pools
  entry failed to decode got ENOENT: reads returned zeroes, writes
  failed and the rbd header watch was lost.
- Patch 3: also while the map is invalid, do not take an older full
  map, do not tell monc that the map is up to date, and do not fail
  writes with abort_on_full on FULL flags of the invalid map.
- Patches 4 and 5 are v2 patches 3 and 4, unchanged.
- Rebased onto the current testing branch.
- Link to v2: https://patch.msgid.link/20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com

Changes in v2:
- New patch 1: resend replica reads on a new interval, also when the
  acting set does not change (Alex).
- New patch 2: get a full osdmap after failing to apply an
  incremental, instead of keeping a partially applied map (Alex).
- Patches 3 and 4 are v1 patches 1 and 2; patch 3 only tab-aligns a
  comment in osdmap.h.
- Link to v1: https://patch.msgid.link/20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com

---
Xiubo Li (5):
      libceph: resend replica reads on a new interval
      libceph: don't leave the OSD arrays half resized on -ENOMEM
      libceph: get a full osdmap after failing to apply an incremental
      libceph: decode and apply pg_upmap_primary mappings
      libceph: advertise SERVER_REEF

 fs/ceph/file.c                     |  32 ++++++-
 include/linux/ceph/ceph_features.h |   4 +-
 include/linux/ceph/osd_client.h    |   4 +
 include/linux/ceph/osdmap.h        |  18 ++++
 net/ceph/ceph_common.c             |  29 +++++-
 net/ceph/debugfs.c                 |  12 ++-
 net/ceph/osd_client.c              | 188 +++++++++++++++++++++++++++++++------
 net/ceph/osdmap.c                  | 175 +++++++++++++++++++++++++++++++---
 8 files changed, 415 insertions(+), 47 deletions(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261130-b4-libceph-upmap-primary-9fc9dbab8652

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


