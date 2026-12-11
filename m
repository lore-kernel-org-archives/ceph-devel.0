Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971799;
	b=GhE91DdnlsycR7XV9WDL6TGPaaK3RHye6oZ4TAKofb37odcc4umFI7KqcfvIKYVs7cME
	 iyIiEonblHzUfcmiRZrfTyfNKz4G+NUAEKb+GSB6mLo/+6dcuQ+kqQz5wfe5GDqj/jz/o
	 +lX23c1wNDLl4b/aTc8LCVnb/XZRKpUPk/Lu9GB28L3rbYfvsVfFWF+cMemH1kA2ns6Mj
	 AtsEH23UWkbAozf3snWJKoWRGC2voKTOY3QF3a7kzTu/0BuRJttsZtiAj3Cl+79uXePlU
	 1uugnmhX/hpLCKt5g+lo24akFubeSoUSu4/LeSS8Ght4OjmkPyCoclUXTIGQPNIX9Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971799;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UsdaviT2C7F77KSWbsh6lKAUzgbgV6ASR1QRT0V0d7Y=;
	b=V5Wc5XVfUSXXWSsQUNy2n1+nx+i8lVoVMyyUXMbGB9V2AYuQ62FPn5fqbRwU/IW2XXrd
	 8IVSHcr6XcQkV76zhy+fR7q4qhvmf9JrTYxVnlaSu7xs/rH/74sv3rM0Kue7meX7Kqja+
	 MY1N5Xy3CKCyRgPWISYP/jGY4Y1fgjSGoWtdC6yNfy+J2RJrVh7Au9BW6MNBZ1VjcBerv
	 1UYzWFfc4AsJTc6gzk3W3FNkeYRH19h9TrNOrWgzFg4KbDM7ZhowslX/Zrq47Mk3jZFaE
	 yueeH4lLjFpk4swW9FJYJg04WtyCdejaVvwWqz4Xl/c4hRrci3IVSWngvVasHzP98Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXaZ5sGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77466606A33B;
	Fri, 11 Dec 2026 06:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXaZ5sGr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971799;
	b=srgWauPEpONbBHMc/8B9zeO7WFEXXLfJa+4pqpVfHc0QoyKybt+WfN9uk/2VqNzkEb9h
	 88zS5saoWGrrJ+Zh7HWkl/gsKTyX8HkW835WlcdBOoN6uouhBRW0kPSjtR8saRDq0nl/B
	 tzXW0m5szV8NQEy1lp5oYEXPPFoZu85x1x/nncSedJ8Pcy0Ze6B1pc/t+5/Njaq6z1nRL
	 VlO/DX97IJiebUW4/N69Hy7VrSlrZns2BRRBaUvSR+bB31lI48PgxHyn0JAGGkDhbAA6W
	 Rb+NkufL/bVWcFJpUH8qf9swc8yY+Aocf90d1fqa+TlPye1v9dfitHBHpQvK7+KqP0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UsdaviT2C7F77KSWbsh6lKAUzgbgV6ASR1QRT0V0d7Y=;
	b=ZA9fJ1sKCq0rpv8KJyqthCGurg0ivMsscD/kmfiib/zUnWMoyEQ30qt3TV8tR9H9vr5J
	 ryFQyPcRTnQqPeQVdTtEaj+HICIFS5hy3WX0J90mmWFclGAMyu1SAsENk90+TTbSMFAQI
	 iZn+14aVSvpyZrF3hSaXZcCcGnIsUf4p0AsbhbLzpvbb3ix0J0jIhOz85i31rFJsBnhX9
	 WQ1OnLH6qexOWWpvoh/fUwygPzbuDIAqZYzq0VotOMHZzpFc8Y+sWxqxesxnFtNs7jC+B
	 C2Z1VUsnUboklm9dIngO1/SEGPWNwKRyUApXHffLq62idfEtZH2zwSLYwZOIXr4dDwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F41A61F00A07;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971799;
	bh=UsdaviT2C7F77KSWbsh6lKAUzgbgV6ASR1QRT0V0d7Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kXaZ5sGraz4sO0o+ffNqsOKFSWH5h3JSJpq8WPnkPZimDy9sC+ccDZwgyYgnCCbDw
	 XW4VgJojaEOYejlBu+4NkDS6xoSG2HXQBwVr2rr8a2ze+2h+HrFtw9ulfrBz0l6B45
	 DEdgSyqOv5FQ7bmrrzkgKkDDsAqZ6XdRjfKAunZ+MqzAnU55vwt2XdIyYjrHLnyJoN
	 FGGnnLb/1ul4oetlL7nx+XMT3ZyJpnG5wH1q0+IwIw2POXwCxcVLiY4zbbsGzJ+t80
	 tJ8s0yAW28+pajRzzB6rqtkAYJTJ+bKWGRokOmU10F5lpCb4xf5mFs99yytadksvsx
	 mZjp7tq03qFJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 81B285259C;
	Fri, 11 Dec 2026 06:49:57 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 07:49:50 +0100
