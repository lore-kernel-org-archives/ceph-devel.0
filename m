Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705245;
	b=KlMkxlC782tcXXxtx90Eg0RAnQncfofJaZz1wlSVAWy9I7NdsfM2gDssQb8HQwlHFb36
	 B28Cz2jBSRGcPtj+zsrMzM7RVpYx56dMUb6Zi/RSZ79oGNW8gBI+73U1dKKZqONhmspNV
	 YOZTrdH5Ck+s0M5XrO7vCeC6pkAw6Agl5+G862xG+V2s8eR5nuQbVwm06Rtg0t8Q8vvpY
	 26g2pJzEV0GXiDdzgDl28NmF/0KS69NTBWwx6johhJPaW5RY27/QtLGTL0FGMh1D0VSJG
	 kZR0FI5gd8epKKjnpyRlaLUuUq+Burgd5cYnjl6f7gcWuX4kV/lmXBGwhVLNt3Z8izQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705245;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T6FaNkPEzWxHVJ+FY6NUb/WVZ/kzLxoTUkVOsDjxC6E=;
	b=mldTB/khxuz74OTcvZEMmHzFDK7LFwO+f/JmolT4AVSN3PNV5MfpqpXMtATUAqkMoNmN
	 CgrTp/E39v+M7rXnqC0eECZ9SB6qOApJqcTsh/8WvWJmlW0EEh3N+XN3aigqs46RnP2ro
	 31mXpkZSjJrwPpgvBXEAuy+OAqc6tWK0qzw6wGopZEtK4GecL2i/uNtBjwjDjZoFn8+z6
	 avIw1Jf/nleL0g+L4Lv4Lshbc7oqFvMDxxim1ecpRYUUHOarW989ofznfy9jWvjhdqyri
	 Tne/My1X7QZZdFJAi6X8KNiJ5DOuLJXVcXkeWfzI+OdCVAkUtlTbxmLWk8UB5/OtrSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtjSWzPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77122606A6BD;
	Thu, 31 Dec 2026 08:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtjSWzPb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705245;
	b=Y7wOB19BsRPovL9CBKwdY0v3h2Bf8dPUAVmRbzyNU2x/9MStP6R6njst+CPLKOLDb42s
	 2IgTAe55twCRYMDqMOd/70iteRR1U0+uGnuoysDQb7wwRCo4n0NQE8yEMwubgd5F/EUXz
	 eznMB3OgPrYk6bljJ9/VPAvinWkWsLZ5HzaJ2bfMC1aqGYsRkKs1QQa59rALMBdSj9MOT
	 9l9ZaZfMvJu1E43lTbp1tDTNwT5TZS/Bgtm4hd/anOChyq92Sy1FxOZToQFL8ISwC3E7E
	 Y9q4f3FZBEyET8JyS2L0I6CxXsvRyNTpE5NVAe/CXdfLq0AWNvdEJXZZU7/r+h7ug1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705245;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T6FaNkPEzWxHVJ+FY6NUb/WVZ/kzLxoTUkVOsDjxC6E=;
	b=p9YYnd1rzZt9M07NhfpsG0wZJgrF/KN4TUKrZMsSliLVxvcLsvlbHS3tpKc6nV5V3ZKj
	 spPZPCcjc18ZRMZxcgGrZE7yoN21GYur+Uqrk9fjvF1+ccCr0zYfXD03Dt9TXJ9/SXY9h
	 rL3jCGt7S3IzhzHKB+BD39mjPh8XiffrQlJLZTNX+1frl/YgHe07jHfeBfpmtyOOdCOm2
	 oT3F5FTtpSZcgKFjegGB70eO/AkdPgsq2W6yeILzbuhOqeEhXFQ4F2v6iEA4t6H2idEgm
	 8GnQfrZj4z6i8LstYzhpv0vPGu5AUjrrlToz+98ZNEOa9rafIHwgfMaDse25qIsdCWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 630451F000DA;
	Thu, 31 Dec 2026 08:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705245;
	bh=T6FaNkPEzWxHVJ+FY6NUb/WVZ/kzLxoTUkVOsDjxC6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dtjSWzPbFqsuI6RR9iLyGVjXP/jSltxF82ffB7PtMkkX6bdpVNdv5IuMwXQ0v2eZt
	 5J/1fTfXywm61pgI8VXxdh7CvvNpkO9fIbviJoPeHXm5ftHIxIo6bAwxmNec86PK5c
	 YYZ9V5d5lC5+aok9FtrNNJlrglBFSWj6CLBtA89rCEz0RyZUH9GTyfQC1D9l072vzN
	 jgu0+ot7TIOFmET2i8zzr4r/7iXH/qu9Wl+YQtRi5LYMGWyuiYgciGT1zFl08jPN6P
	 lBqQMY364y3j/59175TeJi8GgBLZ0eh6Gn3H1j1M32VcxszOoEq/Do7bILen6v0Q4E
	 L6GtMEiUGrF1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E715858DD7;
	Thu, 31 Dec 2026 08:20:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 09:20:35 +0100
