Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798827601;
	b=kn68n75KJzYfdF1hpqlqrt8gZZx1r5eyCtzxKd+O7mRj9w8ttQkWEMuEQiEA9YFg+5s/
	 IFFWBt6AHLArdSVsEN2dPtvWY0sgsevFy7pyb8opT+s7ulaFJ7vZOzeDdcOI5xaW3WTAI
	 kzEZ7qsLqQ9g9ecsGGdN6JT2vGydpXaY3ZoWYIEbON+oBKJBQzGxJtdJgd/tv1uBrGl30
	 86M5se3WPufHss4uZAeHCtfW7wt7cDU2iV75HF0dNtpTtReacLmIEqWs5/twtEAyFxvfT
	 WD5M4ZNWd8cZyzE5aDFONcbIMN8yiG3J9A/T5gYhNtOHJNen3BjRLFbJcnxtDsrMfdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tfnxSO8UmdvDxd+HFGjjRMwwU6caidduoL3+ReQl3TM=;
	b=qqmmFclcHVPcvuFUoT7IPMBRidiN6rhJa02wedp81cElmn1qsqdTsj/+nm1ah2xSyKb4
	 kfpmpWdFukWqMFS6Vx3A5DgqmRTGdpL1rBPwn1oTqfw0H981aCNz9/teQH+G8z+ml7Im5
	 NNxoXtEQgPmnTEHG7Q6pqmuIBxAi3C66q2GF8XuQUHUIyouDzB6V4mRwAFm/hn0KV9gNu
	 E1er3ejl3z5uj63SLQ6cJkYXX+u85WhDTkVMNapLCMIkta3ppa5GhbQ7PnIj7f4TwY4Hw
	 folKsAJM9BYpUBSapkt9uuPj5glQMUUkb7ICnyRoVGdEyzS/BitxhZ0tc3bZqXRETNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjQ6AWXD;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C767D606AF86;
	Fri,  1 Jan 2027 18:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjQ6AWXD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827601;
	b=197RpdCSQRAg9f2Mj0qibCgaImD6JWb1wMBdOZR5Pgw603gf49TppUqfQB4ke5dLbtWv
	 ku3YSpIiLg15WhzTwLA1hfvv62AkWboSFTHEiVb9JuZKAB1LGAao5e2rbj8mtN58L6El0
	 48vsfCaeUsG8U7A7vnpkFcDj0u2U5um1uVjQtWBNzlLl6CnpOEMZ5D/nX1Ls//qy0MZdZ
	 D1gfURVGHhCl5MIXpA3N7TccyfLQkRwFHn56h0Jfk3xlilzqKLRLI0J0Oz+Yv08ZogOeM
	 fDUY+KBUERTlmHfLEHEyLHPQoKVtIqeGF9yyR9TDAtFOZtigul6W92Xjy13KYoZp6gQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tfnxSO8UmdvDxd+HFGjjRMwwU6caidduoL3+ReQl3TM=;
	b=uNAgYrdLibYROXSHuk4eiuXYWr6Ov0ewIza7fUx0t5d0zsUaQAe+MWaRsU+Orl7PEVUp
	 Ht7oObKE8wchPPZJyCRhbU+ZqUk6ormEKCQmwcHN3FR0TJV7HtR2W9InZnlJuTqL36iH3
	 aHxy6sHF5UWgqfXNQuCw6B1jvKeYhlrIesogdlyPdpUPnd/pT+6WgcofPGQDQQ6niStI8
	 Nnype/scMY9KcfgKjk1myH91QSMJJQyxftR81aAN9YLc1IFftqbeQOXjkPQ+tbER/cDaF
	 k69MlIoacaWbthqEvUQJXLxIPijqcwvkIuSquDGvHOE9p/pzkKPh9zsVtBS9scAtD+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 440E31F00A19;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827601;
	bh=tfnxSO8UmdvDxd+HFGjjRMwwU6caidduoL3+ReQl3TM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZjQ6AWXDYRdY7VUHsgJKg6vg0n2vkmeMVN/tHT8c0Uzdo8oKrvedtlKLfZAQR4GfN
	 ejRV5IT3tqzSEWoNN6Z+mi0vVcYNpXP+Hcp0Wrn/dWCoTRwYD8fVfQCiOrICWyeQZY
	 aNdvcbSXiFiQF1eQVhaRPuirRa1yA3Boo8DLmVyLnkBwM8ZLYI44Vs4FCBpPpbp1Ke
	 PSY1+7LNQuJetwnGIdP3u+2g81Qn0TcdE4QubNnNQ5LiZ7Yb2P6Rjvwo/6l7YZlPyA
	 K0GHNI+sdzH5HcKUUPIv/Z0YB0rSBUC0wkY+MnPuM1PQCPG1/GrK3WPuiJ+9z9X9YX
	 Cwqr83FUtsz+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDA0E55171;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:55 +0000
Subject: [PATCH v4 28/30] ceph: follow pool migrations in the layout and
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-28-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=3053;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=2M8KYc+m5wVJUQsNZu1B3NZ3pYVivviKR9g3UnGBV5o=;
 b=2ag0dKgqgkXe0Ss+tGDUC4FLv3xZhDxUKvXD4MFDiQIPgtPjWPiF9XhqvwmhjfN2TlOL8vL3T
 imIPuXGoOPzBwcMKZcPcDIeUMJUOWJqtOW7pvziCVBMmGAS0IWbum4E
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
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


