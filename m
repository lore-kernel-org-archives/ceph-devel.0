Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297650;
	b=ofNEbH1HS1IxjFc7Wx/K3bOcUWILqoii+fpssIdQQ0U7W1F4Ka17I5vMP9uacSbMWxRQ
	 qmTHi8IoFqvTKJJE+6afRoL/0Oarzuvt1J7qP7yIBm2KEUp79ZjRyEZBfyRDd23x5cut9
	 9xNj+Xm41XZgz8kK91X1peUU1qe+Jbx/ZmzaBl7Oheu+RRNelI8Aqa/fnuqNCRUMOQEeR
	 14E48s0phGWSIbOzlA6HY6Tyqdl5DH6cvdDgZOqyU5SwAknTyPwVo8hMnZFtxtnB3McJ6
	 N38v6TYmWIV2DG3eKYUPlqDGqAYqo089fofsZ1lxwxCC3RfHytzwB3Ilbbao4l8El5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297650;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=avX0XmXClZ04ZlU2aTzw9oRUwP8fyJnuIDxJu2Np6xo=;
	b=B25A6lzp9UELSBB37Sw0HSHm+uWqdk4uTddYRyXTvf7Fw6vq/AjXx+McCQt8LAUia/d6
	 tTeDHmGz1zpNJcYlw1oyCbgLercqpLahx4MTYL208NO5M657ip2Y11h4wZImesX3FilZI
	 3AEIEWNtJ8EaFrkIOOUbaSD2Zv1NxtFKejncmdP7tnrJrw1+4ItxPjilD7KEhUaKRxzeb
	 i6p4yo+UFDjDevpJkqkoz6mFMELJvDQbtAssJ0ktY6qXLcdgyinyzmXyC+v487+x3mfjY
	 qhsIU3LTWCRemCVOeSp7FWDwKOJvPw7F0/GlnDRHrnR+Eht2HGYb2lshBv1kMjWFovw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1QLcqYX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B18606A31F;
	Tue, 15 Dec 2026 01:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1QLcqYX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297649;
	b=v+JYiYEOizp1nHInru97CtEg3I+/VguKBYms0inAMrTE+qtaSQVI+uwnAFk5l3UBXYSG
	 VPYbBzkyTRlohTtHqlowtn3o46Ya2CZ3SHbZF8Dw9/EGVkP0KjhROzZnxKsva4vjGV1Gd
	 qr0Zjy1IQlu/tvBRUanSjGWh3ecb3y/ERrLOzEOwBiIGNEZ25AhSnemad6AKO8QH5+VF4
	 PpFdDqCl2lyw8nqfgPLlCNSMOWv8pj8sVIKfBpElTRSjoqtSVFlN6GCh+jqN/KK0niLYh
	 3yj+TzQ/1wUJBIRWho9juhrOvFT8Kj5k2ObQJf5R+GUNpjDYceW/cD+kEJnE5OHzUwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297649;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=avX0XmXClZ04ZlU2aTzw9oRUwP8fyJnuIDxJu2Np6xo=;
	b=Ts6ipG17kbFshetocKM/btYXwGTdo17y7WjEyA3ZO7l+22htX3DSKChJrW50C4ieo4jp
	 /e+GM9Fm26bWisazXft1hbE1IMTzWTo6Oo54mVQ7QVVUH8M1Yg2o6rkyuM6aTI8yz0lYq
	 Nvfjtb/eAEgi1GUJCnLRLE3JGXgWY4CFROQBfKcuHVynCG7KPHIwg9bz/Xs56ziAEJKJS
	 zIhZlR/sGBvXXifeWn/cqeTzH8aZPSr6dpdbFwrneKyqF1TlV3if5RVqmPiJmHaW6+Dqq
	 UuzNUXPX7vKENnRed7pk1zWSPBgqwydnMRqkIulUBmHyoUMzYeCFxqmZp+TIPuAbvkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 437EF1F01564;
	Tue, 15 Dec 2026 01:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297649;
	bh=avX0XmXClZ04ZlU2aTzw9oRUwP8fyJnuIDxJu2Np6xo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S1QLcqYXxo/+Ok5ByDx44O7Gvz9OVExFh4ZKxB8ohddXKeThVY7JTOFDfmnrO1FHx
	 g2cAYHsPRmawgzCNODOi9JceG4/KSc1LyBkxgX8JHY99zcF7bgIA6U07Beo8496nol
	 qJyurJXEn7Vzxh7jPNSgtiVgzDXuijdcmIIqm5btnOa2RmVAjd49AAhDcQg0ctFm6/
	 5n8gEX6w9khtaomxWenMzl8wthq6rZtPTof1J2/5WdgykBPHI+dFZcKWT87RPYZRpD
	 M3S/0DvTlXt9f+3eI/EndsPeu4xCmohQUHeManzH1tv2jycmHxbB+lDAotduSXBb4V
	 abAoqhIFgjhkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96B5A53EE6;
	Tue, 15 Dec 2026 01:20:48 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/2] ceph: remove a closed session's caps before
 unregistering it
