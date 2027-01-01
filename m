Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798826913;
	b=ISt0bv9+Wz3fFbG8vZ8w/zFARAJX2IJJwJs0RJ5yJ1TqiafVzWBxhHdC6AfU3+7OrFyd
	 A+EPPWwhCqV78O/UgWDeMhzzomWc/c7iLGoMglN3dddpaRqOyynv0MfpNGqHE5w3SM6ee
	 apl135mF3GBLJwHkmPMeQXssTCsf9raDVLH7sYMxRC2qGf45JGXnIHYGopfzqQ1WnsDMK
	 o/hmqN3GbMmjxOOgKXFBB4ZH0hnBX38sdPlSsghYtFSZzKdCjqW14TGkPD7QN/ZmQBURP
	 8r8L7gYoknTHbtxf/tV4mdgxpjFCEBQcsVudNXqrgh6maYCnOEfCBdEkFl5u9lNJrFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826913;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yrUYTahsXuMd7bsDj+XPYnPpY8oZZyt4CgmvtlmoziQ=;
	b=2/1ondmTQPtojRssnf6YgJhLdqE7bz5yswpSTh5JG7i4gOawisfNUU2TPMnzzcpvqVzM
	 fKv+Q4JPNfz7X3lbX3hJUAgRCpQ/O6ubYOfrhetn13Qr9wBlkett11IUOnu450tVrcDIc
	 2Svy2jEjVS5EaI59cM+5VtKYVPZg3dGu/ZKCboQS8JTg09xwVwiT1aOY8MMS00BLzTcqm
	 fLeRWzzr4Z/0FkMW0bA1INGrzsQFNuToMbgGowgZgmUUOgqEJEb8M85lYgy1A/Mbo4uzz
	 m4a8pErw9B2xIgMYcfDadnTdtDywTyf/PlBpzGfNLtAKfiMk8wi2K4dANFsUyJB04TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh2rcaD8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008C7606A690;
	Fri,  1 Jan 2027 18:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh2rcaD8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798826912;
	b=xkdRrPrAIRhJaqXg7bOd3js05Uf5NF11KCYYTONQHsupIxDHVBOsMqSkZJUJb2hOgo34
	 ikxyWHizNP7zf8j3MDU4D/1vdMWNIDv8OBTbvopDwlvPFgnSnVhfF9qbE6uPka9k6vPUC
	 PwyxzTC0ascP11C3oED3hKghTcmvOL3jl0baLGNyIpQJ+2VpZi3vZVuqykw7PmV3Br1ay
	 ZHNfEZDuqpeYZJIPxbn0kxO2icIXfTbowKM8FkJVVCN38qvImHglMTsOTVazMhMm/Hszm
	 Wj4NkGhsJFD19BDbn5wrYtfOl0ND4AIYqmVM5V0Cw5TotNjg0LkiY86vpdMrK/sMR4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826912;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yrUYTahsXuMd7bsDj+XPYnPpY8oZZyt4CgmvtlmoziQ=;
	b=fD7JubEnfFbcfAAhPRMonlFeg+tmchLZBcYlfzlYc2UoQU7vqSRqdaOlvMcZzIIF+GBO
	 g122ruMBRzS6IpFotpowhVsUHVISUTa0tCnhZGZrfIh3ni1IJJnD/dYqAHb/aNBGLhzjn
	 AszMb/C5zYZ4geIcrPwWH+F1L9795QoyImI0GgcAHMULJJDzbcaB9KANiVHXb70ILJvy+
	 N00e4F2zTuwMe4SOIloKsDsjLLCDNP+qPI5A8HbH0nvvHMCHXnpNbeGP6TN/cy1ildW7u
	 jCJQEowHe0OmcDI/muAtIMvfV8hDB+TPkYA+j2KioYSijfl5Ij7fXpcVh4fJK9TAsSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7CB61F000D1;
	Fri,  1 Jan 2027 18:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798826912;
	bh=yrUYTahsXuMd7bsDj+XPYnPpY8oZZyt4CgmvtlmoziQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jh2rcaD8xaDTMybYgam5JQOpWeUKhx8xhbAu4ZgMBcpEE0Qw1HxMNK5glqy14mHkJ
	 JxcN96FGQ35FNJ6OdlcVKyKCyW1k0qi586x8YL/fLoq3udCAo9pia822q2hPKX5tlH
	 HQc2tq0uPne0FZrsDwf+Dbc8ohZj08LqW9w5cysfUeJ5sQg6jDchh1tt4vWefdg4OL
	 tXINanavSJRHCWgtaWOKo9iVoRNMkT+gKy7Ezq/gx7D1FShI6acHZ7SNs4B3dT29Zg
	 5gRiL6vK2c++VfFnpjO2jlHLfmefbQOedh2US0BvbJIp0KZE3ukd4TUrKkaxzOdpRO
	 VcTTfkp/qDvdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 764A155112;
	Fri,  1 Jan 2027 18:08:31 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:08:17 +0000
Subject: [PATCH v3 2/2] libceph: don't send a paused request when a backoff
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
Message-Id: <20270101-libceph-backoff-unblock-pause-v3-2-6e43c5bee322@uk.ibm.com>
References: <20270101-libceph-backoff-unblock-pause-v3-0-6e43c5bee322@uk.ibm.com>
In-Reply-To: <20270101-libceph-backoff-unblock-pause-v3-0-6e43c5bee322@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798826909; l=2308;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=sypM+bZekPVBGDiEsQsfzi6vo/AxCNVshDgLMyNqQf8=;
 b=eenrMpmCg/yp2I6ICKYSBHcsNkEEGcYnDH+ZaEtURnXUCPZQ/kfoPZLFyc/9L+rs5+Et/0uX8
 rkO021i1Oa7DjubLl9jnHtLRPnnnITd5VkOlPO4hsrVI3TEsSyESOWy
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
index 8712b85d94c4..0170e5a08df3 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4717,10 +4717,12 @@ static void handle_backoff_unblock(struct ceph_osd *osd,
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


