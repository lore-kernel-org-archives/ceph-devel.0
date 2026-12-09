Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823663;
	b=zDOfGwbZXLVx2vIRVT0sSVe/urOC+VPcieN0QqVuaTPnNbavxsRnn4uP7tuFqwsX5nee
	 jrRSjVNTwPbxAC3vQOZkusdODvytNLKn1ySLmEEsouiecA19OCrRTPrBGtyLO6hfDnXnH
	 An4254QQS0gAk/C3Nw5uJVHXU1gZQ5zmzZmKr8sOmUTte4VjcQTXFsipMlPJwTXsAQ5PK
	 iRwv2+kQ6AnYXutIcgV0g2qRuq7b++Od+jt2tdfkbhyCE/lsnodvQvHs0B/MmGuCPCvhZ
	 QMQEOrj3xMvqXT6F05mbGyUUcLJglQL64BNAaXzsNMLW/28kOpXMR35QgAKF6/HXcKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0FZIbpNqXzLnDJS/g3MROtkqBzwP7ja6lq3M2tomCYk=;
	b=a3O7AzSEqITQBi0rtqitQfBhJ19zNXgLbJ+NnxZNHOiJ5ZvaQMnQuG/zK1p7apx04Gc6
	 BA4dQQ2pY8t6aiCFBGnGv7d3a29/+LWvBNCYkdGoqcrsT+nKiOqpc6yPRItdk7AxPy839
	 QyENTBumfP/YvxFK7vCSAsSkperRgbu0VqSPyx/na3S3atBK7vGdbK20cGVTmVLbmMiLq
	 eeAtHFMhbT26gh3xFIMxgQtginsuWHl5kF08fTHIawV+W2fFlxKNZUOJ/AYwPW09vPs9n
	 lxFKkfAnN5+Ekiuxx8M860wRTv/3EL+gXMkMk31QpFDN/uDw+zTuwLPt93Hc20rtmHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkcXhXNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DB4606A6AC;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkcXhXNa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823663;
	b=edVG2uBHH8GLsnlzeIg64xZwl1orvkpb6SnZOWCY5OUvamROF+3BkFGKCg01UrWCQXur
	 tg7h4ymF3zMsMqp2WvI6ZDL2XO5wx8Zj+B8Ln6zGP+dxJk9R8zLfxUI3ISOCqrDRFWTpm
	 Tqej/hqjHEhkEtVSZgAYTtQ77bYrr0poDrfznZyXvOF/g6everjsitoakCyaQQP4qtfg2
	 f8mV6LoPKAqW6Bpv24JtrZg+ClFQUV3ECRtmMB8x88q0F23JtAqU+Zqu9SulY3Fmu/uuf
	 A/pmOOG75TuYKGvHkEaY0moOm2sQsFaYK0P5shoVUI++0Xq8v9oEN6S6oXZyetdB+Eg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0FZIbpNqXzLnDJS/g3MROtkqBzwP7ja6lq3M2tomCYk=;
	b=BLawGUjN1JZaFD4LhmyaDOngWZMX4UhQriDE5nyz6l4VvF6N1Lf8NNb5L7cJt+79ED9g
	 mWXKLPqP3TBri9j92W9EFB9EYwqF0q2c4idSstkrrwBOJkiY291eueEsg/f4CXBhkCuXQ
	 tB2EfXDSwsJBgalKkK5JQ1EAk50cL7Z9Gw13kx5CF8UkbVsSl7l0hweDZdF2x98+EyGX3
	 z6csQ/e+hkCUC0Sva7VWKNsA6puvloPOBoLt3Gi7PHS8uioVp+kd/5O4BWfwXhllqq25Y
	 SmHmCC89fdItKbpGjEE5IRSZSyuC1DaBAe7ycnk6gaHsx+nK5+NhKWMnZNhCg4NCvYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EC4C1F0092B;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823663;
	bh=0FZIbpNqXzLnDJS/g3MROtkqBzwP7ja6lq3M2tomCYk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GkcXhXNaO/8QyslyvOkZc65gEGHsYOBHmXgLo4/PAhuW2vKbxcSu9wQCZgSTRzTGX
	 q3yIPKpMJThcvY16X/KNVGoh+mQ5ZKaTJFcsjcIeqHGUlDezB5yBoD+kGKn5MAIe96
	 5LrSV0FqM45/HvQrCfTde6zBUn8tPz+PywMakmRAmZodmG543lDNoMC+Wcm49yxlY1
	 +tpuoDMe3BkfNilT67OYIZ5otR37oYN9tdtZy4CWfHHwZH+Yd23tOVVWKgQ4kgV0uX
	 KpIAqXQ47aClG5Av/+W3khB3y9NgN64ZZew8FA8dD5sgAslIcxeb8UjOd+79IgKbuR
	 uxWmYalTY4i5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87D3B5197E;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:49 +0000
Subject: [PATCH 06/25] libceph: define SERVER_OCTOPUS through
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-6-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=3086;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=EjLF1UBGslV31m/d2UiSMEqiFVwFn4N4QqPmLbicD7A=;
 b=bneVtvN7PLZtrtoXT1fLMxTWfeHqLd5tZZQvzxC/P690ZbN21GkW0wVeONwFxrF3xHocLJPvb
 qS8K6vZunssBHoQp+Sj7W/gJ5Yrar0ng4lCil4SjbO3hllsekQqalrN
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


