Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684584;
	b=NGy8a1MKF70CgamAfC2eu6A0W4pqUP4GhqjM7T1mC1e2LbeVnVBpEbFoG8aTik9Bk9YJ
	 KyD13v6CBln9adA4dQ0MUPHkIxHTfM8FG7e4yCTAm//OTGYaMOTGpcyhQUejcKYKXHHI5
	 c2vDqtXkCIxgrRk/mspKyWhBfGZZUeci1EKBowE3hq6vn6Gu0lFobluNfJF6BEmzO1XbL
	 VVYxEr9YsdXS56pfmOZ398hd61QnxS0Q2JXYjOpcA4aCUq5w6NooWiPRmdECMFxMAlEq3
	 GXUrmf3VlhPSHbUyWJmL2XGWgZQ+pmp224LD9G3QCdqApehlxOHX0Aa9346vuX+6vDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KwhXrQFrCnwVqaYuq0PnrWIOiKrBV47Z6if0MleKrUk=;
	b=WJ+iPqStVBJRdmxfVDIieYyGCE/IoDpWjp3EdMu5GVfKWeAx2waQLgS6Yw0dMoo84hgJ
	 QMtg5w7t9tjliswd8diMqpvoEU5IZDsgmC065f3htBSjck6TMJ/LYZAKV8llou9p0A6oA
	 plXbGNd9zMokzDW2FxpWNR8fDs85mUZbGCZdEi0pvs6+rg9gI4Cil0rZveWqhL08MY8os
	 R9hELdvtbGQ8dfqhceJ1Z92klDvvg5Bkzj3VTQNwIqsfsg0HYP9PdNJJJCG/JjV3gt0JH
	 q+mp7soZ1HB61AeOJ/5AZmDTpIwvup1gOD4qNRwp2E6FUkdlusjgzkJOWgqAtTrPCAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az6QMcKH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB5A606A335;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az6QMcKH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684584;
	b=ygy7crKFsWLJnMqIe0/z+a1PluWpKthMJrDb/UIsNhwqqXb/6EjzCN58brnCMISiQVlv
	 cCcnBvxpcSuUs4OiKLvn6L9LfelOquDbpwjkBV767STHZQYSbhViyOOkdYDeC+mJ32tit
	 VcAP+YMxDq7k08FdzXbvG9bra6wVtFg5bYQbEMu5xzLbCnBTn9WL3mJ1+p5V1gDTL6cMM
	 pERXuBx/1V8ZnaF4hNJppk/Ut81ZuwBw9Gobdur0o1l1wf8+ZdlP5s2gdVVJAUrBTzqLz
	 vRPDW68RS66jOlFvbBjsilhGWLS0vInozUR9S4KKP92OGJGleS934fDj+mvCrYg2AjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KwhXrQFrCnwVqaYuq0PnrWIOiKrBV47Z6if0MleKrUk=;
	b=qyAMfTwjF9v+RRWlkzE00rQ48/fBURGvbB+TrWAU1GY10xYXfx7JBwVSibDsVOQILK5f
	 lzW//gQOfGzeKFEQUELTQBMfaafLMkNROWsiC6+MFTfwKG/X3UK+Ux+thQndz153D8W8d
	 GE1pponib/yY/uO/F+7pUsSfUXZKknrpt7ou1exvdtu4/v6W7rJb1/RVx6iiKBqtXHBGn
	 ugVXtPxdcaMAxwhgnrx+Jy8k2QBC4zobm3KWKq50W28gNaeBM8yL21xm0CSSxNLIh3DQp
	 bkyaA/CcyB7Kslny/i/6k++G0j7Sk9/Lnm/Xb5H6KsqebtPgr62RTPg+Gbt7YRT1GhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D26AB1F00A06;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684584;
	bh=KwhXrQFrCnwVqaYuq0PnrWIOiKrBV47Z6if0MleKrUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=az6QMcKHyysqbAWbbe0aBGjgUZ0Y74PApaIRxFbF2JP9H7lMSfhE9KFdfFYF4e88I
	 Xv5FaYpMBrcQEXuKQ96st5Yj+5Eml8keqHPHOi/SuIL2J+a4reIHdfYUajDxRulFeM
	 R0GtO4smEbvdJ2gzjRR08W/leAUm4Mpn/Z0o/x68rxAPM3pc6qvbi1qCxxCpx4PGx1
	 6pZr/4op2UJLP5uvHYnCqJrheAfKM+06SZrels5t/z6/LxGLWyjbUK/E/ENIVQHwse
	 oQm9rHmY8zP5LyAq/LvhPbqt01b10pbDJygJK+no9+/+uFizUaTGKAKefoBjKZbFA+
	 aTxSX35tUkfAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6331950F87;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:53 +0000
Subject: [PATCH 3/8] libceph: don't carry a sparse read's chunk into the
 next message on msgr1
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=1589;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=3O0NBRNCoIl/RlLtZ3B+st6M71lHhMAXOy0bJkFhgUE=;
 b=Qs8FrmMIZ7J8w3QgirQ7Faiw9wrFmvCf1U4wYQuFQJViSSKN7k5P21GikiNaK985uD08PrBce
 2ouzzMUOjDtDkjEdJLFNoAsUgj95W4FD0opVjnJnUqodhZdEcp53qgx
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

While msgr1 reads a sparse read's extent count, extents or data length,
con->v1.in_sr_kvec points into the OSD session's sparse-read state, and
the next pass of read_partial_sparse_msg_data() goes on reading into it
before it asks for the next piece.  Nothing clears it when the message
is revoked or the connection faults in the middle of such a piece: the
next sparse reply on the connection is read into it first, after the
state has been reset and the extent array it may point into freed (by
finish_request() or osd_fault(), or by get_reply() once "libceph: reset
the sparse read state when a reply starts" moves the reset there).

Clear it whenever a message starts.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: d396f89db39a ("libceph: add sparse read support to msgr1")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/messenger_v1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ceph/messenger_v1.c b/net/ceph/messenger_v1.c
index ca898b88e23e..056fa3cd63f1 100644
--- a/net/ceph/messenger_v1.c
+++ b/net/ceph/messenger_v1.c
@@ -628,6 +628,9 @@ static int prepare_read_message(struct ceph_connection *con)
 	lockdep_assert_held(&con->mutex);
 	BUG_ON(con->in_msg != NULL);
 	con->v1.in_base_pos = 0;
+	/* a revoked message or a fault may have left a sparse read's chunk */
+	memset(&con->v1.in_sr_kvec, 0, sizeof(con->v1.in_sr_kvec));
+	con->v1.in_sr_len = 0;
 	con->in_front_crc = con->in_middle_crc = con->in_data_crc = 0;
 	return 0;
 }

-- 
Git-155)


