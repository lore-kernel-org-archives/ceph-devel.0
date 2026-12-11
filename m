Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950496;
	b=eqy8a7fcyW7h2lEkhnRe9pem7ztnU9D5vJvqCaoAtWn4DzYKigV1vWXaHwhNtM3qwjgm
	 MaFX4DEjldsC5BMxj2DxSJ4beNMKJUA7MQ23O4oT0CSsTt9r4+xtmKqfBWyE1PttT64CF
	 rUH5m41SdQWkXnkt2dVTt0CDO7JLADTRn8GOykJpCrIm/ZklsjPxQ5s//BPgBx+PKeRuQ
	 099PGe9GiE0hlhry1cU8v2OvWg523Xi+pa+Gbhjbb1aVamj9U1vbNemyIqndYVP3fozmo
	 Q0lcUT5ANdjda7y0FeEWlxtHsI/Cg2SEeWBnYHZ9Jr20uE9oHtURqtWoC9VlBdxBPlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HLlW6+Jvo0Hd6IXE/bsu44lrmDpootwWJdzizkGop0I=;
	b=dhZocoQP/XpaRemJvrvHXBz/SgNPA5c8+p430AWnP1D2RLvTYubmOH5I1dcJsiL2noIY
	 8MAMcakGgC+2gUhLcwpoQu0OhSoM3VL+UAPADcCuEijyXKplUM1m4Z+SNMd7objgIPPCZ
	 JgOu+fZuu3b/oTXRDbYy2tMZ8L6IkvdGUFa5l+cnL74FVtgVL7hm8kHnZpnZ4zeVj+sPY
	 Fd7EZ0acTEpP08a7Fb2yl0gL61QSYpzGMSCv6PpckU5A7AaToyuUfca3XoUMK0D/6phRo
	 pT3g7mIpnKqpiWMqGut0EBwHBf06W7FkKzlpdJxKrlyEr2Zr4Z2f+6Gp3ujkKCvNSfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxFxcJih;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED07D606A335;
	Fri, 11 Dec 2026 00:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxFxcJih
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950495;
	b=FYFcoRc7VbmWZOL5vnmUO4UJdspZUONOl+WilzMoTPRtlfW/fvkT/cnUvsw3xJx75x8z
	 uYv4IFBsvVr9TN0vWbbWz3fZmDnk3+PWb06UliQrVA9NsqXCcV1cDzQVLehIFGNzgnT7+
	 2SFk+bjI2Zpg8wkMU1cKfyfe50jAsl4vraK86u1bDDMOaFlBNxoIIGjW5SsGC35OYtlAA
	 8kumTXCwgtnQO26zoSZMMGVLPZdFLfjSSFd5AC3iejXOmrBbbBOuqIu4AKUsLAOECYVGH
	 0epYKyUtIqhlXOIe8hYFkeUkoIogHumKB/+JnQcqmuePube/178XHFQulPNdVOMSV/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HLlW6+Jvo0Hd6IXE/bsu44lrmDpootwWJdzizkGop0I=;
	b=1a1POfkNEH6depN4V/KPtSdz50LHA9vMwaT/4s9iQaqWB2sfTCDPKghGfwI2TzXzdPox
	 bJUk5J0l+jdFSiURB4tIJ46SmLFYq3IsHV3orGFTCAfTnWLAXHcV4Z8Uth1QCI3iwVUyT
	 jogqBMOWyHmB7eeW/KPWurp0Ze5cba8rGp1KquFmc6xKYhgX3FwQfEqlTZQvnDxUDRfbI
	 z6OKliX5wSx3/22aPSZ0m0NQ9x7vm7sGWMLqAxPuHfYgFxOleWux5RgX4aXYTP5XvzsoT
	 WnJyjs/m+UDiLvWdTTvtXM8JZPkonjQsJV9NpnS/ODm5OZcYeDwagxxuFQpkxuFHyIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89EED1F00A07;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950495;
	bh=HLlW6+Jvo0Hd6IXE/bsu44lrmDpootwWJdzizkGop0I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KxFxcJihZ326lbFSbL+2t4z1tCbN1HQnggALinmWydYTRRlU11Y7SWJT91tw+baOu
	 rXnZxpwEzcIuZAuYMaUyV7erL7R1FTOC+8Taff2MVOyBU7CWOJqpe1EC2XE0MbbCwW
	 IsAluuiw7G7R9T6RwX3zHlM5EmocK1Ockm2pIZEQxz7CBgC0JAEjn3TdMBXR5VCg/G
	 B76SNkMauIQXB7cjVSNQCXnZ/KhmCdEzwj0hJLPc/WctAVjpD1L5UTPAaNhJKFhUtS
	 Uvdgp5fWi802ZzyDUx7zcuTRIiQVQoQXoAIHTmnpS5Ue350/+cIPQsC84TvZv91W9l
	 WjX4lUJ01ch4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19416523E1;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 01:54:51 +0100
