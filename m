Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978407;
	b=IRZqeorEAQb/LnlgtcD93ux6LTpLaJlyj3sFtDJLvHoWoyPE21ljTU8uRr9zdv1llpQ4
	 TuNitEKvD9PMjgDVTi9o55LfsS6vEFHhTORGZmTEErJFAIzE75eyJEN8ESR23btWRmufF
	 gF2lQBV6VI6fcPI54cqX3j1wvPF3nW7H3TKDsx5t2UHZ/bnqwOZLVIsGcVQYJH6UN3k+3
	 /N7KkgeUkJjJ6kkK7hwxpZvz80XRz/olgNLGCUDj9Yvs6g1JOQ1qEpNEsC18CIqXCHLsR
	 vit8Ms8zEWxzsXpUA4+VL5UPFFrF5PbVe2Ue7aN2eO57B8MD/bk6nrFEy8mk9iX1BMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978407;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LO1QN0jQYEDXIBxjfzez89VoqKAua4cPYleS+XxMkDs=;
	b=tcD1ZOg306r+NEA5gUD8L2ZvenEyzzmxZYtlGUaFSYXtyi9szDOs0Y20CW2RKifxxEZv
	 KFacj+IOQiMFxYmAABf4VpbB/tLr5MDyFTxxHEBDg0n1aFgvR+arcgEn8lerLFsRIEX1U
	 lfOdA8q3VmzvUn4aS0sMc54a0jKl7H1adweAFIzEPH82+EZM3Lsm3D8KQPTSg9FBKjtss
	 5ghDVeefofCuYsj/baSogIvKslXH4gYzBhWr+APgWAGjThqeoa4LrGQnS6SrBfhC9uA0G
	 xc1pQ6yzeBH1HV3GPxq41ZmZ59ijlCwHkDbwunOtmbW2muiuf/vKfxbeBpSlpt2qy6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMDBH6Nq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0198606A33A;
	Fri, 11 Dec 2026 08:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMDBH6Nq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978406;
	b=UvOswI1/vUHBOe1SbKBtJtRu9IBme1CvI7En+aYr23Cg3r046QQ1mE3XiF18mS5ahTd1
	 QtuJTA3pR4LnC6LAi4Xi4cZuwPIEurmnlNOqVsDRy1/ZN1x8w2lswr/5/aaD8da9kRGw7
	 A0n6WWyfXpPz2KVSA9qsKZx2V8LwjJ7naNX4lShr7+adtEd4xnM5W1IWrtoLJoHwQPrP9
	 93zp6zV46W5fXUCtZom0gW4ifFutePUOabFwXDsnjHRrrfDFRo5cU+ljOIOvGP7A3NcBa
	 K+hHhIyfEjCcC10SwVyIWsz1abvSOcD8tmVCsXOieVf71Mfu2bMotAwMaz+TXnHNy3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978406;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LO1QN0jQYEDXIBxjfzez89VoqKAua4cPYleS+XxMkDs=;
	b=g/sA1xQLtk9nqUi4Ug+c2MDq0oAdZemT8fTrIfioZoE9EzGbDDGG1zOzLpTCSHZKmBYE
	 6IrhU6/GzBgVZ9I3ZcpibqhhlxM4p6prxCowaXSh7NrLMlyFzJE/3QCxZq+kb3LQz8Gp3
	 nRys3F7eycPVfoVEDFmaDBE7B9uhonqMTw3oI2cc7kq+b8/37Wrc3k1na1uOSoJcgL6rE
	 cC3YOQaqNlKAN0BxSikzyZX7pH6GUJsdQwSyGyiqnOq+cYK9TI18R1YadDg9GfKEiOrFj
	 m0e4tRwujO8QV9lJE1R6HkFsH2MXm/dxPPtSPCnnYddknvDveCFhn8VWx4/p0NKnZng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0367A1F00A06;
	Fri, 11 Dec 2026 08:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978406;
	bh=LO1QN0jQYEDXIBxjfzez89VoqKAua4cPYleS+XxMkDs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lMDBH6NqHmk8T37ZCkO0H9lC3CF3ClnHt/D9QfNAklwDJCGaCo3y6nfIjt+6r5Loi
	 K3vnG3Dt69lq7c1P4J/FtvEfpyTy0jLhORE/OUJ9g1vavuIgSk85L0eKNvOwxN9Ch7
	 ClYhpG53jVZVPVOc3BH8Lp0vvFAju/rvYqf8L6H6wwH3HjAUix1rkK7BwcDXM8m+k6
	 Ehrm0QEGbYLChv1ih8YMvvdxygNwqyR8M5Mo1G+FjU/nTC4vCcD8gIeUcjr6/GeE+j
	 wjcSxlriFgsz94GIYUiojTKoRHKmGAxkdzPETTQn9Gn40cQM8gjwRJVIT6R0+yf2Qa
	 D3mFc2YrPPxlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F7E85270A;
	Fri, 11 Dec 2026 08:40:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/4] ceph: fixes for session teardown and request resend
