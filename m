Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705535;
	b=vy5E0bx/ObjzddjDMIyEg3PN0KvQMoQRbc8TszTjI5UtoDHI+IRtIEVZIyp+Ch3dd9ow
	 2tL/w4w+IKeVXdUfXGR1AKqZlSq97bjOcEfQjg4pMLRPSuEayxlvZGy1H0hCSV/2wDsUh
	 6gCWtCaCiy0B5GSvP1yKyBP+aHqKchS1XP19iRHdmdZQ41MpRNcP1ObB8N4PQ8BEypmLQ
	 H5BGP9Exsfz37Zaq7822r0sFzwK9n2V1FkD2VonqjQQOfGA8ap/uiyIIAht/M3eQYfsUH
	 L7JGI46k55EjD4zy5ULYkFMHCb/rFOWVfJ/AV4JtrV4EGvB4/Zs8M5v5q5r0nKq2a5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705535;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0PEYj6v2TJoKBDB+s/YgeVVYC3os3bdkWiRXUFQNiLE=;
	b=Fo4X70lIKBmFDOH0SnZiE19fyQUtrQUn7UEoS6DeVCNR0i4DmP2F0OU2Yd0U5gnWevUe
	 YZ6voGxrDuZ6T27XjeavgdYej+7uzjyTKc13siMTvVvrhKq55mJP9rmed9EnTsoTlEghv
	 g8KZnuPGU2KuWQPeQXGni56TG34VPJvn7mOSprCvCP9y/u+Z0sSDTbdd/2hCCuBtNpUJk
	 TY1AYmNY9bE1Ot3glGtmeOqVythwNReWEWnpdipm1jXZ0kUe7ABxD+Wgh4fM/8wwGmfiY
	 uzG/7kNvB3xCf0s1JxqrRRKyCGg4ra/WjbCbZWsqV2EYxDY57GBTY3GojBBhWuO8sRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr0uNI0c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767DA606A32D;
	Tue,  8 Dec 2026 04:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr0uNI0c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796705535;
	b=PRZ+DUWDyd0VOrBEAK8hDcQATNkegpzLbvA6xW1U2vBoW6XYHBms0nxDdGjevZFlPfTZ
	 79M5P4LbS+Dta47Ul6cx/KHsuFf42bsttJbc4lssN71WjGtLpu0Rr+gyvTjwu/06J+jsD
	 IwJbcO76qlWmFc4Trv55Er6zgp8B3enRsp9nm5+nM4aR/RTzv6XP5F4UHRkjicflMaFEV
	 yGHkWp2ATVWm1GGFXDVormsL1ys1ZvuSIbScpP0pOdK/nn6Gf1bZ/UZcmP5saOGXW3JCy
	 QcPeWCl7htmLErnJEHWfcAQmdFAT+b0xBRvsb+hbly9oROuNWsWZqIhMehw77WZxldQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796705535;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0PEYj6v2TJoKBDB+s/YgeVVYC3os3bdkWiRXUFQNiLE=;
	b=Xrqip/TyETL84YGe1HSLCe+trNsf3IkVdoNnV527e52LgMyYmJf7q/WGQ9d03n+dti6Q
	 mIYA9TIreuyxhL1TxANFdRtPI5ZYUfQf0rzzkXc5skA5S0yGm51np7Rk+m9nKwMQRwWf2
	 b7jHAyUtWpFaJcdQ5kEoFS6UlVOn6X6fOHjPgR3VkVxE4qPWZwOMSJAekGaXnes4A5kav
	 EA2Q66PeMqHNR+SXP1R8x9T0kWIYlcGQY5OiBL2NEpJbltVcpWrON/aLSPZUXBrhybsVM
	 RqNJi8XDKNJMSpk3X+QOYxud9T97xf7H3hrF/9elVNhxXjzxn9xGyPJGqZbCCMPdw1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 446111F0092B;
	Tue,  8 Dec 2026 04:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796705535;
	bh=0PEYj6v2TJoKBDB+s/YgeVVYC3os3bdkWiRXUFQNiLE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Jr0uNI0cpQelQme/9/aA3EcWlZQuLt0J2F73s8zSGDJpyuhyIBImD1AyjU12wA3KX
	 /T5Ls1ETvtreoQgfKtfdFIV0wYknXkAcI296HyAKpdBuOBeXCUDGU6DQbmT1QKFvhS
	 F9VRD5fTq9q7/k3hR798/af2/p6eCgkWtaPPRo731FuXts4az38oNPPNpnVf726Hdv
	 /h/dOajSnPol8dx+BFUYBTl5Pc+rN5YpzSaps+N5xfvqdWVHqMORgxPVd+a3PrF4QA
	 0j4R/5QwkzMB9ckobHjk49FYjtYz2xtkZ6pGtekCgqsEdOH5qoyILLsd6LA+R21LAH
	 K+9VUJU0cbzBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7E3251136;
	Tue,  8 Dec 2026 04:52:13 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/2] libceph: fix OSD request re-targeting on PG merges
