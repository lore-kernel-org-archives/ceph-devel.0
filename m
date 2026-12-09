Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816229;
	b=VeXNLMpBzAD8BYlk2fWMoj7mQusrmFQdpLs3t7yHNDzZ+WcOtXJTANqY8GrxLzbczg9W
	 uQcVDEwg2/Ler956DrXD4h2D++gMfs+hp3dwyZVr6GMGHEoBUecq7uF6P/8qyjRnu6zzo
	 AMcZGpPf+zzOREKFxZTAOG8ah8IzTn3g4ZVkZk0ZCXo4U731RP0DegiiwMkDfcGnB1lyV
	 rL9ohYas0NJZfyfzXyoALNReOR3Fd+JSKwjBxXiY/s5hh5+W9MQiN5m+wAZdvL0MWnAJ8
	 d7+SgPIb/fBJCYVDlvH5SmUVVmiMtDzCWD0jNtE5f1Yg8uSargoPD80RcV8wDs5uK1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816229;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zH+g5OBsKHTUaHOb35lOamnwCJlQt6ybMJbtMXt72Xw=;
	b=K1bKaqXgLYLoV6T7iqACS3n24UkkTUD5NQ0S2kFMpknP0LASoaTiXuFo1Z2Hh4pOaS+L
	 ICaqiQoMo1YQqN5ogpI2tfnDjwYYueeZQyYthR45LiIteY6xoxGGF1KFm4mIAkaqpolWL
	 bgG/MuEjlMJqxxCOZVtyhMmySq6b4DITcpFbyrdp7I3f7ZxNMYuVMePuH7C/uNzmdnOJh
	 PfS/SshYpQAG3iXjmc++5W50PYqlFW+45N/CyyZFB2upoDkD9xt9teZqEKU32lqwk4WpZ
	 6X5H+XVMhzcYB3MhiBusBl5rc9eGIDx2iIjG48wpSDIIB4fKTcVYdfmwXBGuTkvQpsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J62XkDTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E689606A334;
	Wed,  9 Dec 2026 11:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J62XkDTD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816229;
	b=zz4404IDTEhlrcb19GXBwhpNMqWRj/B3fG+CMRAyGWWn9C6MYhdbatvWEk3ve/49pcUr
	 xwaeBlStNHWojCd771wZxq5yvGQogcxMSkl7E/sLYfG654GbDr53DWD0GdmZb0DCO4HKJ
	 5aQ4TwVsXNOuVxc3e9UGJGc+7K5ulTJHZlB9voRpkwvUoRX8/3FZHCESYK9q7+J3TW3kX
	 fJeJrLNPWYEt4WdiGAc9OvalGgVTxbt1vsw767dUJxUW8cro1cpx0MNcCaCHEScOZOiGn
	 O7f3Y+DVL8HgYaAxfLIH90V2JtH+HwICi7tSz0iUgdglxJna7/b+FxwkZ74dISY7Bkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816229;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zH+g5OBsKHTUaHOb35lOamnwCJlQt6ybMJbtMXt72Xw=;
	b=UoPQjWB7tfo8tsOfE5gZzgV9r7fv23B9TKgh3YYHVq33o97soBWnBHXovAfEkDEIq1bZ
	 a6tJIUoSCYHZkDtJe5OckY/gXhq++fO6FycL9VIX3UG+a00eB6srZT8kkYzbLAn/GdU3j
	 0lEQbLVIw5ZReJRT1ARTN8cbnipNiqQxWIeBM+aOyIsa/iktAOPDQVxNVwiVgtxSn8I70
	 DajEXoRbKYfuI5U3m0mjxAR6/AJdtDAUMq8TziLfcPXMeu/6Rs2OfmuqLe9zrhp0iZppK
	 roZ2b1VYggcW6y+297sPghCIXcYG9x/GUwTTeCtRJ/CFZGmhR1lIX4w3OXgtR+TOf6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E68F1F0092B;
	Wed,  9 Dec 2026 11:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816229;
	bh=zH+g5OBsKHTUaHOb35lOamnwCJlQt6ybMJbtMXt72Xw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=J62XkDTDanq3o6EwuJodQHSJBrpzjD6lGf3q8IkZb0R3TbfYNaNnzrvw3G/gUCXY0
	 vzMRZs0S5wIgJ8UwxW6ztuZ6GLc5HqM1xDbVaLtqMKIcix4kTkZ92UJheUCtJBETKa
	 Dx6AivO2waAG3WRFZLgQ/2hp0dT8PAbC5LMRBf0bkMhO9hRt1W3n3irjf8e8EiBjEt
	 fV8ZuEllwE3tSTrjWEM/ETghTIb2NfHugS+ZiF061bsoLFs+k3xuCy5rlqLAcbxU0o
	 qg9aMy5sRYjfH/hXYSXnAVxcnunShcekN1kuSjObOoOouLdVPsQ0Yfrjfk6FygCZMZ
	 kE9zpGWALvj8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0EE4D51893;
	Wed,  9 Dec 2026 11:37:08 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 11:37:07 +0000
