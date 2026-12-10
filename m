Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872014;
	b=mPy06xVra2gasSJtuCbrFx/tssNDTK1mWFLF3szoPilzGyfc9RDfrY42yzGCmyNAml1L
	 cxj2SKB6sQmMImxcIeTv3NR75UnEEx3oy36lv2Zp4E/e8VdFqOGCeF6U5/2YPBnM8YuiD
	 LwcYyXOUzTrpHCJIL25HNmfc8vC5zcX80DRWjbKP2K64RaXbTqyl5QOxIOK5w8lWehzFk
	 izQyxr3bVP0rCMlSBDZs6S2fq+Deh9+jzu8GvU+8V1dbeytxEyAzQb5/8xqRsBV2poML+
	 2Ezs4jf9l1c2TpzFhzUU2h/NVGQ84mTz6G8SJbJjjjiB4yQfU/Vzm8qcp9I4tcXzNeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872014;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=fnk9DKzV2s9ZKV8Ry6c6Z3M3mzmHGLs4TqN30QNIrDPQfHAvYeBmR/5gXBEi2Td9WYmP
	 oY/vICau8YaRKsWffqI5WSB9mGvzoP+WMtg5O4dcMq3KjuL0/hoLZ6+2/xO0+7TL3U5t0
	 5W2g4WLqfm6+F9mIGY7sO9wpmF673liC8PpPk41WZpYjZb95pxeCcYPk226pZRzDkbOvn
	 97EcbLZeAgNSwLCzARNK4fzvZpZ2+p5Q249bHS8xMiEDqiq97TSCFgulWXMxWiqzs1aN9
	 iw1sBEV+O/rx0eyRRHCqw0cFDI9HAVgD4jNrJ96OXamHU3GOFvq0j3Cf2y2uxkWv/Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSY8UFJk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB4D606A331;
	Thu, 10 Dec 2026 03:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSY8UFJk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872014;
	b=BEQTTm3STAqnPS//XpP+/+rAMrP7Fonws3ywKDbnkU2UKz1/wreLcxYUDAF9XWxf9lMb
	 pCl4mt9E2rJCFr2Ey2cW2ez2Oo5OAjt+EC0qNy+/QxUDZsS+y5Ef17UFU+0w7LfIsPeoh
	 dLKjfs/xGiMjHxT9vyCLdr1v+sow9BN40X3JgTrmHp2udLvTTc2sYRqYZzqz4g60yaDXd
	 AXEiF9xnhSuScdzpMBlj8mPjmVw7losx5vCMjaxJ1vtk818bUoF3ytjSqPtb78+gX7ZtF
	 6MOiC8GQOGzM7YCI/eK8oQpRELToZ4/LISf4VjWy/OYwlerwhnH4krDeDqlmEo35IVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872014;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=CB5z947gN6Hid/AIXiasxwCKI4+1TobIJNx8Je65qn55/cq30utH7JLMOZEEQV9tdLeC
	 QAU57gwYpF1HmeN6g6BbeCOkGpku6LZnjm/3dXcxGLXoT6ZkKjwmcij+hNkLHz/sopisV
	 B6IG4Muci3Ru0Is43uUMTSFbNR1GQA6HQQh5sQJAGiDoBd/ISat9TtY7vziG55vtJRVfn
	 wT/01lpMMtw1g3TunA0lS5Juwo9O2mBCkxQZb3nF0wDXQsXYNWgCxRLfkqWwMhXTEeZom
	 ur+empRcfrBvXPmnTKrsk+51dANxI3tZ4yNxfJkBgN1CReNharuoLyTHowyY9sAcKAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E183D1F00A11;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872014;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RSY8UFJkQ5sPprnzMFZuZJ+GX/oFBAO+O8aHTSZ6VnUIaXq85MZwZxHF4wVGYGbZf
	 mADJaOoINFSsc49HfZicg2jqBtJNCjdSkRhPQmeE8aHV8BpjpHd36pqVIqteY0DW5L
	 mVla87AZCFHMgVV2gIpEaIsSaD2sdPntvxVq1STSYM3bOcUw7tAIfCoAq6MzoIXKOS
	 b8i1Tsf6zywmTCfVStRTqciHwv3euAVgoRm4gz2B4FsXywLXJDF6D/5zK2DnWsOOi7
	 xXu4lTbnf6IJiOpH6jKCRHlYJCEihfbZ84csjdUh80/8qMwfXuoIyhkc2f4U5pXw7T
	 ChKXSolxTYtqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CE2C51D54;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 04:03:31 +0100
Subject: [PATCH v3 5/5] libceph: advertise SERVER_REEF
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
Message-Id: <20261210-b4-libceph-upmap-primary-v3-5-8d0bedf164bf@clyso.com>
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
In-Reply-To: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872009; l=3156;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UlSPXT5LKbM68fvpA3AoOqo5WRMIpeEmI8oGxpSoJEs=;
 b=3ZqP40iScM2651gf/+Lqw8lGId0aLrN5oUdlaLnpIwN9NgOsIVFdpIERpIUBAlaNLEyvhN7Oa
 WVG3G3t0Ql+B3UWJPneN/UhGXZsI+8AnUqVwo/76PEJ6c/yeSOK5Y1D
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


