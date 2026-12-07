Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684585;
	b=2XEgfAOnIySdev5x3G4ZUEyfZnDKl/nkkCCur2PM4EZNdUbbhyX0sMGjAkAJXPyyiCX+
	 YVA15DkqVTmJ0hqnuVgpsx2/K5+mo/H4Mrc6NQ6YOE5x7XrOWtI4wciqVtqieCa9zFZ16
	 vDTWz2usTVjosaJ4/wUJIuQvMFvvVeLXFdiqswFcgWZ25DbaE0ONq0RJj55Km+0yz3DkF
	 Rxb4sGKrLcxxCokY+kYT5z77heTuIlAwF/7bs9EO8hSjQOYQFhCaNk+xrTVHdgDhfU9lJ
	 JI0yNMWk1PsVWygJ3GbjIAmN/zooiWshbSDzhJ1t+KD8CgS3QRg9LE3Ljtzo3ocC/2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684585;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bFs0q34RA57W+22H8cR2EbGrzo466Avo/ca30Pp+d+Q=;
	b=dtrJgqDMHjkoV0gGg9OYLxfskIQJ3/T+lpsuB8aiMCEdlCJOgfZrx58SlrjqK2NLHLmJ
	 QD8hTYg36CXe4uDnV88s/7pQVROXl5juJ5nWCiBzl7qBLPgMeDC4vP9SYf9lm/ghEvRGJ
	 VQivE3As67oUP9gBJ0y7giokKVQkm+MpPs+U/P02vjkonP8siY3gR+iYn9gQf68HaP74O
	 Hs20qpT+zqyht1OVNZSCIIX7OniSvYMJEkIVpT31mgX/rBIs2ieOhT4LR9ppUdMGp/YFO
	 ssLkwIel5zWilROJls2mR27pQ94KCXCbPZUOp/jwf86s3pDMVXooeQFVHr668Q3neyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be1TfBcP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1F3606A69B;
	Mon,  7 Dec 2026 23:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be1TfBcP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684585;
	b=qP34RB7NHJGvoGhTG2WHD/8RiA4mpBC2Rg70ntgcET1wojU3YyhK/Pg5UZJFcz0SoAhS
	 z7ORuGtfjAHYWXL3sif5P2I3OgjD0xxdXWY4AKGnFaOoajt6qQFyN5kAzRykSPyf2VpDU
	 BfkZpSNGwvFF9D7hT3pwKAMvL+VIqDPJtG5kvSFDBhauKPS1jzM+ndfTPuZtsHgBQGCVD
	 6WS4DN0oPYbtxcIdDINqTb91ioD5F5H8kSY+XT2nqTbIerqZbKk6eAHFambZ/SPIOq4iK
	 QymIKgadkYjDCd21Yh47uALuSJOnhOWqtnDsiNGX/2fsyEm+rakhZIGCj7gS+5VQiEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bFs0q34RA57W+22H8cR2EbGrzo466Avo/ca30Pp+d+Q=;
	b=0kJPHD16vWBZN3z46oHsCeH/BIFQCblOicmlRT9erGd4ReghKYVnssQCJvJcOaMwGq2+
	 YyokfsW/QMYwWz+cix4NgQCTWjg+Cecez3Zh28GHEMCx6KqZXDdYXdnhu6VbFABFjc7/X
	 5ANoikgCjlxUKUASMLnhYoxgL6mCRa3I5Yl2YubS1siI/u1Xv/fuT0M9XnYn8FKlFyG3v
	 60qnEuOpUoMj4cfsreyVseIoXe54Yhtazr4UmMo9qxXP0MIcLAWpsdtqkvika/ctOaQ4Z
	 0eItMOsgbCam+cnuyssxrogd/dlVJJnaRbVHgW83XlWPWKHbXcVlpSU2137Heu6p6yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1F701F00A14;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684585;
	bh=bFs0q34RA57W+22H8cR2EbGrzo466Avo/ca30Pp+d+Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Be1TfBcPl04+b61cbjU7pdDAUTXuCGJ1jpIx7iHT5lKwrHXSZHQjb7/J/6MU2PdR+
	 npgC9P7yLWkzn5YmgL1HmVicMzIk+FmXS5v3SvEHqkn3yWp44+4UkGaqv3yOJ5CwWQ
	 tmW+Y6rdiOFGBAR3s00Xx2cKvpgH7aEwfvbfn2L/8vPeXWG6/ysFDrw3xc4Ms+qHhr
	 9JKlg/iZB5imZQb01uoEMQkvIjQkZin2Ye6+n6+t/wf27semSjuUT5WwYgO8EisOqz
	 D5nMio+HcHzpa+zNkqBM+HReTFAbHIZEYEpoZmjnPBGvEYV8bfotBJuS6lAsYe2Qnx
	 t+CPq/jTuGGfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E0FD50F7F;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:58 +0000
Subject: [PATCH 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-8-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=1432;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=3z37fv2IdqzQWKxet3Jm+655RiQRWL9px/PLjS1Rcfc=;
 b=kPBKZY82Bttic5BfEh7e1Zf97NltwKUtLyIHHDE8xW4why+KdY/CqNQWaR7FZBbmuG39MeLt7
 gxwz6RJ70w0BWeSVu6Tn5GVIOdCNsVEMW/tbl5We26FGSZW2yNCMrAr
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Commit 9d813c0e303e ("libceph: reset OSD session when keepalive2 acks
stop arriving") resets the OSD session's sparse read state from the
timeout work before it reopens the session.  The state belongs to the
reply that the connection's worker is receiving, and the worker may be
in the middle of one: kfree(sr_extent) runs under the extent array
being read into, as with the resets in finish_request() and
osd_fault() that "libceph: reset the sparse read state when a reply
starts" dropped.

The state is now reset in get_reply() before each reply, so drop this
reset as well.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 9d813c0e303e ("libceph: reset OSD session when keepalive2 acks stop arriving")
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 5bf9fc6e8c17..e86e9cbfdf25 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3544,8 +3544,6 @@ static void handle_timeout(struct work_struct *work)
 		} else if (osd_keepalive_timed_out(osd)) {
 			pr_warn_ratelimited("osd%d not responding to keepalives, resetting session\n",
 					    osd->o_osd);
-			osd->o_sparse_op_idx = -1;
-			ceph_init_sparse_read(&osd->o_sparse_read);
 			if (!reopen_osd(osd))
 				kick_osd_requests(osd);
 			continue;

-- 
Git-155)


