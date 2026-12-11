Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971800;
	b=E8p4mTZlDAde7QCu7ze+OcsYSWQtqd2VFLhWe0fcmf/+JBXOUgQWEOZJbOUs5Jd00hlW
	 vogp9X7ZFa3HQuELxITywaHuhK32x3LBzagzFI5wUWZeBcOW+nCjoL65Bd61yjhetI2eM
	 oyolDuNC1bua5v9bpgg1C5FnYYIhAM1a5AsMtN0zg5aFjaYUxmcAac/1fcw8HH2OE1Fms
	 1B0aY0zYfQUt1fa2+3oQbVC1yhB4b+vqwdiWgwikYuDKX8Vxt18rnuxNz9fjguyZXnjq8
	 0Y1RDgdcSaM4qno5uHgRwE+T6JZCOgB6pJqEGC8Y5xj5t6PuXlRn5BgYQC+3AreNoyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971800;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c53Ha9SUYy58wEHO30A33D3nFkscPCnVpOBQUg1jE1k=;
	b=PeSV+Iozuct3OQwU2dvSZMHKteN/TANmm0F6xGF4NEBv7GI0IDWU9R1BGQja3y4o7yxS
	 e31JCT9Ey+nOuopZDWcgHiHr6HcHZ5Ip+lphmzjpt3vpfnAzY3wiPMr5TfhNSDsTQ1YvX
	 yXMojI2XqFVdb74RIgTEMGGzUqh0A8HIuWt0JJKjkNYdgo8xL3R7T7V7aSW0LkuwUJoxr
	 BexIjtUQnTtvrPDO4RCC1mtRiphzYKUAl8Bp0Zdnl9nh/xN6gcLjNHkilgj7/BMuECy15
	 kfiYvZqfk1twr4JYnZlPMSNAoJlOnk6fy3VD7r3IJlNGq53lo3SVdrT7CC6KEUhHl1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhBOqqrB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4EE606A692;
	Fri, 11 Dec 2026 06:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhBOqqrB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971799;
	b=hGS2EGtu2XuLYlji2NvUq36DzIx2PBPRlkYzDZWa1uVts9E+b2iGPE87f7mtUnn7BqYD
	 dQKnQQD4NJP2uFh0dA8JnaG1RH1SmM4gqKAhMSpjRmoybStLaCeerJyx8rxPtsC1N/5z5
	 9JPBCvusOZb5tqSMjZC8nX3lt21H/lN5I9erPsmzRBO41EE2zPVy9i2sVqYWsgitZ2pwp
	 IzVl+82xLShi4N/iMk9z5bLDRO8uxqyu3xmRtuluL0lz53CSvRqmki8dJv5cmxxDoorCr
	 j3RbHH+/gl56PQE0C5I/vypd6WpJPzvXkCDtD8yg2+M5Ex0zsJ1jtjwy/975KVG+uIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c53Ha9SUYy58wEHO30A33D3nFkscPCnVpOBQUg1jE1k=;
	b=gWuBJtrgFY8olfgj5ZjNYMkqBJbNswh3QoySGabQrtgagcj/snOUaca2MhbIsRsVCvi0
	 +QIiNYwt7MY8eu4iFpFNVlMuy2goG53k9XqfYumh0eNRondPUSFsZOpmx2zC0ARU7BhoA
	 vOwWwAyWtQLlmEOXeCC61d0cilCfvNj7bHy1mRPxhxCe4kYdUqpM3lqBrN7+Z4SZkIb/6
	 zfy+IfUmR+AoJjCk3FGPPjcc1Jexu8TntQy/yM5OoTBmY6qb5V5JCu9S9+mMuW7LqpH1/
	 kzwZGWcrJ5ucjbbWtaEcyeVoxGcR2C6X30+ded5sDAfsr4As3dIVv0TBxADycTzxEXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C537E1F00A06;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971799;
	bh=c53Ha9SUYy58wEHO30A33D3nFkscPCnVpOBQUg1jE1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WhBOqqrBZ6lPTnyWmbVme01gaXipOpTFQvY5cJ9N86quGynundxoZkXAKSUY6FpAC
	 2oZtvslhyiCXxr43igVOv9SP6G9LfVL1SV1CGpeDBAMZNAiqvJCp4Elb1aEApRNAvG
	 pHakRzHVr+H1zD9Ptb6Be9STG48VqZZ9I6THvR+zbF7FPwJEGPfxwtm2yN99VDmg1u
	 Yflk9oaSUtN86bGq74By1n4qwOXzHjk11NCy5MxF8/MpmFzsoeNlV/8GNdFzhaHMA3
	 SlU9lNC2ESx8hfcVkAXFhHH6AkAy4UUiN9J87UOgaXp8hQccRBrZiO8Av6LFo8UnMT
	 fG6WVPZEIECnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52DC652598;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 07:49:49 +0100
