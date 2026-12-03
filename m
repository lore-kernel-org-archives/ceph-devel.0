Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796304284;
	b=1AJXCDsdtDebJXaC28yJP0RAhhBYzjoFRs7E1VH1u6HFnK6Wek9+tTYT6f9aLIT81euu
	 eUuCEtmhjWel+ENTeFDq37Y8ZMjc+16b0jb2MDIEI6TY0rar6Gx8lN4Pbmy7Hxq3mUIEp
	 xTIPCnIvXUe4hRca1kHYLyKQL5HnJiU1X5nHHJKzb7FUA3YV70kN8gb935IUKncJXzFol
	 LjLreKTi+9EqiL/fnX18xGXTiEfrLJ86b7d0+1/aW4+G44xpNkuwtHiWSPYnxuodSckWu
	 cWyha+J7AfLounKTTWjB/em7F73cwMg6j0Y0sHlN3J7MEvYMb6zmz/2QtqJJ1bVgM/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304284;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=VIimiCZrQrmnRU5hQ+tqlLkja2/iWuEwWh0h/XYXUz+P+QkZqEAsNoaOFGJECb4EVkbR
	 xqAsfvXgoKey2izS8SeWvUFsekLQ/cNevrj+1ijwRHKk/bkBIQ0xeM+QsEWCFxKjiMfHP
	 nws/fAHdYyYYPXEENtJXyHx/4oVryVmp44RnqVaEmibtnwhDlXPe7CAnPghJXPcG+OEXs
	 GN5pJXDCkSr5yjb7ArHhaeaCF6vOAM400MfgENywWLZYEvtxs8Pa3OO6YcoJk1P5eg8ac
	 hPhYPsk0mDPV7LjqjGqlNOXV5sXk6bhIlTe13otnEPScGBPjRKyZW9c5nsFsB10+qvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9c0A0Qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC9D606A32F;
	Thu,  3 Dec 2026 13:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9c0A0Qb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796304284;
	b=10IKMfdAto4AriIT/B9wjxpBWsfqfQevAU5avhdj9HyPcCwuXMAO/JEaBWiE9f8j7HeW
	 FVO+7V6TkY6UiDSzkgNNxmKFL9l6tt1gLEjOEY7LLZlyIwP8H96AbvBlMTXOCwsekHrhS
	 rgwEL5dQtvuurnVSI+fZqW0YXspMawKlC0BNcRB41gGtXqFgwQbqoLogPX0hghDj0Wy/r
	 cz/xKnjW9ExoCgpgTxmr/xqgXzAaPz1Mq7V6YAdMICFuKQGji+czFWX1tJNPhsgoj0059
	 BLF4P95rywtnW3/7OLx7XVl5Vpv3B5XHKj18ftdvU4RTl+W2nAOkvLWa/4mkYdkt1bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796304284;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=R6o0wf00J86MZINZNOasd5/GQUI+/vIu9vjNazvCKZJIV+4QXID7TNgZezasqYN4Nltu
	 b9fkWaj8L5ZhljZjQ8aEKUIGOOoI6uv5VnfyrPdNuE5VhPLVDwPN5sOk9iHVhEnxf52AB
	 f8/RvlMWW7rl0QFxvpEFyXf9NxBiIsvE0icQrrLJoeT98tkhhbBI9w1yu0H0e3TCc+PWL
	 /hJemTouM4TlReZXiK49AJMjIQIw10PTWf4XwEgD6xXLPOuHuaZXJu0j1PxlXb5kdefjS
	 TdlQxR5bvwhbjfIcTpqvY4qM/ErOum9/TONW9nf2wNGyQ9WXbJt9/6r+FnawFy406hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E77641F00899;
	Thu,  3 Dec 2026 13:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304284;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C9c0A0QbTKyYXAYs8lNHb7zEJC0cDuxRo9XbGeB/VHm0qzUKhVd1T0/9htS+MYBJN
	 I6b8fox8qgKjQDWZ6/z+C5Z+K7N8AO5IbwoNhDZBeTD7rZu8DXdYWRy2Nh4KnIDgN7
	 G0i4xxOiLvu/mZodC58aLadSoimhCPgiiFMpojxZ+zdDRQcjyV9u7uRTGj2plTwcRK
	 tRxOZKR3X0s7J4s4kg5IQI/Q7x4Jz+7iZWmDwgST4XPqeL9QBNnF9CTZw5xWe6N+s4
	 jdmjQK6dlymhY7+o3kxBEirdYiD3MxnqpfMgY0yJPE/KZmQClJ4xL8K8ZxBPDJbAFM
	 yz9UoJ1YvErPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F5D44F9B3;
	Thu,  3 Dec 2026 13:24:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 03 Dec 2026 14:24:23 +0100
Subject: [PATCH v2 4/4] libceph: advertise SERVER_REEF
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
Message-Id: <20261203-b4-libceph-upmap-primary-v2-4-8a15d2fc7318@clyso.com>
References: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com>
In-Reply-To: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796304272; l=3156;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UlSPXT5LKbM68fvpA3AoOqo5WRMIpeEmI8oGxpSoJEs=;
 b=QRxhidisFZN2OIul05VC+w+5K869KhvjUMdHJPCvgI2LIzADW7W4YyHuV4QVF/wnSXH1nlr3O
 Gs2a1BD+bwFC+hLHwQs4LUO4H7KJfoqJLy7A8carPeP6z/Aq+VXQF44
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


