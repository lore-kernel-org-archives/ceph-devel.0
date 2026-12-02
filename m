Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199903;
	b=Xqh72TeEyAFOLnH3jVVCVNbXGfOHO/QV5IvTv9T+BLhnIB+DxqcVmkO70/0IhyqqfPCI
	 iwFdKgHswcYIau1PRYtsMw3QBI9q1DBBpOwRTvxFGikLvEJCGzRuGLaNPzO+AfMcuKKUw
	 Y67t3fKk8lr6rcv0Ia5IEPgGVgV6z55m1VgLi0vQLRHpoR7UT+REdHjKiuIiINrbShLZX
	 EsakDaHn6W4uba/wS6VH2yN0K85Y8T/VAyxZ7ryBBuUuAC2DcDGdi2dD6TDeKuzUe0qRs
	 kFb3youNGPWc6Up16P/XJa2DbQ2g4k8TWkNIGxLAJe/A3pRaYzTITckMq5dExLYx52g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199903;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cPPpGK3GGzh97Inx24zzmIjYbgzRH7E/YxsijVH6jjI=;
	b=WFVtdX87iYFj2VOXVlgXTlLAUkolahrEitSUXZUGfv4fLXDz3ib3SI0rOnQ08Y7tjj8+
	 14kzQA5zke0+yUx2BZmGjtFtpyu/peQI9VJP/3iNctokiSiDnO0xTMFj36ZvKDb2XMN9d
	 LPGAVeuQ6TUCHmESxcCtJ8pBYJefebw0WL6TIZUoK5PgREgpkf2v3sf8Z7gdOlZAar+gD
	 2Ih7RPSeAHveAO8A910yMGcXUyh1fHXBKIluT5TDveNTKnZkk1mJ0gYzkgZr70Zar9P0/
	 znD3pkQl+Z4TZPaHW2Rm/SRPSRZfwsZ6y75SoAQQnYy3TjvGcp+p5PNhZiDPB6dTmFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HB5aAeBa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC0A606A335;
	Wed,  2 Dec 2026 08:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HB5aAeBa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796199902;
	b=KbTsFnaYvbYmAFA2IPQcSetRwx4SfK/Fi00eKKXkJdPhuJllKOTtxQdnriZWwJTS65Nz
	 DQ8qXudMavmyRx0TMVBbeynJQpYCAoFNV15gxbAPoNg85mIlyEFK+K0eRGb2MhO+ljexc
	 I58Xnv07RYAZi+cD73HsY6YJd9xsmsf/Rpc5GJQxcSwkqA54T9nOeiT10tlX8jOj8o8JU
	 2KSUhVzmT1Ar51ekaw+jSKmeBsLb6CGv2yR2RLNNx0aHhC77+P2G4527APSHpDxo1tEK+
	 06Nho8H3PDTupSp15HDo231nuvdIUVSuXoo0Wxe/yZ7/bPsQCkbdIxkLsV1l0gN9mBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796199902;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cPPpGK3GGzh97Inx24zzmIjYbgzRH7E/YxsijVH6jjI=;
	b=jFHrd5ttrfU+VXivDqRl3CH0Kr7s1RLFPx0jR8XZX5GQjKUytIu8seOFm+QCUdktsXgM
	 kOLv182H0vhVZQupF7q2K+cTXvt8UsoShanIcWTqpHjSkp+Vj6i0jS6JqsBUmqhXNJWd5
	 o2DFTGon6UnF1KefubDHcOWp3Sbo2gh6OL4FZrTtXofb1nTit9QQI4Z4DzKe/JDaO5bWe
	 DOOI/yNklz/bg9EpVXlzL39E5YuEZynzc99sS2LvwO/FYdsqdh8qc3gIJuImNo1wZ9kN8
	 RMxs5Smc4Okzxjj1ulbg/9H1/xPpDsCq5D3p7zp03ChzRDLw4ZAR2EqwEle9dtgIumA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7AA031F00899;
	Wed,  2 Dec 2026 08:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199902;
	bh=cPPpGK3GGzh97Inx24zzmIjYbgzRH7E/YxsijVH6jjI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HB5aAeBaJoaRiK4qWJcO43jbABiWJKj4rpDnhXOEdwnNiL36YI3+aLBYTVRcGdq2T
	 orBhNBWYmVxujVHpaeNwG2jSYdJYfLvg3ipS5M+GCK1YAZCE3wtN7XQjzrbtVe2lFo
	 WFvH1nsY0DDHQ+6PusPoAhMUuv2hhpdeSkrahAasIblhpjR+pQcLM1fBecOA7kF6YU
	 VCA0e7ZHAkRSE6xHUTXCrc+O/8FRLAwyiQ7hZl274L8lYlwTCh1SQPMqcTjivSncC0
	 UaIY3GTEj+joDCZOjgHApcx/YaI5eEUnl00kxeS/DOozm6N8FV+rrTlgughLKpLzrb
	 IYcWqEXYLUbrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 972624F309;
	Wed,  2 Dec 2026 08:24:49 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 02 Dec 2026 09:24:44 +0100
