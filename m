Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705246;
	b=QxsBCD/psiK8WtCQuoO2MYWJ+2uKJoFmZBxGs7/nxmIPEhQ2gIixT/zcqNzir6O7Q82m
	 0u5nlfbkzUQJoihjIG3g5YE7XpMmp+UZ8RNP+DhdHbUbWn+3Rp4OG55byXr0FJQeCOLQo
	 Y3cT0C8DsOXY0rd5prkmyLVzuH/4JCjNXA3KrNat3PKJCuGTAgAKf5v8zvEIzWeg0W9P+
	 MRL99ibRDMYuWwl19XFd/CHCp5W7xjP2pQK1H6SbpyzV0nGlgSTNneaS8QPsvp4qAHZ7M
	 C2jFIjMzsH/QmCqg9Ft0BJtHW1YlxOiOYxQnjkZZyu57OBz3P/IkNb91uOHYe5uKbkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705246;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zFPVEWUaJr43IUw7u95iJuIBbHlFA0RRAlXb8lcwJSo=;
	b=FnhW2+XQtWE/1sfIG5d1GYQ4iHoP+i9GIRkx/K+Do/g37LMVHIQ502GDtnlPV69AoWhX
	 XnSRvly4HMgGPNtjUSzN6qTC0QPGNU/OMRjx2zOv2orsuVTh7t1wF7W4vG8/nL8lul/oH
	 zGM7uPJ4IfSCU/iKvvw39xxciKj3pSk36RTAPVH0fEPw1LKshBf4xw9XfkvcK/wu+gB46
	 QTXS8ZwgjJGPIurRhxeDew4EU1G8dM7hZzkbYjkHKlHSwsJcCO+88c/LM4Wk+9jXK9+1B
	 7vsFv3g5dBnpq9OtRGWfUhr/wKbw09XwL967yIE0AYFb7JrovVJXajQIMrhym8v/VJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKzD8DoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA8A60A2626;
	Thu, 31 Dec 2026 08:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKzD8DoP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705246;
	b=n+zSl1mo7jkGC3vc5upLJvMaWeNImXGjLekAVR54qz5rafBoqsMXZZ6U61VpMu0Bit9O
	 kl2Zk26a/5Sa2GpR6T4ccZ2nXGMzbqmTYKwpcL79zOeZexcDhg0E4obboJKlOpJUeTY1Y
	 PjUSQei2EMDVRWEqiK5/NfIblyyBzJciqyICwQqdxAI5e9dZZCFbW5MDKlbeVSn9ndjDC
	 8N3t8KlylCzwdDk8Xk/0HTYKKIkESXAsKiB367JgkkNeeWdIe8OGMblCaIe8CcFy1N+B3
	 kX05MmcQGnQrCFfRs1cVYfdRTh8XbeQKJ87M77HHI2+JwTSuEobIAgojMhD9x5i2jew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705246;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zFPVEWUaJr43IUw7u95iJuIBbHlFA0RRAlXb8lcwJSo=;
	b=xXcQ4WJvZfHcbPAxpAb92BerCxj2RBRY8yD3LU1UprZBS+rtZuELD/qAv4KxWuPLxGxt
	 Wpd69AQkCMO0ZF0Xd4Wzi99G6wPgEp0YdpdHVIYNm3GwgTjdSKmNpHunOWEIB04eubnS3
	 fklo0wYQCKrB8UZpGO5wnC6iFSzkPQoqXxsHTqgeFvl0bOP0+Ef+4Vw1fgRmPH7lZG39B
	 sk/xMFk7V0JFWUGaAx2vutDQ0BPrU10mQk1qsxf84DCgU/OTK7HS+8fFxiA60msqcHkrX
	 94vKyefB35xf9bivmGUDkI1XMC5csGpEFGShpmT6ARzzMFAbwORrBoHS1TFXWcdfD0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7904E1F000DB;
	Thu, 31 Dec 2026 08:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705246;
	bh=zFPVEWUaJr43IUw7u95iJuIBbHlFA0RRAlXb8lcwJSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HKzD8DoPRRtXXwEL2VQeBVrM3CgYncvvP/7H8ErKLXp7z4jfsFem9MhUp57AfyF92
	 gI7FT31y6mAVYpfk2nZf28ZbXhzkLnKPD6Uh/GazqWucR5HEyoBIqJJ6pgoGwHGJvz
	 E0+PQrPDxpXc5VoWa4iXdPhM8BTqGPmC/PqBmE8Y1Jyaud4LGJa3DMQU5Cbc7wpmo2
	 5kpkR9KXg2WGMi01xDnXVwk+jM9PSWnwRXOCiqlePVrUxHD/qwKBecpuDTSrmUGMpi
	 AL71/TLlXnfsAH0mrh8NpSZ+G2eza1B6710wPpQ7mnzkStpug4nobmLGQBjakBPlus
	 m0uhhZIm6E0Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08DB158DE4;
	Thu, 31 Dec 2026 08:20:45 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 09:20:39 +0100
