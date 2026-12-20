Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797761557;
	b=t5Lpj5kSl+SfurQ7ufSr8fVx+pCGyDjID/zyGSlHx7+eRavKqnu2qw/t7b/xJMbAnHnX
	 2U/f7GAp7a9TfNPAQzj65kzaKrxtpMUEJ0fnL55ayr/7GW2D6D/Mde9aNf05G9IDlRUQ7
	 LhZryMGaFu548+UwrO1fsSHD8du0DpN1/jYkqLX9vUVyHySG2cdE4ZQyAb/2IZW6cgbKo
	 p1aWE6J5aDvNmQxZsDAW+JY76eIWuoNde7us2CDaJo8w3rPyL3ryu9Fh1c07wPkymYzUe
	 RF5wO7C27vx7LKcE+KLqqGrBSq0D8Maxz/OnBy9KXhA4kv+/ZXjWD07u8Pcz8rP3wYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bE1SesZbfLO1ziyrij9N6E0ECAYfOqdNY01mxzVYoRU=;
	b=p80oqHrXUK8DaeHLx500RgbapdI4UZfba3X5+5AWOBAjdXYMrIytSp2pZLBWuojmNKio
	 ta2VqEib/s7dpjq70ENdN0H2vTDtIoC8p0s/jqLct4UlBVMGoy5JuqM4s5U1FUBVBI8Ky
	 wlTCsNUmo2gJZ9MZ182Wx8OfJQXM1i+f9mfuoCH+wdR8myooAQ36U1QNUybO5gd7PNMgU
	 ayVutkY8mve3yeLkx4j6WLaXDZndbcy4esde8+swbj31E3P4R0nEpDDVXtiPTYqisxqIV
	 32Xk8/HMLzg0yABJeB227c6yYutY4z6OlNMCWUeacp/qgEc1E7zXh9fC9rmYrspvoow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+WxKy2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46DF606A336;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+WxKy2u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797761557;
	b=1ghy6Rl2bSEDv3Q/Oqc+213WpGGXnIqZEBBdYx0fquWOiH4GYpcoUYWB3R2JHZly1c5u
	 Mdts8NWYm0R/aMF8C4pgkJWxMuPECTyCuUijSVCO5NT7Keatphax0lWtqLDrnzfoA5TDM
	 NkOV2Jg1BpC6FGBC15ANeuatbClon9dZqS8F4+KTIMF6LbyqUdU4QL1vXVGPNGloCyQON
	 rpGYb9LzvRf/k2Rh1DSxt2m/h+K2JgkuDdJPAZ53sR1ureYhky50CXLoNym1HmDDogdxh
	 QeBgVOsgNGpTDgbplqGKIT/1wNs71dOb0fOSXivhzqG566ArNMhSuVJetxXoDYgnndQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bE1SesZbfLO1ziyrij9N6E0ECAYfOqdNY01mxzVYoRU=;
	b=ugZqkEs+sCL/yzOiIE9vU//WyN0F20mJMKOK1NilBvNzEvys1uj/RJd+9Eebhg/di8bh
	 OG0RMLyJ2e1fBmGuAhTNS1sKiL6+12Lju8QUn9bUZpkq4Hg5jw0GGa5hDrNEhWoQ4Oy4L
	 0qgBuw3NgxYOaEO5IHotdz4hfSG+IqR6esrlySAgvT8YdHz/m/kGBkzWlIhKCKTInzywi
	 hrgMFAIemuhXaNBu+cRDTeGJm4U/HkyovZz7zJY+3+8eikqmg6x3T5rYua28OYRpwD3qV
	 BOdGcR3pLtffyuqR3iziCtdHMNiqarIuWtyX7v8FcX2piCZ5YJ0x4Dpx1kaM6+FAdow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9DE01F000DC;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761557;
	bh=bE1SesZbfLO1ziyrij9N6E0ECAYfOqdNY01mxzVYoRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d+WxKy2uzb4epSru0Vk6JLja6IAfEbG99Rncbl3fSlI32CM793vhHtTqvEBz1swyj
	 F0djNEfcIlALiNQ69+occ1BwDSfIfmTqtA2EsuKCPuuTzxr3WMA9knqlzCCDc1uBvY
	 iHby2TRz9xEdqZw1kdNSFYTcOkpyCfG/YY+7Y2dUECrinAtks4PZ9KLpoBPbvahvAC
	 7RHiVYOzQnI13MvLw9ovfjP1DMX+WMHXdaMLC04Gd+1e6sc82cbTFarqrxPJUefYSU
	 KEEbNEKFATcvPkLJ7W2W8l62WHzKjtmRJ2VZkHWS7C5nB66dT0U+CqGYXjLz/6N4FZ
	 djgTWXoBLhKig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A5AC55C53;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sun, 20 Dec 2026 11:12:29 +0100
