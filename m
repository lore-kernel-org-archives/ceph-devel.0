Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871094;
	b=2g+bl/QxhfG9sjJ9/J52OCnO2EcbEC/yBEo6TpnDBVBWX+o57fl/3cQusbTtIWvQYc4K
	 Yt8XZ2lFW2HwQdQ7p6sNjvUHcfTKAMwZ3yEhq83ibpXtn6DhxqdGZ1ptwdynbEho3FkHR
	 y0glyYKi++RgrOOYfuTh/Hmqob9NK2GAHIn/lBT+kcj+F/UoLvEofGdO667adYWHLL9ft
	 xm+mMn+p818vi9PM3V7+7NFm5j9SgvUvzzzfMe8wEyrbxt1GAARM5PjAunLAJxR92m2dL
	 wnqQ7ZbHffzyvISqtiXbz7dEASre4j1h5vMKhPUlebydWyDgxicDOssd9oYo2KZFXwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871094;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fcaPhOvqYdgmWrXhj58EjRCEQQarlt99CXZm6I9V97g=;
	b=T9BDzO67+9o7Ll+QiGGOp6neOJRyreFh7XIgWSI3rcApHNGLZ71wuZr7n7PkFKdIwBHP
	 0cjLTEWGyf05Jn+lBjg7ThCOxiVaGOYZbm9El3JXmqG2XjYwPf3TABsHjUejTTXQVwT+n
	 PSEXFKufYHZajZewmKJEc0/2KZeeL82ZiTrq0VYrlzOZkdkbxrEkZvqRDM658LsJmjU+Z
	 +aTMK/ZOLuMBPFohd04vep127W+Mt0hBTPxSb/6siZsRWgczflgN5hKTXc4PnXxdFbQ0Z
	 T9TWCM8vEyohpJbBmylsHqcg/pE/qiJP5j5ZCiGbuJp/5c5PkYdRVy02qqxKXS4WIZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnmYgWf4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199FA606AAB0;
	Mon, 21 Dec 2026 16:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnmYgWf4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871094;
	b=WdVbYFvD2jE1pF18rhVkooZw93ytJ6/g4aXGm0pvjA9cfJW5XB5HSFVOwNSsuVcHkpW6
	 7FHcMz0Y7R9U7KCY7Lh1tF+qvG2+7rAsWqRaCRzyhwKQ+y9V3EgReYJHbfWBI7TE9kodE
	 BuMAXGkTVPBo5r6Rv1M371JoWwtRiJcCzZIkWN7ybNoIC4apsjYEHZNzlBtv9r+0c9W66
	 9dG1yfy6ui2PKFVSpb82z0vspxj2o/Nd3/EkgYNG0N/rAad+qGUdgzOvdFzrBqhtbEIG1
	 1DoLIBCTFGbofi9nZlfKbRjtU9Hual7y+MKRLFoeNizbGGPQHX3CkCB0tsnRgmcjETw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871094;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fcaPhOvqYdgmWrXhj58EjRCEQQarlt99CXZm6I9V97g=;
	b=XUWT83h+Tj4SFyKnxPHVr3T1I4ksKNBr/wL7GfIkckWz7545XhAP8+bJWzpym+k5+1Ut
	 bwY5T1f4G62IFxH5ZbnPuyskAPY4j9iGa1dH4z6iFDq3JEq1ZPSJeCapg3k/MS82FxEOx
	 lcNowihull8/8ZpF5nw3789xLGysCiEJW7pcPnv093q5Me2+lnPziRL8BZAULHjc10LOR
	 0Lgtes7cLhDgt0niE3dnFSL3zggjwlvh8ZrKYCzJ/JE/VZv4+Ima7PlF47kNqdO8vFgoy
	 kF3YmUtJ5LD91AA9ksXHlMeeY1Joyo4sm3tuogxZ0emNfYrBujWfP37yWmnn3/MXlhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91A601F00AFA;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871094;
	bh=fcaPhOvqYdgmWrXhj58EjRCEQQarlt99CXZm6I9V97g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MnmYgWf4ZDbpIG10qFXwajp51YPnoo2BmNne+1fOeXUtVlvDS2GTaqTNmMtQhNsYb
	 TxJbWpDX7EVHi298dN0anQjWjHMpfu5hRTKNPhYkgGSuOFo7emqrAfEKcoUumjDUwm
	 T7mWiTweYOPuekQ0U/m7KiwoXdk0b2QAzsE6eSLNDOtLECkPX0Z0u02SVuGmkdcbcK
	 53SVeKw8ZD/a5gkvpcncicGxlmm0TUi1bYt0HSDvRJVioDMIZyWmF5u2UKVeOT1B4r
	 g56p0y1e7K1YoAss2ag+yycTT4iQTAfQ4qgkem0Z7vyb1j23Cu1WZ0aBqBbXG9BAQg
	 vll4bNCKS1S7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3382563A0;
	Mon, 21 Dec 2026 16:38:05 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:24 +0000
Subject: [PATCH v2 26/30] libceph: name a migrated pool's stub by the pool
 that holds its data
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-26-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=1644;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=Em4f2V7AIWtbivQ+aRJ5766KDkNLm6pOfawnwNjp4pI=;
 b=LcwbY0EBA7v7s3p4Zfw3LGEtVVuO4hdmHf4q+DgVRNZ4SYBRIFCnVbZvJsKvxUCpYiB71eiVK
 AAyBTAA9lc5DPB0ZG714V6uNH6KiDiRc3rxyzT6+DlN/PjPk+qDKPTn
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

After a pool migration the pool's name belongs to the migration target,
and the source keeps its id as a stub named .migrate-N.  Ids stored
before the migration are the stub's: a CephFS file layout's pool and an
RBD clone's parent pool.  So the ceph.file.layout and ceph.dir.layout
xattrs, and the pool_name in an rbd device's parent attribute, showed
.migrate-N instead of the pool's name.

Name a stub by its migration target in ceph_pg_pool_name_by_id(), whose
callers are those.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osdmap.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 53745f7aa9f4..aa09cadedc60 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -790,6 +790,12 @@ migration_tip(struct ceph_osdmap *map, struct ceph_pg_pool_info *pi)
 	return tpi ?: pi;
 }
 
+/*
+ * After a pool migration the pool's name belongs to the migration target
+ * and a source stub is named .migrate-N, while ids stored before it (a
+ * file layout's, a clone's parent's) are the stub's: name a stub by the
+ * pool that holds its data now.
+ */
 const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 {
 	struct ceph_pg_pool_info *pi;
@@ -801,7 +807,7 @@ const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 		return NULL;
 
 	pi = lookup_pg_pool(&map->pg_pools, id);
-	return pi ? pi->name : NULL;
+	return pi ? migration_tip(map, pi)->name : NULL;
 }
 EXPORT_SYMBOL(ceph_pg_pool_name_by_id);
 

-- 
Git-155)


