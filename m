Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955805;
	b=eT2nueu+LXz4LETMlcUHl+wGH34lUERPOBuu1nPLFs23o7hbJxfr4cKLI4DsqpUjBf8I
	 BSEIWLskVgdLsOrCy8xBn4l6ahXSN1gjOZos/pl16itXqK29GFe5g33dmjKtGjDP3vB18
	 lsVZjTBuFW7pIAFStClMNpv9f/+PQos2d6Fh50ozYPM+QKitS4wddhJ3BAkjtH/fd3dwQ
	 6YIDWTxU56C+ScFLbufts9u5lxGLncZjNj+47RhW9IvT5DvgPz0fEIrtzx9rXCyEQQ0Jx
	 X0J5l3A4DzZBLh+2Bpc+9jdgtc2SbQXjpYTPEsfHHtXXVfGBcEtsaYaup72CKlJOofw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955805;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=znkl3+s8Q6lonJ2T8dTKq3jONzdT0wmaeYMGYb35KgE=;
	b=Fw7tsLXMtDGrQmrEzthaRMWyWEbFKYQvzY1+sEhipQHtpBZItXZ1hgmbfI57vVtwwl5D
	 ZzB3ZEkAWB9XuiJS6E68ThHWj19flr6jYoQRAY2yXoXgW4mwEOdfvg4+ovH9ahQMhyZxC
	 uUM1t2V6kh9MyFJ7Z8j7hPUEt4UFx2fr5+/yOO7V136yf8UVh4b2+WXTcKMQIEBlYaJ2X
	 wv2ThBHfcAxSbtfJAmKzmqvJ759DgydGh9u7mrYVPoR7BWENlLvg1r2imeOI5nWvibVgZ
	 hBBhRJnMK39YNa+7UUl/3YmUfinYf+HbmcfhauVivYOpbRQJp5EYRZiEom7CdiElZ/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4q+I9ni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3176606BEAE;
	Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4q+I9ni
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955804;
	b=I2cDM3nQ0MFG/Us8Wi5gI2jsE9Qks1bCxGiMI+N86MFnxO7j14Op28oG2/9/WCvfxX1w
	 6WxvsRPS6OwIeD7Xw5p5+4SQ4H8iTxbonIYUzEDuaw9nhfRJFv1C9L2t/mTmL7it39qA0
	 JRhrcbeJ/d+9/VVP/EyDn97eHPkkAM6PfAXo9/UXiJh5y3P+48DGTBTVUAAONc64TdldH
	 w3WUYgWfzxPxWZVU8e58gwXq1p5oSyrLrLqkAcORYHeor2Tb1TjAOrzcJhzE2WdRx1Mke
	 roA+qzwxA69REQJ60mt73B1SKRwvBZnE0W72rHKEcpL8trVGcVF/u1M16MZBYUQQdhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=znkl3+s8Q6lonJ2T8dTKq3jONzdT0wmaeYMGYb35KgE=;
	b=QBISWu00pXNWMT06lf8DO0elvWFqWiLfhuAZklTRk4FIMe+zDDPu/8wdFCuEfhMw1B/W
	 PbqNEG17EZSX3uw+TrfoLhnWHZ8U7VmosLdSKQrjYmJs371eCGXd3wvg2CSlfr7Zsl2xn
	 eu8x6SYTklO4rj8XlMYahrM2zRdrkD1n7UHmpuYiaOPA+9U0xB/q0G7/wf1nFWlXPhBnI
	 otBzv8Zu+RPUxMYFjbP43mKT+PJgD9rndLLTsHU3y5cAOwZnZnXmOVEvnN6wt4BrqLENK
	 +5ggIPDhaLPZ/3lGKDRTYMgw+ngV+R7iNooGSZ8s7TCCaAg8OgNk5UYDXx1bW/almWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9CB911F000D9;
	Tue, 22 Dec 2026 16:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955804;
	bh=znkl3+s8Q6lonJ2T8dTKq3jONzdT0wmaeYMGYb35KgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W4q+I9niWGZKiKkSElCcoiU0lFliwYZvFmrJTRDpG8JpDQyHCxGTfnpvYvDEzgpyN
	 5nuj1IQlEOxYk/y/mJ49g/rCHlw85WxUTxB7MZcDlDPaZdeCuZGIfnmE32Jo7QbFCJ
	 EmNRAbBDr26x7Td/djcNlH4TtqUQkhG6JjP4gGbK5xwy36pRR8MqWquRcxxTZIoBDd
	 6/XaYBDFt7nGQV/6y3Dqd3vjbcXh85DBI7SHwCjedz8wiIXuCJLGwnXLW9o3sHiWW4
	 9E1P86IbryjdZ4ifCqY8iHve3w2eVuFnhpNs547voZoNvniyEPNcbrKwXMdhKhWTqk
	 viixOSJYwUOiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 259E0568D7;
	Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:27 +0000
Subject: [PATCH v3 26/30] libceph: name a migrated pool's stub by the pool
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-26-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=1730;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=9jpL4JhkPyuMcZ0ESdyM2aTvdnWoSG+JwfK71gwj3Hg=;
 b=Jp5Ft2NPciL+JeWetuEXF2468XJ+dMoDrc3EjcGmVKMXQ1SwIIkKnvF0C2XysdskgBQBnwIr+
 qgcWTmiedVwDrAQiE0znVhbUJRCgZGHYaErFRam/6PK2Ek8grzWeaME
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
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


