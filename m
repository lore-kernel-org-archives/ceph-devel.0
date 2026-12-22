Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955803;
	b=FTuQ6+iZqHY/qMpvacgIoJul8nSK0lO9q/CNrJ0/jEqSgiJbSM5dLUELfDSnzoqHAXpe
	 YzpZrTmgycMboMzT0uRKd4bpQhyN9lUj7mFDxLx+ditVCiAFusZ7oQ/BVcL+Puo26Vj1n
	 wkW3T4Q3ZLMnnsTvMOITv0LVCCAYt1ms4ipi03BRWTHVgtlVQQJRtCqDeiliZIsncs3CC
	 QtrAFa5bRYWBfLptn7ktkATi9ylg3wOSeTS1+6c131rHmtQlUH6TTZKYbtCwfvIiVUzLt
	 51nlU0F48hC2+NGOz/D7EsBgYHQOKUh0kukhT/3lAfHNS0pU2RkYgbyPqzJHeZw/3JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955803;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tfnxSO8UmdvDxd+HFGjjRMwwU6caidduoL3+ReQl3TM=;
	b=cF22DFyY7ScSdW8BAdSLACEVCfab0vXCUz1mSBLvbJ+CCzLpvyIRTdk9PZC4VKWS68dy
	 Vi16UdQZLjo6rm7Wk+niKIYN7xZub2K8wP7cUqAtYTFushPZ4X5tPSjz493ZGcIpftscF
	 2KiUKgjLwvxGOLDRTappAijuSJKzPfaBJYTaZaCPQwJAx1W4gjdacEFay2shyr8hhkkx2
	 tG9aMQz5VRLjrZ6Azwy9IYox63HBL/rVwsly0GfmcousyCa3d0R+d+V+haVsg3g0HrTeV
	 z4h7GZseHFperrEviI12I7Dj0vkaZBDA4R91QQWVA9jMsuqf8EaKGy7GkzLw+DKlRBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J44eV0tu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C2F606A33E;
	Tue, 22 Dec 2026 16:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J44eV0tu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955803;
	b=y74BWtQjQ7BHYnB8WiJFXdn+JnTjlQkl6yNKyUWk/ZxpEwXsq4wY7D7mhnUBQtzQhiue
	 uBp5wF1kUkd8ilnoJpruAaS0jRkIgPd118+L98zikbHFG2wWoLW2z3sIJVe4cA8PAVN9S
	 1askNnMwVuWOntyD1W2s5rjofGUiA33AcNmx7z6Fq4bHIgmD+UN1D7ZYtVdC94/7yN/s4
	 /XBjQUuRzSKivQfZzpU2eHRLQZGWoX5t8JBMBKwkqp6gqyKKDoHfItL/3FsO+q1QiVn+6
	 7qqEc03MdF+xVumKAqmXvhiYmKip7G0q85JQqfjeYAMDceOTCvh4lLC7+pyg5FnItMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tfnxSO8UmdvDxd+HFGjjRMwwU6caidduoL3+ReQl3TM=;
	b=fsQvaTMSCuZDwW+tp4h9JqX2irYUZO1uU2rKq5Xo0TuGveLgwjUMJMrBksVESGFKoOgR
	 vEDEiGjQUgKuNY9buxzUgRzDWBAOXxGZ0hOBrb3NYcuDu+CeEPTMDB2LyI1Dur0Gml6Pp
	 YLw3iFZt+Wbs8+DVnlQ84GZ+xBEQirwOUQpidFe3pHY3KlQpdarLnDANuJVuWgrbdtBhZ
	 MiNGa57ihOCGwLLOi1QATYzGbuUC60mDaip+tTImJ8ntPktEHasDB9LQSY8lFL7S8l2YR
	 QvYfBnJfEtvdtR4PIa6vCfB3ddDsp4g06HpS+w+AZCv9Ilcx15mPhKz9WsEBpTIrCLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 005FA1F02830;
	Tue, 22 Dec 2026 16:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955802;
	bh=tfnxSO8UmdvDxd+HFGjjRMwwU6caidduoL3+ReQl3TM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J44eV0tuaNydBy6Rx5ILlYgdf0UvihqJVchSNirIzqizkHSDJUvV7rP4xJBxUjMZS
	 7MRhW3AEEMeSFWUMEnaHX54miQUXPZPJk5hsRyNGEVYctTNKsaW4MQM2fzHPISjpBO
	 O6cBaOvYDmnniSwreHa0qTkE4DGSBp+6e0cKFMwqhWlqml8boGC3iydUo+3EfUhmgb
	 58AGeM0YfFyWcZ8Xtm3bflU8dKub72LunuEvYgwmO8QWIrReQ14VtSIhwlZJJlubbz
	 AMC9beLsymDzRsyXctcYISxfX7gItIAzaYYm9TG9SnjsNeebLqLwv56c5SQ7y5y2yE
	 KpW/zrJVXTJ2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CECA568DE;
	Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:29 +0000
Subject: [PATCH v3 28/30] ceph: follow pool migrations in the layout and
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-28-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=3053;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=2M8KYc+m5wVJUQsNZu1B3NZ3pYVivviKR9g3UnGBV5o=;
 b=KyRpAqvc2Dig4uo8HoLbQF8pgIswgsnMOVwX2bJ/Xhr/YPhePFzhNCZBhxye6su8n68b/UAK8
 UI8UGJuN3yRCTYUX/5MEChV6Zfofwea6+FHUOHC3JeUF+HmrXjoLuW7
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


