Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798826912;
	b=0r/kJaHXCvc1QZe32ezYPi9YBzfLyHj5ttvnC++vB/vBs9YAuZ8TSFno6ALCIIHx3bNo
	 GVJmkeMLF9OqdoJQcg/6136gmYRGncKwilNLQy0e954ZjbZQXvnIYh82V9huGBV57ZMNX
	 wyj0//v7onJGqNx8lZOmEnAwOBU6Q1GShA6bmEvFr1nKeGzjOvWJEnY1F/wbuqXNQJNgx
	 NZHkJRSkqI17jOUFWhaPfPcY+Gv3poK0NVMCu7nLtHWvjjhOXD6seQ2R7q4xxh6FS9JDh
	 JdrU94KDZUIVvUIV3FJaIcYgP7+w1UJCiO7tAiLSDK7YSm765wlBHCvGZu1rFfLVjlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826912;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hoELc5z1s/P1xWkC39T+awApzCS/mXihJg/PDI3/Egw=;
	b=ShF922p8ipIVv3qogUIw3Vwvy/63CyNir0rs0f4ZPg+TzespA8Dn4kl0YnwwhHbs8wcx
	 qadYvdRJkbWAfJft6pinTwp+9O/jkVMe97LQfIFgKES5VIeLQ0YJqGZHMtZjW7aYlih8W
	 CNoTr+AcphEszqNbZVWR0G47CKZb0rgDTEDXIYMgXvsNckarOMi4Ik6fDH8ty7xJEH11R
	 +4j+jJvsSbfOgppI3bhVlKu+TT2gyyXgN2RgkQ/MzTwlp6KRhUmhCCCvxxGoiKoPS5esz
	 b7A4TAUVv4HMtxfkyMd3MGQknnREhJWYHOkAkpMs3v551aAKk96QjZGuLycW8M0sp1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFl0t3Gu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F44D606A31F;
	Fri,  1 Jan 2027 18:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFl0t3Gu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798826911;
	b=ZdG3aDDdOdwHyIqFsOGUOpI/RFtEs1xVsPgdpa5DA1XI3ZV6jD7pAkCNJoWcHAM9zuSu
	 A1qtNsKI3V9pFP44d9cq7n+keLNthQgn2pkmI+bALPP27c3sB5zBjIKIvplMk9FhAzBTy
	 5PbqbeYRYaYX122OaYJYGtEZUM5OxmnygHfwv2G/l/8U85HzR4SDSC4DuNCTGSt1kQ8K3
	 1yG7nfAx1OKYCTDhfdqM05ovl/0cgmGkn+K54RX9iU8Lh5OLE7AbRBpzPpM+DQB3FoPGr
	 K29TfQoTnGU1h+dqY8rkWQbre7lKcgPe+vOcpixeIsE+SYamCFDRBJbDbzo0ib5hOng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826911;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hoELc5z1s/P1xWkC39T+awApzCS/mXihJg/PDI3/Egw=;
	b=J60knP8YiJF+5qupKJUp5vg97yhM8U2jDehS6QCZ7ACvq0E20DYMcrE0x0Ov4IYyxw2r
	 yaTNlEBhXmtxV+a2UsFXbZ7WUh1F2Obz85dIyxYZuPsMZ5hTE9Opa4jPMpMR9r9m4BLdi
	 we7mTZFm+eG+N0ZTcEt2XUu52nd7DVCdV5nLNCkcyn1PpeNjDBj4f7d9YtCxkxK9YEVsT
	 /sc98X+yJSTFAaiXwHITTQB6Qg3bJVpN590OLd8EHPev9kkGzZcGR8U6LKpBqYJlXHnx3
	 I8795SzJnZK0p4pU9/G+dXIPgOSkE5X63OeNiwwWkhRKK1OT8jdx69k41yYrh8deTIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 584C21F000C4;
	Fri,  1 Jan 2027 18:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798826911;
	bh=hoELc5z1s/P1xWkC39T+awApzCS/mXihJg/PDI3/Egw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MFl0t3Guzeutp8fT/5vVtiBavSu3QAIp4ArlrmMnmIrMB56uGJEVNSyp7QfZ2MVaY
	 EO6CJxHypPaVpOdx2uK72Bm1q0/u1QeP+32/9/kJzyCePRyUW8SfSb907+uVvrC7tV
	 elp5I9bIsLFvoCNga/q7QONcdMEPmA3rWjnmrCTy/yBu7/2Y+DDNPgfSrWm754zkaG
	 zVs2+h2Ml2IV2FdlwEaC3EMcI9TkSBjk+gg+Oidl6/IZv0Wi2w091hMB25tDQqNfWh
	 Ib4iOCvff4gBXPwTZeKV3xnhz4OviArFcoHqXDDKNuZXFJYo02a3+Xo3ciZwm7i7ju
	 4ZlHqoP6gdQWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEA205510E;
	Fri,  1 Jan 2027 18:08:30 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Subject: [PATCH v3 0/2] libceph: don't send a paused request when a backoff
 is lifted
