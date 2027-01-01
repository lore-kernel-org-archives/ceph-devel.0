Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798846841;
	b=qOUOXUe8ypp+SzJX4n8qARajxFvR7J/JUjP341dCsE2HABjfclJQYS2KiXw7MRUjN54M
	 KcYAqh4sXZ3XORtlNlyf7aJ5LEU5kgPbTzaLpAW/lVlrtgS6jljF9OTb4SAstjhj5ugJu
	 BMuCMYwWMyKRpe4VbAAVQYtrbSvC4v78y/MLRaggxifM5MCgBtDx8hSAiBZYd8ddlvb+2
	 O7U6mqNXY/et3rb2CdObxYCIR7cZed+TUufLJ/YJt9dPXx9RyIfG25xOdZe2aR5dLqgG/
	 AkaArb2n7d8eyAjEKFvlyMemcFDcim/unICX1/BuqUdditV+9jKWxI/7Eg6hWZVQxlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BnYciYPbkKApuOsKe6loesRvVf6/6rgyKZyNkSz+d28=;
	b=h6s4ITkDk84tXtT1tAQch802oaOVxbfhqX2nQRDfCvkKNNG7KASgmWgNit/OBW/+pY6k
	 zVUihutPHNrz4ZbAm+F+Jrahx6bDL6r1DX8EpuKEN31ecVCOTKldtp5Q6rrmV+hxxNn1z
	 kmyFod3winYI7vxqVs42Ru/b0sAU9zxeLlbFS6t5fG0FeNQ3u2ETU60cbi84g1oonFfTN
	 IO3eVuRxiVwMfZRjY3MsY4N+gjT4V0D5hx3mvLOph5PtXZvnH5O36iyhyDq4kpCPHn6Y4
	 grj2LOuruRH0rppWFmjmiEGEr2uXROZoM7TMdB29s4V4PaPJC265LMaeuHmrwgRdzcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPJKJcPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEAF606A6B4;
	Fri,  1 Jan 2027 23:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPJKJcPO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798846841;
	b=PeMIVPQ6vA5MtkXSDkgmwYPAUf5mwq8PWdV60AbC/qEEvUa/WgS19NPW2nlRovbhCu9P
	 2Bl6HXObhjCgRLdnRVdPtFjjpwgMCHb03F0WuMqTegerVsZUSiAJ8om19ME4CG/ulPMxz
	 13kPwz4TN9ey6z/VyyYmnyHM9ST855Shq44S/uFq5Px2/YZ92k56hBp6yXn48Z720/tIf
	 kqONSJby6s3h01vBxcyVlnQpEVXaCvVdawHqB69ENbILYKwd9A87uU0btmq5kQHxoDSjR
	 8OU5bB0IHXkQ6N62BOFLXSs21CeYvkCxQb53T9Z2PU+6cugkGmSaxjroD2FoUBsucOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BnYciYPbkKApuOsKe6loesRvVf6/6rgyKZyNkSz+d28=;
	b=cq7Im53Ej3g0vwlh6QTXD0XdlXD6URHWhHZ1H9noMuNyuWrgo5FmQtPE7h9t3tFYsciJ
	 hB8aVK5SB51yoTKAlnUXsccD1AWk7LrUs8jqrwIxtBoxusU9e8ghtjoNy9rxekymn+tmf
	 fejEBwzGHejZXuPOHLOyh2uDjxt1vKm5YLR635P67Vc03lG3B2pgVXtRXO6yYY4ijPABJ
	 9c10czddDZpAADwgq3IBCPP7T/K5oDxzXIG6WzzmuLhXFBTY5nuiRL5k6K4ior7rjAUKG
	 WZVX9DAhh1irdpXig/0bkyyQdAGzSW0e2LtKtwFKCzdvlZ8d7jJM1/lMVFa2VWhLMJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 510591F000D8;
	Fri,  1 Jan 2027 23:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798846841;
	bh=BnYciYPbkKApuOsKe6loesRvVf6/6rgyKZyNkSz+d28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PPJKJcPO8rKzvzzN85v9m+LaEZCbcttWtGwJ1YRFQkc4wXA1gfrUXqeaIFT/mtutx
	 gvy4z/QIBYFHy1QQiOld4QQKQ9UKLhGj7zR5pjCfhiNqkT6aUz+1cLGFX2I8+6z5rT
	 Oiw2sr99y4hteE52B5IV1o5fZKlxbq2nBuLenIsQt5oMKprkIY6WpAjulPD2rISkw4
	 FkjCtvcnW0aKbVlNAUbz1LivGfkCSxiYh/k2PKQt6IhB22tJjgRooQjdF5NqoppqR3
	 5e8NC5QzSS878SFhP/65/RsB54ir/V8R1hGKK2DwkkfFI6Cccvoh+4WRfGYfeMzEFg
	 fHjT8jP9XcMuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3BB75938F;
	Fri,  1 Jan 2027 23:40:39 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 23:40:29 +0000
