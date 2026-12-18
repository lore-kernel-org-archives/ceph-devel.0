Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596736;
	b=k+Yb2jCt+xV/hofbkna1G2+9d3+A7j+wzhID4S3SIhHXbOcD8lg44QY3d+pfKhdcQ1sh
	 rxrDVLQBaG67z78HhPUEez4QTaGrgSCGy2c66M8MUjZJSRNgguk99UqxB5AuKHX2O6VJy
	 9gF/JnUgOPNhJDJDjelqJcwGU1zm0coBvrM+TUu2AbB4l01nzbPXv+c377Tr1o684AtlR
	 vgOOD9giu/7F3j+/k45KM7a47nuq4p6QkQb84y9136TVL14zL+cOvnrQD+2i8wcWxWbuG
	 bdedGtfz11jzTe7X45RE0RLLqJb0g4abVP7tCJ/EcTTqxAVmlQ5KmdwHb0ig1JbeXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFN6yjJ2c1sP2LDoQQ04uNKMUN/aPzyERUfqjNVuAiw=;
	b=As5+RhA6+/BfdxWQYKy1OUDIvFWbQyr3qsiuIzk0mK3fxLnaf9vkCLLx9Ieh00HdP18W
	 hSoBZ2LtDUTOiljyutRYD6L35uGpnJyFIPO80nXBv5hi5yh3q9i1x/yVRnX+5ONeIAXfX
	 Re4Qun6mljB6+nAn53FIvGBPa5iICDpO4lMwviv5fA77WNJtCdn7OmNGoipnUBZuqtqWv
	 L2QrCBm+QCf4NMDZlJESw1jllvIu9EPSWR/WulEejKfKTAtDlsjWEnOMH5/h05wY0aSRk
	 mLVxHZLqiU8KmeQDDzVk28/0APDsIMpD953dZLApKy81UQeQeh8oxrmA7hGTBXaLwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GAdYY66l;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287B2606A33E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287B2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GAdYY66l
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15385995e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596733; x=1798201533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFN6yjJ2c1sP2LDoQQ04uNKMUN/aPzyERUfqjNVuAiw=;
        b=GAdYY66lcGow+72ls3G9m5NDNAer+skD9rUIolua6J6oHoSk0zTENicOnKjR2q8Wf1
         Nw2u/lIoqcfmtGhvK1Xw6i2G+yllShHRBAWq06qTnfU7kWClxwiJiv8WhCu2u2OjQOAB
         Vd9rzwNnqmc19sRs/agcCQLzNNHAKCqf46ulRCmWQmoZ/FgLNPoLAknEm6N4L6UKSHtC
         j1t7qqPMxrsHJ7CS5NPkeEilFC6LROOB71EBtwdPlx8Z5I1ZAIWxKXQb2zhyUVA9lRd0
         4Zcz9Ym80pLsQaGRQKI+5nEZouvKi0ChPoIyknRcMvEQheczgndcuhEDPJKQcizsG0Mk
         rxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596733; x=1798201533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFN6yjJ2c1sP2LDoQQ04uNKMUN/aPzyERUfqjNVuAiw=;
        b=TjFwii81b+fWRlfcFTNu4TybH5OTnfPkubY8FJfaQOtyNKK/OKtQnm7tmTEX53UEQT
         LwNIQvUVWlvYuEiNfYUuixMM0Zw/xujLAtSnV0sEnZSGp4IFE3F7KZbKPJctdVSW5Vto
         C4tgpOzFUvs9tLwopgsfjUeAFNTj2v2vEhR+tln5KhAz0THMDUOaVYx0XucafC8qUOnC
         DjvcyEYUgiX3ftnK4vRzyOy8/a7WzVUQkQhTSJqJsKuh45o/QpjFZf2+q9OFHnOkDidD
         PrkKE+Oad9+jPncCcpIgcmjXFC6ZVowGnwz7X6bzSfgbxv3oTo3s+PTB3k5jN+2lQ/0E
         nZ7w==
X-Forwarded-Encrypted: i=1; AL+hErGdpJ1LxBJNjU5lzbudEBHEFzqrnyDJTQnn4p0e0XM9VTHxQbZBEEW5KMS7xOTu5Sw1dl6QItGZe6PE@vger.kernel.org
X-Gm-Message-State: AB4q+uEFPXHIS+/lKzb5akywQIEIpJ3yd9jgV3Mzf6yefPEuT/gXicbw
	/Lv7BVoIg7ZFpwbp6HyoXdUT4hb7fAH3L1jRLxCM8ip/3m4hwY5ir9ljXejH5o5q8xy5dBPW47F
	/ukTg+7k=