Date: Fri, 01 Jan 2027 18:08:15 +0000
Message-Id: <20270101-libceph-backoff-unblock-pause-v3-0-6e43c5bee322@uk.ibm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOyw6CMBQFf4V07SV9QBFX/odx0dZbqTxKKBAN4
 d8FdKErlpOczJyJBOwcBnKKJtLh6ILzzQLiEBFTqOaO4G4LE065ZJzlUDltsC1AK1N6a2FodOV
 NCa0aAoJN8lQIqRMUOVkcbYfWPTf/5frhMOgHmn6VrovChd53r+3AyNbdt8XZTmtkwEBSK1FlR
 lGTnYcydrqOja/JGhv5ry7b03GgoGiKgkt9VDr9083z/AZkFOUPLAEAAA==
X-Change-ID: 20261219-libceph-backoff-unblock-pause-f495336b4e39
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798826909; l=3805;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=FS3Nph/pJoVKpJ3UkeGmZAh/TM70tAyUq+YkkTg8cWI=;
 b=NXxiEPHDY12OodYp1gNZMCmXL+pchSOgDL3vs+N73R+g/wGU3blMbkiw+6tya5i2ETU9FKmjX
 PE0PGNUkWgaB+cRzQs9sSXphUqHFrOZmyka18xte59qNAdiLBA7KQiE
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

Patch 1 now sends all the requests that rbd makes to a watched object on
a full pool: they add no data, and OSDs take them.  In v2 only the
RECONNECT was sent, and it could pass a lock request that was held for
space, for which an OSD with osd_debug_op_order set aborts.

Tested in a QEMU guest against a Ceph main cluster, with
osd_debug_op_order set for the full pool tests, on ceph-client testing
215765260c84, before the rebase:

- A lock request, and a RECONNECT behind it, wait for a backoff in each
  of eight images when the pool gets full, and the backoff is lifted
  (Xiubo's first case): no OSD aborts.  With v2 three do.  Two or three
  watches get -107 during the backoff, with v2 as well, and are
  registered again.
- The same with the backoff lifted by OSDs that come back: no watch is
  lost.  With v2 all eight are, with -110.
- Watches reconnect while the pool, then the cluster, is full: all are
  kept, also while each image takes the exclusive lock.
- "rbd unmap" of four images with the exclusive lock on a full pool: each
  takes a second at most.  Without the patches it hangs.
- "ceph osd set pause" with a write to a PG that has a backoff: the write
  completes only after "ceph osd unset pause".

Not tested there: Xiubo's second case, with both requests sent just
before the client learns that the pool is full, and break_lock and
set_cookie on a full pool.

---
Changes in v3:
- Patch 1: lock, unlock, break_lock and set_cookie don't wait for a full
  pool either (Xiubo Li).  Before, a RECONNECT could pass a lock request
  that was paused, or dropped by the OSD, after the RECONNECT had been
  created, and the watch was lost while a lock request was held.
- Patch 1: nor do a new watch and an unwatch.  With the lock calls sent
  and a new watch held, the unlock of "rbd unmap" could pass a watch
  that is registered again after an error.
- Patch 1: with that, no write to a watched object waits for space, so
  has_paused_write() is gone instead of being extended.
- "rbd unmap" of an image with the exclusive lock no longer hangs while
  the pool is full.
- Patch 2: the code is unchanged.
- Rebased on ceph-client testing f5661c82a093: the lock calls have a new
  argument there.
- Link to v2: https://lore.kernel.org/r/20261227-libceph-backoff-unblock-pause-v2-0-a05e326b8ab5@uk.ibm.com

Changes in v2:
- New patch 1: keep a watch while its pool is full (Xiubo Li).
- Patch 2: the code is unchanged; the description now covers watches.
- Rebased on ceph-client testing 053f1aedbe7b.
- Link to v1: https://patch.msgid.link/20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com

---
Alex Ainscow (2):
      libceph: keep a watch while its pool is full
      libceph: don't send a paused request when a backoff is lifted

 net/ceph/cls_lock_client.c | 20 ++++++++++++--------
 net/ceph/osd_client.c      | 42 +++++++++++++++++++++++++++++++-----------
 2 files changed, 43 insertions(+), 19 deletions(-)
---
base-commit: f5661c82a09311edac82bf05f08d74b188e8fc2f
change-id: 20261219-libceph-backoff-unblock-pause-f495336b4e39

Best regards,
--  
Alex Ainscow <aainscow@uk.ibm.com>


