Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823662;
	b=VQ3CcnilCKnTQXYXhwYuTfg5eyjyA1f4Msy/TWug98Nw4IT/Txmi3KQyB1NqnPZIa6IB
	 MJTVeO6cISK/FNwlsi10ddxjjD6Yec2HjveRxX74uxQWjwnmFMpgKIUnh9yq4FUWnpQUy
	 +4QNNoWOB9r/UAvMG3H1p1jruBtLGjXjZBSwj8Bd5jY94M0W+Ai3rbRtNnSZjD32PmAxE
	 Cyx6OoYTgaBlkKf4GCbJTF7DLAOrfz+w4fY4UmZ9TSQ4sr/mQBB9UlY8La0HU7j7SGHux
	 tFqysXTTR8+vhYc4yZyD1I/Yqp9sVZwyJUJRF8IXqR1GvhMu0oE/HHmdAqA5g4cHU9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f+g6h5AI4Bh0iWd+rroaeZILLw/MwgtWn6fM8bG2uOQ=;
	b=DKivIKzjXYN/igX8d3NJfN3+OJoxspesQx5dxF8CWQ398p6jh/08kNd5Kb7r71ARF1LI
	 bOYe4jrjUGxIiu6pms8tGMq1EqeXmbE47unsFDPGqqebMuMv/X9LM1G8blvN57nCy+h/b
	 vfwzA6F+YBLjZ/5F9jgDsa2jdb6q6wF+WUwpAMVgd3eBkjpPt63KQEa5Bc06IlXLQxlWE
	 EYRa2PZeRIXkM8DLHHsUsPgRt8rh9M8S31DgJXboupvDvGorr+6C8RABWAsULWFw0k4sH
	 yvJJq+NunfMO+UQahHjVDvZzIASJpBNZgC71Ml9M/qo2PYxTrGfwqXC1NnvMQiQTexQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTOKnuwy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F45606A33E;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTOKnuwy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823661;
	b=IFhL0hoPiJ3kxeoBEB90I1oW4blmKZoICLovpdNHpeNgJoMB+Hpic1WhkS1t5/3dmEHM
	 UPUqtp1+4X5dtLcntwfkb4jcQyzwP0K+scoZPkI3QNmzwY9BM5R5VnBQ2jqe2AH7f/rCN
	 sMGGddhmudZz8YJC8vuJfU5KwyI6iDWzE/+cu7WX4j03a4DXI2STgmpKg95e6XtQpSx5E
	 DrM5+a6fqzCyzCzogyzAU+XUcpcWQv2vgye1v+NsP/kraTcw1Yby7pBrbltUJ5jcmTeLZ
	 ICG6WFjy1snJRagb6sHZUNpXwpIHpZbUDU2oDeS7xmq59PaJTur0Y3PJ2qSIsLihmyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f+g6h5AI4Bh0iWd+rroaeZILLw/MwgtWn6fM8bG2uOQ=;
	b=zWlZE3opgitHX8QRXj/v9vCLk1arJ0rCq5VALM+LNYDZR583F9KP4jMqlJe+7MGqiqJo
	 EfklxculDgUbE5NJncTtJfYE2aatRjnSkgUSB7qBQ1BRWPHyT4fIOPyv7czLWFdxZD8a+
	 hRHu/+dkC92jL4i3UHNE7F1uPW8QThn7d0Y3yoxxgkuF1yt2SmjQV1OoxFgSKlbEdMnCX
	 trLPuTfzYa1F2GM6qGM3aokMkDHzl4OeWWzW7Vtfa5jeajWp+rDi4CVkvVUoaxZ1H5f/X
	 9aZhaY+jaP+NLQRW1tto1YBWtM0/Sk4q3M3qCizSUDpQg5GA8A2/k5EaJMBcSp3d5xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2189C1F0092B;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823661;
	bh=f+g6h5AI4Bh0iWd+rroaeZILLw/MwgtWn6fM8bG2uOQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QTOKnuwyz7LxwsTDIThnUO3pNeULI4zxyAkhtxiDFqvAxXHQm1O5SQS0rQrBeaUlC
	 uey+sd3HzS7vVyIhZEWQ2jGSYyE0m54O9KMdAqmbX6y9y8cexKOYDBxC8braIQHKQc
	 OfDUqt0prJ9ds2Ut43LTHh3CrSLsu5TuMujLVLouK4Gfup9uH2dNoBImgqh26VWh9+
	 uzlkj5PrzCKm8ogvbYCIQpZzGDuh3gDH9bVIXUvojbqK8rw+BmKsn5gMblsOve1g7e
	 EC4t6KnyebmzG5Rlg+qzBxi2Pz2e5MUFXuGtu8JuNBR+8sAEBe/tfecRLiDw4Z1oej
	 CAF5Q8DHacl6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8ADD51941;
	Wed,  9 Dec 2026 13:41:00 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:44 +0000
Subject: [PATCH 01/25] libceph: check for a new interval for a read sent to
 a replica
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-1-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823655; l=1388;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=sh0PxET6fep9gzTZohSe1YgRfP8FZ9UZcqj302R59os=;
 b=Cxnk1qZIuy+eLRkxnjvgOI+M6K0YURU6hgN1ETZbpKmNoj7dP+LUpq5reY6EjNaA7As6/qzFI
 9gloqwG1dOiByym9W9kpZYV9tQCPmJwac/6CcOL/J4MzzxR6jJkMib6
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD drops a read that it got as a replica in an earlier interval, and
the client has to send it again.  calc_target() looked for a new
interval only for linger requests; any other request was resent when its
acting set changed.  A read in flight to a replica when, say, the pool's
min_size changed under the same acting set was never resent, and waited
for a reply that would not come.

Check for a new interval for every request that was sent to a replica.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index e86e9cbfdf25..0fe2f298d949 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1648,7 +1648,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	if (any_change &&
+	/* an OSD drops a read that it got as a replica in an earlier interval */
+	if ((any_change || t->used_replica) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,

-- 
Git-155)


