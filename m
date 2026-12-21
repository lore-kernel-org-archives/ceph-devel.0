Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838302;
	b=aBHelvj82IsdxuXUrTZq3i8tIFRC3y/TrUt5m/xVgiEqCc0wr2NTAp7FFrvew4P+lD25
	 674TN99RLzHN0tAk3ujgsRFgW1x7pUMujK4FJb8uSBQXvaxTYy4sDo7yT0IGBXz0mSoyJ
	 wvxSHvVBsfTAXG+fz+l05G2kbLick2/AsgFRVR+cFhv9q5Z6reYMIR/6xmxTGGJAwZ++V
	 Fe78l37jHGLiGv2Ea/vcMsKnUQO8BwPFsLGJw7YxNo/CtLe49mlltbbRLCfCd23XTo51C
	 SKcGxjtphgMBSr0B/0tpPmoYXEyDaJuPLnlz21zdRjapfx2gbVEKOG3dYDxgEKHDZLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R9qH+ncel12LWNavCndaBkLcjPb1sP4rcaN8u/xW+fU=;
	b=pupdwDpz5ohIk90SXkdWYuoD9dUCzltOKVzASrgDvUoJ82ZXK8sBcnJN5Kmvs6beCYoW
	 7R9axUTIQzkpI6iA9Dwnlf458v61fiQvP1mGUE4uuq8oeI/sm/q5sChKH6iMMqkJpN93A
	 5Ys58YnF4ztth44QFV/eV9Ajnfdax0PErJt9CcCw/iV3r21n8lACAENNxe0Yz+kfKKsZQ
	 na5qJeS3pw1+66yaasnFuPuRxr0Rr4zcOLhg0pmgGIs9a4vX0mCNN1p30VsJWKQpeqJBI
	 nDa8nf+Siaca9B3f9MIg08O5ydXTvSPudFXMR9OGyP4Q2KpbKYzEWYI+swNtCVbVj+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3rwnZU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CE760A2607;
	Mon, 21 Dec 2026 07:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3rwnZU7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838302;
	b=Hk2YZV969WYc589a+6ukeh7bWHXTE2Bo3Vt7GtBQ0qk6M6poQnYCuRt6poUJ754TLDEe
	 inVtd0lR6DHL6qStJTZMIcLVSvp8LIMa5wZhZucwRJsMX9NBoi1Pyy9APpyl861qN/L4s
	 1EV3ytGyI/Lpnz72nZZ14h1IP/CEHeLPJbbmhT45i6MVvESh6FjFs0R3S3fDv4DhKA6wu
	 zHLKyfH5cOvHS3O4Wq5+2zApxu09kAZhC8DFACQeiZBEyJbzKDcmx5maw2DpxSAu8A8nO
	 61UDLmG7i3E1SEUC/bkUzXQ7mjWRRnddXtC42Y0gpnu1afPgeds/07aNC4OX20lVDAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838302;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R9qH+ncel12LWNavCndaBkLcjPb1sP4rcaN8u/xW+fU=;
	b=bQm7ayYRkRxsMvQBar+ZIePUOwchfej9ZLhjn6mnMogeHKpi0IEha2M8L5Dpv6O0Dd0i
	 laJAX1QSKwP2JZ1K6Iklfr4z/+IwIw1MdOYMlnJzauZ0+4Ty/pbSXnl1F1B2AnFi9nXZn
	 xNnJisat5fTQ3ZivpPs9kvLouNlABh6+6dTYVFmeLQjDDcSmfHQx/z4w78foWa6efJ5+F
	 zqOnSrlAThao4Iho5Sa2InC7f+0kWJGe3kUfq5YlpkJtG0SbIbV8pbXsglG+lyP5PfPdg
	 z4+M/+h0bJEMLovuzUDbDiHck+kCDdI7Sg8VVEaXsqs+V0oav0xY6S5kS/1XymVLqbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D59C91F008B3;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838302;
	bh=R9qH+ncel12LWNavCndaBkLcjPb1sP4rcaN8u/xW+fU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A3rwnZU7VpgkMlkgf+mTyue1CiqpywChxfnIZ+BB6UWg8hvgcG3dc8BY/0fcoVUXB
	 YeBuzNLZCgOnBoiZ6QyCkarM0BYj86FkusNyx8InIFt9u5o2b+dsrARUAE09/YF9+n
	 w5C3Eq7wikXnO0VgDf2tO9Hx8mi/6kekOh0Us0GfD7B3wRnoDW1LuI0AyPTz+mtU7t
	 Nn+TTmg3wAulbm/dXydV/fN/Dofg8t5OCspUMcjc/xddnpY0cy/tcrRkP0oHotS+OK
	 yNBN7XeRVlM5njfB7DXSmofl/b7qUu6JOLXalVueZi3LsGw2PsRWKsflxHOAR2O5G+
	 4bMabgX7f/XLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64D4356017;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 08:31:19 +0100
