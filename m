Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250701;
	b=OgAg+7BpjtZD9ePHEUwa2gp2VCbRbICJh8mJ8usUAL44yX8mKY6lZFDtaWVKjdq0wdJF
	 1ggNFH6L3tm/NnJEBmVs4gJcHT0bHmt2LkUAhx2LeJBkPuTrriHyCAlO3ZedRqoz4I116
	 iUKbPE+leXgA2HSFWZ4KbrZQSeP/ydv/hkirHVJsT6OJcTpmbdPd4HuW8SgrEQr+SMR/P
	 Y2ElTlcHJ6Pq+3aDabqbYYVpN3PnfE8XBLiwrstpYHBNauNK3UzGQ693rFUWKeHED3g3J
	 70Col0FbVQmrvLpIGou7t5BORtYoDqzU11smi+abM02APWzgybCdoo5NJsDxdA06Rgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=gMKqaK9UWAmD4IWCDzrpyxTr0PWMV6UkpubVC9OhrowZNYvEC3VVhnrhCobx2RePo+Ln
	 mDooX/kNRZnxMpP2m7tMSo61givYzMHDOWSgQGotKAIDPtVurwSwlV4t1BHXmNrQ1j1HA
	 EjdY/aafpFSAITEbBpqeIvrhKAU45ZeCXAHKas6ornzKF1OyEuOrjld3kF14h1KAO4bD8
	 +a2xdy32po2RVCAcG+5/WUpVObm0MTRBpfRrw+o5m+gZU80/sU7CWO/VcmQ6wPPOpgcxs
	 O+ZnZECIjJBP6YDSJnIC890BLtnK1psMuUK/7rX+4/VJwpTCKh0dXe57rQoKsDvB6Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImNwoXE9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD1A606A691;
	Mon, 14 Dec 2026 12:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImNwoXE9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797250700;
	b=ZrHiaBtrzwWSZznaSSUuoJcI7WQr+mnMlCth6fkRTBVe0jNMtIwKMO82S86EtuWJ/6Qx
	 wGqqsA6V1HifgkxzkJHZtSu4of4HiorDwlu9wIXH5Bp25RgSwVQoDweIck2P/gp5lIqw0
	 EECdfEFiUtOL/bdxKwRtM8U/RVkt9lx48PfvLyB3CwLE94buwn3m9QRlLMi1NnREYn6lZ
	 8rfgaoDBi/2LL0Izeni9aDZEGCO9UiC1klRPv0aI3Mw4GDp6Lhzr/Lezv6UeRs+pYN3WZ
	 ILg61XwvgvhLf2hZdcfxUhhmZnf8ae24+h/ASCWM3CxYPXO9V6XRq60gz4yd3SiwukA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=HN/8ooclsy9nCcJu7V44wUOi/OHXeqNFYjSKLsH/yRidGfY8t+tcFD7IQMkIVBBEJ7hb
	 oY/2Fq0ojoqV3jIRY77EIrI1SGesQEwEOyjWbKZJAYbfBzeYDPlD7EOqUKJ1ZW46SFS7G
	 ScDq99SrAnMrhHrBYldFLiR+exf2AaSqijx28uH5V2sIARq8DDTCmN2EB09dJWdG2Nr0T
	 iVNXmx772aqAWgRYA69wZkbVTdZ7Inf4WV5fv5nXKtA5XCXO/5JBqAh+2kJllvolm8Waa
	 F7nSNMnZGeCIbmTBYi1eCVCgmIPUTEXskbfCPf7pnX8K7d/BFgpK1I7ULFrfU98VDEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9D14A1F01567;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250700;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ImNwoXE9tGp6Z9EE46tsa19jT1HoKAM01ZU5ryvCZrjZfoqJ8zQvZgAditSNvg6Xu
	 YwlODfJPDFDQOMuvIX5YFJ4Dq0eYnyezqtHKr8fdmwPb0yYP6NvvpEfdYh8ewieUjZ
	 AJHk0cbWGUCn4ueBSAHu2UDM8WfncS1PSOJ0jSD1/po4UrlDD+xWmXM44V9afcKyy3
	 5ac+GCdKvrVkrN9vQLzSQp6Ef3XRTJTsx601UJ1ZMDWTRUTTdgSF25m5JekKhZBRIF
	 yyz8zArxyu5wP61M+dOG4EwKF7vCJdOQC2086RKSLCqsQ/XV2MZ8FLR/SKTfFGZY23
	 5DyqmUImP6uCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29D8C53B88;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 13:18:13 +0100