X-Gm-Gg: AZFdTZe4cf24ufEk44fBQuf3acf7Qzn6sT2tFCaSJ7E8aoolYZ13DNFJvMVDPnkWqxB
	4tDc1OaNtHyrIfoxfczdq68QLlJn/snwTO1+jbgcrCNYfqChL5b1WWee/LRsjMHAz/gpD+E4FsN
	cjxbbUiFF+io7dXoiHOhZWuCzLPb5DXouXduu9ev25W8eDjOeIX21CciMHnTcuULULrsnGeFeHx
	BinPXPSdfSU2vE8HChYPLScg6bB/7ETU/4u4xmf7FUjldcztTJHpjbNHvtW3gZntWOUmNqAYE61
	hxHAm2BjM2DondYH65HhbCf/ny0AhRUzjhWMUA19E0I8ttxfCGZITO8x4JQ2nFmybJYbTnK3ISS
	1fegxa6Npu13sqHJ1mVw+Z2poZMZPJQHX+qMgcxa17gyyrK+iGpHJ02VrL4j4W3jRuhUcJEtU90
	1iHdMxJuuhrTwHcIJmOHLgy7lwb4Vjff/2Cln5RV8scWK9+EtkTfPw2AZOG8xjZnx7NFPRNx3ux
	+2Zo3byb/IgXu2tbHPRuBildvDCz4OxooTC7FuIm9rna1BZZqK26mQbpnpC5aG76BGG/1ONxkYQ
	YAHwJhW8xbQ2jrmk4UZlH1hBEMOts4vftCGUowbJicKnEtyYXvS5Lq2V3QdBGQpUuMNYq2oIeMd
	wuc2S8+AkDJeepbXYh57WnufrrOYVIKwMQGPPfCoVl+dTOjyAys4=
X-Received: by 2002:a05:600c:3ba3:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bda1d9f21bmr71751685e9.6.1797596733496;
        Fri, 18 Dec 2026 04:25:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 00/51] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Fri, 18 Dec 2026 13:24:34 +0100
Message-ID: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

- 1-23 fix the lifetime of requests, inodes and sessions: replies and
  cap messages of sessions that were torn down, waits for I_NEW under
  mdsc->mutex, snap_rwsem and s_mutex, recovery overriding fencing
- 24-38 synchronize the cap teardown of sessions with async creates,
  and fail async creates and unlinks that are lost
- 39-44 fix the teardown of the sessions of a fenced client, reconnects
  and the lifetime of snap resources
- 45-51 validate snap messages and fix the SPLIT deadlock

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/
Link to v3: https://lore.kernel.org/ceph-devel/20261216171224.1546604-1-max.kellermann@ionos.com/

v5:
- new patch: drop the pins of a request only if it took them
- new patch: don't take over an existing inode for an async create
- new patch: don't wait for I_NEW inodes in readdir prepopulation
- new patch: release the new inode if ceph_get_inode() rejects the
  number
- new patch: count only hashed inodes in total_inodes
- new patch: don't replay aborted requests
- new patch: fail async unlinks that get -EJUKEBOX after the
  submission
- new patch: reject delegated inode ranges that wrap around
- don't export caps when the client is fenced: move the helper to
  super.h
- don't reconnect sessions when the client is fenced: also after a
  forced unmount, and in mds_peer_reset()
- don't wait for an async create under mdsc->mutex: reject replies
  before the deferred resend, and cancel the resend when the request
  is unregistered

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

Max Kellermann (51):
  ceph: assert mdsc->mutex in __verify_registered_session()
  ceph: don't unregister a closed session twice
  ceph: don't take the root inode away from the mount request
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: drop the pins of a request only if it took them
  ceph: don't take over an existing inode for an async create
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: don't look up a new r_parent with ceph_get_inode()
  ceph: add ceph_find_inode_nowait()
  ceph: don't wait for the reply directory inode under snap_rwsem
  ceph: don't wait for the inode of a long snapshot name
  ceph: don't wait for I_NEW inodes in readdir prepopulation
  ceph: release the new inode if ceph_get_inode() rejects the number
  ceph: count only hashed inodes in total_inodes
  ceph: don't replay aborted requests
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
  ceph: fail async unlinks that get -EJUKEBOX after the submission
  ceph: reject delegated inode ranges that wrap around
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

 fs/ceph/caps.c       |  28 +++-
 fs/ceph/crypto.c     |  39 ++---
 fs/ceph/dir.c        |   9 +-
 fs/ceph/export.c     |   8 +-
 fs/ceph/file.c       | 114 +++++++++++---
 fs/ceph/inode.c      | 120 +++++++++++++--
 fs/ceph/mds_client.c | 358 ++++++++++++++++++++++++++++++++++---------
 fs/ceph/mds_client.h |  14 ++
 fs/ceph/snap.c       | 225 +++++++++++++++++----------
 fs/ceph/super.c      |  17 +-
 fs/ceph/super.h      |  17 +-
 11 files changed, 731 insertions(+), 218 deletions(-)

-- 
2.53.0

