Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386300;
	b=T2uq7J04+EL8W8PRAdVn2LVzRnydzgfVwJNgeY1kJ+QKoUJcdnUMQjm2oXUJebfeZfyy
	 cKuv9vlggrM0XR8cM55r0sd69Xp+mpVoFqYl9TThBFuMlL5d8VGblzxg6L+OC83IRXwDI
	 c88hRS6V44l9SlTGrUz9bArL0k3RffwQ9dyLa+41VGFQxN18LuJ0OcRv4ZAqVH9+Dw3kY
	 QnvlnARL6JxRCR1ZahpbCswXq2C4WkWCuL3iNtTNMQFQd5TPvGdLYfMHkarhNIysmmtj5
	 Nd/oeAUiiTFOZZaqXdi+kL8zUp/gLoNHBMekSlGQNhjVQIRkzLWjfhpm8/VPty5RSnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IzWPJTW9dWf1jzimG9df0t3MVd2v5UvoygNQF4X3UDI=;
	b=yrCPDlYnMFEX/dtkRvHL8sD2DSh9dDqsq/hOVEZtUFr1maKDykSKqwCvvej/GnSUmdsw
	 aDO/cr+x57+JRO8gdkQVj6Gq2StUqubqMzI1e15LSv9kWh5SCXvLrrHFKz7bnZAabRtl8
	 4UZBT3BTLv6pxyMJKUSxA4BzXHoCIxuCx/Z6c+94ixTMS/E90twwTyDWy/tS7OC+kd4qO
	 aCbGzx5lyhDHxMVPa5ldVfiXVoLUhw7BKGrDFZr3yrcJz8wNZgUEPNCNVGqreuo6SZVhV
	 G6CJ6B6EMXyGip9dVlm+Q0iAwMNvbu3hCPWpBBNIbw4N/+maE+D2I065oizApGFvnHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D37rnyDc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8E0606A31D;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D37rnyDc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797386299;
	b=VTDvnBtvBzlIE3sp6PeeOr6+wyOiBJ5SiadfXzp5EAdv8OvI/QOq4Ne+t525TsFOhFXX
	 0fthOBkF/XX06M0rLQPhue3E7pRtiHD8uCUvQiv8cDm4MrxU2wlYtyS+jEgnU39ZzP7YM
	 pMkTqw0VnXswcWuwc4iyfgVW/SgRAzkQkMv4KVxISgkgvTMNmVTRyI43SpXUJEZjxcNQK
	 M+kYxxVGhFl7gsekbK74lmcBqJBWz/M9M7QvBjejxMNA2u5tXH7DSbXK4j7ReSFHQHxWv
	 7WFjVG31715bIyjammnppOimxk7HBCFfui4dVH6wiR04c/qwQsSqFMWWWVZklktvnDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797386299;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IzWPJTW9dWf1jzimG9df0t3MVd2v5UvoygNQF4X3UDI=;
	b=Q2ms3Hmu7vsA5xABb4VkSq3J2TmnctZq5Yf+00Tm1e7TVM0x+Op5LFjBHAJ91eA6LcMj
	 G/si8Hguc4drO0w0f181sTxSzj/gsJqH7G6I9Hby3o7tpu8QsSZeEp8Qtpe6I9w7yAgQm
	 UxraEhnFPt91lYRqC5EAeZPHQIHiTxKRXbD3KcINRG1DygOpKW68ayFWatD28NtJDRiPe
	 G9mNe+byGUQQAOB0ioNADZCRViMd+z5oZDilIv17HiNImRta19BrwsA4HWi69w/2q5jEH
	 U0CGAYyps65xIkx0qpy7skXQfGzOSsTULoof14VE5Z8hGE76AmRLdnfU3YQyd82kU5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32E4F1F01562;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386299;
	bh=IzWPJTW9dWf1jzimG9df0t3MVd2v5UvoygNQF4X3UDI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D37rnyDc8f5YtQlwWwqa/wUPNZjcDPtCbNAuWZ4UIJAYCgSD5Iqe1pK6gDlg2yPBX
	 4kQpvwENODoj7Zu37cbxjxXW8Dev/Iwd1nElACDC3Fst6WFIeZFtk65+q8/FKiJe/h
	 4NMhwIYnBXAQX3sWX3S9tjB52ZhEAwRg/MA96HeOV5xO5tsPD7748OuLWnDwjFyzet
	 pqGy0KdPPYtuQSxtTXBCGaFTykEdGBeCI0FKrAdAvh2zWrYZVcsXI/+IehxYtjEJIq
	 3pDE09CJ/RlY/7UDC6nqM0wx9evSi3zhJpkX04r1C6Fv3YeGMVt7jC5nc2tobDXOo9
	 /k6oaQieDEAFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B11855443C;
	Wed, 16 Dec 2026 01:58:18 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 16 Dec 2026 02:58:04 +0100
