Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851147;
	b=LVG3B6VCogUdUyKpgOpwnMm6eexWLKT1jY16Er/LnGXIKAONIfTQMdFTugFjcHk4L3mP
	 yKHCwEWLnxlJwXgt20yUezQvzDQG/XtyMTdKNsnofSLslj90lNyuOJmni5c+MJaajy4nN
	 v3zR1n2BvK2UE2nzFySEdg1LL+dBjMj4XKbh9f1y8JQkBSQdo7mh33rgmxBX6y4x5XtpP
	 JaTiQ5bwPOY26Qfa/rifxUlokl996XRjK/9//CWaoDNAkz0ulXKkAKPgUSZoghO2AVzZj
	 G6Rgq5ifFJVNx4ERwIjZbnyj3Jg9B8isHGvUPLdyWffGzLLbkfdym1smvlaMFMaxAqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851147;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=JylwohmJ4jwv3yYaxKbJ4gpbXRvyQiO7o9Cz8sXYWxA=;
	b=OpeTZNVAI7fol/syPztF4aNefhxqJwvK7zoXoNObgfqKyOBbBKPbygxBspOQu0g6zLSg
	 oD3kZLEUvG61iWXXer3CjHU+PB63BDbeibLmUbXRvZDIFVRgyrYMxP2kj9EylaWIkGLws
	 RC/m5M2XK0T9gORdsZc/vxQrBZR3/IjFN/dnRbe6NgLrC1vE3sdqYayIprNOK0gaoLa2Q
	 P6oZ1qz9Z71bL7Hr22iOiVxmlq31zz5glNIcq/pH4A3oy17lGhXuVphU3y3ep+SyjZyBE
	 VzUJjgb50TZLgYoaKOpcvzrV7UMsjjFTkb+CvQU/DiAHfoO9VAf9cafhFm4BdQySVTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doGXp5mJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9818A606A31A;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doGXp5mJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851147;
	b=oLbA8OvHRdLywMht68ZGgpRFlhoff5mSO8safvTQD0DRd4AOiT6JgSwOib0CFMKuNJ9W
	 6ReIN60+jvOi/58xes0rKBCpeb2/KbWcLuPP74QAFDu0AHCY7/2bHiAA0wf2XPbLTcGmp
	 ACQEkQyXTddq3av3Z1gckomRAvzWSTTNe6yRjEVRogexgTR9H7E4ow2RQGFJR/hQw73Wv
	 kFjmwC5pLTX073z37tY9bZbVrvtHLEYX9Fb5IiIMTZnMKjOTkob2M7dtRaLL3N2dr8CEY
	 7Mne4ywBrGYqzXUV6EK7wGMvUrx4cxDrmOrTPnYUeNWkBsnxXJqmL/FLposDnqkHWQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851147;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JylwohmJ4jwv3yYaxKbJ4gpbXRvyQiO7o9Cz8sXYWxA=;
	b=Bso7yLxUOtNZofIlg13KdUk57FvRS/caWq3Hx5EbDkWHXQ8hAQARbTn9Svn63oxgyRq9
	 i6vjmT7yT7vE13ln+QqbAVj6f7rYKq/Koa07GlpYbfPNeezLPAdHdtmwSzXm/lv6nIw4+
	 xr3Rh1sBao+WRT65sLoyTMjzxZc/Wrmzc4Pi2NQZBPl3bGGgEm34ASw8qfMIzWluBs72n
	 0cNca0bHcjDAL05FUbfx1ozh2kou8STHav91P80hgAgGEobeQ8famAlv4jFl4c6EIGdbQ
	 XWHWdKi+xjw3u/sUNMRXQef03am/AZ3OsI6Xw3VpHHs9PFfguIPfv0t/q+dKnBPhIVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B56931F000DA;
	Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851147;
	bh=JylwohmJ4jwv3yYaxKbJ4gpbXRvyQiO7o9Cz8sXYWxA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=doGXp5mJECjD3xUkBD1Q8HM+OupP0OEj4mMA6YjKPi4gLVK++W8ghTz4GhUCpDNzl
	 NpRqMBy1JPzZ0hHGJRGq3Tixk2mYizqcnlRiF1oGI91adDtQBQmBTzdOWeJAo8ii5h
	 8k82I0ogsDcLaqOKqps1TcLWpykDnjogKMtlO5lnvmlxE50nt69nR1K/+dsbdxOLm3
	 1THrOTmHXgAYK7BMK3KWhHWsnQei9JD35d2lRUAZ8zQnfP52NsdazeSSG3fLQMFSqa
	 GHRuchYKKFG/5npJnO8ZgzmyNZKX9BGBJiSrqtAeijraobWuBMs7J+tZBNLYcZR64p
	 qHBW3xsUYq3+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47B64561DA;
	Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/6] ceph: fixes for session teardown and request resend
Date: Mon, 21 Dec 2026 12:05:36 +0100
Message-Id: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0Jm7RimCgRX3sOwKGWQGqWkU4mEc
 HdbvIDLl//+/ysIe8sCl2wFz7MV68YI6pCBGfR4Z7RdZFC5KkkRoeFpQGFJInoWDtjbDwtWui/
 O3BW6rzuI9cnzHsT2rfmxvNsHm5D2kjFYCc4v+/dMyfvjZibMsTwZ3Wriqqbqap6LuKNxL2i2b
 fsCLMDzsNIAAAA=
