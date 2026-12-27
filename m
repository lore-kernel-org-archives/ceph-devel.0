Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798408775;
	b=Z6ua5mg7RXK0PsDYdtaZqyN4RtiLPDdVqCnKKNisLqDZKXFLxNb0mgjQKmx8KUE5m+ty
	 57seFF7gVUe6om+xkXoS7TtO9r9QvxPa80oWGyF1NF4AbOuMxbj24KXlsIFX7zMpDHx4q
	 F2FKRYFZMGq9BFC4Q2HbbCi7sC0Vy7XntV36eMMYpBVueMLcSDjKabABz8ECZqXtAkLL5
	 nA9fFTjN7CvzQBIGOvMOzRI3gAj7dWmzw841n4v15vAKMN1Vd/eUCKL6XpCGJ1SQxidvF
	 VEnPnF8INBhEMDszY00YCGzxSUEo/envsbtjPF/3f3HKHCvMlT1A18UMtBCgOMcXkUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408775;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nvat7wPUba0tVu2c17zkSv0CwUXqAKfaBUzd+uqNmfE=;
	b=NoPZrW5h80HVyFrzMsKDQ6jN/tofk4xx0wwU/NBOu2y+2ef9NCL7WDera84UTeT9yiRM
	 dHyGDG1mTAkAcixb2iXlONDWEpFnOMyOtUzy6sB+GD2/D0epEhHk/kOJfYJpSy5mYR46w
	 D9adhaUOqfAfuUYdRmGlf9w8DNKfNrzOISy7CxqtnavSxa6VjsIwc1dXTpjwRarD1QPFe
	 uE89fac/kvbfqv2RgvyXHSTW/+3CgkQtFPfogkQfNyIFxmlhIHUQOfQ91NAxFNMAwvIli
	 tnVmbvBNMLldPk86JwyukFPdVsHIiQAO5pVMSiyQCRsYV33FJj4GuXv8auymg21HRGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/AlR8ot";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5123606A31F;
	Sun, 27 Dec 2026 21:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/AlR8ot
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798408774;
	b=XDHRwvemsr1+WZHG7mmbyz8PnQty+RS5mq3PIdTzvktLFINHP4bC/twuEGxdV50fY2iA
	 24YTmW4X/FtDIt0ZKEdXAtYNHofsjjR/s0P1EQrRdbw02I8naV321uVRR0TVPrfciBOrn
	 VDbfX8Q9wJrhdJEOeKDbilgpLLrmVbHTkHcRN57nUaehxlzy1CxjIT9P3Wxe85md0hxlM
	 x5i0Ff6R6vW/YUpJ6tLXNyExwUZHYg4o9OsJA/vdGztil65L9loubMhtFho4F7GL+B5Iv
	 bQKiAfiO42l2LvwfB79HMiQbZMGi3bu/xyKszxHxHEOl3vX5Hz6Cmu42IJ+54CspXaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798408774;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nvat7wPUba0tVu2c17zkSv0CwUXqAKfaBUzd+uqNmfE=;
	b=p9Sf4DZwzgMiO6ohfxyq4258pPPSWzfAep+iNosezEJZuJoJvcxvzn+uwO/41yQxEjGh
	 c1YQfG/OArhPPZdznHQGfbZ3CQxSkkDkg0o3LmAcroyhUyYwqhYMVv2eB2OgDTMgmed2F
	 9P1y9N/kdmoSxGdCJPy+8bb41Zlwa18xMv0oG2oy+Ywz/j+1AF3nZCdGErheLggDOhtGb
	 e3gmU5v2E1/Dtgl2eZO38TM7X4WboOfZCpSLOhN/wAd9crc9etihikbMocCjJtMQTC4Q4
	 /qVelGeWip3D0opLewtVgpX1RQz3Cm1LuC2sjhhu6eJbDhQTPAeIY1YfMwg2qiip3mQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF5231F000D9;
	Sun, 27 Dec 2026 21:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408774;
	bh=nvat7wPUba0tVu2c17zkSv0CwUXqAKfaBUzd+uqNmfE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=j/AlR8otr0anQg/crbLeG36kmLEF3YIU/ROuRG3xX3lgO8voEO+4FIVDsH7IdQiYO
	 UYFbk9DfZBaer4Q2IIMJ/a+ngo0XOc40V1an/wi80kVNUZMIo6bocs/G8bIlm7Vpks
	 R2vv0Pk9MZE+RoPKuF6IeJofYn/6rO7YMRPbsWw9lPCX+OAjgo/tGT3Cm8tp3bPg+y
	 I5Mt5my46pYO4maccBlCiyWePE/vGkvVHTlIJiw+ENtOaEj4IECXXcyVIlY6Cw8F3g
	 ESd0klV2GwGOo7kyur/lUV3AnsGhF/8pJci++0orWPO9xFbobvJ1bxkpANAhNK91rb
	 ILrPHe3u91V5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 540E8581E0;
	Sun, 27 Dec 2026 21:59:33 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Subject: [PATCH v2 0/2] libceph: don't send a paused request when a backoff
 is lifted
