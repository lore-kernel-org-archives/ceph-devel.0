Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978408;
	b=r+R9doIU+oykIonS/rZIxGTu5yn9lvhz66qeA7C8jcQutaY55BZEDIu+O2/baZ0Z5eu3
	 AWU//UqL7AfJvxBlzdlUUrRaEMbcrs8ZOD2kVK6zQCUYsJT6Lck94Jp5LXC/ubsw7F6rS
	 CwhTMgp8GkWNBlLFO5kc/4P01jb903rvQkilmmj4h9UT062vysXkrn35si8XZaxWxbDxs
	 pULgyiZQuexTT5J3LuZ74hhuzFXEyBh9u/lsQ63bZGNlaViAiUjQOXSSgx/zwKRizC83C
	 kyPl88ndRb8zXHilflITeNi/zbkLuiyhOg7l6b/HHo7+xIrwZ8AV2nULzGuvAXmhCcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IM1bxS07liL3/aLzOxUtJnOrNFnW+EHVDwiwO7/DOUA=;
	b=xqlBqq7h9HXh072fF5Kg9TK7HCzt0ACFDm6aGKlWFHBn6mF1m8mRodLDFWkX5OWJhRx9
	 D4DJr41GKjscY+cF/RRFnb+HdXmapjPoVJI1phWK0WH3LhrnX7argUHTHm919PvaeJQy4
	 vFUetXwXKDWLiajP1DChBq8rcZzzlDIL+1bFIqMzlboFLc5nqKTzPZU1Pxd8c2CetUNOl
	 LN92D1pt1nNG5GHLtYUBAcUtWucuL7onHMcAlSfqQcpunZcY3+2JD5UN7gprahYUX9aRL
	 g2yAsBuXG9U0kBqyl2FmBlloPU1xUPFPlLG9NCOg3cUBv2WHcoSe61iTpdBDIc6GBdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1sshySM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B59606A691;
	Fri, 11 Dec 2026 08:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1sshySM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978408;
	b=oaY0m9Jvn6Q4OrDWGndAuo53BEaO/r3qdTSrBxFU4Q5yb1Iva0tMkP11WerRxliSq6Ve
	 Q9oiQGcAOzu8vjl6eVsDr+tH9INxskMKoFZ7ACAJk+ewfuFva2I5N3WQ/Xi9f8kJm0OVx
	 c5teZ+SqnHb39WXYpoZ9ufKuP/2v4CIJvZq6ru9ypGfp50aB/baZJvMBrigKLQYIj6noO
	 90d1q6GH00OMCzNKJg0Mn5iUn8EcUg1D59MwtxPpa7lAC4jvFI0BhPaw8EPAQuO+WMvHN
	 FCZr8Edpil8HiQ6btas4PUZxULpO2+e7+wvDlh/nuqLBYAjmKKwm1jFoGWLRLDoEUUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IM1bxS07liL3/aLzOxUtJnOrNFnW+EHVDwiwO7/DOUA=;
	b=EBu7XbovHP+5ozF9w6ckITxp2rxL9fYYiR40BtUt/aXTFXvrXRLNbEOT8EPIDWVXHUlT
	 tYVp6a/AoV9hDRnfXJsVpWGztNBZl0Y9C1RKxKcAjs8cvu0m0eSzNZNfNSunURPG6G0m0
	 9lLcubZKyafR4iRfL/ullcjlSHKQ4ljq1Y2AEhLYF8o6CWNA+Ldmpl8NQT7DNcYYBRxLI
	 JkseQpYBZK7tKYRAbcLDIQrA5p0W0f8dY/6TocTOFNIsv26/0y6aPQSCEq9d+dMdGTpm/
	 RXhCyQjws+e7lhrW6DxPhHjsfzWQeBFJ1P9K9UUAMT+e1qJSIvabj/yWqpTNd/MDMMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CEB2F1F00A11;
	Fri, 11 Dec 2026 08:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978408;
	bh=IM1bxS07liL3/aLzOxUtJnOrNFnW+EHVDwiwO7/DOUA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J1sshySM7XdlomkHqJ/KyetmiekVjFqZgdRqVBY58LjLXCWHLgghuQKjFv3KTg02I
	 Ce5BKlC2Oe5SLeKybujnXfuf0DFE2yr6uIY0ckLqNBjocqCuNDgMzZYt2B4WuOsP7a
	 5jnyOi8am7arWLiZH7G0Fp0YY4TQzVJ279GBNuj//aRZMVwfn3f3sbHISiVyKXL+IM
	 jnNCz3dMJFE2adJi6KWBIpKyuEZF+O2HCZnqJjwAwiizMyc1STggR448DjmDu4h3+v
	 RSGX3CPI43Ot0Io6E0xDqnwrZ4Dn+qGe27lIEM2tdc6GeR93AJutq1YZjAunlBmAq8
	 0/rud/OevWxcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 554A852734;
	Fri, 11 Dec 2026 08:40:06 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 09:39:56 +0100
