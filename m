Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705245;
	b=1jJ/vonSIbXU41EzcxD/kn4CJBe3mmWVNbklXCTSN5KZKBgGDxaa62lOTkcNUGOTGue5
	 tA8hjUvZWe+EoGxASNGgyDi0hIvvKU5G8NckJK/uxFnQkoz5lzzPqGso2VGgT3FfqVlUW
	 vkuCtLZX6BZXLKAtRzrtJvrFwlHKOcCjiw0fh2aa4dzB0r72nm57OiIK9PPji8mfByVj/
	 awMaLb0mjXXlfD2A1M957g4IG9Aec7ndRBgWX2e+dv2wOofD9bi1RDMfCqjJM1l9lMuAB
	 5TMiok682gJhoWr0hmqZ115scWHGkZA2uStDdYsIZc+pEo5Sn6m5XjavDfk2XZemLRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705245;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ou171bFnaezpMx9oAXDuJ7CHPPIvTLIlsyeQ0D/SCc=;
	b=R60I1J46cWk9CJI0UDYob3h+KCYVEu8GHF6yoG3bU8C8P2rtGwrMYPJ2xY51iggoScRq
	 O+Y8Xjg1PgNUPavIOsec4RTp04k9OPfoAtpIcUgUjncLsZ92qxIx19QyUI5IXa3W4Tal0
	 zMBkPv5xR7/yWuAGnxE2Q0mAcNfZHmoZYaaC6h0zuQq6tSLZnblNkq73LiJiJ23w0mF2b
	 LWDFBcIQ+gsq0py8vvl0uAHLOcjs3T+hR5XBOMerZ4vVTNyrsNCswv0jtSzHEtUXmb+tf
	 1ZO2AN3MSQrKUnz3GIRCtKIMBFulPKNo3KWwe+KfH6Wt9+AhOxyDysHlpILiG4I/z7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaGIXs1j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613F8606A6BB;
	Thu, 31 Dec 2026 08:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaGIXs1j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705245;
	b=kMXz7JXHf7QAqGI0WyghljUkJbvNRDrm44hyj8jvZH5WfChZ+3E98GZKc+tJpJWwDvFw
	 xN4r9Frz82LgUmOBlK3fH1FW3f2ZfUqjwN/ZeCIKApAV71uq2HMICbBWMiIZGDrmMk2qQ
	 KQ/luyWtgBG/as+G17ZGRnQi0tVUWZnq6RGQK5+/rfB/nZbLGRmsAuOeuzPzV6lajbPwk
	 CiZ5DeCEw/t6wJAwW63EJBCy+q5Li8BjhZdj80MxldvIovC6aJpOL9/otG5wdksZKHw8i
	 en2ZxOJDI3mRncdqvo0LSRL9xEv2n0IlLaacXqv35OfOW8/mvpoqweecLq0eVL5czhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705245;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ou171bFnaezpMx9oAXDuJ7CHPPIvTLIlsyeQ0D/SCc=;
	b=E548Ccjf0uXQ2TBgVs77clCm43290bcD/b48mEyT+PbV/3hx4JmRSDBjaD0Sc4KuhV3H
	 zm/ZFcdM1DT95eTr+31DGzxNiHCitlJk2c0YV+ykDwt/N3V2URJbEfXG9Z/AGTnFInWHI
	 HQ1YuVXgsDwYQkF/FVrZdPoRLNfWlHv4omwNVakZVbgN/JT5fz/smnVBy3r//sNmjm9wE
	 Tp/tdmoUjpPQjK7/Rm+LhI6ELclL5HRSkSXxMSRDlgRXHGEGUbnPFahA4fRyeu6/orEsf
	 VL1laK+wTC0o9Jc3SWbJvFwvTxE76okwIPHsx5KWcd0L9mz3PAEIZZwDC0kqcye/zyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26F631F00934;
	Thu, 31 Dec 2026 08:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705245;
	bh=7ou171bFnaezpMx9oAXDuJ7CHPPIvTLIlsyeQ0D/SCc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kaGIXs1jQSstvNWLg21I1BvzMP37pNy75MTs2PVZUoxprxw93CAvtxrnzs/vlCxg5
	 Q8ezx3QPun6hVZCh7CUntOsDBJdGGmw/qDLbbv+OIRGsWK28uFhvpj4vr/ssmT4mkF
	 UwOq5jkkoJNQmrJVSguhPpCoc6o1BOs7LSIM2mtYrqh2n2nKLOjOFAYyuBza2GPkXw
	 xCXBhf0ARilGXygiUiTEEcXft4EoEdMq3omuOSu6gePo/qSvhAYvBF7HBNcGRKpLEo
	 J7HnIjPoqyZP57wwry2LHpOtL7YBigYkndYzi+6cTF0qSCZjZ5O7Jx7aL1mtvLYVpv
	 gGQEWXOnRi9gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7F2A58DD3;
	Thu, 31 Dec 2026 08:20:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 09:20:34 +0100
