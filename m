Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.150.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187069;
	b=J3+mFcZYiZ31dRYEX7fMFXYOJW93TRz7TWo/3vuHCvC1bHrm83JLIWP99niIGuvcIguY
	 m6PZYomhFmF77egooOCW7hiIdiTsgB1jk9R10jB8tQmjqW4czTRu5b97MfDterCGfpusP
	 TLU9v6Y0ACpC2V6xIk8b8dM8/y27nSuPyXKW4IgGiV9QvaXg9L2Av+2APcZr9hORUKdq1
	 WvTU8L3zhjKLOcL+4zClzSjf8khP3vkF7wBm7sBqXnKnisRRRxZWYt9f67z2zI/8ZZGzy
	 seJwyud+ievwBDqudRsHv84tjkRJFERoicx9h01tC4NKuHPPNDlEx5c1CDxz6txthlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=OJ7xSo4SYfVCCvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=;
	b=VLHw0CH8EBoC74STWNc/unUgSdLiHxVbSpCgwHO+dRn6qb/i6qS/sD4T3IAP00uegvRM
	 o6bQvr80Fo2lZXYwJl9Sg6U1CP4gIVyq/lOW6Kuk29ZrINBQK2OBbDTpJB/JLrXhZ6n9I
	 JtORScUcw53TjbVX0ae/x12/tq1xQrDiT6TWoBf4JUwRxSY58khBJRau8M0+MuvtsY3rr
	 syjW+s/B1sEiTOTwndit55GBpXJ9C2FSJ6z65FKMYHNGISgyh3nkHDoe8HcHjZXoE+G5p
	 k+D8sWJjEbspuntuKDrW6JeJE/DU6UEr5x6RkyEBHRoO+AxU2toBaNsZJ424UQKOhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=KNnbLr1B;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=ef5RfckK;
	arc=none smtp.remote-ip=148.163.150.240
