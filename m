Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797761557;
	b=DmLpJwRmpBsGHQU0rdw5EcfxD33iUns9Zpva+6gGxTQMULo70sN2C8ngriLKhYSRFuqD
	 NFFSlqVYq7BULvRu+E/TMg0EZi+1wyPeGRUcQdL2jmMUGeIttAQGeXou7zP8ZXlC0F5XB
	 Cp4EijEYbcvFOjPz5H4g56S52MgdhJPLVhJDF2amuQFTT8SYbxtNZVwZp7xdbRZKSe2cI
	 7/Fg2Ll+Nq8z0+C/SF40SWseESN+KsTS7/6yCjqmnbdT7YCdoeDr7wpz5Xy38YwUMV0nR
	 wgfn9AEqCXDhbf8WHDvLMVxfv4ydcwQvzljc05PzVtBNTFmLy3hlOglHL6VkILUy6Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761557;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZgxVdjjz80tbzgT1g8e1ky/7k0ys0l38sR1s1iCNw8w=;
	b=vYguTQwSdRoSKTcEgIjup5EJIHZHLzCCcxe2dErdbsJ2xcp7URSZ87UqNhHIxo9oHmhZ
	 UeBhhiwwyX+Ovht1wm++V6mQbg+ZIrknoIN6oB2iQUH0whJdhXYC6VZLu0Lz80Uc/gJjz
	 maDbsP6SoIUGgys2rbpBlzezUb8+y0SV2KMlHpZHcXvCS+4/e54uG7WSiLC1lyseypNtn
	 zGMhXBh7dSP4uRk0WPtfPTF3OqWjboiacXDHIyj07MQL0BZ7y3jN7x9njEuGeTGrOY8rU
	 wCcu5+921nW3ua522P3dN7qrEueaWT0pj5Cp7gokUJ/GqrKtVeyMDRFXjzKD695iJeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5irFvh+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC5B606A31A;
	Sun, 20 Dec 2026 10:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5irFvh+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797761556;
	b=DIG3axbgB2jS57/HgsihlCqyVxjrX4sAsTroXjNZmCrLUC7c53C/gBPJz2VjBClr/tM3
	 U2lg8tewiAnDAEYzuwkx9i/0DTxusXEz35z4JyumLSi4MzIDcodaOH+I+sbMdenlHrK3k
	 42S8a8dmlO9kJlX6uRGllmrcj6nU+qTmeu837EE0pXCSRq4VDskkEO3GQTrlzl7DfmlmF
	 wfghtLePQUjg9WrSWLAtJct7QsLoO8bD36A7hbHkK9hp+EDUztMNdxfTJ0xosjiQhmrzf
	 xDin/WD4K6QE5UTnSK/LL2IamlPHBO10/hu2PKGh515KYO3x/Oay/h3wPwugSiQFMeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797761556;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZgxVdjjz80tbzgT1g8e1ky/7k0ys0l38sR1s1iCNw8w=;
	b=moxd4PeErwJSGtsx++xvAdU1+y9L3HhnT98pBdl5EUuDitHZVux2Tfe9sc4PoHOb55A4
	 JhsY53vm2N7b6EqZT+DwBwWTqfVRaYiwkmj0JKg1Dh4HfciF1+pUIYE+cThprUPwBtVWR
	 CGa1jbiodgZgo7NVeqOlmTWhFkzEZZuHIizfpLZPgoLAspFbSs5j8cguctD4ZgtRWKMie
	 v+p+X8J5K54tIkKvPmRmD2MhpKzORL3WtjLfyTv5AkuvdHJ7UZrR6eUj2KHHa8vpfxAnn
	 0viLA4o5cmUvDpN49238leHJp1ratZO0m0Q5/Xtiw6wo7XUZFp88jbiTVfw+bs6hXaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 494D51F000D9;
	Sun, 20 Dec 2026 10:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761556;
	bh=ZgxVdjjz80tbzgT1g8e1ky/7k0ys0l38sR1s1iCNw8w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=b5irFvh+4j6ERlCgZ8h+v1bQZztzobsa57lRtLwmQGuMmcTBU/f90kb4S6u93Mugh
	 bc8VHVj4EomQHHK5bu+oBSD3SjKiTAyrftSthNTv4RvHVn2zc0heFHrW106xnvEx3m
	 z6Jfia9mlglsMj088hxnmIz+XH21I9beRnblZbwNOz5Y/R4SeMUuyXsO3wOs+9lhFK
	 rn/Dkg4mPW+EKiBe+mfk7mbMXErQm8DQAvUgwL5k5Fd4uWgzWGDOqFtGbae9LUr+Jy
	 2h4ZQ4ZTqPZ9Okd2U7YvlqjcYHfobYXXBlGyrMeihhOHjyCbF1p2RjvvEXbi5VhlF2
	 +zdwCtHO/pBAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A6D455C47;
	Sun, 20 Dec 2026 10:12:35 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/6] ceph: fix fragtree rebuilds that drop delegated
 dirfrags
