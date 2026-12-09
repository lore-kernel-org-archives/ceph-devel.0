Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816709;
	b=cUiAMUtBs6WxJq0PD+0Y2IT9iwNmiUdwel8GJ9Yy/a5yXDt4FRMb+e2xMwj2C6FF5NjD
	 HiuzldeWBOA4rdu26OmwfD/3j4G0G9ae+WtbTLFKVomb0ILxyebyn/3kVHQeO9rtXw8+J
	 4+p1x1OulkJgJtVLfhXj9ZkyArGs3z93xyiu4xwDs5XnLF7EuwlXU18Sa10vB7mcwP5cT
	 cP6azs4iMpcsqxjBb0T49Uyqmb+99+b/gNAYSZslmsaOfGq2jcE2TLEdA60+WJpvpJ+mB
	 oAno8RuGOFigy1y0axdualYHBAa+ZWupGFJ644ksyhBigQw8j7mf8BWaPU5jreILAqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816709;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VDfsl2n9+aeAIFZC02v2X+QGtL+v1FyIqZHhC0TKS6I=;
	b=Il5pcWwHSYehQE2zaQCaPKpjBRm3TUwkh8x6XxKTacp5L4HXCmiH9Ai7vFXlvhLHe5/0
	 NmPKxjxn/Bo9/AcZcebDs6R1iJ+jdBFpXL3gJQuMMhMd/CGTb2uI1zMOw3vFF4eWpFDfO
	 4j85RLRbgR92mmMLUYqP6xm2iJWHwM04XWSKlODZptd/8slgHyipC3iRA0B9hLYTTdl0O
	 SiC1Nu+mUyXX8udhG66cZgtoN1bvBz5amU9NnYJ9CysAJPSW7dqcR37lPCqxi7R6h3NG2
	 dSwVLAlBDyRO+Q93abeybTxW4iG6Oc40pN0dL4XHwnkHGQRpplmM0usBIfsZpfcf7vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dg/SED8I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1E7606A330;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dg/SED8I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816709;
	b=KZ208GDcuDDqp2ZSx4JltwdKPgraTjaf4r/tgLpqiwjY9c0LyDnxkZl5Dq8qZdyRKgEC
	 vy3OTZfC+NXBsHgK7gdtOBDd01iXZF8L0Z/59XI1kCJir/ooJ0kE0QPgA7Ex15HKp6zu2
	 O/BcgxSqRL2l9tuH1cKesyzrbIheFzFhAMVzu116Qrz5b5+NEL0+9kGJyHiswR+jom0j6
	 DKVlwHPdigLzRhnVWYhW687ytic6Ar0hMF+UKkeHMyioaRThS50LEpFl+AeCvz42Z9pQi
	 cFWdb9aXVLPOF7A8rKUkyDLSYCC1dU0jH5eemC82nxCS67+vtqZyeqxsAje29uy3W2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816709;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VDfsl2n9+aeAIFZC02v2X+QGtL+v1FyIqZHhC0TKS6I=;
	b=typQdF7u09zQHPZ9Mn4TM8kNWUHU+dx6kR5UIsuJshTD+mcy27/q6R3MFOhSoEw4CLQK
	 Lo1INlTPgUSv4VMs1JBCM9yz/xLKoQq86vtkRK7wZVD0YNHItWL+ip8P8CJPoPS3Izwoq
	 CFBQd+Ng8WWd5PRRDPYeZht9Wp2uVdRL/uuB62Q/gIC4hP8Xo6O54UBYqE/8wI/8DB+/S
	 8ykugEAtjTk8oO7/PYTjtQo3Nk0vH8ockfM3C2TOnLahzFSGpp7bA6fZqglLVQ0BYknwH
	 qLIi0KKkSqZTywdp3AnZQASeUYwODRysuvgrmPf/cHpy4KVmB/AF/YH2nkK8bFsgGKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 773B71F00936;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816709;
	bh=VDfsl2n9+aeAIFZC02v2X+QGtL+v1FyIqZHhC0TKS6I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dg/SED8IMj8OlMpB3evvE7ODYmGtCw6BkAhrRd3VIDYl4VF6v5G0Sw3mjM6yT4AmN
	 +QpRTiWPTBHF8X0RTC8aYZARa/s+BwmCmJiIjkVq6sUQ/fPLqCmL+PWaVGki4O66Vm
	 OLM99raEz/Bn8YPBOGIjyXCHw4ushr39KLWn8rpGX2mSRCazgpkVbpb+b8Yt1dfZAe
	 OSxR2eUnh0pgUkP7oRkErrcJcTIS4w6xKNuaF0va0HDg8QOXz/xpH+wBcdgnx9BYSB
	 b9BRdFSPlZVnj5L2tCrD8NKlQkDUcTEjB/2JbRwvbveTW7CdGkHRAaqSHs92UuOZI/
	 0Vj2nnyPFQaFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04A57518B2;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:40 +0000
Subject: [PATCH v2 1/8] libceph: free the encrypted tail of a message
 revoked on msgr2 secure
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-1-6708829b13db@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=1406;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=1w1YrML6brrj+DK2G15QnUx2pavNeE7jOeopD7TDzOw=;
 b=87jRgJXZBuO8YIV7rDdhykPbEW5TD4J6BK+/lngOn9XDnlFq8iSqBOO2Hk0PSpEfWfQtL5CyP
 eCJ9nPbCcz6Bv4wFvoqpcc93ocUjQ9CfioZE77X/H+mzM6GjuJ5Rp2p
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

In secure mode the tail of a message is read into a page vector of its
own and decrypted from there; decrypt_tail() frees the vector.  A
message revoked while its tail is read has the rest skipped instead, and
the vector stays: the next message with a tail warns that one is still
set and leaks it.

Free it when a message is revoked.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 2ea88716369a ("libceph: make recv path in secure mode work the same as send path")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/messenger_v2.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index 9a725541f89b..bbfd89dfee34 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -3965,6 +3965,14 @@ void ceph_con_v2_revoke_incoming(struct ceph_connection *con)
 		WARN(1, "bad in_state %d", con->v2.in_state);
 		break;
 	}
+
+	/* the rest of an encrypted tail is skipped, not decrypted */
+	if (con->v2.in_enc_pages) {
+		ceph_release_page_vector(con->v2.in_enc_pages,
+					 con->v2.in_enc_page_cnt);
+		con->v2.in_enc_pages = NULL;
+		con->v2.in_enc_page_cnt = 0;
+	}
 }
 
 bool ceph_con_v2_opened(struct ceph_connection *con)

-- 
Git-155)


