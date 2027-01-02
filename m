Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798863886;
	b=QCCvz3iYLsEkK4JphTavL581sKSoTF0E4Hg4m7dqJuPMSg5kjaAeaHIUlSvNzNlBncPu
	 dtfgH+e9ZJpf6HorKccTHbVCcAFuzUc0EWCh9yR9Gye+o9EZpsj/g+nUsadTL4uChvSGI
	 IVHnmove0VbFKR7A2NQVKjc4TyDxqywCLYY0sQzmhFspSTYmwlNfPdJcTlvhvqst7/BsW
	 VDuKEAv6wS66G0l42lA+nVAnthlVnLILTbOjDwCgHxcTdy4hir1VI+5StAKw1uHoZYeS9
	 TfIeK3wm+YoVLi7/Gn6mU00zlZ9sOmfIH6yEbO+WydbHJOq1wIWzuAxjDWFZmga5PNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863886;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=xUxygdhMzoWVGC5AaalfZIaQcnqMhlR3Hd9NRELF3MxognKho0604ICqT52/3c+tW2dm
	 d5JhhdteEA6+xjr4Vo+bBCoFBMWsnzjaoGNc5G4V7rHZldf0Sfbm3+dOnaqT9/tAAI4rN
	 ysXiwDZkVG3ovoFv5gT96oI2VW5U1FLMX4d8xtfzxeQUVR2Ce4IKkS+Mgn7NgJan1amJ0
	 YLmIEvaWBXrjrD5BT07j9F+oFryG2QP882BpxEK0N14HI4aHhYUuiqWyzFf+YZTPOkxHL
	 SJFlLjggx1KgSQMJHfVvzz1BleIClPPK3d6NqaOi11UgLp0n4Fuux0+tEzmzNzkxe2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErmgFclE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5A0606A69E;
	Sat,  2 Jan 2027 04:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErmgFclE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798863886;
	b=UHyluA5fdOIqbfyS8EYhnig+XXknPwK1m1HEzosicWAo8PG4uxAUl7FdzPAEIbuK1Was
	 gCoVP/bKDaM1JvFdU9UwVXeeCCTAqxILHNfDi67xZhOvhzoRY2z3jfUqpKUhqMGSbn6g1
	 n5MVnuLNUYbMAeitMyGpsni9aMV7rgYzuZZGyzC/xouJy5vTfFmq/dlsxgi8VONLAzcsn
	 /NE1wvFA/nqRvAEu19DN+nvrJEtrW6WkOsO0LQk2xPiDTX/WjaS1hKSUcRJr3uXaewd1R
	 eebQz20RCpyj5IlsEwWLAaMB4PMZFHdVtobuAbtiYcZZ7WULvDUJvjYFCTl8cDo1tBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798863886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=G16BEcuPBnC4wn19V/wNb6YyDM0y/DrR46tB9oOyxOzx5pt9qwUU4UHiae4NP1uKmBcA
	 RXzyrYtRLOtWx6DqCBQNN3ngVRO2oOqDJYmWdw0/qSst1ne/bBjG5qNZ0kXE+04C7bCEs
	 EzHtpJqlUJth2G9qD6Mr4Y+ThynLg8nNd38AwfG7WQCCr8AWyH0kzPA07KP3Lg0pGE4Zl
	 S49hLPmC9TUSHMEAdEFp7bFzekN9E5beR9v9og1MR3u90qd9MReWHPQ2ke/Z3aldFF0pN
	 46f2yo+RyawKSfxZge4F8DDsW2ybcPGgrm0BOTReiuEcbp0kiRfwB30MG489pvbaA9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5496E1F000D3;
	Sat,  2 Jan 2027 04:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863886;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ErmgFclEuE89lZ52ZNgr0lQA+DTz4HAi3MXprk8ZYM9XPZ8Wy2W8DkU/7R4WAubS+
	 hNnKUyFzLrr6LHHe/Wa731V7SJiw0dLIL4M5cgqDOp0ayeUlLld8jV2l1fI4iy8wq2
	 JMjymXFhgEMotXIjocBlpbHq8QqvuOP66QCdXzybSjjck2eBA4xLlg95wxxTVZ56pF
	 k61zUyR+oW4T83/KCfn0NrQVkTXOJXAf2gR6S18uo4GlpNhyy4GatVZd7PuwF4ti0m
	 UJCyJtkJeqi7fbbG6owSDgAq9LwOit9P+tctcrYkijqLuUun8rnWZr5W2tVhNCHH8j
	 Wccs1Y+JZvcpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1AD35942A;
	Sat,  2 Jan 2027 04:24:44 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 05:24:36 +0100
Subject: [PATCH v6 3/3] libceph: advertise SERVER_REEF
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
Message-Id: <20270102-b4-libceph-upmap-primary-v6-3-e678bc3fc8a7@clyso.com>
References: <20270102-b4-libceph-upmap-primary-v6-0-e678bc3fc8a7@clyso.com>
In-Reply-To: <20270102-b4-libceph-upmap-primary-v6-0-e678bc3fc8a7@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798863880; l=3156;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UlSPXT5LKbM68fvpA3AoOqo5WRMIpeEmI8oGxpSoJEs=;
 b=rd5kHx4Sa9g9cGoQ492Ma+EzEAi4jRkqasUI2ZqtJpr1G0Dg4E0Pi8zRgu0yhcNjz5LfgKVeP
 mz6PZ3veSZiBS0FWeca2gbFSAqRyAQQ0yZ29Am+GrSiUuJW2Ue2SfAC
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


