Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199893;
	b=P8qNqCrrFSWVUrQjsiJ+MF6EemxrAKrUixkV2/0AMKKX4uGBXtfBKfhE++2hpf837byP
	 GLWfYQZ39f9SDG4KSB0sq0/QFvtSLYPs3L5XWeJvEwILMmTgQ6RtDD9H+1QxZkyNQv5Rb
	 DX9lJTeePPXO3L6LGgvV+wTj6OTUq2MDHTgO1a7cmrYE0Yowy2WOORD1t1tAunCoHe5Sa
	 KKtQI1TX23uVKS+t/f1ymgcH9neNAsQDvxAZyf9sH4LM9eUTK4ohXpiwBa3HPKnFPsinB
	 XhY06cF8xAPa2iyFkGUQ1mRpNor0Y0Xsld2oc0Z96WJanaa/OgtMUaRAVfYXudcAd1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OMjbBedYPQV4n9MJywDk9tmWz8EnB8AD5TvSB2hvGzU=;
	b=Xexhtbb1o5wIHBRA8jUMxp/wg5WwTelkTZ+ClRTq9Q6IyLGK3hVd2PFUFfTmngbU5SOY
	 fMVdGxbZcBuArKmSUjThQHjPECI37RjI85p0ovv9gbYkVtmQfquy7tfJz+snXZUWAE6la
	 X+CMmfHDztr+b1olQh4TeGcjMUwSLncZmxedP6yBXkpkrDPch2Yy8TD9R0RokIDlvdsTn
	 ccrUHC/uoYzVeC7Zbayq/8P6HqjLGIYtKqqwbwpPB5u11a7AIJ7bMyqyrN1WIdfy3hji/
	 lB+JlV1Vbzu745XjPtVwpJo8KF87s5KAyMxhWT1Hthvj2pmnfhBc6mHUEqXp97ZcJPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObmEO4ct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FAB606A31A;
	Wed,  2 Dec 2026 08:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObmEO4ct
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796199892;
	b=eDwkoUruxMPsh6qi0KgE994EQQQkTuzd1crMPzIEHkXomG/10sAeVMtzRi+fG3IIXnYx
	 wIZ+BCU1mHpGqjxF/9u1GjUL6ANHNnpPfTR3ZxdemnEEuXvn2r+h795nXfwET0IHnvsN0
	 KRELpxztWX1hHufjULaQ8x1e/oH6SXE0b91Ru3jpHrRWPqnMsKdlm6xCBs5RJduJhOXWD
	 /cDdibdzgO5NCOLkYS7IUz6b16/HBKUmXW3A9oUWAC4BN1vRpaKpXCguLF89CSwyxNTN0
	 yjCgI6fX61U12gkE6bhCX+AqK7XHBiN8sGFoU2NlPqaAT8JpFVJVWmUeTzXRgA1jt/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796199892;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OMjbBedYPQV4n9MJywDk9tmWz8EnB8AD5TvSB2hvGzU=;
	b=qOwvm8vcryD1b+zuKtrgjdO5Hl4NdD9n1E/dLSkeH7C6MBLPCBQb9vh4lQZ2aZs8Mm33
	 IC5SfEB2AK5Srq6+CtdnsCFiZaHpyOL1ggLmHMeg7Bwf2b5oVX3PSi4ZY0lvetwWgwdFR
	 Bxl52mLv11oo3ip2CwWc8JkVjmin2eu4Zapl72UTJCV2J1HJ/jm5mIqjZdENidhE5PsxY
	 Yg4iWbEsZRXoH/yn3lj1K64dQmiLdMG5mDRvpUXWh12wyxLy1wlQjhaupU59DGziOEuwA
	 C6u+drq8sClmSKSOzYJHOMstrxBNIATVZEdJTBIdUnclBNT9I1Pg5HBZ6vb6zsPkD+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF0A21F00897;
	Wed,  2 Dec 2026 08:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199892;
	bh=OMjbBedYPQV4n9MJywDk9tmWz8EnB8AD5TvSB2hvGzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ObmEO4ctgUUEmuuA3E/iIiz6fwAXbkF1j8sIKpV9CfuLtL8GEgM4EV0eKyesYWO9c
	 pidEan/J2yBe0oLTHeE1rewd6hgqbRaYvlqM8JAkCqfUytFwwbKCsgKx13fLZI8pEo
	 l8yslXef3x/aAOhZyDjW29G+T6mQL7e6QFBuLvQhN74/T1dqYYFz7c+yUKG/Ddg9ea
	 kH+BUCJQC15YuZGWQV+WRsgdQpQMienP9wlSrEAHYIdMJWO9+8Bg5g3K+Qh3d49Irw
	 j9R0JdBZQzgPXMoZV9OYkrQ47nwuqjEGlzvB6M47yp8X8iqK84eRwq9I1K5kjEtxRO
	 llcH7BtNxjBuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47E904F2F7;
	Wed,  2 Dec 2026 08:24:49 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 02 Dec 2026 09:24:42 +0100
Subject: [PATCH v9 1/5] ceph: use READ_ONCE/WRITE_ONCE for oldest_tid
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
Message-Id: <20261202-ceph-mdsc-mutex-optimization-v9-1-f7719b7c4f57@clyso.com>
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
In-Reply-To: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796199886; l=4114;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=697QHd3Lm7z1AIs2sZbzKDPhCiVzA0XJ4kvPZVZnpUA=;
 b=b9vKdRnhm3u7j2U2cwK5YWeq5K3iG9y6iUK6NNuGiC4OsAnDowp4AyEOEmcIDaZ8k7qLwwf9O
 4Q7tnMfxmCjBR5MQJCPDrn3pJhYIb8eNNeXvGENrA0xN49cZg6qHDhv
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The oldest_client_tid sent in the MDS request header only tells the
MDS which completed-request records it may drop.  A stale, older
value is harmless: the MDS just keeps a few records longer than
needed.  The field only moves forward while requests are tracked and
does not need lock serialization to stay correct.

Switch all accesses to READ_ONCE() and WRITE_ONCE() to prevent
the compiler from tearing or inventing loads, documenting that
these lockless accesses are intentional.  This removes the last
reason the MDS request-send path had to be serialized under
mdsc->mutex.

A value of 0 is the one exception: the MDS takes it as "trim every
completed request", which drops the records it needs to recognize a
retried request.  __unregister_request() used to store 0 and then
look for the next tracked request, so a lockless reader could pick
up that 0 while other requests were still in flight.  Find the
replacement first and publish it with a single store, so 0 is only
ever published when no tracked request remains.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3d3bd5e06a92..a6820b7567fe 100644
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
@@ -3678,9 +3683,6 @@ static int __prepare_send_request(struct ceph_mds_session *session,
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


