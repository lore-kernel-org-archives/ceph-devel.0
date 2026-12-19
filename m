Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715866;
	b=S/YZBVV/0vg5NyBjTDnEQz36X4mpa8o9ycoN9gNm/3tdtffCbLuWIO3WLBESeWeD0A+K
	 A33y7mxNX6BwiYetI+trWqrqwVYmphc7RQut+Q1dfXuM+ctW1ncfkJArOqHatBEnHqrnx
	 zty77hgpoF7DJK8Pjs2uI+mhsW65H1x6RAz1bqygTAPJVQCZhPypR8yflkqtca1C8uhrg
	 FuFzxLNhYwPp6DdEbF1edF48vQ/hzay1YZU+tmlfRfRIfE4xXTK5cGg38UlmctEPu+Uid
	 VkwkT6i7Fl+tZ+htcjmZ0YR261ZPGTOUixliTWkQW74wRmijpcGGphdCyF8O1qDzrTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=INgDkeIPH2qARQSX7QjpB/AxVq2IrWxuH5F9P2N9QmI=;
	b=KucZjN5hG+f5jLV7qmGhmfFiEoXQw2YZhLOPVW9ES+rfF61zFHIdvtwKNq9fOTEBediq
	 zzraTImNTBQpYwv67QyKBr6O3sDmM2gmbtgFty2pRBjUiJu2kh8HBTxNFQrEN3NsgfwI+
	 6DtFESsUhv3WhmaIULFWR9zf7nld3wPA6iHCzwyZJ4gKmFDl9fs2Y8a2KXtGLbhmz8sD5
	 ywRknWRC/CavqJsKztbHPKLdU/g/Cj/qQFryiWiUFGgfBsBDf8G+Z+TtXd+znf12kXSao
	 ljjKGIl01+2cfwtLuVH84jswVSF5VGrOYNq6pQ3HbL+hy9hORJLf85JpOTjntLVvcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hhPEeP/O";
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EB1606A332
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 21:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EB1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhPEeP/O
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-745497ac8fcso893500137.0
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715865; x=1798320665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=INgDkeIPH2qARQSX7QjpB/AxVq2IrWxuH5F9P2N9QmI=;
        b=hhPEeP/OloeZGjbWqe8swPUThYDz5kMjvib4RaJcs9E4jzO/q6VYawqeyA47jA4/Im
         10xQpI5IeJqMNib0AiwO0biyB8jHeM4ryVzBPgtaaiTFNrRLgBwNZlcRbeeN+rIjYOAM
         t/HEwGvMHoR437o494NC4dp5Qe0qRpgAd71hPLzgu+emMEv/WJxvhbwOrhallAO+wwi7
         RSFAX4Tz+Zh+LNjBQND2Q/Z9icrgpJv2kMkMxyQK7RPucoEs7YY6zC4JOMyjsBERwhZV
         S+ffuV4YUh+NWw5NOsffz3dGUn2PhxU0CgYjoBv5j3BTrcRND3Cv3fHiIZ+LCXy9Z5cz
         2lUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715865; x=1798320665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INgDkeIPH2qARQSX7QjpB/AxVq2IrWxuH5F9P2N9QmI=;
        b=Z7pVS6pYqlSz2Ak6rowYYBimTN3bZ9PAF60ENOoTOeIr470qz58wEiIn7nBOh30HZe
         xpmFmKY1YuTO3536nRVdhVUnwYWoaW6QeQXnN7JUrTvkFNuLHuTTuUaB0Mbb0/jnBpW0
         ygmsV66NGo1eSINUr+VJpePUC4rRVjzQEJzLJGueu4pPNavBPJRQTskhJrPME9Lk/s+g
         HHaMefQfSS8NYtS2YFnmkifCIbGdS5YTproe49BtUbY6dAuslWsBpTzWCnnZZg3Pyp3q
         E/8nJng+31SXYPz2uv4Bb6iVeIJkCBde/DwQEkvReqjDx9VcJBkDRx+mksG0fuoC4rSF
         RnjQ==
X-Forwarded-Encrypted: i=1; AL+hErHa2X/FGCJojwVCN8ytitohLpFmAKive1iFZurqjEPaz08hiD4iJg/+szY/fJ6AqfjFmkqNPFbftY6G@vger.kernel.org
X-Gm-Message-State: AB4q+uGcNvsHP8w8NCvtN1Qbz0wurnsKyPVKNQOQTHwCNx8/4LGdw4HK
	/eYyufn+x4oBXqxf+Tw2p3Z7ODK2ucC/fgqsXLCtHE0tFfa2wydb8VaF
