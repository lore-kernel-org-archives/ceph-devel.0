Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797761557;
	b=05XECTWKAhMqn45Z1fdzkpGv+fFYhMAHOTP162+5X1WLrOqDk/0yXRsRGd5Kegh6tXBr
	 XSgOojm2yboG/95Zz4VrlgyMW1CMPpIIspeC6Ndjg6Gj3F1lZkmuX3IGTQqxCsoYbp7R5
	 gwrWTD2YtjlvVS2LnYC06m+0ea23yNhQgym8LszRAbl+8Z7u1RGdWrlrL2rJp5wXNw1cZ
	 rwHx5LMdpi/RJ6ikUedSNhzpFa5yLSq3uYxEKMtpQczaW/f1BxsJvKpu1rFl9hg/C4+ZS
	 5FE+E3GHJ9jt3dNNG+vbFGy/yotZ/37wHVXYr/nhiffjWKbBkoYVDVZ+JJUXt5m6XHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4xXqSz7HSQZE42mNi/xHHL8YDUdSM/YMilP+s043VU8=;
	b=no94Gwg545ImKCemiU4X3PzDaXSRy42xn1BSoq7ymmFGBszrZrRsSwFltlso/xGfA7FB
	 IkoLfEJLAE3qNyTTnoCs3+S6PbIcws6tahihRX1GLXXzRAREQxfMXphWNPj48teV+FKAg
	 v6NJ2eLMI0sBV5Z8y22mqLxI5ELvoUSJlUNQokAKA42OM6kowj3vKX2RPkc9ikPbxpU6s
	 NwvLVXoiQyiyZdhYVroQE9IVenVVFmv4YH4+Yk2LcycSgzSD2ltpK5YDjFt861QXNpa0K
	 vjOhohM5IvZB5sL9Hm6o6AO6p9uU1PumtHAShomSr3pUtwOLbj5PE/fWsfVRe7VoPJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI4gjAHF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E97F606A32F;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI4gjAHF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797761557;
	b=Esew8KiTlDMDoxACEdNOH24yRXloR058mzwWg2j1IIQubiOprhYL3J+sKVUr5xiCCa2X
	 KTZcb48KCn4Ppff1NgYewxpXqQFFZCFhib6Ip8kcvZBMcr02rT7YZ1Nur3SMJGQNKghKR
	 yUFGY9X8Vi1Iud6yoQS98rv+LQSj/LRi9lWJzt0ZCOuGdsD27PZO7rfaNLmy9fkxChkNT
	 AD/sbgBSi8dwxkEOzO9P9ToTtiMebxsP6TT8qW+K7BKSlYrZvEpJ6tU0xzHTD++vQvCWI
	 gBZdoVtuWSQA5WlpWlSz1swx+Kr4s6N5sXR/Mj/YdAxKPFjhFBZuK4eZEMoylbWoOzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4xXqSz7HSQZE42mNi/xHHL8YDUdSM/YMilP+s043VU8=;
	b=gh/Ncr3qX27V3wSEVdWjs0JgFVnXRmmehVcwxAQp44hQ7jgNALmh6yIODOMp2tq7MQCY
	 il7i3JVqwn91gVNaj+3nadBmY6TNPELSC0gRncIA4+3P5bVoQu/FeUWXQ1ZDXtC90Ynra
	 uS++EtISrGknXeVordOb7c9/3pVVaMzxy6c7QfFo/jbXP4UulxGB5RlzEBaNboLvVlvDG
	 Ff4kdhawB6d0AukaHHM3097RmZk6cfbk8k8cv/7gJhQ7VUAihBr6AxWPodC1VQkG6IPd6
	 cv8adYU2NfGhmi228TrL8vMMzgbziekOLcu+G3xRngudEJ77W0C2HURHvaEdOg8CqGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8C0D1F000DB;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761557;
	bh=4xXqSz7HSQZE42mNi/xHHL8YDUdSM/YMilP+s043VU8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EI4gjAHFnq+P4zL6b+3BRfSfBKLOpmfyvhZCQ/8Ay60rZvItL9YQIR30tfQUAmF2X
	 tlF/NGVu94dFQ9iYiS8gnB6B5YdlqUESkGtJa8wZGkokOWMs878sCuwzUvUFActqBa
	 R6eLQCxXwqu+3captFIPceDvBMylIwbrdGBc/TCk5mJCDAykG9crLeprg2YROkto+e
	 v9h0uwBJXMO4lR9lSQBS9h1C6GI2IJKY8j8QpMQse1Y7t37wl09KAGTH1YA78D4kFA
	 pY2cH0pmk4NLCAkn8dcpAxqmQxx0SrWwpbo7VVBnMH/EGwzvc7Nu/S1jCT/Pyng/Qq
	 LjB4MVCYgdu9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 317B255C4F;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sun, 20 Dec 2026 11:12:28 +0100
