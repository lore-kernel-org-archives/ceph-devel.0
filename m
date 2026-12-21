Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871093;
	b=OzUSnSlqE78pgh3yRAH+I0qPWcgeg1SmmtQJApvpifJgE+CubMUAf5fbcpklXosGB+WL
	 3BavylW5FlmD28Fgp/hCCxiCdMxpqJo+6Q0t7faWHctCMyRQx0k+m7dXNQ8eGXJgMaYvr
	 qFXPmmnslHQpTuyuDwqHAF+hTOKO2CGWxq3yk/2cXuwtnLsbm5Sbk2F5VM1pPrPRA7mO8
	 +0TfWrk2FEATFesMKPowkv2VFXBC+ixFM9aAeHjQapoD7+lWXt7egyun4q9rNgQqLee/P
	 /6mDauRoQhFvX/VS9WYN6qwMRd4ErUpOOjHOQH+h27VZ7dLRS9yCv7u4uapnqkvxWsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=be74AbYVkO79fz/JN7LkQczbtimEg+wT7K1FsqIOtfM=;
	b=IWJL/ZSVrbPHW2hDkD0Z9aLQToIHMscVt0Si+XoT7uPLBxMJ4AcRfFbfHA5yGw87LI6+
	 MAJhFsgRCEOmgOR2xcaxqU4//3eF04tflOkYMisILUWDhuM9RPxXl65fhECeeqNLT7mTV
	 JnCysrHA2TtRF1lTMH0XGXMGANe2KrzJeovtghclImhY3e5Ai97opfH2JJn2W30EwN01b
	 1dDEaAmPt/GFxgMz/lFOEXNZvOXMmQYhPtFTbFyOztLV12SQ7MeXwLwN9OCut/IW803xR
	 rLj0Lp/5QCJsU4AI2myutOKi76zPKZSRj3sJyBEixab/s/ydaufYfpqMwaIAHonrwDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEYRJawn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54076606AA86;
	Mon, 21 Dec 2026 16:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEYRJawn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871093;
	b=mQm7MLOLdrnDutjeDPfIfvEH4SN2Sw0GNzdfxsyahjtB/WUe4o5QoNgKcKBy4ZDJEofp
	 HJXEUSPQtVUVTLYd9P4ueuuzoUbhnDkVf6TIch3wyzayCPYlG49RdMpebIMXwBiu2LbJp
	 QjSwW+wSm1tN9g3Xd7IVKJC64378tXLwpfiLevf65tOb/eDQdT4gTNAlzFaMw144QhP35
	 NX1v8vLNQelhXT/83I1VM9uUVKScsQeJas9xMlegChjEm4O6KuYBrPy9QRwbIXkMn4CuS
	 FcE7no4WvXrrg6dT+dJAGpcn1WurWtMLc5xBULfEhOwzwGkjJkZwO67Cr2tSxvIOaUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=be74AbYVkO79fz/JN7LkQczbtimEg+wT7K1FsqIOtfM=;
	b=ex0PvH8qhinjcq1i99box6+V+pBNQtpvV7Y+0/4GAE8gqUM60AZEjfw2QMz1zlvYqcdA
	 atFaDyo4w0fLN39gPIarq0JEOLJ6cl0IEwbjCI6YQ6yYsXpzbF3jkI7eUz9bkyLdHWnAi
	 9Qujk9ojXewmXQPtLlHXab/TJWuo625+grUvTTTsVzQi9TTPgbgqJnLT8UgF5C8BIVr5b
	 XLzLIxpAHWz4UgtBcRi2Cb33/p/PlY/YQbLnHwRlbSPX9hklYscIHiSqLAttnJYTdGZlZ
	 A4PG0u8a4rS2+TVQkEJfy3zz58YJGSIhpP1TqbbEkBOLmLSLIuovmTsuBGA8JzzElbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 234701F01541;
	Mon, 21 Dec 2026 16:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871092;
	bh=be74AbYVkO79fz/JN7LkQczbtimEg+wT7K1FsqIOtfM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QEYRJawnxwWPC8/QA75qgUqN9TttqAQZGgTg4n71RLNMmW1hHi96vFkm2AgWzFeqA
	 xkqPUo0hk9bT7sUQy3ZhmOptwZxP+u4ilMMJCNdYlPRTI5nTwaASoEs+TugiKzJwhD
	 LLbZJSR+hSWyAGSaPcBKxgc7zqiOd9frk2cyV+Gf4Kye/rpcFZu0+chTiBNodQPMVJ
	 qLC1q6AhwBc1gIkXMsktIwhO9IWgmvDp5QsoA5V+ekGW/AitTLvXFxyVcFut+WrsXc
	 QlbYQDypcmd3LnfjA31Sm1u51Dos+NLPhLo/cKviK4uVkG/d7jXLvngE/AZeT3K/sB
	 xTy75sxMu48dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5BC90563A7;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:26 +0000
