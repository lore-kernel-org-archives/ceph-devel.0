Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797761558;
	b=5tzk5Q/hlTVys28cLGdpbk9p+tkt9IiNBTA7Vy3Yhyd4tHofrOVHUj0qV+itdCJ+drmD
	 m6SxU0kvY8faUZ7AqLlzcaMyJJbigYwEtZeI1avolvMsOS7lba5Ona4MK8pvKrsCM4UAf
	 lwKUpkTzFnDETGw9eqJPRi7Pe+IsRXX4v0Pq03JBZyXNmY5xGkZz/UFfyCMzfcjjodTaD
	 5/1gp+BIm3HOyHW07MjFPXROkeAsbg8RGgk3m0D8n/4EUpDP+zC6RPvuGFw6cK52fXLI0
	 1CMdkhk+zm8ntSs2RQHIeWFI8oFnvykhTFYIXXlQDvjW4WG/F5e4mNyMsw+9Nge1i/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2vDGy86Uzwmi63zd7atX4pvpRd4ldeqF7HILnnDQIPU=;
	b=FX8IRK3xhzo5XWE4ROWfQBOuMm27b+m+NBpvdcn4hchcQdQ8KrWBalieKnzugXrw+Una
	 o25if7+lJvxbhcyDzfCq5dyyyTK7kVszYctSUivALSMyE6ASvoBfEfrhP2/gjh47xH0Ym
	 Y51gWSkVRoiDNRGiFixfXHQlt/Y+zxDhVQVkBLeboIz1WglH+0O5pFH8worwnqHydwMCm
	 GoQmGh5sxX91C44th6CjH3av+Fu5TBAsRkaV+l0M2/Kst2I2052Bbz6yUdbx6L4fV2WI2
	 YRBHFQdfGLvUF0qXy2ZPMo1kC4C2h7ZxAPIhLNTYOMhB0Ms4FBoEg8xJlex70mKsDAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UCeXoGu/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78882606A696;
	Sun, 20 Dec 2026 10:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCeXoGu/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797761558;
	b=Kcj5uwFVVNLvaYJhNV78YcD0krGevPCEzkiUfHtWSXW0kBYLrU5u8gilT3iG5PMhDmPO
	 NPTdHPGmn3F6xK2DoR32ATDzkEmi/qTBYKPFRnO1UoZkneLD5GoSY7xCI9QXNWwVxuq8X
	 lG5J2Gp2p6sZujDlnZoRC1IM+UdcuzO9DobLMad3kCtGzoL4h0e8t/H8Wg+rnDp3DuMHB
	 b179kAPCFgv7/jNBNItGUXKn0rj8y8lgLCnXdbvNlDptbW4dl0HHwNb6btXzKfWCF6m+K
	 ztHypOdxmBJR45Y+6veFOob4v9tkskS2rHz5W/lRSYrQ21yidJqwshBfblV5cZvRdMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2vDGy86Uzwmi63zd7atX4pvpRd4ldeqF7HILnnDQIPU=;
	b=ew0yesJ7yebG9VywfqhE6W5x7THlD/X9QI2ikYZA1ZuTB427FPIdfUDMEuZXA4+QL4GE
	 BZ/lETH5R9DDoW4PYVR5pV5F4McdkggIljZDCd+gJxWVCaYw7wpQuoI/zecAGBBSgxIPq
	 DR1i65uUZ8vtmB7ef3KHjXV8W2uwmsxVSdEVhBAXtrI+F4vevAngFL0+ShXNt+nSH/J33
	 RVSl+cnDAdbN0PMD6/ygjYcrPHA/QEVnP+MMtmjVx2miUn6pNhZh8DeDc1yjcJKwgtHNY
	 ENzAzYV97cFhMlETpmJ/suoiZr8EBPfCW75LPjbQSzjriozLgwmvs5mcEq3KLMc7/sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EE261F000DA;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761558;
	bh=2vDGy86Uzwmi63zd7atX4pvpRd4ldeqF7HILnnDQIPU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UCeXoGu/39Cy3fOhteOK9+91dysmhAs27QF6NaIpYvxlxBcNw/6kI70LOUfu7KNaW
	 bdUaoiOQBYjtKFu4YLBAvlrtjDsWBLGiZ7LDWW/UXU/u2QNVlfkuFDiSxv8oQISdzA
	 jEvJU8s9RgOqqFSZ25sbDQExZgsVCNm8Zf9A2/5bJzaY6h6jDBUo7RHkGbaAu9+tXz
	 BeSu6y19JWJkjBhxjmweeWRotS9VSy5FNbDrStJCE6NoVflpKMPO8OTkjGykNdwiqQ
	 cwsXS37vdzGsF13MYy/xIgcx+HdLPMrdNX0jfAkjrK+Y48DsEOQOFGp7S3Fn9gCKhP
	 8N9i+0py+/OBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B4B955C5F;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sun, 20 Dec 2026 11:12:32 +0100
