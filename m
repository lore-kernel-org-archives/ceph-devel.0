Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823666;
	b=khAKynB7SAG++2F/AEaT81jjsqyLxS4wnrQSg+ZjeyNCzmFRnmsPgvvhHmpyR1+OBKpO
	 +1oEeCNWQyH5AAcFLa387xlMzbyHc92YVc/JnBKxwdeimfOSCnhESPsRtBE23Ukw8guRE
	 hanlNJMaOEbvQe0mT4qBb4U/xFNHAt8M9KUIkhxgk4MTFA9ELPLFjiYSyj1bIS1E2fTE5
	 I/c7SbCNrFq8uqjGZYbJWSvZfvWbg78m5AW/5vo0CLkDRpgAtt04U/2euwqc9VlMUKGDG
	 +jsDvaPas35puwzFybe1V1n3tv3XRjt57X2hUB1BQjqYdvZLi4hONrbQHj4MzBPsp0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823666;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jcqFj4zcqGxhMHYW5+VC5wWzvMlPEWYCVyLz6o4YUZw=;
	b=Bg0gUaxb7BawAIO9w3o2uWXrxRky/S4YqoqI816Dspvpb47U3vEehkIy2wj0jv8yhQxJ
	 15MImfdQBP8d9h5ai9k1+Xg6OOayi23vIR0VVTl/CbdkO27dioIjAZzfkNo28SJjdMD5o
	 msDf36HehzYEAzNMm5FBv5SvbcwX6zt9601a/0lnHH0omrdrqSLTPavI5vLnpQqnzzviy
	 R0RHL4jKgQZXL56XD23qWLqgamJ7Uprf5evUJQ2x1tj8RiCl9Xre0dOcVWk/+nvhXdvm0
	 UViIhrIkZSC2Fae/TIEFfVJ0L2VipsgL3TfNKEZlKS46kRGzxwO+OhJkL8F0xnqSH3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEBkjvij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033DA60A2628;
	Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEBkjvij
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823665;
	b=SpiBNOWD0egNb7pDrBZrPoLabFc9bUHUmd+0ijO+UgUaR6T0SxNlT8tkoWyDbZJTKguP
	 SUE1fB6f0FNfxqCdpoYTjJM7OvEpOa3KtkoDIjYIi9+GBDuT4LhHAq0d0Xo2Em/QtrWVH
	 Rdm/aOgfKXXrO+BaGgfC8dCO6VSOwFB3xtfx0GY56/HEt6gTnCQS6ATlj2nIQGUlAghPV
	 /+aMbG96Yvk0vp5mACfGub4Jf+TRJSO8u/eSBNnrfzYeAwvwB4O0g95g0PlRIStqrmii/
	 M5+u13nvV5Won3vST1fwyYBoVtdgjQZLmEa1E+hEmVo1qXx4tQ3VcgT/aRxaHE0Odjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jcqFj4zcqGxhMHYW5+VC5wWzvMlPEWYCVyLz6o4YUZw=;
	b=y3eV1Ys4HggfscCqXpUw9ITCNu0Dfq1GbhVzT7HuzXPLQ8nJfabSpZcWWkuX6ihPo40I
	 K+hJ0S6TSFod8qR+9HUCLvT5PrZcXURld3UIl+zDAAq0BZUP8NyluCVpKdLvkdo7XJ6KJ
	 sc5YeFwdse9glzOma3OT0VtPJK2r6bXMH43ZUNSKfnRnNJY+/BUSauJJxw8i1OJsc1oc6
	 ZsYB5EyaPH0tzIsm6I2AIGvdq2Lq+UIFOj4JCEGSsVkEhpuHQ+i2Tl/0MpxkLKXiyVUut
	 ZqX6zhi9THel7kADpKpgxeaRlL2U3uhgeawoolV+IePnn0gwaxH6ix2mvBvam55nT9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FAF61F00A14;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823665;
	bh=jcqFj4zcqGxhMHYW5+VC5wWzvMlPEWYCVyLz6o4YUZw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VEBkjvijG3XPzQQXPhTdrhgsvNgdfIjL9Z0XJgmbLH8TCmKzOxhnqmBiOUMFrc+UT
	 ycDZPFy32ydnndEvBvLb4NZgUD/Gi596a5Sdiw3c+hogW2JioV0MMpq+iTEUpOcYjp
	 8fyOiv3p50vCm3m+BWtQrcXwcaJeDE1IBx0QjctTWdHIgp2D5VYF2O6nySc5bWEzxS
	 aCjTo4spn8vuS1cpK4LemVMWzoTnSDU84G1whnBygj2PCYHbnptSITTZbEYrs+7nHN
	 WX7g8R/RpY6WWZ5Ee5vN5Wgr6NNaSvc0VlzBcEqU3vzB1+faRCzTA5yEpPln4g8KZ8
	 EVolf6iRFkn9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DEA25199C;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:58 +0000
Subject: [PATCH 15/25] libceph: move linger requests on a pool migration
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-15-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=2390;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=WdeoovhKZMzzhzFzpsZzOuJ/MT1AxnPBOwJ1HhGAFrg=;
 b=z8GmrxEHCE1pMuborgnenD7pp58KEjOEmg97YXQIjntn+niJ+pztbFeTV5Sl0+nizbI0PVMPZ
 lwRyJt4q9soC5kJYip5FsJIJQC6RoWMSGvSv7OlmxA875SzhvNveYDJ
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index aafaa57bc864..715c59268c4d 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4042,6 +4042,9 @@ static int hoid_compare_wm(const struct ceph_hobject_id *hoid,
 	return hoid_compare(hoid, &head);
 }
 
+static enum calc_target_result
+recalc_linger_target(struct ceph_osd_linger_request *lreq);
+
 /*
  * Move to @resend the requests on @osd for objects of PG @pgid between
  * its watermark @mw, if it has one, and @wm, request @tid among them.
@@ -4087,7 +4090,8 @@ static void collect_migrated_requests(struct ceph_osd *osd,
  * were sent.  They keep their tids, as in a resend for a new osdmap: the
  * source may have applied one whose reply is still to come, and the target
  * knows the requests applied to an object it was given by them.  A late
- * reply to the earlier attempt is ignored as such.  @new_mw keeps the
+ * reply to the earlier attempt is ignored as such.  Then move the linger
+ * requests on @osd whose objects have migrated.  @new_mw keeps the
  * watermark of a PG that has none yet: without it, request @tid fails with
  * -ENOMEM rather than going back to the source.  Takes ownership of @wm
  * and @new_mw.
@@ -4146,6 +4150,17 @@ static void handle_migration_redirect(struct ceph_osd_client *osdc,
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