Subject: [PATCH v4 3/6] ceph: report the caps being revoked in a cap
 reconnect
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
Message-Id: <20261211-ceph-append-excl-v4-3-33158ce731d2@clyso.com>
References: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
In-Reply-To: <20261211-ceph-append-excl-v4-0-33158ce731d2@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anthony D'Atri <anthony.datri@gmail.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971794; l=3837;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=NNlkFtGRXOPpiyW8PVrZ4oYtdIIjuMweH21eBBirqO0=;
 b=g5gLp7Fx0PkJum0SfOBKAD7CT3Pma+kKXhkBw1OUHH5krFlua2dTCGl25TjZYSE3BhuqVI9me
 fGmlSdUe3L0Cmkd6CGtBVLxrRGxvGu4rM0i9A6hSp7AEqpYBKHq++hd
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

reconnect_caps_cb() reports cap->issued to the new MDS as the caps this
client holds.  A cap being revoked has already left cap->issued while
the client may still use it: a write may hold Fw refs, an O_APPEND
write may keep its turn on Fx|Fw|Fb, or the cap message that gives the
cap up (and flushes the new size) may not have been sent yet.  The new
MDS sees no Fw here, and may hand Fx to another writer with a size that
misses this client's write.

Report cap->implemented and the caps that the messages not sent yet
give up as well, as the userspace client does (it reports
cap.implemented).  Reporting a cap that was given up already is
harmless: the MDS revokes it again.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c       | 19 +++++++++++++++++++
 fs/ceph/mds_client.c |  4 ++--
 fs/ceph/super.h      |  2 ++
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 0fe826c5eb09..54112b9bd8cd 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1719,6 +1719,25 @@ static int __cap_unsent_drop(struct ceph_inode_info *ci, struct ceph_cap *cap)
 	return cap->unsent_drop;
 }
 
+/*
+ * The caps to report for @cap in a reconnect.  The MDS takes them as
+ * what this client holds, so they must include the caps being revoked
+ * that it has not given up yet: a write may still be using them, an
+ * O_APPEND write may be keeping its turn (__ceph_append_turn_caps()),
+ * or the message giving them up may not have gone out.  A new MDS that
+ * took cap->issued alone would see no Fw here and could hand Fx to
+ * another writer with a size that misses this client's write.
+ * Reporting a cap that was already given up is harmless: the MDS
+ * revokes it again.  This is what the userspace client reports, too.
+ */
+int __ceph_caps_for_reconnect(struct ceph_inode_info *ci,
+			      struct ceph_cap *cap)
+{
+	lockdep_assert_held(&ci->i_ceph_lock);
+
+	return cap->issued | cap->implemented | __cap_unsent_drop(ci, cap);
+}
+
 static void __cap_msg_done(struct ceph_inode_info *ci)
 {
 	spin_lock(&ci->i_ceph_lock);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..b8e97d7ebac6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5059,7 +5059,7 @@ static int reconnect_caps_cb(struct inode *inode, int mds, void *arg)
 	if (recon_state->msg_version >= 2) {
 		rec.v2.cap_id = cpu_to_le64(cap->cap_id);
 		rec.v2.wanted = cpu_to_le32(__ceph_caps_wanted(ci));
-		rec.v2.issued = cpu_to_le32(cap->issued);
+		rec.v2.issued = cpu_to_le32(__ceph_caps_for_reconnect(ci, cap));
 		rec.v2.snaprealm = cpu_to_le64(ci->i_snap_realm->ino);
 		rec.v2.pathbase = cpu_to_le64(path_info.vino.ino);
 		rec.v2.flock_len = cpu_to_le32(
@@ -5070,7 +5070,7 @@ static int reconnect_caps_cb(struct inode *inode, int mds, void *arg)
 
 		rec.v1.cap_id = cpu_to_le64(cap->cap_id);
 		rec.v1.wanted = cpu_to_le32(__ceph_caps_wanted(ci));
-		rec.v1.issued = cpu_to_le32(cap->issued);
+		rec.v1.issued = cpu_to_le32(__ceph_caps_for_reconnect(ci, cap));
 		rec.v1.size = cpu_to_le64(i_size_read(inode));
 		ts = inode_get_mtime(inode);
 		ceph_encode_timespec64(&rec.v1.mtime, &ts);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index e337bcfb3843..f7c43fd75978 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -951,6 +951,8 @@ extern int __ceph_mark_dirty_caps(struct ceph_inode_info *ci, int mask,
 extern int __ceph_caps_revoking_other(struct ceph_inode_info *ci,
 				      struct ceph_cap *ocap, int mask);
 extern int __ceph_caps_used(struct ceph_inode_info *ci);
+extern int __ceph_caps_for_reconnect(struct ceph_inode_info *ci,
+				     struct ceph_cap *cap);
 
 static inline bool __ceph_is_file_opened(struct ceph_inode_info *ci)
 {

-- 
2.53.0


