Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851148;
	b=ymg/T2xsyRygLOvwFRz8xX26qSJS725W+7ypPDfE1Nv1so+BxZJWfynrRz4tSDMoDAQ2
	 46g5/kjH9XQ8jj7qVGHzBL8AVNx2YaZZFumH65xkmqd0iKwdYi7aaY3yoUd8BjjxzgZbw
	 l+3LhCB69lfjDvWPKhM2bC/WZnW7S/QgylvUGPY9ODk6jrEmtkAug0nFDv2oY/nXEc6NW
	 IkBE7goL3DNBRuPVot1MURYTeBlvr3mqXyZ7BsrLqpIy2VFQtNBBQeSiCeNVQSWPHQWA1
	 Oz/FO67xNMR3bNOuVUqZa93hhBrWNlGiykp4C4z7VnnCCRXpcPlfX9KCUi4u+7E6kGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851148;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l5wd8yX/lwVfd/TifrHIblq9I9JFFv7UODZS0z0iiq8=;
	b=x9TnzYqlC6vhopLe05hmojw0+UYiDWjO90KGT2lkP2ByxVM1QrjqG19CMyCiK1cTBNFI
	 iAPZVM/SyGVRjWyWNuDCcwFoHgrHE5j7ktZAt8GcfcBoLlNhwwAAMXX5PQeZDj8FjLgWd
	 9eAI+JFINRZqKGZF68KTJj9VWy3bCb2CR3HtndksoOcMZz+McP2nGcjuuQa9eQiMp3Jjb
	 epRVWIXW4sVlqcwqchMLp7XeYvrG7U/35T/ZFVLN/NxceF/QSKJy+s68XYXhdPI3/fU6g
	 gD3WqCz+Gog6m4v/wGcXc2dgBbTUk0V73Ab2JzwU9chFdzhBtPAuS4ZmzBbkVb+DFTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsdG9con;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C1606A33B;
	Mon, 21 Dec 2026 11:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsdG9con
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797851148;
	b=sUD5IOL4jOqXKeDjXYJxyynj7L9/SH+jgXzAUlH7ucZE/hEgeDU3OndrYL/o+V65VQu6
	 AQfR04s6R2bItr8w2pnCTF6MNaUXTRGrY1pThxW6UsHRUUcnGTNv+N+dF2nMO7EKbRbqb
	 Zpi6gSudX6GDmWlBWpgTrG98NtqkQEhKbkQgbdJbxpiZ5QDjKDCXkmdaNNszex3UNzQ2u
	 aIs8kUok+qAWo71kkb9zfjttsBt3/zsdAFe8tLbAJHWw2PzkK1mmY4tilw6rvnKgrSXqJ
	 KCzNfRO/5LSgKdvHX3l4pAFQSwR2OAiu9jXrp38E7semPplcdMPws9w2WPJ5K+lbOHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l5wd8yX/lwVfd/TifrHIblq9I9JFFv7UODZS0z0iiq8=;
	b=YTxB++2u98EHWKRwqJ2RrtbwT1xd3hoQDQqASfme6Fw0V+ARxPB71+J5RJ8CbPdLBh/A
	 sqLw8UkCZMLQEICIkoJ5f1+6WC9cezfYh0cjqfoTiqxkG2T6echq2Gnc/ci3LRh+1R0ab
	 mUnFfEfKsnKz/Be2cWtuljolQe5SYC1bY9H1usu8BjOCyZH5Hk1wF53OmaHIkOceM70t6
	 MrxHM3uD86mE+l0GbzmAQRpu45Mlh3DCC6rk9Zn/958dHgXbxzsd4PnPG4u4J9DqAT91k
	 v1pHIOEjcByrpi3YLKlJIc95NhuWiymzt2EmBrReZX2++n1XwhHAjn8MrBYCiOf3Qtw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33DC61F000D9;
	Mon, 21 Dec 2026 11:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851148;
	bh=l5wd8yX/lwVfd/TifrHIblq9I9JFFv7UODZS0z0iiq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NsdG9conBGR8AbdOB23UZPTSz+LCOlPOuQdoxcEJsZS4WDFSYKQzDFArMbJBWBPK2
	 ahXuxwbPa3OF23obiLYkEzzeAWIMRYwSp/NGXkdUzVMrEWo2Zbe64aP6C6OpKPBOfa
	 h2Zj02JDW8E6BT4Dg1k6uMZg3YXH11FfuzNqZItP2POFSXD+7RlyNAtfIKECkG5wuC
	 LHKoV5WIEUj9XCU8X5BvtIOd7WUBpMXMuRl51/Rj8XKnukJ5P7ngHaMqoriGfdPGWV
	 FwEYrurbUq9H8j3y5i+N9T/PWcrQUWJkVwPlwd5QSWCVjgwZjmliULzpfPxTzf+6c/
	 IToa+kFtW48yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B61FA561DE;
	Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 12:05:38 +0100
Subject: [PATCH v2 2/6] ceph: send a resent request as a retry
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
Message-Id: <20261221-ceph-session-reset-fixes-v2-2-1e25b17ed818@clyso.com>
References: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
In-Reply-To: <20261221-ceph-session-reset-fixes-v2-0-1e25b17ed818@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797851142; l=5283;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=gwFfHQh1AOGL62gQeuHXza4S+mJaFM6L3UynpsFWqQU=;
 b=wqXwPtfGNfBWGL9eFuN96i/us0hhJ8vgPsMwuVenFegqdiK40O4j258rjvt6ShYSG3AnMM+lj
 +eNOq21XxUVDvoOcAHOFhmQSwA7OFQ+1H2dzXACb2IT1gucfprfmAWU
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__prepare_send_request() encodes num_retry from r_attempts.  But
r_attempts is reset to 0 when a request is forwarded, and by
cleanup_session_requests() when its session is closed or reset, so
that kick_requests() picks the request up.  The next attempt then
goes out with num_retry 0, although an earlier attempt may have
reached the MDS and been done there.

