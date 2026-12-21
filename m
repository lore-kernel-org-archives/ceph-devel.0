Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871083;
	b=bu/x3UnQIdWnV54lcnmBHDeJHd/c6OUxRB/hAsYWbVoQV1uKSYIGBlv161N00AIR7g82
	 TnbiTMQkyfPYQYanKU6a7EaxiYuAITJSSnl09El0FUNg00aStABCkcKUU7AJtVTC/86pX
	 2UGfmN4CaRZ9y+g/iTnROc00xspVSLmSRrUNv3l6/Fpep1o/oxs4Q0RH98Om3m9t0QUEh
	 /S0R3LLSwoKai6MYagXsi5NQ13z1aVq+/RZBbFTEIlSkfiI+A5XrHebt2+ijWgIHqewv0
	 GYjzQn+D046H01lSx1jCNAk42HbcXZVojjUVz/knnf+Nei5p3M5biqK7ZjsyvMPBLaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871083;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I22kOXH/zAfDBRBOQc64tMQp8AxO7XhjE+qTIsI6SeM=;
	b=u96gnoFgR15XWWgnO9XUvzzejk1AKYXspUxMR5MnbuMMxW28zXK20s8Cll3JXKfp8+VD
	 NRpMiJ63b6dz5MhrdtadyTzQ1H/wHhTP9tFFtP5FQ3Vt1onqZ4k2YFU1H62D2RrtCVVsc
	 o0y5oKAHeGlsM+5mtKJD2T/AsLU4PK1WI+5ZR5KVPr6LPIYNIsv1pxeeZR8lLoOcDByX6
	 0GF8G9qKkRvx9B5uUShWrq/4IQfgOWWuRb1DdCEcfgcR02TwSN8jkUpq1AKJ52o2ITBQK
	 jYOQoieRkrFo7MBUlDRbAfX90Wo00N4DEtaeVzcoybkh5XwBpYs+lf2v9BxT0lO7gZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VWBIy/NA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA867606A6AB;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWBIy/NA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871083;
	b=3ukilng+rl89yGhratptvsHIQzw/o5Vn+Y/rTvOb2bzd6jsc99eJlME09hBTKy9ApVFw
	 589x3sqW47KBxGDuiJf3MTPbRrQUwE4X4yZJMAPwaVSFe4KJECit1K6MLnCp342SQDz0C
	 Z/L79Io+rqHscU7SLlY5QTUH85618Om0+SiY3HThHxrrkbKVZR0u5nr8aLUgvGFtF9+V1
	 wZfHnxxyq5QntGgpNM+VfbGxdo6xLjwoLMjCvoTJpGyk90pHdsXuXmbdpoAs4vhG8OkUY
	 zTi5AQSMuk/yjFvJKv981A6hhwGYV3DDYz8ab2xwLJpMedSYqoe7COg7v7yfSg1I7DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I22kOXH/zAfDBRBOQc64tMQp8AxO7XhjE+qTIsI6SeM=;
	b=Ng39ITeKg/uver7FQA5ypNRhXxzp6h+sYXwbzvJVnVmVs31wA2XqEIpVaTzknRxyj8bW
	 pzuKXOWlLpjJgWW/+ptcuJVRjtbFRd+/kJCNB0wXjbbhq9ijbKi7VGOKUQI/KRvf9oUWh
	 nubPreLOO1FJXuoQaaf8WyDSB5ZWpdljAtIDAPqJP1cvYvYlyAHTqJ46j6zVRvi3d/kDV
	 HOJK7VrpI12QGO0DnrZW4oNZ763tTXoEbwVsWJJBfuf/W2ZWM+0MlC0Yu1wED8V0cOdM2
	 Dn8tRX39nS6xCXbnPIow7QiaWLLfjcbMD+05E2rICKIJ1XTp36xbyYmtQ6HPNT6VPdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E85EA1F008B4;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871083;
	bh=I22kOXH/zAfDBRBOQc64tMQp8AxO7XhjE+qTIsI6SeM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VWBIy/NAkI3WK1vPzQuh9WCGyJl/Wwe+AVxYBMnwynkJ4xiSJQTWdDcoE7sv6/77W
	 iTJAfUMWN6BHDz1BpVtGsUHUycWdoAM2U3oe5TZnlBg/H4tCbKbuTXS1qpyZbgHir2
	 mjo10nxtWMdRnqMO6v/vj/qG0gL1ASxN0jgMmMFkL5GZKySlzQwNYmwIUVjxm8lfEq
	 4rfgPnWLqDngKGDSIgOqebsDfBtM3fabF2HXcTN63hIKqbbXJKkt/BdC9JO0Uf2y/K
	 AG4skmG/wdkbtBl0pr84dI9O5iW8WsTO8OW8xQ/Mj/c3JqhUktm8agWXdsUZbW5C2j
	 WdPJvV4OuS7Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76EC35635B;
	Mon, 21 Dec 2026 16:38:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:04 +0000
