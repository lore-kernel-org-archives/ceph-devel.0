Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526806;
	b=iwNmw7R7Qb/3wBIsjUhnYEkwb3glevIsZyKlqNeyNQsQU8UxknuhyOAZI0rcDqqeMA8N
	 bhA0Qz89GYI5NdFTumy1XCoT8knVBK9EzDcJtPJsNsVo5TBtiemoUXQwM3jYlvF9x4J8+
	 WYE3hrTLA60iSQ/hRGqbU7U2hjQl8A0CF/NfZmon6ZT0PCGnmOrRWiUq0gJ7Mct2yzH2O
	 vqEtg9cMNHNTRI2mDNbopDysG/ARN2iJQsOK+Qr8bD2n1GpPtLEe62p3Y9o7Bn+DSEEs3
	 YJdccSvtOOPxkJjc/Wnqydsw/uDF+Mx/wyrJoPzE4QQb01I/D+9ovsNUnEWXUSR8hRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vM0agWtLo1vo3ixZ0ltPZIkrelnq4//+3HZPgKSS/s0=;
	b=ZpwnoH3yOeUBYm7K3JxZEIWgYzcvxMEruONiiZaJ/vFNzI8/6YvoLpiQAIKbxWduI2o0
	 wFhZkDfotZZ25Li4WkKr63VO0/EbGVyljluG4BbZzsJ54OcJdH9a6xkEKNvPCFaNzFodD
	 a6q78YTQXgpxHDWAmje3nP9FtnyW8rXLqU/nMVaKksIUtVxyBBR8WfIC2sv0V73S4815l
	 fwHEuXn0LPrlEEOOMuEHEp/9L6xJG0MTfGiJiVAi/bIE7gWgSBPVSyQRdTTIPXN+Q6r7X
	 PeKsISg1gNbaWgzDY84yq6VW8xqgUNI0neeTiny/Tyqx0atGP4hyvGnbHqOYYBzlqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MiEHr6yK;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B056606A31D
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B056606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MiEHr6yK
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so562742f8f.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526803; x=1798131603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vM0agWtLo1vo3ixZ0ltPZIkrelnq4//+3HZPgKSS/s0=;
        b=MiEHr6yKOjmZGjb13tFyfGEEqqk6cgbUUO87M9KivuH28oqYYAgqq6DR2FbZYd27Sm
         h/8zXXy1UbsS0ALDyyAL3KTpcNqpBNOJ5uY6kGfOLzYaeVUfGiHGaN/M+I2zVQrw9jGP
         DQqoRdtu/CzR/oGe53Qob24zZxrZcE4Z6qLy3/lDEi2pgf8n5MeptfdGu65Axct7aN8N
         CXiaSwG+hfu9Bb0jynnZ3kEY4O06GJbAC6iu2iwmmbQuLj9Fj7LHPFaq6Zbrr2oORdOp
         XNyIzukRKBeC3MgWlg3VVBc63MKAjKTW43BMmqyXdCGzfYXVfWBs65VwOmjZ2kqtn4JW
         5ZMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526803; x=1798131603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vM0agWtLo1vo3ixZ0ltPZIkrelnq4//+3HZPgKSS/s0=;
        b=exk6qG0pASiOZnTiwRgnmJ/NuzeSTPef+pU8tlypfTcPCYKLr21FoawpMVDR7f9T6d
         nVtu3ap6K3pvVf4oD+7eF42+OpMhB0/OLHgIi3uT5hxBNvdeseae3DgfEoAQVGu/qJeG
         X7WtD63rIMwaMNpaLACc/KunM+b9z70E9oS3fnZGR1Qo7hLo+6rGjIaGDck+d6uji5hX
         ukV8yRgkmsaWJCLr/NXAxqvVlLDVPpYnDPX1Y7WyPC19eQxP51bY/uyl2CN3D5m4E20c
         Qte1jtwo0wVHfYtqXWSiA2QTE1jKKhjs1f08D96AwXW7p7okKm74jbIcAbUrVrNACcfk
         95VA==
X-Forwarded-Encrypted: i=1; AL+hErENGHgAkokLR8bKazIxDYDmR3wGgm3dpCCx2Wd5Sg1m2cBZJqcrHebr3eoke+kYmiMuDAMVEaPTBRsJ@vger.kernel.org
X-Gm-Message-State: AB4q+uH5ymyjJk7+ragwi3dL2u44Wtcmnw5oFqeIZ6XqngiKPl4STP7P
	PXetlDa+LLQntPCX/Yhni1C9izGhVkaCKGtxB7pq2SvXkEei2HdSG2YpqDzJFRV3sks=