Subject: [PATCH 2/6] ceph: reject fragtree splits whose width wraps the
 depth check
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
Message-Id: <20261220-ceph-fragtree-leaf-v1-2-4e07e45bd766@clyso.com>
References: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
In-Reply-To: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797761553; l=2374;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Kceufny2IYrOH34Uvhk8AHGQXLvo+8FX9sMYo/wfWA4=;
 b=8UqpYPdEco19LHFJhgdtUWtn3AE5ERX+DmlVGXBTqU0aW7rsnpkkjQxamTjnX5LtW05q6Nhge
 gwjwnP13I28Dztkab8/CyBXXGAoKDu+myeu8QiOoAI+PkywC24Jmo6f
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_fill_fragtree() checks a split from the MDS with
"ceph_frag_bits(id) + split_by > 24".  Both are unsigned, so a split
by 0xffffffff of a frag of depth 1 adds up to 0 and is accepted.  It
is stored in the int split_by of the node as -1, and walking the tree
through it never ends: __ceph_choose_frag() goes from the frag to a
"child" of depth 0, the root, and from the root back to the frag,
under i_fragtree_mutex, from the reply handler and from every request
in that directory.

A split whose id has value bits below its depth is accepted too, and
is never reached by __ceph_choose_frag(), which only looks up the
canonical id of each frag.

Check split_by on its own before adding it to the depth, and reject an
id that is not canonical.  A real MDS sends neither: frag_t::split()
asserts nb > 0 and frags are always made canonical.

Tested with a kernel client whose reply handler rewrites the split of
"0*" to a split by 0xffffffff: the getattr never returns and a
ceph-msgr kworker spins at ~97% CPU for over 12 minutes, until the VM
is reset.  With this patch the split is reported as invalid, the
getattr returns and lookups in the directory keep working.

Fixes: 1b1bc16d66a7 ("ceph: improve fragtree change detection")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index a81598a7f76e..02679ae841cb 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -566,7 +566,16 @@ static int ceph_fill_fragtree(struct inode *inode,
 	for (i = 0; i < nsplits; i++) {
 		id = le32_to_cpu(fragtree->splits[i].frag);
 		split_by = le32_to_cpu(fragtree->splits[i].by);
-		if (split_by == 0 || ceph_frag_bits(id) + split_by > 24) {
+		/*
+		 * split_by is unsigned: check it on its own first, or a
+		 * huge value wraps the sum below.  A split whose id has
+		 * value bits below its depth would never be reached by
+		 * __ceph_choose_frag().
+		 */
+		if (split_by == 0 || split_by > 24 ||
+		    ceph_frag_bits(id) + split_by > 24 ||
+		    id != ceph_frag_make(ceph_frag_bits(id),
+					 ceph_frag_value(id))) {
 			pr_err_client(cl, "%p %llx.%llx invalid split %d/%u, "
 			       "frag %x split by %d\n", inode,
 			       ceph_vinop(inode), i, nsplits, id, split_by);

-- 
2.53.0