Date: Tue, 08 Dec 2026 05:52:05 +0100
Message-Id: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0K6toZOxKIr72FYwHSAMUCbthIJ4
 e4WvICrly/vbxWBPFMQ92wVnmYObKcEcMoE9vXUkWSTWEAOV6VAy4EbJNdL18mRfPI9xTpplLq
 4lTnkrTZAIvWdp5Y/x/az+nF4Ny/CuA/uiZ5DtH45zme15/75mZVUEi6gdVGiMQofOCzBntGOo
 tq27Qtzwr9V1AAAAA==
X-Change-ID: 20261127-libceph-pg-merge-retarget-7598020f7d2e
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?utf-8?q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705531; l=2545;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=GBmhoHShrde0Nxr9Gx2lk4OOpra/Hz4OH78/9iJl+gw=;
 b=zPN2q1A4CT+oZl7+NnpNS/J4DoU8oAAPIvUK/PYomVtE8bAQU9Lk0H2nzpuYnOuvSgvaLz9c6
 OOaQYnfh1byAxuFzXDe7j2uI78Xbrb7Tc3Su6gCSQ36LzuSGI64fJBL
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A kernel client never re-targets an in-flight OSD request after a PG
merge if the merge target has the same primary, so the request is
resent forever to a PG that no longer exists and the read hangs.

Alex pointed out a related gap: calc_target() checks the force resend
epoch of the base pool only.  When a request goes to a cache tier, a
pending merge in the tier, or the monitor backing it off, starts a new
interval without changing pg_num or the acting set.  A replica drops
the balanced or localized reads sent before it, and the client never
resends them, so they hang if the merge is cancelled.  Patch 1 also
checks the force resend epoch of the target tier; patch 2 is the merge
fix from v1.

Tested on a vstart cluster with a CephFS mount:

- data pool merged from 128 to 32 PGs while the mount was idle:
  before the series 2-3 of 200 reads hang (both when the client
  applies every incremental map and when it jumps to a full map),
  after it 200/200 complete.

- writeback cache tier over the data pool, read_from_replica=balance,
  16 reads of objects in the tier's merge source/target PGs held in
  flight while the tier's pg_num_pending went down and was backed off
  by the monitor:

                          reads done   stuck
    testing                  9/16      7, all on the replica
    merge patch only         7/16      9, all on the replica
    tier patch only         16/16      0
    both                    16/16      0

  With the tier merge completing instead, testing completes 2/16 and
  the merge patch alone or both 16/16.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- New patch 1: also check the force resend epoch of the target tier,
  so balanced/localized reads on a tier replica are resent across a
  pending or cancelled PG merge in the tier (Alex).
- Patch 2 (merge re-targeting) is unchanged.
- Link to v1: https://patch.msgid.link/20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com

---
Xiubo Li (2):
      libceph: check the target tier's force resend epoch
      libceph: re-target OSD requests on PG merges

 include/linux/ceph/osdmap.h |  4 ++++
 net/ceph/osd_client.c       | 46 ++++++++++++++++++++++++++++++++-------------
 net/ceph/osdmap.c           | 24 +++++++++++++++++++++++
 3 files changed, 61 insertions(+), 13 deletions(-)
---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261127-libceph-pg-merge-retarget-7598020f7d2e

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


