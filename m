Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217526;
	b=Y9k+C2CwIYkag9hINndLFjLISxeWvXrjdmWH6qI6YZm/oEuLPVA4+fGVnhC104KNyDUu
	 0WVEoehxBYVE6bSOkQh5OIIJr2j5qIb7qAyqkne59ITFQJDy24m9RIA/PoVNuR9WzK1Dj
	 O+zoQuLe4ms8FrJxSOyIh1jQu9lYuIu4j+lsoucOEeIRaHPH7BXtFpjlRwHqWYxZ11k6H
	 YYCmU3EluLRWhHsD88fwZP2RmpLgvD8z3w/NDopIq+fymzCV4VXPfq9sn3WzuFX89M8vj
	 qo5Ma6eAeBC0b635CDAmpU6Mx+v/U6WBxxWs9SPz8sf5SJd1LlyVgwjYG2mIK1LGQkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217526;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LJz8C7HY6PLDL+RCzW9E8Dj5K9kacRwEp9EB537yCP0=;
	b=XkPqzQxDEPb+UiQ3AqsGI+Y0wTEAofVS/5mlFxgHWEUew/DZcdnRP6A2+xblhF3/thPh
	 RCVVOOHJKf4AHVDWRB9tRrGSZtN1AuS/6d64xAf4WgzDyU01ipPd7PLX26A8aYK8JE+Yx
	 1irEw3+x7G7lG+bQiUo47wdSQ/zqDAeMefGMb4d3X/8iPGdKkTDPnqLpoxtMhsVtajHGj
	 UoOh1eNNSTrGzLwhvDwmzIbBCzHOpV8jocmTiQvzVWOYi0vgll5C0SF74WF68Nt0OrOiJ
	 XEes2NHoKCypavVaNfvItF9vxQNb8og0n/LrYxkoQaFU2W4ORN8VJhJBmFF1yUHdh1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bN9Apx5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D2E606A330;
	Wed,  2 Dec 2026 13:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bN9Apx5e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217525;
	b=fcnlGR3mbwZ8awtwG4T6CC974kbpl0FDV3qfWdTxOsgxJq8rg5VilMLwHpflAhAAMAFE
	 fTrbFfRD6GzCap0Eg8UzvYgDs1n0I6p20SxJa8UDwYVUrxBK97UIJivIqK6NUE/3rt7Gs
	 Aa7a4YHBdT7n6xin2k4kP8n/8rjMNrkVL3EBt2HJsd4lSSBnrKRUotDu9IRn39vg2IQZ/
	 qgBX6PYmaVYBz+g3d8eEg3uAPq5ZvzmNygBDXznaDzA87ne1YEVcHDt6/QNrAB80a1kHn
	 +jNgAF7vyffqZWABqGK2pIPV9CneByGwyEpOpGGn+9x578H/h3mtdN2g8LzqT3WV5cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LJz8C7HY6PLDL+RCzW9E8Dj5K9kacRwEp9EB537yCP0=;
	b=GvelY8isXoygXbJtNGU+kXXfNmP5uXUSNDHRig783zkT9oC4A9ZOHtazXJBGf8eZWO9v
	 NSm8EHegvD1ZEbmTbxcTzXcRYhtuvLY6bXjnzMjhiZlA78dnZ7JZts/RsOl60Z6iaqzQ1
	 R6L0d2xAIJWSrc3Xuitr1/bTR8IdxQ+xrQELaSzY5baQufTqWQtR7W4mbyH7Dqi0Ma1QF
	 +5Xl0oLkONGgz8QZftjK0RcpHwXnnyxRQu4xTahqtmP8vkblmuxULG3SPaijEvYpbmkWx
	 X61Ij7FxF1bq4GKfTv3mwVz2sZ99f6HteZjJJWJ8bj3XmxBr6fJD2CU0sBLeKkOUxIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C47E71F00899;
	Wed,  2 Dec 2026 13:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217525;
	bh=LJz8C7HY6PLDL+RCzW9E8Dj5K9kacRwEp9EB537yCP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bN9Apx5eH+kp+r0cI5lpqGOURVAZoylZNrNx8PnsnqqoxNqe6deqM4NHs+j+ZHrNo
	 gxHghxMY/NQm+smIzyRqgt/SDfDpc2SW2JGKLPdaAsFCO+s4toDOrl1ywAYW9RZfQv
	 9ntMc2x7nhSQXxZBaOP2vteXW3YBzJJ6/Q/2yqsjNv3qPiQcY7uINvsB2yQthbYMmL
	 Hik4qZaBzIwSXTt6kcehzRTNttTdXSz8K2qy2G3ggP8MUWziyy3znKbYSSVskWXn8L
	 RonYr/AS8tTTLnNXpCsGoC64YcSlpVs2jKf6tGcb8JV7BROvKQ4Zld3tpfvw8PoVjJ
	 huEODFhHH5I+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 547EA4F423;
	Wed,  2 Dec 2026 13:18:32 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 02 Dec 2026 14:18:22 +0100