Received: from mx0a-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E3D606A32E
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 04:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E3D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=KNnbLr1B;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=ef5RfckK
Received: from pps.filterd (m0355795.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NYt9X850406
	for <ceph-devel@vger.kernel.org>; Tue, 1 Dec 2026 23:51:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=20180315; bh=OJ7xSo4SYfVC
	CvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=; b=KNnbLr1Bmm6QaYXnCcnQfOQIqiIo
	jjPgmaImA7tg9oBautVirUCqsUug9GXbHSVhehU4aLf2J8G88bMq95t1cIU10J9U
	tFfKlyRxjzCBmfJe40c5Nr+T0rLOq23D2ACb1XtsKIAj7HyB61w7R9hgfZrvBtrV
	kefijbvuZkOuGVgZ+poMvT/imdYOa0JvzF6UMO6DMaJqzqDYvZjtsngecy+so+dI
	sm0BQ18fu4QUQJ+/GRJhgYWY1a/A57IMV+vUe3aMfrvJLdS+qOLDFQfrvnsoBBgQ
	s3Zo/thtn/pjuGvxenYZtp+UCcK1cjCZrObKU28Q/JFyeu31OPNSygT1vA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81qbhtk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Tue, 01 Dec 2026 23:51:07 -0500 (EST)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94970ad532bso1236030685a.0
        for <ceph-devel@vger.kernel.org>; Tue, 01 Dec 2026 20:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187067; x=1796791867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ7xSo4SYfVCCvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=;
        b=ef5RfckKBiMvqMWG2/Zi2k9FJaK4uBmxVbCo/8suD+n3/XR0gB1ht/7a7gPZgnLEhJ
         c32uGNJllfWBm5Xo9oTiO+wuMPe8lva5EUKJDJXticQWODYr4pjJKikTfv06DUfOWgMl
         akB8kv+HXrfRwAt+Z6fRRm1wGc8zY+mTmmY7eMdqyYhFu0+T8c8ndJKqzyayoUmy6ueO
         7Qv7Li23UY67sU6J+WRFxlWVjctZXRTDosiBGrXMYheD9bHn7fFWIbZZBKcPXZv+xZE5
         jDxllrLD8rX9tF5lHcvqYwEs/cWQIVjcSeEE/WXqKZIwAgOR31Rmr8RahgMjXFPPBOtn
         //mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187067; x=1796791867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ7xSo4SYfVCCvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=;
        b=gzI4nt0puXeVye7b3wzDyjgAVk1qQxmpfJN2iqUIag7qkhIFxVwnpbZPbBN0BA9bfN
         FboH5VP0JBe0hG0i5BCZpBF0GnI8X3hAdZnnqArYjwormh7uNNMyMnOjPKsXkB5umHeW
         z8GVZLPq6s3v23JzAsYwlPJIRENzy/Sdnt968d407Xlno9ZDU/Xrknk/LCI7CgINBYek
         y1beilXyto0V9Xj2OgGepqekDBCnCGQ8fqooJFHGmcQFtA6JdWNvFdyFTbxMVHIvTSe1
         PUFdR62UrLE97jTzuh+cD+mJ3Jcw7USr37+MmynQw1WLx8C5FaztZ8XuZnz8L3kWn2My
         J4jg==
X-Gm-Message-State: APuU4Z+t+83F3bvL2kqXBoMwesRqMnHl8my8QTwEHXPXMz2sN/nzk53u
	9VmNW0RPpwZkU0/GzZF3InAsTlOnDf8LViCx0/ZzyWDqXVK4uAj9IU3zUlM/bbmxqNUUm8NLK7m
	1AHpIHb8Muk++yFabaqdc5+/c5Jy7eVrzw6NnxMXzF0c3uaLr3DtNHli3RoPU
X-Gm-Gg: AZFdTZdHTyDVPyuJiA3RBN/tn4xKt3qjTelXNOdgKtOVx9BUFb7LI3qLefyTxa/DvCd
	7A7dV8WGEoxBA0Zi3gmm9lQzmxEngt0LcS2/kmmJUPxIRLaMfqbeIpxCH/bzqeSYliCQf9/Fi0G
	d3JSm+NQQ/s1SD45IqfRwOWOPCtCDfMUvqhGuuJT6oKmnkDa2TOxq1mRWTOljqEaAGGWBFomJUh
	ntkUMi9PUs6Lb9TPeqkj8J7TY4z1ZWNB30VUApRYLMtm93t5+Oc/1576EFcXTeKg5kK96ZxrM5g
	eWc97Hc8bcj8DTA289VG0kWt81XjPfp2lD1oJLyFin118Cf2aFQFE0z6PiH26QVd/rsRCnenPBU
	v9fgzP4DYFL33R7myzmqXqroagxudcjUYPZUZFPyVx9gej2JEN5V6D+XSz+yyEqT9BJLkFSN5f4
	bC/AclgeroiA==
X-Received: by 2002:a05:620a:270d:b0:949:8109:8bcd with SMTP id af79cd13be357-949bab6d24dmr6864776485a.77.1796187066950;
        Tue, 01 Dec 2026 20:51:06 -0800 (PST)
X-Received: by 2002:a05:620a:270d:b0:949:8109:8bcd with SMTP id af79cd13be357-949bab6d24dmr6864774385a.77.1796187066432;
        Tue, 01 Dec 2026 20:51:06 -0800 (PST)
Received: from jerrythepro.nyu.edu (216-165-95-171.natpool.nyu.edu. [216.165.95.171])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1945973685a.13.2026.12.01.20.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:51:06 -0800 (PST)
From: Kaho Jiang <kj2864@nyu.edu>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, co+408fcc361565713f@bugs.sh,
        Kaho Jiang <kj2864@nyu.edu>
Subject: [PATCH v5 2/2] ceph: defer the blocklist and fence off the MDS worker
Date: Tue,  1 Dec 2026 23:50:41 -0500
Message-ID: <20261202045041.130195-2-kj2864@nyu.edu>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202045041.130195-1-kj2864@nyu.edu>
References: <20261202045041.130195-1-kj2864@nyu.edu>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXxatEUtof8bVU
 nMt4YHXhskC+zAVrNcJtn82WJzRUSjdRQj3GwLfKZ6xqgPYcweI+gU0oqVz6GZVzuOpUQ/ONfLM
 /bsATBbvo5VGC8VvWUXhFEeZdWNrLhAbbtzivP6GajLxYlLNNqRA6WXLJ+W7gRMlCSRhy1oxFei
 KjBnc+Ce2JzznWaxUPeOmAFysSagz90PWqROLfhUol/IVvyUhfl/Vzz5e70ze2IMP0cKUEEp0ps
 WzsNyLFmzXdS58qOGfn9DEd2uo7e02LF0cJivG4C2Xn8PwDEEVisYjSff7aK3ajhxq6yJIhEOU0
 ZaWd8YfW/5J+SaFTP1Q5sYe34NUHQme7E8WwEuHQsc+iJ3XMizqHi4oefpCngWiraCdPfBLThmL
 ih3V7cW+r/WCLFUgboQCu7INKIFeodozeMGaJMUYJ5AsgOlLtJGjkqAQBlSrOH1TySUjAbKlNpy
 LvEkM1yCpTKdV5PcJ6A==
X-Authority-Analysis: v=2.4 cv=Zqh4uN7G c=1 sm=1 tr=0 ts=6b0fa3bb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=KedNMhGAb3LEZ+tc39L0GQ==:17
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Se5WoFf3ZZRiLcel0nel:22 a=Lu3rmdZLeA08KL8VqJdF:22
 a=Mk1KcDJtfSK924iSat4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 7rLE9dSeGpXK9ElIrYD_jnOf-WDxXv5k
X-Proofpoint-GUID: 7rLE9dSeGpXK9ElIrYD_jnOf-WDxXv5k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX8MyJkza4nh3H
 mSeSark8NcM7OgSK6poOLCPdcIBBeyaxgTs7/WRlVAvMu4sjCa4f1/q2NWBBbQlGpOoy8l0Gb9x
 YJabVx3WZKvvMeG6R1lH6p1EzxZMzn4=
X-Orig-IP: 209.85.222.200
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0
 malwarescore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020018

On a malformed SPLIT the failure path calls ceph_monc_blocklist_add()
with snap_rwsem held, and then ceph_mdsc_close_sessions() from the MDS
connection worker that must deliver the SESSION_CLOSE reply it waits
for.  With mount_timeout=0 the worker never processes the reply, so the
wait is indefinite.

Defer the blocklist (and its OSD map wait) and the fence to a work item
so the worker is never blocked.  Keep the client fenced by setting
CEPH_MOUNT_FENCE_IO synchronously, then fail pending MDS requests and
drop each session's caps from the work item, as the force-umount path
does, without waiting for a close ack a blocklisted client can never
get.  Also discard the target inode in handle_reply() when it is still
I_NEW, so a later cap lookup cannot block forever on it.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Reported-by: co+408fcc361565713f@bugs.sh
Assisted-by: LLM
Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
---
 fs/ceph/caps.c       |  2 +-
 fs/ceph/mds_client.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 fs/ceph/mds_client.h |  3 +++
 fs/ceph/snap.c       | 33 ++++++++++-----------------------
 4 files changed, 54 insertions(+), 25 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..4e86c277ac00 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4983,7 +4983,7 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	/* Defer closing the sessions after s_mutex lock being released */
 	if (close_sessions)
-		ceph_mdsc_close_sessions(mdsc);
+		ceph_mdsc_schedule_snap_fence(mdsc);
 
 	kfree(extra_info.fscrypt_auth);
 	return;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3d3bd5e06a92..d6a2bb660a49 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -69,6 +69,7 @@ static void __wake_requests(struct ceph_mds_client *mdsc,
 static void ceph_cap_release_work(struct work_struct *work);
 static void ceph_cap_reclaim_work(struct work_struct *work);
 static void ceph_mdsc_reset_workfn(struct work_struct *work);
+static void ceph_mdsc_snap_fence_workfn(struct work_struct *work);
 
 static const struct ceph_connection_operations mds_con_ops;
 
@@ -4373,6 +4374,9 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	if (req->r_target_inode && (req->r_target_inode->i_state & I_NEW))
+		discard_new_inode(req->r_target_inode);
+
 	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
@@ -4398,7 +4402,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 
 	/* Defer closing the sessions after s_mutex lock being released */
 	if (close_sessions)
-		ceph_mdsc_close_sessions(mdsc);
+		ceph_mdsc_schedule_snap_fence(mdsc);
 	return;
 }
 
@@ -6515,6 +6519,8 @@ int ceph_mdsc_init(struct ceph_fs_client *fsc)
 	init_waitqueue_head(&mdsc->reset_state.blocked_wq);
 	atomic_set(&mdsc->reset_state.blocked_requests, 0);
 	INIT_WORK(&mdsc->reset_work, ceph_mdsc_reset_workfn);
+	INIT_WORK(&mdsc->snap_fence_work, ceph_mdsc_snap_fence_workfn);
+	atomic_set(&mdsc->snap_fence_pending, 0);
 
 	ceph_caps_init(mdsc);
 	ceph_adjust_caps_max_min(mdsc, fsc->mount_options);
@@ -6909,6 +6915,38 @@ static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
 
+static void ceph_mdsc_snap_fence_workfn(struct work_struct *work)
+{
+	struct ceph_mds_client *mdsc =
+		container_of(work, struct ceph_mds_client, snap_fence_work);
+	struct ceph_client *cl = mdsc->fsc->client;
+	int ret;
+
+	ret = ceph_monc_blocklist_add(&cl->monc, &cl->msgr.inst.addr);
+	if (ret)
+		pr_err_client(cl, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&cl->msgr.inst.addr), ret);
+	else
+		pr_warn_ratelimited_client(cl,
+					   "%s %s was blocklisted, do remount to continue after corrupted snaptrace is fixed\n",
+					   __func__, ceph_pr_addr(&cl->msgr.inst.addr));
+
+	ceph_mdsc_force_umount(mdsc);
+	ceph_dec_osd_stopping_blocker(mdsc);
+}
+
+void ceph_mdsc_schedule_snap_fence(struct ceph_mds_client *mdsc)
+{
+	if (atomic_cmpxchg(&mdsc->snap_fence_pending, 0, 1))
+		return;
+
+	if (!ceph_inc_osd_stopping_blocker(mdsc))
+		return;
+
+	if (!queue_work(system_dfl_wq, &mdsc->snap_fence_work))
+		ceph_dec_osd_stopping_blocker(mdsc);
+}
+
 /*
  * called after sb is ro or when metadata corrupted.
  */