X-Gm-Gg: AZFdTZfXOWE7igvN7kb8Hxl6BLmoGZT1XOEz6l3jIEErNT1RgNROa1W246Bc0eqBI6f
	/t5YUOm8SNFPjJwWpWk+ebSPzhV1KYVfv64SnGMM0yyM0jRKrUeVDEdtBawZwEyexk0lne5J+PA
	+uVAcjgBTLM3jC6Jwx55JtAH7nWfKf/QM/y/5tYlMIcQ8KNtGWDSI6qwLlzJrQCdpnEGCVvAI7/
	jy79Ves3X4GdrEtctWc+tyw8LwogHuxer5KhC+JTIzydOEWgdULSqSgUqEC01q53uP2ulKg8FWF
	VMJif/rjpW3kRSB6jNVbZVSbwF+wBefBlyJXjixXKoC48Zj5x+XyhuNXwJkLIw3LlBygwRuHp2G
	KPPsyZCKuG3SaBMZMJvMsdDNEE68x1CGljTdvs59ME7N5JnQePtx6hlu9fADFA4h+8a8oq9AQg1
	GxCT0lkf0P6NlfMUlQ2gIH4MiwnWFk3QKNClgK9IalIgyVQz71Z7uSDOy7+btsoptGRENX/FVrC
	TfSjRmOSQB2bLkRBpnEIODFkgmyVJahxovQVCRRKY6sEJdlbPACdcLYeMKWxJza+0MzYjkA4rut
	JPO9Cnqlo3Lix8jgbeki/VTriI8OCa5cvChP3DNbmBtyrGsHwScnD6BkqbLj5lsbPQLwBKz3fFQ
	aNeZrJcnqNu6yIDrkJZMKSCMEvHWKNtlSDXv0TBSoWF47bOCIB4D8Sa/Jh+jDotYP1Rsw4xtpD5
	YrfQ==
X-Received: by 2002:a05:6102:41a5:b0:7db:30d6:defc with SMTP id ada2fe7eead31-7dd930bdb55mr595910137.31.1797715865449;
        Sat, 19 Dec 2026 13:31:05 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm800238137.9.2026.12.19.13.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:31:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] libceph: allocate osd_primary_affinity before updating osdmap
Date: Sat, 19 Dec 2026 21:30:53 +0000
Message-ID: <20261219213053.21970-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
kvmalloc() for the resized affinity array fails, the function returns
-ENOMEM after having already freed and replaced map->osd_state,
map->osd_weight, and map->osd_addr with arrays of size max, without
updating map->max_osd.

When called from osdmap_apply_incremental(), this leaves the live
ceph_osdmap in an inconsistent state where those arrays do not match
map->max_osd (and are smaller than map->max_osd if max < map->max_osd).

Allocate the new affinity array up front alongside state, weight, and
addr before mutating or freeing any fields of map.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 net/ceph/osdmap.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 619e61ae..46cbc5b8 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1212,6 +1212,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 {
 	u32 *state;
 	u32 *weight;
+	u32 *affinity = NULL;
 	struct ceph_entity_addr *addr;
 	u32 to_copy;
 	int i;
@@ -1223,10 +1224,15 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	state = kvmalloc(array_size(max, sizeof(*state)), GFP_NOFS);
 	weight = kvmalloc(array_size(max, sizeof(*weight)), GFP_NOFS);
 	addr = kvmalloc(array_size(max, sizeof(*addr)), GFP_NOFS);
-	if (!state || !weight || !addr) {
+	if (map->osd_primary_affinity)
+		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
+				    GFP_NOFS);
+	if (!state || !weight || !addr ||
+	    (map->osd_primary_affinity && !affinity)) {
 		kvfree(state);
 		kvfree(weight);
 		kvfree(addr);
+		kvfree(affinity);
 		return -ENOMEM;
 	}
 
@@ -1249,14 +1255,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 		memset(map->osd_addr + i, 0, sizeof(*map->osd_addr));
 	}
 
-	if (map->osd_primary_affinity) {
-		u32 *affinity;
-
-		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
-					 GFP_NOFS);
-		if (!affinity)
-			return -ENOMEM;
-
+	if (affinity) {
 		memcpy(affinity, map->osd_primary_affinity,
 		       to_copy * sizeof(*affinity));
 		kvfree(map->osd_primary_affinity);
-- 
2.39.5
