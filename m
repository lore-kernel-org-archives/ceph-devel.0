Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872012;
	b=N7I78Q31HJi5wRSvCdtUTsqpNTQYyojTPBwNBaYtORkTPj6h2yDj0Ms2hIFD4XSS9brs
	 hSFJF/Wtw8EXTQ6SZOXY4uGVFmbM9dJqYjkBc2oMRaB0yp/muA7SCKjcFNoJcAEVnPvd2
	 F9jQz6DPoyfzC4YuqHr5T5P0DV+R7apBbZ7HCg32rGIdkptSSZjC0QdLO1dfrx0SolNqd
	 6kSSHDvvVnJUXLqZPjDjMBt0I9yRfLpGfY7sVG/pe5AhSWa3XI2XKwFcx3q0K6ty4NGGg
	 huciIcwQXCvGrc8tutVTG/3D6YpIicRJJHmQpqVDdxMdrGsfuNrnfGWlXnThpV76sNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872012;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9NrsXIpxD23KTqHVGtbeyfheAeUyQwxYvoz72VjIflg=;
	b=jNuyVRSHKw0wUQ5JZVDkGXvpkSSfcxvDGvkuAvKUXqcMy5USejoYHSnbPCH/aN+KmRyY
	 8Vrt8bGS9lQ+klUF1Jf38YsLDiaGoRV1z15ZyzsjGaI8AZnNLAdKL8W1EZ1DQPFPUXp0q
	 IYMIAbslhBkO2BCvjGvDLQyJ+wBnNOxTPq25PgWsSTznQW04y4oNlLecnLu7X2u8it+vG
	 NnZiHL/3c8duinKnAcvPxHaAh3HerA+vbMYSbuoO2tmHVIHdPEchM94rKO4vBmy/nBOEo
	 k5kS0ioQ9EEP+y7gMul+AFn2VqwvZDB+hOU6Bn3lXBJ4WkQyIO8jtXwxXGovCCVQF4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Csmex1FY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742A0606A31A;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Csmex1FY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872012;
	b=vXR6QRl2znI9S5BEAwc3Dw3oC6sKCDWsHAqqugaIqPeltZqMXdjDJpSpHU6Y6XxIgQ1K
	 me6Wz+R04Mdsp/vKhMTSX+Nkik7caNmex/TmDSROlOdKLS6hNNBUHUDP1dPo7vrGRvufv
	 HOouU8+xxuq2LQhV6fzzdETNFT9aBSxRx5IdnOz9ys/y+8cQzuZ2JxNnS0+hvoPPWWvsk
	 38rGVTJmTyQSoiKiMSHWeKAHCvpSo/O0041k0Wc7cOGtpMlNuzqytojDdstEAb4pIczt8
	 ZvZp0JwM4ni0GHvQr9YFloudI3bm//jRVz/Qb6B9gmEfi1zj9tRFufkMxleZaqaKJpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872012;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9NrsXIpxD23KTqHVGtbeyfheAeUyQwxYvoz72VjIflg=;
	b=Ki4Yglebnj5KzxA5kAxl3Dr4jdH8K3CM2IwysRv2uPup/2VRZtBjGs6QgHZ2t+we29o6
	 qS+wrcK6xmun409EptHcKFCfSBcYeANrBI/5upx9979QMcWPyPo6aMSox1nbAIR+R6ce7
	 jfM0vbJ+PNC9hesThE4gcsdfXuLu6YJxlQvROgOpeNhaitx5MJXCPMu/4YeL69l00KXV+
	 fvo1M9XLXwZDizxSfHFVqA4S3VWk9aFGosWeBBy5g4lJJ6tBhjcRuCXPK/SVDJ839/D4I
	 zpasMNopKK4I9ihACHhzNLT0f7lQHfd5nrqQxXwgo/u0V+HhacJyKbynzfWiChK35lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92C6A1F0092B;
	Thu, 10 Dec 2026 03:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872012;
	bh=9NrsXIpxD23KTqHVGtbeyfheAeUyQwxYvoz72VjIflg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Csmex1FYxreVz0muyH7b0FWcx35d0P4Pqj3tP892XKUUXyrPxvmhq0cKLpUFutdN9
	 kO2JdQbHx4JAq+gCQazASnwD9PKXL0Br8K5V6ucqQxh+W40ds0orkck3uIpMUaZ4FJ
	 LeeZ7YfulneliurE7MhHAvFBviPy63V73/4nkuV2319XGQut/lLqmxHSK5JZXWont0
	 HkeHAGKfHLgSjhltEi+0GSVSVtStXw1QVjCddgqeu9etKsSHp2Plf9J7c5Efiiv7ob
	 pGciXG/uqVC6PrecNEFSouJXsDRMywRt/pkqD+tsmjhbcfKAdOQvt/NILEkmWTtWbU
	 G6F5Pa3sKa/pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22D0851D45;
	Thu, 10 Dec 2026 03:06:51 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v3 0/5] libceph: support pg_upmap_primary (the read
 balancer)
Date: Thu, 10 Dec 2026 04:03:26 +0100
Message-Id: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42Nyw6CMBQFf8V0bU17y9OV/2Fc9IXUAG1aaCSEf
 5fiQlfG5STnzCwoaG90QOfDgryOJhg7bMCOByRbPtw1NmpjBAQKShnBIsOdEVK7Fk+u5w47b3r
 uZ1w3slaCi6rIAW1353Vjnrv6entzmMRDyzH50qI1YbR+3tuRpt0fmUgxwZCVgnCmQFN2kd0c7
 EnaHqVMhI8ICPshgk1UcZoraGTJaPUtWtf1BamAFegbAQAA
X-Change-ID: 20261130-b4-libceph-upmap-primary-9fc9dbab8652
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872009; l=4638;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Tb15MwYWYKO27CakToK+Oh6i6CPH8+NEbPeX2tViYdY=;
 b=yeIj7UX+znUSY8Gh+PCkvGBs1mnIXonNv88XHvvsLIxJuWYzTbvnejdBN/IU6aGLN2cjO6Fr2
 pr3+ahh5MGtCUMJ6BLPF3AxBy8kTsIGNgpscmE+wrt1IAmr4gYzxuGm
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

 include/linux/ceph/ceph_features.h |   4 +-
 include/linux/ceph/osd_client.h    |   1 +
 include/linux/ceph/osdmap.h        |   4 ++
 net/ceph/ceph_common.c             |  27 +++++++-
 net/ceph/debugfs.c                 |  12 +++-
 net/ceph/osd_client.c              | 132 ++++++++++++++++++++++++++++++-------
 net/ceph/osdmap.c                  | 120 ++++++++++++++++++++++++++++++---
 7 files changed, 259 insertions(+), 41 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261130-b4-libceph-upmap-primary-9fc9dbab8652

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


