Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386299;
	b=RgONmoeGSMEj1Z6CbmVa70ALHh5AVN9ZF3GfNmo9OxsxQPQTX2tTopM0ZJOBGnia2jDl
	 C4iDL/VDXW2kBmNlI84GyYCnvDmb1JbVay9jrmVBdQsbE24OevzzzejvgbkUhAUylrXjc
	 RJieTQX8Nx7k/XrwvCN0wyBt41fEM8X1wiywTy22W8UEcXA1kSoQ2gP21mSzcnwxCuW11
	 9lGpwHWEMQWYOvF7D4hh+CbAT53E4lx56UCn9gLYPPnms2xa3jpR3BZj8xxb8RknuoS9q
	 vknWLhhor0osrYkSi6iAz2tx/fazv8OZjbCTn+cCnwf3QUjSZt+tIX+T+FXw7FMVw3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386299;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TLebFopcbe0UlQKvFyjZD9Qan5mwSxXglr72MlFItrI=;
	b=M0Jwd+8ZHeJBkB4B27cUhbSyHgr6kbaaBZlstk50vDir/ux+dhsSEEig4SarWJ69VgE1
	 1MVgqRom9ZnEe14BU8XpjygsvnmFeGBNjZPPW8Vre5g3SQIDFaQNw+OuNx6uyN664Xvsy
	 RAjVCZlWW4EZ94IK/PEXRFd4nB8sijQSenQMYFOYW7D7ZHiB6B5MR+2OmaFTkEho5EGur
	 OwlWis8xsRG0zIe4G2Wd/DtMZtdlkS77UeJkDSo+Q2tJqTw4SPK7OioxN+6/terr6VfQd
	 UZv32NDo8ulyHTnaI1DSxXxuuCoT7rKuJbsJwVMzuibE349bmpfIIcpqai1QKCAm1iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNScthEo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91C6606A31F;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNScthEo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797386299;
	b=b1ZQgNLPWfoMxUjywnkFSFGP0TDCWutP2M+dYWzIdxw7rL51kGCLWrEcO4qevAjdcS9F
	 b/dnv3MlahS1snPNRlcAP5LP0An6za5x4on5wVj982Ub0bdNFRtG1NkO4kNktM2rtkazm
	 908vzgDQ+XQ76q27rrT6FlbYUpHoGxO5Bbopg061fHuLhou+QNt+ZcAWg5CimS8gttjUo
	 73/bz1gdiw5JHT/xpKHbsQZXdGnnHb+y8OaZFye0d565bafkOJXkYgxT/u5Oxrv1K5kWE
	 K2wxy77t8sJZhMhDuIBlIbThyuOZRBo/zaaSpXCtUhk49RHSInqvCnkfxEtcsoCyCjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797386299;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TLebFopcbe0UlQKvFyjZD9Qan5mwSxXglr72MlFItrI=;
	b=k5lFegkkuQ2YIzQ3vDig3Y2/FHewXgggXcYaPRZw/rIHX9puy2Toct6sYrflIKSJggzs
	 fK6jQadfNJQkw5CUFwH7b5gMtf+Q0vWK4Xv8q2xjvnrm0kNzpDpzcH7pRC7b3j5c+ZVp+
	 BeeyVMJDiAteFZlgAZrkFW9qFWXG9S7YDM9C0k8mfGfzruo6LN+zot4eZDZoFKk8AFjOy
	 yKdg1agwyM76oUTd0jvvK2CZYQE1ARA5XXsWkJrzOIxyFpJmLmJep+/MagFk7TZBubomi
	 dBownlAdP+htahLJdn+fAnvMaNPbusbMmo8vTdiaqbyV3gSRz5vKd8qNymP/vKrfpoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E74F61F00936;
	Wed, 16 Dec 2026 01:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386299;
	bh=TLebFopcbe0UlQKvFyjZD9Qan5mwSxXglr72MlFItrI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LNScthEoBiaNvgUsg6CFSgIB4qYplBQokDFsHCy00K2XILNjcSve+vfln8rUPrnjB
	 Qgr0FRqp+IzHM282naM9awc1VbL8X82gyTTanQB/RyBEqKnTzMPoCXh2MPnwVbTK7d
	 cXTsSx8FqInvbVwX+xNUkJXJcD0gT1i3wWY9lawhIvaQkX7bgnkcs2/HxyI8iF7/n5
	 nGUL70YaaIdUUU2CMeyhp4WUNxjFIuyyBY6+BugqqUoLs5bxc9WWe4nY0RdJHfSOjP
	 MJSu4RVkTnIH5QEoIXz0ER6URFK4tj+RivPhpT12rh8mX3BHEfSOvvbpCCKFQX217t
	 yUQl02kL7Vfqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7488254428;
	Wed, 16 Dec 2026 01:58:18 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v3 0/4] ceph: tell the MDS when a closed file no longer
 wants Fr or Fw