Subject: [PATCH v3 1/4] ceph: don't let an older cap message lower 'wanted'
 after a newer one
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
Message-Id: <20261216-ceph-drop-stale-wanted-v3-1-326f3996b5af@clyso.com>
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
In-Reply-To: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797386296; l=5470;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Tb+uhdz6uCjYSOvM/D0XZAGoOj5biJwMJsYWXou50SA=;
 b=P2qaqbI9qXMfX15ezJqYpj0Xu8B5YC7R8B0wFm6sOS7UfeW9X9823VwvtJS9hZ3w7/vHI/16d
 vlghllrjbyqDSgvqj5VFxdfoKXV+1B+vIzo2xj5cmlNDqfTcKcNYtF9
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__prep_cap() records the 'wanted' mask of a cap message in
cap->mds_wanted under i_ceph_lock, but __send_cap() queues the message
after the lock is dropped.  Since commit 6a92b08fdad2 ("ceph: don't take
s_mutex or snap_rwsem in ceph_check_caps"), nothing keeps the messages
of one cap in the order they were prepared.  The MDS takes the 'wanted'
of the last message whose issue_seq matches, and neither cap grants nor
revokes change the issue_seq, so an older message that lowers 'wanted'
can override a newer one that raised it.

This happens when the delayed check of a closed file prepares the
message that drops Fw from 'wanted' and a reopen for write, or the
response to a revoke, queues its message first.  The MDS then has no
Fw in our 'wanted' and stops issuing it, while we think it knows we
want it, so the write waits until a later revoke makes us resend
'wanted'.  With a delay injected before the older message is queued,
the MDS log shows

  wanted pFscr -> pAsxXsxFxwb     (reopen for write)
  wanted pAsxXsxFxwb -> -         (older close update)

and "dump inode" shows no 'wanted' for a client that has the file open
for write.

Queue the cap messages of an inode one at a time, and send the
'wanted' recorded by the latest __prep_cap() for that cap, so the last
message queued always carries it.  A message that nothing races with
sends the same mask as before.  Only 'wanted' is refreshed at send
time; the other fields are sent as they were prepared.

__send_cap() can now wait for another sender, so take a reference to
the session in __prep_cap() and drop it in __send_cap(): the flush
paths do not hold one of their own.

Reported-by: Alex Markuze <amarkuze@redhat.com>
Closes: https://lore.kernel.org/ceph-devel/20261207134752.1539059-1-amarkuze@redhat.com/
Fixes: 6a92b08fdad2 ("ceph: don't take s_mutex or snap_rwsem in ceph_check_caps")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c  | 33 ++++++++++++++++++++++++++++++++-
 fs/ceph/super.h |  1 +
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..841e23a18bca 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1597,7 +1597,8 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 	if ((ci->i_ceph_flags & CEPH_I_FLUSH_FORCE) != 0 && !__ceph_is_any_revoking(ci))
 		clear_bit(CEPH_I_FLUSH_FORCE_BIT, &ci->i_ceph_flags);
 
-	arg->session = cap->session;
+	/* __send_cap() may wait for another sender; put in __send_cap() */
+	arg->session = ceph_get_mds_session(cap->session);
 	arg->ino = ceph_vino(inode).ino;
 	arg->cid = cap->cap_id;
 	arg->follows = flushing ? ci->i_head_snapc->seq : 0;
@@ -1696,6 +1697,7 @@ static inline int cap_msg_size(struct cap_msg_args *arg)
  */
 static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 {
+	struct ceph_cap *cap;
 	struct ceph_msg *msg;
 	struct inode *inode = &ci->netfs.inode;
 	struct ceph_client *cl = ceph_inode_to_client(inode);
@@ -1713,11 +1715,40 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 		spin_unlock(&ci->i_ceph_lock);
 		ceph_buffer_put(arg->old_xattr_buf);
 		ceph_buffer_put(arg->xattr_buf);
+		ceph_put_mds_session(arg->session);
 		return;
 	}
 
+	/*
+	 * __prep_cap() records the 'wanted' mask it sends in mds_wanted
+	 * under i_ceph_lock, but the message is queued after the lock is
+	 * dropped.  Another task can prepare and queue a newer message for
+	 * this cap in between, e.g. a reopen asking for Fw or the response
+	 * to a revoke, and the MDS takes the 'wanted' of the last message
+	 * whose issue_seq matches.  An older message lowering 'wanted' would
+	 * then override the newer one, the MDS stops issuing the caps we
+	 * wait for, and we think it knows we want them.
+	 *
+	 * Queue the cap messages of an inode one at a time and send the
+	 * 'wanted' of the latest __prep_cap(), so the last message queued
+	 * always carries it.  If the cap is gone, send what was prepared,
+	 * as before.  Only 'wanted' needs this: the MDS checks the other
+	 * fields against its own seq and revoke history.  Nothing that can
+	 * wait for a cap message may be called with the bit held.
+	 */
+	wait_on_bit_lock(&ci->i_ceph_flags, CEPH_I_SENDING_CAPS_BIT,
+			 TASK_UNINTERRUPTIBLE);
+	spin_lock(&ci->i_ceph_lock);
+	cap = __get_cap_for_mds(ci, arg->session->s_mds);
+	if (cap && cap->cap_id == arg->cid)
+		arg->wanted = cap->mds_wanted;
+	spin_unlock(&ci->i_ceph_lock);
+
 	encode_cap_msg(msg, arg);
 	ceph_con_send(&arg->session->s_con, msg);
+	clear_and_wake_up_bit(CEPH_I_SENDING_CAPS_BIT, &ci->i_ceph_flags);
+
+	ceph_put_mds_session(arg->session);
 	ceph_buffer_put(arg->old_xattr_buf);
 	ceph_buffer_put(arg->xattr_buf);
 	if (arg->wake)
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..f3a2f5324ed7 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -775,6 +775,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 					      * the deferred work completes
 					      */
 #define CEPH_I_EVICT_ON_FINAL_IPUT_BIT	(16) /* evict at the final iput() */
+#define CEPH_I_SENDING_CAPS_BIT		(17) /* queueing a cap message */
 
 #define CEPH_I_DIR_ORDERED		(1 << CEPH_I_DIR_ORDERED_BIT)
 #define CEPH_I_FLUSH			(1 << CEPH_I_FLUSH_BIT)

-- 
2.53.0