Subject: [PATCH 3/6] ceph: compute the child frag directly in
 __ceph_choose_frag()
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
Message-Id: <20261220-ceph-fragtree-leaf-v1-3-4e07e45bd766@clyso.com>
References: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
In-Reply-To: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797761553; l=2372;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=oUM+/n7nI1Zt4yOyDBpux5kP/XJokyR42YDJZimw7ko=;
 b=jdtuk1K5OydSXznHoFt/MtYd59CnZhwo6lUcGe81/IHh7ueDwWoRMTc/1h8Ol6rRnEZ/qs1KY
 vFFvYRvYtNPBieBLDiY2NgCYBk8vmTESd9VWYlsVuHgIz7qp2cbUSx8
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__ceph_choose_frag() finds the child of a split that contains a value
by trying every child in turn, 1 << split_by of them.
ceph_fill_fragtree() accepts any split with bits + split_by <= 24, so
an MDS that sends a split by 24 makes every walk through it try up to
16M children under i_fragtree_mutex.  The walk runs for every request
in the directory, and keeping the delegated leaves when the fragtree is
rebuilt will walk the tree once per cached leaf.

Split nodes are only added with bits + split_by <= 24, and the value
lies inside the split frag, so the child is the value masked to the
new depth: ceph_frag_make(bits + split_by, v).  Use that.

Checked in userspace against the old loop: 491100 random (bits,
split_by, value) cases over every depth and split width give the same
child; walking the rightmost child of a root split by 24 takes 24 ms
with the loop and well under 1 us without it.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/inode.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 02679ae841cb..ef9a357fac6c 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -384,8 +384,6 @@ static u32 __ceph_choose_frag(struct ceph_inode_info *ci, u32 v,
 	struct ceph_client *cl = ceph_inode_to_client(&ci->netfs.inode);
 	u32 t = ceph_frag_make(0, 0);
 	struct ceph_inode_frag *frag;
-	unsigned nway, i;
-	u32 n;
 
 	if (found)
 		*found = 0;
@@ -403,18 +401,15 @@ static u32 __ceph_choose_frag(struct ceph_inode_info *ci, u32 v,
 			break;
 		}
 
-		/* choose child */
-		nway = 1 << frag->split_by;
-		doutc(cl, "frag(%x) %x splits by %d (%d ways)\n", v, t,
-		      frag->split_by, nway);
-		for (i = 0; i < nway; i++) {
-			n = ceph_frag_make_child(t, frag->split_by, i);
-			if (ceph_frag_contains_value(n, v)) {
-				t = n;
-				break;
-			}
-		}
-		BUG_ON(i == nway);
+		/*
+		 * Choose the child that contains @v.  Split nodes are
+		 * only added with bits + split_by <= 24, so the child is
+		 * @v masked to the new depth; do not try every child, a
+		 * split by 24 has 16M of them.
+		 */
+		doutc(cl, "frag(%x) %x splits by %d\n", v, t,
+		      frag->split_by);
+		t = ceph_frag_make(ceph_frag_bits(t) + frag->split_by, v);
 	}
 	doutc(cl, "frag(%x) = %x\n", v, t);
 

-- 
2.53.0


