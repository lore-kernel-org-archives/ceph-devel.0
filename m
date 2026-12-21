Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868964;
	b=KMdzEZVoBaNep7VEKtM3Sf+31U2/v6gWN+i3llzarHmi4ss+u4jkPEwCPbrNUh1o1QUV
	 yJt54WFON+vTZxIC2yGd8RLxRyCaxNrc1AkbLhIKrUsERTxqlZGpKjZmj15fRiBAYGRYZ
	 J3zpZ6l7KkgagD09bPbxAZJtjil/rBA0eBLgr8LmXaQpn7LjcQsO0W6cWVvBzmsHCvng6
	 3s1T8lW2AEYbcSCmTheCP2XCOQjILLKQOfcQazvIVBITqLbUk9NXOgo+lOxEt/RuhYGQ3
	 +R8zggx4CxeGPFWPUZFXlqjUM3ruyTxGEPhwqcW7ZCXq0qlufoQZCtiWD3e3tmP2Abw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868964;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iR7JZ7eE+GWiPLJCWFDtuTATKw0eitKijiFeRLfx0aU=;
	b=tWAJshmsGAsnJUJoLI2f2MSXbojlomuQA6c3kY5/eh4a8D3aps/kivCJhcOHghdyeJlI
	 4k/5bo+6iOsPQ0CgvBlkx6Ff2nf7kogqLM3NJ7jVZOGSqS5LJTn8vLmULmtkQsoNQoU+0
	 IQOPQLQcS7bHer5L5IIAcany/Agon2Zls00IBCawcQ3Fj6/YgzV836YSQZ9FPoRD23Oq4
	 CU/yVekbqqg54l7BTAh7iS3VnzKQH1Dhn08fdVjs+y2PHI9s1vM4zrV28UWZBAl79x9vy
	 xLkvR+96tMXIE4psyJImuJVhzXQnji9K2rXYh0ChJ4WunA9a3YYtYWjOkTwCNZBIbgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ydx5PFu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6919D606A31A;
	Mon, 21 Dec 2026 16:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ydx5PFu2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797868964;
	b=VBs21xxPv4axjor91jvw3cMHvDBGYvkc06cL6oAMjkDQB9Qner8K2Lmagzj1gKkQ8TU+
	 DyNjfRZPkclvdebkcCZtR4SYGFnsfi7OcNEFhd89t73yuy6NrN2DUTHJLn4NzQyalhBOf
	 OOm+bpBFP0hUFKsjpg9RyHOGyMH43d5ui0SgB2mkziHQCdy/dXqxC8KZykcmNTdmzSs+Y
	 d+FyMqNjg6i/NjZTahQyxcL5MxCtYM79A9mJ3ZmokExJ3oDwlzaWl3KQp9x3Nu55zMj4P
	 zJp33/h0rzH1/D7Owp8790EIqz8uN4v3DlW3bfpLmXm4D87/Qt0+b9w0J2F2p2LBKug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797868964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iR7JZ7eE+GWiPLJCWFDtuTATKw0eitKijiFeRLfx0aU=;
	b=V+szgRE9Tzjl7aAgwdeDLaKxeLq1ymyHuKyvNFGy8iV0hUrY7qwLN2NRPZJ4lcXIRqRj
	 NPpYDWkU43xc3QG3XLGV2pAn7CVro7oFyzTXqn6Xt7D+KMv7aZ8Rhl4R/xoX/xxc9Rgj9
	 dLL8RLa2x+3EtgzWE26nX55m8h8nf05TsxInmUnxxvfVmO/u9MEasmcCr2P2ZGWETrBpH
	 oRMXkmJwfg1jZhu1JBmuHDeJ0WnS+KV4HDC2ir7K0jgq3dqVpCJdgAi79IIfZC4Ri3454
	 /cCwx+5OYoyK2QNL+00jcnCmXL77JQoF9VAkop4emyIo87efBFDMq1r3DNC+fobTYDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 865F71F000DA;
	Mon, 21 Dec 2026 16:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868964;
	bh=iR7JZ7eE+GWiPLJCWFDtuTATKw0eitKijiFeRLfx0aU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ydx5PFu2iDsA9TtPJT8JZ1cgTvpexLsLCeVswlxtd6uwWdO5Yk+6ph2+/bYfJHSFg
	 y/X8iZrzsGIqIVQAj3wJfx0iyI+NoYkS5iT2yTBlm6D7wl8hPlRhq/S9t9Af9+wZOL
	 G4XTha2S8zqrRZOy/D+NHJuOqXnAhICx0bfwo9U7w+b3j/TR8QZkW9kbYzmRkoWj1Y
	 xIDFMbJmpLdga2TNq33tRXWc21zEEFI78fU7xeoLECyJk/+61b+Dao45tkcPb6ri8o
	 oS4cmFJMmtFLtxR4BQ9AQ5JD4nFBuedSJEI3tLXuaBgQt32+LqRznfLQmHESHHApcN
	 F5nloGQ4MviuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D21AF5633A;
	Mon, 21 Dec 2026 16:02:42 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 15:58:54 +0000
Subject: [PATCH] libceph: don't send a paused request when a backoff is
 lifted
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
Message-Id: <20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ7CIBAAwK80e3YTgdoEv2I8AC52bQOEFWPS9
 O+iHucyGwhVJoHzsEGlFwvn1KEOA4TZpTsh37pBH/WktLK4sg9UZvQuLDlGbMmvOSxYXBPCONq
 TMZMfyVjoR6kU+f37L9e/pfkHhec3hX3/AIZ3dsOBAAAA
X-Change-ID: 20261219-libceph-backoff-unblock-pause-f495336b4e39
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797868962; l=2813;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=9G+iE0kZRBinyADI4Qwodxt+xWoYWMS84nHrCq05swo=;
 b=xf4P/w3nLu1X4H3kEOMbhlY/isUMsijYx6drmN+cip2SvjAkQ4Dtx0tpnsGWD9X981tXmBSST
 AE44igyrrwFD3T5u2QkKRf+n3AJrIUscheRqdXM8c442vNxgB3y0v1n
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
on its PG (for example once the PG is active again after falling below
min_size).

Skip paused requests there, as kick_requests() and kick_osd_requests()
already do: they are sent when the osdmap that unpauses them arrives.

Written with the help of Claude Code, an AI coding assistant.

Reported-by: Alex Markuze <amarkuze@redhat.com>
Link: https://lore.kernel.org/r/20261218161255.4032691-1-amarkuze@redhat.com
Fixes: a02a946dfe96 ("libceph: respect RADOS_BACKOFF backoffs")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
Alex Markuze found this in review of the EC direct reads and pool
migration series: handle_backoff_unblock() sends the requests in the
lifted backoff's range even when they are paused.

Tested on the ceph-client testing branch (52117d176e39) in a QEMU guest
against a Ceph main cluster: an RBD image whose data pool has one PG,
two of the PG's three OSDs stopped so that the PG is peered but not
active and a read of it is backed off, then "ceph osd set pause" and a
write to the PG, held by the pause, then the OSDs started again.
Without the patch the write completes while the client's osdmap still
has the pause flags, as soon as the OSD lifts the backoff, and the
object holds the new data.  With it the write completes only after
"ceph osd unset pause".
---
 net/ceph/osd_client.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 683695e38ffb..3de4da9f2aef 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4672,10 +4672,12 @@ static void handle_backoff_unblock(struct ceph_osd *osd,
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

---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261219-libceph-backoff-unblock-pause-f495336b4e39

Best regards,
--  
Alex Ainscow <aainscow@uk.ibm.com>