The MDS only looks a request up in the session's completed requests
when it is a replay or num_retry is non-zero (Server.cc,
handle_client_request()).  When the MDS has kept the client's
session, e.g. it denied a reconnect, or the client reset the session
on its own, or a reply only came after the request was kicked, the
resend is run a second time: mkdir or link returns -EEXIST, unlink or
rename -ENOENT, a rename or a truncation is done twice.

Count the attempts sent in r_num_sent, which is never reset, and
encode num_retry from it.  An attempt that was never sent before
still has num_retry 0; for an MDS that has not done the request,
num_retry only adds the completed-requests lookup.  The overflow check
for old MDSs, whose num_retry is 8 bits, moves to the same counter.

The MDS asserts when it finds such a resend of a CREATE among the
completed requests and the first attempt opened a file that existed
already (Server.cc, dispatch_client_request()): it expects the request
to have created an inode.  That is fixed by "mds: don't assert on a
retried create that opened an existing file"; ceph-fuse, which keeps
num_retry across session resets, can hit it as well.  Before this
patch the kernel hit it only when it resent such a request to the
MDS that took over after a failover.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 30 +++++++++++++++++++-----------
 fs/ceph/mds_client.h |  1 +
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dc0f01301bce..b80e5dbc4e5c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3582,20 +3582,28 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 	 * Avoid infinite retrying after overflow. The client will
 	 * increase the retry count and if the MDS is old version,
 	 * so we limit to retry at most 256 times.
+	 *
+	 * r_attempts is reset when the request is kicked to another
+	 * session or forwarded, but an attempt sent before may have been
+	 * done by the MDS: num_retry must then be non-zero, or the MDS
+	 * does not look the request up in its completed requests and runs
+	 * it again.  So count num_retry from r_num_sent, which is never
+	 * reset.
 	 */
-	if (req->r_attempts) {
-	       old_max_retry = sizeof_field(struct ceph_mds_request_head,
-					    num_retry);
-	       old_max_retry = 1 << (old_max_retry * BITS_PER_BYTE);
-	       if ((old_version && req->r_attempts >= old_max_retry) ||
-		   ((uint32_t)req->r_attempts >= U32_MAX)) {
+	if (req->r_num_sent) {
+		old_max_retry = sizeof_field(struct ceph_mds_request_head,
+					     num_retry);
+		old_max_retry = 1 << (old_max_retry * BITS_PER_BYTE);
+		if ((old_version && req->r_num_sent >= old_max_retry) ||
+		    req->r_num_sent >= U32_MAX) {
 			pr_warn_ratelimited_client(cl, "request tid %llu seq overflow\n",
 						   req->r_tid);
 			return -EMULTIHOP;
-	       }
+		}
 	}
 
 	req->r_attempts++;
+	req->r_num_sent++;
 	if (req->r_inode) {
 		struct ceph_cap *cap =
 			ceph_get_cap_for_mds(ceph_inode(req->r_inode), mds);
@@ -3628,10 +3636,10 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 		if (req->r_target_inode)
 			lhead->ino = cpu_to_le64(ceph_ino(req->r_target_inode));
 
-		lhead->num_retry = req->r_attempts - 1;
+		lhead->num_retry = req->r_num_sent - 1;
 		if (!old_version) {
 			nhead = (struct ceph_mds_request_head*)msg->front.iov_base;
-			nhead->ext_num_retry = cpu_to_le32(req->r_attempts - 1);
+			nhead->ext_num_retry = cpu_to_le32(req->r_num_sent - 1);
 		}
 
 		/* remove cap/dentry releases from message */
@@ -3667,11 +3675,11 @@ static int __prepare_send_request(struct ceph_mds_session *session,
 		flags |= CEPH_MDS_FLAG_WANT_DENTRY;
 	lhead->flags = cpu_to_le32(flags);
 	lhead->num_fwd = req->r_num_fwd;
-	lhead->num_retry = req->r_attempts - 1;
+	lhead->num_retry = req->r_num_sent - 1;
 	if (!old_version) {
 		nhead = (struct ceph_mds_request_head*)msg->front.iov_base;
 		nhead->ext_num_fwd = cpu_to_le32(req->r_num_fwd);
-		nhead->ext_num_retry = cpu_to_le32(req->r_attempts - 1);
+		nhead->ext_num_retry = cpu_to_le32(req->r_num_sent - 1);
 	}
 
 	doutc(cl, " r_parent = %p\n", req->r_parent);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..cea88abd7517 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -420,6 +420,7 @@ struct ceph_mds_request {
 	struct ceph_mds_session *r_session;
 
 	int               r_attempts;   /* resend attempts */
+	u32               r_num_sent;   /* attempts sent, never reset */
 	int               r_num_fwd;    /* number of forward attempts */
 	int               r_resend_mds; /* mds to resend to next, if any*/
 	u32               r_sent_on_mseq; /* cap mseq request was sent at*/

-- 
2.53.0