Subject: [PATCH 4/4] ceph: resend a request to the MDS it was sent to after
 a session reset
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
Message-Id: <20261211-ceph-session-reset-fixes-v1-4-63caba1e7917@clyso.com>
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
In-Reply-To: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978402; l=3279;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=cbXXWzBuaHo+ql+hkGiOv6Nu47f9Nk/hjb2quLaxb6g=;
 b=02Vbu3rKkOYkTNuRI9pcbwJJWUlux+u+fqxkyU4lsLLBN+Yx169MDjKj4qXcbte7vilFafcLs
 feBXtuDSFrWChz5Am178qN7xFhpbGFxhADWMli0yk8gPHUHYpQvKboZ
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A session reset tears down our side of the session and kicks its
requests, and __choose_mds() may now pick another rank for them, for
example because the reset dropped the caps that pointed at the old one.
The old MDS may still run the request: it may not have processed our
close, so it kept the session and its requests.  Both ranks then hold
the same reqid.  When the new rank sends a peer request for it to the
old one, the old rank ignores it ("local request ... not peer to
mds.0"), so the new rank waits for that peer forever.  Later resends to
the new rank are dropped as duplicates of the request it is still
running, and the request never completes:

  mds.1  client_request(client.4143:36684 getattr ...)  acquire_locks
  (client resets its sessions, resends to mds0)
  mds.0  client_request(client.4143:36684 getattr ... RETRY=1)
  mds.1  handle_peer_request client.4143:36684 from mds.0
  mds.1  local request request(client.4143:36684 ...) not peer to mds.0
  mds.0  request_kill ... -- waiting for peer reply, delaying
  mds.0  handle_client_request ... RETRY=2
  mds.0  request_start already processing ..., dropping new msg

The fsstress process stays in ceph_mdsc_wait_request() and the unmount
fails with EBUSY.

When a session is cleaned up, resend each request already sent on it to
the same rank.  There a resend of a request that is still running is
dropped as a duplicate and the first copy replies, on the reopened
connection if the MDS kept the session.  If the inode has moved, the
MDS cleans up its copy before it forwards the request.  __choose_mds()
ignores the hint for a rank that is not up.  A session the MDS rejected
gets no hint: the MDS has dropped it with its requests.

If the MDS did close the session, a request it could not kill yet (one
waiting for a peer or a commit) never replies, and the MDS needs to
retry the resend once that request is gone; that is an MDS change.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4fb630aa39bb..11086bb44fcd 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1945,8 +1945,23 @@ static void cleanup_session_requests(struct ceph_mds_client *mdsc,
 		req = rb_entry(p, struct ceph_mds_request, r_node);
 		p = rb_next(p);
 		if (req->r_session &&
-		    req->r_session->s_mds == session->s_mds)
+		    req->r_session->s_mds == session->s_mds) {
+			/*
+			 * A sent request may still run on that MDS: it may
+			 * have missed our close, or be unable to kill the
+			 * request yet.  Resend it there, where a duplicate of
+			 * a running request is not run again.  Another MDS
+			 * would run it a second time, and could wait forever
+			 * on a peer request that this one ignores for a
+			 * reqid it already has.  Not when the MDS rejected
+			 * the session: it has dropped the session and its
+			 * requests, and would fail the resend.
+			 */
+			if (req->r_attempts &&
+			    session->s_state != CEPH_MDS_SESSION_REJECTED)
+				req->r_resend_mds = session->s_mds;
 			req->r_attempts = 0;
+		}
 	}
 	mutex_unlock(&mdsc->mutex);
 }

-- 
2.53.0


