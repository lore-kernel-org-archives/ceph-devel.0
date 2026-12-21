Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871092;
	b=ZVU2jXxGsp6I+NiU6LRlMh/pmAHoPx2zZiqvtVI7b/CGHvx/LDd/iqRbbju6KzJ64FHO
	 o4VcrbBwOvLqfUK8HsZyxLNpQ4T+uvM7pQX3jA+fxKq9J4n7OxcAv2ucybD4vZNzr+n/j
	 piE+zuWO+inFlLBO0J22+StsGvowVWXELPkmlYU4WobrRWbxfuZZiKgCbEecXQ3vefhqC
	 JmFc8Qs/v19sDEaMykXdQJ+V0JXX1z3U37Kk4FTbEdlOA14jGqqrTEbZIAhJzwMaX//0X
	 9rzr1oX6OEfp8MB4q4MTt5/65QNlDWDL+uQ9ZymyCS/Y3+F58kxeNI6/GZmPvrlYJJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871092;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aPkLx3wz9OO4EFcPzQWVotCCJpmAHjl2ObVuSFfGdiw=;
	b=l8l5aA0y041imC8i/Cwjbk7rADMiaWtEzL8ITqhp4RFGw6kKWcfe3a1QuCSEIEo+zTqn
	 qkcSmmm8BuI/9BCHKCWCLvBBB8yhmVRHeptAZs93X7FPu6w41EcJw31cX0BGQimFFT5cv
	 nciyczGhCKndDp5iUV7lOWWIgXGVcdko9pS052g47kfI9EytvRVIvmvfacPgaI16gzjVW
	 7EeHfxcOZ4gnBCbcQXWbK0v4r6eFHeFbOwFwOsId8DREdDRxfC1Y3gKFkIGmZh07rXdcH
	 bdG/14GLIGo1Lczl46Jda8cUsrVe2cmMGkCoqj94dmgiThMiQvqUcVMPLMFtm08oj/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLi4L6W7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8D2606E084;
	Mon, 21 Dec 2026 16:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLi4L6W7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871091;
	b=IiLzCJI6669EK4prldYUXOnCKJ8YE90myySAP2GW/AFmoRLyOiKS98E9Mzk/FKGkb3un
	 DojpU0dG8vbsJankRiUjWPrc7NramaHdgR0rACgwtpPdZv5HFKEJUgqLJF08FLI7rlvLJ
	 12sL8mxyl0ICr2Y29t169tnhIOyAby+e0Oj4Nx01ooB7lHb/gnSI69eW/XqZooi/uNPZd
	 VtZ3ypxP6INfp5WluNbXaHnfu8liM5ffKhmBSUU1vV9fxL9m2FayBU4AvPOFC1SM3yHLK
	 dpbzGgRkM8Mr5qgH6m23X3qQiwQ/SfaGhsf8qIAYr00laIVNAhspevmMx6hBriYJooQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871091;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aPkLx3wz9OO4EFcPzQWVotCCJpmAHjl2ObVuSFfGdiw=;
	b=WigzxziwrpwMEaTkP4ObmTwzXN2o2bHR1NrC4teUkkbX5YAobI2v9ED9Do8exb6si/aA
	 O8/0SGf6b+ssOqnvqmUt83QQUyqQgiyMk2uwhmxTCF60KM9jdbcLbvaiSG7uA4JR1h/9n
	 4EEi0+0HHXhXpmpR3q8hR2ExRBjOZszAqpkHFuAlQ7ZofvlsjIeD5bbwKobanD2IXLYi/
	 z1t89hItsh5+OZCWHJLeklBXaDIUEoaz6Pu+3dyNcMZDt4XP1aXmKvwvCT6cKgfwFnfxT
	 HYyBgj384uHiV7EE7psb6iR4M+v0kG8EgvGXnXdSh3j6REnX80t+/GF2QNGIsXrikrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0A701F008B3;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871091;
	bh=aPkLx3wz9OO4EFcPzQWVotCCJpmAHjl2ObVuSFfGdiw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KLi4L6W7QoEsq6VFbo/SjhB8sqaGOxmUDOy+NJ8VbXoYOneQXVie/vPjmcaFcCHnk
	 F0+pfuxdt1v624Fy8nw26q4ZPOfLs2dyKfO3CNSHgwm475JCh5ZUzyC5MHabcBRJJw
	 QEbB6RdkoCLFldeNcoDVYpRK3EUHn1F/kzHz1ydsNb6yh0r1nQu74SQ2/DYsvykPWx
	 nIE6Tq7mHBEw6p75z3Vcv2w9bVRXmpLLL0NwRizUWFn6SUJoH9GafFREZIdHZRu3/S
	 P94Uuy8kKaECPF/8Eg7G6g7jK44D/eElES+kMpuZw3Ayn2R9NhV5jaYsnb8QGX0tYx
	 tNswXk74ecAYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 708295637A;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:13 +0000
Subject: [PATCH v2 15/30] libceph: move linger requests on a pool migration
 redirect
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-15-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=2432;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=1SJrmqK3wMZKlqCfMbtGS/LUp7KG+mpnMDtQJbvI678=;
 b=SZRYnbd83xRl0+qaCp4hQVOu0TB4vIWHraYF7AmpbUiSNSoatai6m7K1CKs8+K4NO3BM9Z9oX
 cJb3vS+0kxRALgPL3OOC8Pcako14zukKB6L6tgtHPkCsqoEaVcMm9Oh
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

When the source of a pool migration redirects a request and the
watermark moves, watches and notifies on objects that have migrated
should follow them to the target pool.  Recalculate the targets of the
linger requests on that OSD and resend those that move, as Objecter
does, rather than wait for the PG to finish migrating.

Written with the help of Claude Code, an AI coding assistant.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 077b9ae3082e..d267832693f3 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4108,6 +4108,9 @@ static int hoid_compare_wm(const struct ceph_hobject_id *hoid,
 	return hoid_compare(hoid, &head);
 }
 
+static enum calc_target_result
+recalc_linger_target(struct ceph_osd_linger_request *lreq);
+
 /*
  * Move to @resend the requests on @osd for objects of PG @pgid between
  * its watermark @mw, if it has one, and @wm, request @tid among them.
@@ -4155,7 +4158,8 @@ static void collect_migrated_requests(struct ceph_osd *osd,
  * were sent.  They keep their tids, as in a resend for a new osdmap: the
  * source may have applied one whose reply is still to come, and the target
  * knows the requests applied to an object it was given by them.  A late
- * reply to the earlier attempt is ignored as such.  @new_mw keeps the
+ * reply to the earlier attempt is ignored as such.  Then move the linger
+ * requests on @osd whose objects have migrated.  @new_mw keeps the
  * watermark of a PG that has none yet: without it, request @tid fails with
  * -ENOMEM rather than going back to the source.  Takes ownership of @wm
  * and @new_mw.
@@ -4214,6 +4218,17 @@ static void handle_migration_redirect(struct ceph_osd_client *osdc,
 		erase_request(&resend, req);
 		__submit_request(req, true);
 	}
+
+	for (n = rb_first(&osd->o_linger_requests); n; ) {
+		struct ceph_osd_linger_request *lreq =
+		    rb_entry(n, struct ceph_osd_linger_request, node);
+
+		n = rb_next(n); /* recalc_linger_target() */
+
+		if (recalc_linger_target(lreq) == CALC_TARGET_NEED_RESEND &&
+		    !osd_homeless(lreq->osd))
+			send_linger(lreq);
+	}
 }
 
 /* Forget the watermarks of PGs that are no longer migrating. */

-- 
Git-155)