Subject: [PATCH v2 28/30] ceph: follow pool migrations in the layout and
 data location ioctls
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-28-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=2967;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=98M/VIdQyKml4cHf6OTIajn+zKMKPwQG85yYtY894a8=;
 b=KwFeuY/YPps4fCwGiLJOCbDuWiaWI3ts9czCl4N31U367jLUUMCzarOWwTqTBFOYto4OZdQHS
 Rlsb46zbfm0Aokf4mk9rSSdHRTLK4Y/LOJ1nm+ViPfMoMADT84TYp/e
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

After a pool migration a file layout's pool is the source stub, which
holds none of the data, and the pool's name gives the migration
target's id.

CEPH_IOC_GET_DATALOC mapped the object in the stub, and so reported an
OSD that need not have it.  Map it in the pool that holds it now.

CEPH_IOC_SET_LAYOUT and CEPH_IOC_SET_LAYOUT_POLICY refused a pool that
the MDS map doesn't list, and the map keeps the id the pool was added
with, so the id a lookup of the pool's name gives got -EINVAL.  Accept
a pool of a data pool's migration chain and leave it to the MDS.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 fs/ceph/ioctl.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/fs/ceph/ioctl.c b/fs/ceph/ioctl.c
index 12cb50e0a166..a7dc4bd4606d 100644
--- a/fs/ceph/ioctl.c
+++ b/fs/ceph/ioctl.c
@@ -38,7 +38,9 @@ static long ceph_ioctl_get_layout(struct file *file, void __user *arg)
 static long __validate_layout(struct ceph_mds_client *mdsc,
 			      struct ceph_ioctl_layout *l)
 {
-	int i, err;
+	struct ceph_osd_client *osdc = &mdsc->fsc->client->osdc;
+	u64 *pools, root;
+	int i, n, err;
 
 	/* validate striping parameters */
 	if ((l->object_size & ~PAGE_MASK) ||
@@ -47,15 +49,28 @@ static long __validate_layout(struct ceph_mds_client *mdsc,
 	     ((unsigned)l->object_size % (unsigned)l->stripe_unit)))
 		return -EINVAL;
 
-	/* make sure it's a valid data pool */
+	/*
+	 * make sure it's a valid data pool: after a pool migration the pool's
+	 * name gives the migration target's id, while the MDS map keeps the
+	 * id the pool was added with, so compare their migration chains
+	 */
 	mutex_lock(&mdsc->mutex);
+	n = mdsc->mdsmap->m_num_data_pg_pools;
+	pools = kmemdup_array(mdsc->mdsmap->m_data_pg_pools, n,
+			      sizeof(*pools), GFP_KERNEL);
+	mutex_unlock(&mdsc->mutex);
+	if (!pools)
+		return -ENOMEM;
+
 	err = -EINVAL;
-	for (i = 0; i < mdsc->mdsmap->m_num_data_pg_pools; i++)
-		if (mdsc->mdsmap->m_data_pg_pools[i] == l->data_pool) {
+	down_read(&osdc->lock);
+	root = ceph_pg_pool_migration_root(osdc->osdmap, l->data_pool);
+	for (i = 0; i < n && err; i++)
+		if (ceph_pg_pool_migration_root(osdc->osdmap,
+						pools[i]) == root)
 			err = 0;
-			break;
-		}
-	mutex_unlock(&mdsc->mutex);
+	up_read(&osdc->lock);
+	kfree(pools);
 	if (err)
 		return err;
 
@@ -219,7 +234,8 @@ static long ceph_ioctl_get_dataloc(struct file *file, void __user *arg)
 	oloc.pool_ns = ceph_try_get_string(ci->i_layout.pool_ns);
 	ceph_oid_printf(&oid, "%s", dl.object_name);
 
-	r = ceph_object_locator_to_pg(osdc->osdmap, &oid, &oloc, &pgid);
+	/* after a pool migration the layout's pool is a source stub */
+	r = ceph_object_locator_to_current_pg(osdc->osdmap, &oid, &oloc, &pgid);
 
 	ceph_oloc_destroy(&oloc);
 	if (r < 0) {

-- 
Git-155)


