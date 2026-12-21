Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851149;
	b=IlM9QS7QorJAMDxdZyfvnGBjsxMbiL4BgDkazYzh9+mei/MA6f/+mbBJTQ7I5XkfRUuI
	 ig/Fsg2DN30lLyIIUx+OSO2PfMLtRG9f9mTF3Fq3nJ4tLIFdrcs71aICy3qx5Y67urRlb
	 pWPbVh9YE2nXroUBhPB8vcdNUpKNsKa6yNGBq0dRn3iXf1uQchLg6orj8AIqgIgA2Kskg
	 mTXwCeBKlTHomx3RRKUkOD7hFSu10oeEKJgninVxu5goYNqZvCcICgf4AarpkUkU80yoC
	 DifoiVgEFr+zyBkd3WX4ZY39kN1WN+PnqlGcR7YeABEqCPIPU7y2X8uIExJj576u1Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XVVjtFO2A8lihnbiClOQ9mJ3uwx+iJUu5jb0al5LjSo=;
	b=QmdXnkTQHLpM9De2ATsVgZd36kJpO+oC8jHOXYjP2HCcVGOxP+08eqFSI636G2ocSkYE
	 xxYMXrWS7FIdkfrh5pAER+onuzF5bBaBfu040CIux5PqO40zcDioKzjX8zm1O90FWc4sV
	 nIFyMh46cNEfghApHG/vjYPjQGKf+LkJPadnzdbYj2XspL8rJ1PksMzZzt/P3lpU31uDe
	 Cqh77Cu7cpHsli/QlRXMbnnijnruclQt0kHue3ROYj4SUj4W3EfW3q3k6PGhBxCKUQ5q9
	 yOJgZ1pyXnaivG9fRkJf/GsrZraJksv/SNZ9YIn0aTafpVMs3TOnx4PFgC0mDWi8lAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfwuMzqT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7F1606A6AC;
	Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfwuMzqT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851149;
	b=hXdj9/j2vNvVaYut+bNvLPd/x53at7iKCleu34PLM0F0g5AOn+DzQRahJFQkvEnVG3WL
	 r5pitKEM/dgcj13lTGVVA/4fOkUEeRmC0AEldaaisL4B2qIG6zSSuFAoX4H2MAqIn1YQo
	 6IA5zfj6SkAO86/0luseZDo0tuxn9iJJ91tP/OXbVE3Y1YJErRFmYdiDci4TQ7bunWH3O
	 GFq/Xqpez90SAh10r+K2XIkBeRoBd+YypO/a0Q4PO5glJWCx6CW1ZTV+oeCLDmMmTOUWK
	 4XzHrCN+T2bErV0tSnLZC5u25PcXk92gdCALLbUrNsmQWg9fbFztcH6Mtcmo+SuIIEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XVVjtFO2A8lihnbiClOQ9mJ3uwx+iJUu5jb0al5LjSo=;
	b=MqTOqky8Ft/0g4cXltDoj5O5hJcHekL/l8wa6AjYZIhAXAh8kI5/oXQVnzSXBaOdHLDJ
	 XJgOrIJcclQlEmqoOg8ZGF0bOopAfkdHXoLxmB3Md3zoROuq4bQVpifPne1GLVWOHs6+b
	 JV/Uo+QYUS3+1GjxkHP0j+XDpUPNM9mX/TP07ltu3+HLtNe8UGb6PcWtB9hWvMp2Q8QJf
	 SdP5buCfXH9OfFh/zPkqqBdf4Mn/vS1gh0jD0Tq6XBzslRtkTAlAJTPH5mhDCoW3BE66n
	 SmSZ4SqLfQdeJcFuv7G092A02yXaoyH70LJKwQ9cdlaTrhQvboDF3OpMRWCog6iXZ4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AA9C1F008B5;
	Mon, 21 Dec 2026 11:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851149;
	bh=XVVjtFO2A8lihnbiClOQ9mJ3uwx+iJUu5jb0al5LjSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GfwuMzqTAxti3R6Mt6VzWGnTLLmA2GA3oX+7Of0kSHHGGAphqRgmp3SMjeXVrGoLC
	 8wT0NdvDid6mlcJeV3WGyvXK4oBRah/JZT7oNXXVeE/CWW8/LxYQ8FHk+pJBcLdumE
	 /vAz8+m7uOA5CvAESFJOV1vYS4+ROvreq1qGa4kSrAR20KqxyCiYjsKQiAz5T9RzLl
	 2n/Xr8YbsOQYNcPBgJwnz0/Rdb6Q+Lxx5I5BGSGs2weG2dyInVJcg6r8QMBfZqJqWf
	 gfIPWdTrMRkcV/BhkyKGM7RL1bqjKdpSn+s7Smsvd0/pG9SmKW+8XEwi4q8T1Kmqbu
	 4FOa7fXLXvqMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A03F1561EE;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 12:05:42 +0100
