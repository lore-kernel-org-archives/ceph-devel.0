Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972611;
	b=40lNlPo9oH1ohpG8Jmwu7Ri7XWJbR/0rJffTE/8WumHueP39ZqijDoYLwJ0DNvs9PSRW
	 /FC1RnK+2dlu7nDByZ0Q/e8kB1U3X62ZBbTFBJiiO/eySkzzNGw8pj2GQGkJYNIQSp/Xy
	 jMllvcvk5Bu0norBKcAwvyNRE3a0xTVp15+cXKfzHjboDDYG5Y7wdiFXTluPdPbjcg6sK
	 VT9gpiBFl3DFhh9JoImeUjVGN7N1WcBcp0V0FozbJEEpyiwPpcv0PXMCeei5sE+W8Zjei
	 3Gd0zwlse08/R9v3AglKbKIGXW2wcC7CZGO7O+5/cFCOHmTfonaGZqdlykcVmoscQhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIygrazM8A7VRVeBNr7j5shvL7jYg+28k9hfJUjjfhw=;
	b=CptMPzU012zfOG1aDccdaSw2sn2ZTENxmwpwfRGGrkuZNwqCgMuTCrP4+8FFzLWHaDeG
	 C1O6a5xOxF5q4GI7JKED3Es0zy+Umt4J4RYfwPFZP8/WAhwQUwY3J22c5JK5FV9boY7H4
	 aBGI5TrA6ylZ9PUW9LWDmxHCdYibPBsmTWkoU6d933APgzixUHOPsJqTZZOUEyHscFs3X
	 /7AW7auprF+SY6rFZ2lH/cAhdrRqNCa5HUTP5FlJYf+k//pj1cgzQqNm77+KA+/6hYFQL
	 TxlKxW1aqzp/yMDfQwsc11JFHvA6rRF94WWirKQT9uquikb4xOWMLQ81y7DWVsXL1nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYt1If+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529B2606A33F;
	Fri, 11 Dec 2026 07:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYt1If+5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972610;
	b=jJ4iGISZsfffY9zBPoGRAS0jJP2GM4a56VMb8wResYsV63kyCNjS8zvosrukQ+gj2zox
	 T7seUXHe5Wjcesim6t/aCyr3C6XWszh5WBQZFvAbYh2CJQ/fymiV+N9sLvIFzDleHbRF9
	 onEmHjbKk+PdrTyN91juWyJSi94qWFsUP6P6UZHd6svRakVG2+3PoXZIaldBciTBq8c7F
	 iv9LC1Kjeyi/+DZEwzqkYYgFcMO4vxuphYVQ9oUcatCsUSJT6dQW3i6IEskYbTuDtWMiZ
	 NE1RpiXR4pYxAjBufv0D3bb7OTa1umvu9gxEfJzxGSq04myyELjiXJna3vglUFa3YcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972610;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIygrazM8A7VRVeBNr7j5shvL7jYg+28k9hfJUjjfhw=;
	b=zQ/+hnr3+mu/hrIMONgzJHT0bmIcc+96GVvesWTSCbukSUr6U74KYAB/o0uuY4pgaU4I
	 rsXKHkVNtJzi4uZwuwv7K+yQk7DU5VNg0TIJoseeHkmL5BSPw2tbyHzzGJRVsFBjoyyAd
	 MxhWBW6jsXJo11iA8A0LYrqoUBepcs6Z4S2rI1LBxI+2yIw1Nlqejx0yeXvadhHFIl8r2
	 YQD1bBYzjry6HOecKt4Wp9zPMM9FxjzZ7bkzIO9oyRe7rjF40Rj2OqMOAkkUbA2C3Vlnp
	 ndSlUsl0uBlMxX88Hfe3liIFtuaaDv1ODtMKeft6xjQ7nKB950YuK/oYJ8eBMHiyJZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9CC01F00A04;
	Fri, 11 Dec 2026 07:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972610;
	bh=dIygrazM8A7VRVeBNr7j5shvL7jYg+28k9hfJUjjfhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KYt1If+5qJc02gnDos6uK5hffytKd0x6DN8ga+BtbsXtiJHFu4iVlfri1QvfN+USi
	 XQAcfSTWxoylGjTDyl9ZUvweaNPCmdHu2NSy2NpQDWwmKiLiSgOQYS0cA+jExMoCkd
	 fx6wvbGxTZ+Q9Gwo3tt01436Pd2LQoDx2KLHIltq/Q++3tR8kjOn57XdddWVS4cAFJ
	 ZOSvNkZrQjNleL6NHOrNZemJU4mHB5S8rUXKcHJbawjENvdq72pKhgfqfEahv5PIGu
	 yEksLm/GMV/N/VN3b4o2pb3oCz+gXW0OX/TsI3AfY6WOL/kOwpLn8/exkgiMIakOZk
	 0xIQ5EQ5ia7bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C75B525CF;
	Fri, 11 Dec 2026 07:03:29 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 08:03:15 +0100
Subject: [PATCH v2 2/4] ceph: don't read the mdsmap without mdsc->mutex on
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
Message-Id: <20261211-ceph-mdsmap-dispatch-stall-v2-2-34a0793914af@clyso.com>
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
In-Reply-To: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972606; l=3252;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=gTSms1rg9kK2iiTvxlYbGCKld5yECc5uDaamd7MLWpI=;
 b=eCQsHOAV61GmfKCBGAjExKsMW4raOlj/y2iInXcdcDZKXo+2ScCU2+PioMen9qvz90Y4quCD2
 ZTs6aU9aIw4DWdLV7jmrsziIL1aBtNC8mQYlCUQrRl1NaXxguYMuqzd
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


