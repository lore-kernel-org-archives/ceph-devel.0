Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838300;
	b=M2BuNLNl7LE4cQaXvyCkws8CimUiBd6c2U93PyhSpqX0nJMNQj3qZ95ypC09ZgUy8XAV
	 JOa3m+nyoBX7aTYS21N0O1pE+Vjn7Irb0tGrS+aQ92MBzyuFjZokgOnFunB1myUAbC4vG
	 8zJDOkPCCRQwzkAszSehgShEJGbhbPixxq2ssY/Rxlh0YFxTV18nzWOU1spE42w4ivUCt
	 kmedEfhZEocNnvUkmT9UUBZf9gxmMZOKIxPTw06kGQO/G0dvpV4fRaEMoDyP6/0VUp41Y
	 44YJA6xTgR4DOkKGko1YX9ze3zlHs52j4YAGIBWTogWG/JA8GxtCJ0tCMKYEAvrOmlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E/0bpqElI/rtJnkgFP9USFbEMzcA6jWHouIGdmBlmrE=;
	b=xviZ9gaFk/q/2r/EBrGsyLbwuU7bx95QgLMRYfQFyh6euW/HMWNKjUvnV0mCkSmnn7L1
	 lFO0X5bZdR761SzahespPPOEB1qDlqbE53GjNGuBXPhRQFrVgqcafkATLNZSieKzvZf/S
	 yRg+eFyJIPZKKq6qzUlUKib79od9nIhziwDXFEkJU4OPIzjnu6rpUg6Ug4g2zUIotjZsM
	 kBXYyn/iA+bWrVRTy/QBwMUYQRltINJNnE91PUG7BiN08Uq3zwbRgPI0643IlioInQhpe
	 XWkSZlqT22nx01rFidztADCJVzhZd0tPEemTNvE9rpOf3mpB2xcxyxOXhiIyVJmfGDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhgCE35b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782DD606A33D;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhgCE35b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838300;
	b=WrQJ3JItScn9Bx3z+9VLe6S0U5fJ9kHuLxZuOEQvQEs7EqX4nr5l0/xIKicBDqmex4vM
	 sS1ZGKVN+eb9rvA7+SPbDx3OinijClhlJEPD85MHEx5/ulxvaZVwcmhEOjRi2qJ4vbm0I
	 CN+nOD+w/WF57cN7ypYC+89UZLdX6WRz6Iypvsrlh7nV+se6enx7aFc5qRrk8lw3p6RDg
	 NPPoD3lyDQ2g6/Yg8jSw6T55w84iIPW7vJlCopAcYPZ4PFQwTQ49D2DfwZmwzAKnkA5qZ
	 M5yoQrdFkhR6UY7bBu5Xg9y+SzFORFaPNhSwwOMURSTuXr+KybIzccfVHpFuJ6trHqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E/0bpqElI/rtJnkgFP9USFbEMzcA6jWHouIGdmBlmrE=;
	b=yUoMAScpHwbED0bOb8B5ceLxhqYFf3EpZh3U1szYozIkUqL+b2/2TZzltvki4DhzW60K
	 tsKtNQnxJLdE8+cD7y301NHXrd5VlWkS8iaxwtOA17lBJoaugf0kTHaGrMOEWCBGyKy+5
	 YEF+Py0eE2eNQGiaCCfOF5ECIgMcbBCqhn/tFPU0aJsj+owczWycBigQwflaC4me1OO/4
	 QgdhFTeL7jwocTR0vw+K4hQlQGt09JmePbRZk7HT+D7AzYLZ4upPkJFCDDChKrw5NOhN3
	 YDSFy/eFvyoHrBbnY2zERiO9xiBbHxZitNvOsAhQrQEBhg3rSZyFBB0zgfPcMcz4oJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2E841F000DD;
	Mon, 21 Dec 2026 07:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838300;
	bh=E/0bpqElI/rtJnkgFP9USFbEMzcA6jWHouIGdmBlmrE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KhgCE35b1KSAKw6PhSEnEaLwRcra2AwXxzuHUTysVM/WbMejsywRq6E0jTuqQDJ8h
	 UUYwiXLrlw8i9IGxhDlJFbEEYIK6layEg6KEew7RARrzp4NTKDEfJBBn8xubhCPP82
	 JlZ8gUczsYd2EbUwEVgvpq9lyKWzybOkWICMz5xejewVTKhqXfS+Q0voV0KH6gK1Fg
	 WoJ8vzD6KL9KEm5qV9VBG3pLgVRSqkLTXUza4HQuaZQ6hzd5xZXBEkEht0QtlrpFT8
	 dZxnUOPfItKRbaY6i8B1Jf+OiEdoCcDqwH7roUKIjiNa6gvGEtPHASOp0aE2xvVNFC
	 wDdugVGb1K1pA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3446B56005;
	Mon, 21 Dec 2026 07:31:39 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 08:31:14 +0100
