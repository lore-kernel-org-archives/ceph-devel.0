Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016530;
	b=g2rPcQO7F73Y1bWml8vwt02nYzqO5z0X+yxbAWOruE593WWLv6fuu2D8TbLTj9XoIJwC
	 znAGI/aF7xfz89VTzIvf6F9/8VA+NAxbrHFFICUjTByKnvnJRjPXwTO3RVmCzaaaEw9h7
	 gz1KOw7Dq7XvczVFmjN6bJQhsbORRIWY4eMgSlyFmZYTaqk6IIi7eF9uz293lP3AmL/9S
	 VQD36dV7J3WuD2Ie5j9ZzhxMFDQoexvlq1Js4FibhQGxvJWupY+Yr7pvwfucu+RJJhQr/
	 34egOPV5np4p/7eh/Oqe9HiemKx+OD2qbnfUfazg75ycwqePsrSUxCwwrLCb5COUpqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fMrkrzyXbE97dyJDFtAl8jS3VxTvPE/CsGBbFonZ25k=;
	b=r9Z16U1r/USidKLAjRURUB+3GYG1gO4IZFjUGbJOc25/0ZgLuvJ8emIB4kvfaHjUEa8q
	 RADpYhzGNQOvjfNhUBIEG1Y+2aBuxTFV/40mLUgxG8mK3HpWCSdYqI+Z7uXed4+vqK2zE
	 /GRi5yRoVbBlIUNZYDG3q+7AcWIuKNoi+IGweP1NcEBohdowATbSUGHjupqXUb3Ne9qZj
	 Eh4WlLV1z8e6xkNBNchfPfQBrvBDhl+wSSDef7NiZeNH6AFhT1litojA/21/KdK2+iUfY
	 AYHefYAuCvqfXR4+I0smH82ZN6SduSmKlFfF+qHulAdGSqlweA/DBObwJrGnrdMwdMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4g65Nz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3348606A682;
	Wed, 23 Dec 2026 09:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4g65Nz6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798016530;
	b=Ke7dAnWbDhexQBwdLJTdZGB/yZuCDgClmyXBxUCFGmZbWVfOn3VqT8z20Q6BF2lOXORc
	 HiuP8Z6P/8/dHb1lwRRoJR9OJR3oZCfazF9byzpGy5bFobDF/FYIyAXNv8HcJqSKfhSTe
	 qU/o+8euHUsvwQi5GRH6Ns4ZFths+ctNmXtP0vyh4ptcpsyiIPIhHcv0szZxB9+0q2zBZ
	 kQ5Nliy4D61up/BJwzXWKhQTiWV0JJNa6UlLpgkzj6Vko9ds1vR2f/hlNLbTDLlO8I1a6
	 pp+rj6b5GfapQJlHihLbdj/t2kgSzAySLrwFp4xq9QA7SdQeUwTtCiN+PrIJOQ6XEgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016530;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fMrkrzyXbE97dyJDFtAl8jS3VxTvPE/CsGBbFonZ25k=;
	b=y4S90Xxq2egarrwFEkBFPkFoM7Y09T3tmDAiVgsfzZ1mBLzjQrhegeTHpVW3oTp/eGyb
	 PQo6lIbqtkQ5HD9vO5aQ7XvS0O09SSxgEnO0PJOiE5wxdeY8SvUUrRujYZzyTLz5XoqmG
	 PXwOAl3C/x0Va5joRqjlRvBmbuqWYSypFFRHniuQRoV/MBfurmTzei5HBhbkQFBWcWY5P
	 nJ2w/b3Rka8uyRcDl9PeMkH4ySxbFyirlHdyQotDOveUg9YmCzSlJsphsVhPSMuAQegHQ
	 TQ+NdFt5niyVvJnIPtdt+ROX0Tqoodtzc1HX3CUKa+N0ZGqX3znIYGi6op2zms7U84Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70B741F000DB;
	Wed, 23 Dec 2026 09:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016530;
	bh=fMrkrzyXbE97dyJDFtAl8jS3VxTvPE/CsGBbFonZ25k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W4g65Nz69QKqv758E2IVjaeHkH0Lp6TU9FEK5+Wqs6NEnh14jRWqrnu7qPtDylZw7
	 xi1VLKYD7Vtrgw4xjzPLsRzQOMG2NQiwRwBVVntuFg/8ABfIszDhfZXJ22P18t10lW
	 +Jh77FUi5yRrJK9gOUigBd9pkQgpyaRbcwnuYIv1QYr8kSwfnha+KmAXa3mVu8DQi+
	 kI+nh28wLWnzgAYbggGfYlIfA/7K6dQq9h5jMxERKnn7qcBNo4qDOMe387u9BXeMEn
	 p+1j9ss5K0KhKQCMFroWrDq6JJUdfz/o2xupN7AVtCM4pwhWalwS7o+IQp7wzQ41i/
	 L7KJVtV7GcXtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0167456ED3;
	Wed, 23 Dec 2026 09:02:09 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 23 Dec 2026 10:01:05 +0100
