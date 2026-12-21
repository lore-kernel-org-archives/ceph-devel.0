Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841121;
	b=ysxxH4IgdFy7+rbfBvSlJ6nQCwZ0DyNKqjWcSO3pfTl2ukkZXxHH5ALhO1J4trunYRZ0
	 goEpqWDCsuM1dFdK7PdNQvp9ScQYymTGiEgPr+hNkP98XRAnhVHhqAxgqWDWABnTA3MVo
	 iveupoS/gN6uIln6d9dteh7JbFGzLwseoSh6VE+AQt0BCwTBzor/sYhytTv8FewYbiBLY
	 +Pp6VvY/7DYtPFzCL/pPstfyiW0X0UCOCoEjUiej7XKG63TAbj+fMKAXc/Nxnhuqwj9uz
	 WCd2L9txc/nLBILxPEULUM/i312HiCBV99Qi7RGAw8wj0xuSjLHi16OkfG4p6OUgbCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841121;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YZIjFGc4smlq0QWwOMaNBvdmm1AELqg7ddyMw51iIzI=;
	b=zefFaiTNZwyVkTSxjBTai4CNUzPujARs1cganT7XcD0tIAnezMlZFcw+z31rSxE5foyd
	 GDnyvN8GVDUdSCwWHb9vuAkBRpFCaGSinSiBr7oDQpVawp3tj1IT/CtRTw46Kk4b/W4WX
	 mr3bor8RrPXMDxkqj5E3Umv5KLDtkhYFhx2sQ9HRzXUYGD9n0+3xgoubR3SJCjVNtiC0S
	 3xIMNjMp0ndA1Q9ECluNJMC+LLKccou9yuc3GCU2TABNFnKV1GOYc59UUToI1+Tgi1auz
	 cD9GkeVj3KO1JzrscHvqXwR6HOrKXO0uaBH9L5RPnZDKdBvOSECnrumq9Ldpv8dVKRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9rZzPLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23556606A31A;
	Mon, 21 Dec 2026 08:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9rZzPLp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841121;
	b=byssm0+4t+Gk4kFjyM487OaE3rUGpUQzqNe7lOrFVbGqRrjub4uYciP23W2Ta7i1sATn
	 DtqLEwmlOHvuHCADv0rN2Xz22PHQK0kK0j65JAPXQawjNiWjqG/6Q4pGBWLty8LVsXviT
	 WOD+T36H/3RX/unBfaowD1WKjlHpBgbnOIEEX7BcxhnADlnw3R0Z2MuWxWB9BCYX3vKvc
	 NFNBXVrJTC1e6Leys7QXNHyOAx1wacgxb4J8qm2kWkcAyyF1YfxlAA2q7uetqvJDM1NqM
	 G2NOQxtlrBx3cA5W2fDQUJmz1Zoqzl6/G4VCQMOl5+iEOktk+xB3Wa5D6XCSf+W3i6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841121;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YZIjFGc4smlq0QWwOMaNBvdmm1AELqg7ddyMw51iIzI=;
	b=O+OvU+DvMtTGyiq/C+AcQfhRRsdbgWbbiLdliAo9pS7RpcpDG+PWtwZxkI2g89sI/NPL
	 Y99i2z4vCyg3fT0s5PL1n+KV9SlW9vN3hR7h9LLcFMZVgThtDySgEcHdSxsOmAqAwKpZr
	 bHW7TKW65bYEJZ0ChTSo9f+uVjkVtVo8vfXQO/EStmQ5Gg+QfxS9coURzEna9D/yPBnlv
	 GWdQv0EKQWcAbnUmGPgZPtRY76iTCjCgXdhFiVu/4QRG8e/rH4hWeIt2jZKDPd3mrnB4C
	 nwpM84EriFtHZsf+IaTf65p63UR/tY90S/0Id4P2A2UpOl0iEBY3UUzFMSnQphQ5ZTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 506D71F000DA;
	Mon, 21 Dec 2026 08:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841120;
	bh=YZIjFGc4smlq0QWwOMaNBvdmm1AELqg7ddyMw51iIzI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S9rZzPLpuTjNcjKMj/g2avtmFveHbkIGasT412z7U3LyP4BC6AImFeegCTRlNk8xn
	 6qffRv7WZlNF2jMK4mz0klBI4h4Nn88M28+tV+o1dvv3GZZaF33OYY8VYQlB0tLjZk
	 MjwnZiETB+PtxnKv09Vy374NCGwARfRwVYXwGmo3iJ1INn603AsFjCfgLpAl6bePof
	 0gm7npqoVSdpQkkHIbaQh1Scrf2UkJScWF2XPwRTtkfl4pN0hpHyqsggSKqT8ur4CV
	 lN0cx09Kj/dxCP4pT43snlMDAF14TyT+6WBbPuVvg0Lg5nrzUzvwywLxElVYCCMfBC
	 g3tk2fVWbGZiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D15495609E;
	Mon, 21 Dec 2026 08:18:39 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 09:16:19 +0100
