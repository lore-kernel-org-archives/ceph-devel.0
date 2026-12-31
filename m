Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705243;
	b=VtVPKiROpXNEH0zVw25se0fsOkAMyrvI94ZQdeORrq9EPNagUXq01ea8i+1+1RN+7PbH
	 C1wmCiNWWDoA6NmIi2V1rIwQIO6cngOwycOj3YbbA18qVu81c/Ww96cVPo016PZqs8DAB
	 9PxvWVnpkrVHq8GDNODeWppPeIwRGbmDFDhsKZ1DHMdIYRkBU4RoWZ/QJBJULdJJiQxXm
	 JfsKtD0sGZCepkRgsjaPuICuleTqtg+Ghv5vtEMn080nCSwMBmgS9GGyLzJCJPfrubzMN
	 R5lGbD4f2SPqJlepP3bgngVvPrklUecy1szoO/TMqy5/TZH1432JE/XkLp5E3IsOdUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705243;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=52YZNpNxst026rsOG6tjWlQ4EmSAORUalBmOWweOD5U=;
	b=MIVBExEAcPFwVm7Zfe5jyS1fmsKt/ghA8ayxg8VUbPlf47h+o50WlDGrJKhYeej0WP1M
	 2jYZYpemDqiHdHMgu5McuCjMnZP65gcXaGdm0wJ+FxjM40ulrXCxPEmqX1h/Zp8QCIG0N
	 qMm2mLkS/+48TH/UIKNMuT63cPa34Od6fpp4DLeSOAxZ+Gwsct2xvHTJqJf7agtlmmrZs
	 TPOeqRMjHVxIDfst7iEcLYoTl8QMCVAzc/QCMFzyLHYyWU3BAgiSCNaIi7yCw1uLpmFny
	 pR/QQsmeBnixXVelVkgDj+PhfSMzeaJAUJ7rIAxmtKXavXrYCFwj0xuz6i+qid+VyTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEiydxEe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD47606A68B;
	Thu, 31 Dec 2026 08:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEiydxEe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705243;
	b=zGHFY56i/iDzd2svxQ6/CXZAJrceAIDuHTnV6c+4uwKEgURGRB80e7xXTPgZsdcakt7c
	 BDnVcXmZ8qg3gLE/dmwCHI0sC94RuwARCJ7DiAeRWmWz63ADUh9/LPjOdnh79PU+mvvKP
	 QrI60eh/rG+Z4kaC9y20FAdHM8rwWu6DEuuID6qzlVtbS3PWzhENnqoJudeNghJAMT4Ew
	 0w+o3BajjsF69K/2Mgjkg4sb7NZQ3IRIJX/VnQT0EQEdPaMnf0xE6vmltB6+8KtHuW4Al
	 M7wygfVX1VP3ZUhp2eDvIefP8Yv4iiNzBvh/gMBVfIMD/+mPgNcrFXdlN9cGo5imBCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705243;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=52YZNpNxst026rsOG6tjWlQ4EmSAORUalBmOWweOD5U=;
	b=XAWawIvBfNLufj2MnoKSY0n1T1ulbii5EauHEopnawOlqJmC8TGS4ZwzFFZpomXGh/pf
	 71gCB5uxD0N/Ve1KtdbvkMaIcpg3fvzguoNfrU0uUn0HfxiaIhuHZvOXf9Hj3aVWG4ydA
	 GOmtfXc3Vst3pds0u0aOOyBAkBspNc4xwR9q4k71DMayfm8UMH3qFIwiRhj0d0vEjZY7i
	 EeltDdYW2frcxPLzzrA9Sw1d30mzsYz0zI3bV6PO/6Nl8diGaUKUpV+1fOWvey/XSPS5F
	 DJE6nWDxfoofdTzDo3/XsgDcAVeKNKh7Ed62e0jT1DeI0vsaHGe4/6RSopUTAEp9PXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16D2B1F00934;
	Thu, 31 Dec 2026 08:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705243;
	bh=52YZNpNxst026rsOG6tjWlQ4EmSAORUalBmOWweOD5U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aEiydxEeaHvX17x3d1F8QBjfRrqafNyIIyMEsmQNqT0ixFt4NbIpRtD5HSZjQWbaM
	 pq1AljKvQmRk0IwsfgzxfehGX9NAJLqDKAQeppOmRQfiZXi8YXFch2Wl9PhwvJkfXe
	 eZo51ZlgsSau2DK4K8osiBDhYKd32gMdt6WjjmRA2FhVwqqv3eVmVW3PV5VSNwYb1C
	 Q1SNWJ6LcxIzq6EMCLeOBxleyvc9efVM2mFw4N5J891kmWwvaUznBIXSS/RSVavuTa
	 EHX82IgXcSX2BWR7ehmQO3PRjj8huiVIE5yBeJ3GFO7LnO/YEc3WoPQQlI+vhpvOPj
	 s5imS/p20czcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9777C58DA5;
	Thu, 31 Dec 2026 08:20:42 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 09:20:30 +0100
