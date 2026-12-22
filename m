Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955799;
	b=wyV61Nizr8xM2toAoRZNcf1KcHEOWBsz6yEwuuSPrMDbN+Qn7hUITUox8312Eur8Y5xO
	 xGHwLe98BhZZCPMaZs3SXe6TzISHsUjZQao9gu5eUxK+HVAhphl9cXuwPEzAXrU8vjMmD
	 nSdeT/o9LGaLNsc6qEkXiDbIU9qYASIKGSwyo/cJmtbFTabVeoG1MP/k9Zkpk3eUban/k
	 fOn8TvN91GmS8GAGpPdfAGJKjbYrxmmSEnkYx850j+ndZHqFRm4PcJoIGNQORzQ/qyc9G
	 ptdFJZ/OKj9l9sg160x5hgL/J92im/wDkdqBXRl1eG4TN5n6yiexMEohdWlRdM3LPaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955799;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1epeHrs9/sggVCFMaC7pcx7N1PeudAXLt39lDKxNGLo=;
	b=5Yjvm3RfgheskdOS5dtwg0I72IGuS0vStE0MjDzfc+3tBruL/sQ794B2EmnDTdGF8NuT
	 tOYuYJUa3ekwTmVy7YkGvtNHfbxEF/RRYs3PsGo/RMEV602IPxbrlA0U6hQ2HyAI0NZhm
	 VZNlI62BvDWANKe7FscZDv9KzcoNFjn8taLrwltf8Sr+Yg9zEq+rHb3A/T3fVfFsIMms6
	 /PGmQ4xH4v0M1UhnVB3n9PlkYPAQXSVHOncwOkHi7vbzicDOeqtApmnqXNJHgeUmQ7zjP
	 FinTUaN6cqbIW+Zvjjxs9zjJFUNhMnsImpBYgUpbWL24LFS+KGLZG42LrmJzeChCqLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djOS3zsD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CC760A6F6E;
	Tue, 22 Dec 2026 16:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djOS3zsD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955798;
	b=Y5blzNGR7d3pO2hFWSyoBOWqey8HMa6TApNdTNaVaor8yerc4K8gqMr1dpCqsxLoC/bA
	 Pziw+7vjB9Z88my/YrOavwox0gpT2uLqiQ/xdGEBz260e6LRRQIyJX/BXe6O3OnAxZD+e
	 FAcJV7fgTkLr0nnCbvJeA5HrLkEf7oQmac23JWyF18vicivuR0pGMTfonH77IJg1jZ0G7
	 Lq9mcV9KHZdUq02D2+MP8DMfAlrb2ymTV9B2aoQCuvROrM3J1dr+7Xv75xTLQVzulVIvv
	 KQg6TKvg1J2Og+HhulY4lvnWircLE8FSiDt0uq+lZLDP28eNASedX4yquXizSG0SuzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955798;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1epeHrs9/sggVCFMaC7pcx7N1PeudAXLt39lDKxNGLo=;
	b=BnUrgTOxdBqr0WE4Sxi0fqI/zMpjMj06wwmbtrpm0HP1JffLP6DfoqS3En9v6rMvsBwV
	 hGDySKDLJ//uUVSf49LLqjOBxOge0vo3o49J5EXo8dimSqjdkb+ZnTBqXb36c0QMGIg+g
	 2hAhcvP2CXrBHNkXRYEja2A/vp3m3abxy021C8c2Wxh0RKauaTL5cPGQ1gFwEFcFByVya
	 2pNQ4e+wBmFAQ3VZCUJKw8ETSGeYJ9uWYmKXJ4DXFRwa8W0eDgM0ugCm9xtjzhJZBmN6G
	 uSrxFpynvkBEFAjwwK7qfYGWUMlF3h5q25vb6GR2zOMu4AwFUB8Ke38RUgi9bFPxL3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87B451F00AF6;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955798;
	bh=1epeHrs9/sggVCFMaC7pcx7N1PeudAXLt39lDKxNGLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=djOS3zsDC/SbxssG3FY7yMVoc2pcoBf4xQxT3KVxjgk3iS67qTTwZUYX3mxPneMr6
	 TIg3uZi6a4vbjveqZj/7T2TWHNf8yRxCk/2TvSVwtZbYgrKh1+g0WA6IG6hZIrrn7K
	 zVmrFw4PCQyjLKw96cGTr5dlwTMDnsvFskIYfdylGyqb2dbYnWQyebhA0XuopIY0Ww
	 7lvDITBL2MO3WqLkpZP+dw5pOpJOGfoQu7ek3E+DWvHRnkVnaclzL4wk7nugQijCXi
	 jtTJ9r4633RdG+UQAiLKr6sKY1dCyGFVrLOFmywMM23sepAnbft7A/ujd2DdfuktGm
	 HX6mleUl9gPhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DDC7568AE;
	Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:16 +0000
Subject: [PATCH v3 15/30] libceph: move linger requests on a pool migration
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-15-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=2476;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=zlGIhhHxklqKHkyXwOoj7ULP2qZEeGgfEMmHlm5P7TE=;
 b=NHwNe+X+ZibE3WcBKgqhzVC2ojG37lJ0nzUOCGPTSrBNHtTIU+8iVk6SCOp815x+tU6uo8kNc
 agztOhEp/4JCu2Dm5oQI8/t9UPHxte9S7PwnBgp26TBzFeTa1uu+EIm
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
index 486270063f52..59268f9b8d4c 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4109,6 +4109,9 @@ static int hoid_compare_wm(const struct ceph_hobject_id *hoid,
 	return hoid_compare(hoid, &head);
 }
 
+static enum calc_target_result
+recalc_linger_target(struct ceph_osd_linger_request *lreq);
+
 /*
  * Move to @resend the requests on @osd for objects of PG @pgid between
  * its watermark @mw, if it has one, and @wm, request @tid among them.
@@ -4156,7 +4159,8 @@ static void collect_migrated_requests(struct ceph_osd *osd,
  * were sent.  They keep their tids, as in a resend for a new osdmap: the
  * source may have applied one whose reply is still to come, and the target
  * knows the requests applied to an object it was given by them.  A late
- * reply to the earlier attempt is ignored as such.  @new_mw keeps the
+ * reply to the earlier attempt is ignored as such.  Then move the linger
+ * requests on @osd whose objects have migrated.  @new_mw keeps the
  * watermark of a PG that has none yet: without it, request @tid fails with
  * -ENOMEM rather than going back to the source.  Takes ownership of @wm
  * and @new_mw.
@@ -4215,6 +4219,17 @@ static void handle_migration_redirect(struct ceph_osd_client *osdc,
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


