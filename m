Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816711;
	b=aeCOrf/zkqUOeEfZuNHIxsLGQ+GAMrEFuvE8GmiwprBdu+2Eya5/+MGv26gjf2/cO81M
	 KrMNRAM9359mbNwHzD2L6dbWgC4Eg2bVMVoEaSGdd8kjG3rHSRnTWM4E0+0K9M4kUag4m
	 eJo9sbfEsvcn5xvtejDRi9Jr6j14Tn7s1SqGP/WMOAX0GINIoEzeINCNoSmM+nekcvjib
	 yHDBfnlMH3e7VES8gzro3wDNkvJXdHKNwbOr4c+GaI4SMlhN6e0SqLS34/MGLo4BRFGV+
	 sMvcx4pXQN7FgnOgjBp+COpS2Ornb4KbvMPKSJlBDMAF6HRPg4YezYiercawQANcEGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r/DcYipNvtx0gkKkPqgI/hdVNbnK/bRSWTMrSIE9NRc=;
	b=YyWtsBqxTdRhSOOx1huiauBo4WcK5xovtXoM7lzsYSrsYhbkKWnqR2jM0UpJuZwZShqr
	 yLX7aEF5xB4ounChssgs//E9OZND30/Zblyrl1ewB6ALU5I5esD+MMtEF/MsElHwN4Efy
	 D7HR0mJ/FoVIUCULIT8UC4hVMktSJDnIWMplhGpTGpN+L1RDFpZGGDtg+VCQEI8aJVkpH
	 JzGv0T1mzJweaIM5JISTZmBSyujE/djA/C00+t3XJJUeZT4W+TrpsctyzlWtUDypn3pEI
	 ybB81sRy6m/72u1USimNVb8LxYS0sjE+5pNEB8lkknYRcHzK4jzkccZkZmS1icUmHEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOGkaXhZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFA7606A6AA;
	Wed,  9 Dec 2026 11:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOGkaXhZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816710;
	b=yrpy2i9NvhOeoPI1/vGVEPv2G1B2qP9YBLkYtqD+9nKCkqUBmGqxVO7CtJRAxPEK1eyI
	 yD27IL4ntwzTppEsyBGZcXbS/kLkJ8Vnv1kKR+cTW0F6HVZ9a1Oe4e+jILtNm7z1zxxl6
	 0ABn7cDV8XeLsZZbAJfdyQt83Lgx64l33GPZd2FOY+fBe8z6PcK4VcutOF5jyDYk9D+SA
	 3DJ3M6fMom/CyQ08KXsAjne3H7ozo+G1FvptsDsB60LLYn+NNR7amIsCTOVeXnmsymwAA
	 IOX5AXIXb8u6haPHdVanop6LT19haBIl6Pv9bykFRjjFk8/E4zaEZUD1kxswcNlYx6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r/DcYipNvtx0gkKkPqgI/hdVNbnK/bRSWTMrSIE9NRc=;
	b=FQn+YwWH8lZDmSKZmS6PUp3XEJc61EejJ+v9LfGXXxgeiiEFryTFU5zVxzIi9nz9wriA
	 aZb+bngUHJbGk5F9aWNXQpm7odLh8H5jFCPPa9qEScgdzEPmddDhUNKpHuCMPZGvK+BnC
	 1sjJRDEzN4hmvNYJLNs/CPQgS95FNsHqYm/WRfgA+UaNyHXvSPXg0YC0PcXgQdSSctapY
	 6CYRWZeS45D36OPFyuTzkIkvyV3fLVbPTgTJpPYd/K641ZlLX+b6b60VxLg1817t5j+lX
	 eOAlj5Qf0+rINQhKRsx4OVIGMH3FENzLu8qgzqnbudpFtV1LQNKYRdNHcCqhSGKjzng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B19D1F00A10;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816710;
	bh=r/DcYipNvtx0gkKkPqgI/hdVNbnK/bRSWTMrSIE9NRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TOGkaXhZuU5roMTdkSqPP+WvCqOna7NKNqfZB0EqIbnaxFRxY1l4QpsTIdNrbW8qf
	 5+9zsaa9FbLdhoyJGayvayKhYDttj46ZZull/+ZidyQTTgqmngeeJbUDTYjF5AS0oG
	 Ht98IqtvF4qy9OudZAZemYOdKjmAxmnp8IbTL5WB0fEmUTmG6O1+h3CQNCWSXXwvOB
	 1VV1hi8ifzgPoUi3jiIxNJJsy72XWV4EfDGIVMejQ0sh9yD84UrmPMXzNvpM2BDwwT
	 YB478BYsmLegN+CGihZaGGwQtkzhh+GQSQHrsjj/cqHw7xJ/LscCCkaSWrOQdnqJNP
	 HSRgjArGfCkKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E08CC518C9;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:45 +0000
