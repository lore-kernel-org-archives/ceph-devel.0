Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827601;
	b=DMiMFGwA4V5tEj383cw0OdtIxibfcF1363elU8lLo6Js6fqE6InOllFvpBHlfjZGdUck
	 IYmyMsiHam4shDNRcjHDJM03T26n65VFAm9m6rRYV6FEHgqTg1yNPDp/vZy2suneGggd4
	 hyKPmQf3jgo3FrnGg7J+pSJxJtleiFNcXXiq3Nb5u0uXNtkPThfKbyfQufkQpR4CU+ZCs
	 /NTl7Jz2XYomrOu1ELDHA+Qu48T84QM4x7pRzjhiFpe/f/dK/yvwxsqWNLUE6JCenNH3u
	 QaPvIFsN5Dm1cV264pscXUi78T0ZPXAy6R6urwfBDOybKJ3UZULL0F3Dsk/Fq6cpHTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eAqsW6BBBc0o/95Rze2caJ7+cw8JjOvuSbgbUFTES/k=;
	b=lYGgKuq3Q9QFyOR3lxOdkl8U7Zart8XzLmC1tBsK23jZSfxwpsUnQNZD+1oSa2yVJYCE
	 G251uz1pHQenx61V0ytHeij3QqllXZVSnDVICk6GnyYg+e6C051HWjezW9k0iyZ+ELwye
	 DCEukJScLmxTykhqP8FPS4UF3ov9nPG+XMeTW4A3Vu2s19GiE1eKV32xy24MZftSm1yVk
	 nTO+rgsmvJz3iCjWDmt9N1cdr4jpxiIPZklgaMbvBhMbfYzq3ivnY7ZKRQVgF2OkFoQY7
	 JsIWY+H5Gl2h0Rte3gM79OUxpXxcSPulROpNX4hGIuczW4IlDuJQkU3+suMF4e5nK8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ9ccCMR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6065060A6F6D;
	Fri,  1 Jan 2027 18:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ9ccCMR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827601;
	b=HAjwLT8ys1ee2MT85YPbYopDGWjEguLusCMVKDAQMT6b4D0wuB4ZsOR+7ZWqAgaC+wCJ
	 sGSHbJMyRjfcojaizJgGBxB+2uxRxdOY+FbFQrvF2jYUSTZKnyziLcIZtrhcDKCkbblxL
	 jJmKRqzERVhxJ50aBtqM6YwyMXuyIoYv/gph8RmvK33yUzLESSWe+SjIbw5x/zDFV56KK
	 RKPwmcIni3G9QYZZefdq2hnDs1JrXAExybNSBOlIUdDir37qCaLLcq/+D16465KBQ7kTL
	 npOOxI4AYqliQBgsvbEaDVR/iSm4f2NIpb4FvaYRTztbyMNkh7ACdx+HtNmZcjdVrIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eAqsW6BBBc0o/95Rze2caJ7+cw8JjOvuSbgbUFTES/k=;
	b=WzFOo/u1m61PvZCEHfdVAbvM+RiM/Kg8EmYLQS0hOa27iO/C52HRdOulD2uAaVViwz78
	 vIk4k2vLrTSF5QayNd4PjtC1flgNVNB54AmHKSA2uSJuAt2MaU5sCk9yeZ5g5UNyp2fFA
	 ZgyNU/GYnSu07kxmLU6xdmlHhDsP/nI5ZhAwUVw6ELxRXkxXzQYK4awCQmRqeCKFxFHaP
	 7mXkvSQtugdAfc4emIG+TfoZqTZ/U+a4HwionG2ZL44ltSwYyXt9Tcnzk0Iq1TS2orkpb
	 fw+XHhrk9THlSFRAyUk1xJ8H84rveF9olvrJynlVyHbPyRsb7V/PgFXLHyZB/qWerLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C2661F000EF;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827601;
	bh=eAqsW6BBBc0o/95Rze2caJ7+cw8JjOvuSbgbUFTES/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HZ9ccCMReknt6UhU8VNQbumEbJ6ylmQE+spbvDqbVWg8Y+romyE5xvL35Dj5FwYml
	 ebGtwMy+l+0cY52dC8iXGC1+3PkJaF0waIuV8QQEh0I4VZglVGum8w6qCkskn4b/EG
	 Uy6CoJ/0jTucRfGUI7R96PyQTWSQ9X/t6aDKwfZlV2OSXfm3XbzFhRPjDaTFqesOfs
	 puA9cLKgMXYoylrvCQ3I7SDD+Hf1W0KHUm9MvaBZlLRHlvmH25I1EjiApx51mRHl1t
	 KjeQiEejsCm9Ax3IlBs1iWmJziYLHBoyoUoqcp3FD//LZR28zXC5+0GA4vLFb2YsFU
	 dV2uBSA99aFzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A00755175;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:56 +0000
