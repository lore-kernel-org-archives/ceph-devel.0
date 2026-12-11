Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978407;
	b=QaCG7E5qIjx1U5JtHlNQh72yeqnx0NEa+0o6CAHN2f3NjNrUav9eKsXRHPAJ6Trw6cAD
	 qmN5bu/QP6rOOlp01Sg60aSOXL09AAAxQ+Ela4zdDFRkktHiUHqv0R0QCwd3UdtZ9NJ5p
	 n1nGLhtxWGiRaJR0Pi4gvItVt/FMF5QcKaKH+04X4qpAJ0h6ZPMNdhFTahDPJ6P6ioBLx
	 JVCbN4mE3JxMfe01BSJqKIw8+TBpn3GQif8kbxd2/OX6aVSXlWK0kJFLZEq9BiLl8zHL9
	 rNOAs+xatFc3xNBKxOP/OZ7m/TopFeeJ3ZjNeKJn7M7hbooBiUtnyhKow6Ry4+zs/Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MLvZBoUsUp81V3oBF7TwnahFlUcTcn9/zziR8pZrkwI=;
	b=TU1ErxZtvoTKvkIENkrgF3E22K5kHzC4g6toZmAS5y46N8Cp6JVjUhERBhduXMor8ir1
	 ch63hCUVU6K7r/iyQ2PEAgIXw7OFLhD6SBcSHyyOPwxCzPBIAbZ+Uwbds+dNd4CZq6gmH
	 n2zB9G4SVhvPk3Xeck32iDjdilVB0hL4cqxuu0H6+r2mGPxsHhlH51AnDzqW42MiomfqM
	 pkBN7SwrtqCZYpulmGEpzmt7HFJKyJU5Nb+nB7KF02dbQbJG9XL1KHoqHKssxjuXPj+Dp
	 80NEgVjsbwPDMxMbC+kBA/WPa80YMMlZyaYjGpbrtUnQbpOuw0IGh4CIbB+4u0SVcwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JUyob/ez";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3701C606A680;
	Fri, 11 Dec 2026 08:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUyob/ez
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978407;
	b=eWbmbxVdqj2/NbPsGUFpUFTsNWQW4LFIvNRapEIa64CXdqWwY8UW6rHz3ejmI76Wz4Fh
	 pPwqB7mNWZiVBdY8OMfX3DfXEl07B/wS06L5WAbGby7HtAxvWPcE20jbZV6kjZnJT5gY9
	 LhbIBTXWA2GiUqMBBCfinDCSbOE2G7Ak5DOJK0pKLMx15IMDmYquMOBPHWDZ9crP2Dyn3
	 WOPYf15IKaSAIe3oJvLpm5MhaeE5KBBTQDkW31+FBFoSptlgxA9lSD7rDkAi2QZeUXtLC
	 HVOvzYSCDaPajkoSbetUfi9mx9nGvOuOToogw54bd92UIj0cQn3mUfEKawdxad32gig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MLvZBoUsUp81V3oBF7TwnahFlUcTcn9/zziR8pZrkwI=;
	b=jLnzu3kWwX33EYuLWi9r1MRm/tDGczj0P/G8aVhCogtxHko+eGOMCTX6ewDBfCNKmrne
	 DIgBwEojkftPju7ddpzZnQxWcUAEFM1QRmQQm/7+uK+CF6vTb2Y6TnQkmqUVgLA+P/jZp
	 0Lb0CGVQSTQAabjVYr5OJRKiU10peypBYHPzQsJd92TUQDXLM9hIoTV5NUSMEsV+D84re
	 ZkEF1yUE2KelyXrbLRBr7EImT4wn1l0glrPIBtvzrYjpSEeib2jZQ4/GQj5rPsyLf7cMG
	 Ahi16QvwxjG45oN/KmJFgQ9RIub9EucP8eopy3/iTa5VfclDnAE6RlAEYK43k5rVXMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 21CA01F00A07;
	Fri, 11 Dec 2026 08:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978407;
	bh=MLvZBoUsUp81V3oBF7TwnahFlUcTcn9/zziR8pZrkwI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JUyob/ezs4Cgh9RORzXHa+yJn634RLpT95R/KEBZVR3hSGdRFHJNHCYn7A7eBOS4D
	 dzn9yV5U1jtOWwSwX58hnf0ysOBx96zgSt2/w+8cnttzgQo6i+aichxxlep6PrRCPZ
	 su2ZgqTnornR5JAiquELNqIyv5g8MFnUFIzkw43GJnWOYwmmh4rxN/pngnPXRawO0W
	 3LkPa7wFmjSEgJdbLDCN1SXdYkMTgMuh+Hw2KAGaHCCKKvcs2NpfIO9xbrGylRfBlt
	 UXy+8r4A+okfCC9jhGiZ3Rk1IAA1hwGLVTGIr0HPRlLo2vzF2s+xY/XxkdGpimuolA
	 BG6A/BmIYlm0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 965405271B;
	Fri, 11 Dec 2026 08:40:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 09:39:53 +0100