Subject: [PATCH v9 3/5] ceph: add wait_list_lock for wait-list
 serialization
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
Message-Id: <20261202-ceph-mdsc-mutex-optimization-v9-3-f7719b7c4f57@clyso.com>
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
In-Reply-To: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796199886; l=4398;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=8Kc6bgsf0wKhl+qd7EKyiMRH1EFkrF8lV+9YZOsOU5g=;
 b=IO0DKYF/PeUcF7f8RNko6wKQVAOtzCTAcfCXr8U3391VZfgm7UdCPBf+l8RG25THqA87tGzA1
 nFgXRNg31G4DmH0nprnIhF/hBMp/rI0V2eYDwZhGxGNyhx9ejSTFrjB
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The per-MDS session wait list and the global waiting-for-map list
are currently serialized by mdsc->mutex, even though the list
operations themselves don't need the mutex's broader protection.
Introduce a dedicated spinlock to guard these lists so that
waking and kicking waiters can run outside the mutex.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 18 +++++++++++++++++-
 fs/ceph/mds_client.h |  3 +++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 0465b4ca06c7..381df8dc1f5a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3744,7 +3744,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			doutc(cl, "no mdsmap, waiting for map\n");
 			trace_ceph_mdsc_suspend_request(mdsc, session, req,
 							ceph_mdsc_suspend_reason_no_mdsmap);
+			spin_lock(&mdsc->wait_list_lock);
 			list_add(&req->r_wait, &mdsc->waiting_for_map);
+			spin_unlock(&mdsc->wait_list_lock);
 			return;
 		}
 		if (!(mdsc->fsc->mount_options->flags &
@@ -3767,7 +3769,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 		doutc(cl, "no mds or not active, waiting for map\n");
 		trace_ceph_mdsc_suspend_request(mdsc, session, req,
 						ceph_mdsc_suspend_reason_no_active_mds);
+		spin_lock(&mdsc->wait_list_lock);
 		list_add(&req->r_wait, &mdsc->waiting_for_map);
+		spin_unlock(&mdsc->wait_list_lock);
 		return;
 	}
 
@@ -3815,9 +3819,12 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			if (ceph_test_mount_opt(mdsc->fsc, CLEANRECOVER)) {
 				trace_ceph_mdsc_suspend_request(mdsc, session, req,
 								ceph_mdsc_suspend_reason_rejected);
+				spin_lock(&mdsc->wait_list_lock);
 				list_add(&req->r_wait, &mdsc->waiting_for_map);
-			} else
+				spin_unlock(&mdsc->wait_list_lock);
+			} else {
 				err = -EACCES;
+			}
 			goto out_session;
 		}
 
@@ -3832,7 +3839,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 		}
 		trace_ceph_mdsc_suspend_request(mdsc, session, req,
 						ceph_mdsc_suspend_reason_session);
+		spin_lock(&mdsc->wait_list_lock);
 		list_add(&req->r_wait, &session->s_waiting);
+		spin_unlock(&mdsc->wait_list_lock);
 		goto out_session;
 	}
 
@@ -3925,7 +3934,9 @@ static void __wake_requests(struct ceph_mds_client *mdsc,
 	struct ceph_mds_request *req;
 	LIST_HEAD(tmp_list);
 
+	spin_lock(&mdsc->wait_list_lock);
 	list_splice_init(head, &tmp_list);
+	spin_unlock(&mdsc->wait_list_lock);
 
 	while (!list_empty(&tmp_list)) {
 		req = list_entry(tmp_list.next,
@@ -3958,7 +3969,9 @@ static void kick_requests(struct ceph_mds_client *mdsc, int mds)
 		if (req->r_session &&
 		    req->r_session->s_mds == mds) {
 			doutc(cl, " kicking tid %llu\n", req->r_tid);
+			spin_lock(&mdsc->wait_list_lock);
 			list_del_init(&req->r_wait);
+			spin_unlock(&mdsc->wait_list_lock);
 			trace_ceph_mdsc_resume_request(mdsc, req);
 			__do_request(mdsc, req);
 		}
@@ -6473,6 +6486,7 @@ int ceph_mdsc_init(struct ceph_fs_client *fsc)
 	mdsc->snap_realms = RB_ROOT;
 	INIT_LIST_HEAD(&mdsc->snap_empty);
 	spin_lock_init(&mdsc->snap_empty_lock);
+	spin_lock_init(&mdsc->wait_list_lock);
 	xa_init(&mdsc->request_tree);
 	INIT_DELAYED_WORK(&mdsc->delayed_work, delayed_work);
 	mdsc->last_renew_caps = jiffies;
@@ -6560,7 +6574,9 @@ static void wait_requests(struct ceph_mds_client *mdsc)
 		mutex_lock(&mdsc->mutex);
 		while ((req = __get_oldest_req(mdsc))) {
 			doutc(cl, "timed out on tid %llu\n", req->r_tid);
+			spin_lock(&mdsc->wait_list_lock);
 			list_del_init(&req->r_wait);
+			spin_unlock(&mdsc->wait_list_lock);
 			__unregister_request(mdsc, req);
 		}
 	}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 9528b839a04a..ce28e696cd12 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -532,6 +532,9 @@ struct ceph_mds_client {
 	struct list_head        snap_empty;
 	int			num_snap_realms;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
+	spinlock_t              wait_list_lock;   /* protect waiting_for_map
+						   * and s_waiting lists
+						   */
 
 	u64                    last_tid;      /* most recent mds request */
 	u64                    oldest_tid;    /* oldest incomplete mds request,

-- 
2.53.0


