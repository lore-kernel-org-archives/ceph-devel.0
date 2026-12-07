Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684585;
	b=PLfmTRV1JxOS5lFimi2z3xjMnkWOVqLr6g4K50S7LaFnaF18U65lu8WYhtJdjyc80QCf
	 YmUWJIgiJ7YyQeOzFQEUUjilO56xgF4TkkSKQ6AWP0Qs/zM+9RkqbNeZS8NMo5cjz5hNp
	 BavIh8Uymz0Pj1KmrLP8XmZnsDsqvbC0LOSUwGuTqjiJ7hpWZ1CWwU5gk5lkFZtdJ6qzi
	 QQPl+/Hdl672wm0KP5LsIIHi5fY37wY1kn0hdivyZzSFohO8B1i4IMna2sgFRs73yrbKe
	 KCimP2zG7xZOoRRgyOVwdXFR2zwIX895dLiVQ5PMXgapbRqlfv1dtg9RPTrwhplan2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684585;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNlVJifwRh7a+CjoU8Ga875U3RJUkdydW/wBVCHBsiI=;
	b=pHqSKxFf29emV6SOUr9E+wnDvOIpUHjXm0RwxJMfN4pDuBlZ3NXhadrEWLakNpIDLGOg
	 6N5P5o7VEQx6IRBym5gYaDnPWTmRjJpYZUuSf9lj+fs+BqqwXBE+Er2b9jmsUOQIgSJE6
	 gNqCdYydJtMkgkTfyyPWmFX0bhbpJILqgSsMw/wGGYHmMOMOLFAp4W0x1NK09lPpGcWvR
	 oBTdyrywecWdMQodCOP/Q35YfJ4YXH5RygTyd2Z9Vxtfk+HIN13qbYRHDVyyUnPYFPEcP
	 eYHOAu86W/yOXn8V8o2/7acME40dGoVjp8oze7SxjmcJEn7b1KFdFUMMkfZ6dfAlSQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXOnBNFz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAA7606A681;
	Mon,  7 Dec 2026 23:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXOnBNFz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684585;
	b=fmDNTqS+HF8zjsphqPUUwBeY+G3GFuUpYi+9MLIbIdjHr/ucqDoQO91LNNpN3ae9pG17
	 mb8v80NmV9Gh1mVOtAYn4T0ynXQHm0AgN9ZToI3Q/3lh0rfiYdivt4vQm5Dtphq8A5YTN
	 M5GV5NGzjpN9bREURNcoQqKMr2kwPoZNvYsVZM8nuwFzlDC6doBIWjNdiW7TZME7bECHX
	 BKh3YgNe4cdMbjclOlRWc9KL4EVBCxXATDDbNdqSxT2fBCXXaxkWHzU1GnUlrqUziuDkh
	 sZmMiauYOlJXBLuXjIfq9bSqFBqB0Svl8yu2AGqT6RUfmdACbIQ1AQrq5evPL6Rv6BA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNlVJifwRh7a+CjoU8Ga875U3RJUkdydW/wBVCHBsiI=;
	b=pPaZVyvEicNbFUylxTHA80iCMtVgT504D1kXvUTJznT6bgJDiPTXBjKAyvkDES07/CIG
	 qFE55EoGOnKLJ5IewJ/HvS15greirTsRpCXm/4K+R7S3yR/MMY0veHnGzTVCCzSPyUggK
	 6D5WY0eN4LhxJU27sFGfK7tKsBM46VdVphTnsYm5bBZ4/q7y85vtRmgfuxItOICLw8jE5
	 tJveBlHfA5fkkEWiI5RCiQKhdv4AN9bG941hFnEFIQoC4+1rNZENxbHaBTNokhk2T9u+f
	 Fw0Hossh0vj7O8RPMMiOK3cVejxENKCDXr5f9c44aynDSTuMHMScZpSq6hQfGp+QoRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 788821F00A13;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684585;
	bh=iNlVJifwRh7a+CjoU8Ga875U3RJUkdydW/wBVCHBsiI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XXOnBNFzrBYBQz2bptxDBJXwA14cRWnvto9AphiCoEMaIA9vYHsOTePbkEv0Uuvan
	 hrybFHRwbWql6nI2MO4GjVCBy11cUo0NVH5/H/yEdm1JSdZkj6GyGNxQ8V5dHCv3cw
	 dkm4mEcyodfG1f1kirn54CdB+/I+ff/gc1kC9Q/QOU3SF+I65E0ka43jy398gSlIG+
	 z1j5+WEFsEU/XjwE2p/FUau/DryA4ECcTAoAGeNyl2ff+/mcLzZo4bloYe7kBIGyRm
	 lQmq5BlbIhioW3PKqdhXo+4Irlk45aSsV57RkWQ/JIMYXKfPoUUszGfXrGgBKqshk7
	 N+hIdD1VhxCbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D42DB50F93;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:56 +0000
Subject: [PATCH 6/8] libceph: reset the sparse read state when a reply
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=2748;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=R3XLybAimR9Nx99SC3qYUUl5XsX/PDBh2tRa1W8vLY0=;
 b=UP6LT0PS3uyC+eojkIyskA+YvTeB1zLvGuDIkP1NTawfl5FzE7aFS3Bgcyc7EORV6caDnZqou
 k8Jtxl/f9dWAABXdLPcTBVo/clA6p9Atv7yb6Tt9BC4EB101aWS2LLQ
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