Subject: [PATCH 1/4] ceph: don't add caps to a session that has been torn
 down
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
Message-Id: <20261211-ceph-session-reset-fixes-v1-1-63caba1e7917@clyso.com>
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
In-Reply-To: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978402; l=4641;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=WmhuSVLPS0qYrb2M+urYRnrqYci2A36saWzhIu6RMJA=;
 b=yDXVQpClxE7qkS8g1JwgwMCFfqLSGAS5Q7zZtYh+PTLXotJ+uYi0OeYQmj1C0/KNkVVT5dZ9k
 KmuQxTXVKxmC1EhQqij990R5IJotawNZd9av+prOpmTy8xZPiJihnnB
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_handle_caps() and handle_reply() check that the session is
registered, drop mdsc->mutex and only then take s_mutex.  The session
can be torn down meanwhile from another thread: by the manual session
reset, by check_new_map() for a rank that is no longer in the map, or
by ceph_mdsc_close_sessions() at unmount.  Each of them unregisters the
session and removes its caps under s_mutex.  The message handler then
goes on with the session as it is:

 - a cap import adds a cap to it, which stays on the inode and whose
   release is queued on the dead session when the inode is evicted;
 - a grant, revoke or import for an inode we don't have queues a cap
   release on it;
 - ceph_fill_inode() adds the cap a reply carries.

Nothing sends or frees what is queued on a session that is no longer
OPEN, so the cap is leaked when the session is freed:

  BUG ceph_cap: Objects remaining on __kmem_cache_shutdown()

and when the session is freed before the inode is evicted,
__ceph_remove_cap() uses it after free (KASAN slab-use-after-free on
the session allocated by register_session()).  Both were seen on a
stress run with manual session resets and MDS failovers, the second
with a delay injected before s_mutex is taken.

Have every teardown mark the session CLOSED before it removes the caps
under s_mutex; the manual reset already does.  Then check the state
once s_mutex is held: a cap added before that is removed by the
teardown, and with the session CLOSED drop the cap message, and take a
reply on it as one without a cap.  The MDS has dropped the session
together with its caps.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c       | 14 ++++++++++++++
 fs/ceph/inode.c      | 14 ++++++++++++++
 fs/ceph/mds_client.c |  4 ++++
 3 files changed, 32 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..9f30de8673b7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4872,6 +4872,20 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/*
+	 * The session may have been torn down while we waited for
+	 * s_mutex: its caps are removed, and nothing would ever remove a
+	 * cap added to it now (by an import), or send a cap release
+	 * queued on it.  Every teardown marks the session CLOSED before
+	 * it removes the caps under s_mutex, so a cap added before we see
+	 * CLOSED is removed by it.
+	 */
+	if (READ_ONCE(session->s_state) == CEPH_MDS_SESSION_CLOSED) {
+		doutc(cl, " mds%d session closed, dropping %s\n",
+		      session->s_mds, ceph_cap_op_name(op));
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 151879b402c4..ab8524556f41 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1136,6 +1136,20 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 
 	info_caps = le32_to_cpu(info->cap.caps);
 
+	/*
+	 * The session may have been torn down while the reply waited for
+	 * its s_mutex: its caps are removed, and nothing would ever remove
+	 * a cap added to it now, or send the release of it.  Take the
+	 * reply as one without a cap.
+	 */
+	if (info_caps && !ceph_in_snap(inode) && session &&
+	    READ_ONCE(session->s_state) == CEPH_MDS_SESSION_CLOSED) {
+		doutc(cl, "%p %llx.%llx mds%d session closed, ignoring caps %s\n",
+		      inode, ceph_vinop(inode), session->s_mds,
+		      ceph_cap_string(info_caps));
+		info_caps = 0;
+	}
+
 	/* prealloc new cap struct */
 	if (info_caps && !ceph_in_snap(inode)) {
 		new_cap = ceph_get_cap(mdsc, caps_reservation);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..27c08a9661b5 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6000,6 +6000,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 
 			mutex_lock(&s->s_mutex);
+			/* see ceph_handle_caps() */
+			s->s_state = CEPH_MDS_SESSION_CLOSED;
 			cleanup_session_requests(mdsc, s);
 			remove_session_caps(s);
 			mutex_unlock(&s->s_mutex);
@@ -6951,6 +6953,8 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			/* see ceph_handle_caps() */
+			session->s_state = CEPH_MDS_SESSION_CLOSED;
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
 			ceph_put_mds_session(session);

-- 
2.53.0