X-Gm-Gg: AZFdTZf37Xqjet+V6Q6pos6kSWO9/jMx1mck0oV09MIgyJclYmcHgQZtPV7+oYdgfsT
	kXfzSpznXf0Cy6Rr8VRtslBnyqwBb+LAl4v8rmYoSh+ROSP2XZ/ZAflOKvOSGvLVr94VnLC9ah2
	+BLyanIaYzAGvq2f3bRNtrcqGnRxK9++0Zl9QWd3xDuGn7sWGreAweDdZz0zWUNf+fNBiY5D0BZ
	r3E1GeERGY2PZJMyCxZmtK/v/iPSsg4/x0LfRNfneBWIIGomPckYvrwiANYeBdWGSpC29X/+JXl
	dKIjCq+m5biZS3G/QpDsHwcd4Cljh+VZnkPKyMhSHErCXrWMfkLCaIsPQyEiAKERZFq2SHAIHbK
	Jn67nzlnJVoHoPwih8d9TFxUUN+VJaVX6zgfE5Z4hspOyUcQOJDwv9/4+5bNG1Q0bZC6gEI0K02
	U309LpLRwyfEifLuKBt2fgNZJx2uC+N3165x4vKd6icA1qqfSlZ+BS2V5ZEx5QwmJwOTGrzbViX
	dQvW1pl04QowIWT6QfXDXgU1WKT2JxtDZC86Q/Fv1iMw8PRYajOQrCq5v/czSFe+CG1cYCgj8RE
	tOlEW6z6zHybHDnzLEoShxZXhl4uB1c7ntTs2YIJuA0KrYiJaLi/e0BLKzmaUJ0dOQ6eqXYuwqa
	q0yTW9mLH/UcWf2BB08LaOuWWFHQYn6aaxDDprnb1enBp+BqiJJc=
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4ec1f0b5d2dmr3857174f8f.35.1797526803154;
        Thu, 17 Dec 2026 09:00:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v4 00/43] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Thu, 17 Dec 2026 17:59:12 +0100
Message-ID: <20261217165956.2732454-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ceph_handle_snap() can deadlock against handle_reply() when a realm
split names an inode that is still I_NEW (last patch).  The other
patches validate snap messages more strictly, fence the client for
every kind of corrupt snap message, and fix the problems on the way
there: closing the sessions from the messenger worker could hang,
tearing them down raced with replies, close replies, reconnects and
async creates and left requests waiting, and it freed snapid maps that
were still in use and the global snap realm.

The series grew from the SPLIT deadlock fix, as the code it touches
had more problems:

- 1-17 fix the lifetime of requests, inodes and sessions: replies and
  cap messages of sessions that were torn down, waits for I_NEW under
  mdsc->mutex, snap_rwsem and s_mutex, recovery overriding fencing
- 18-30 synchronize the cap teardown of sessions with async creates
- 31-36 fix the teardown of the sessions of a fenced client, reconnects
  and the lifetime of snap resources
- 37-43 validate snap messages and fix the SPLIT deadlock

Every patch builds with W=1 and lockdep, but the races have not been
exercised at runtime.

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/
Link to v3: https://lore.kernel.org/ceph-devel/20261216171224.1546604-1-max.kellermann@ionos.com/

v4:
- new patch: assert mdsc->mutex in __verify_registered_session()
- new patch: don't take the root inode away from the mount request
- new patch: don't look up a new r_parent with ceph_get_inode()
- new patch: add ceph_find_inode_nowait()
- new patch: don't wait for the reply directory inode under snap_rwsem
- new patch: don't wait for the inode of a long snapshot name
- drop a reply if its session was torn down: clear the target inode
  under mdsc->mutex before releasing it, and document that nothing may
  wait for I_NEW under mdsc->mutex
- new patch: drop cap messages of sessions that were torn down
- new patch: don't let session recovery override fencing
- new patch: don't export caps when the client is fenced
- new patch: use the target inode of a LOOKUPINO only if it succeeded
- new patch: don't wait for I_NEW inodes when removing session caps
- new patch: ignore stale OPEN replies
- new patch: don't add caps to sessions whose caps were removed
- new patch: move the auth cap of a forwarded async create in a helper
- new patch: don't wait for an async create under mdsc->mutex
- new patch: assert s_mutex in ceph_iterate_session_caps()
- new patch: keep the position of a cap iteration when a cap is moved
- new patch: don't move the cap of an async create to a torn-down
  session