Date: Wed, 16 Dec 2026 02:58:03 +0100
Message-Id: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNyw6CMBQFf4V0bU17eRVX/odxUcpFapCStqKE8
 O+2uNCNcTnJOTMLcWg1OnJIFmJx0k6bIUC6S4jq5HBBqpvABBgUnENJFY4dbawZqfOyR/qQg8e
 GZpmsFUORliBIOI8WW/3cxKfzm929vqLy0RYXnXbe2HkrTzzu/kYmThkti1QIEHml8vao+tmZv
 TI3EiMTfDTAxE8NBE3NBXJsUVZZ8a1Z1/UFbzTNKxUBAAA=
X-Change-ID: 20261127-ceph-drop-stale-wanted-44abc0e83728
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797386296; l=6125;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=9XF/r79+JX/GnCnoTBp/rUX1Y2R8EbYlW1fzbz5INm4=;
 b=X/9x7p8gL6wRZxE+hbf+49flaUvAtpbtol1fAy/axucB58z+hL/rFY3Yzp36tPN/LbN5uFlhi
 mKeJL//hCzzAI9qWjeAGZpJJ2pEC4UDIRLRAn0wKdbyOfkNWdAuQ8Ti
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A single "tail" of a log file from one client can make the writer of
that file on another client over 1000 times slower, for as long as the
reader keeps the inode cached.  This was reported on ceph-users: a
simulation that runs in 38 s took about 15 minutes after one "tail" of
its log from the cluster front end.

