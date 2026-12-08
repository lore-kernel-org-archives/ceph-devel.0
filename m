Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718554;
	b=ajjoLnjBTyqxqoP3DiBCF5aYsxzCMC4UcecgS03CM+H/iJNDmuMDb5QSLXKgpZy2J8T6
	 DH6D0Ysa8Ok88agexCFzO5K9HqlcRna22NXO8eio/GVE4jU06FhjkW6I1wtDn3ctNCvFk
	 oAF+JL+2VKx/9/4FszdScYG8vu2JaA5S8yg2wrFRPMiMdH7v64HVsIrm6IMEQV19s4bdG
	 oN2kbnEP1qIa6o5ynOPv4XqeD5mIslXBymDeRj8NUxeBOwltlEqyWbBSP3yDmNtGQhTzO
	 Gf+NSWdXKCweRkwgvzxZRLhCpI7r4Ok02rvN0CMkpkHGTRuhW+sRkG7SNkk9aq0DwMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718554;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+dDHJwo1C7YJdcLZQRzktR7vv2pI1r/g9iege/MdkRg=;
	b=BKb87MVeQJXcxrqB+tU+VrQWa2h2Ei5yp9lDJFxbDEv/Tc+Ja4+QHS1VvZ3qFibos4hz
	 FepPA53scOyJc4kMfMow/BBNroG4dDICRjVp0mHBryMZeqbzDXH3eq5gNoxeKlFv45RW6
	 vRLQRN0K9EjLQiPQoXkDB6SAO0L7vvEi/fHwjcSMKntn66i2YmSmh4lyc2eHpeA7Zq4qk
	 r5XIU5qFr+yTrKrW0t8+2ocQNaOAmlu8OAjt+iKH0remJlZtqTxhuWNGSJTZYv7psHqZ7
	 KhMn5Wt7VKDEarfyGMPMYoH/HlvqiOrucMjYO6ntwTLBD6CZo68DI2+e6+T0WWMIxOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuZaDzoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF38606A686;
	Tue,  8 Dec 2026 08:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuZaDzoP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796718553;
	b=qZKIuv/U0ll8dTOQp6oX27nv8KIezEzhlwnm6geNm97HBmgF7vdEsIzrysFkGoZaMcGQ
	 J9kM68xdMIiwsz85YCllHO09w4dYjZCzbfRiqlT01bACBHca7keeTPGS7KpVkYL7+rAeQ
	 7GkUCVTfu7L55P+gXL/KdkxP9Hx7dyOtzQCQgqojMEopB5UjIFvJzidXXkO/EOh82uhTN
	 fsRjlod0kiUcHTZCH4ND5pL1Dkx6xaCMPfohSa3qzP7Y4L0yhQqSXpUdZSRLcWj/6Evu2
	 ovtiJ0tSthOv8AmBCootDDSkcBjSX4c+FWGUTDJEpTYPMQ2PEHdFVEaruswAu/h0Ahw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796718553;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+dDHJwo1C7YJdcLZQRzktR7vv2pI1r/g9iege/MdkRg=;
	b=zbk5j2AShS7q5B0enykvyg2xogrpvD0JmHwY3MO24Q9/PhJM42XaYtDaxHUnYxGbuRn5
	 C6Ej+43+kFLMIvJqw40WuBh1/4W3tO0DH4WhcsFfhl+OBeagSxgLeq0cn+I9/s6twPumv
	 WYsWWxfrJa/vWiLPcgLMAacZlm72Jb3pF9fskz2PIxOXoJ48T2A2KgnnewTVZE2aYjpgi
	 1MNVJt68ow0f+2tRPn+9DtKKiCqafZBQlb5+HgrFQEMJs+k7+1nWV+Xfa9AhveOy9wgVS
	 IyF//lJy8OUIojY7HwX4qDTFleA6tCPfpqv6fn8aggwMOr9DfKiJKu5M4Rx7JdIUEqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F1D91F00A06;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718553;
	bh=+dDHJwo1C7YJdcLZQRzktR7vv2pI1r/g9iege/MdkRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QuZaDzoP3swdi6farTB81pwf+Ru8zmeFKOy857cQ7kmk0RJNTQdKp/EEcpsr99b34
	 IFOP1x0v+Am84KmPzI21zbUODugsUe7Vqk2zxjLdBzfQZcohGgjyDaX3a3ywT9oXa0
	 B6BfbHebGDeMF6BOjLCAg7Th4dOLEU3kbbKdePt8ZwB58L0oVIr3jJcvb+poQFjdhM
	 84Y6y/qaChdRPozQ14X5uJtY+kJtiTALaDMsp/5ob6iFHBsMA3d7HaHzfaWIlXNmGH
	 PgeIDUtddWtXH8ep36ve646/YS/Blh/Is+FwNWHAH2sEujbhKQ3DOjF5IT0LYk7EbU
	 9vVSKfDQzsD0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D07751206;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 08 Dec 2026 09:29:02 +0100