- new patch: take a reference to the session of an async create
- new patch: don't dereference a cleared snap realm in async creates
- new patch: fail async creates whose session was torn down
- new patch: complete async creates that fail before the inode is
  published
- new patch: fail async creates that get -EJUKEBOX after the
  submission
- new patch: don't kick cap flushes of a failed async create
- new patch: don't reopen the connection of an unregistered session
- new patch: don't reconnect sessions when the client is fenced
- new patch: release the global snap realm pin only once
- look up split inodes: skip reserved inode numbers again

v3:
- rebased onto ceph/testing; d43fcb0d6bac there already bounds the
  split lists, and f812377be58c discards an unfilled target inode in
  handle_reply()
- validate the split lists: now only skips them up front and fences
  the client for a SPLIT, too (new subject)
- new patch: don't unregister a closed session twice
- new patch: don't link the unsafe target of an unregistered request
- new patch: wake unmount when the last request is unregistered
- new patch: fail new inodes with iget_failed() if filling them fails
- new patch: fail the new inode if an async create cannot be submitted
- new patch: drop a reply if its session was torn down meanwhile
- new patch: fail the requests of sessions that are torn down
- new patch: don't wait for closing sessions when the client is fenced
- new patch: don't free snapid maps that are still in use
- new patch: fence the client if a snap message is cut short
- new patch: check the trace length of snap messages
- new patch: fence the client if a split realm cannot be created
- new patch: put the split realm if the snap trace is bad
- look up split inodes: wait for inodes that are still I_NEW and retry
  instead of skipping them, looking up again those whose instantiation
  failed; check the realm info before the lookups

v2:
- new patch: move the snap client fencing into a helper
- validate the split lists: fence the client on a bad count
- look up split inodes: look up missing inodes again under snap_rwsem;
  allocate the inode array with __GFP_NOFAIL

Max Kellermann (43):
  ceph: assert mdsc->mutex in __verify_registered_session()
  ceph: don't unregister a closed session twice
  ceph: don't take the root inode away from the mount request
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: don't look up a new r_parent with ceph_get_inode()
  ceph: add ceph_find_inode_nowait()
  ceph: don't wait for the reply directory inode under snap_rwsem
  ceph: don't wait for the inode of a long snapshot name
  ceph: drop a reply if its session was torn down meanwhile
  ceph: drop cap messages of sessions that were torn down
  ceph: don't let session recovery override fencing
  ceph: don't export caps when the client is fenced
  ceph: use the target inode of a LOOKUPINO only if it succeeded
  ceph: don't wait for I_NEW inodes when removing session caps
  ceph: ignore stale OPEN replies
  ceph: don't add caps to sessions whose caps were removed
  ceph: move the auth cap of a forwarded async create in a helper
  ceph: don't wait for an async create under mdsc->mutex
  ceph: assert s_mutex in ceph_iterate_session_caps()
  ceph: keep the position of a cap iteration when a cap is moved
  ceph: don't move the cap of an async create to a torn-down session
  ceph: take a reference to the session of an async create
  ceph: don't dereference a cleared snap realm in async creates
  ceph: fail async creates whose session was torn down
  ceph: complete async creates that fail before the inode is published
  ceph: fail async creates that get -EJUKEBOX after the submission
  ceph: don't kick cap flushes of a failed async create
  ceph: fail the requests of sessions that are torn down
  ceph: don't wait for closing sessions when the client is fenced
  ceph: don't reopen the connection of an unregistered session
  ceph: don't reconnect sessions when the client is fenced
  ceph: release the global snap realm pin only once
  ceph: don't free snapid maps that are still in use
  ceph: move the snap client fencing into a helper
  ceph: fence the client if a SPLIT has bad split lists
  ceph: fence the client if a snap message is cut short
  ceph: check the trace length of snap messages
  ceph: fence the client if a split realm cannot be created
  ceph: put the split realm if the snap trace is bad
  ceph: look up split inodes before taking snap_rwsem

 fs/ceph/caps.c       |  39 +++++-
 fs/ceph/crypto.c     |  39 +++---
 fs/ceph/export.c     |   8 +-
 fs/ceph/file.c       | 105 +++++++++++---
 fs/ceph/inode.c      |  50 ++++++-
 fs/ceph/mds_client.c | 323 ++++++++++++++++++++++++++++++++++---------
 fs/ceph/mds_client.h |  13 ++
 fs/ceph/snap.c       | 225 +++++++++++++++++++-----------
 fs/ceph/super.c      |  17 ++-
 fs/ceph/super.h      |   4 +-
 10 files changed, 618 insertions(+), 205 deletions(-)

-- 
2.53.0

