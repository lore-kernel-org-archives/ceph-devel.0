Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410238;
	b=U/t1EWOHxvFFwujd4ts/74tha+z3TVi80MSO8csmdd+LHsWwcIAHprNtu6vTI5lbZ+Bz
	 SVIOWfjifyPAFE+/FpRChvEUmny35FnmLZ0B5+P/SzQY1mUyV9/7lN0vn0F/iEI+bty3B
	 JsNkl5TonOxWPX3/3bpmZoFdVSs5XG5m8Nq/T6lzsER860B1wjS+kCocYtH8HGWyGOeDu
	 nhQZ6lPeCysg8O7k/mDHqe3QMT/OE0Z/OXjvYgZeBfES5+kOC8okkBpu55CITzHF0O3Hn
	 6a3IZIVz0y4YMMbHEZLoJ85QRPokUScnmTkiVSXAsqmlwtITqU6shCVdEHqZrxDQxyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410238;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gZaQrQxDOK/OXQKFor/qgi5akfe8Nnfcl+R89uWpeZk=;
	b=5s9lRnj2c7JBjj5WV8PWlBMMdjIPozATqaNfvZkDdfn81EDnOK8NyZyU8WFZfQEaI3iz
	 5HMt5z3xIlAgV5GVV/IfUOrpwrR2/4J00yu03NfWy8J07hMu9qkxTicQ0NnPIi4IWIPoz
	 rQKZBEh4P5iBcZTuVMH+yGiYyvmuFXN1i9Isnk99XeGP1YXjRALvPDGn3UA0qzBM83da7
	 +/w+0lrcLSsorgL82jqnEDA+P7E04fiyx2eMRAh6P5U0tW1/JUoGfkRO2tsrHEjzQblln
	 AfQtcUdbBLD7JvFxXAAXOJeUXXXp+h4dYUxX6fAPnf5czZcxVAQLQGcHkddopAZteYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjvR2lXf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5789E606A31F;
	Wed, 16 Dec 2026 08:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjvR2lXf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797410238;
	b=zx7Qde6RTC2y8bHTRO6eNEEhHUHyDsdoILgbmmmwD/xEq9UJs30xwyP8FDRyP2tN8wQs
	 aiEwTExcCXWx0gx0vDfvHR/Llqup5LupyEZO32DTVDA/NLQN3BiLSO78GXeTeLh7MBRWE
	 EkkYQgoG/uy9IcYqLRxbIeMsyzDkszdsArZBNMbPExFK5FzJUoPtqX0ugtey5A+eNe5cl
	 FF8+gzTddYKtg4q6roK1FF4dBgOGrVKBrt+s73TZ32hyoZAvjToEaaf4+DX95ZyTNdW9t
	 oJYrcn73D/aBqmOrIArxw7hKUUR4OWJtv891mfASVuSecZLuNkI+Bjk4Br4+cPoaNdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410238;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gZaQrQxDOK/OXQKFor/qgi5akfe8Nnfcl+R89uWpeZk=;
	b=m5jc7btsBrX338EIwUKCr5CuzqVeoChPzoLt3gr4WxhIz6StytPk3d2Vh0czrghGThN2
	 EKniTC0PDu6RR5nWiUcqtVNuYQXM7k48C7OBnpvKpDz51IjH/xl8ulF7/N5sNGSuCNshd
	 teoV2TKdixqU3CetHCEuuZSXilW7P2NcgQKOK+UCEpjKoQOFxWye0rNczGEFDG+rhaV1A
	 Mmien1m3CeOCS4a9O4Q+CPDwsehiR0pNwicofbtDXWasXt/TxGmX2ltVj5fmczLfu55dX
	 Nonvd10gZl461VCcuPx7MNAaXCIkggJffVSiOcAFR6jfZtN+Ix6tUEsSaoxtabUmTCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 731551F00936;
	Wed, 16 Dec 2026 08:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410237;
	bh=gZaQrQxDOK/OXQKFor/qgi5akfe8Nnfcl+R89uWpeZk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gjvR2lXfOwD4fu1zwyYf+qCKFoQVvX8FlZ9Mov8gDXBx8KWK3phonjbX+lsAP6wY9
	 SpV94iya8QZCdOqZrA+rtO1aChdNLSst0yCWNGlqivJr1VySfywt0psq4DZ2Mg04sV
	 kDNpLHzrBLZNPBQpb1/3/bdpkfzxabWYtBgoBFd4KwlwleqUHmCyhXO1m2DAvQ2Zn9
	 t0+0xMEMY4OaGoi0apFMrsBoFAMZRnmseLsjKFCWdr4qxX0VAGfXCtdmHmp7XJLJGe
	 3IU251WNQyXY9CasVVseHgmImqAZlX2f16fA2b0SaYq8L6lar0YspEZIwroSn1SBUI
	 Q55y4ErWA1KGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C55CE5458E;
	Wed, 16 Dec 2026 08:37:16 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