Subject: [PATCH 5/6] libceph: advertise SERVER_SQUID and CRUSH_MSR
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
Message-Id: <20270101-libceph-crush-msr-v1-5-6ac953081b7b@uk.ibm.com>
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798846836; l=2120;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=cDgpIwLDWCNgkmw1WjwiEaQvMfs7DW9AJV6OKaNEX2A=;
 b=wKdv4GdTPedVMpt3G7/J26zcU26DJ8wfOVgbUPe2NaOnr66jhmTZA/kG2Ry39XcLFSLp1UEM5
 afSKixJuN2mAegrq5c9DG3YPZP4kkkiiIUlcAp3KLn7n/jh04QYkgCb
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The OSDMap encodes the CRUSH MSR tunables for clients with CRUSH_MSR,
and a pool can use an MSR rule only once every client has it.  The
kernel decodes the tunables and maps MSR rules since the previous
patches.

Bit 38, retired as OSD_ERASURE_CODES, is CRUSH_MSR in its second
incarnation; define it so and advertise it with SERVER_SQUID, which
adds nothing else for a client.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/ceph_features.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index 990878710a5b..fbe9d5541dc8 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -133,8 +133,8 @@ DEFINE_CEPH_FEATURE_RETIRED(34, 1, OSD_PACKED_RECOVERY, JEWEL, LUMINOUS)
 DEFINE_CEPH_FEATURE(35, 1, OSD_CACHEPOOL)
 DEFINE_CEPH_FEATURE(36, 1, CRUSH_V2)
 DEFINE_CEPH_FEATURE(37, 1, EXPORT_PEER)
-DEFINE_CEPH_FEATURE(38, 1, OSD_ERASURE_CODES)
-DEFINE_CEPH_FEATURE(38, 1, OSD_OSD_TMAP2OMAP) // overlap
+DEFINE_CEPH_FEATURE_RETIRED(38, 1, OSD_ERASURE_CODES, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE(38, 2, CRUSH_MSR)
 DEFINE_CEPH_FEATURE(39, 1, OSDMAP_ENC)
 DEFINE_CEPH_FEATURE(40, 1, MDS_INLINE_DATA)
 DEFINE_CEPH_FEATURE(41, 1, CRUSH_TUNABLES3)
@@ -213,6 +213,7 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_SERVER_OCTOPUS |		\
 	 CEPH_FEATURE_SERVER_PACIFIC |		\
 	 CEPH_FEATURE_SERVER_QUINCY |		\
+	 CEPH_FEATURE_SERVER_SQUID |		\
 	 CEPH_FEATURE_CRUSH_TUNABLES |		\
 	 CEPH_FEATURE_SERVER_LUMINOUS |		\
 	 CEPH_FEATURE_RESEND_ON_SPLIT |		\
@@ -237,6 +238,7 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_OSD_POOLRESEND |		\
 	 CEPH_FEATURE_MDS_QUOTA |		\
 	 CEPH_FEATURE_CRUSH_V4 |		\
+	 CEPH_FEATURE_CRUSH_MSR |		\
 	 CEPH_FEATUREMASK_OSD_STRETCH_ZONES |	\
 	 CEPH_FEATURE_NEW_OSDOP_ENCODING |	\
 	 CEPH_FEATURE_SERVER_JEWEL |		\

-- 
Git-155)