After a file opened for reading is closed, we often keep the inode with
only Fr and shared caps issued.  These are all caps we retain, and since
commit fdac94fab799 ("ceph: skip updating 'wanted' caps if caps are
already issued") nothing tells the MDS that we no longer want Fr.  The
MDS counts us as a user of the file, chooses no loner, and keeps the
filelock in MIX; the writer has no Fb and every write() goes to the
OSDs synchronously.  Nothing in MIX revokes our Fr, so it never ends
until the inode is dropped.

Patch 3 sends the cap message when the MDS still has Fr or a write
cap in the 'wanted' mask of a regular file we no longer want and whose
Fc we don't hold.  Patch 4 checks such a closed file at
caps_wanted_delay_min, like a closed file holding write caps, instead
of at caps_wanted_delay_max.  The writer is back to full speed 60 s
after the "tail" with patch 3, and about 10 s after it with both.

Patches 1 and 2 fix two older problems that patch 3 makes easier to
hit, found by Alex in review of v1: an older cap message lowering
'wanted' could override a newer one queued before it, and a cap
message that failed to allocate was never sent again.

The same bug is in libcephfs; its fix and a qa test that fails on both
clients without the fixes are in a ceph pull request.

Link: https://tracker.ceph.com/issues/83627
---
Changes in v3:
- Patch 2: queue the inode whose cap message could not be allocated on
  a list of its own until the next run of the delayed work.  At the
  front of cap_delay_list the same run picked it again and again for
  as long as the allocation failed, up to 5 s per run, and kept the
  other inodes waiting (Alex).
- Patch 2: mark the cap that lost its message instead of setting
  CEPH_I_FLUSH_FORCE on the inode: with caps from two MDSs, a message
  sent to the other MDS cleared the flag and the lost one was never
  sent again.
- Patch 2: keep the inode queued for the retry while one of its caps
  is marked: CEPH_I_FLUSH alone did not keep __cap_delay_requeue() from
  moving it to the tail of cap_delay_list; the retry needs no
  CEPH_I_FLUSH.
- Patch 2: when ceph_put_fmode() leaves the inode queued for the
  retry, set CEPH_I_IDLE_CHECK_BIT and have ceph_check_caps() queue it
  on cap_idle_delay_list after sending the message, for when its last
  read or write is caps_wanted_delay_min old: a file closed while
  waiting for the retry was otherwise checked again only after
  caps_wanted_delay_max.  Set the flag too when the failure moves the
  inode off cap_idle_delay_list, for a file closed before the failure
  was handled.  Keep cap_idle_delay_list in expiry order, as such an
  inode can expire before the ones queued after its close.  Other
  checks queue the inode as before.
- Patch 2: leave an inode that was queued on cap_unlink_delay_list
  meanwhile where it is instead of moving it to the retry list.
- Patch 2: if the lost message carried a flush, kick the flushes
  before sending the message again: the MDS took the caps it reported
  as the acknowledgment of the revoke and handed them to another client
  without the dirty metadata, while fsync() waited forever for the
  flush.  Stop kicking at a flush that could not be sent, and kick at
  most once per ceph_check_caps() or try_flush_caps() call; after that,
  queue the dirty caps behind the unsent flush instead of sending
  anything newer, snap flushes included.  Look at the caps again after
  the kick, as it drops i_ceph_lock: the cap may be gone and the dirty
  caps flushed by then.  Flush the snaps in ceph_flush_snaps() as
  before while an async create is in flight, when the kick does
  nothing; otherwise queue the inode for the check that kicks.  Walk
  the cap flush list from its head again after each send in
  __kick_flushing_caps(): a flush ack that comes meanwhile can free
  the next entry.  Pass the oldest flush tid in these kicks, so that
  the MDS acks a flush sent twice instead of applying it twice.
- Patch 2: do not queue the inode if the cap was removed or replaced
  meanwhile; print the allocation error rate limited.
- Link to v2: https://patch.msgid.link/20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com

Changes in v2:
- New patch 1: queue the cap messages of an inode one at a time and
  send the latest 'wanted', so an older message no longer overrides a
  newer one; hold a session reference while sending (Alex).
- New patch 2: force a cap message after failing to allocate one, as
  the requeued check found nothing to send, and run that check at the
  next run of the delayed work instead of after 60 s (Alex).
- Patch 3: skip caps holding Fc; the revoke of Fc tells the MDS what
  we want, and reading 2000 files cold no longer sends 2000 more cap
  messages.  Move the test into mds_wants_unused_file_caps().
- Patch 4: queue the early check only for the files patch 3 sends a
  message for, using the same helper.
- Link to v1: https://patch.msgid.link/20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com

---
Xiubo Li (4):
      ceph: don't let an older cap message lower 'wanted' after a newer one
      ceph: send a cap message again after failing to allocate one
      ceph: tell the MDS when a closed file no longer wants Fr or Fw
      ceph: check the caps of a closed file the MDS thinks we read sooner

 fs/ceph/caps.c       | 395 ++++++++++++++++++++++++++++++++++++++++++++++-----
 fs/ceph/mds_client.c |   2 +
 fs/ceph/mds_client.h |   3 +-
 fs/ceph/super.h      |   6 +
 4 files changed, 371 insertions(+), 35 deletions(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261127-ceph-drop-stale-wanted-44abc0e83728

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


