Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798408775;
	b=OZdjIIid+/zILNgqOogLbOB2fH21lMsZgGy1N/B/ljblQJa2JosW/4G2qQu42vJmpeZm
	 XAaCG4U7kJyu6GZ5sj0ra/LClewUobGFPEtWuSXmZBzHR+MqlD82Q9X6aVKM1n79cNlQ6
	 aVbY3hj1Jk0myppT0d5tf1UfWvabAqkehvDQpNPoceSABFCTuHWQrtwXWVApJ5bgn+L0Z
	 jeYF4W5NKPfRSPITap+lYcTxUvzdXxykizxn0hjSF0pn0/bNKnQwki8MCAj94YW/HBFd4
	 Htf3QQrpYlBeIpl3jz6gMGLJpJuEQaNKqS+rg8tmKO7GCh6p9c151UcSvL1eHkqSVeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l6s7gDN30iTLEqYRq9BfiggxgHuEczYS31rwcRH8lzg=;
	b=ZPpEPSC/FYdwLEAXl879R0K3jA5/kuslOXY1nGt6bPgFVr4PwtqAKme9gjUNIL4DrrAa
	 icM6+fyfwA8VBh74l3/G3p1z/9YAJNKkn9O0I9YpopfN027XqQo/SrCkoFJexs2oY8P1p
	 wmrmT15Vqhy8YIXUTj4o3BfmzmsiyvszZzCeNgTxxkL9P8zpREIAweOJ7dW6c5dsQb4Wc
	 Km5RZdFbFbokwkHNm6XoKWWVS3I1k2/DGzNfJlk7X/Gg4a+tIu0wEsl/KJjGgFrNxOVUr
	 Vtg60ytz4adcLnScdsFd0NYKTVlhz0TnyG0noojEZmlPMmetkKPKs3v9lNkIDnJtp4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EBOG5FS/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A4C606A331;
	Sun, 27 Dec 2026 21:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBOG5FS/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798408774;
	b=oc+OaMrXDIy4NGRAOYJscAzdWif6pn6fqSUTFY3RtyvkcPkOo9osamQ/+H0icXC/6T4Z
	 HSITjpvuFb2MNEcMVnHjpM4O0Vw5w8X/yQukWIVpbJ7idcULfMalITajTBJXgl8yKuQz2
	 JZlU59zd2Rf0ZqeyhgZC9FOiaAnE6dxFry8wXuCsY3byryF+yzwqlQY3xRq0Nvea5sTgz
	 m2oJJwiaIWdTVtEtt2UTzP2UIsPnegkIMOrVWKXuoJLrwOHb9QU69myuUwKuJMTG8EdHb
	 xlBFRF4Yf5V9+1yGpfsvYjINCzDTdjnAZDibyumcR6UCXpKLEtpUWzDx4FSE4Y1b6gQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798408774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l6s7gDN30iTLEqYRq9BfiggxgHuEczYS31rwcRH8lzg=;
	b=Qt87SmYr3gxLaUB+g9yfXlUwJnxvd2De/q126Spv6zhn1vSNyKuKJen6nFvV+mE6Nc0Z
	 1R5djI24e3EJWgawxqKbwf/Xf9Kind9VEcBt2FAloY/GkFL6XfCCas59D2TbB37RGbxeO
	 eguMWkjDmT9jG9HfSwm8QNE0Z41JJLnzHTLiGRbbHP3d2xvfjzW5HNV+SKxrmNLpMngCa
	 rWxh2Qm6iHdOPILQGAIMGLpKBKZokHBLbeuA7iyOp9qYO0FqO/ng2AUd6cOfJw7N8c/sG
	 frM3ixBRVgRRupmfokv3ahFrKf+j7InUOP2tZXY78IVWLT278m2xwXJEG/YlPFhQ4+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 505F11F000DB;
	Sun, 27 Dec 2026 21:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408774;
	bh=l6s7gDN30iTLEqYRq9BfiggxgHuEczYS31rwcRH8lzg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EBOG5FS/9N+htBZ8ECotqgIu3caLkJpOy6TniROMUT0UHJRoH/a3TwwcU/IVv+NpZ
	 t5bqtTlqNBWjflTDpp+gMkJqm0ReLbLsouaOikxt5KglZp172u++51yfc65YyxQTbt
	 jp+ZLGshjp7DcpyF15ekve/Ou6elQvHtt6zSwDZ+ql+Iqod5vkUFuoTqaT4hgMaRwO
	 jUgom2fThtOEmoAc7J1Nz494ksauYZVsit2hApmHsMYLHrK6bhC5E+Vvw2/g0GSrfO
	 1Xn+w8ETxXbM1jgrkhLnebLEmiNT9d4CtXpMP9hFRaRvaCzrRm27NuJybN9UqfRu4R
	 mTpVldX49oDLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D42E5581E4;
	Sun, 27 Dec 2026 21:59:33 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Sun, 27 Dec 2026 21:59:21 +0000