X-Change-ID: 20261211-ceph-session-reset-fixes-7af54ed5af9d
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=5362;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=rRF0jdY5Xt9SGmKw+0/Azh00w9rspszmjPdrfnwvZwk=;
 b=VvYuUohWMSGwqf6Hv0oOuZigf/cwR3ixNp+VchSNy2QAy50v5MTUblXVRURNnI9dOkrHOUpUz
 r2aOVWVg2qjA1hUs8PcRRp3CxHOhG0ILWj9JApi251kYjM2vT+Ib+9i
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

These fix problems found by stress testing the kernel client against
two active MDSs, with MDS failovers, dir pin flips, manual session
resets and fsstress.

Patch 1 keeps cap messages and replies from adding a cap to, or
queueing a cap release on, a session that another thread tore down
while they waited for its s_mutex.  The cap was leaked, or, when the
session was freed first, used after free.

Patch 2 encodes num_retry from a count of attempts that is never
reset, so that the MDS answers a resent request from its completed
requests instead of running it a second time.

Patch 3 keeps a reply or forward that comes on a new session before
its open, and handles it once the session is open, instead of
decoding it without the session features and failing the request with
-EIO.

Patch 4 resends a request to the MDS it was sent to after a session
reset, so that it does not end up running on two ranks at once and
never complete.

Patch 5 drops a session message or reply for a session that was torn
down after mds_dispatch() found it registered: a CLOSE then hit the
BUG_ON() in __unregister_session(), and an unsafe reply left its
request on the torn down session, where sync(2) waited for it forever.

Patch 6 takes the MDS's message count from the OPEN on the first open
of a session that the MDS kept, so that the MDS does not drop our next
close of the session.

The series is tested on top of "ceph: remove a closed session's caps
before unregistering it" [1]; without that patch the same stress run
hits the BUG_ON() it fixes within minutes.  Testing was done on a
KASAN + lockdep kernel with 8 minute runs (two mounts, two active MDSs
and a standby, MDS failovers, dir pin flips, manual session resets,
flock interrupts and fsstress), and for patch 1 also with bursts of
manual resets, max_mds 2 -> 1 -> 2 shrinks and a delay injected before
s_mutex is taken.  Without patch 1 that run shows caps added to and
cap releases queued on unregistered sessions and a KASAN
slab-use-after-free in __ceph_remove_cap(); with it, none, and no
ceph_cap left at rmmod.

Not addressed here: a manual reset can tear down a session whose MDS
is in up:replay or up:resolve, or gets there while the reset drains;
the MDS then gets no reconnect from the client and evicts it.  This
was seen twice in these runs.

Also not addressed: if the close that a reset sends is lost while
max_mds shrinks, the stopping rank keeps our open session and drops
the open of the new one ("currently open, dropping this req"), so that
session stays OPENING.  We send no cap releases on a session that is
not open, so the rank waits for our answer to a revoke for good and
never stops.  This happens without this series too.

Patches 2 and 4 need two MDS fixes, for requests that the MDS gets
again as retries:
- "mds: run a retried client request once its aborted attempt is gone"
- "mds: don't assert on a retried create that opened an existing file"
An MDS without the second asserts when patch 2 resends an open with
O_CREAT of a file that existed, after a reset whose close the MDS did
not process.

[1] https://lore.kernel.org/ceph-devel/20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com/

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Patch 3: log a forward for a request that has moved to another
  session under mdsc->mutex (Alex).
- Patch 3: set the session's cap ttl before handling the kept replies;
  unregister a waiting request that a kept forward aborts.
- Patch 4: resend to the same rank after a reset, also when a stopping
  rank answers our close, but not when a stopping rank closes the
  session by itself; drop an older hint for a rejected session or a
  stopping rank.  Name the MDS fix it depends on (Alex).
- Patch 1: also check the export target's session in
  handle_cap_export(), and purge the exported cap when it is closed;
  mark the session CLOSED under s_mutex in the manual reset too; in
  check_new_map(), don't mark a session that was torn down meanwhile
  RESTARTING, nor kick the caps of one torn down, and freed, while it
  waited for s_mutex; leave a session that was torn down CLOSED on an
  OPEN (moved here from patch 3, which only widens that window);
  reword the message.
- Patch 2: name the MDS fix for a retried CREATE of an existing file.
- New patches 5 and 6.
- Link to v1: https://patch.msgid.link/20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com

---
Xiubo Li (6):
      ceph: don't add caps to a session that has been torn down
      ceph: send a resent request as a retry
      ceph: handle replies that come before the session open after it
      ceph: resend a request to the MDS it was sent to after a session reset
      ceph: drop a session message or reply for a session torn down meanwhile
      ceph: take the MDS's message count on the first open of a session

 fs/ceph/caps.c       |  44 +++++-
 fs/ceph/inode.c      |  18 ++-
 fs/ceph/mds_client.c | 383 ++++++++++++++++++++++++++++++++++++++++++++++-----
 fs/ceph/mds_client.h |   9 ++
 4 files changed, 421 insertions(+), 33 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261211-ceph-session-reset-fixes-7af54ed5af9d

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


