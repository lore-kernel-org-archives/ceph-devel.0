Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950495;
	b=q26/MY4cKk6ib+gVeik/nA3WLSAdxDh/2pvJj93wkTFP7mUHc4r+soC1XWUeof7dOT2h
	 dYgHcu1lW7sSs1TSmhOWoQvBuLtoSBZP6Nv0+EkHL9fe5APBJJTfMH6zya1kAsCmbdluU
	 B9uxsDJ6Gi+EXkWGfAe91b8IUmL6abkTsPw/zLPE/Gd+jZ/1gH2D3tXUj9ZAWfHYqw03+
	 VPxV0C0FUFkvrYlwQH0t2yowZYDKs/+j64hHMJ1IQ9CR5Z3Vd6eOqhxpwsLDVNhi4Fqm1
	 FCDQqqu7wyUpB78N6/QReBZDUKWXL768a5frt/we6s5cNEK1Uld61TtWk34ccyDiZ5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950495;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=itz+ahr1hwFOheRBOge/x5L4oNAnDhp64zs+hTCOzws=;
	b=ytOxBtfMM8rFScMcRjBP4JcQlOd1g0qDYT3BGGjouBFEsSEC/0wuEVKrzQMDbBaLc5oj
	 cYwD9KAXBXDCXVEWaCanhck8NewfaoYFWF8cxbbMeZusOBpQhfxUCVE1hzH22STiWFkC7
	 68wwoTKlegZXKQzZcZVAa2/7195EhXzJdKi6q323xU3JXsMGnOeYgNi3ebVBAwl/Uda/Q
	 c9qP95bxXxIR2Ey4eI1YtFuEBvc1KhP7tVvrzJZUPdaEemI1i+lXbYd8FDxir7gopi+5s
	 NECRJ8Zk6NvC2ylLSr/sxved6vDd7OgJqGDjNRHEw8rLjTL+jiJ4fiTqU5hWU2aB0ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/8UZBAV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC383606A331;
	Fri, 11 Dec 2026 00:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/8UZBAV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950495;
	b=GoRhQDrVmkynpXJhp/AaSm/wApLge1rXaoTvsqNRLTFuJe+qYHdfWDPxfzaKFUYu/+H0
	 ftOXCCtCOPDWA9P4qUyDKdAhtUfF8KhDO5mwJ/lkIqDPExg+0ak9fRhdlbY7ootKwjYXO
	 k83jMGJbRqEsXP7cMvxuDDNecwM8nTMjESS659hDYg+Fy680z9u1rwJND6Lm+EaWiZmA8
	 ij1sAPfWwYYj8VTcOSNwHmHkleZEbRARa0L4v2AH+EkYdG/LHRCaLfMT0qo8a8xgHKoUN
	 Ej7WMg+xaj0vCZXL84zixuF8byMAxXvbEEFnTCN1SgH4rtk6s0byK5C8XaQ/MfqTsTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=itz+ahr1hwFOheRBOge/x5L4oNAnDhp64zs+hTCOzws=;
	b=QWYpbQtYRfRfd5GzFaUWAGMW9dUA97XOmgtw4SdXr8fXR5OILd/IyjdqzIR6gIo2dET5
	 v92vhPxg1T/WRDM2XH3mtnfTPDEauNzLkcbyJIJ+0IFjpSzXlMGjPWDj9WGsTE5EOIJIf
	 m2s1s7MsjLv5zhIofQg9v4FKzgyJ7LXO4ZPsj7UcB2/G1oFTd//g2ZQa+yKFDKyHEF7W8
	 yU4bfi6R9is3DVyxSo78eht2HtGk5i2VdoB603xhs5nkHvPnUD09SAzWJQP2VGyVChfHU
	 wg592IBe+h2zbN8ee72WABoHvD2Sspym3U+NPAr8XGHOLL8pS6AWd3N/x+9pzhe/19g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D2391F00A06;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950495;
	bh=itz+ahr1hwFOheRBOge/x5L4oNAnDhp64zs+hTCOzws=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m/8UZBAVSei4fD64zqJp98yNrDLe/o+sAnGGxLBf1I4mdVzd572CwNYDQupVokhog
	 aoT0lZ7MSnl2af7PT5MVYQVOEEjvZsTtyHr+5IeP71zXH+1ZZMozgXUDHUpmHVg2u1
	 wv+v/DTb3QItBtiQkPv9UsXbT8IaouYUAwE+tk/L7EsXOnGnAv5AzVWwuxxBe8T6Cu
	 zzXwinwYJJ5PfZrHmqVCKXb2fiVSdTEk6dx/ukwrT0TlWELQf0Q3GgnzM6/aAri/+1
	 LPBqStgVyM+dpqaC7JctveW8b/L9tv8t4FOCox3jB/1H2XGraOmGpq5BWzhxsNPn1y
	 QHtqmN80EpuGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0B83523DD;
	Fri, 11 Dec 2026 00:54:53 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 01:54:50 +0100