Date: Wed, 16 Dec 2026 09:36:50 +0100
Message-Id: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Nuw6CQBCF4VchWzuGWRDEyvcwFrvDrKzhFgaJh
 PDuAjZUxvJPTr4zKeHOs6hLMKmOBy++qZeIDoGiwtQPBp8vrXSoE9ThGYjbAqpcKtNC7qU1PRU
 gvSlLSDl2TPaUZNqqBWg7dv694bf7t+Vln0z9Kq6LwkvfdOP2PuC6++toQEAwGp0lZ1EbulI5S
 nOkplLr0aB3FOJPSkMIUWzCNIsyjI3bU/M8fwBBlV2tIQEAAA==
X-Change-ID: 20261208-ceph-mdsmap-dispatch-stall-7e4fecb5692b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410233; l=2526;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=3n9+iYAhB30AwvTZ3FcdvBCdD4uh4NCM+VetqVZlV+A=;
 b=HvPNX1ZGf20inu9ZW0JMUKKbQh7+R7c7U4jaoGPikBYkYrqVqW2PGZgnbuwfnp/W9cyaJIN2+
 NRgUqhpQNaXAEGKtuI9txUI6yBbIS7FhY2VwaL4SMlSw0rVAH+oKDfS
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

check_new_map() takes s_mutex from the monitor client's dispatch; a
long s_mutex holder then stalls every monitor message, and the client
can miss the up:reconnect map and get blocklisted (tracker 84003).
Patch 4 moves that work to a per-session work.  Patch 1 lets it drop
messages from a connection closed for a reconnect.  Patches 2 and 3
fix older bugs found on the way; patch 2 is for stable.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v3:
- Don't retry a reconnect with too many realms (-ENOSPC) on every tick
- Link to v2: https://patch.msgid.link/20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com

Changes in v2:
- Track an owed reconnect with a NEED_RECONNECT bit under mdsc->mutex
  instead of s_state, so a stale OPEN can't cancel it; drop messages
  received on the closed connection (patch 1) (Alex)
- Keep deferring the reconnect while the rank is in up:replay (Alex)
- Retry a failed reconnect build for maps that came in meanwhile, and
  from delayed_work() while the rank is in up:reconnect (Alex)
- Wake session caps with s_mutex held in the work (Alex)
- Clean up a stopped rank in the work; requests and cap exports to it
  wait until that is done
- Reconnect, rather than open, an export target in up:reconnect
- Don't let a REJECT in flight override a reconnect a newer map asked for
- Don't queue work once ceph_mdsc_destroy() starts; flush it at umount
- New patches 1-3
- Link to v1: https://patch.msgid.link/20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com

---
Xiubo Li (4):
      libceph: let a dispatcher tell whether its connection was closed since
      ceph: don't read the mdsmap without mdsc->mutex on an MDS peer reset
      ceph: don't bounce an async request back once it was submitted
      ceph: don't block the monitor dispatch on s_mutex in check_new_map()

 fs/ceph/caps.c                 |  46 ++-
 fs/ceph/file.c                 |   4 +-
 fs/ceph/mds_client.c           | 833 +++++++++++++++++++++++++++++++++++------
 fs/ceph/mds_client.h           |  32 ++
 fs/ceph/super.c                |  13 +-
 include/linux/ceph/messenger.h |  19 +
 net/ceph/messenger.c           |   2 +
 net/ceph/messenger_v1.c        |   1 +
 net/ceph/messenger_v2.c        |   1 +
 9 files changed, 836 insertions(+), 115 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261208-ceph-mdsmap-dispatch-stall-7e4fecb5692b

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