Subject: [PATCH v2 06/30] libceph: define SERVER_OCTOPUS through
 SERVER_UMBRELLA feature bits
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-6-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=3128;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=MtAbXjZKT916UtQzP9+pUnx5yUO6Rquk/OyPv5XA2BI=;
 b=3gYHq9pzfnhlslNjNRqwSGW3Ui+JgbkJGrn5jg5qZRvnEol/S6GFlbJjkMyM5/TW6L1cMSjB8
 0NgxxnjbaXGD81u2Equcqv8Z4HIOnlotT6C/U/Uz0kIa/3uUlpVhi9M
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Mirror ceph.git: add the server feature bits from Octopus through
Umbrella and retire the old meanings of bits 31, 50, 52, 53 and 54, as
ceph.git did.  None of these bits is advertised yet.

Written with the help of Claude Code, an AI coding assistant.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/ceph_features.h | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index 1e4dce93a8a1..69b655543b8a 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -92,6 +92,7 @@ DEFINE_CEPH_FEATURE_RETIRED(14, 1, OMAP, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(14, 2, SERVER_KRAKEN)
 DEFINE_CEPH_FEATURE(15, 1, MONENC)
 DEFINE_CEPH_FEATURE_RETIRED(16, 1, QUERY_T, JEWEL, LUMINOUS)
+DEFINE_CEPH_FEATURE(16, 3, SERVER_OCTOPUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(17, 1, INDEP_PG_MAP, JEWEL, LUMINOUS)
 
@@ -99,6 +100,7 @@ DEFINE_CEPH_FEATURE(18, 1, CRUSH_TUNABLES)
 DEFINE_CEPH_FEATURE_RETIRED(19, 1, CHUNKY_SCRUB, JEWEL, LUMINOUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(20, 1, MON_NULLROUTE, JEWEL, LUMINOUS)
+DEFINE_CEPH_FEATURE(20, 3, SERVER_PACIFIC)
 
 DEFINE_CEPH_FEATURE_RETIRED(21, 1, MON_GV, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(21, 2, SERVER_LUMINOUS)
@@ -118,10 +120,12 @@ DEFINE_CEPH_FEATURE_RETIRED(28, 1, OSD_HBMSGS, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(28, 2, SERVER_MIMIC)
 DEFINE_CEPH_FEATURE(29, 1, MDSENC)
 DEFINE_CEPH_FEATURE(30, 1, OSDHASHPSPOOL)
-DEFINE_CEPH_FEATURE(31, 1, MON_SINGLE_PAXOS)  // deprecate me
+DEFINE_CEPH_FEATURE_RETIRED(31, 1, MON_SINGLE_PAXOS, NAUTILUS, PACIFIC)
+DEFINE_CEPH_FEATURE(31, 3, SERVER_REEF)
 DEFINE_CEPH_FEATURE_RETIRED(32, 1, OSD_SNAPMAPPER, JEWEL, LUMINOUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(33, 1, MON_SCRUB, JEWEL, LUMINOUS)
+DEFINE_CEPH_FEATURE(33, 3, SERVER_QUINCY)
 
 DEFINE_CEPH_FEATURE_RETIRED(34, 1, OSD_PACKED_RECOVERY, JEWEL, LUMINOUS)
 
@@ -148,12 +152,15 @@ DEFINE_CEPH_FEATURE(47, 1, MDS_QUOTA)
 DEFINE_CEPH_FEATURE(48, 1, CRUSH_V4)
 DEFINE_CEPH_FEATURE_RETIRED(49, 1, OSD_MIN_SIZE_RECOVERY, JEWEL, LUMINOUS)
 DEFINE_CEPH_FEATURE_RETIRED(49, 1, OSD_PROXY_FEATURES, JEWEL, LUMINOUS) // overlap
+DEFINE_CEPH_FEATURE(49, 2, SERVER_SQUID)
 
-DEFINE_CEPH_FEATURE(50, 1, MON_METADATA)
+DEFINE_CEPH_FEATURE_RETIRED(50, 1, MON_METADATA, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE(50, 2, SERVER_TENTACLE)
 DEFINE_CEPH_FEATURE(51, 1, OSD_BITWISE_HOBJ_SORT)
-DEFINE_CEPH_FEATURE(52, 1, OSD_PROXY_WRITE_FEATURES)
-DEFINE_CEPH_FEATURE(53, 1, ERASURE_CODE_PLUGINS_V3)
-DEFINE_CEPH_FEATURE(54, 1, OSD_HITSET_GMT)
+DEFINE_CEPH_FEATURE_RETIRED(52, 1, OSD_PROXY_WRITE_FEATURES, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE(52, 2, SERVER_UMBRELLA)
+DEFINE_CEPH_FEATURE_RETIRED(53, 1, ERASURE_CODE_PLUGINS_V3, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE_RETIRED(54, 1, OSD_HITSET_GMT, MIMIC, OCTOPUS)
 DEFINE_CEPH_FEATURE(55, 1, HAMMER_0_94_4)
 DEFINE_CEPH_FEATURE(56, 1, NEW_OSDOP_ENCODING)
 DEFINE_CEPH_FEATURE(57, 1, MON_STATEFUL_SUB)

-- 
Git-155)


