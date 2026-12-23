Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016530;
	b=nPzqr6ucJTZi6shFmgsLAqE6auYtW5lLdpGn/dfeyyOHfYrxHX+pl0thnHIDaxPctO5P
	 nppXW/w5YzsaQjJMw0nvvSipHKYX9hnfko/nr45L+SuyYjRkVvewjJhY7dyu8q1Tv6gDM
	 oXcuwJBMp9hOzdiaB8QVA45dijldYfyp+Fz1B/oK0Jkots8KEn/QxMJ5+GmicV0R+LY6y
	 c1GbOYaLP/dR5015Ph4DlpBuYIZfa9K1yu7h7tbCR8V99bCX68HexbjJREs86j/8FyTny
	 JC2Q6bKXTCbf0KMdYQqXDrmgDh+/PjKyXH+0cJs514dk/wSUqKK7AaptAyCPP1jwddQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016530;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=l4s0zCUUz17S1Z+63BqL/T7+vY9n5hDlueh1SYHRcL0=;
	b=Wl3GUD2yB7W1H0c7LaWALCnXeBlGsQ2LFo1vDa4CPIxUjQx3vwTEHoEMGF0Xj004zyhn
	 PyTKYQNMdNfKSqy9vuoD/lt61qFQzGU+bzE10xwfMPo7zLIDyOylNxk/dshyz/uHlfErh
	 qBnIWYIZUsu6AiZYAPuPyev3rUFKAE0BXk4lwVPTfyctWT21seof7PDnxLdWtWvCgAFmo
	 9yOo+cnAbNl1MGBRqGLberlO7zg6SyItWfPz+bHTKeBvLGECT1kf8scOvVJZ5Xnic4jjp
	 SWWwvU1lIjrX4TUzHs3o3/ZrPme/A80zH9b68lcBBhNgNlvpE6ZyleLUUEwuKTqbpMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ck/TjIS7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64782606A337;
	Wed, 23 Dec 2026 09:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck/TjIS7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798016530;
	b=NhX4NcVIC5qp49oMOiHqwWw0rIa4AIFdIL2pkwrCJxJ/zzVYZ7+kUKpv7hUSihwosTFk
	 FJ7Vvy54UH2l8kj8qiF6cKs5csPit7fqpPuuIrAChDyRVPP7JxMzT3yLa5f2zoBBA+AUw
	 VQ8/plYHe6R6wF606hQa+quOfJYvM2tWmNy/y+JksEo890QueMWV87AqC1Ug/LvgOn1DU
	 +W14OF2NDMMjDndkn1xltcujQkcDmC8erR/9y7b4n1xaIYNFIAobNVhUlN/Hl0Qyam8/Y
	 Qu2UzuOMuT4Ev8+CPiCV6fv1VhkLAz4c2x53cKJgyKBSY0iUe5I/ITBTd4wu3J67w/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016530;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l4s0zCUUz17S1Z+63BqL/T7+vY9n5hDlueh1SYHRcL0=;
	b=GH6lNh1qaA9MdTCLeFBikzlwFp42Bftr/0GCWuOmAoJwo7k94dAgQsOpncSmTufDzB9k
	 CmXu1CwqmeL3ST0XDsfVCZYVWZHFL6DYu3iX5YsnEFRwA66tT5XTDM5rC3zqR3qCOLiLu
	 1EziKlhkXr/DaMN7qt3LNwFMqyoZCpvwKhqrq8/m7L2BfOBGBKzdELCNK52CrHnwuCZYo
	 B/QsYqvlWlCZOF2COx3EAk07p6i/l5Mbu/ezHzMBfFizMEoEAPqH1W2Tcb2j9Pjq208YP
	 jIYEzr1w3jVI+IrRI53BC9bqqZyyunqpd1MLH2VFiz05edaJwfYUCAe9fAHWY/atqcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CA7E1F000D9;
	Wed, 23 Dec 2026 09:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016530;
	bh=l4s0zCUUz17S1Z+63BqL/T7+vY9n5hDlueh1SYHRcL0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ck/TjIS7izVOSqAfM106xlOD+sKOr+ahXWo3MgxR81g8Tj0myHqYegAABKuble1XD
	 lx+RZ7bspF8ClAesJuQHxq+VBssqtSY9tHx0+Ny/j5T6mmhmIa+b3TUntO8e7vXp4x
	 0KUw9V+zY984+9j4oaC1dSWCqwjK6q+MJ9FIyYjC2oh6Z8id4ItJuck0YkIwOh1lQT
	 x9GVp65vGCOJg4n774IuCexjYrATeXepanvPUvR/v2GSawT7LaIjDXFoASMUQ56n2h
	 XI2O+di97HxL7uO3FKCd3Dq4eQCKjZFkqze7y8Yk6ScyfYIoEy3RA3gt4g+F8vCNKb
	 T6RDuXc/Tjyrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 745DA56ECF;
	Wed, 23 Dec 2026 09:02:08 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v3 0/2] ceph: fix MDS requests left on a wait list