Date: Sun, 27 Dec 2026 21:59:19 +0000
Message-Id: <20261227-libceph-backoff-unblock-pause-v2-0-a05e326b8ab5@uk.ibm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOyw6CMBBFf4V07RBasARX/odh0dapjDxKWko0h
 H8X0L3Lk9yccxcW0BMGdkkW5nGmQG7YQJwSZho1PBDovjETmZBc8Ao60gbHBrQyrbMW4qA7Z1o
 YVQwItqjOeS51gXnFNsfo0dLr8N/qL4eon2imXbovGgqT8+/jwMz33a8l+J/WzIGDzKxEVRqVm
 fIa25R0nxrXs3pd1w91WtCX3QAAAA==
X-Change-ID: 20261219-libceph-backoff-unblock-pause-f495336b4e39
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798408772; l=2350;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=ttTqTIeW5FNloktsjw6dEzsbDaPDiBQLqC192PEzpWM=;
 b=/4KOVzVKBEakP+gLah2qKPgnN+OhTaz9RjmU/E6DWCJjRlm/0otaY/AnzH6qpE+p9diKBzvs3
 BzMGMivfypgBQoilZQkXvFJnSmM4yRjMfFYANmXe+JyTUDQe4i4yoQE
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com

When an OSD lifts a backoff, handle_backoff_unblock() sends the requests
in the backoff's range even when they are paused, for example by "ceph
osd set pause".  Alex Markuze found this in review of the EC direct
reads and pool migration series.  Patch 2 fixes it.

Xiubo Li pointed out that a paused RECONNECT of a watch must not be left
unsent while its pool is full, because the pings still go out and the
watch is lost.  That already happens without patch 2, whenever a watch
has to reconnect while its pool is full.  Patch 1 fixes it, so that
patch 2 doesn't add another way to lose the watch.

One case remains: while an older write to the watched object, such as
rbd's request for the exclusive lock, waits for space, the RECONNECT
waits behind it and the watch can still be lost, as before.  OSDs expect
a client's writes to an object in order.

Tested in a QEMU guest against a Ceph main cluster, with
osd_debug_op_order set for the full pool tests:

- Watches of rbd images reconnect while the pool, then the cluster, is
  full: with the patches all watches are kept.
- The same on a full pool, with a request for the exclusive lock held in
  each of four images: the lock requests complete once there is space
  and no OSD aborts.  The watches are lost with -110, with and without
  the patches: this is the case that remains.
- "ceph osd set pause" with a write to a PG that has a backoff: with the
  patches the write completes only after "ceph osd unset pause".
  Without patch 2 it completes as soon as the OSD lifts the backoff.

---
Changes in v2:
- New patch 1: keep a watch while its pool is full (Xiubo Li).
- Patch 2: the code is unchanged; the description now covers watches.
- Rebased on ceph-client testing 053f1aedbe7b.
- Link to v1: https://patch.msgid.link/20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com

---
Alex Ainscow (2):
      libceph: keep a watch while its pool is full
      libceph: don't send a paused request when a backoff is lifted

 net/ceph/osd_client.c | 73 ++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 64 insertions(+), 9 deletions(-)
---
base-commit: 053f1aedbe7bf7282c963c8cf9061a2c72a53682
change-id: 20261219-libceph-backoff-unblock-pause-f495336b4e39

Best regards,
--  
Alex Ainscow <aainscow@uk.ibm.com>