Subject: [PATCH v4 5/5] libceph: advertise SERVER_REEF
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
Message-Id: <20261214-b4-libceph-upmap-primary-v4-5-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797250693; l=3156;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UlSPXT5LKbM68fvpA3AoOqo5WRMIpeEmI8oGxpSoJEs=;
 b=Pe+oCBMrXincTUn5jNyl7fo07UbGhLlhukUZdQnCWBQMbKdkRrZncWLXHJGTZjWC357ntcxVX
 sghlER/VfAzDN3kHv8TtR/z5vxNjidw6nTerJx2q+hEan/qK6FrlfSe
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Once the OSDMap holds a pg_upmap_primary entry, the monitors require
the SERVER_REEF feature from every client, and "ceph osd
set-require-min-compat-client reef", which pg-upmap-primary needs
first, is refused while clients without it are connected.  So a
cluster with kernel clients cannot use the read balancer, and a kernel
client cannot connect to a cluster that already uses it.

SERVER_REEF reuses bit 31, whose first incarnation MON_SINGLE_PAXOS is
retired.  Towards clients it only selects the OSDMap encodings that
carry pg_upmap_primary, which libceph decodes now, so advertise it.

Tested on a 3-OSD tentacle cluster with the read balancer
(osdmaptool --read) applied to its pools.  Without this series the
monitors drop the session ("missing required protocol features",
0x80000000), so neither a CephFS mount nor an rbd map succeeds.  With
it, both work; after the full map at mount time and after a burst of
22 incrementals the kernel's pg_upmap_primary list matches the
cluster's, all reads and writes of a PG go to the chosen primary, and
no OSD logs a misdirected op.

krbd fio on a 128-PG pool whose primaries were split 40/48/40, and
43/43/42 after the read balancer added 5 entries (O_DIRECT, 30 s,
median of 3 runs, MiB/s with p99 latency):

  +-----------------------------+------------------+------------------+
  |                             | primary reads    | read balancer    |
  +-----------------------------+------------------+------------------+
  | 4M seq read, 4 x qd16       | 4713 (163 ms)    | 4995 (128 ms)    |
  | 4K random read, 4 x qd32    |  586 (1.93 ms)   |  594 (1.73 ms)   |
  +-----------------------------+------------------+------------------+

4K random writes do not change beyond the run-to-run spread.  The gain
follows how uneven the primaries were: the busiest OSD went from 37.5%
to 33.6% of the primaries here.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/ceph_features.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index 1e4dce93a8a1..9202749a820d 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -118,7 +118,8 @@ DEFINE_CEPH_FEATURE_RETIRED(28, 1, OSD_HBMSGS, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(28, 2, SERVER_MIMIC)
 DEFINE_CEPH_FEATURE(29, 1, MDSENC)
 DEFINE_CEPH_FEATURE(30, 1, OSDHASHPSPOOL)
-DEFINE_CEPH_FEATURE(31, 1, MON_SINGLE_PAXOS)  // deprecate me
+DEFINE_CEPH_FEATURE_RETIRED(31, 1, MON_SINGLE_PAXOS, NAUTILUS, PACIFIC)
+DEFINE_CEPH_FEATURE(31, 3, SERVER_REEF)
 DEFINE_CEPH_FEATURE_RETIRED(32, 1, OSD_SNAPMAPPER, JEWEL, LUMINOUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(33, 1, MON_SCRUB, JEWEL, LUMINOUS)
@@ -210,6 +211,7 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_CRUSH_TUNABLES2 |		\
 	 CEPH_FEATURE_REPLY_CREATE_INODE |	\
 	 CEPH_FEATURE_SERVER_MIMIC |		\
+	 CEPH_FEATURE_SERVER_REEF |		\
 	 CEPH_FEATURE_MDSENC |			\
 	 CEPH_FEATURE_OSDHASHPSPOOL |		\
 	 CEPH_FEATURE_OSD_CACHEPOOL |		\

-- 
2.53.0