Subject: [PATCH v3 3/3] ceph: serialize O_APPEND writes across clients on
 Fx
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
Message-Id: <20261202-ceph-append-excl-v3-3-68fdbef33f32@clyso.com>
References: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com>
In-Reply-To: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anthony D'Atri <anthony.datri@gmail.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217508; l=20776;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=GClX6zvHZt6fMoJ8PCbNDCy5nK8KFoewLkSjE0VT2jQ=;
 b=9bdS1+uYrtNCQAOpokR9f8d0NeOd6H3Gp8OVo389eY8rqba/tUG/DlSQ6MPjclTQyTqku+3On
 azrfy1Q6sATAnqrsWoH7MHvB8xdyuk2tHZkd3EgBuKr7u51IMAziqAj
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

An O_APPEND write takes its offset from the cached i_size, but with two
clients writing a file the filelock is in MIX and both hold Fw, so a
client may append at an end of file that another client has already
moved, and overwrite what that client appended.  Re-reading i_size
after ceph_get_caps() does not help there: neither client waits for
caps, and the other client's size reaches us only after it flushed its
caps.

The MDS can now hand Fx to O_APPEND writers one at a time, in request
order (CEPHFS_FEATURE_APPEND_EXCL): a client asks for its turn with
CEPH_CLIENT_CAPS_APPEND in a cap update, the MDS gathers the other
writers' Fw first, so that their size updates are applied, and sends
the size with Fx.  While a client holds Fx no other client can write
the file, so i_size is the true end of file.

When the auth MDS supports it, let an O_APPEND write need Fx as well as
Fw, and ask the auth MDS for a turn while it waits.  Ask once per turn,
and again only if the auth cap moved (an export or an MDS restart may
have lost the request) or after CEPH_GET_CAPS_WAIT_TIMEOUT: the waiter
is woken by every cap message, and answering each of them with another
request would flood the MDS.

The MDS revokes Fx as soon as the next client asks for a turn, maybe
before the waiting write could take its cap refs.  Keep a revoked Fx,
with Fw and Fb, until then, or the turn would be lost before it was
used.  The write's Fx and Fw refs then hold the hand-over back until
it is done, and the cap flush that releases Fw carries the new size.
Only the write that was waiting when Fx came may use it while it is
being revoked: a later one, e.g. this client's next write while the
revoke waits for our dirty data to be written back, gives the turn up
and asks for a new one, or the other clients would never get theirs.
So does a write that needs more max_size than it has, which the MDS
cannot grant while it takes Fx back.

The flush paths (try_flush_caps() and the flush replay) keep that Fx as
well, as ceph_check_caps() does, unless the write gave the turn up.

Once it holds Fx, the write moves to i_size as before; if that range
needs more max_size, it drops its refs and asks again instead of
writing less.  As the end of file may have moved while the write
waited, it also checks RLIMIT_FSIZE and s_maxbytes again for the new
position, which generic_write_checks() could not do.

The feature is checked when the write starts, but the auth cap may move
to an MDS without it while the write waits for Fx, e.g. on an export or
after a failover to an older MDS.  That MDS may keep the filelock in
MIX and never send Fx.  So the waiter checks the auth session again
whenever it wakes up: once that session is open without APPEND_EXCL, it
stops asking for a turn and the write falls back to Fw only, as with an
older MDS.