Subject: [PATCH v4 2/6] ceph: send the cap messages of an inode in the
 order they were prepared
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
Message-Id: <20261211-ceph-append-excl-v4-2-33158ce731d2@clyso.com>
References: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
In-Reply-To: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anthony D'Atri <anthony.datri@gmail.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971794; l=10955;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=IFXEtZ/f7YEsSVOiEbYEaV/ueixavJc17xkxAlABijA=;
 b=UeD7uTneA9ZURB5DnxsVq2TlEfxBuQngNF8VuEnevdaVfEELTaUKzYgcGEbAVf9xaq2QRYcqA
 zkjc1K0Cfx7Cz7Hsxm3P3dBdPlMqx00aNoGA4oIqksqXGySUyy/3IBy
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__prep_cap() runs under i_ceph_lock: it drops the released caps from
cap->implemented and moves the dirty caps to flushing.  __send_cap()
then allocates and sends the message after the lock was dropped, so
two threads that check the caps of an inode at the same time, e.g. one
putting its last cap refs and one handling a revoke, can send their
messages in the opposite order.

The later message no longer has the dirty caps, nor the caps that the
earlier one gives up.  If it reaches the MDS first, the MDS sees those
caps released with nothing dirty, finishes its gather and may hand the
caps to another client before the flush with our new size and mtime
arrives.  Seen with two clients appending to a file with O_DIRECT: the
MDS completed the gather of Fw on an update with dirty=-, sent Fx with
the old size to the other client, and the flush with the new size
arrived 1 ms later; the other client wrote over our last record.

Number the messages of an inode in __prep_cap() and let __send_cap()
send them in that order.  No message may get lost on an allocation
failure either: a lost flush lets the next message reach the MDS
without the dirty caps all the same, and a lost ack of a revoke leaves
the MDS waiting for good.  Allocate them with __GFP_NOFAIL.  As
__send_cap() may now wait for the earlier messages of the inode,
try_flush_caps() holds a reference to the session across it, as
ceph_check_caps() does.