Subject: [PATCH v4 29/30] libceph: advertise SERVER_OCTOPUS and
 OSD_STRETCH_ZONES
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-29-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=2630;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=e7OYHufKz/hXP3GUfvxDF/UyaRTs6T9yKM+y86oqn6o=;
 b=hT2F7bVVG1E1HepoknN7tMm9MQ91r8Zil/m47fVYHZEVIQJlTHHdUu0As2Y8leRC5pN9pIgp6
 MKY/kBt91D8DZKETPYN7fA1zJYMCY3KL1fjeb0qFBzI6YOo2FqJrCmA
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

A client gets pg_pool_t v35, pool migration and EC direct reads for one
feature: OSD_STRETCH_ZONES, also known as POOL_MIGRATION.  It reuses
bit 54, OSD_HITSET_GMT until Octopus, in incarnation 4, marked by
SERVER_JEWEL, SERVER_MIMIC and SERVER_OCTOPUS, which the Luminous to
Nautilus clients that may still send the bit as OSD_HITSET_GMT lack.

Define it and advertise it, together with SERVER_OCTOPUS, which it
needs.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/ceph_features.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index 69b655543b8a..4aa0bffa0be4 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -10,6 +10,7 @@
 #define CEPH_FEATURE_INCARNATION_1 (0ull)
 #define CEPH_FEATURE_INCARNATION_2 (1ull<<57)              // SERVER_JEWEL
 #define CEPH_FEATURE_INCARNATION_3 ((1ull<<57)|(1ull<<28)) // SERVER_MIMIC
+#define CEPH_FEATURE_INCARNATION_4 ((1ull<<57)|(1ull<<28)|(1ull<<16)) // SERVER_OCTOPUS
 
 #define DEFINE_CEPH_FEATURE(bit, incarnation, name)			\
 	static const uint64_t __maybe_unused CEPH_FEATURE_##name = (1ULL<<bit);		\
@@ -161,6 +162,8 @@ DEFINE_CEPH_FEATURE_RETIRED(52, 1, OSD_PROXY_WRITE_FEATURES, MIMIC, OCTOPUS)
 DEFINE_CEPH_FEATURE(52, 2, SERVER_UMBRELLA)
 DEFINE_CEPH_FEATURE_RETIRED(53, 1, ERASURE_CODE_PLUGINS_V3, MIMIC, OCTOPUS)
 DEFINE_CEPH_FEATURE_RETIRED(54, 1, OSD_HITSET_GMT, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE(54, 4, OSD_STRETCH_ZONES)
+DEFINE_CEPH_FEATURE(54, 4, POOL_MIGRATION) // overlap
 DEFINE_CEPH_FEATURE(55, 1, HAMMER_0_94_4)
 DEFINE_CEPH_FEATURE(56, 1, NEW_OSDOP_ENCODING)
 DEFINE_CEPH_FEATURE(57, 1, MON_STATEFUL_SUB)
@@ -207,6 +210,7 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_PGPOOL3 |			\
 	 CEPH_FEATURE_OSDENC |			\
 	 CEPH_FEATURE_MONENC |			\
+	 CEPH_FEATURE_SERVER_OCTOPUS |		\
 	 CEPH_FEATURE_CRUSH_TUNABLES |		\
 	 CEPH_FEATURE_SERVER_LUMINOUS |		\
 	 CEPH_FEATURE_RESEND_ON_SPLIT |		\
@@ -230,6 +234,7 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_OSD_POOLRESEND |		\
 	 CEPH_FEATURE_MDS_QUOTA |		\
 	 CEPH_FEATURE_CRUSH_V4 |		\
+	 CEPH_FEATUREMASK_OSD_STRETCH_ZONES |	\
 	 CEPH_FEATURE_NEW_OSDOP_ENCODING |	\
 	 CEPH_FEATURE_SERVER_JEWEL |		\
 	 CEPH_FEATURE_MON_STATEFUL_SUB |	\

-- 
Git-155)