Date: Sun, 20 Dec 2026 11:12:26 +0100
Message-Id: <20261220-ceph-fragtree-leaf-v1-0-4e07e45bd766@clyso.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQRAjWq4iLSfzTjkgtk7YUS
 u9u1OW3eG+nAlMUujY7GVYt+h4r3KmhNMjYg/VRTb71wXnXccI0cDbpZwP4BcnsJOZ4kXNIEqi
 GkyHr9pve7n+XJT6R5u+JjuMDWPwQinYAAAA=
X-Change-ID: 20261219-ceph-fragtree-leaf-1abfb8a36ca6
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797761553; l=2670;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=xwflPkAV0nPPrYVqoZaY5+OOd5AXCUva+AuugEZwcsI=;
 b=GnERyubRQKFZdKxrXdGjXju/6XcYLjl1a4EkpZnoggTjiVWbNsdIwVkUUrIKf3K5Ei6No4h4X
 5yn/hVajUZcA37C6w3prWFmpWzHmGKImZtPoJmqQEZAKNOHLXUsj2PY
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A kernel client keeps sending lookups for a directory spread over
several MDSs to the directory's auth MDS, which forwards each one,
when the directory's fragtree is uneven.  This was seen in the
CephFS qa test test_dist_tree_lookups_not_forwarded: the fragtree
was "*^3 001*^3 100*^3 111*^3", and about 435 of every ~1500 lookups
were forwarded in each pass over the directory.

Two bugs combine.  i_fragtree_nsplits is not initialized when the
inode is allocated, so on a kernel without init_on_alloc it can start
non-zero, never match the split count the MDS sends, and every reply
rebuilds the fragtree (patch 1).  The rebuild then deletes a leaf
unless it is a child of the split handled just before it.  In an
uneven tree that is often not the leaf's parent, so the leaves that
record a delegated dirfrag's auth MDS are lost (patch 4).

The fix for the rebuild walks the fragtree once per cached leaf, so
patches 2 and 3 first make that walk safe and cheap for any split the
MDS sends.  A split whose width wraps the "bits + split_by > 24"
check is accepted and makes every walk loop forever under
i_fragtree_mutex (patch 2).  The walk tries every child of a split in
turn, up to 16M for a split by 24; the child is computed directly
instead (patch 3).

Patch 5 fixes the same kind of gap as patch 1, found while checking
the other fields of a new inode: the directory stats and the layout
of the ".snap" inode, which is never filled from an MDS reply, keep
the values of the inode that used the slab object before, yet
getattr, the LSSNAP reply buffer sizing and the ceph.dir.* vxattrs
read them.

Patch 6 fixes the check that keeps the cached fragtree: it compares
only the number of splits and one split picked at random, so a
fragment merged and another one split, or split again by another
width, is missed and the stale tree stays until a reply carries a
dirfrag.  Every split is compared now.

---
Xiubo Li (6):
      ceph: initialize i_fragtree_nsplits when allocating an inode
      ceph: reject fragtree splits whose width wraps the depth check
      ceph: compute the child frag directly in __ceph_choose_frag()
      ceph: keep delegated dirfrag leaves when rebuilding the fragtree
      ceph: initialize the stats and layout of a new inode
      ceph: check every split before keeping the cached fragtree

 fs/ceph/inode.c | 122 +++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 82 insertions(+), 40 deletions(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261219-ceph-fragtree-leaf-1abfb8a36ca6

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


