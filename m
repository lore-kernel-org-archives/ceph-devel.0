Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797670540;
	b=bYj/U3lwLWkCd/enYq32w7poSPiUhj00Anft4erE+FeFNR4zbT0Gdh82H6kzESi86xod
	 1v8a3jHZfiH96xm0Q9nhE/kdvwNe649AnKnTKJC3ZJ4yf+XRuxCY0BOk3ltly/U6Z0juN
	 IN5Le53rKv+wD7gleghlSUyiodesmATftcG/JomOdg+FZDrz6huvXtZsiLb3YPiaXfrFk
	 pz8Xrnn4eVydIuolJE2jyTTkyMB/vxT/V2wCTzkdZPdX52wfLfRrduLkhQmYLVfpk2Nz3
	 iAImmA9Bp8GLcHtK+lj8B/Rsp0wtufv1/gwkoqimpSaJYIMkI6Ka5xu1eQgZQQViDow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=rg5ogaN3zRqGSMR4hPdR72j/DFpjd6lqWyEnvNOnKrGSmAjJAMcV4xw0PAHMdGe0b03T
	 O6oatkHQjINNTXei5AwmsUBTjbVo2opZbMavJbFPQWLMef9+lXI9by5jHocR+eUyOQfC3
	 RRaaUV/SED9VUuIZxZeU2A/oEZU43zuPItz1bjaNJofmCZQOLoe/DuQKmYmW8+LaboVRF
	 RFDWmmS6H74WFMFlJWqPvzNcnhAmJlRfZ+pTYvxc2gBixtMMqIHc6InukhxvhFHAwdFPp
	 thYghZNirwXMGoTVuFL1nRmyg6cjyDbduCG+Rsmiw/aCFr/WZvSFsWSZW9xewKnJQ3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ78wODF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437D6606A683;
	Sat, 19 Dec 2026 08:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ78wODF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797670540;
	b=TNmEG0hckbX2pOMXalZTSCxt7UYyN1p5WVivwG7F74GEKcYjnnE6VCIfrpEepZb5NyNR
	 a0wrxr1USBZugZgRIIqeE6SLNpx5t7QQ3UnlhNMiA4fmV2LOoNJsuOJnRSfzGHHC6aDPo
	 Ub5imzL+VBMzMye956uD5ApBGb/8I+mDVZXij9A1GJOxf51okUV/QYgphFicOJ+xv8tXV
	 Z+XKOMcVxaULi2AVp6Dbi7VdM9/7siBGCKlF8WO3aWhAYm+wN1GGIC4ffqY/up5bo3Gvl
	 oYpjKuGfonsdrXkOSzMVSFe/lQD9eHdhIzHmGjkYcaA5TPDDkSDTqWkMv7J1vyDPpGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797670540;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=ukozl5ILHAKlsVSFXJw9JrqYLljvCMdpK7KxkeHZRZRKrkGUI8+/93Lj0xwBIe0J1Qjr
	 +97aFJ7gXG1lo1sIqphoVVU7TxhCWIepCd8cM+AhFb/21OJI3aNtAMZiH/dvM1+JE9xhJ
	 hHBs7EVAB1eLs/Bks2J+sdwZlfEouUejgRW+pM/avb1Ha5fpSgT1ZYsUfyA6hOmOrUGSc
	 8w/CIQZ8o4Zezk5LnpLIEgNfv8HaJJez0K27wmq07dedtMHN6b6E1vsmOGa9frmZy45hE
	 C4HQJWCxLxJzUzp4y6gk1VrUdD8pHQu7+syzcufQURSUPcG/M2lvZASEs4Aj6TB7PAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A21B31F000DE;
	Sat, 19 Dec 2026 08:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670540;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fQ78wODFVG3UMxRxN9loth0q3fHve0lIc6sQ3RxLHt1NXu7pGDHXVqSHJAMXKlBSl
	 5HpPssz4wUTvHd0lRbpmxJS8LpOYRBKancmm7P3vo3rZofETecNlMdZjd4dSWU9Gxd
	 jOV2ZN23HzGtAD06vwK0xNKDKyKvOYyETAmTee6xhk9tqdPiPAONTs+lkrXemQ3EMg
	 poi9pcbaBqdPb74NaCvrZ7CSkirsjMMdY+7dSaR4VxxYLx2nAM0MQdhTEEMPRv7BMN
	 eSgsrWYTyhSPmvtU+a+MKjY7+TOVr1rZ8VF7O5Zxz/T+ieqp7sW5gRevmx78F8dMCo
	 HO7UngOQfrTEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C407255792;
	Sat, 19 Dec 2026 08:55:38 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 19 Dec 2026 09:55:15 +0100
Subject: [PATCH v5 5/5] libceph: advertise SERVER_REEF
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
Message-Id: <20261219-b4-libceph-upmap-primary-v5-5-91a551b848f8@clyso.com>
References: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
In-Reply-To: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797670534; l=3156;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UlSPXT5LKbM68fvpA3AoOqo5WRMIpeEmI8oGxpSoJEs=;
 b=eGEILkAbTosAJ/YQcm1572qHGDkGA17gUFGnDQxCkEw5XnR6yb2HDca+5JN+bTfdW6qhbgEoa
 3m9zXeeQwI1Cb3QeD8ll4FDEFYWk8b4umxtvNb8AVmVEfK+AYWe0PGm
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