Subject: [PATCH v2 2/4] ceph: send a cap message again after failing to
 allocate one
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
Message-Id: <20261208-ceph-drop-stale-wanted-v2-2-b18e1efea946@clyso.com>
References: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
In-Reply-To: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796718549; l=3520;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=o3W5vh2dQh8CBClEBcD1HdcfZl5iAzxnHHSgYXzT4lQ=;
 b=7Bafs09ZxnAuLWamy8lVkz0qAngFsJsQWQUkkW1QQa1j4ye/RUosl/fB/T/foZJP7WWwotAlK
 e9yowC2LeyVA77fYHrZHKl8tqM8rzjm1K8QprXX6EFy6/GK2v8wggfh
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When __send_cap() fails to allocate the message, it only requeues the
inode for a later check.  But __prep_cap() has already recorded the new
'wanted' in mds_wanted and dropped the released caps from issued and
implemented, so that check sees nothing left to tell the MDS and sends
nothing.  The MDS keeps the old 'wanted' and the released caps, and a
revoke may never be acknowledged.  The requeued check also runs only
caps_wanted_delay_max seconds later.

Set CEPH_I_FLUSH_FORCE and requeue the inode at the front of the
delayed list, so the next run of the delayed work sends a cap message
with the current state, as it does after a deferred revoke response.
It reports the caps still in use as implemented, so it does not
acknowledge a revoke too early.

A flush whose message could not be allocated is still not resent: the
ack of a later flush covers it, or a reconnect resends it, as before.

Reported-by: Alex Markuze <amarkuze@redhat.com>
Closes: https://lore.kernel.org/ceph-devel/20261207134752.1539059-1-amarkuze@redhat.com/
Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c  | 13 ++++++++++++-
 fs/ceph/super.h |  7 ++++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 3211d2785b1e..2879f8d12c9f 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1702,8 +1702,19 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 			      " flushing %s tid %llu, requeuing cap.\n",
 			      ceph_vinop(inode), ceph_cap_string(arg->dirty),
 			      arg->flush_tid);
+		/*
+		 * __prep_cap() has already recorded the new 'wanted' and
+		 * dropped the caps it was releasing, so a plain recheck
+		 * would find nothing to send.  Force the next check to
+		 * send a cap message, and run it soon.  Like the response
+		 * to a deferred revoke, it reports the caps still in use
+		 * as implemented, so it does not acknowledge a revoke
+		 * too early.  A lost flush is not resent: a later flush
+		 * acknowledges it, or a reconnect resends it.
+		 */
 		spin_lock(&ci->i_ceph_lock);
-		__cap_delay_requeue(arg->session->s_mdsc, ci);
+		set_bit(CEPH_I_FLUSH_FORCE_BIT, &ci->i_ceph_flags);
+		__cap_delay_requeue_front(arg->session->s_mdsc, ci);
 		spin_unlock(&ci->i_ceph_lock);
 		ceph_buffer_put(arg->old_xattr_buf);
 		ceph_buffer_put(arg->xattr_buf);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 746ade69bfb1..3dc464f8f6c0 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -766,9 +766,10 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 #define CEPH_I_ASYNC_CREATE_BIT		(12) /* async create in flight for this */
 #define CEPH_I_SHUTDOWN_BIT		(13) /* inode is no longer usable */
 #define CEPH_I_ASYNC_CHECK_CAPS_BIT	(14) /* check caps after async creating finishes */
-#define CEPH_I_FLUSH_FORCE_BIT		(15) /* a revoke's response was deferred;
-					      * force a cap message to the MDS once
-					      * the deferred work completes
+#define CEPH_I_FLUSH_FORCE_BIT		(15) /* a revoke's response was deferred,
+					      * or a cap message could not be
+					      * allocated; force a cap message to
+					      * the MDS at the next check
 					      */
 #define CEPH_I_EVICT_ON_FINAL_IPUT_BIT	(16) /* evict at the final iput() */
 #define CEPH_I_SENDING_CAPS_BIT		(17) /* queueing a cap message */

-- 
2.53.0


