Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978407;
	b=PgGWvphPeEQayQ2Ik+STJR/GXUOBigd2WWzyxvFE23RagTcwkhZFjRPoVfSlglAaVWVC
	 8mw988VA4tC//SmRmNdkAUKv+DAnU/h9e0sbkLFXN7q3I7fDgHM7yTZIxvhI2ZkEixap/
	 dfJsM8PMzsTwh1U4cUiI8GfgR+t8dRLW8zL0GFRhjZSofo+nJHZQFIlAiYgsreJCppwih
	 +qTOQgM9mlaUsTBxpp/Z94SVH2IDPLWk0LBy8x55CB9DmMd21F/wP0Z0dN13ajo7b2x7B
	 /mbsle4u80Fml0dQpKFrISHQSjZS6p+M8M/znexQ4vvHLzW6yM5+kqdeoEX+3RRk/Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZdvECBYDvvxRI2mfDCQS+qgTNHVeeRzgSVv491lp5Q=;
	b=j0foAs1jt0CSV5jEnYEF4EAdBbhYiLAH3jR6TDxvDQUC0gMgBS6R1kynr/4VUMuBRb53
	 M8T8qZrgSU3MbVdaVKbMcxVHQt023q8LBufrs4INqHKH8xIW3eaqr97W/AaN+IgWNh92p
	 iCX9oUDWHidv4aX1MXkQjkJS9aSCSS7/Aq9rbF+RZB8tocxmKfiM4EeBWc+zxx6P49qIU
	 oyav/u6/HuF6mXRfSJIGyU+KlyQsXAA3Fy5738zruMcwzT5nF40YGiBj9SH8unnMgak0A
	 m5fefNRI5HSvWSq1A/YPwsu4TpabRL2eRqPlrgtvS1gSenO+5CJjHc//XTXQmRdEk2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HKhx6b/I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9634960A2606;
	Fri, 11 Dec 2026 08:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKhx6b/I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978407;
	b=aNjxJiKn/P8ShF4RrKeK9nuAsaqJIRfcNhUZqPYd3HYtoh2LijTO/U2ds+eU7ytj7yNy
	 68kN0EHKP98aoJpzbPL+pCnVg/mY25vaBMvpL3Pc8a/3yNww8wgjR2eNs9rauCZQd08k3
	 ndLrhqjDef3vy0BV+iFiUQn5+T41QAOkomL9qPyPfgleb2LywbtafazsrCCXBiMBahkNF
	 sbGugss+FyHeJVwPlzWx9L1cS8k7BoA3fa5i1oFWiIOX88O0fG3djRwN7OqMvOd6n05p9
	 FrlOz9kaO3LsKPvrpqP6EGpG6piA4i/eHRccRuro+JepgE/8xBTj3NcKsbr+bF9Irbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZdvECBYDvvxRI2mfDCQS+qgTNHVeeRzgSVv491lp5Q=;
	b=JP4w5xXWztuhh5ViS8zDvM59V8kXpYUid57l6dPcfZSdszifZbHyf8hNyEl5/+9jSXJr
	 7gY9o1720r2pbiQ+2U50CM+kCOS3hu8+HaD+f9pSletbcO8QVZHU5El1xv3eYH0f4glnD
	 X0lSg32zMPpoXdbYDlCezvNrh9rsfL946YROW+IEQt0OYfnvY6j6lm9R/+/H1i50hV6CK
	 gTOnD5oMQStN/B+bfqLUagNr29+Jmv+2PqLjtmcVZ4n2oaUhyqK98iMbTgquEEumuvxQp
	 MEyyXptKjP5ZqhQJuM7zW1nYioO4Qy7IA0+HtY8oXEyQKCzGsk0FCMPcbb68SKnK0jQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DC8D1F0092B;
	Fri, 11 Dec 2026 08:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978407;
	bh=9ZdvECBYDvvxRI2mfDCQS+qgTNHVeeRzgSVv491lp5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HKhx6b/InGYmiS7nSFFvIJYc3mCkulShaA6FUgOwD7p/jcZP5TmFGNOSajvtM6eIj
	 O9qEr06c1Vrm8fiqh8gznOQ0YAplAh5kr9l9pfk9I5dpoaKaBCz9CoroiAd2/mml0w
	 GPVRn9yBk8yxLJ5+bF1sC5plNnfeWsHxbzeocC3fp2WJEiGlvjcc7gySWlw3lhSZGS
	 O7v9cjEaqQshWDQfxAYz/6KxI24SHezf/G4f5UAil99h/QzyYyGfe4emA4ANq+bNEY
	 x/vS1LLssjbWzKdOy56jef9eItraGlFrxGSY96kGN1DI5oXbKDfKFzO6DWku/zTiqS
	 14Ge3mGDo/eaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D575552718;
	Fri, 11 Dec 2026 08:40:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 09:39:54 +0100