The cap release that a request carries can overtake the flush as well:
ceph_encode_inode_release() reports cap->implemented, which no longer
has the caps that a message not sent yet gives up.  With the flush of a
client that gave its O_APPEND turn up held back, an unlink of a hard
link of the file from that client reached the MDS before the flush,
and the MDS finished its Fw gather on the release with the old size.
Remember which caps the messages not sent yet dropped, and keep them
in the cap releases until those messages are sent; the MDS ignores
the caps that it no longer issues.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c  | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/ceph/inode.c |  3 ++
 fs/ceph/super.h |  9 ++++++
 3 files changed, 101 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..0fe826c5eb09 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -716,6 +716,8 @@ void ceph_add_cap(struct inode *inode,
 		cap->mds = mds;
 		cap->mds_wanted = 0;
 		cap->mseq = 0;
+		cap->unsent_drop = 0;
+		cap->unsent_ticket = 0;
 
 		cap->ci = ci;
 		__insert_cap_node(ci, cap);
@@ -1386,6 +1388,7 @@ struct cap_msg_args {
 	umode_t			mode;
 	bool			inline_data;
 	bool			wake;
+	u32			ticket;		/* send order, see __send_cap() */
 	bool			encrypted;
 	u32			fscrypt_auth_len;
 	u8			fscrypt_auth[sizeof(struct ceph_fscrypt_auth)]; // for context
@@ -1546,7 +1549,7 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 {
 	struct inode *inode = &ci->netfs.inode;
 	struct ceph_client *cl = ceph_inode_to_client(inode);
-	int held, revoking;
+	int held, revoking, dropped;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
 
@@ -1563,6 +1566,7 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 	clear_bit(CEPH_I_FLUSH_BIT, &ci->i_ceph_flags);
 
 	cap->issued &= retain;  /* drop bits we don't want */
+	arg->ticket = ci->i_cap_msg_next++;
 	/*
 	 * Wake up any waiters on wanted -> needed transition. This is due to
 	 * the weird transition from buffered to sync IO... we need to flush
@@ -1583,7 +1587,12 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 	 */
 	used = ceph_adjust_caps_used_for_lazyio(ci, used, cap->issued,
 						cap->implemented);
+	dropped = cap->implemented & ~(cap->issued | used);
 	cap->implemented &= cap->issued | used;
+	if (dropped) {
+		cap->unsent_drop |= dropped;
+		cap->unsent_ticket = arg->ticket;
+	}
 	cap->mds_wanted = want;
 
 	if ((ci->i_ceph_flags & CEPH_I_FLUSH_FORCE) != 0 && !__ceph_is_any_revoking(ci))
@@ -1681,6 +1690,43 @@ static inline int cap_msg_size(struct cap_msg_args *arg)
 }
 #endif /* CONFIG_FS_ENCRYPTION */
 
+/*
+ * __prep_cap() updates cap->implemented and moves the dirty caps to
+ * flushing under i_ceph_lock, but the message goes out after the lock
+ * was dropped.  Another thread may prepare a later message for the same
+ * inode meanwhile, which then no longer has the dirty caps nor the caps
+ * we are giving up: if it went out first, the MDS would see those caps
+ * released with nothing dirty, finish its gather and hand them (with an
+ * out of date size, say) to another client before our flush arrived.
+ * Send the messages of an inode in the order they were prepared.
+ */
+static void __cap_msg_wait_turn(struct ceph_inode_info *ci, u32 ticket)
+{
+	wait_event(ci->i_cap_msg_wq,
+		   READ_ONCE(ci->i_cap_msg_sent) == ticket);
+}
+
+/*
+ * The caps that cap messages not sent yet dropped from cap->implemented.
+ * Requests must not ack these in their cap releases, see
+ * ceph_encode_inode_release().  Caller holds i_ceph_lock.
+ */
+static int __cap_unsent_drop(struct ceph_inode_info *ci, struct ceph_cap *cap)
+{
+	if (cap->unsent_drop &&
+	    (s32)(ci->i_cap_msg_sent - cap->unsent_ticket) > 0)
+		cap->unsent_drop = 0;
+	return cap->unsent_drop;
+}
+
+static void __cap_msg_done(struct ceph_inode_info *ci)
+{
+	spin_lock(&ci->i_ceph_lock);
+	ci->i_cap_msg_sent++;
+	spin_unlock(&ci->i_ceph_lock);
+	wake_up_all(&ci->i_cap_msg_wq);
+}
+
 /*
  * Send a cap msg on the given inode.
  *
@@ -1691,9 +1737,21 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 	struct ceph_msg *msg;
 	struct inode *inode = &ci->netfs.inode;
 	struct ceph_client *cl = ceph_inode_to_client(inode);
+	gfp_t gfp = GFP_NOFS;
 
-	msg = ceph_msg_new(CEPH_MSG_CLIENT_CAPS, cap_msg_size(arg), GFP_NOFS,
+	/*
+	 * Do not drop a cap message: __prep_cap() already took the caps it
+	 * gives up out of cap->implemented, and the dirty caps it flushes
+	 * out of i_dirty_caps, so no later message would carry them.  A
+	 * lost flush (e.g. of a new size) lets the MDS hand the caps to
+	 * another client with the old size; a lost ack of a revoke (or a
+	 * lost request for an O_APPEND turn) leaves the MDS, and the
+	 * other clients waiting on it, waiting for good.
+	 */
+	gfp |= __GFP_NOFAIL;
+	msg = ceph_msg_new(CEPH_MSG_CLIENT_CAPS, cap_msg_size(arg), gfp,
 			   false);
+	__cap_msg_wait_turn(ci, arg->ticket);
 	if (!msg) {
 		pr_err_client(cl,
 			      "error allocating cap msg: ino (%llx.%llx)"
@@ -1703,6 +1761,7 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 		spin_lock(&ci->i_ceph_lock);
 		__cap_delay_requeue(arg->session->s_mdsc, ci);
 		spin_unlock(&ci->i_ceph_lock);
+		__cap_msg_done(ci);
 		ceph_buffer_put(arg->old_xattr_buf);
 		ceph_buffer_put(arg->xattr_buf);
 		return;
@@ -1710,6 +1769,7 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 
 	encode_cap_msg(msg, arg);
 	ceph_con_send(&arg->session->s_con, msg);
+	__cap_msg_done(ci);
 	ceph_buffer_put(arg->old_xattr_buf);
 	ceph_buffer_put(arg->xattr_buf);
 	if (arg->wake)
@@ -2505,12 +2565,27 @@ static int try_flush_caps(struct inode *inode, u64 *ptid)
 			goto out;
 		}
 
+		/*
+		 * The messages below may wait for the earlier cap messages
+		 * of the inode (__send_cap()), and the session may be
+		 * closed and freed meanwhile: hold it, as
+		 * ceph_check_caps() does.
+		 */
+		session = ceph_get_mds_session(session);
+		if (!session) {
+			spin_unlock(&ci->i_ceph_lock);
+			goto out;
+		}
+
 		if (ci->i_ceph_flags &
 		    (CEPH_I_KICK_FLUSH | CEPH_I_FLUSH_SNAPS)) {
 			if (ci->i_ceph_flags & CEPH_I_KICK_FLUSH)
 				__kick_flushing_caps(mdsc, session, ci, 0);
 			if (ci->i_ceph_flags & CEPH_I_FLUSH_SNAPS)
 				__ceph_flush_snaps(ci, session);
+			spin_unlock(&ci->i_ceph_lock);
+			ceph_put_mds_session(session);
+			spin_lock(&ci->i_ceph_lock);
 			goto retry_locked;
 		}
 
@@ -2525,6 +2600,7 @@ static int try_flush_caps(struct inode *inode, u64 *ptid)
 		spin_unlock(&ci->i_ceph_lock);
 
 		__send_cap(&arg, ci);
+		ceph_put_mds_session(session);
 	} else {
 		if (!list_empty(&ci->i_cap_flush_list)) {
 			struct ceph_cap_flush *cf =
@@ -5365,7 +5441,17 @@ int ceph_encode_inode_release(void **p, struct inode *inode,
 			rel->seq = cpu_to_le32(cap->seq);
 			rel->issue_seq = cpu_to_le32(cap->issue_seq);
 			rel->mseq = cpu_to_le32(cap->mseq);
-			rel->caps = cpu_to_le32(cap->implemented);
+			/*
+			 * Do not ack what a cap message not sent yet gives up,
+			 * e.g. Fw dropped together with the flush of a new
+			 * size: this request could overtake that message, and
+			 * the MDS would finish its gather and hand the cap to
+			 * another client with the old size.  The cap message
+			 * acks it once it got there, and the MDS ignores what
+			 * it no longer issues.
+			 */
+			rel->caps = cpu_to_le32(cap->implemented |
+						__cap_unsent_drop(ci, cap));
 			rel->wanted = cpu_to_le32(cap->mds_wanted);
 			rel->dname_len = 0;
 			rel->dname_seq = 0;
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index e26ab19f3083..e1552414a232 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -675,6 +675,9 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	ci->i_prealloc_cap_flush = NULL;
 	INIT_LIST_HEAD(&ci->i_cap_flush_list);
 	init_waitqueue_head(&ci->i_cap_wq);
+	ci->i_cap_msg_next = 0;
+	ci->i_cap_msg_sent = 0;
+	init_waitqueue_head(&ci->i_cap_msg_wq);
 	ci->i_hold_caps_max = 0;
 	INIT_LIST_HEAD(&ci->i_cap_delay_list);
 	INIT_LIST_HEAD(&ci->i_cap_snaps);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 0986d5a5ef3e..e337bcfb3843 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -240,6 +240,12 @@ struct ceph_cap {
 	};
 	u32 seq, issue_seq, mseq;
 	u32 cap_gen;      /* active/stale cycle */
+	/*
+	 * caps dropped from implemented by cap messages not sent yet, and
+	 * the ticket of the last of them, see ceph_encode_inode_release()
+	 */
+	int unsent_drop;
+	u32 unsent_ticket;
 	unsigned long last_used;
 	struct list_head caps_item;
 };
@@ -477,6 +483,9 @@ struct ceph_inode_info {
 	struct ceph_cap_flush *i_prealloc_cap_flush;
 	struct list_head i_cap_flush_list;
 	wait_queue_head_t i_cap_wq;      /* threads waiting on a capability */
+	/* cap messages prepared and sent, see __send_cap() */
+	u32 i_cap_msg_next, i_cap_msg_sent;
+	wait_queue_head_t i_cap_msg_wq;
 	unsigned long i_hold_caps_max; /* jiffies */
 	struct list_head i_cap_delay_list;  /* for delayed cap release to mds */
 	struct list_head i_cap_snaps;   /* snapped state pending flush to mds */

-- 
2.53.0


