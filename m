Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838301;
	b=q9bDcUIsVfPHVQlXAu3YQUf1TaAf4/pjqg6O/RcXPX/Rp+sNHfYezRxV5pFTcjV0xhL6
	 DUxsE8VATMsEPa9E9NcFQonrhA+cWvCxPNMS31GLEhBsWV96Oz/Bj2fDhjkkmEmk80Tmm
	 OOV1RbTeJrX14sMIxiNgxTxiXex2uFHizO0PNe27C4kcMmWPct+jobzehi4jzPq14yKw2
	 yYXUAY+igV00/UJ302nDfeNT+mn4s9Fxi86lX6BrcFyaf/+ATiwCa8u1dfWhSKwOdQQWX
	 93sxl2oxD9i5MLoFGVaWjX18In5FbMAM9BF4OXpC6vjQwEQyMeXJVOlsMp/hXrjnl0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838301;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0u4os9s1elkgwXviGkpRCXGKG43NPguUORib0HKWZpY=;
	b=KpBwSOAODHXewM0PWwp1AWzYo0i628TwZgrYnjJPGGGIo7PpW6MYQVO1Gm0ni2zifoFz
	 NoR3uQOcUja43Z327JHscN5MG5mVj6vPJ/BVkDK2ywJuwP2y3FkF+ZkQxqPB0k74rjQe6
	 poIyKRRzVt8kqOauCI1U/52mq3ArTFTrWk+A+WtFLa7Ovf0KDkHVLNsqbClvA4XVbxlQs
	 ysvw/naYiQ4fi6fyU7bnUE/M9N6dHbJ/Dp1xafqPRI+wM1sb70ps7FHu8ZGy0jIUnaLLs
	 MkJl8NpxcTPcZE4oFUQ+GHYwgjAnYa/fjP640nMl7Vuq6CNwGqKUbgoqZz+tsiq355A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWZWa5SS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBE8606A6A1;
	Mon, 21 Dec 2026 07:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWZWa5SS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838301;
	b=cx4SdUja/XI8eCv3uMpoZeQnwW3pnKwBXD46OVGoZNokIKmg/PxgTVDVBZ/Y1pO65rlN
	 gu2R8ME9XLqSZKQh0t20iMoPlkooNwMqFbdeHRJ9WfwFFGp7E3YeeJkfemzKMoJcTsukd
	 2tDORsgnuE1+YpVxOPNacbJF/ybzO3gBhBxcH168gJyKoxWm8GvQRe0hl1IidrcGfgjMX
	 MKDwE93O2ij8Vu0MZH2l1jSfnPdGnDje2E64A4Vn9oe1msMYUPp+Aji7jB+Ezoi/zYQ8x
	 m7zHku5vO4PgBdoJH3BUo4Qjo1Ti3MB5ucwr4FLie/MREk4Psr0CHDOYQv8BKBrCS4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838301;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0u4os9s1elkgwXviGkpRCXGKG43NPguUORib0HKWZpY=;
	b=RYkKmRUKifqG/9H+iIj0f9tFgZV5rsGss+OyKBdCh82zfBPSk3B/KI1RjIMTv6yP+a/q
	 zJByb7gv1HYkiv7sax8cHPh57w64r0aW1o15L6UWeFPqqYLgYqY5m9R2NQPqUw0Rl3Ihs
	 X2huWKF4oAjLtcVFAnU2otkfU29HkLePdUSSM49pLaXNjTMtNKbEOkuiADH+p0n9ESnOs
	 Hhq4gzpFsTxw46Z9fbMjw/TMpr2MM6i/knWCCOMtkfr5ghYe6/GkHV8kRPs+ng0Wcqewg
	 Ow05DbJm2jy6OfG3lU5iIe4wFyRmnRcn116as0G7AKhrS2c+2CVVUpjhyovDmjPoDaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D7391F000D9;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838301;
	bh=0u4os9s1elkgwXviGkpRCXGKG43NPguUORib0HKWZpY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bWZWa5SS5RqA3Nk5jHc4kImURp38JzB5b3jAcay40UZOXCTgiIjg9YlBnkBkvTQ4k
	 bYIyZdKXuwTkB3dDGJSjOsux7TsAVSlb6DO5f/zdx/qX2yprAtr2MQ7GjAyByp7pTZ
	 OA+4FNbCaW2wxX7zMLYSsZI7Qdw+VnOaJs4jDpH9u1ZzXm28xAoGzKg7hp1YHk4Qut
	 vHUwgvoIpBFQ2di2UuHiUGvUm1Y30iH6KWFHgh0h6Kn894TmKLRSgfymKfu7WHBN4s
	 ft6rzZMs3g7rNFNUuAPliwW49j8nB8s9tMaUpzKrrzKmZaa5+EpH4aJOA66756yA9c
	 jmva9daWir+bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E49EF56011;
	Mon, 21 Dec 2026 07:31:39 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 08:31:17 +0100
