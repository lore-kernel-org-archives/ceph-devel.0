Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816711;
	b=qGXfyN/tPxArRF9K8AHve1ddw+wl+Z5r+pX23iZSyl7mRUtXPUxwKCJVnnz++rdNZb4z
	 5TAnOxLuPfDjxn34FjQ5CECMaGWVP95ewNINbZFdn6CWKzzAs2vwNPCAYNrn6/PD4ZdCL
	 B4bRIkbDhMLCxLOodZBQi8B+U4rV2nW9HmSTZjCKF3SgxRcgxdKn9uOmy7lLUApIhX1Nx
	 pa3a4zc3AE2o+n/Lxz1twDMGn0MHL+DJeSyCqOR/NJNltzNZCsepiJU6xmlVMypmo9LeO
	 LhcA2PHsQ6vP6g93HpjjIXIVAdqIqWRdYV8p8wvtYfTzv3jYtgTJsH3E/OFeT81KGVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uyoxULc+XOAWVG6FjjFihIBNoRQNlP6Mxi0fg6nSckQ=;
	b=A7KdcodHdX5xjc3NeUoSRzYJHjjsqyud//p1so1nLAx0+37UbbVsuu2xmqHVhlkQWSTb
	 VYM24lp0u8K9WFPtZY85uPyZjNseEWMcfIHfxC1vC9M1Cm+iIVmlbZgPfRui6EoR8/Va2
	 9tXCbQ+DfUo51HlladE6Un74L+kIxx8U6/d7ar8/KQlpHZRdkpJC1eNetFAzPREr/CQBO
	 RJCcMEqxsBMa/RpU58dCcMSPEg5ZxQdvLS0LjJPL2p/MQfis97f4kbOCDM8/F5IM3vcpL
	 dzpLaYiuReoH8WGd/L6ZitdSSJv3kzQNgBYyrLdBc5jkyS3rY5foiV3DrUdMnv2c6Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a46YTIgI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41679606A6AD;
	Wed,  9 Dec 2026 11:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a46YTIgI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816711;
	b=R3ItHyGcGcPcV4vFYetBdSR/o9mKIaWdJd0crvQLWgNTB6uDYBiADpIiQxpg6NgbMjuu
	 MQ/wFeeEJv15jNWwEHn52K2H0CuLiUbx/AXycLCCNAVcMtpYHvShwKYolSFPNxMZ24wsM
	 E+Xar3xNzO99TS2DiTxPAOYprbceVidZb0sthdKizVSeNv/ssKmEqSFBcdM8Dm95otvVM
	 QfXESLpTJHGBGZe159V3yuNW3PxQxfSg2DrBLocaiptx38slJyL1TdlAYR88kuFIi+DLZ
	 9gvEvPriaiv+mWd+ti+OiI3K74lhKbQU2U75FbMpDJNIC5rFnlmEqkp0yxWDPzZqjuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uyoxULc+XOAWVG6FjjFihIBNoRQNlP6Mxi0fg6nSckQ=;
	b=tRymckgYPrZbFY9r617KduOVBj+lpoZYla+xs9or7dpDzTgwRkNUKEDVSaSK8Ts5sUUP
	 /gvqgPutcWvxpYXJqneJKxO8SBJaBbTZqjQHBiTbiG73aQ37b79wtN3vfhJb6mDpzyasA
	 au96znIa/41w1VkY5+tug2OpuDHRJPTOV5AhuFXwMoUtQkG7/sgxDbXNVsmY7gOrwKOfX
	 qmNl/cTCRxp/glhP8wuXNv+0ZVypgJTx5At68HhdDcKjsdHR2WQ25wRQU+8wncb5zsld0
	 c6Nl+l4KhK0Yha0NdFeX7tXNysVQFTeahH4tL1VYtfrAJbZohds+EUH8K02As15A/5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24FA11F00A04;
	Wed,  9 Dec 2026 11:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816711;
	bh=uyoxULc+XOAWVG6FjjFihIBNoRQNlP6Mxi0fg6nSckQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a46YTIgIDl3+8RZjL4qBDdVKyVOnMnRuJ9zASsDyC/gFQ/Z/i2aDnoCrUCCHlu3Eu
	 GWfzVxqvLuNZicTyInYKpJINz+jpPICIzX8XN+xVRjbjJF2LvqxVdBdRGnJBxQYOgY
	 s3DoFunq5C10pTC9WOUg5FoK50NxWJq3plcqMtGHUHOCmtqQBjz75xLt20uDZZK53O
	 ypIBUwPn9pu+UQGy7AsU6NOOHZ3K7g/TOEkEvxPbW7LbKty/H5krta/WkV88j2+rJI
	 MwexIBAu2RpUx1O9TARwB9TP91E+DadDYtnGdsb5CcmlpxQMOvCAlBS5NzAPL85HXb
	 X9TEf7ounJwlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45DC6518D1;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:47 +0000
Subject: [PATCH v2 8/8] libceph: don't reset the sparse read state on a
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-8-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=1476;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=KFFNItBEPWyMLcvZWAnoOCBzN25QjLckTeEc7X6oTqk=;
 b=sZ2GR3e4/uxTgkwAuqDq/gqLjuFaNnzZ7aDKmcOLCOXo8UR9fDEtspoumUzAMxLbDYRxkYH5q
 tMn6Vz7B3E0DYLSw9WFp4/eWuhrp4nahAppRKEIqF042PRay6xR2yOj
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
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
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


