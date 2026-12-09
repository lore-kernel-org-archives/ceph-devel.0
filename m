Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823668;
	b=UPvmgLM75Qe7e04Ve/ikeuG087kPr4g9QwPpn39N3EzPrv9BV1+RJZkFXgB6g0BP4jtA
	 y88o28vCmIMnl3OSicUu8pJ93/TxdlDA6wmxtih75tOpfkwfz1Q9GF/NP0ixYkMP6LT2O
	 LX0g2WFly3Nc6edwMhPIcUwNYZyzUE+dM8cRnZ5fJbwmn5uTDkj7kh52CfbTNMAL3QyL9
	 t3z008oB6wjeDPHQeXEJwNSz2su+/RhD5aui3oTFoWMv2WM/ADhnjkTkZRNS9TSFjsbNY
	 p/AfOT2eqTVO+uIG8mwC/ocLrDF5b1tkCyMFqlA8uFJQHJ7H1fg9oos/I9fGZZ54rXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ni0jmvI0zsd20IzBPeHj1futA8aUWK4TKMT3JW48Zjc=;
	b=XAeWFRxu4bxXLi70ITvJ37xtPpKAocCcjJkcGEjQNy7CDbTe5Xh19Xb75w0giSLAbXFP
	 kXO0wD92GT6yev9ovS7/SIdANuxTKcqH3cAENvGm8/d+EAxhH6E/vNhk48dmNQ3PUunLR
	 PKu8AvfWv44NdB2hpoKA5iRTyO2yy2pF+0lzazHQfmLiUMWx16ck31imdBO2TV8FL1+h0
	 P3RuIaMdiggEODQyj05NJTdWCe+0vsaK3TalMBzZn04aia1Xyat+aXPIdjA05F2LJgqwa
	 /xbhcvT+yGU3ype0x0oTd1f8lVGTaWGumnX0V72WwJDZbjsaPqbJGCJ2cbW0xyLZyig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlYDEarO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458E460A5BC7;
	Wed,  9 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlYDEarO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823667;
	b=GKQbJwH+1rA3wV1ymSF1YqDfEe2cLLyfVKDAHJwJXxx9TJUDjc2tMqCZwwJrHAE2Zp9h
	 0RNi5bXINrKx0Vn0yDuWO5JEjW8lDocttz8u7kBBsk6MDbLDDgaIRCtWwQ4Iq6rXdboOM
	 W6hbtUtkQpNzNVB9Hbiis+Xfxu72v+lfyCmt/r2GYf3yPy0unC5owGi5U2b+eisYY5vcm
	 HYyHxJyhtZAwMX0gKdwa9h3zu9QgrFH84FJ5u5KTgarMw+lLpQ2nGWMrsL3ojfR71apin
	 uBkKKp5XQoQj5m59GBCZIsXf5XXlsGZ9qUf2DWDLF1ldCg/rzyvnLFjSjywBFyBftIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823667;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ni0jmvI0zsd20IzBPeHj1futA8aUWK4TKMT3JW48Zjc=;
	b=P2uCwlX3WxMSIAqCFPC7CVY7dW51fmfn5IoTqnSjije/jKImHCOEqWyUAN354ooHRcsK
	 9NHD0qCMyABVF3v+qUNZrJ5zbBWlr/g8/T/d87Q7x9dgJ5E8rDNNYil9XJ4COx5+kOA71
	 UBXu8T9yLcMGEXeFFUvcqmNNckmQJNezU4Ci+Fr4Y+x2pOOQlczF0Y2LwZqYd0juyxi5k
	 6k4OmFFYLNapMCy5VeOE+rRnwJcOddPSD1rRLflcIaGBmoQWtAx76CdjXK1VPLMD6T7ec
	 WVev9qb+L9ynJIALPGeNs1caEfcrT3rMYic+lUMH16576pZcFPPPSUvrhPcVSrAv8iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4597C1F00ACD;
	Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823667;
	bh=Ni0jmvI0zsd20IzBPeHj1futA8aUWK4TKMT3JW48Zjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MlYDEarO2hTsYNisH/BxKVLFXNoLGHCVPxeYNDS9NObB//1O9kkH/hbWnRsEQZYS7
	 fTG1lxnUr5B1g2WgRF9oGSpR72gsxorzvLUm/XfErmhXKWW+oX98rKD5Kt4cOPv6sW
	 eQjWG5+a+f73DnUzr2T9xWeY11zHxH1Fr+NXVmdihndR8L91rBWAqYIFbL0wXrxT7L
	 t0fICtA+H0bgFjVxf6AiU5x16/5EYNzzMRZFPS4EvuuESe3y3y5V7Kbw/hcASM1ks7
	 PyYgjpOMFY7BSoi4itUJiVWDyo/r7F6qipYBxnR+771w/5IQTlARCVMKKq9pZOO2/g
	 lDDpU99bEBjfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8BD7519C1;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:08 +0000
Subject: [PATCH 25/25] libceph: advertise SERVER_OCTOPUS and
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-25-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823657; l=2544;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=V60bC8E5/C6VOGNCmW+R2OhAuwUvGfF+5uVT3W2U7Y4=;
 b=+PLTUKIthqpTYvtVlJYNM7u5SICurbLvvn8VZjViQIARj3ttboeSicPypCs1gUl2wOytTX/y4
 ip7R8Erf03UDR21AarZBYoqJPnURH3nckgx6MxFUOrY3K7ELZ5sXegv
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