Date: Fri, 11 Dec 2026 09:39:52 +0100
Message-Id: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBBFryKzdqAJ1VKvIi7S5EenC5WMloJ4d
 6MuH++/v5EiCZSaYqOEn6hMYwZTFuQHN/ZgCZnJPmxtrDHsMQ+s0HPICYqFo/yh/HKxeiJULr4
 D5XxOuESu2+5mXT9f+OX8o30/AEqsZsp8AAAA
X-Change-ID: 20261211-ceph-session-reset-fixes-7af54ed5af9d
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978402; l=2756;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=NPovz64UFnj4bzoLTg+ksJAPEaTLNmrDTTKm1ci4JB0=;
 b=g+ie1IfiZd6znuqxnWrtApsIYUZjbaBBHBcaqw9A83v6gQs5gGXfHCaOj4o3Wu2A4NEe+iSbc
 RotxwzsNudmAjmf/BAbA4N/FGLYAr6dcfLJvQGId0VTYfvlUOkNncZD
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

These fix problems found by stress testing the kernel client against
two active MDSs, with MDS failovers, dir pin flips, manual session
resets and fsstress.

Patch 1 keeps cap messages and replies from adding a cap to, or
queueing a cap release on, a session that another thread tore down
while they waited for its s_mutex.  The cap was leaked, or, when the
session was freed first, used after free.

Patch 2 encodes num_retry from a count of attempts that is never
reset, so that the MDS answers a resent request from its completed
requests instead of running it a second time.

Patch 3 keeps a reply or forward that comes on a new session before
its open, and handles it once the session is open, instead of
decoding it without the session features and failing the request with
-EIO.

Patch 4 resends a request to the MDS it was sent to after a session
reset, so that it does not end up running on two ranks at once and
never complete.

The series is tested on top of "ceph: remove a closed session's caps
before unregistering it" [1]; without that patch the same stress run
hits the BUG_ON() it fixes within minutes.  Testing was done on a
KASAN + lockdep kernel with 8 minute runs (two mounts, two active MDSs
and a standby, MDS failovers, dir pin flips, manual session resets,
flock interrupts and fsstress), and for patch 1 also with bursts of
manual resets, max_mds 2 -> 1 -> 2 shrinks and a delay injected before
s_mutex is taken.  Without patch 1 that run shows caps added to and
cap releases queued on unregistered sessions and a KASAN
slab-use-after-free in __ceph_remove_cap(); with it, none, and no
ceph_cap left at rmmod.

Not addressed here: a manual reset can tear down a session whose MDS
is in up:replay or up:resolve, or gets there while the reset drains;
the MDS then gets no reconnect from the client and evicts it.  This
was seen twice in these runs.

[1] https://lore.kernel.org/ceph-devel/20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com/

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (4):
      ceph: don't add caps to a session that has been torn down
      ceph: send a resent request as a retry
      ceph: handle replies that come before the session open after it
      ceph: resend a request to the MDS it was sent to after a session reset

 fs/ceph/caps.c       |  14 +++
 fs/ceph/inode.c      |  14 +++
 fs/ceph/mds_client.c | 244 +++++++++++++++++++++++++++++++++++++++++++++++----
 fs/ceph/mds_client.h |   9 ++
 4 files changed, 266 insertions(+), 15 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261211-ceph-session-reset-fixes-7af54ed5af9d

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