Subject: [PATCH v4 7/9] ceph: close the session when a reconnect past
 up:reconnect can't be built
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
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-7-6c17ad3aa2de@clyso.com>
References: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
In-Reply-To: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=4096;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=mC4+iPFcE1rHuj1OYiHy0WYNUnc+1T/SDOoWFc04P/E=;
 b=j6YV4P3d6ajL4j65RvpQXLNLy435GzhPC1bljUgiqyIS1gaRzZLv0ChOJ11pMPPHhDmIN+2Pz
 SM4zMg79+arD2ww5J4OiLzmsR2pLPSLOwXSFQFjenBzsU1s0TH3b5aj
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Past up:reconnect the daemon denies any reconnect and closes the
session.  When the retried reconnect fails to build there too (-ENOSPC,
-EIO: anything that fails the same way again), nothing goes out and
nothing comes back: the session stays RESTARTING, and every request for
the rank, and umount, wait until the rank restarts again.

Do what the daemon's CLOSE would: unregister the session, mark it
CLOSED, drop its unsafe requests, remove its caps, and resend the other
requests, which open a new session.  Only a session that still owes the
reconnect and is still registered is closed this way.

Tested (3 MDS, mds_reconnect_timeout 20, no blocklisting on eviction
unless said) with a test-only hook failing every reconnect build,
failing rank 0, and a mkdir with a 60 s timeout once it is active:

  +-----------------+--------+----------+-----------------+------------+
  | build fails     | kernel | attempts | mkdir           | umount     |
  +-----------------+--------+----------+-----------------+------------+
  | -ENOSPC always  | before |        5 | times out       | hangs      |
  |                 | after  |        2 | answered (*)    | ok         |
  | -ENOSPC always, | before |        4 | times out       | hangs      |
  | blocklisting on | after  |        2 | EACCES at once  | ok         |
  | -EIO always     | before |        4 | times out       | EBUSY      |
  |                 | after  |        2 | answered (*)    | ok         |
  +-----------------+--------+----------+-----------------+------------+

(*) The first mkdir after the close may get ESTALE: creates that were
unsafe at the failover aren't replayed, and the new daemon hands their
numbers out again.  A denied reconnect does the same without this patch
(4 of 4 runs with 50 unsafe creates).  No KASAN, lockdep or DEBUG_LIST
reports.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index f8ea0329c989..87c56d05ec58 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5836,6 +5836,39 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		else
 			session->s_state = old_state;
 	}
+	/*
+	 * Past up:reconnect the daemon denies any reconnect and closes the
+	 * session.  One that can't be built won't be either: do what that
+	 * CLOSE does, rather than leave the session RESTARTING, with every
+	 * request for the rank waiting on it until the rank restarts.
+	 */
+	if (was_needed && !unregistered &&
+	    test_bit(CEPH_MDS_SESSION_RECONNECT_FAILED,
+		     &session->s_recover_flags) &&
+	    ceph_mdsmap_get_state(mdsc->mdsmap, mds) >
+	    CEPH_MDS_STATE_RECONNECT) {
+		clear_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
+			  &session->s_recover_flags);
+		clear_bit(CEPH_MDS_SESSION_RECONNECT_FAILED,
+			  &session->s_recover_flags);
+		ceph_get_mds_session(session);
+		__unregister_session(mdsc, session);
+		session->s_state = CEPH_MDS_SESSION_CLOSED;
+		mutex_unlock(&mdsc->mutex);
+		pr_info_client(cl, "mds%d reconnect failed, closing session\n",
+			       mds);
+		cleanup_session_requests(mdsc, session);
+		remove_session_caps(session);
+		wake_up_all(&mdsc->session_close_wq);
+		mutex_unlock(&session->s_mutex);
+
+		mutex_lock(&mdsc->mutex);
+		__wake_requests(mdsc, &session->s_waiting);
+		kick_requests(mdsc, mds);
+		mutex_unlock(&mdsc->mutex);
+		ceph_put_mds_session(session);
+		goto out_release;
+	}
 	/*
 	 * check_new_map() doesn't queue a reconnect for the maps it
 	 * handled while we were at it, as the bit was clear: retry for
@@ -5853,6 +5886,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 				      CEPH_MDS_SESSION_RECOVER_RECONNECT);
 	mutex_unlock(&mdsc->mutex);
 	mutex_unlock(&session->s_mutex);
+out_release:
 	ceph_pagelist_release(recon_state.pagelist);
 	if (err != -EAGAIN && err != -ENOENT)
 		pr_err_client(cl, "error %d preparing reconnect for mds%d\n",

-- 
2.53.0