Subject: [PATCH 06/11] ceph: check permissions in RCU path walk mode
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
Message-Id: <20261231-ceph-scalability-v1-6-75fc86bb7c08@clyso.com>
References: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
In-Reply-To: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=5497;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=kljlfKKF/Jg0P4gaRCr8mC/eFkFgyiLqhBqovRXwwSc=;
 b=mzelgOWoQLTYPMQnOqD/dQU/yCL9tBrdfOU6/Ny3mOZxImSnLwLarkj1xKP2SldnW/IKnYLpY
 EWigmb+fuAAA4eS16gzwjcHIYR2D9byHwFylNLoUw6GfNUTP9njZ6BB
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_permission() returns -ECHILD for MAY_NOT_BLOCK, so that no path walk
on CephFS gets past its first directory in RCU mode, although
ceph_d_revalidate() can handle it: each walk starts over in ref mode and
takes and drops a reference to every dentry on the way.  Threads that
work below one directory all change the lockref of that dentry and its
parents.

With AUTH_SHARED, which is what the ref walk asks for as well,
generic_permission() can check the mode, the owner and a cached ACL in
RCU mode: it returns -ECHILD itself if it would need an ACL that is not
cached.  Do that, and return -ECHILD only if the cap is missing.
ceph_caps_issued_mask_metric() moves to caps.c for that, and takes
i_ceph_lock itself.

The check needs the inode, which is freed after a grace period, and fsc
and mdsc, which ceph_kill_sb() frees after bdi_unregister() has waited
for one.

ceph_d_revalidate() is now called in RCU mode for each component.  Do not
print the dentry's offset in its debug message: ceph_d_release() may have
cleared d_fsdata already.

28 threads, latency in us, median of 5 runs, release kernel, cluster of
three OSDs and one MDS in the same VM; "before" has the patches up to the
previous one:

                    kops/s    p50   p90   p95   p99 p99.9 p99.99    max
stat         before    670   43.5  57.9  60.4  66.6  73.7    127    399
             after     842   33.8  49.2  51.2  55.8  67.6   99.3    324
stat, deep   before    606   46.1  61.4  66.6  76.8  93.2    123    615
             after     812   34.8  49.2  52.2  58.4  70.7   95.2    472
open, own    before    395   71.7  90.1  95.2   104   116    176   1096
             after     539   51.2  68.6  73.7  78.8  88.1    152    472
open, shared before    386   73.7  91.1  96.3   105   115    166    368
             after     516   55.3  71.7  75.8  80.9  87.0    152    302

