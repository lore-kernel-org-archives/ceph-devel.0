Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798863884;
	b=kACCf9nNUuuFvOT9g1pm5TOWVV5zwdlLwpiOSNAsbQa5wGsA5N7ihuf1Nugva8dG1ccy
	 TuZPmR2iN1q86gQBd9ea6se/ZRcK/6HmNHNZS3TO4ZELwGLXziUXfdkar4gA/HZUtKheg
	 WmhxRyArpIXsL8mvCXzHyixEmIhmtP4Eg4KKyA0xLsszl53kZtXq+0isvJUQ8fLUWrE95
	 jCf+aAN4odY3VY9Y2EhyYxz6JKVSk1v3KCM/q0m1pgcQWv9CKLEHV8IhnnuvGKfQjERWe
	 tST2UaCJmPjGmq+vnTtsiAOFvbAgdjjvb1zCYJcYKL8xtyIH7F6b5bOEvvniS97unJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863884;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GaX7Re6atJ+vwiTPc+ZCQUYLAHgW3BLg4VloiCUBL2M=;
	b=l4JruY2SC814xX7y1Pz+uAU2H3KBS8JO4F4pQoAfN9naUIq/Y7tHRXSSpWnzkGdrcW58
	 kHLnYIftjQBsYN7FdD7qiTIu5AJvQ9c0ey609oI05/ZTRl4FnL8UYhplkAQ7ipS07+uNs
	 /6cF2uzGi2orctRajNupIhRq12+YvgBFIG6G/QnM5yHuhN7vj6XLT7hfMOkKgXio/pwaM
	 3Ys4xneVDgTzkYZq0G6eZMhWQ9G5VRi186X5wiQC6OyGuhAPoh0PBjp2npMoxH+/SqJU9
	 4ySR2tl4KQuKQmihLV5HZxgAzVmHif8oz7K5MMhmtcvC7SE5uFMGIzEv6VwgtshHDpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeUmp0+m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593B5606A31F;
	Sat,  2 Jan 2027 04:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeUmp0+m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798863884;
	b=giD2U1rw2uOANChZXyFzHMKXDPry5bhoixuxtcXJGJHWadBzCk/bS+GnMBy0wJm0Pdk6
	 xHk9odrUbxVe7g25GdN2Ed2Jj9i1mI4Nf69F5Rmy+xyL2muUCco+Va9LJeExLwrcxFGBT
	 JzaMU6JnqRoN5zzSTC6QbBih2LHdf2oIa7z5Ne0AEOdC3n0zURSTLDT5fW5+z6yIgh2T/
	 fDZ2DAhP06P8nO1pzsrEBCqWfwxSE3mFyg3Gpy6xkMmoJE4mLLM4nxGLXC/thg59d6mU1
	 dm9vgfjwwyPOLnqgqoSEE9+jAN5e04amXNiR8eZbGTlbtN2r/l95yyRyMBd7jfLuX0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798863884;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GaX7Re6atJ+vwiTPc+ZCQUYLAHgW3BLg4VloiCUBL2M=;
	b=J0CrbYPPDk8Qqs9p21yEtUfg1Xt2go8fbbn/Q1z5XTGLddzElUOXy1ATezJzJtimQUmQ
	 hpwNj4d1ldI7DihMKBMWpmxe02E/0ha1mdVf7RQxm1FwBB/KAc4onIWUakJ2puz9KY0cl
	 wXUJTrRdKd/ThPISB04GZ8JXbDtUsMW5UsQY34wmH2QUXW4R+4WKd256iFW/p9UQpeKL4
	 PNI6y5GwJTW10VUwGJCEVg7jq6n7aov9BH9GXwuOFE2s7Led5Hknwc3rP34OECx9LKZwk
	 /s6tqT+pE1wScIPOvoz7DPsMm1kktlMTe7KxYxlGvEpTZjGTArLz53RI/hzK8eXEvjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 582851F000C4;
	Sat,  2 Jan 2027 04:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863883;
	bh=GaX7Re6atJ+vwiTPc+ZCQUYLAHgW3BLg4VloiCUBL2M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aeUmp0+mZel1VMVHWvG/tYVWl58TkWgESGSbrnseFDVgw3CFoWM0U3n/Qk3LD6oeH
	 xguCKQyTTaMG5D5R1T0q3/POqWxYX55m27GfXD3pcUZDWk1ATy2T2oc1cAgWY9cIf+
	 FjOuRRAn3RLnSCnFWaj/2ILV+f/gYmQpo1cLD24td56ySLMcr4sszQ6tt67o/1qNz9
	 O/pLsjMN1hMdlGN65wPRIDNWgQCbZenlmW+vPGMS7nRQCTtl+2gWKvVAEPv+ArClqO
	 Hklg6vOnScJB2Gewx8i3YyshdTx7iDIrk51Uzv5O2Zdo30FEhuFy7NkwXsmxPL6yBi
	 JWfeaUosYIRnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 909A059423;
	Sat,  2 Jan 2027 04:24:42 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v6 0/3] libceph: support pg_upmap_primary (the read
 balancer)
