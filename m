Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410586;
	b=Gd/C6nCBaIrX5ZFaygJZ3sGnIGUp5y2jdxcRDvx3TFXchiVb5PMhIYOwwysNmiNvnyoh
	 XFQiHdqFQGd3VLlTT6Ul/1Jtc4rZD4Z2tZm2hLbAnScJvr3QV9YN83C71ygi93Esf3/GW
	 ClQOFj1NuPqz/rsIh7ff5GHtxiHSHM/PSFOHnYYQ3bek31WEOGOEFdwbAnnIjcw5mIDEw
	 EG4rNf+PdBV75JGaSWReZRRD3GQbquINlMMIXdZ4nJw4H00fBg4r4IgdGLnWPJlbMVjBg
	 3oYBr8Jpu57GCr3LyvoF3aDPJcAc3bg5f6L52UTaKiQmqcCOYjyUf69BNDXOJI1LgiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410586;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cTCxHdyqJEVSv++1SLMWWPuzjiBVFoQ4UkY8fHzq2I8=;
	b=00SA0UQ0VHtDc+H8FTtVvVyv32KEaRAwLWvqFhA8HmnKZ8wgWYBhLkRplUGaASdlt0wO
	 P6EklIgJzzViJycKKxbCz0kbhUA0n97YuNeJV/lEZErQGjVJXrP5zKxzJfytF2NTwymMQ
	 xzjQUwFv3J4mW1LBYSOZKwE2xe0mLb02bNkhzc09UhGL1iogiqeWaGp5uH4Zb2fvWeKD/
	 eofytVEktJCPqfig754bybZfR2E9TFfSrIjW7luVRmKUj9n/xamYaaLaYVAvUSKoNJfJY
	 CxSYz/f9RWrl6gdnszyyKGFTicrOWJ3AlTuVirljc9Umo0HzozJZXd4zC4JTyXXjULg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAka1z1Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F71E606A31F;
	Wed, 16 Dec 2026 08:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAka1z1Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797410586;
	b=tufsW0M7a5ZO4JNsDUkwJ6jRhX8Q14EPzDmu/MPpdzWMKDx5UwvjupMIBYhOL0Xq4mqk
	 y8BXpyVH11HMTXfnK5OvIvyDS/yQAE2a9AAhTeOTj4RxEXy00Nxmg3yoONG361R8i8plf
	 ZYxbI2husReA3icA9QeHftEmeVrV6Q31LxLQ98aooAb1pZpvEwprv1OLFFe2RntopuQXN
	 c52GLx2qqABZi3seE72WBfYJiUg9TIu9L19BpOsJZ1LMvVHxOStf/cq/shICJZQa2HpqW
	 olleW4hl/8e0SNQYpzApfT9nyYMf5vEhh5ILRxXhYQwEzS86JcFCoWAGV9NDTNrht8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410586;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cTCxHdyqJEVSv++1SLMWWPuzjiBVFoQ4UkY8fHzq2I8=;
	b=ixlePV0MR5FZ8HhisA+p+ByWk54OcMT8fWOnp4qslncbBX/HVHG3dhOmWPAqG67/6QYG
	 KadkjH1eSN9WOaVgJ94IzjeIo5ulBsBNQiL5SL9lpALDNtA+oTeolq3bp+i8Ko3xHRvwn
	 AqWAbJt7x/Z9fpmBIE+g6tTYI6l3OuE60ws0Ueo6GDO9QBen0Z2HNP95qLXd7ydXHCH4m
	 XkM/R/ZpnM3TRhHoOXT+lHeYIeF9xDLkx0QqG+TNMloHlmn9XJ0cDBpbtKEkVgkykwYMj
	 UNPyByOIrm0jWIwFyGY/bLQJuahBQ2Vh/c89Vup5lBWVhk/6Xs8FOoCLVIxmbE3vXVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E7491F00936;
	Wed, 16 Dec 2026 08:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410585;
	bh=cTCxHdyqJEVSv++1SLMWWPuzjiBVFoQ4UkY8fHzq2I8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OAka1z1QK7G6R5bKmoxQqmcsVuLcpEHBG+bcl7WikvfyYuLRISDxP/oOZCzj8HvIR
	 4DI0s9I1pBKMFe5lPOCmh3aKmuCQnjESdszJV1j2Jx7cDy/w2dsRY1PCLxMOQqS8Sa
	 Vi3mwzvObBlt4nPdnvoCTVbD95hSTVHIhJbyKz6vVb71JGMaUO80vOcT7Yizbk5WIq
	 0OHciUaJiG4hYixugjl6rYvWS4QBulS18rLPsarsLkPP27jgTos7BVdhQVkSTBaeS+
	 upfb4VSGuUsA8ekrHIkXFdSp+i1OCcCe08o/poeEAqD0WPzjv9k3oPfD8ULutzPWU5
	 uuL06pwoNAyhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E01A8545AB;
	Wed, 16 Dec 2026 08:43:04 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/2] ceph: two MDS reconnect fixes