@@ -7067,6 +7105,7 @@ void ceph_mdsc_destroy(struct ceph_fs_client *fsc)
 	wake_up_all(&mdsc->reset_state.blocked_wq);
 
 	cancel_work_sync(&mdsc->reset_work);
+	cancel_work_sync(&mdsc->snap_fence_work);
 	ceph_mdsc_stop(mdsc);
 
 	ceph_metric_destroy(&mdsc->metric);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..65d0fd878741 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -590,6 +590,8 @@ struct ceph_mds_client {
 	struct ceph_client_metric metric;
 	struct work_struct	reset_work;
 	struct ceph_client_reset_state reset_state;
+	struct work_struct	snap_fence_work;
+	atomic_t		snap_fence_pending;
 	struct ceph_subvolume_metrics_tracker subvol_metrics;
 
 	/* Subvolume metrics send tracking */
@@ -633,6 +635,7 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern void ceph_mdsc_schedule_snap_fence(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 3a1b3beaacf5..6bf6a74f76fa 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -796,11 +796,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -924,22 +922,8 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	 * When receiving a corrupted snap trace we don't know what
 	 * exactly has happened in MDS side. And we shouldn't continue
 	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
 	 */
 	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
 
 	return err;
 }
@@ -1050,7 +1034,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto fail;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1076,12 +1060,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * child.
 		 */
 		split_inos = p;
-		ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
+		ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), fail);
 		p += sizeof(u64) * num_split_inos;
 		split_realms = p;
-		ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
+		ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), fail);
 		p += sizeof(u64) * num_split_realms;
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), fail);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
@@ -1158,8 +1142,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * positioned at the start of realm info, as expected by
 		 * ceph_update_snap_trace().
 		 */
-		ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
-		ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
+		ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), fail);
+		ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), fail);
 	}
 
 	/*
@@ -1185,6 +1169,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+fail:
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
@@ -1195,7 +1182,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 
 	if (close_sessions)
-		ceph_mdsc_close_sessions(mdsc);
+		ceph_mdsc_schedule_snap_fence(mdsc);
 	return;
 }
 
-- 
2.43.0

