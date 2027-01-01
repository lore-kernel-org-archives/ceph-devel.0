Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827595;
	b=4ihYm8jBeMDu1IsUM7BeIgD4QQP9tr70GnbtvAdl0i75gtJo9sfcD4rSI8yx8sTjR4Oz
	 ublCB2rTKsYoixObMG1dV9Lvc4XCGYaMgO1AAi3c2dnk2vTrskyjwG+qsaPHPJvqDOP9w
	 zjB0v0Zi9/uXQ0kD1+1l4FCJ65GiGn+fz4+lElC0EvWCpw1tXr/JYC9GmCKCpwqcOVjLW
	 /fBOdtR9Zyc6FEFtGrgRltqYtKsgbKClLHfO8XwjGm0QRvRMOaAxuO182T5aAUCwiMZ2P
	 adQyR9msBNLrYMX+mPx/XJkxti7bXHz01dHn15msZBJEXkKGYPX7LEX4dxxMC+sYguA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827595;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZafXjoKkmPfTzXllpB71MHH5PDsZr3MOqXuAy9Fn7Y8=;
	b=sOtI0JHJuA+BF0UZOxmOau0BIi2BFzRFKJbe8FZrT3rGAPqsaFJlMp9nBrILY7kwR3Gl
	 F0OniQlPDxfzkg+ZcotePy5WIxtlT77rw5x0xJu4thMhadIFqxeHn+OUdjJ9lN9mpuC/G
	 MeTByc521VQJULJIhReArpRWoYmaLJrXAdQtLrCIhzFivJ03YjDtDDKSNBG8AuVMfj9WB
	 7iWMc/p0kXMLk7eq+7pCLKI1wOhtx/Od6269K1OSbMi86r30TjkT4N2bJHx7NbIOv8UNg
	 qmThXmsI7/j3z0YsKjnBSQO4fwdB5rcWpYLahjEmOAYexXPIpVs6wbbZXjlu6ZNq0oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gP8lh/pg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0FB606A6B8;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gP8lh/pg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827595;
	b=Oi0OL5GmuxNglpaXnqY3qAhex7BgeSzQRyk9YzQqkSDjjPfUCvQgXKKCxulAaMceQxrf
	 8o4BArSu0hCgpAQRzW7WaIFFiHJNXZWRxdrbdY66bQD5B1w3cABzuhw6LOB6qwKc0MCXO
	 uDx187aF8vS2WW0UzN0c/y7WJ5JdAjtXl4ykV34L0xt5GBRO96nyUA39dAmdF2jahyASq
	 cf9TmymumsC59SaJ5tYxoQb0uTNBbgmkBsn+VGoRNgsVPG+BdrOZEwCkOr5nrlT8N1jFa
	 PxEM1CCkdyrg/9IrKm3uQMJ890DjWLBWJSh9vcrZ8fphXoaibfUq+9mSlvkWbdpFG3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZafXjoKkmPfTzXllpB71MHH5PDsZr3MOqXuAy9Fn7Y8=;
	b=O2eHa+KbvJL71bYY2AehGeF7eSfPCMmLqYGzZVlLxnteg4Nkb09aU1/knvLURjZNbGCh
	 574D8SAmsfrgpK+UpxYDkZkGYrtgd4iX7UU0EXHx+VrdO+uDPRBeVgmGPxJycsm66EgYZ
	 N211U480Za2OnxVAhFRmiUROgQICrgRIJmOOAyg6vbhqtsWvOl1MfDU0RQYenmI8ZKC4r
	 Hts6BCMEHOiP9xH6bLi16oVM31n//gJPvyNWLWxl4hN2y/tmnmst/pkIzDTieh5hwTlFo
	 MC71K6TCEloDzmR92355VWo3M/szNwSGahYB1JfZiSoYQocgWzZSKLkAaSpxC77YYHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B4E01F000D0;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827595;
	bh=ZafXjoKkmPfTzXllpB71MHH5PDsZr3MOqXuAy9Fn7Y8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gP8lh/pg++PIWucqebub5Ib4kyUiieovLo/kzGSyrYRe0mD/DQnQLBAEr5xQSWzhA
	 FcmpxEqOP2hOZO/kJn22JqV3cqYJpc5t/XZVLfy4EQ+6j9lRPGGB0lAhPB5WnIrA9Q
	 66QaYOLTroNVGMQLi4IsnEUjBzz1LzHcU8O5LrlQSPFUfqzTci0Qj7o/Vsghk29oBN
	 FwqWCDemfi5a698BDt0yImU/Zr3hFHPNfDgWwrhK5bViRbU7Zl46GOnKU1NCdpbC+y
	 Sf6kOeobSw2KyVnYAhKy62XRftKDv5qgZ6GfCu8lXMKk+iMLJYS9lnou51HMHUUBEV
	 f7sCv+mENhNBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FF835513B;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:38 +0000