Date: Wed, 16 Dec 2026 09:42:50 +0100
Message-Id: <20261216-wip-mdsmap-reconnect-fixes-v1-0-5b3f8291a6af@clyso.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2N3U7DMAyFX6XKNUZJuqa0mhDvgXbhOC4N6k+Iu
 wGa9u5kG3DnTz7nfGclnCOL6quzynyKEtelgHmoFI24vDHEUFhZbZ2xxsFnTDAHmTFBZlqXhWm
 DIX6xgEEaNJoGn5BUGUiZb4/Sfz3cWY7+vRSui7+JzB/HYt3uMTWzCN6sfbX/lxKn8c8aoiTca
 ATZcJrgVIOGoFvXDTZo8uaFpm9ZH2mdn68Kj8JQYI5bX9nWaMumro2ncg3e7gxTaDvdFdx5pxt
 snAvqcLn8AE3a294bAQAA
X-Change-ID: 20261216-wip-mdsmap-reconnect-fixes-1acf0a15a8ac
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410582; l=1953;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=fjmNuSo2thJFPlHfo0Gp3m5PWiArEEL0DQpAjpzT6sc=;
 b=LTy/jUq9/Op95UGRx0t7FStJnwYThQi61R6eaWfz5AowpK6jsXapzhazVUT72BQklUH7+yU1U
 QOH1+H1tyMiD5HLY6t+KuMpP/hFm9wHABdaCpROhE+V5oy4KEsgkmes
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Two problems Alex found in the review of "ceph: don't block the monitor
dispatch on s_mutex in check_new_map()" [1].  Both are there without
that series as well (reproduced on the tree before it), but the fixes
build on it: they use its per-session recovery work, its bits for an
owed reconnect and ceph_con_dispatch_stale().  So this applies on top
of v3 of that series.

Patch 1 retries an export target's reconnect until it is sent.  When
building it failed, nothing retried it before the MDS gave up on the
client and blocklisted it.

Patch 2 makes the reconnect wait for a message of the old connection
that is still being handled.  A reply could add caps from the old MDS
daemon after the reconnect had reported the client's caps to the new
one, which then didn't know them.

Both were tested on a KASAN + lockdep kernel against a vstart cluster,
with test-only delays and allocation failures; the results are in the
patches.

[1] https://lore.kernel.org/ceph-devel/20261215134443.3658249-1-amarkuze@redhat.com/

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (2):
      ceph: retry an export target's reconnect until it is sent
      ceph: don't reconnect while a message of the old connection is handled

 fs/ceph/mds_client.c | 176 ++++++++++++++++++++++++++++++++++++++++++---------
 fs/ceph/mds_client.h |  29 ++++++++-
 2 files changed, 173 insertions(+), 32 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261216-wip-mdsmap-reconnect-fixes-1acf0a15a8ac
prerequisite-message-id: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
prerequisite-patch-id: 7f76efd92758618bfef06eb64afb10b5a132c1b1
prerequisite-patch-id: c3fad466a7a1c41ae5bde42cd863c32c95e5c593
prerequisite-patch-id: 7394aa796be15ae3ba1f3b5e80dba18f79d1e7ea
prerequisite-patch-id: 58f43125552fe844f74ce9d4d64a9b0a8054c007

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


