Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827594;
	b=EOcl11elnyuLfXGzcuBoDWEjVc+GTf9c7KuJhw9kbJlxb/E7XdxdxudCWygcfVw7KJyH
	 sKCEVwxVN3HbzVEvaBWWiG7QPxKhZ59vasHv45wZMeLwOlMRdfHDerHpwyf8Lx3FhFyw7
	 rqeXPO5qcMZeyjWwb1+YIIKOZ2rB5CBnJNf9CwNO9pRbUCqlnzquunuo0ima+ncOeTXEW
	 5HqPu5Df4s7Ytgzu+2WVGWxmOP5FmfVlORU4uWW4/O4LYoQZXogcekHJ5gey1JhCs8MMP
	 fcUMTWdlSguKZb1crYY/Qg20Gvoj3pFD28Z9OuPJ6XS/cZQ1sehtK3hN2Swz4nt+pgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827594;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TkHS4Brgk5SV44JTuEVWoysjKiZcz0USseU6SEfavgc=;
	b=CZxLRGinOBuXtsws1Jmo7ybuFgqmi5uhvOmFAiC54dDiT0iaXcrDJ/dUD29Ol1xK/wo6
	 TQN+c+hXQLidmoQNNVR76z7IciANKp3jdNn7l5xw8gvS3gI4JaOyYAP+xgnZjj2K3/es+
	 ogSbhlVoz6a4YoEFm++1oEB8n/Yp1eFGAAL6GYquoOA0xMVtMuNYT6RL6l7unFN6AxzHq
	 2evhtIEO/lxJS1q8FnhTjvzQJdDZv1Y9BiAz5RTHTiyLxKMsN0vJWpZXAQexPa5R4BGDf
	 nxZLTwp3fGokoumYTN8lXQxl0DU/L95KfRekYK0W0E7PFABDN6f0TyoPrffxVp4OtUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DP/bbbGW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D0E606A69A;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP/bbbGW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827594;
	b=b/ljmg+8mYX65EcRBsVi4ilUtsfBQxCrkL0CioAi5TOWYisvoRi7lMNpTKibqEpJJcWI
	 AdCXTRn/9h1HTBhbGWriZG9LwtoVjyaHzAQ1MMdDtxrDAWZcsaihEyTNkXMNslMDlcw5+
	 QIWIYM5Ihc1cPDyeCWhIEUD8O1kOu+9mMtZhojSVohjQVBt5AjVXzTWrzVIvEDyym2lpb
	 iJlsi3UQ2fSNVUNfIUgcaQHER5BKmXtrQo0u4G0zOUk3Vyn1B8NsrM7jvi2kczHnJ0ruj
	 3Hm6sbzJY2neS5QH+BGxzepp9lCH1ENcm/a1/TWVOHUpDqDsVVg1wXZE2IopLqj14Yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TkHS4Brgk5SV44JTuEVWoysjKiZcz0USseU6SEfavgc=;
	b=X4TH3LP72nHxbQWCqmT1umJ/vR3xUwSX6H9u592OR5rcl5pY0l8dkdSKq4te3Re+U5Zf
	 hvqqYMjNJ/064ViJ6EyRTaWoSeSiW/Nct1Ng1EP4UWkpiAt2ae3DcpMHieXeU0MHAGAP+
	 Vo3/0UN3lrmKE5c+qMOeF+EjTkVdmPuhhZ/xvDSKREiM5NdhQNmUpG343R8LuIGGb/XJs
	 hrYU7OlsAjeSX9VXyl338YK13si1uF+N8UVTrc+Tp9IiiwH6KNtEggeaf7qr3EzCibx7J
	 c/Z997jgE/oNm5qsbGOTD1MLZ39xAv1ei2VLf+qeCy7oh0ES/1EB9o+H/9F1b08109w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2729B1F000D1;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827594;
	bh=TkHS4Brgk5SV44JTuEVWoysjKiZcz0USseU6SEfavgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DP/bbbGWyHDN4PAlRNgRerDOqN2XEvpBiSMMCXUMTvGmJbyyJV1lNFNd2kEo4cVpV
	 75aOsXYOe1tTCbat9lXlyEN+H4M66NTYvI/VBfVVM6CjS/IQCISeT5UOvBAo4IAkDe
	 7rVVRi6pVhcEfcif9Qr5csHGcZVd9k4GZbYj4/OuKBOs3v83pn6tNkN/iVi0i1fU0s
	 bafKKOTSfCho+2oQXeg3Pfw0stot/9MFNDU8ae0jkqq7eqKWEIy4Z7JzDLENiNyTa4
	 o2rRqXOoK0PTGGFV9ekotVxyMOefxhRbtxrMlV1pPot+5Dj6/BodUeuCkmZIYl05dk
	 TrN9mPPM9D2Fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1D375512B;
	Fri,  1 Jan 2027 18:19:52 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:33 +0000
Subject: [PATCH v4 06/30] libceph: define SERVER_OCTOPUS through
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-6-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=3172;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=b1UggSh1piOGnDn+OOuPr5oHj68nl9qgcGvADpR0htg=;
 b=FD80VkCMnEFI9WVfUIm+s/pSAGkNWkO9/kRLdRHFPNAfkrS/IpLBbjZH0yhMQrvFG9wBw8T5o
 S7XGq0TUiiIC2f1zs4EjYpVlwL3jvKlNA4PupwmhkffGRIPa32btbwE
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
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