Subject: [PATCH v2 6/8] libceph: reset the sparse read state when a reply
 starts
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-6-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=2834;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=6oOtCGZw5rBdYQKqLiXB5JgnWgJ0HQtUzl8CifSHkio=;
 b=0lAIfUidbR6Qzi6zjr8Xb6SQIZruGXfz9nPRn91Q3LWCgACySo8baA2or7bQnUp6zDsUxqakG
 kfl9WXz/y5FCMUYuTb3ZiXCPK2udslViRSm2aA6D5eRmxS1vcB64AYC
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD session's sparse read state (o_sparse_read, o_sparse_op_idx)
belongs to the reply that the connection's worker is receiving.  It is
reset from finish_request(), for whichever request finished on that OSD
and from whatever context: a request that is cancelled, aborted or
completed from the osdmap or timeout work while the worker is in the
middle of another request's reply has kfree(sr_extent) run under the
extent array being read into it, or has the state zeroed so that the
other request completes with an empty extent map or with its data in
the wrong place.

Reset the state in get_reply() instead, which runs in the worker before
it receives a reply, and drop the resets in finish_request() and
osd_fault() (added by commit 11194b416ef9 ("libceph: reset sparse-read
state in osd_fault()")): whatever became of the reply before, the next
one starts clean.

Only sparse reads use this state, so it takes a cancel, an abort or a
timeout on the same OSD while a sparse read's reply is being received.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: f628d7999727 ("libceph: add sparse read support to OSD client")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osd_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 1974f5b99cef..da063c24bf0c 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -2504,10 +2504,8 @@ static void finish_request(struct ceph_osd_request *req)
 
 	req->r_end_latency = ktime_get();
 
-	if (req->r_osd) {
-		ceph_init_sparse_read(&req->r_osd->o_sparse_read);
+	if (req->r_osd)
 		unlink_request(req->r_osd, req);
-	}
 	atomic_dec(&osdc->num_requests);
 
 	/*
@@ -4328,9 +4326,6 @@ static void osd_fault(struct ceph_connection *con)
 		goto out_unlock;
 	}
 
-	osd->o_sparse_op_idx = -1;
-	ceph_init_sparse_read(&osd->o_sparse_read);
-
 	if (!reopen_osd(osd))
 		kick_osd_requests(osd);
 	maybe_request_map(osdc);
@@ -5540,6 +5535,16 @@ static struct ceph_msg *get_reply(struct ceph_connection *con,
 		goto out_unlock_session;
 	}
 
+	/*
+	 * Each reply starts with the sparse read state reset, whatever
+	 * became of the reply before it.  Only the connection's own
+	 * worker may do this, and this is it: resetting the state when a
+	 * request finishes would pull it from under the reply that the
+	 * worker is receiving for another request of this OSD.
+	 */
+	osd->o_sparse_op_idx = -1;
+	ceph_init_sparse_read(&osd->o_sparse_read);
+
 	m = ceph_msg_get(req->r_reply);
 	m->sparse_read_total = srlen;
 	ceph_msg_hand_over(m, con);

-- 
Git-155)