Subject: [PATCH v3 2/2] ceph: unregister aborted requests in
 ceph_mdsc_wait_request()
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
Message-Id: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-2-72a73b04e011@clyso.com>
References: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-0-72a73b04e011@clyso.com>
In-Reply-To: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-0-72a73b04e011@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>, Sage Weil <sage@newdream.net>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016526; l=5499;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=rWi1R3OfEBQtFwEc+xv5PnNIQsJibbk7EL65rbrrnTM=;
 b=zCGWFabGDFuyBXm8XwRNOzsqQWySlc2pQezUH1uUCfPN7S37Y7pFMpHvJPLUZe2uwTa/liYhy
 oPoiJvvqIuCDHehfRwpnf+TpgcvmZe9hJzGuC6/22HmjrFpe8Kpxtno
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When the waiter of an MDS request is killed or its wait times out, the
abort path marks the request CEPH_MDS_R_ABORTED but leaves it parked on
its wait list (r_wait: mdsc->waiting_for_map or a session's s_waiting)
and registered in the request tree.  Once the waiter drops its
reference, the tree holds the last one, and handle_forward() drops it
when a further forward for the aborted request arrives: it unregisters
the request, but __unregister_request() does not take it off r_wait,
so the request is freed while still linked:

  WARNING: fs/ceph/mds_client.c:1233 ceph_mdsc_release_request+0x247/0x250
  WARN_ON_ONCE(!list_empty(&req->r_wait))

and the next __wake_requests() walk of that list uses it after free.
This was first seen in a stress test that SIGKILLs waiters during MDS
failovers.

Two other paths abort a parked request and complete its waiter with 0,
without going through the abort path:

- handle_forward(), on a forward sequence overflow; a further forward
  then frees the request as above;
- ceph_lock_wait_for_completion(), for an unsent file lock request
  whose wait is interrupted; the request stays parked and registered
  until the file system comes back.

Fix it in two places:

- __unregister_request() takes the request off r_wait, as it already
  does with r_unsafe_item, whichever path unregisters it.

- Once the waiter is done with an aborted request that is still parked
  on a wait list, ceph_mdsc_wait_request() unregisters it, whichever
  path aborted it.  Such a request is not in flight to any MDS, and
  nothing would send it any more.  This relies on the previous patch:
  handle_forward() no longer sends a request that is still on a wait
  list.

A request in flight stays registered as before: its unsafe reply must
still put it on the session's unsafe list (for replay after an MDS
restart) and on the inodes' unsafe lists (which fsync waits on), and
the caps the MDS issued in its reply must still be added.  Its safe
reply, the session's teardown or umount unregisters it.

Tested with fault injection (test-only module parameters) on a KASAN,
DEBUG_LIST and lockdep kernel against a vstart cluster with one active
and two standby MDS daemons:

  case                                          base        patched
  1 parked mkdir killed, then a dup forward     WARN + UAF  clean
  2 parked mkdir aborted by a forward seq       WARN + UAF  clean
    overflow, then another dup forward
  3 as 2, without the second dup forward:       yes         no
    request left parked when mkdir returns
  4 parked blocking flock interrupted by        yes         no
    SIGTERM: request left parked when flock
    returns
  5 mkdir killed after its unsafe reply, MDS    replayed    replayed
    journal paused, then MDS failover
  6 mkdir killed in flight before its unsafe    replayed    replayed
    reply, then as in 5
  7 readdir of 300 entries killed in flight:    2 / 2       2 / 2
    caps held by client / issued by the MDS
  8 stress, 15 min: SIGKILL of random workers   clean       clean
    (mkdir/create/rename/setxattr/rm), MDS
    failover every 20 s

"parked" is waiting for an MDS map while the file system is failed.
WARN is the warning above, UAF a KASAN slab-use-after-free in
__wake_requests().  "left parked" means still on the wait list and in
the request tree after the waiter returned.  Cases 5 to 7 check that
requests that reached the MDS are handled as before.  Case 8 (514 kills
and 38 failovers on base, 450 and 37 patched) did not hit the race on
base either and only checks for regressions.

Fixes: e1518c7c0a67 ("ceph: clean up mds reply, error handling")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 74f694425a69..d7f92cb413df 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1349,8 +1349,9 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 {
 	doutc(mdsc->fsc->client, "%p tid %lld\n", req, req->r_tid);
 
-	/* Never leave an unregistered request on an unsafe list! */
+	/* Never leave an unregistered request on an unsafe or wait list! */
 	list_del_init(&req->r_unsafe_item);
+	list_del_init(&req->r_wait);
 
 	if (req->r_tid == mdsc->oldest_tid) {
 		struct rb_node *p = rb_next(&req->r_node);
@@ -4094,6 +4095,24 @@ int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 		err = req->r_err;
 	}
 
+	/*
+	 * The waiter is about to drop its reference.  An aborted request
+	 * still parked on a wait list (killed here, or aborted by a
+	 * forward-seq overflow or by an interrupted file lock wait) is not
+	 * in flight to any MDS, and nothing would send it now: unregister
+	 * it, which also takes it off the wait list.
+	 *
+	 * A request in flight stays registered: its unsafe reply must
+	 * still put it on the session's unsafe list (for replay after an
+	 * MDS restart) and on the inodes' unsafe lists (which fsync waits
+	 * on), and the caps the MDS issued in its reply must still be
+	 * added.  Its safe reply, the session's teardown or umount
+	 * unregisters it.
+	 */
+	if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags) &&
+	    !list_empty(&req->r_wait))
+		__unregister_request(mdsc, req);
+
 	mutex_unlock(&mdsc->mutex);
 	return err;
 }

-- 
2.53.0