Link: https://tracker.ceph.com/issues/7333
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c               | 223 +++++++++++++++++++++++++++++++++++++++++++
 fs/ceph/file.c               |  51 ++++++++--
 fs/ceph/inode.c              |   3 +
 fs/ceph/mds_client.h         |   4 +-
 fs/ceph/super.h              |  14 +++
 include/linux/ceph/ceph_fs.h |   1 +
 6 files changed, 287 insertions(+), 9 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index ac96d6b85612..39c214ab78cb 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1056,6 +1056,44 @@ static bool __ceph_is_any_revoking(const struct ceph_inode_info *ci)
 	return false;
 }
 
+/*
+ * The caps that an O_APPEND write waiting for its turn keeps while the
+ * MDS revokes them, see ceph_get_append_caps().
+ */
+#define CEPH_APPEND_TURN_CAPS	(CEPH_CAP_FILE_EXCL | CEPH_CAP_FILE_WR | \
+				 CEPH_CAP_FILE_BUFFER)
+
+/*
+ * Whether the auth MDS is known not to serialize O_APPEND writes: an
+ * O_APPEND write that started on an MDS with CEPHFS_FEATURE_APPEND_EXCL
+ * may be waiting for Fx when the auth cap moves to an MDS without it.
+ * That MDS can keep the filelock in MIX and never send Fx, so the write
+ * must fall back to Fw, see ceph_get_append_caps().  The features come
+ * with the session open (also after a reconnect), so only trust them
+ * once the session is open.
+ */
+static bool __ceph_append_excl_unsupported(struct ceph_inode_info *ci)
+{
+	struct ceph_cap *auth = ci->i_auth_cap;
+
+	lockdep_assert_held(&ci->i_ceph_lock);
+
+	return auth &&
+	       READ_ONCE(auth->session->s_state) == CEPH_MDS_SESSION_OPEN &&
+	       !test_bit(CEPHFS_FEATURE_APPEND_EXCL, &auth->session->s_features);
+}
+
+static int __ceph_append_turn_caps(struct ceph_inode_info *ci,
+				   int implemented)
+{
+	lockdep_assert_held(&ci->i_ceph_lock);
+
+	if (ci->i_append_waiting && !ci->i_append_yield &&
+	    (implemented & CEPH_CAP_FILE_EXCL))
+		return implemented & CEPH_APPEND_TURN_CAPS;
+	return 0;
+}
+
 int __ceph_caps_used(struct ceph_inode_info *ci)
 {
 	int used = 0;
@@ -1597,6 +1635,12 @@ static void __prep_cap(struct cap_msg_args *arg, struct ceph_inode_info *ci,
 	 */
 	used = ceph_adjust_caps_used_for_lazyio(ci, used, cap->issued,
 						cap->implemented);
+	/*
+	 * Nor ack the revoke of an O_APPEND turn before the write waiting
+	 * for it took its cap refs, see ceph_check_caps(): the flush paths
+	 * would otherwise do so.
+	 */
+	used |= __ceph_append_turn_caps(ci, cap->implemented);
 	cap->implemented &= cap->issued | used;
 	cap->mds_wanted = want;
 
@@ -2279,6 +2323,13 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 	 */
 	issued = __ceph_caps_issued(ci, &implemented);
 
+	/*
+	 * An O_APPEND write that asked for Fx must be able to use it: do
+	 * not let the revoke for the next appender, which may come right
+	 * with the grant, complete before the write took its cap refs.
+	 */
+	used |= __ceph_append_turn_caps(ci, implemented);
+
 	revoking = implemented & ~issued;
 
 	want = file_wanted;
@@ -2468,6 +2519,13 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 				goto ack;
 		}
 
+		/* an O_APPEND write asks for its turn */
+		if ((flags & CHECK_CAPS_APPEND) && cap == ci->i_auth_cap &&
+		    !(cap->implemented & CEPH_CAP_FILE_EXCL)) {
+			doutc(cl, "asking for the O_APPEND turn\n");
+			goto ack;
+		}
+
 		/* things we might delay */
 		if ((cap->issued & ~retain) == 0)
 			continue;     /* nope, all good */
@@ -2506,6 +2564,10 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 
 		mds = cap->mds;  /* remember mds, so we don't repeat */
 
+		if ((flags & CHECK_CAPS_APPEND) && cap == ci->i_auth_cap &&
+		    !(cap->implemented & CEPH_CAP_FILE_EXCL))
+			mflags |= CEPH_CLIENT_CAPS_APPEND;
+
 		__prep_cap(&arg, ci, cap, CEPH_CAP_OP_UPDATE, mflags, cap_used,
 			   want, retain, flushing, flush_tid, oldest_flush_tid);
 
@@ -3129,6 +3191,35 @@ static int try_get_cap_refs(struct inode *inode, int need, int want,
 
 	have = __ceph_caps_issued(ci, &implemented);
 
+	if ((need & CEPH_CAP_FILE_EXCL) && ci->i_append_waiting &&
+	    !(implemented & CEPH_CAP_FILE_EXCL) &&
+	    __ceph_append_excl_unsupported(ci)) {
+		doutc(cl, "%p %llx.%llx auth mds%d has no APPEND_EXCL\n",
+		      inode, ceph_vinop(inode), ci->i_auth_cap->mds);
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
+	if ((need & CEPH_CAP_FILE_EXCL) && ci->i_append_waiting) {
+		if (!(implemented & CEPH_CAP_FILE_EXCL) ||
+		    (have & CEPH_CAP_FILE_EXCL)) {
+			ci->i_append_yield = false;
+		} else if (!(have & CEPH_CAP_FILE_EXCL) &&
+			   !ci->i_append_yield) {
+			/*
+			 * Fx is being revoked for the next appender, but it
+			 * stays ours until we ack, see ceph_check_caps().
+			 * Not if we need more max_size: the MDS cannot
+			 * grant that while it takes Fx back, so give the
+			 * turn up and ask for a new one.
+			 */
+			if (endoff > (loff_t)ci->i_max_size)
+				ci->i_append_yield = true;
+			else
+				have |= implemented & CEPH_APPEND_TURN_CAPS;
+		}
+	}
+
 	if (have & need & CEPH_CAP_FILE_WR) {
 		if (endoff >= 0 && endoff > (loff_t)ci->i_max_size) {
 			doutc(cl, "%p %llx.%llx endoff %llu > maxsize %llu\n",
@@ -3358,6 +3449,59 @@ int ceph_try_get_caps(struct inode *inode, int need, int want,
 	return ret;
 }
 
+/*
+ * An O_APPEND write is waiting for Fx: ack a revoke of the turn it gave
+ * up, and ask the auth MDS for a turn if we have none.  Ask once per
+ * turn; again only if the auth cap moved (an export or an MDS restart
+ * may have lost the request) or after CEPH_GET_CAPS_WAIT_TIMEOUT.  We
+ * are woken by every cap message, often with no news for us, and must
+ * not answer each of them with another request.
+ */
+static void ceph_append_kick(struct ceph_inode_info *ci)
+{
+	struct ceph_cap *auth;
+	int implemented, flags;
+
+	for (int i = 0; i < 2; i++) {
+		flags = 0;
+		spin_lock(&ci->i_ceph_lock);
+		__ceph_caps_issued(ci, &implemented);
+		auth = ci->i_auth_cap;
+		if (implemented & CEPH_CAP_FILE_EXCL)
+			ci->i_append_asked = 0;  /* that turn came */
+		if (ci->i_append_waiting && auth) {
+			if (!(implemented & CEPH_CAP_FILE_EXCL)) {
+				/* try_get_cap_refs() will fall back to Fw */
+				if (__ceph_append_excl_unsupported(ci)) {
+					spin_unlock(&ci->i_ceph_lock);
+					return;
+				}
+				if (!ci->i_append_asked ||
+				    ci->i_append_asked_mds != auth->mds ||
+				    ci->i_append_asked_mseq != auth->mseq ||
+				    time_after(jiffies, ci->i_append_asked +
+					       CEPH_GET_CAPS_WAIT_TIMEOUT)) {
+					ci->i_append_asked = jiffies ?: 1;
+					ci->i_append_asked_mds = auth->mds;
+					ci->i_append_asked_mseq = auth->mseq;
+					flags = CHECK_CAPS_AUTHONLY |
+						CHECK_CAPS_APPEND;
+				}
+			} else if (ci->i_append_yield &&
+				   !(auth->issued & CEPH_CAP_FILE_EXCL)) {
+				flags = CHECK_CAPS_AUTHONLY;
+			}
+		}
+		spin_unlock(&ci->i_ceph_lock);
+		if (!flags)
+			return;
+		ceph_check_caps(ci, flags);
+		if (flags & CHECK_CAPS_APPEND)
+			return;
+		/* the revoke may be acked now: ask for a new turn */
+	}
+}
+
 /*
  * Wait for caps, and take cap references.  If we can't get a WR cap
  * due to a small max_size, make sure we check_max_size (and possibly
@@ -3409,6 +3553,8 @@ int __ceph_get_caps(struct inode *inode, struct ceph_file_info *fi, int need,
 			/* make sure used fmode not timeout */
 			ceph_get_fmode(ci, flags, FMODE_WAIT_BIAS);
 			add_wait_queue(&ci->i_cap_wq, &wait);
+			if (need & CEPH_CAP_FILE_EXCL)
+				ceph_append_kick(ci);
 
 			flags |= NON_BLOCKING;
 			while (!(ret = try_get_cap_refs(inode, need, want,
@@ -3430,6 +3576,8 @@ int __ceph_get_caps(struct inode *inode, struct ceph_file_info *fi, int need,
 					ret = -EUCLEAN;
 					break;
 				}
+				if (need & CEPH_CAP_FILE_EXCL)
+					ceph_append_kick(ci);
 			}
 
 			remove_wait_queue(&ci->i_cap_wq, &wait);
@@ -3518,6 +3666,81 @@ int ceph_get_caps(struct file *filp, int need, int want, loff_t endoff,
 	return __ceph_get_caps(inode, fi, need, want, endoff, got);
 }
 
+/*
+ * Whether the auth MDS serializes O_APPEND writes, see
+ * ceph_get_append_caps().
+ */
+bool ceph_append_excl_supported(struct ceph_inode_info *ci)
+{
+	bool ret;
+
+	spin_lock(&ci->i_ceph_lock);
+	ret = ci->i_auth_cap &&
+	      test_bit(CEPHFS_FEATURE_APPEND_EXCL,
+		       &ci->i_auth_cap->session->s_features);
+	spin_unlock(&ci->i_ceph_lock);
+	return ret;
+}
+
+/*
+ * Get the caps for an O_APPEND write.
+ *
+ * The end of file that the write was placed at may be out of date: two
+ * clients appending to a file both hold Fw with the filelock in MIX,
+ * and nothing makes one wait for the other.  Ask the MDS for Fx
+ * instead (CEPH_CLIENT_CAPS_APPEND).  It hands Fx to the appending
+ * clients one at a time, in request order, after it gathered the
+ * other writers' Fw so that their size updates are applied, and sends
+ * that size with Fx.  While we hold Fx no other client can write the
+ * file, so i_size is the true end of file.
+ *
+ * The MDS revokes Fx again as soon as another client asks for a turn,
+ * maybe before we could take our cap refs: keep a revoked Fx (with Fw
+ * and Fb) until then, see ceph_check_caps().  Our Fx and Fw refs then
+ * hold the hand-over back until the write is done, and the cap flush
+ * that releases Fw carries our new size.
+ *
+ * Returns -EOPNOTSUPP if the auth cap moved to an MDS without
+ * CEPHFS_FEATURE_APPEND_EXCL while we waited: the caller must then get
+ * Fw only, as with an older MDS.
+ */
+int ceph_get_append_caps(struct file *filp, int want, loff_t endoff,
+			 int *got)
+{
+	struct ceph_inode_info *ci = ceph_inode(file_inode(filp));
+	int ret, issued, implemented;
+
+	spin_lock(&ci->i_ceph_lock);
+	/*
+	 * A revoked Fx belongs to the write that waited for it.  A new
+	 * write that finds Fx being revoked already, e.g. the next one of
+	 * this client while the revoke waits for our dirty data, must let
+	 * the revoke complete and wait for a turn of its own, or the
+	 * other clients would never get one.
+	 */
+	issued = __ceph_caps_issued(ci, &implemented);
+	if (!ci->i_append_waiting &&
+	    (implemented & ~issued & CEPH_CAP_FILE_EXCL))
+		ci->i_append_yield = true;
+	ci->i_append_waiting++;
+	spin_unlock(&ci->i_ceph_lock);
+
+	ret = ceph_get_caps(filp, CEPH_CAP_FILE_WR | CEPH_CAP_FILE_EXCL, want,
+			    endoff, got);
+
+	spin_lock(&ci->i_ceph_lock);
+	if (--ci->i_append_waiting == 0)
+		ci->i_append_yield = false;
+	if (ret == 0)
+		ci->i_append_asked = 0;  /* our turn came, ask for the next */
+	spin_unlock(&ci->i_ceph_lock);
+
+	/* ack a revoke that we held back for this write */
+	if (ret < 0)
+		ceph_check_caps(ci, CHECK_CAPS_AUTHONLY);
+	return ret;
+}
+
 /*
  * Take cap refs.  Caller must already know we hold at least one ref
  * on the caps in question or we don't know this is safe.
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 75fb12be209b..002fafe860e8 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -2500,9 +2500,10 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	ssize_t count, written = 0;
 	int err, want = 0, got;
 	bool direct_lock = false;
+	bool append_excl = false;
 	u32 map_flags;
 	u64 pool_flags;
-	loff_t pos;
+	loff_t pos, lcount;
 	loff_t limit = max(i_size_read(inode), fsc->max_file_size);
 	struct ceph_journal_info __ji;
 
@@ -2578,18 +2579,30 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		want |= CEPH_CAP_FILE_BUFFER;
 	if (fi->fmode & CEPH_FILE_MODE_LAZY)
 		want |= CEPH_CAP_FILE_LAZYIO;
+	if (iocb->ki_flags & IOCB_APPEND)
+		append_excl = ceph_append_excl_supported(ci);
+get_caps:
 	got = 0;
-	err = ceph_get_caps(file, CEPH_CAP_FILE_WR, want, pos + count, &got);
+	if (append_excl)
+		err = ceph_get_append_caps(file, want, pos + count, &got);
+	else
+		err = ceph_get_caps(file, CEPH_CAP_FILE_WR, want, pos + count,
+				    &got);
+	if (err == -EOPNOTSUPP && append_excl) {
+		/* the auth cap moved to an MDS without APPEND_EXCL */
+		append_excl = false;
+		goto get_caps;
+	}
 	if (err < 0)
 		goto out;
 
 	/*
-	 * For O_APPEND writes we may have waited for Fwx exclusive caps
-	 * while the previous Fwx holder (another client) extended the
-	 * file.  i_size has been updated via the cap grant message from
-	 * the MDS, but ki_pos is still the old EOF.  Re-read i_size here
-	 * (no extra MDS round-trip needed) and adjust ki_pos to the true
-	 * EOF.  Since we hold Fwx, no other client can change the file.
+	 * For O_APPEND writes we may have waited for caps while another
+	 * client extended the file, so ki_pos may be an old EOF.  Re-read
+	 * i_size here and adjust ki_pos.  With append_excl we hold Fx: no
+	 * other client can change the file, and i_size is the true EOF
+	 * that the MDS sent with Fx.  Without it this only helps if the
+	 * cap grant we waited for brought the other client's size.
 	 */
 	if (iocb->ki_flags & IOCB_APPEND) {
 		loff_t cur_eof = i_size_read(inode);
@@ -2600,6 +2613,17 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 			      inode, ceph_vinop(inode), pos, cur_eof);
 			iocb->ki_pos = cur_eof;
 			pos = cur_eof;
+
+			/*
+			 * generic_write_checks() checked RLIMIT_FSIZE and
+			 * s_maxbytes against the old position.
+			 */
+			lcount = iov_iter_count(from);
+			err = generic_write_check_limits(file, pos, &lcount);
+			if (err)
+				goto out_caps;
+			iov_iter_truncate(from, lcount);
+
 			if (pos >= limit) {
 				err = -EFBIG;
 				goto out_caps;
@@ -2615,6 +2639,17 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 			 * necessary.
 			 */
 			spin_lock(&ci->i_ceph_lock);
+			if (pos + count > (loff_t)ci->i_max_size &&
+			    append_excl) {
+				/*
+				 * Ask for more max_size with the new
+				 * range; we keep the turn if Fx is not
+				 * being revoked.
+				 */
+				spin_unlock(&ci->i_ceph_lock);
+				ceph_put_cap_refs(ci, got);
+				goto get_caps;
+			}
 			if (pos + count > (loff_t)ci->i_max_size) {
 				loff_t max_size = ci->i_max_size;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 2e5d1256a3a5..9e586c7e40b7 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -710,6 +710,9 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	ci->i_fx_ref = 0;
 	ci->i_wrbuffer_ref = 0;
 	ci->i_wrbuffer_ref_head = 0;
+	ci->i_append_waiting = 0;
+	ci->i_append_yield = false;
+	ci->i_append_asked = 0;
 	atomic_set(&ci->i_filelock_ref, 0);
 	atomic_set(&ci->i_shared_gen, 1);
 	ci->i_rdcache_gen = 0;
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..750cc72d53a6 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -38,8 +38,9 @@ enum ceph_feature_type {
 	CEPHFS_FEATURE_HAS_OWNER_UIDGID,
 	CEPHFS_FEATURE_MDS_AUTH_CAPS_CHECK,
 	CEPHFS_FEATURE_SUBVOLUME_METRICS,
+	CEPHFS_FEATURE_APPEND_EXCL = 25,
 
-	CEPHFS_FEATURE_MAX = CEPHFS_FEATURE_SUBVOLUME_METRICS,
+	CEPHFS_FEATURE_MAX = CEPHFS_FEATURE_APPEND_EXCL,
 };
 
 #define CEPHFS_FEATURES_CLIENT_SUPPORTED {	\
@@ -57,6 +58,7 @@ enum ceph_feature_type {
 	CEPHFS_FEATURE_HAS_OWNER_UIDGID,	\
 	CEPHFS_FEATURE_MDS_AUTH_CAPS_CHECK,	\
 	CEPHFS_FEATURE_SUBVOLUME_METRICS,	\
+	CEPHFS_FEATURE_APPEND_EXCL,		\
 }
 
 /*
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index b11083ad1da7..2fbeef60b23c 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -254,6 +254,7 @@ struct ceph_cap {
 #define CHECK_CAPS_FLUSH        2  /* flush any dirty caps */
 #define CHECK_CAPS_NOINVAL      4  /* don't invalidate pagecache */
 #define CHECK_CAPS_FLUSH_FORCE  8  /* force flush any caps */
+#define CHECK_CAPS_APPEND      16  /* ask the auth MDS for an O_APPEND turn */
 
 struct ceph_cap_flush {
 	u64 tid;
@@ -529,6 +530,16 @@ struct ceph_inode_info {
 	int i_pin_ref;
 	int i_rd_ref, i_rdcache_ref, i_wr_ref, i_wb_ref, i_fx_ref;
 	int i_wrbuffer_ref, i_wrbuffer_ref_head;
+	/*
+	 * An O_APPEND write is waiting for its turn (Fx) from the MDS, see
+	 * ceph_get_append_caps(); i_append_yield: it gave that turn up.
+	 */
+	int i_append_waiting;
+	bool i_append_yield;
+	/* when and where it last asked for a turn, see ceph_append_kick() */
+	unsigned long i_append_asked;
+	int i_append_asked_mds;
+	u32 i_append_asked_mseq;
 	atomic_t i_filelock_ref;
 	atomic_t i_shared_gen;       /* increment each time we get FILE_SHARED */
 	u32 i_rdcache_gen;      /* incremented each time we get FILE_CACHE. */
@@ -1459,6 +1470,9 @@ extern int __ceph_get_caps(struct inode *inode, struct ceph_file_info *fi,
 			   int need, int want, loff_t endoff, int *got);
 extern int ceph_get_caps(struct file *filp, int need, int want,
 			 loff_t endoff, int *got);
+extern bool ceph_append_excl_supported(struct ceph_inode_info *ci);
+extern int ceph_get_append_caps(struct file *filp, int want, loff_t endoff,
+				int *got);
 extern int ceph_try_get_caps(struct inode *inode,
 			     int need, int want, bool nonblock, int *got);
 
diff --git a/include/linux/ceph/ceph_fs.h b/include/linux/ceph/ceph_fs.h
index d70bbce1a1b2..d3f4953f12df 100644
--- a/include/linux/ceph/ceph_fs.h
+++ b/include/linux/ceph/ceph_fs.h
@@ -773,6 +773,7 @@ extern const char *ceph_cap_op_name(int op);
 #define CEPH_CLIENT_CAPS_SYNC			(1<<0)
 #define CEPH_CLIENT_CAPS_NO_CAPSNAP		(1<<1)
 #define CEPH_CLIENT_CAPS_PENDING_CAPSNAP	(1<<2)
+#define CEPH_CLIENT_CAPS_APPEND			(1<<3) /* O_APPEND turn wanted */
 
 /*
  * caps message, used for capability callbacks, acks, requests, etc.

-- 
2.53.0