Date: Wed, 23 Dec 2026 10:01:03 +0100
Message-Id: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-0-72a73b04e011@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42Oyw6CMBQFf4V07TWlvIor/8O4aMtFapRiCygh/
 LstxoQly0lOZs5MHFqNjpyimVgctdOm9ZAcIqIa0d4QdOWZMMpyylkBMgWFXQO1/oCQxvZg8TW
 g62EQNbT4BlHymqu8EpQi8Z7Ooh+vjcv1x26Qd1R9EIdFo11v7LSeGOOw+/f4jt4YQwxljimnV
 SYo42f1mJw5KvMkoTeyrbHcY2TeKDMsEpVLlmV0a1yW5QstAUboNgEAAA==
X-Change-ID: 20260827-b4-ceph-fix-abort-request-uaf-new-a98f8c6da00e
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>, Sage Weil <sage@newdream.net>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016526; l=4205;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=oEZ4l7RlXj3vk3Zn4Hnz8608vkZLtoiNkEAL951I4MU=;
 b=wdNgnORncbbkAvL6zkN9P7A3mpmNNnOkpMPyRvMiss/c7e407dGLMCJzp0RcysViEViUTqAAS
 R0Hz5kcbWy0AdSW0umPeosrvUoE3TcsAz6uoFcA/GzRrJ+bHrqCXt6r
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

An MDS request aborted while it is parked on a wait list (r_wait) can
be unregistered and freed while it is still linked, and the next
__wake_requests() walk of that list then uses it after free.  A
forwarded request that is still parked can also be added to a wait
list a second time.

Patch 1 makes handle_forward() take a request off r_wait before
resending it, as the other paths that resend a request do.  Patch 2
takes a request off r_wait whenever it is unregistered, and unregisters
an aborted request that is still parked once its waiter is done with
it; a request in flight stays registered for its unsafe and safe
replies.

The use-after-free, as first seen (trimmed):

 refcount_t: addition on 0; use-after-free.
 WARNING: lib/refcount.c:25 at refcount_warn_saturate+0x6a/0x90
 Workqueue: ceph-msgr ceph_con_workfn [libceph]
 RIP: 0010:refcount_warn_saturate+0x6a/0x90
 Call Trace:
  <TASK>
  __wake_requests+0x3af/0x3d0 [ceph]
  mds_dispatch+0xad/0x240 [ceph]
  ceph_con_process_message+0x88/0x1c0 [libceph]
  ceph_con_v1_try_read+0x316/0x6f0 [libceph]
  ceph_con_workfn+0x1f4/0x500 [libceph]
  process_one_work+0x234/0x600
  worker_thread+0x1e5/0x3c0
  kthread+0xf5/0x130
  ret_from_fork+0x24a/0x360
  ret_from_fork_asm+0x1a/0x30
  </TASK>

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v3:
- Do not unregister an aborted request that has reached the MDS
  (Alex).  v2 did, and a mkdir killed after its unsafe reply was not
  replayed after an MDS failover with the journal paused: the
  directory was lost.  Unregister only a request still parked on a
  wait list.  Unregistering every request without an unsafe reply was
  tested too: it loses a mkdir killed just before its unsafe reply in
  the same way, and leaks the caps the MDS issued in a late reply (a
  killed readdir of 300 entries: 2 caps held, 302 issued).
- Take the request off r_wait in __unregister_request(), not only in
  the abort path.  A forward sequence overflow aborts a parked request
  without the abort path, and a further forward then unregistered it
  while still on the wait list (WARN + KASAN use-after-free, on base
  and with the abort-path-only unlink).
- Unregister a parked request whatever aborted it, not only when the
  wait itself failed: a forward sequence overflow and an interrupted
  file lock wait complete the waiter with 0 and left the request
  parked and registered.
- New patch 1: handle_forward() resent a forwarded request without
  taking it off r_wait, so a parked request was added to a wait list
  twice ("list_add double add", and a BUG with
  CONFIG_BUG_ON_DATA_CORRUPTION).  Patch 2 relies on it.
- Drop the handle_reply() change of v2: the abort path no longer
  unregisters a request that has reached the MDS, so it cannot race
  with the trace fill any more.
- Link to v2: https://patch.msgid.link/20260829-b4-ceph-fix-abort-request-uaf-new-v2-1-b5e73c6b2550@clyso.com

Changes in v2:
- Closed a race between the new abort-path unregister and
  handle_reply()'s trace fill: the fill path links
  r_unsafe_target_item onto the inode's unsafe list without
  mdsc->mutex, so the abort path can list_del_init() the item before
  it is ever linked (a no-op), after which the fill links it and no
  one is left to unlink it -- the item then dangles past the request's
  lifetime and the next link on that inode trips DEBUG_LIST ("list_add
  corruption") (reproduced under victim-kill + failover stress).  Take
  mdsc->mutex around the link and only link when the request is not
  aborted and is still registered in the request tree.
- Link to v1: https://patch.msgid.link/20260828-b4-ceph-fix-abort-request-uaf-new-v1-1-96e480d5a028@clyso.com

---
Xiubo Li (2):
      ceph: take a forwarded request off its wait list before resending it
      ceph: unregister aborted requests in ceph_mdsc_wait_request()

 fs/ceph/mds_client.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20260827-b4-ceph-fix-abort-request-uaf-new-a98f8c6da00e

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


