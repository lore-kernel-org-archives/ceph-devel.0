Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827598;
	b=gwiTjfAjV0bd+wrOHLIdteYsaL6Z5bjQEaad3DpLC3UNusEzZ6OKZasQ6hGZBA5XUyHm
	 KGrdECsQtyVOA1SwNnNlNHMD+dXzjcjxz6XnaUorvlxZqxY9/V6jY9Ntair/5dYh7/loh
	 /wF3eddpMBvqzjtMG27LkuLB7ikNMJcEfogWAc41oV4xqTtlHfm/8IXoT89RKLwcmfTmQ
	 Vd5wlqseZWtiiHimGrrNb69Mxw2qHUGqKsQLV4IfQYmmrl8/PGV8W/cfqFcAjywI8HVZ8
	 kGzDPN60jbV7qIT2mABxJtYWkqdc2UH58pP/AvfLsWNB/qe38R7K7jW3tkp5jEILLOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827598;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YyUr8evUMLzkyukWIzy3qh1LhZfqzV4kI6Yvys2MxU4=;
	b=In6BACnO5j0sqOw9MQorUrfP+ttBlGIkigD4/vtJ9n3maANzC8VbAXGSu3PSC0vuAx6Z
	 dClL2RDxcOk0o3bq+Wc46WZ3GuPH+/FHTfFpjE7qZ6kPsoQoclyIenQvI/9tpdu/SzsfJ
	 AmXn7OwzxEsBOtIw4G2gitPCZGPJ40/lFxBsZu408JLIyW9ucoKaeNVJL9L5BnqLwXvuV
	 tpu1bLVkFCoUTkFjMON8dAjoUwOAfZR9QzHKC2zsta0YrTPidXUyZK6TJpURnEH4YEu4y
	 ZSvK8/+MIccvExsXwLHEDMLMHSZ+F+Tnch4UgFhuxU6DM+yj7zD7viGOFwVEbhkWxGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Txgo9iN7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302E5606A698;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Txgo9iN7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827598;
	b=o/2aqxSgSPt5c5oycAzhxa8FNPyymwZa0l60mZhQmzp6Y2xVzK/Yt6RKybRAUGE9GLmg
	 8Cja6STe3gm22rwEPrRPnPHFnv7wjN2n/ay9Sf7PD3qwMwGkDWTU1EijgoriRiQtFUXSr
	 dFjAAdqomAu8Nl59MRYr+cabrK5+ir6T3dUsp2xRy7VcwnUvpAfBCSTI0Px6rQOQWrEZL
	 eJCxuwKJibn7Nf2eNvaGN21kV5y0N2KFsq3+bYd1qOogFux0d35DNd9xCRnB5Ejk/ds5W
	 so+6rrFg+qyYAiYvHpw56liWAXpkiG6ffpNaeViuklFWWD4VbBrZDDUoPMFHxAdOxZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827598;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YyUr8evUMLzkyukWIzy3qh1LhZfqzV4kI6Yvys2MxU4=;
	b=gFZcHryDlEp3Wm3cT0HOSQa3ZpCXPMCzgnYA3Lf1QAys6tF8OQhI8HRJX3Mbo4ImjYkW
	 4/T2shp6r1RC10lTpp2iFxhv71ve9BQC9Mgvafaf5rX8buyc9bvyW5JceTyKgHk/GOiaQ
	 e50YDdTfrpyvb253yNHXMQmS7s8U8fpHihP469X9+HvDLbMRqyA6UdRu+8X8oYQ0v2MMc
	 Uh3tNRm3LJF3KDqnV17ZtBv9BuFBhpSDQ3jEHISuTgBcV7G+455rYHhOV0yXjkUDnKrTm
	 luoEbd5TJBJWU8KvIXHUz9cg6P5qLEB5AiCoYtWeIUWqB+tcpVn3GV+RqwqG4wROxQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9B1F1F000D0;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827598;
	bh=YyUr8evUMLzkyukWIzy3qh1LhZfqzV4kI6Yvys2MxU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Txgo9iN7+CQ82NnvceHExxpKp8K2W/xiB8nyY+DfCjeuuupAqftQmEuXtMaJKmYkI
	 Cr8eGQqGJhHHDx5ww99hj2dHJHQkkTn0sMUujgUBm+B5DyO+l3UhAjHPYWrcHf0JWz
	 kg4CQZ1Im+xiugcx/SWFA9qHKJJDh+IEuqhIO3V0qYGwcwGVIhnP+alRHlTtwrZNyw
	 q+dNeoWDHYIURgkouGR7xlhcC+JKr4hNxF5XrJGv1AKHNrcLQR4ZC0dosCdqUVss/2
	 nxIqO5EGtm1gIBCnigKrgTar8L6tQvcJfcQRftdRv2L7Bo7PiKZPtKXoWPGuyeexVp
	 yJm+tAAlgZFIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BF2D55147;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:42 +0000
Subject: [PATCH v4 15/30] libceph: move linger requests on a pool migration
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-15-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=2476;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=IQVlM0WY9g0/YIgf5SWbJsoirKU5cTZgD2EA+qR1nmc=;
 b=IbrSm9bOkKJVpJwLxxDEvV2xqJVHVYHqnO20MGOqPVcBPPogXj68gQwHRxoBntO4VvjB3Hk4D
 tEFFFzR95r2DxXbDV61xU7k1yZ+9uc2YZEgKC27QFWJTgbps8yAyn+p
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index e6d3eb177dcc..954bb5a5d57f 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4274,6 +4274,9 @@ static int hoid_compare_wm(const struct ceph_hobject_id *hoid,
 	return hoid_compare(hoid, &head);
 }
 
+static enum calc_target_result
+recalc_linger_target(struct ceph_osd_linger_request *lreq);
+
 /*
  * Move to @resend the requests on @osd for objects of PG @pgid between
  * its watermark @mw, if it has one, and @wm, request @tid among them.
@@ -4321,7 +4324,8 @@ static void collect_migrated_requests(struct ceph_osd *osd,
  * were sent.  They keep their tids, as in a resend for a new osdmap: the
  * source may have applied one whose reply is still to come, and the target
  * knows the requests applied to an object it was given by them.  A late
- * reply to the earlier attempt is ignored as such.  @new_mw keeps the
+ * reply to the earlier attempt is ignored as such.  Then move the linger
+ * requests on @osd whose objects have migrated.  @new_mw keeps the
  * watermark of a PG that has none yet: without it, request @tid fails with
  * -ENOMEM rather than going back to the source.  Takes ownership of @wm
  * and @new_mw.
@@ -4380,6 +4384,17 @@ static void handle_migration_redirect(struct ceph_osd_client *osdc,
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