Subject: [PATCH v10 2/6] ceph: drop the async unlink inode reference if the
 request is not submitted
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
Message-Id: <20261211-ceph-mdsc-mutex-optimization-v10-2-ce044bae2619@clyso.com>
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
In-Reply-To: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796950491; l=2764;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=qKa8cslJBxS4Zpq9TomdbTeNWYqLCtlUxDDHx9wK3bE=;
 b=Em3zFPuZJAgLrycMpqNGI+SX3nCBgLQI/TQUbeDwfrLVpLGvDV6zu08BBzJmbJuYs9GvksvN5
 p5NxxHi4HsjDUwfXGOBmTqMo6UIGo44OpmJgbzNWzPmnE/nVf4LBw8i
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

An async unlink takes an inode reference in r_old_inode that
ceph_async_unlink_cb() drops, but the callback only runs once the
request reaches the dispatch path.  If ceph_mdsc_submit_request()
fails earlier (an interrupted wait for an async create, or a failed
cap reservation), the reference leaks and umount reports a busy inode.

Set CEPH_MDS_R_SUBMITTED once the request is registered and handed to
the dispatch path, and let ceph_unlink() drop the reference itself
when it is not set.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/dir.c        | 11 +++++++++++
 fs/ceph/mds_client.c |  2 ++
 fs/ceph/mds_client.h |  7 +++++++
 3 files changed, 20 insertions(+)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..18a701f7bffc 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1468,6 +1468,17 @@ static int ceph_unlink(struct inode *dir, struct dentry *dentry)
 			di->flags &= ~CEPH_DENTRY_ASYNC_UNLINK;
 			spin_unlock(&dentry->d_lock);
 
+			/*
+			 * ceph_async_unlink_cb() drops the r_old_inode
+			 * reference, but it only runs for a request that
+			 * reached the dispatch path.
+			 */
+			if (!test_bit(CEPH_MDS_R_SUBMITTED,
+				      &req->r_req_flags)) {
+				iput(req->r_old_inode);
+				req->r_old_inode = NULL;
+			}
+
 			if (err == -EJUKEBOX) {
 				try_async = false;
 				ceph_mdsc_put_request(req);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 67d759fd6e7c..1a5906ff22b9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4011,6 +4011,8 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	doutc(cl, "submit_request on %p for inode %p\n", req, dir);
 	mutex_lock(&mdsc->mutex);
 	__register_request(mdsc, req, dir);
+	if (!req->r_err)
+		set_bit(CEPH_MDS_R_SUBMITTED, &req->r_req_flags);
 	trace_ceph_mdsc_submit_request(mdsc, req);
 	__do_request(mdsc, req);
 	err = req->r_err;
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 1ead78c72da7..f649637f1374 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,13 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+/*
+ * Set by ceph_mdsc_submit_request() once the request has been
+ * registered and handed to the dispatch path, which from then on
+ * completes it, and runs r_callback, on every outcome.  Without it the
+ * submitter still owns whatever r_callback would have released.
+ */
+#define CEPH_MDS_R_SUBMITTED		(11)
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;

-- 
2.53.0