Subject: [PATCH v2 6/6] ceph: take the MDS's message count on the first
 open of a session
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
Message-Id: <20261221-ceph-session-reset-fixes-v2-6-1e25b17ed818@clyso.com>
References: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
In-Reply-To: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=2656;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Kw6MVAHc3qEsgPTu6VMLRlEBEssCWsb2snAEvkNVAS4=;
 b=wicIkbpmPrsPILeX0lNuuFQ6vInHhuSD2SvRmYNf3AVjQ1y9FNn/331XC58YaOy47GiT7y99M
 Wnev5FrMcQmDe8nqEIWcU2fWRQqlyx9dfg46kG9WpE5uIdexgvp6oH0
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When an MDS still has the session of a client that opens a new one,
e.g. after a session reset whose close it did not process, it answers
the open with an OPEN that carries the number of cap, snap, lease and
quota messages it has sent on the session, over both connections.  We
take that number as our count only if we have counted no message yet.
But the MDS may send such messages on the new connection before the
OPEN, e.g. a revoke of a cap it holds for us, and we count them.  Our
count then stays below the MDS's: the MDS drops our next close of the
session ("old push seq ... dropping"), so the unmount waits for
mount_timeout, and the next session reset leaves the session open on
the MDS.

The OPEN comes after the messages that it counts on this connection,
so take its count on our first open of the session.

Fixes: 300e42a2e79e ("ceph: add session already open notify support")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index f876ca954091..9bfae1558254 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4739,7 +4739,7 @@ static void handle_session(struct ceph_mds_session *session,
 	struct ceph_mds_client *mdsc = session->s_mdsc;
 	struct ceph_client *cl = mdsc->fsc->client;
 	int mds = session->s_mds;
-	bool closed_by_mds;
+	bool closed_by_mds, first_open;
 	int msg_version = le16_to_cpu(msg->hdr.version);
 	void *p = msg->front.iov_base;
 	void *end = p + msg->front.iov_len;
@@ -4961,6 +4961,7 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_subvolume_metrics_enable(&mdsc->subvol_metrics, true);
 		else
 			ceph_subvolume_metrics_enable(&mdsc->subvol_metrics, false);
+		first_open = session->s_state == CEPH_MDS_SESSION_OPENING;
 		if (session->s_state == CEPH_MDS_SESSION_OPEN) {
 			pr_notice_client(cl, "mds%d is already opened\n",
 					 session->s_mds);
@@ -4975,9 +4976,13 @@ static void handle_session(struct ceph_mds_session *session,
 		/*
 		 * The connection maybe broken and the session in client
 		 * side has been reinitialized, need to update the seq
-		 * anyway.
+		 * anyway.  The MDS counts what it sent on the session it
+		 * kept, and sends its count after what it sent on this
+		 * connection before the open, which we have counted too:
+		 * take its count on our first open, not only when we
+		 * counted none.
 		 */
-		if (!session->s_seq && seq)
+		if (seq && (first_open || !session->s_seq))
 			session->s_seq = seq;
 
 		wake = 1;

-- 
2.53.0