Subject: [PATCH v4 11/30] libceph: decode the migration watermark of a
 redirect reply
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-11-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=2839;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=y6AgC0QMk9hTlujx5ImJTpPnYVxEWthyR6Qpy0tdmPQ=;
 b=fqFaGvSb9qycB+aeGCKzG/DD7uXi4yKAN9imnQTi4iivRoBIglp7nH30+f8g8vm7jj5vPZ04+
 xGdzS85fBb0ATZxibHMuyzcpDeqLI2BOx3/gxBv9/d4EeSfrzxuOCmk
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The source of a pool migration redirects an op on an object that has
already migrated to the target pool, and passes along the PG's
migration watermark in request_redirect_t v2: the current one, or with
ceph PR 72783 the one without any advance whose delete has not committed
yet.  Decode it for the next patch.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  2 ++
 net/ceph/osd_client.c           | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index f70989c6886d..491d0e4e0d4e 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -19,6 +19,7 @@
 
 struct ceph_msg;
 struct ceph_snap_context;
+struct ceph_hobject_id;
 struct ceph_osd_request;
 struct ceph_osd_client;
 
@@ -288,6 +289,7 @@ struct ceph_osd_request {
 
 struct ceph_request_redirect {
 	struct ceph_object_locator oloc;
+	struct ceph_hobject_id *migration_wm;
 };
 
 /*
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index accc30ef84ae..c5042365fa6d 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3836,6 +3836,28 @@ static int ceph_redirect_decode(void **p, void *end,
 		goto e_inval;
 	}
 
+	if (struct_v >= 2) {
+		u8 present;
+
+		/* legacy osd_instructions */
+		ceph_decode_32_safe(p, struct_end, len, e_inval);
+		ceph_decode_skip_n(p, struct_end, len, e_inval);
+
+		ceph_decode_8_safe(p, struct_end, present, e_inval);
+		if (present) {
+			redir->migration_wm =
+			    kzalloc_obj(*redir->migration_wm, GFP_NOIO);
+			if (!redir->migration_wm) {
+				ret = -ENOMEM;
+				goto out;
+			}
+
+			ret = decode_hoid(p, struct_end, redir->migration_wm);
+			if (ret)
+				goto out;
+		}
+	}
+
 	/* skip the rest */
 	*p = struct_end;
 out:
@@ -3952,6 +3974,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 
 	dout("%s msg %p tid %llu\n", __func__, msg, tid);
 
+	m.redirect.migration_wm = NULL;
 	down_read(&osdc->lock);
 	if (!osd_registered(osd)) {
 		dout("%s osd%d unknown\n", __func__, osd->o_osd);
@@ -4062,6 +4085,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 	up_read(&osdc->lock);
 
 	__complete_request(req);
+	free_hoid(m.redirect.migration_wm);
 	return;
 
 fail_request:
@@ -4070,6 +4094,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 	mutex_unlock(&osd->lock);
 out_unlock_osdc:
 	up_read(&osdc->lock);
+	free_hoid(m.redirect.migration_wm);
 }
 
 static void set_pool_was_full(struct ceph_osd_client *osdc)

-- 
Git-155)