Subject: [PATCH v4 1/5] ceph: don't let an older cap message lower 'wanted'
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
Message-Id: <20261221-ceph-drop-stale-wanted-v4-1-da53084d958a@clyso.com>
References: <20261221-ceph-drop-stale-wanted-v4-0-da53084d958a@clyso.com>
In-Reply-To: <20261221-ceph-drop-stale-wanted-v4-0-da53084d958a@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797841116; l=6679;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=/SyezEIctwN/sYEvq/CzH2bEzz59K1WE9jAteyL3HAE=;
 b=H1VYxxnTpjtG+p1HTgod1Gre7TWRbQCEFXIg7wvO9LWiMZyi23z+cHXly1MMRYoAw1vm93O67
 wtk6zdR6lHfBodPvlefHdhTEs+gvdALcacoW8/voOx2pmyC+sEWlH3Q
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__prep_cap() records the 'wanted' of a cap message in cap->mds_wanted
under i_ceph_lock, but __send_cap() queues the message after dropping
the lock, and since commit 6a92b08fdad2 ("ceph: don't take s_mutex or
snap_rwsem in ceph_check_caps") nothing keeps the messages of a cap in
order.  Grants and revokes do not change the issue_seq the MDS matches,
so an older message can override the 'wanted' of a newer one.

For example, the delayed check of a closed file prepares the message
that drops Fw from 'wanted', and a reopen for write queues its message
first.  The MDS then stops issuing Fw while we think it knows we want
it, and the write waits for a later revoke.  With a delay injected
before the older message is queued, the MDS log shows

  wanted pFscr -> pAsxXsxFxwb     (reopen for write)
  wanted pAsxXsxFxwb -> -         (older close update)

Queue the cap messages of an inode in the order they were prepared:
__prep_cap() hands out a ticket under i_ceph_lock, and __send_cap()
waits, after allocating the message, until the one prepared before it
has been queued or has failed.  Callers call __send_cap() right after
dropping i_ceph_lock and must not wait for a cap message in between.

As __send_cap() can now wait, __prep_cap() takes a reference to the
session (refcount_inc(): a session with caps is registered) and
__send_cap() drops it.  Waiters on i_cap_wq are also woken when the
message could not be allocated.

Reported-by: Alex Markuze <amarkuze@redhat.com>
Closes: https://lore.kernel.org/ceph-devel/20261207134752.1539059-1-amarkuze@redhat.com/
Fixes: 6a92b08fdad2 ("ceph: don't take s_mutex or snap_rwsem in ceph_check_caps")
Cc: stable@vger.kernel.org # 6.13.x
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c  | 46 +++++++++++++++++++++++++++++++++++++++-------
 fs/ceph/inode.c |  2 ++
 fs/ceph/super.h |  9 +++++++++
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..4849af5682d5 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1395,6 +1395,7 @@ struct cap_msg_args {
 	bool			inline_data;
 	bool			wake;
 	bool			encrypted;
+	u32			send_seq;	/* see __send_cap() */
 	u32			fscrypt_auth_len;
 	u8			fscrypt_auth[sizeof(struct ceph_fscrypt_auth)]; // for context
 };
@@ -1597,6 +1598,16 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 	if ((ci->i_ceph_flags & CEPH_I_FLUSH_FORCE) != 0 && !__ceph_is_any_revoking(ci))
 		clear_bit(CEPH_I_FLUSH_FORCE_BIT, &ci->i_ceph_flags);
 
+	/*
+	 * __send_cap() queues the messages of the inode in this order, so
+	 * the caller must call it next, before it prepares another one.
+	 */
+	arg->send_seq = ++ci->i_cap_send_next;
+	/*
+	 * __send_cap() may wait for another sender; put in __send_cap().
+	 * A session that has caps is registered, so it holds a reference.
+	 */
+	refcount_inc(&cap->session->s_ref);
 	arg->session = cap->session;
 	arg->ino = ceph_vino(inode).ino;
 	arg->cid = cap->cap_id;
@@ -1690,9 +1701,10 @@ static inline int cap_msg_size(struct cap_msg_args *arg)
 #endif /* CONFIG_FS_ENCRYPTION */
 
 /*
- * Send a cap msg on the given inode.
+ * Send a cap msg on the given inode, prepared by __prep_cap().
  *
- * Caller should hold snap_rwsem (read), s_mutex.
+ * Called right after dropping i_ceph_lock; waits until the cap
+ * messages of the inode prepared before this one are queued.
  */
 static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 {
@@ -1702,6 +1714,24 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 
 	msg = ceph_msg_new(CEPH_MSG_CLIENT_CAPS, cap_msg_size(arg), GFP_NOFS,
 			   false);
+
+	/*
+	 * Queue the cap messages of an inode in the order __prep_cap()
+	 * prepared them, and only after the older ones are queued or have
+	 * failed.  __prep_cap() records the 'wanted' it sends in
+	 * mds_wanted, and the MDS takes the 'wanted' of the last message
+	 * whose issue_seq matches: an older message lowering 'wanted' must
+	 * not be queued after a newer one that raised it, e.g. a reopen
+	 * asking for Fw or the response to a revoke, as the MDS would stop
+	 * issuing the caps we wait for while we think it knows we want
+	 * them.  Hence the order holds from the preparing, under
+	 * i_ceph_lock, and not only from the allocation of the message,
+	 * which can take long.  Nothing that waits for a cap message may
+	 * be done between __prep_cap() and here.
+	 */
+	wait_var_event(&ci->i_cap_send_done,
+		       READ_ONCE(ci->i_cap_send_done) == arg->send_seq - 1);
+
 	if (!msg) {
 		pr_err_client(cl,
 			      "error allocating cap msg: ino (%llx.%llx)"
@@ -1711,15 +1741,17 @@ static void __send_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci)
 		spin_lock(&ci->i_ceph_lock);
 		__cap_delay_requeue(arg->session->s_mdsc, ci);
 		spin_unlock(&ci->i_ceph_lock);
-		ceph_buffer_put(arg->old_xattr_buf);
-		ceph_buffer_put(arg->xattr_buf);
-		return;
+	} else {
+		encode_cap_msg(msg, arg);
+		ceph_con_send(&arg->session->s_con, msg);
 	}
+	/* the next message of the inode may go now */
+	store_release_wake_up(&ci->i_cap_send_done, arg->send_seq);
 
-	encode_cap_msg(msg, arg);
-	ceph_con_send(&arg->session->s_con, msg);
+	ceph_put_mds_session(arg->session);
 	ceph_buffer_put(arg->old_xattr_buf);
 	ceph_buffer_put(arg->xattr_buf);
+	/* __prep_cap() has changed the caps, sent or not */
 	if (arg->wake)
 		wake_up_all(&ci->i_cap_wq);
 }
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..d5e495be223c 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -687,6 +687,8 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	ci->i_head_snapc = NULL;
 	ci->i_snap_caps = 0;
 	ci->i_last_cap_flush_ack = 0;
+	ci->i_cap_send_next = 0;
+	ci->i_cap_send_done = 0;
 
 	ci->i_last_rd = ci->i_last_wr = jiffies - 3600 * HZ;
 	for (i = 0; i < CEPH_FILE_MODE_BITS; i++)
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..411939ae6ad2 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -488,6 +488,15 @@ struct ceph_inode_info {
 	 */
 	u64 i_last_cap_flush_ack;
 
+	/*
+	 * Cap messages of the inode are queued in the order __prep_cap()
+	 * prepared them (see __send_cap()): the ticket of the last one
+	 * prepared, under i_ceph_lock, and of the last one queued or
+	 * given up.
+	 */
+	u32 i_cap_send_next;
+	u32 i_cap_send_done;
+
 	unsigned long i_last_rd;
 	unsigned long i_last_wr;
 	int i_nr_by_mode[CEPH_FILE_MODE_BITS];  /* open file counts */

-- 
2.53.0