Date: Sat, 02 Jan 2027 05:24:33 +0100
Message-Id: <20270102-b4-libceph-upmap-primary-v6-0-e678bc3fc8a7@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RzU7DMAwH8FeZeiYoznd34j0QB9txWBBjpe0mJ
 sS7k24SjB0mjpbsn538P7tJxipTt159dqMc6lR3b60Id6uON/j2LKrmVndGmwBgtSKnXiuxDBu
 1H7Y4qGGsWxyPqi/cZ0JKwZuujQ+jlPpxoh+fzvW0pxfhefGWjk2d5t14PO0+wNL3jzUHUFoZF
 0mjzUbAPvDrcdrd827bLWsO5hcy2t6ATIMSgs+mcLSQriF7AcGti+wCZU2SCwRH5Rpyl5C7Abk
 GYUKtvTGcOF9D/hLqb0C+QT2g90DJpfLnaV/nLEZ537e053NA3YAzb1rW61X2bbdmiKJ7F40z3
 Bt26AlZogixtizk/Cnjn6lAaGzJHHSyOmUPNvbOR3QkIelQIOaAIcMyRTiJards67xeUS7Js80
 SxEQrkTy13gg6hlIQ28IA7VuxHf71DRNUVhmuAgAA
X-Change-ID: 20261130-b4-libceph-upmap-primary-9fc9dbab8652
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798863880; l=8430;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=+SJMYcW2azmFflrm7wOiYAB0ONuy4l2YjE8BZ1mPT4s=;
 b=kYdbSbt8RsmPfOCzY3kB+wW1ybooAkZE2J7RzrWcNJ+BoBH9sUZRjBej4OO5idBS5cARClAXV
 sItZDlWj7LlCizuxTNHL2PdactSnFrwbPMSzXfeR9iYXERZMto23ni9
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

Patch 1 asks for a full map when an incremental fails to apply half
way, instead of routing requests with the half updated map or taking a
pool missing from it as deleted.  Patch 2 decodes the mappings from
full and incremental maps and applies them the way
OSDMap::_apply_upmap() does.  Patch 3 advertises SERVER_REEF, which
towards clients only selects the OSDMap encodings that carry
pg_upmap_primary.

A changing primary also needs a balanced or localized read to be
resent on any new interval, as the replica drops it otherwise.  Patch 1
of v5 did that.  Patches 1 and 3 of Alex Ainscow's "libceph: EC direct
reads, pool migration and EC pools over zones" v4 do the same, so this
version drops mine and applies on top of those two:

  libceph: check for a new interval for a read sent to a replica
  libceph: treat a change of a pool's peering CRUSH rules as a new
    interval
  https://lore.kernel.org/all/20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com/

They don't depend on the rest of that series.

Tested with the series on the current testing branch plus those two
patches, as modules on a KASAN and lockdep kernel, against 6 OSDs of
ceph main with require_min_compat_client reef: a read goes to the
primary chosen with "ceph osd pg-upmap-primary".  With an incremental
and the two full maps after it made to fail, krbd reads wait for a
valid map and return the right data, and a write works afterwards.
"rbd unmap -o full-force" of an image whose lock owner was just
blocklisted, and which waits for a valid map, ends after 72 ms; with
the new check of the abort context turned off it was still hanging
after 4 minutes.  fio with crc32c verification passes on krbd and
CephFS while the primaries of their PGs are changed 12 times, and the
kernel's entries match the cluster's afterwards.  The read balancer
numbers in patch 3 are those of v5.

---
Changes in v6:
- Dropped patch 1, "libceph: resend replica reads on a new interval",
  in favour of patches 1 and 3 of Alex Ainscow's series, see above.
- Dropped patch 2, "libceph: don't leave the OSD arrays half resized on
  -ENOMEM": commit 4750bd961985 ("libceph: allocate
  osd_primary_affinity before updating osdmap") in testing does the
  same.
- Patch 1 (v5 patch 3): the wait for a valid map in
  ceph_wait_for_latest_osdmap_abortable() ends when the abort context
  of the caller is aborted, so that "rbd unmap -o full-force", new in
  testing, does not wait for it.
- Patches 2 and 3 are v5 patches 4 and 5, unchanged.
- The change to handle_backoff_unblock() in patch 1 overlaps with Alex
  Ainscow's "libceph: don't send a paused request when a backoff is
  lifted" v3; it can go once that is applied.
- Rebased onto the current testing branch.
- Link to v5: https://patch.msgid.link/20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com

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
Xiubo Li (3):
      libceph: get a full osdmap after failing to apply an incremental
      libceph: decode and apply pg_upmap_primary mappings
      libceph: advertise SERVER_REEF

 fs/ceph/file.c                     |  33 ++++++-
 include/linux/ceph/ceph_features.h |   4 +-
 include/linux/ceph/osd_client.h    |   4 +
 include/linux/ceph/osdmap.h        |   4 +
 net/ceph/ceph_common.c             |  31 ++++++-
 net/ceph/debugfs.c                 |  12 ++-
 net/ceph/osd_client.c              | 177 +++++++++++++++++++++++++++++++------
 net/ceph/osdmap.c                  |  99 ++++++++++++++++++++-
 8 files changed, 327 insertions(+), 37 deletions(-)
---
base-commit: bdf85c3de6e273e7b5b17d71076ffaaeeb61f16a
change-id: 20261130-b4-libceph-upmap-primary-9fc9dbab8652
prerequisite-patch-id: d52c80c17e0947242c92c4a5bace7eebc03ceb45
prerequisite-patch-id: 6ba23fdc608308d51379457a4be6806f17d6a6d1

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