Subject: [PATCH 01/11] ceph: do not take i_ceph_lock to look at
 CEPH_I_ODIRECT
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
Message-Id: <20261231-ceph-scalability-v1-1-75fc86bb7c08@clyso.com>
References: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
In-Reply-To: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=3809;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=06N11D/p39CB1ZxTnBuS+pXnEbFQ8MnTVevJjgxH+QY=;
 b=QbAhBazGHsWDv0K4CRWycYirQ6th8PXKmFPsC2bKZL7gKUb3Fen1H2+wY44pG/UyO5IzfrT4y
 YH8E3Sol4rqBscQT4TL+eY1soIyZeMtlJEy9oJ7ESJEYkoj1YU8z9gE
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph_start_io_read() and ceph_start_io_direct() take i_ceph_lock just to
read CEPH_I_ODIRECT, on every read and every direct I/O.  All readers of
one file pass the lock around for it, on top of the two times they take
it to get and put their cap references.

The bit only changes in ceph_block_o_direct() and ceph_block_buffered(),
with i_rwsem held exclusively, and everybody who looks at it holds
i_rwsem at least shared.  So i_rwsem alone keeps it stable and orders the
accesses, and as i_ceph_flags is only changed with atomic bitops, the
other bits do not need the lock either.  Drop the lock and the barriers
in all four places.

Cached and direct 4 KiB reads, 28 threads,
latency in us, median of 5 runs, release kernel, cluster of three OSDs
and one MDS in the same VM; "before" has the patches up to the
previous one:

                    kops/s    p50   p90   p95   p99 p99.9 p99.99    max
read, shared before    748   34.8  49.7  58.4  63.5  68.6    113    344
             after     885   31.2  45.6  47.1  50.2  53.8   90.1    302
read, own    before  18697   1.47  1.55  1.58  1.66  9.34   10.6    351
             after   18854   1.46  1.54  1.57  1.68  9.34   10.6    402
direct read  before   62.5    422   631   696   860  1262  23593  23692
             after    62.1    422   631   696   860  1245  24117  24273

"shared" is one file for all threads, "own" and the direct reads are of
one file per thread.  Only the first one changes by more than the runs
differ among themselves.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/io.c | 28 ++++------------------------
 1 file changed, 4 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/io.c b/fs/ceph/io.c
index 2d10f49c93a9..4b3e57804376 100644
--- a/fs/ceph/io.c
+++ b/fs/ceph/io.c
@@ -25,16 +25,10 @@ static void ceph_block_o_direct(struct ceph_inode_info *ci, struct inode *inode)
 
 	lockdep_assert_held_write(&inode->i_rwsem);
 
-	spin_lock(&ci->i_ceph_lock);
-	/* ensure that bit state is consistent */
-	smp_mb__before_atomic();
+	/* only changes with i_rwsem held exclusively */
 	is_odirect = READ_ONCE(ci->i_ceph_flags) & CEPH_I_ODIRECT;
-	if (is_odirect) {
+	if (is_odirect)
 		clear_bit(CEPH_I_ODIRECT_BIT, &ci->i_ceph_flags);
-		/* ensure modified bit is visible */
-		smp_mb__after_atomic();
-	}
-	spin_unlock(&ci->i_ceph_lock);
 
 	if (is_odirect)
 		inode_dio_wait(inode);
@@ -67,11 +61,7 @@ int ceph_start_io_read(struct inode *inode)
 	if (err)
 		return err;
 
-	spin_lock(&ci->i_ceph_lock);
-	/* ensure that bit state is consistent */
-	smp_mb__before_atomic();
 	is_odirect = READ_ONCE(ci->i_ceph_flags) & CEPH_I_ODIRECT;
-	spin_unlock(&ci->i_ceph_lock);
 	if (!is_odirect)
 		return 0;
 	up_read(&inode->i_rwsem);
@@ -135,16 +125,10 @@ static void ceph_block_buffered(struct ceph_inode_info *ci, struct inode *inode)
 
 	lockdep_assert_held_write(&inode->i_rwsem);
 
-	spin_lock(&ci->i_ceph_lock);
-	/* ensure that bit state is consistent */
-	smp_mb__before_atomic();
+	/* only changes with i_rwsem held exclusively */
 	is_odirect = READ_ONCE(ci->i_ceph_flags) & CEPH_I_ODIRECT;
-	if (!is_odirect) {
+	if (!is_odirect)
 		set_bit(CEPH_I_ODIRECT_BIT, &ci->i_ceph_flags);
-		/* ensure modified bit is visible */
-		smp_mb__after_atomic();
-	}
-	spin_unlock(&ci->i_ceph_lock);
 
 	if (!is_odirect) {
 		/* FIXME: unmap_mapping_range? */
@@ -179,11 +163,7 @@ int ceph_start_io_direct(struct inode *inode)
 	if (err)
 		return err;
 
-	spin_lock(&ci->i_ceph_lock);
-	/* ensure that bit state is consistent */
-	smp_mb__before_atomic();
 	is_odirect = READ_ONCE(ci->i_ceph_flags) & CEPH_I_ODIRECT;
-	spin_unlock(&ci->i_ceph_lock);
 	if (is_odirect)
 		return 0;
 	up_read(&inode->i_rwsem);

-- 
2.53.0


