Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019170;
	b=Ry6XrQEnrqcWjlmj/7aCzqDrmsny5oWZ2BwFRRfomq+Kmvwy2feKv7maNqgLSbrFpeix
	 qKUDLpgIlxfRFYuJwcXPcHWjBcgC8dGhYtxzdmlEyQ2DVmQE3kd/jFktYJOPn0ciltTgj
	 8eoU0nKxR+HGGIDccLQBs2YAnBiRSBZwg0pFpr7QQh20tqM1CAHgmiG1IODVwlHr1CtFA
	 SN91Bneo4byXCk/tbLNM6Wu5Fgrcgs27sOdrZg4A/pZHmMqkmUhDQT6dD8gfXmJHaT80i
	 yaOzFK38FNmMV2BQPyucV1wk1YT6tP6mCU6BPop1caFC+6IoRfoEeD0LRwIofqNYFAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=Q5GS8rvndzQ55rQdQS2IVCDhDVSZIHL6Yelz5nPYuONU5HcdFnAZvnvy5XcytRbJIYt6
	 5KByo+dfT80gL7tQWyf94t86Vb+waKiORbUMFMErtcbbJWA15VVMxm3h0aSn5ZR6kyz1K
	 /tNvUNB+puDy19Yrj1gCR1XQyLjJLaUTfREmhvYwLiyYwIWKgDxHK2tBiv1rb3x0Ob7qW
	 w28XjC9So8Ax/vwo6vXTt4xncv9c9Ly6vLtOLJFZMesD7KHXW+kTdcHSwea8adj4gVjH9
	 dBlf5jVc06yr6wd42cF6CjcLE1bEXxAYpGoMV0jS85eZxOyWABFPVP0kGJLQQGz8fUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS2qHbjC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FBE606A31C;
	Mon, 30 Nov 2026 06:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS2qHbjC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796019169;
	b=MrHwoZT4FvJeqRsUJveg9CJzq6sRUuTQRE/eu14OAlRv/VJF7MKmJwRfU5X28OMB/j0q
	 ar0v9qftyblhI/MX1U6VpTZVqEhtwr1lDVNEHLkD9zNymg3kWdTJP9Wi6UJ+BPZksNWqV
	 nsdSA5yujmYeRB67MqAhnxSKEQfFYsNGOAwh4m1RHFe0kKstXlSXhQ3I+NKeHHEe3wAH0
	 qXzAu5e7g0OGlOjfSivlPrT5KZ8ANXSLcncG0KjPwjmDr1amjQmLtFRH/0rDwZ4pQIN8j
	 B0366LKeAC1bL0EGuZgXDXBsT+7dTue6fVwJNhUrBiVNKp1gVnfDgJiWkWfqN8PCC5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	b=ShbwHsQWcqwpAgyLpEnfmHWI3jsDGF4bA4QuNTCnfbMNJAW3tSHjA7gvDcp3/+7w2SOw
	 RvV/emHjxQWkumaIzu3pkZs6jA9VM+9GwlqvrD22HffnOLPNZ9G98Lv6f5pcYfXTEjg8h
	 zkUaZ26DBMARpoFrTxo6TIO5ShjctE1qIyxRYxRntVJ8uEyP4eZEjzYLyw/Lcj531FTR0
	 BUWGgToFyyAqM6u1TwUdR+kQavyX/ya6k/boNH51dRl6inJAh3heWCMO4hqhXfS52xYtj
	 AGuPkSeLwkTrwmAH/blwkgq8+BO7Lk3ijfuH8QR0Fw3UQv3pxrpkKfQVLaFoEgGKuag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 146F81F00898;
	Mon, 30 Nov 2026 06:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019169;
	bh=9ZvHYDmTp2ZPIjSnq5ZKSW7wvHqA0kG/bquYPbU/HqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OS2qHbjCXPdOxRwmPuiSbgLyAqHTwGp8H1ZONoW1BHr0hKX5fuONxmBDuG/R6Qg+a
	 x9yau42Zc4G587s2Qc/mN+O+eyHR31XlFoRximbQiWI4yUhvENp0udahyb2rBPeSx6
	 O17AKvA5BThQ/e2AYEq6w473u8VnZq2tEhQgWFSOE7UfDAYgeuuUVbS+/vXQ7Q3PVW
	 mTXnFpOl/eVkiJb0YTQHXFzolw/VhECS0Y/LyxyrgCbfhIwFtjwtSeC5D7H1BgWUAF
	 L0frwqkfJE/a0WmSnbHPdgMbfsU5AytIUDSbLJL3IBWEusrodoa7bNl6ZULBHk37O6
	 L7jNRMRxA7XRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A2CB4E6D7;
	Mon, 30 Nov 2026 06:12:39 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 30 Nov 2026 07:12:05 +0100
Subject: [PATCH 2/2] libceph: advertise SERVER_REEF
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
Message-Id: <20261130-b4-libceph-upmap-primary-v1-2-247b0a3d2e13@clyso.com>
References: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com>
In-Reply-To: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796019157; l=3156;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UlSPXT5LKbM68fvpA3AoOqo5WRMIpeEmI8oGxpSoJEs=;
 b=hcJjhxRuz1S9i3q0dQP0L9Nppe4qX3fDxgMo5swevgI/aQ8YPi0i3PRi3Jd6gtJxhNZR4KFx0
 EmMlLCmcNEAD9fjq3o5nieiTdXjfu8364PZYlyUKLyfWIpSXvG3pKPT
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