Subject: [PATCH 2/4] ceph: send a resent request as a retry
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
Message-Id: <20261211-ceph-session-reset-fixes-v1-2-63caba1e7917@clyso.com>
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
In-Reply-To: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978402; l=4762;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=lVqyrVwodKADFDG7BxJP5Rkj/PrIBlMiJfQmIh4qtwQ=;
 b=B7JOIywZNBHqn8/7p59VjYmX9hQnt2tz8qd1s3Le7KTjeGzMRT8ioPHjNi6c9AsZ4e5CXNSjo
 CdWEYtXK6SyBmrqtOloZMUBx6jiz4jTyo/JZX/cQFI9rgZ4cbjXbFvR
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__prepare_send_request() encodes num_retry from r_attempts.  But
r_attempts is reset to 0 when a request is forwarded, and by
cleanup_session_requests() when its session is closed or reset, so
that kick_requests() picks the request up.  The next attempt then
goes out with num_retry 0, although an earlier attempt may have
reached the MDS and been done there.

The MDS only looks a request up in the session's completed requests
when it is a replay or num_retry is non-zero (Server.cc,
handle_client_request()).  When the MDS has kept the client's
session, e.g. it denied a reconnect, or the client reset the session
on its own, or a reply only came after the request was kicked, the
resend is run a second time: mkdir or link returns -EEXIST, unlink or
rename -ENOENT, a rename or a truncation is done twice.

Count the attempts sent in r_num_sent, which is never reset, and
encode num_retry from it.  An attempt that was never sent before
still has num_retry 0; for an MDS that has not done the request,
num_retry only adds the completed-requests lookup.  The overflow check
for old MDSs, whose num_retry is 8 bits, moves to the same counter.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 30 +++++++++++++++++++-----------
 fs/ceph/mds_client.h |  1 +
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 27c08a9661b5..99f1ba799768 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3582,20 +3582,28 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 	 * Avoid infinite retrying after overflow. The client will
 	 * increase the retry count and if the MDS is old version,
 	 * so we limit to retry at most 256 times.
+	 *
+	 * r_attempts is reset when the request is kicked to another
+	 * session or forwarded, but an attempt sent before may have been
+	 * done by the MDS: num_retry must then be non-zero, or the MDS
+	 * does not look the request up in its completed requests and runs
+	 * it again.  So count num_retry from r_num_sent, which is never
+	 * reset.
 	 */
-	if (req->r_attempts) {
-	       old_max_retry = sizeof_field(struct ceph_mds_request_head,
-					    num_retry);
-	       old_max_retry = 1 << (old_max_retry * BITS_PER_BYTE);
-	       if ((old_version && req->r_attempts >= old_max_retry) ||
-		   ((uint32_t)req->r_attempts >= U32_MAX)) {
+	if (req->r_num_sent) {
+		old_max_retry = sizeof_field(struct ceph_mds_request_head,
+					     num_retry);
+		old_max_retry = 1 << (old_max_retry * BITS_PER_BYTE);
+		if ((old_version && req->r_num_sent >= old_max_retry) ||
+		    req->r_num_sent >= U32_MAX) {
 			pr_warn_ratelimited_client(cl, "request tid %llu seq overflow\n",
 						   req->r_tid);
 			return -EMULTIHOP;
-	       }
+		}
 	}
 
 	req->r_attempts++;
+	req->r_num_sent++;
 	if (req->r_inode) {
 		struct ceph_cap *cap =
 			ceph_get_cap_for_mds(ceph_inode(req->r_inode), mds);
@@ -3628,10 +3636,10 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 		if (req->r_target_inode)
 			lhead->ino = cpu_to_le64(ceph_ino(req->r_target_inode));
 
-		lhead->num_retry = req->r_attempts - 1;
+		lhead->num_retry = req->r_num_sent - 1;
 		if (!old_version) {
 			nhead = (struct ceph_mds_request_head*)msg->front.iov_base;
-			nhead->ext_num_retry = cpu_to_le32(req->r_attempts - 1);
+			nhead->ext_num_retry = cpu_to_le32(req->r_num_sent - 1);
 		}
 
 		/* remove cap/dentry releases from message */
@@ -3667,11 +3675,11 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 		flags |= CEPH_MDS_FLAG_WANT_DENTRY;
 	lhead->flags = cpu_to_le32(flags);
 	lhead->num_fwd = req->r_num_fwd;
-	lhead->num_retry = req->r_attempts - 1;
+	lhead->num_retry = req->r_num_sent - 1;
 	if (!old_version) {
 		nhead = (struct ceph_mds_request_head*)msg->front.iov_base;
 		nhead->ext_num_fwd = cpu_to_le32(req->r_num_fwd);
-		nhead->ext_num_retry = cpu_to_le32(req->r_attempts - 1);
+		nhead->ext_num_retry = cpu_to_le32(req->r_num_sent - 1);
 	}
 
 	doutc(cl, " r_parent = %p\n", req->r_parent);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..cea88abd7517 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -420,6 +420,7 @@ struct ceph_mds_request {
 	struct ceph_mds_session *r_session;
 
 	int               r_attempts;   /* resend attempts */
+	u32               r_num_sent;   /* attempts sent, never reset */
 	int               r_num_fwd;    /* number of forward attempts */
 	int               r_resend_mds; /* mds to resend to next, if any*/
 	u32               r_sent_on_mseq; /* cap mseq request was sent at*/

-- 
2.53.0