"stat" and "own" are of one file per thread, each in its own directory
below a common one, "deep" of files in one directory five levels down,
"shared" of files in one directory.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c  | 25 +++++++++++++++++++++++++
 fs/ceph/dir.c   |  3 +--
 fs/ceph/inode.c | 15 +++++++++++++--
 fs/ceph/super.h | 12 +++---------
 4 files changed, 42 insertions(+), 13 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 60c6dacde55d..634c2a3e2ebc 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1066,6 +1066,31 @@ int __ceph_caps_issued_mask_metric(struct ceph_inode_info *ci, int mask,
 	return r;
 }
 
+int ceph_caps_issued_mask_metric(struct ceph_inode_info *ci, int mask,
+				 int touch)
+{
+	int r;
+
+	spin_lock(&ci->i_ceph_lock);
+	r = __ceph_caps_issued_mask_metric(ci, mask, touch);
+	spin_unlock(&ci->i_ceph_lock);
+	return r;
+}
+
+/* Like the above with touch set, but only count a hit, not a miss. */
+bool ceph_caps_issued_mask_hit(struct ceph_inode_info *ci, int mask)
+{
+	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(&ci->netfs.inode);
+	bool hit;
+
+	spin_lock(&ci->i_ceph_lock);
+	hit = __ceph_caps_issued_mask(ci, mask, 1);
+	spin_unlock(&ci->i_ceph_lock);
+	if (hit)
+		ceph_update_cap_hit(&fsc->mdsc->metric);
+	return hit;
+}
+
 /*
  * Return true if mask caps are currently being revoked by an MDS.
  */
diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 4a6eed65a8e3..7d4e7794e18d 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -2063,8 +2063,7 @@ static int ceph_d_revalidate(struct inode *dir, const struct qstr *name,
 
 	inode = d_inode_rcu(dentry);
 
-	doutc(cl, "%p '%pd' inode %p offset 0x%llx nokey %d\n",
-	      dentry, dentry, inode, ceph_dentry(dentry)->offset,
+	doutc(cl, "%p '%pd' inode %p nokey %d\n", dentry, dentry, inode,
 	      !!(dentry->d_flags & DCACHE_NOKEY_NAME));
 
 	mdsc = ceph_sb_to_fs_client(dir->i_sb)->mdsc;
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index cdb4622bd463..4f6592659dfe 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3223,8 +3223,19 @@ int ceph_permission(const struct mnt_idmap *idmap, struct inode *inode,
 {
 	int err;
 
-	if (mask & MAY_NOT_BLOCK)
-		return -ECHILD;
+	if (mask & MAY_NOT_BLOCK) {
+		/*
+		 * RCU path walk: the inode may be going away, but it and
+		 * the mds client stay until the end of the grace period.
+		 * Without the cap the walk starts over in ref mode, which
+		 * then counts the miss.
+		 */
+		if (ceph_snap(inode) != CEPH_SNAPDIR &&
+		    !ceph_caps_issued_mask_hit(ceph_inode(inode),
+					       CEPH_CAP_AUTH_SHARED))
+			return -ECHILD;
+		return generic_permission(idmap, inode, mask);
+	}
 
 	err = ceph_do_getattr(inode, CEPH_CAP_AUTH_SHARED, false);
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index f0890218b39b..266dadaa200e 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -921,15 +921,9 @@ static inline int ceph_caps_issued(struct ceph_inode_info *ci)
 	return issued;
 }
 
-static inline int ceph_caps_issued_mask_metric(struct ceph_inode_info *ci,
-					       int mask, int touch)
-{
-	int r;
-	spin_lock(&ci->i_ceph_lock);
-	r = __ceph_caps_issued_mask_metric(ci, mask, touch);
-	spin_unlock(&ci->i_ceph_lock);
-	return r;
-}
+int ceph_caps_issued_mask_metric(struct ceph_inode_info *ci, int mask,
+				 int touch);
+bool ceph_caps_issued_mask_hit(struct ceph_inode_info *ci, int mask);
 
 static inline int __ceph_caps_dirty(struct ceph_inode_info *ci)
 {

-- 
2.53.0