Subject: [PATCH v4 5/9] ceph: retry an owed reconnect once the rank is past
 up:reconnect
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
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-5-6c17ad3aa2de@clyso.com>
References: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
In-Reply-To: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=2526;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ibyrWxdj4QMWBe54s3qbhR1mYSNuehm8aMNIi63NFjw=;
 b=BXPeiPW2EVjSzRNOmpnUEnKQs9p2woS8TA6DY263naZQ/2glMLhgH3NpW0LXiiKRi//ggsW3b
 DMThs6upwDFD0g5INH8KpsaPB2IbXRJLR0wRBQq1SOI2mdLCDNa2kB6
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A reconnect that fails for want of memory is retried on the next map
that moves the rank, or from delayed_work() while the rank is in
up:reconnect.  When the client sees the restart late, from a map where
the rank is already up:rejoin or up:active, neither happens: the
session stays RESTARTING and every request for the rank waits until it
restarts again.  The tree before the series had the same gap.

Retry it from delayed_work() past up:reconnect too, on every tick for a
failure short of memory: there it keeps no MDS waiting.  The MDS
answers the late reconnect with a CLOSE, and the waiting requests open
a new session.

Tested with test-only hooks (no blocklisting on eviction): the client
drops mdsmaps until the new rank 0 daemon is up:active, then the
reconnect fails once with -ENOMEM.  Before (with and without the
earlier patches), the session stays RESTARTING, a mkdir doesn't return
within 90 s and umount hangs.  After, the reconnect goes out and is
denied, and the mkdir returns in 0.65 s on a new session.  No KASAN or
lockdep reports.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 6c1f61686e51..fd958048ee03 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7061,16 +7061,19 @@ static void delayed_work(struct work_struct *work)
 			continue;
 
 		/*
-		 * a reconnect that failed without a newer map to retry it;
-		 * only while the MDS waits for it, a failure that persists
-		 * must not turn into a reconnect every tick: only one that
-		 * was short of memory, a few times
+		 * a reconnect that failed without a newer map to retry it; a
+		 * failure that persists must not turn into a reconnect every
+		 * tick: only one that was short of memory, in up:reconnect a
+		 * few times.  Also once the rank is past up:reconnect: the MDS
+		 * then closes the session, which ends the requests waiting
+		 * for it.
 		 */
 		if (test_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
 			     &s->s_recover_flags) &&
-		    ceph_mdsmap_get_state(mdsc->mdsmap, i) ==
+		    ceph_mdsmap_get_state(mdsc->mdsmap, i) >=
 		    CEPH_MDS_STATE_RECONNECT &&
-		    reconnect_retry_in_state(s, CEPH_MDS_STATE_RECONNECT))
+		    reconnect_retry_in_state(s,
+				ceph_mdsmap_get_state(mdsc->mdsmap, i)))
 			queue_session_recover(s,
 					CEPH_MDS_SESSION_RECOVER_RECONNECT);
 		/*

-- 
2.53.0


