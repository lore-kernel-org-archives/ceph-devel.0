Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797851149;
	b=gM3aoriDlci1y7YnM6aeExi4du1lAsE1hP7ifM+r9lQPkc0hZUQhSKItmAcBnUo784it
	 YvUyc0nmF03Fo8Adhx1GpWP2OVwq4KSd6JRd3E8O6HYMbLtHgGRIk7bNnwF91qGDWfkCi
	 p6/aVzhnB8te4TjCiBkWi6BiG3B2n30CqV5uUjsfSCJ4KyZpJIBXs7OaL4awGeHdzX624
	 JZDwW6gYJfWBF4K0lMU3y0nQ/GKp96Wqb8xOUhRlDLICNtietkeDOEqWyPkcEDThIByfG
	 Y5wwRJPaS536GmSvlf87t7oGWi2jf3W89UGLfqk9/GST+6sax+yQIBLAtQadErAAy0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Er6eudVpDXiUfbB+veK6aEivTUcebzD4JE9oEumhxA=;
	b=B6iQXwxLFaDe9hefngS1uZBUUmqLsTOIsg55WUsUrwqu9ukpfmRQ17h23NXbuZtWIsek
	 d2aWxL4GiZOGl86uEMfebQ8/MBDBhnjR4yHPYs8Tu6xU2EyFnT7gDb5IiOL8Lvdspb490
	 +b9OJ/nQci6xXBjqada7CgX+Tr215No5c9bqR5taIEuW5pKnHeYL0naClHRkLTgqaKEQ9
	 7gm8NGFpQnlpTITJvD2h/JidN+tOn8Qu8NSYCtpjcdcaIhaqbyONx8lcg/XaSq8VMMSaS
	 WjbZuSNfqrLkmTjArwS9SPjSKgZZHtHPUYDCXG2isubiBMav9HYOUdTtmE7wCvoJmyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0g0y0Oa;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778FC606A6A5;
	Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0g0y0Oa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851149;
	b=1ZfnLTyrOzz/eZ9n2RjdpTZA9QkvK7XsiXFov9TJadz6V+u5NTrv2JEnpR+v0wjkl2OI
	 KIcdI2DTJDG6mXWHSStQGlE9V+VcvQrJTiqVyXc6Hm+Zvm3eMrg6IxOAdlJQ83+riHJoJ
	 SyNMlAALHGJOsaXm6yZtYmr6yT5mdh7oa6wVVD3xRrCCPxeeMPcU9r4+GqxSLqmHDvl8R
	 KgntyemChBxi8BLz8At8h+KCL2kt9TbzFPlcFB1LM83B7zz1YPOJ1wbgVJN2vc9Tg4q0G
	 54dRyx56aiNBzHMalXtyCIV1XlxUriK0wfBNhvNYXaS+2qplsy5S2NySM9I6ByO2r2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Er6eudVpDXiUfbB+veK6aEivTUcebzD4JE9oEumhxA=;
	b=xw2HeE5XBxy8cTBHZS2W9Z1m7RiD2Nc3GDKb9JPPmshNH39nGVi5TYQ1ZJVraXK1oVOt
	 5u5PE2XEegtjo7ukCzhd36hCjxg44TX4W3HvIwNzkZLrTlqnEU+yxFr2c4U2vMUDnznRL
	 ItVxRDXdoeytHCVvW794z4W3Rys0qbUx9O86UgqM/5rCCTyh1ZzOFL4JFsmt2U8O5lDx9
	 iRKGsaBjsRmOtdKs9vX+aot3Hfcj2ESQIf/ggcDGn9pNuxJjE8soVY2ffUgE+Ih0WMcX2
	 KCB/F9x1zuQpa4kKQ9vfDtRRdTekhG6vXLxMVER+X4iIZDJ5qO5rTwXfwtozQV0x5eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E09B91F000DC;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851149;
	bh=/Er6eudVpDXiUfbB+veK6aEivTUcebzD4JE9oEumhxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N0g0y0OaSfy+OfBp9lNLtyg2/l3LAQnGULKbhboBMvvw/sDoBcHaIS7sslrW0eUwi
	 81Jo2JO/Nk3wiLm9mmxlEOR2f1DbqHzpyed8U2HKW8jUQpr8JHL6V/RMEouojSx25J
	 VIWrDflq9zGF7jnQqh3d68/4IKoWQJM5nIq8r2r3eAGE3jLPYkbsZYYs2Ya/0PSaOH
	 Y5yrv94F1z5UTqaZ8+X3Dog+JqjZFGHd8Vu+WFDCUs2Oejn549iZZ3VKSD4Npcy/3U
	 QxS/+SP5lRmQnmyDZhzRqyVgyYt8fb0XR8Uq0pI63Hy5SCKRQG56Bm5EKSXKADz23j
	 mGZe6Q6iR4xvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 676F5561EA;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 12:05:41 +0100
