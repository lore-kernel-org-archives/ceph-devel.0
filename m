Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410238;
	b=DnLYFpDVBfvdEr7aZ6boiEVgqnZKiUe2k5d8ERT7dOf52NU3PfIaL2VNihksNqwh76pN
	 d0GgzZfuvzD2bg/KOEW7qvcsFqufR+EB8dFqxia0R26kWKb9aE7Fdln3kbWa7uE2oOVuM
	 XYzFAh904bRG9+hMgbIeUXYEJgSktPJPL8pQpFQRPD+ZEgitI1uM0BKk374zVu1WeQJys
	 WX/loMJEMWyBU9oIeIuuMeAp66b2AtjeaEZ9WSo55OBaM9cL5pV/QnqNFlE2EoqhjLxkw
	 +ONTFtRqbnY1QkvMBF0Af07Nqx5HQPOAfO5OzBmm3i+51uzDQKwcJRjeBu1ZBoc8AFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410238;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIygrazM8A7VRVeBNr7j5shvL7jYg+28k9hfJUjjfhw=;
	b=yMGYvwl5ivotPA2KFezm3aQpkZipkPOgIg62CnCbzxFPZdFUJ2i6POI9Vg2Fq6yRkTgp
	 JUh0zTJOHVzNRIoGzlyqkVMjkFSv96Qlyu3S+t6lZacxQfzS5E3eLek4ZFuflZIrzuSwZ
	 L8nhhECwBZQi+CBdPRozZwapadmRwu3L0gRePZgRzJypZOH6pl3SQ6AlgzmoOdASaX8Kh
	 a1Xcn9ecKpOXM1L4IVFcL91msP2xRaxboPGQBJkTGsQrTrSFdz7zWMO8QO+nLVlSs6ewY
	 oHJFqEF3gA53rzLdTHDJLJ0Oyfv/6FFCmlIFO1LCblkBLmZxknStYHydmgk09vGEB/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZU4zjv1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04E1606A32F;
	Wed, 16 Dec 2026 08:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZU4zjv1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797410238;
	b=e7zh4ftUOtF9XN3eP8ZyKS+T1lB+6ln8FEA2gufgZPWkieDu/a5D/QLGPXUJBAuh+cfo
	 unznIMBCdVJU67KJuUTUOLuGwxMwlYFmgQu6DCp5szls/H2EgW9GuLLQaFoaaHBv4jkcE
	 fE4JXEyB3wk7dC5wbanTpAyDo3xGfHRCN/76mcncvX9r/31D2xfvSWu/lSzUdaj7CuZS8
	 3jDoftki3XdFbYgEN+rqdO6EcmlowxDt1bAe7yF8dmcEFaosvWnCRs7O33YX8EV6rik6v
	 dJSgxCOmMfMu8CxKSM+4nTgNFwG01ki/nRoiOJlE+NQC8Hmxz8yhBCIKU652ahPX3Qg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410238;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIygrazM8A7VRVeBNr7j5shvL7jYg+28k9hfJUjjfhw=;
	b=0HyaW0P8IPZsSuKTESuQE3oxDR+lVl0VxqUpMOkS/uY+DhRHuXBiVTJyDFNPMUuSi6vu
	 k15ddZO+s2BIsFDeZKnvL2vrHAa4V1EjP8362rziow3ssS5cEm8bfATY59hdmNsDXiBrj
	 4ti+nNloiUnycWIHa+ZGsYz9F/wXGXomIM5+kpkwSaPwO7KO+VLk1eL2gchZzMbm5273X
	 IC+J1nTVqxTv9xSauPSAvQOLTIvaUs/r+7wHAf5hvWvnGatS91zKEiV8T6jCIPILviA6D
	 F/XBncfmc6H/xaVly71g0S/yRoOI63urmTvoGUWuRyOnpp1VGs9luGXEwyf2FplTueg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 088501F01565;
	Wed, 16 Dec 2026 08:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410238;
	bh=dIygrazM8A7VRVeBNr7j5shvL7jYg+28k9hfJUjjfhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bZU4zjv1IvLD/5Lo2ujSdjIawmvWKmv73ToTFeTvIlJ1TSlgP7Kj6bsk0jENNVjbA
	 L9bQRHrkyG99c7Accd3ROZX0pPXn6c3HXhePvnyqXztI2x1yoSNyZpuG2i+OZT8psC
	 kBmnT6TwX/yzOfCm3u3LCr5QW/u7MQ465TvcsTdiQNWxbkm2/HFlaJNiPwgdYS0s3B
	 AqIMPnPEFIAKDAxW0nyc/yRPzRZU7Hej5LsR86pT2bzZRJz2bzhWJHWs1cya+S1yqO
	 +7yuIH0HQwZSSPSJ6JZ641bYNZjjv5zVpXeACKWGRjq7PWejt1KPIPqtrHbdMNQgy5
	 IGFJ6AJAHdC4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8698E54592;
	Wed, 16 Dec 2026 08:37:17 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 16 Dec 2026 09:36:52 +0100
Subject: [PATCH v3 2/4] ceph: don't read the mdsmap without mdsc->mutex on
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
Message-Id: <20261216-ceph-mdsmap-dispatch-stall-v3-2-d0769f2d0cb1@clyso.com>
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
In-Reply-To: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410233; l=3252;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=gTSms1rg9kK2iiTvxlYbGCKld5yECc5uDaamd7MLWpI=;
 b=tvVE8Mni50vz6VVi73HiO+4mwn3vBlf9ixizVkleuiqvhvrJUHLEMwqiUSYpGWndiCJfOgxCS
 2Oo6Xjh8EFFDZ/wE3JSuV3KxoQbrHRyt9S4uPqEEe5OX/0otcII3Cds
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
index 1f63ef0736de..f1c025b8b814 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5264,6 +5264,8 @@ static int encode_snap_realms(struct ceph_mds_client *mdsc,
 static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 			      struct ceph_mds_session *session)
 {
+	struct ceph_entity_addr addr;
+	struct ceph_entity_addr *maddr;
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_msg *reply;
 	int mds = session->s_mds;
@@ -5310,6 +5312,18 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5341,9 +5355,7 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		shrink_dcache_parent(mdsc->fsc->sb->s_root);
 
 	ceph_con_close(&session->s_con);
-	ceph_con_open(&session->s_con,
-		      CEPH_ENTITY_TYPE_MDS, mds,
-		      ceph_mdsmap_get_addr(mdsc->mdsmap, mds));
+	ceph_con_open(&session->s_con, CEPH_ENTITY_TYPE_MDS, mds, &addr);
 
 	/* replay unsafe requests */
 	replay_unsafe_requests(mdsc, session);
@@ -7239,13 +7251,18 @@ static void mds_peer_reset(struct ceph_connection *con)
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