Date: Tue, 15 Dec 2026 02:20:35 +0100
Message-Id: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0Jm7RhaRJSV9zAs6DBIDVLSQSIh3
 N0WL+DyJe+/v4KwtyxQJit4nq1YNwTQhwSoq4cHo20Cg071WWmVojkh8dgh1WNrPygscYLUO2H
 MrrpIVVPnZAoIidFzkPb8vfqxvM2TaYrNaHRWJueX/X9W0fvzalaosClMri95Rm3GN+oXcUdyL
 6i2bfsC+IEaqtoAAAA=
X-Change-ID: 20261210-b4-ceph-capfix-session-close-392701da5cb7
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797297646; l=2313;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=0NWi++I/rY6ePwzuXq0dfZKxB4z8LlvvAyFyUrMmNNE=;
 b=bzWKdZjJarWn4sF2Vx8u+MX6Tr54S6n4ZO8TppBLCdV+eHHEkKS50hLvIISwqSCAjpA3GTTiG
 wutSQzX3tgOCenwXo3ok/x5PrEEbbkmfwQUAigwgNPK8EtxhZV8I/XA
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A session that the MDS closes, or that a manual session reset tears
down, is unregistered before its caps are removed.  A new session to the
same MDS can then take over a cap of the old one, and
remove_session_caps() hits BUG_ON(session->s_nr_caps > 0) with
s_cap_lock held; the other CPUs then spin on that lock and the machine
locks up.

Patch 1 removes the caps first and unregisters the session afterwards,
and keeps the handlers that were already dispatched for the session
from adding caps to it once it is torn down.  Patch 2 fixes
check_new_map(), which drops its session reference before its last use
of the session and can move a session that was torn down meanwhile back
to RESTARTING.

Tested on a KASAN + lockdep + DEBUG_LIST kernel with two active MDSs:
fault injection for each window reported on v1 (see the commit
messages), and the original stress run with MDS failovers, dir pin
flips, manual session resets and fsstress.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Purge an exported cap whose target session was torn down, dropping
  its dirty metadata with a writeback error and waking up the cap flush
  waiters, instead of removing the auth cap and leaving the dirty state
  behind (Alex).
- Mark the session CLOSED under mdsc->mutex and close its connection
  before removing the caps; drop cap messages, replies and session
  messages for a CLOSED session that were already dispatched, so none
  of them adds a cap to it after the final removal pass (Alex).
- New patch 2: keep the session reference in check_new_map() until its
  last use, and skip a session that was torn down meanwhile (Alex).
- Link to v1: https://patch.msgid.link/20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com

---
Xiubo Li (2):
      ceph: remove a closed session's caps before unregistering it
      ceph: hold the session reference until its last use in check_new_map()

 fs/ceph/caps.c       |  44 +++++++++++++++++-
 fs/ceph/mds_client.c | 124 ++++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 156 insertions(+), 12 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261210-b4-ceph-capfix-session-close-392701da5cb7

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