Subject: [PATCH 05/11] ceph: keep the writeback counters off read-mostly
 cache lines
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
Message-Id: <20261231-ceph-scalability-v1-5-75fc86bb7c08@clyso.com>
References: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
In-Reply-To: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=2673;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=0eXDoRfOoEjQBFlzqODpwwD4CMktyImeU68JT019KYc=;
 b=b4u0mmvmnEhjehbUJog1eaq93po2gh6L+OGXFnRpbKCIhICUF22EODJxgbqAQL3GIMbudXs1m
 KP1xQBwRzkuBFkB7KIKwywyToQGR2VpWCisJurAykuwKALgOnrgQKHD
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

fsc->writeback_count changes for every request (and with fscache or
encryption every folio) under writeback, and sat right behind fsc->mdsc,
which nearly every operation reads.  mdsc->dirty_folios changes for every
folio that gets dirty or clean, and shared its line with mdsc->stopping,
the session array bounds and others that are read all the time.
quotarealms_count, which every write reads, follows it.

Give both a line of their own, and start a new one for quotarealms_count.
There is one fsc and one mdsc per mount, so the size does not matter.

Cached 4 KiB writes, one file per thread, 28 threads,
latency in us, median of 5 runs, release kernel, cluster of three OSDs
and one MDS in the same VM; "before" has the patches up to the
previous one:

                    kops/s    p50   p90   p95   p99 p99.9 p99.99    max
write, own   before   1910   15.0  15.6  16.1  20.7  22.8   60.9    392
             after    1994   14.8  16.0  16.6  20.7  22.8   59.9   1008

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.h |  6 ++++--
 fs/ceph/super.h      | 10 +++++++---
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index af261a4b4a3e..ee9ed23246b6 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -509,10 +509,12 @@ struct ceph_mds_client {
 	atomic_t                stopping_blockers;
 	struct completion	stopping_waiter;
 
-	atomic64_t		dirty_folios;
+	/* changed for every folio that gets dirty or clean */
+	atomic64_t		dirty_folios ____cacheline_aligned_in_smp;
 	wait_queue_head_t	flush_end_wq;
 
-	atomic64_t		quotarealms_count; /* # realms with quota */
+	/* read by every write */
+	atomic64_t		quotarealms_count ____cacheline_aligned_in_smp;
 	/*
 	 * We keep a list of inodes we don't see in the mountpoint but that we
 	 * need to track quota realms.
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 3eb052ac0423..f0890218b39b 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -166,9 +166,6 @@ struct ceph_fs_client {
 
 	struct ceph_mds_client *mdsc;
 
-	atomic_long_t writeback_count;
-	bool write_congested;
-
 	struct workqueue_struct *inode_wq;
 	struct workqueue_struct *cap_wq;
 
@@ -193,6 +190,13 @@ struct ceph_fs_client {
 #ifdef CONFIG_FS_ENCRYPTION
 	struct fscrypt_dummy_policy fsc_dummy_enc_policy;
 #endif
+
+	/*
+	 * Changed for every folio or request under writeback: keep them
+	 * off the lines of the members above, which every call reads.
+	 */
+	atomic_long_t writeback_count ____cacheline_aligned_in_smp;
+	bool write_congested;
 };
 
 /*

-- 
2.53.0