Subject: [PATCH 10/11] ceph: do not requeue an inode for the time it is
 already queued for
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
Message-Id: <20261231-ceph-scalability-v1-10-75fc86bb7c08@clyso.com>
References: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
In-Reply-To: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=3414;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=R0uesMVNW833N5JwLds6OYb+iimTrlJkUKdGwbEvPqY=;
 b=T/axDnw6/Zkqe9ibMUsrOu5AHZVmSa6rpnxb9xm3abkm6exCpELgcnfCcUNtuGpZFFFYPmf0o
 5Xhsq5NGHERBpZ4ccgFRbdg0Hg6OWmVEIl2vDfi9SyN8Ybg2+4Ia8c5
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Every buffered write marks the caps dirty, and that moves the inode to
the end of mdsc->cap_delay_list under mdsc->cap_delay_lock, a lock of the
whole mount.

The time an inode is queued for is rounded to a full second, so nearly
all of these moves put it back with the time it had.  Leave it where it
is then.  An inode with CEPH_I_FLUSH or CEPH_I_DELAY_FIXED goes the old
way, and so do all if caps_wanted_delay_min is so close to
caps_wanted_delay_max that the inode could be on cap_idle_delay_list with
that time.

Cached 4 KiB writes, one file per thread, 28 threads,
latency in us, median of 5 runs, release kernel, cluster of three OSDs
and one MDS in the same VM; "before" has the patches up to the
previous one:

                    kops/s    p50   p90   p95   p99 p99.9 p99.99    max
write, own   before   2012   14.8  16.0  16.6  20.7  22.8   55.3    498
             after    7915   3.33  4.93  5.57  7.36  10.5   12.7    988

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index c63f6689f38a..8676f7f69ff6 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -495,14 +495,19 @@ static void __insert_cap_node(struct ceph_inode_info *ci,
  * (re)set cap hold timeouts, which control the delayed release
  * of unused caps back to the MDS.  Should be called on cap use.
  */
+static unsigned long __cap_hold_max(struct ceph_mds_client *mdsc)
+{
+	struct ceph_mount_options *opt = mdsc->fsc->mount_options;
+
+	return round_jiffies(jiffies + opt->caps_wanted_delay_max * HZ);
+}
+
 static void __cap_set_timeouts(struct ceph_mds_client *mdsc,
 			       struct ceph_inode_info *ci)
 {
 	struct inode *inode = &ci->netfs.inode;
-	struct ceph_mount_options *opt = mdsc->fsc->mount_options;
 
-	ci->i_hold_caps_max = round_jiffies(jiffies +
-					    opt->caps_wanted_delay_max * HZ);
+	ci->i_hold_caps_max = __cap_hold_max(mdsc);
 	doutc(mdsc->fsc->client, "%p %llx.%llx %lu\n", inode,
 	      ceph_vinop(inode), ci->i_hold_caps_max - jiffies);
 }
@@ -520,11 +525,27 @@ static void __cap_set_timeouts(struct ceph_mds_client *mdsc,
 static void __cap_delay_requeue(struct ceph_mds_client *mdsc,
 				struct ceph_inode_info *ci)
 {
+	struct ceph_mount_options *opt = mdsc->fsc->mount_options;
 	struct inode *inode = &ci->netfs.inode;
 
 	doutc(mdsc->fsc->client, "%p %llx.%llx flags 0x%lx at %lu\n",
 	      inode, ceph_vinop(inode), ci->i_ceph_flags,
 	      ci->i_hold_caps_max);
+
+	/*
+	 * Every write comes here, but the time is rounded to a second: do
+	 * not take the lock of the whole mount to queue the inode again for
+	 * the time it has.  Only the works that go on to check its caps take
+	 * it off the list without i_ceph_lock, and they need that lock next,
+	 * so they see what the caller changed.  With delays that far apart, an
+	 * inode on cap_idle_delay_list never has that time.
+	 */
+	if (opt->caps_wanted_delay_max > opt->caps_wanted_delay_min + 1 &&
+	    !(ci->i_ceph_flags & (CEPH_I_FLUSH | CEPH_I_DELAY_FIXED)) &&
+	    !list_empty_careful(&ci->i_cap_delay_list) &&
+	    ci->i_hold_caps_max == __cap_hold_max(mdsc))
+		return;
+
 	if (!mdsc->stopping) {
 		spin_lock(&mdsc->cap_delay_lock);
 		if (!list_empty(&ci->i_cap_delay_list)) {

-- 
2.53.0