Subject: [PATCH v4 2/9] ceph: don't read the mdsmap without mdsc->mutex on
 an MDS peer reset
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
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-2-6c17ad3aa2de@clyso.com>
References: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
In-Reply-To: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=3252;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=fFVzKDRJgalTE44X0e3jK2+GXF58RULADT0JXMT+Em0=;
 b=pO704aS3AsS3i6UoDckscQm8HznHVL6iyQyhW2zj6QXcgplJSAwmS3NDR4hFOt9kDaE/JRJHO
 7vTupYGwWCdADJesrywfwzvwdNqG7IXTlE4W4f+z4T0FJRT+dynfF0l
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

mds_peer_reset() runs from the MDS connection's worker.  It reads
mdsc->mdsmap without mdsc->mutex, and so does the send_mds_reconnect()
it calls, for the address it reopens the connection to.
ceph_mdsc_handle_mdsmap() replaces and frees the map under that mutex,
so a peer reset racing with a new mdsmap can read a freed map.

Read the MDS state under mdsc->mutex in mds_peer_reset(), and copy the
address in send_mds_reconnect() while it holds mdsc->mutex to check
the session.  A rank that is no longer in the map is skipped like an
unregistered session, instead of passing a NULL address to
ceph_con_open().

Fixes: 7e70f0ed9f3e ("ceph: attempt mds reconnect if mds closes our session")
Fixes: cbcb358b744b ("ceph: skip reconnecting if MDS is not ready")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..6124b8e543a1 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5279,6 +5279,8 @@ static int encode_snap_realms(struct ceph_mds_client *mdsc,
 static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 			      struct ceph_mds_session *session)
 {
+	struct ceph_entity_addr addr;
+	struct ceph_entity_addr *maddr;
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_msg *reply;
 	int mds = session->s_mds;
@@ -5325,6 +5327,18 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		err = -ENOENT;
 		goto fail_return;
 	}
+	/* the map may be replaced and freed once mdsc->mutex is dropped */
+	maddr = ceph_mdsmap_get_addr(mdsc->mdsmap, mds);
+	if (!maddr) {
+		mutex_unlock(&mdsc->mutex);
+		pr_info_client(cl, "mds%d skipping reconnect, not in mdsmap\n",
+			       mds);
+		mutex_unlock(&session->s_mutex);
+		ceph_msg_put(reply);
+		err = -ENOENT;
+		goto fail_return;
+	}
+	addr = *maddr;
 	mutex_unlock(&mdsc->mutex);
 
 	pr_info_client(cl, "mds%d reconnect start\n", mds);
@@ -5356,9 +5370,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		shrink_dcache_parent(mdsc->fsc->sb->s_root);
 
 	ceph_con_close(&session->s_con);
-	ceph_con_open(&session->s_con,
-		      CEPH_ENTITY_TYPE_MDS, mds,
-		      ceph_mdsmap_get_addr(mdsc->mdsmap, mds));
+	ceph_con_open(&session->s_con, CEPH_ENTITY_TYPE_MDS, mds, &addr);
 
 	/* replay unsafe requests */
 	replay_unsafe_requests(mdsc, session);
@@ -7254,13 +7266,18 @@ static void mds_peer_reset(struct ceph_connection *con)
 {
 	struct ceph_mds_session *s = con->private;
 	struct ceph_mds_client *mdsc = s->s_mdsc;
+	int mds_state;
 	int rc;
 
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
-	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
+	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+		return;
+	mutex_lock(&mdsc->mutex);
+	mds_state = ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds);
+	mutex_unlock(&mdsc->mutex);
+	if (mds_state < CEPH_MDS_STATE_RECONNECT)
 		return;
 
 	/*

-- 
2.53.0