Subject: [PATCH v2 2/2] libceph: don't send a paused request when a backoff
 is lifted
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
Message-Id: <20261227-libceph-backoff-unblock-pause-v2-2-a05e326b8ab5@uk.ibm.com>
References: <20261227-libceph-backoff-unblock-pause-v2-0-a05e326b8ab5@uk.ibm.com>
In-Reply-To: <20261227-libceph-backoff-unblock-pause-v2-0-a05e326b8ab5@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798408772; l=2308;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=9zSZde9LJwM1X2ZA1Yv8N8iPxaKIQeFNpycwkwI67lE=;
 b=uak5vKH+4qHDsOKuwD9a8Vx8qCvmIWmu4VLlQM47H+6eY0Xa23TOl6jX08uA5k7BNoZ2QCF6M
 oB1bwEsRGCLDjmrVX5hAWMpH/lcTc/zN8KWZdBz1kY2Aiynv//03n8Z
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

handle_backoff_unblock() sends every request in the range of the
backoff that was lifted, including paused ones: requests held because
the osdmap has PAUSEWR or PAUSERD, because the cluster or their pool is
full, or because the client's osdmap is older than the epoch barrier.
send_request() then clears the pause and the request goes out.  OSDs
don't check the pause flags, so a write held by "ceph osd set pause" is
applied while the pause is still on, as soon as an OSD lifts a backoff
on its PG (for example when an OSD comes back to a PG that was below
min_size).

Skip paused requests there, as kick_requests() and kick_osd_requests()
already do: they are sent when the osdmap that unpauses them arrives.

A paused RECONNECT of a watch is skipped as well.  On a full pool this
would lose the watch, because the pings still go out, but since the
previous patch a full pool no longer pauses a RECONNECT.  "ceph osd set
pause" does pause it, but also stops the pings.  The epoch barrier only
holds requests of CephFS, which has no watches.

Written with the help of Claude Code, an AI coding assistant.

Reported-by: Alex Markuze <amarkuze@redhat.com>
Link: https://lore.kernel.org/r/20261218161255.4032691-1-amarkuze@redhat.com
Fixes: a02a946dfe96 ("libceph: respect RADOS_BACKOFF backoffs")
Cc: stable@vger.kernel.org # c0fe2994f9a9: libceph: make calc_target() set t->paused, not just clear it
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 8ef462b7051f..5a0b217aaef9 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4725,10 +4725,12 @@ static void handle_backoff_unblock(struct ceph_osd *osd,
 			 * Match against @m, not @backoff -- the PG may
 			 * have split on the OSD.
 			 */
-			if (target_contained_by(&req->r_t, m->begin, m->end)) {
+			if (target_contained_by(&req->r_t, m->begin, m->end) &&
+			    !req->r_t.paused) {
 				/*
 				 * If no other installed backoff applies,
-				 * resend.
+				 * resend.  A paused request is sent when the
+				 * osdmap that unpauses it arrives.
 				 */
 				send_request(req);
 			}

-- 
Git-155)