Subject: [PATCH v10 3/6] ceph: use READ_ONCE/WRITE_ONCE for oldest_tid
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
Message-Id: <20261211-ceph-mdsc-mutex-optimization-v10-3-ce044bae2619@clyso.com>
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
In-Reply-To: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796950491; l=3624;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=V00mfgc2EhJAFxLNfNup6YimzFr+uhz85PsX/PiC1pk=;
 b=KrihahXWc3ZAulBQSOI6Qkn1SHhDToS+fbvJvCAVUALWh7B2vuCDG72eRrEQGaSQeLXk38N++
 oTItaeHzCIkBOSXfRIXbtAJxtU94FM66s3GXSLKvibW/ObDMk1ZG0n3
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

oldest_client_tid only tells the MDS which completed-request records
it may drop, so a stale, older value is harmless.  send_renew_caps()
already reads it without mdsc->mutex and a later patch builds request
messages without it, so use READ_ONCE()/WRITE_ONCE() for all accesses.

0 is the exception: the MDS takes it as "trim every completed
request".  __unregister_request() stored 0 before looking for the next
tracked request, so a lockless reader could see 0 while requests were
still in flight.  Find the replacement first and store it once.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1a5906ff22b9..e027065b2404 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1320,8 +1320,8 @@ static void __register_request(struct ceph_mds_client *mdsc,
 	if (!req->r_mnt_idmap)
 		req->r_mnt_idmap = &nop_mnt_idmap;
 
-	if (mdsc->oldest_tid == 0 && req->r_op != CEPH_MDS_OP_SETFILELOCK)
-		mdsc->oldest_tid = req->r_tid;
+	if (READ_ONCE(mdsc->oldest_tid) == 0 && req->r_op != CEPH_MDS_OP_SETFILELOCK)
+		WRITE_ONCE(mdsc->oldest_tid, req->r_tid);
 
 	if (dir) {
 		struct ceph_inode_info *ci = ceph_inode(dir);
@@ -1342,18 +1342,26 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 	/* Never leave an unregistered request on an unsafe list! */
 	list_del_init(&req->r_unsafe_item);
 
-	if (req->r_tid == mdsc->oldest_tid) {
+	if (req->r_tid == READ_ONCE(mdsc->oldest_tid)) {
 		struct rb_node *p = rb_next(&req->r_node);
-		mdsc->oldest_tid = 0;
+		u64 next_tid = 0;
+
+		/*
+		 * Find the replacement first and publish it with a single
+		 * store.  The MDS takes an oldest_client_tid of 0 as "trim
+		 * every completed request", so a lockless reader must never
+		 * see a transient 0 while another tracked request remains.
+		 */
 		while (p) {
 			struct ceph_mds_request *next_req =
 				rb_entry(p, struct ceph_mds_request, r_node);
 			if (next_req->r_op != CEPH_MDS_OP_SETFILELOCK) {
-				mdsc->oldest_tid = next_req->r_tid;
+				next_tid = next_req->r_tid;
 				break;
 			}
 			p = rb_next(p);
 		}
+		WRITE_ONCE(mdsc->oldest_tid, next_tid);
 	}
 
 	erase_request(&mdsc->request_tree, req);
@@ -1778,7 +1786,7 @@ create_session_full_msg(struct ceph_mds_client *mdsc, int op, u64 seq)
 	ceph_encode_32(&p, 0);
 
 	/* version == 7, oldest_client_tid */
-	ceph_encode_64(&p, mdsc->oldest_tid);
+	ceph_encode_64(&p, READ_ONCE(mdsc->oldest_tid));
 
 	msg->front.iov_len = p - msg->front.iov_base;
 	msg->hdr.front_len = cpu_to_le32(msg->front.iov_len);
@@ -2882,7 +2890,7 @@ static struct ceph_mds_request *__get_oldest_req(struct ceph_mds_client *mdsc)
 
 static inline  u64 __get_oldest_tid(struct ceph_mds_client *mdsc)
 {
-	return mdsc->oldest_tid;
+	return READ_ONCE(mdsc->oldest_tid);
 }
 
 #if IS_ENABLED(CONFIG_FS_ENCRYPTION)
@@ -3561,9 +3569,6 @@ static void complete_request(struct ceph_mds_client *mdsc,
 	complete_all(&req->r_completion);
 }
 
-/*
- * called under mdsc->mutex
- */
 static int __prepare_send_request(struct ceph_mds_session *session,
 				  struct ceph_mds_request *req,
 				  bool drop_cap_releases)
@@ -3668,9 +3673,6 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 	return 0;
 }
 
-/*
- * called under mdsc->mutex
- */
 static int __send_request(struct ceph_mds_session *session,
 			  struct ceph_mds_request *req,
 			  bool drop_cap_releases)

-- 
2.53.0


