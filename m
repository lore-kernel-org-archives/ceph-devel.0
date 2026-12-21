Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871092;
	b=mXnh5b5fKcg81ozuI7svjpODemyJlIQnPEMFEIMwxMQEj2wmw1bebAfy0ym5nhRlP/2g
	 1D5QoUCePH5OigZSouzxnngSOwe+JO+GwVcxY7R2qp9HD0VXhoSZS62lw6jG7H8+Z0tAe
	 QSUqbIkus69MVTW+0gQA6B5Y5gScRvDhPFqGVKiiIa0idYxhKcvkJt8gVIFRl7F+HXJEf
	 dKd7K8FaKUcB8mnA/3jNQ1aK3k5FCPDiijbXiAPfe+GOOwvmaSMZmuY4Xoj/tq20xug7f
	 nYkjxtDptPfa0m+9x2kgB9NYU7T+TV0kGrDvGsLrhohnD/pPiw9qMvCru/j0M+Uu/2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871092;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/PnhyPfBH4WIgX90c8CGZCeN3pMijHY1Ec9aeGVQNw=;
	b=0EgCI+EbRchFTKbdCWV8rJVRj7LBJooTVbBWozJNDh9yGizQRriBUsj9xjJ9UAWOS8T8
	 2/zhs7rF+HMdYBqdNkiWOK9D3pcp3obyTopQq+ciz5dTo2PI0CHbpAQ/HxAY/5HbL24IB
	 jH175FPuxmRh2IjiMSpsXfN378bC4KikeCxdQulgAykR8GktmbRiyH3a2TSiT2dOP/HED
	 Kn6SBgwSS+sjU7dHKYkzJB3qVT2N1/OYG+aL+80PgVrpMBqLa/RqZnu/EG4t0FcG1HQw3
	 55bHDdY45MfRoWDDFyGAJvLNLHT+VvXf0a76GrXrQoIgsxwLb8wGStvTvBjCGkfBdTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPMvWImD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFF9606E0A1;
	Mon, 21 Dec 2026 16:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPMvWImD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871092;
	b=1qgr2u+egTAbVU5gS416FA5467VFjFFa5bj+clsElaNbmS3mPUafrftalGbb8o6AxZvL
	 JpaOQCeBu4Lg/+n6xGXxHbHbNsrM6590WuL1xvrWrI5D71ARurb1eVFgOQVbhINDdtS+z
	 TyI0MRALLOZajuZgADI4iocp7vQoTwrenudePdKGFGIC06iZ7TKln1wVf3nDoY+DDUm6+
	 0kjqdtfn3YHd13ZbmjP/RchTqFTchBYSOjA7II1PZ2GS4gBFFRmAKm3Zop6P4icy3n/ja
	 p1Pt5+0kuTih8AGZMWTx1yXTahD0tyoZy2/Jq158KtTTx4sPyXIKmYkJL6tELCcGEkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/PnhyPfBH4WIgX90c8CGZCeN3pMijHY1Ec9aeGVQNw=;
	b=1UsDdbEPkhwPGVsevpzRhOtYuPBkeNRmmEqve3yqa2+ppzwkKx2hJZ07/qm7KZ0nAaC2
	 TB1HMDGx/uFl1ZmpZp55wiW4SMU9MEmzdtUjS+VnF70xHh9pChMY78MDszALQ/HxiIZYh
	 bqXS8Lk4p200dNwKhKm1B8RQkD5pLN3vsUAH73jG5dL3H2YMXdRFt18U2pCF6rWxKVHE2
	 zMobI97o8cI+RD7YVzA5DNIJH/B+tgryXdFYF5MsSFQmFUOMTZ7tsOkoOqAHpgSc1c3/Y
	 rskxiTB8qfSllNHdO7l4Hs+JgRtMaNFejFMF96WvFOgAl00eP3KNESaQD+/wSJR8l5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67C6A1F01549;
	Mon, 21 Dec 2026 16:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871092;
	bh=X/PnhyPfBH4WIgX90c8CGZCeN3pMijHY1Ec9aeGVQNw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HPMvWImDSKZeyAdeUUvlUwYpEdm0UPWDQB3u5ZoKc6aVi/BAcVK0XmAPLq67N5rFL
	 oO3zyxiv9Ao0DL33Tfo2ycZNT8r/zGMQ7kAZDu1wA4w21VBZN+Zs1mt6efQGRUi2sN
	 gD/oJVQTXgKo33CUoUDQOTzxEwXbzhcgMiSCvJWHZ2s8i11GWIOZtarlYnf2oeGAbU
	 U4+o8T99XQbLDgzpcDJKH4WjeMcNS76yw6DAnICmffa6wBSq9WJDpHCXRxQEJEKeQ5
	 LAl6L132W+yXF94Vf6JLuRGKi1Yml7l2LHmKI6friws1Yr9sK1Bx/RT/EZ1ze9Lvwl
	 ya2cS7e8iPpZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99793563AB;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:27 +0000
Subject: [PATCH v2 29/30] libceph: advertise SERVER_OCTOPUS and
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-29-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=2586;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=jdS4xFzWJ+4EMumdVLfIkdRa+8Eav5/HN0h/twiNJZI=;
 b=PPGqaJfkLmBhdoEP7/3jdXLUjcvvQqNkpZ0AWwX+B61+r+K1aN80waq0H9tEzQng+KeCuf9KL
 V5gPWEqVCkyBWlUudeAs32wU9frkFjeZNi1jS4Ow+X0jKPJg/rXIDrd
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


