Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955805;
	b=Ct+7TxR2AZxrxn+ABvlyADzyMtHuFjfU2WUnHdiIpX1pNWrI9Cnnn8TbTwHvkkLGNKt4
	 TkWR+YAUq1r7BoFgqV+DRRB5hXVkTAVfCjrHX1i+QoowXpZBEBY0XvLSb9Lwg0/BucOAG
	 kPha1Clfqtgwx815mE0YBQayxeZcfSO5NntfAc9f8hhHSlVCgCjo/iN+QIes1JkxE+DwD
	 3C4wthpJ3/cfEBz7NfRGA5g+DKLUs3ZVKshOQg7uqWANznmr6EaAOUvMhDdFTu4vDZV5X
	 ixnbqNGUgdrwdeUi0SCPdeQgUx7Dt6tdb+FINTkMKbF607KDafIaKJwYBwk0+n3rgIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955805;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eAqsW6BBBc0o/95Rze2caJ7+cw8JjOvuSbgbUFTES/k=;
	b=dOKxoxlhpP1nZuNS8weaOofOkISkB4uoYE4r9aRSDH7ws35Uu5Bqlnckz6+GVBvfnOoj
	 KpqxdSDplsxDtNjBqQ+HreR5zhQ0QWRWAWxJVHWq0lpBitRiEC+jF3LDYfFucvyhU+b2B
	 1Sj0CHVgjL4U8pa3yX7eztkvuDeeANH9BL1FImLJ3diNiOKgl0v/YAIYJO9dbYbGJFiba
	 hMUmSEI509Vl36GkkNyLa2XAl9KQImzSPmbi91FObiEu4U4B4upVZgqQti3VHSUtJ9fBg
	 9GLXr8jwNp51vr/VJX6wHUz0ZrKDUSGv8ktYJfQ4Vcg2rqpcxgKTKyGuYieJMu0COiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjxyd2nU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63D4606C7A7;
	Tue, 22 Dec 2026 16:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjxyd2nU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955805;
	b=MlKtTM7GE7P9kjWMUq0vWCTVCKWy+LUumoDeoR/Y6SGDBOVSqzBaqoM8Y/y1/EOU0Pjx
	 NLOwlr6KWsinhQ9Zab06LjlHF7FBL4gze4IAvZXBMjfXdLdYd/qZV3xbA3+bnJ7sIMs/K
	 lopJfb/5Mxhkvl7OuF1bTnDUbySaTBX594MeTf4mJcevHF3W3ORS1HTWir2Pv1Fpq8hey
	 75SWuuU4L+vKgtBMoIqWC0xKN//IiYbe5JaXquckDN4TlyT9jCVpshPpe/dOD+XsBwk/y
	 Dhwu/PKfhz8Nttbr6+f964yKgHqIc+NVn9m8CI9TQRCDyrjgoRwF9lkclGymqPOL0+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955805;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eAqsW6BBBc0o/95Rze2caJ7+cw8JjOvuSbgbUFTES/k=;
	b=zMWQdqq3huibDRDwehU1H7Zp4bjZWeXY+LlkDOsNA3J48NNRJrzbIeutHa2u87m7aP2J
	 n7GIwQOLb4zVWk0ftbIgLFgsjyAFan39+1DfwQz/mGWHzgIpiCkKzS41SNou3Wn/e68h5
	 hF27OA2mL17Fl+/cuID1rhPSDqwJ7MYxg+wZkHwF9JkKVTt29MFtWO/t9LGiZcsEBgoCs
	 zEuj/mQYgkZZch3LOjXT+uTIATlPXpqZm3vFd2fDoHKmE/YmMbGfOeo4V+B71/lDR/vma
	 JDFl/Pjuc9cdkYuUIj2wudlbIx8yhovUiZAUhPHnmuja5a8Xq9jPiFSmqKz82gJWZ1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C62B1F00AF6;
	Tue, 22 Dec 2026 16:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955805;
	bh=eAqsW6BBBc0o/95Rze2caJ7+cw8JjOvuSbgbUFTES/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pjxyd2nUlaqYQaavYbDNqcrJM+dMdz7PpEOkx2HbsYT5BBn69s3pER/U163tpJxhP
	 IkFfjPA4eLb43T0LC6o73hpLnkdN1K7eAEclBDnZ/qlWToyriqoy8OgD7bSpleNZsP
	 09ZPeHY58UlMfaqYU64hjhxufA3TJ+pYw8C0pehtQzdJjQx0nuq2fGgNpjaCnZs7lY
	 OQs9dgH61Rt5m2Pk1qUMf7QCBFGc15ldREecBEp1otpBjgPihh0s8Uff4au0fKaktQ
	 mb3WxUgAO4UoGVFWUFb7PN1IFJBMX6x3upntYe+LrfqrM+aiDpKeuPscquqGWEK9lF
	 vo4iR+IC+DwYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7CA3568E2;
	Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:30 +0000
Subject: [PATCH v3 29/30] libceph: advertise SERVER_OCTOPUS and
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-29-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=2630;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=e7OYHufKz/hXP3GUfvxDF/UyaRTs6T9yKM+y86oqn6o=;
 b=yzPtu/nSj4vxYw7MJVE9dVNsqIkoDJEzS9p7iCqidJDmpwPr/0VBBKSc3E6ad0mubvT+Wm6aS
 R8R53JVVP4SBX/kAZxhXrc0kaM64CmBvb31CbeBZi26v+PL18D2qv4B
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


