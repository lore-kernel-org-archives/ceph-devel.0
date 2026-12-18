Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596753;
	b=dFLWqITMlPDONzhGtmBG+1Mvc/UwdAR6HCNuQzascO5lod53lrMEKJ9jxS/M+ykpkpm7
	 ZQd6uJpfWCK22oDZelb1EnZDCWVRk61jeCN2LS0Dz2ppuAW9ZGLmzsM5SSSLBEfPeZobY
	 41xmFdxWzLFdoVZXQTEWQbfFVisar5DLsbIRlc1Yjdi8wIISlvELAVHNv4NG4tAxcBmyc
	 eqLMlyvGTM7PNBwarP/uslxJcPRp0g36R4sY1lJWq9YbvaNYj880sySHdPnhm1kg4/xFN
	 1Qa3JizXK1g3XOycZk8nFUA8uyDkYZWMfigVoH7wQaOs0R2uxqZqADCtFsTIJ1emEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O2KfskOhYH2sur5dasMwCvLnwWUK7uYXWL9gdabg7Sc=;
	b=Ikc2pw+io7oK1NcopE6m1rk2yVrcBrCDtvrxCg89MTFGOBjgU+SxEQ8xsPFZWt9IDQpI
	 jzqnmRXpjKbwo3vGEY6YmlmJDYS+XinCY1Qzx11jZEPZXa928SMIll9wWj72Eti7zp/ii
	 sepqrkmaT6E175ELJL3WESTtc+pt2k9ZGJ+sYWHFivHOPc1GjZPIeDYUjNPYi6o522Mbh
	 HkQzRslfzrcuzscfGgturY+5L2xVvinq4NItzLN0u3MR3w1xteS9MEK9vVCyNDefxwNeU
	 tGOFzcY77ca4iWi4HN4IM9+nkH7VKPqg5QGs4yxsGDxQVbG0kFO62YyOfku2GLk+hhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZBKOvLur;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E035E606C97F
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E035E606C97F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZBKOvLur
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12403845e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596751; x=1798201551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2KfskOhYH2sur5dasMwCvLnwWUK7uYXWL9gdabg7Sc=;
        b=ZBKOvLur5mbYHGPT57F6wcihddeVGCB2irV6sfLZCNw+U4mjtB/hFQK8v1JJ/EDxWx
         41zjeNbuZcO/kuopsD/LkRG14iiVRZKV1jkzHTgSXiBQWD29hEOuFidxLPm5TGyDPhAE
         PSy7496U/MMp8B/RvneDgfPptCkd+q2AoSmUMuAQBuHo1WG9d1I5T+JVzMstWnimvTGV
         aH57XDw2HuNUc7jFUJ/cyTkxqRqXU+awy2CsjNxGulvI+wAHUsTHciD6Keo9ua6xjF5L
         QojEeoEpvbNf6rWAdWKDfaDpCDP28gNu3BLw96Ok4caYCLFecx0UG6SLjCsRMv3/yeBS
         +OYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596751; x=1798201551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2KfskOhYH2sur5dasMwCvLnwWUK7uYXWL9gdabg7Sc=;
        b=u/uAkMzp8P2sgdHZLvfTIazGczDR4ZnCwrr8r8wPz7/ldGL8WkhJXCvqk6uT6pwos7
         sNGpwp9SAjj1zwrzYRPUC6yTmOfTfyj+Qr2k4vZ/3QV13nFf22OWhW+SPQT/nDd0lU9l
         r1X5fsxBRPo1Uyqfw7aB5OdJe1HGSLNEYFZlKtBJQMGiresILUaWYU23MaYZaogT7EsI
         lfF8c5RZK/AoZQ3ht7OpTA7MSyJ+QLx1ED7sbk0bLznyZ8Iq40dd4XAd6AZPj/1LnC5K
         hTyd8sdInn6oNB92+nFMRmPl3vHSfBt1Tdwud+RzTo71p2zBJ/iWImvKBS6CrMhBhL4y
         FZvQ==
X-Forwarded-Encrypted: i=1; AL+hErH+V8lZ79fm4giy0qqwdf0F+CmA7pZogfZZ71tMzva5oeicCxE2PSvsorvoiri8lFJlI2Mq7ZfkI3Ac@vger.kernel.org
X-Gm-Message-State: AB4q+uFYQYQQwNnSMvgRqMmjvOi5OwzYWqjJwUG2/c2fK0KkUc72E1PV
	jwf9UnPf7juID1CG3smq5KkCN/SWY9zhR81M1SdUqaquf2J88brMcHCjQzdQLPmyUEc=
X-Gm-Gg: AZFdTZfQROXBqj4X3SxIussd5Vc71JJHzBTM9e+udvB9dtFx20u51vr+jjwW6D25PDQ
	z0YpyiYt/QwGUgCcGo2LGks3klAnJrXSWnwn3aSRb5xycXkN3GcPnotmgfZH6ENo7gZSoDSfZ67
	mCXyACcWDnWBAU4+f54pfV1OI7bdppaU8OC/jNEfxt/xInlPYJY+5Xe2XSrGmggDqFph9V5fvHt
	uthqAo2dmkp79VlyGvySvNDIJTA5TtWxvuKPrg5R2bpN4C89/MpPQixukRwgDwUo/t4CkeKWA6n
	jBTDCbv2C84L2R/xfSpKQQb/DmfJqy1nHBje4YtE5d9VM+aIOQNm4GaiJDH/73xciuf1Ns2GkgI
	ppR5+zqR2Lf22NvAOszTsvD4fXFtjDwQC1sOgTPp0roi4UvtyrGzGrV56V5WCfex1e8RnJ3g2Z6
	swp4ZEqr9oBh60uH9BrVIXXMUCsffe8kUKD13VssHii5qPyTcneLC4IKAukVqIswnURrjN2giCN
	QYfy0Zh/8usqDnUN2bQqPqIokimIbE7UgZ+VvVB3yN5CwQKAUwXtJ+rQ++XZtQ6M/sQOByYiNWH
	6LMKfwVuGIJz4euXW51V7zq4QOjcJPIkbrnz4DTCbWk8EF0W85eJCFec5TpLNeT32TbHapAWsCB
	5jF4W05H+erk3gCFUtdsMEsFJJ/2GLJjbR0cj/U5If56rRIv7ZHA=