Subject: [PATCH v2 5/6] ceph: drop a session message or reply for a session
 torn down meanwhile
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
Message-Id: <20261221-ceph-session-reset-fixes-v2-5-1e25b17ed818@clyso.com>
References: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
In-Reply-To: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=3992;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=pIMlPs6/KH2OFo0l3dBFYLuuWlWlFsgGrLq6+O89FiY=;
 b=PP7CqiqI9B7N4MaepWv0Mqcc7VR0Ux9QbIMKu742queHKlSPL5Df6oQUyIh7U6LAwGNNhLQjH
 ySvb9b1lbaqD5npm23wyTYU8jHOGZTXwQ0sQeAmA3kohCnKoQbtCXjO
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

mds_dispatch() drops a message for a session that is no longer
registered, but it drops mdsc->mutex before it hands the message on,
and the manual session reset, check_new_map() and the unmount can tear
the session down before handle_session() or handle_reply() take
mdsc->mutex again:

  - handle_session() unregisters the session on a CLOSE; when the
    teardown has unregistered it already, __unregister_session() hits
    its BUG_ON().  The manual reset sends a close and tears the session
    down 100 ms later, about when the MDS answers it.
  - handle_reply() puts a request that gets an unsafe reply on the
    s_unsafe list of the session.  The teardown has emptied that list
    and is about to resend the requests of the session, but it skips a
    request that got an unsafe reply.  The safe reply comes on the new
    session, if at all, where handle_reply() drops it as one for a
    request on another session, so the request is never done:
    sync(2) waits for it forever, and the unmount for mount_timeout.

Check that the session is still registered once mdsc->mutex is held
again, and drop the message, as mds_dispatch() does, if it is not.  A
REJECT can still come after the teardown, between mdsc->mutex and
s_mutex: leave the session CLOSED then, as the OPEN does.

Fixes: 2f2dc053404f ("ceph: MDS client")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 61ea5ee2e991..f876ca954091 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4228,6 +4228,17 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	/* get request, session */
 	tid = le64_to_cpu(msg->hdr.tid);
 	mutex_lock(&mdsc->mutex);
+	/*
+	 * As in handle_session(): if the session has been torn down since
+	 * mds_dispatch() found it registered, its requests are sent again,
+	 * and an unsafe reply would put the request on the s_unsafe list
+	 * of the torn down session, where no safe reply ever takes it off.
+	 */
+	if (__verify_registered_session(mdsc, session) < 0) {
+		doutc(cl, "tid %llu on a torn down session mds%d\n", tid, mds);
+		mutex_unlock(&mdsc->mutex);
+		return;
+	}
 	req = lookup_get_request(mdsc, tid);
 	if (!req) {
 		doutc(cl, "on unknown tid %llu\n", tid);
@@ -4870,6 +4881,17 @@ static void handle_session(struct ceph_mds_session *session,
 
 skip_cap_auths:
 	mutex_lock(&mdsc->mutex);
+	/*
+	 * mds_dispatch() found the session registered, but it may have
+	 * been torn down since: drop the message, as mds_dispatch() would
+	 * now.  A CLOSE would unregister it a second time.
+	 */
+	if (__verify_registered_session(mdsc, session) < 0) {
+		doutc(cl, "mds%d %s on a torn down session\n", mds,
+		      ceph_session_op_name(op));
+		mutex_unlock(&mdsc->mutex);
+		goto fail;
+	}
 	if (op == CEPH_SESSION_OPEN) {
 		if (mdsc->s_cap_auths) {
 			for (i = 0; i < mdsc->s_cap_auths_num; i++) {
@@ -5012,6 +5034,14 @@ static void handle_session(struct ceph_mds_session *session,
 		break;
 
 	case CEPH_SESSION_REJECT:
+		if (blocklisted)
+			mdsc->fsc->blocklisted = true;
+		/* as for the OPEN above */
+		if (session->s_state == CEPH_MDS_SESSION_CLOSED) {
+			doutc(cl, "mds%d reject of a torn down session\n",
+			      session->s_mds);
+			break;
+		}
 		WARN_ON(session->s_state != CEPH_MDS_SESSION_OPENING &&
 			session->s_state != CEPH_MDS_SESSION_RECONNECTING);
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
@@ -5023,8 +5053,6 @@ static void handle_session(struct ceph_mds_session *session,
 		session->s_state = CEPH_MDS_SESSION_REJECTED;
 		cleanup_session_requests(mdsc, session, false);
 		remove_session_caps(session);
-		if (blocklisted)
-			mdsc->fsc->blocklisted = true;
 		wake = 2; /* for good measure */
 		break;
 

-- 
2.53.0