Subject: [PATCH 6/6] ceph: check every split before keeping the cached
 fragtree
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
Message-Id: <20261220-ceph-fragtree-leaf-v1-6-4e07e45bd766@clyso.com>
References: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
In-Reply-To: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797761553; l=3900;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ilE1uqa1MpWPNlEnp4P5HFynEGPLknEG7VYxyk0F+JA=;
 b=1xrcXCnnoVq1szS8iVPMOyIRYQanU3WL+wbXKkPTtE8X5xpdeNS3/QfpFif5RfKtbMoAnpzq0
 ULRNJsgDxP3DxXQzFvTLd2aiY0pzX/RU5OB5crrCqRfZnKoM1W7s70Z
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_fill_fragtree() keeps the cached fragtree when the reply carries
the same number of splits and one split picked at random is cached.
The same number of splits does not mean the same tree: when a
fragment is merged and another one split, the check misses the change
with the probability of picking a split the two trees share, and when
a fragment is merged and split again by another width, the split ids
stay the same and the check never sees the change, as it does not
look at split_by.  A cached leaf node with the id of a new split, a
reply split by 0 or the same split listed twice pass the check too.

The stale tree then stays until a reply carries a dirfrag that the
cached tree does not map to itself.  A reply without a dirfrag, such
as the getattr of the directory, never fixes it.

Compare the split nodes of the cached tree in order with the reply's
splits, by id and split_by.  The MDS sends the splits sorted, as
fragtree_t keeps them in a map ordered by value and then depth, like
ceph_frag_compare() and the rbtree; a reply in another order is
rebuilt, which sorts it.  This walks the cached tree once per reply
that carries the directory inode, instead of one lookup.  The tree
holds the splits and the leaves with delegation info only; a userspace
loop over the same rbtree code (tools/lib/rbtree.c, -O2, warm cache)
takes per walk:

  leaves  splits  walk
       8       1  54 ns
      64       9  470 ns
    1000     340  6.0 us

Tested with a vstart cluster and the MDS splitting and merging a
directory between getattrs of a kernel client, counting the getattrs
until the fragtree is rebuilt:
- "*^1 0*^1" to "*^1 0*^2" (same split ids, other width): never in 20
  getattrs before, at the first one after.
- "*^1 0*^1" to "*^1 1*^1" (one merged, another split), 10 rounds:
  1,1,2,1,2,1,1,5,2,1 getattrs before, always 1 after.
- A reply rewritten to list the root split twice instead of "0*^1":
  0 rebuilds in 8 replies before, every reply rebuilds after.

Fixes: 3e7fbe9cebfd ("ceph: introduce ceph_fill_fragtree()")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/inode.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index e2cedce01519..bac964f5bac8 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -11,7 +11,6 @@
 #include <linux/vmalloc.h>
 #include <linux/xattr.h>
 #include <linux/posix_acl.h>
-#include <linux/random.h>
 #include <linux/sort.h>
 #include <linux/iversion.h>
 #include <linux/fscrypt.h>
@@ -524,9 +523,30 @@ static int ceph_fill_fragtree(struct inode *inode,
 	if (nsplits != ci->i_fragtree_nsplits) {
 		update = true;
 	} else if (nsplits) {
-		i = get_random_u32_below(nsplits);
-		id = le32_to_cpu(fragtree->splits[i].frag);
-		if (!__ceph_find_frag(ci, id))
+		/*
+		 * The same number of splits does not mean the same tree:
+		 * a fragment may have been merged and another one split,
+		 * or a fragment merged and split again by another width.
+		 * Compare the cached splits with the reply's in order, by
+		 * id and width; a split by 0 or a duplicate in the reply
+		 * then never matches.  The MDS sends the splits sorted, a
+		 * reply in another order is rebuilt, which sorts them.
+		 */
+		i = 0;
+		for (rb_node = rb_first(&ci->i_fragtree); rb_node;
+		     rb_node = rb_next(rb_node)) {
+			frag = rb_entry(rb_node, struct ceph_inode_frag, node);
+			if (frag->split_by == 0)
+				continue;
+			if (i == nsplits ||
+			    frag->frag != le32_to_cpu(fragtree->splits[i].frag) ||
+			    frag->split_by != le32_to_cpu(fragtree->splits[i].by)) {
+				update = true;
+				break;
+			}
+			i++;
+		}
+		if (i != nsplits)
 			update = true;
 	} else if (!RB_EMPTY_ROOT(&ci->i_fragtree)) {
 		rb_node = rb_first(&ci->i_fragtree);

-- 
2.53.0