X-Received: by 2002:a05:600c:a0a:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bd9e1264d4mr99636395e9.29.1797596751408;
        Fri, 18 Dec 2026 04:25:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 25/51] ceph: don't add caps to sessions whose caps were removed
Date: Fri, 18 Dec 2026 13:24:59 +0100
Message-ID: <20261218122526.3429257-26-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

remove_session_caps() removes the caps of a session that is torn down
and expects none to be left.  The callers of ceph_add_cap() that hold
s_mutex are serialized against it and check that the session is still
alive, but ceph_finish_async_create() adds the cap of a new inode
without s_mutex.  If the teardown has iterated past it already, the
cap stays: remove_session_caps() hits its BUG_ON(), or the cap points
to the session after the session is freed.

Mark the session under s_cap_lock when its caps are removed, until it
is opened or reconnected again, as seen under s_mutex and mdsc->mutex
by an OPEN reply or an EXPORT to it, and let ceph_add_cap() add no cap
to a marked session.  An OPEN reply for a marked session that is
closing, e.g. after a forced unmount, is stale.  Treat a marked session
as not alive, so that cap messages, which need their cap, are dropped.
An EXPORT to a marked session then drops the cap like an EXPORT
without a target, instead of adding a placeholder that points to the
session after the session is freed.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       | 12 +++++++++++-
 fs/ceph/mds_client.c | 30 +++++++++++++++++++++++++++---
 fs/ceph/mds_client.h |  3 +++
 3 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 7519fdf7e2a7..84b100f6f614 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -716,6 +716,12 @@ void ceph_add_cap(struct inode *inode,
 
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
+		spin_lock(&session->s_cap_lock);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			return;
+		}
 		cap = *new_cap;
 		*new_cap = NULL;
 
@@ -730,7 +736,6 @@ void ceph_add_cap(struct inode *inode,
 
 		/* add to session cap list */
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		session->s_nr_caps++;
 		atomic64_inc(&mdsc->metric.total_caps);
@@ -4561,6 +4566,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		/* add placeholder for the export target */
 		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
+		/* adds none if tsession was torn down: as for target < 0 */
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
 
@@ -4598,6 +4604,10 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			ceph_put_mds_session(tsession);
 			return;
 		}
+		/* it may be reopened after its caps were removed */
+		mutex_lock(&mdsc->mutex);
+		__ceph_mdsc_readmit_caps(mdsc, tsession);
+		mutex_unlock(&mdsc->mutex);
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
 		return;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 95bb6d408835..659b8232b71d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1113,7 +1113,8 @@ bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	alive = __verify_registered_session(mdsc, s) == 0 &&
 		s->s_state != CEPH_MDS_SESSION_CLOSED &&
-		s->s_state != CEPH_MDS_SESSION_REJECTED;
+		s->s_state != CEPH_MDS_SESSION_REJECTED &&
+		!s->s_caps_removed;
 	mutex_unlock(&mdsc->mutex);
 	return alive;
 }
@@ -2096,7 +2097,12 @@ static void remove_session_caps(struct ceph_mds_session *session)
 	struct super_block *sb = fsc->sb;
 	LIST_HEAD(dispose);
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(fsc->client, "on %p\n", session);
+	spin_lock(&session->s_cap_lock);
+	session->s_caps_removed = true;
+	spin_unlock(&session->s_cap_lock);
 	ceph_iterate_session_caps(session, remove_session_caps_cb, fsc);
 
 	wake_up_all(&fsc->mdsc->cap_flushing_wq);
@@ -4597,10 +4603,28 @@ static bool __session_open_expected(struct ceph_mds_client *mdsc,
 
 	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
 		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
-		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+		/* not after a forced unmount removed its caps */
+		(s->s_state == CEPH_MDS_SESSION_CLOSING &&
+		 !s->s_caps_removed)) &&
 	       !__verify_registered_session(mdsc, s);
 }
 
+/*
+ * Called under s_mutex and mdsc->mutex: let caps be added again to a
+ * session that is registered and opened or reconnected again; false if
+ * it is not.
+ */
+bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+			      struct ceph_mds_session *s)
+{
+	if (!__session_open_expected(mdsc, s))
+		return false;
+	spin_lock(&s->s_cap_lock);
+	s->s_caps_removed = false;
+	spin_unlock(&s->s_cap_lock);
+	return true;
+}
+
 /*
  * handle a mds session control message
  */
@@ -4808,7 +4832,7 @@ static void handle_session(struct ceph_mds_session *session,
 					 session->s_mds);
 		} else {
 			mutex_lock(&mdsc->mutex);
-			if (!__session_open_expected(mdsc, session)) {
+			if (!__ceph_mdsc_readmit_caps(mdsc, session)) {
 				mutex_unlock(&mdsc->mutex);
 				doutc(cl, "mds%d stale open ignored\n",
 				      session->s_mds);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index a1bf966b1aff..a1aea1dfe841 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -281,6 +281,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
 	int		  s_cap_reconnect;
@@ -636,6 +637,8 @@ extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
 extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 				    struct ceph_mds_session *s);
+extern bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+				     struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