Subject: [PATCH] ceph: bound the split lists in a snap message before
 skipping them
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
Message-Id: <20261209-ceph-snap-split-bound-v1-1-ce0da5859be7@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnA3Ugo7tVcRDE+PMGLU0Ogbiu
 9u543f4/x1MsorBo9ohy0dNl1jQ1BXwHOJTUMdi8M53jXd3ZEkzWgwJLb11RVq2OCJNfCNpmVz
 ooLQpy6Tf69sPf9tGL+H1N4PjOAFB5MSqeQAAAA==
X-Change-ID: 20261209-ceph-snap-split-bound-bfc7be5cb0a6
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816227; l=4069;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=HcaQuucV4k6Xht7a5WeYVQyMRyshPurK42VnRecgk/s=;
 b=ftE2EHebZsc6p0gPlTzybEB7MXaP+QAu8lifC9QWTouqd7HcxfocXQScEoDy4w9is01TLAqGz
 UHJF6Bioim4CfYsaJjquD8SNA1XaiUdoh32kEl3R6GWnizf5iTF3ZBs
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ceph_handle_snap() reads num_split_inos and num_split_realms from the
MDS message into plain ints and moves the decode cursor over both lists
without checking them against the message:

	split_inos = p;
	p += sizeof(u64) * num_split_inos;
	split_realms = p;
	p += sizeof(u64) * num_split_realms;
	ceph_decode_need(&p, e, sizeof(*ri), bad);

(and the same two additions in the non-split branch).

A count with the top bit set is negative, so the size_t multiply moves
p backwards, up to 16 GiB below the message. ceph_decode_need() cannot
catch that: ceph_has_room() checks "end >= *p && n <= end - *p", which
holds for any p below end. ceph_update_snap_trace() then reads realm
info through the wild pointer.

Opposite-signed counts can also cancel out, leaving p back inside the
message. The sizeof(*ri) check then passes, and the split loop reads
split_inos[0..num_split_inos-1] past the end of the front buffer.

Treat both counts as u32 and check that both lists fit in the message,
using saturating arithmetic so 32-bit builds cannot wrap, before either
branch moves p.

Reproduced on a stock 7.0 kernel with a fake MDS. In the non-split
case (op UPDATE, num_split_inos = 0x80000000) ceph_update_snap_trace()
faulted with the cursor 0x400000000 below the message. In the split
case (num_split_inos = N, num_split_realms = -N) the split loop read
past the front buffer and faulted in ceph_handle_snap(). With this
patch both messages are rejected with "corrupt snap message from mds0".

This issue was found and the fix written with AI assistance.

Fixes: 963b61eb041e ("ceph: snapshot management")
Fixes: 4cafd0400bcb ("ceph: force updating the msg pointer in non-split case")
Reported-by: Michael Bommarito <michael.bommarito@gmail.com>
Link: https://lore.kernel.org/all/CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com/
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
---
Notes for reviewers (not for the commit):
- This takes over Michael Bommarito's patch from May, with his agreement
  (https://lore.kernel.org/all/CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com/).
  It follows Slava's suggestion in that thread: one combined size_add()
  check over both lists, done before either branch moves p.
- On the points raised on that version: it does not change the loop
  variable i, and the counts become u32, so a negative value can no
  longer move p backwards. I have not added a KUnit test. I'm happy to add
  one in a follow-up if you want it.
- Found and fixed with AI assistance, per
  Documentation/process/coding-assistants.rst. The fake-MDS harness and the
  stock-kernel reproductions are available on request.
---
 fs/ceph/snap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..d9771856fd66 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1030,7 +1030,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
-	int num_split_inos, num_split_realms;
+	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
 	int i;
 	int locked_rwsem = 0;
@@ -1051,6 +1051,16 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
+	/*
+	 * Both the split and non-split paths below step over the two
+	 * lists, so make sure they fit in the message before either
+	 * moves p.
+	 */
+	ceph_decode_need(&p, e,
+			 size_add(array_size(num_split_inos, sizeof(u64)),
+				  array_size(num_split_realms, sizeof(u64))),
+			 bad);
+
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-ceph-snap-split-bound-bfc7be5cb0a6

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


