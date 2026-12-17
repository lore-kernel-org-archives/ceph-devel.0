Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526822;
	b=JXkTBlYmTq1gP/dXUpWlS4tS9SO8H51O2RZ8YaWyp88op2JjJg2l/JTyqZPlXkDYrYe5
	 Jv2PzFux0VFLAoEdkhHligS7/F9zqxSekKa56qT3Yq9Ytx4P7pm5ksG67uDWAuiWGB0k3
	 Qb5JWg5EOsMKcfotXeYsfTZavhkWUNNL628+ndE8aQ2PuvCG51XAJYBXWtTopRevhbFhp
	 4+TRrqrA/llGvRuGNy7itLyaUcPGzXYuCKwmOiqYWwCgT0P6bnViuK8xrdrsyRCi5RKkh
	 w7G9WNcB2Xu4jWE6Yfc7y/Z361rJAEZq4vlRNZcjmRGWE6lugpJHEFJfEoURNjQyjmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qePsTsn10XuUU+i5Du5EZ6IafIHQYK034Wuz3ObJAyk=;
	b=0mdxhkZK2XIPvs82Rz/DdiFaQu2Wnqjk4TIiqBf8F070d4kZmrfCtX68G81OPrR0RA89
	 VF2lVi/Jlzq9PT/YxJDuiz7/jVbFz5hESirPaqCJxUC3k6ZaMpjSaxoKW4bz0sQo8sAIm
	 NrKzwwefvsptx2baNJtSOUUbEKqEs1cixQMBFGkLsZ2FjHlnyU49q+hD5lsX4AJ31VdUG
	 7UJ7xw0lyuqJMtRMa+4uXjVsbszlYZjtXET2qjzwZLUjUOedb0AmXTyte8666PqPO5Ivo
	 Urdytc6OhRlBnlZxoX6UiohMT7lVWteP2LNWZSbkh4J1TBbq261+J95n2U8bxNtDFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b84584WT;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E61606AFFE
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E61606AFFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b84584WT
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so769210f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526820; x=1798131620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qePsTsn10XuUU+i5Du5EZ6IafIHQYK034Wuz3ObJAyk=;
        b=b84584WTewc/kjqfsN0pcSue9/v1usd4dkMlZe/tQj4eURKpNXXBn/+x7DVt9vlAAU
         rckM7Jboe1/PPpioHNCqtgBx1FYl/Vf+0CYqUN6AE76RA8ZeqsW8qfSlxeroefdBKrZh
         P1LKF4gcJFuvyalUMrZ2znQIr6clHjDzpls96/KItLFfJ/pWX9ENfm1HfbPux/a28ACU
         UapXVYn2yZZkFpMfy7no7e+K464yXZaKAYPA3OzTk0mjDNl1QEp6Hhf2bMbWU5VlkPdO
         NglXbcj6KSZyWWFchAeKG1dzS8fWIngRmr/+GI3WpaLAiWr99Fm3lavZXS6VQZHIgEfj
         +ZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526820; x=1798131620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qePsTsn10XuUU+i5Du5EZ6IafIHQYK034Wuz3ObJAyk=;
        b=Cc62iOaW1VO5fAprYmuCpvAuSCywhqk9Dm6yLZFMLaCHpSURq0Yv6iMnFaYurCMms1
         XScdc3lmVvxjCUIA0Ur0kL/XV0uXRCnERI5uYN+MZgfTvepuoqBVAizffCDPlr2/b+YZ
         Wx5Kh8tfloytharL1gwsI26rR1HWYGAIUuKo6Mw3YQ61AZK2j3QXbvC+q7qvTsO64bkG
         UH2pYXY+EA7+mn8NJDXxip6Ppz7qjMxcpum1IXzjdOTJaEIyR3VGG7/l/0N9tyLtz7yA
         FK+Y0eG05m36dR3VjuBPkaaX0WZkrzwQyJjBaLUQc0z6KVtaUaY7aQ7FTD0WvvcB4uEH
         FE2g==
X-Forwarded-Encrypted: i=1; AL+hErFhitr7F35Vfl44RHgdMQ8qqw7V7iTYILB/V3rdNDvipZyRiv/cCKO4y1+HkNeVg7hD1owU+xgMUpUH@vger.kernel.org
X-Gm-Message-State: AB4q+uEnMSywaJcqOijOXPmWV72ymKR55w0YKZ3/ga6A8smtEJuVkWNG
	C9TiJD8SRbFLJ4caGcwrsVOhKSWqTtSkekNAEv8xssUl+N3h3LK4N910D9zcU/YRqko=
X-Gm-Gg: AZFdTZeXHj+j0P19tnaC628FKjc8ICyH58T1RRyX7srjE0HyVpCDKX84z/L91xfCXCz
	Mc3Bu/7riXT27hD+MLYjn51kn9/rAsvM9Le4v7GEIFpXKy1Et8KWbdeLopHVbeg9XptrlDVcW1s
	ZrPHXH/LCf/+yqwUDTsbfi1DF/lg9nxUjKYHPKlNSRuWEdjwYhSVd2gv05NONvAR4CP2Czp8AHA
	xoTAhF0EI23RzCoM44/h09n7CDh4RZDAkcI5ZuN6AJva/EFZLeDM1NAGKiwOgxL6/29GX8Iq/8Q
	Q0hy1DmThf1QpgByJchCMQF0GfS9q/JL76nyIhKJdPe1jvO0q6QpHyJB6FyBvE9mJRErxVq48Bt
	rGrdUi13xrzVWKX/JatNjhgByYYU06gbOd6MIcLompa7ZrTNw/qgradgcYqLw5PS9YsOEFOBCvM
	gfuzXF05FTiLYI19RN5pOQU1sXADZxLaxZN3FtcvoIC/hPB032klvPYPjx5iAUY77FTiR2saN9A
	AjuBVU6uUlWHCo553hct7QgQ/Dl/vCAJU/8lCSct+qFtuqQ+RhCivYq3W7I0cWlMtNAMfLBFdM1
	gVkh9fs4mt8/ZW4Vldu+gtLXAis9lNV1TTWXZs3CNbaUdBGLXz8BHrjb/GYr/A4slB1+T06DAGR
	Qj9YSklJ1B2uRdWb0OmOgUpPiJqcbkc+ZZnZw9wiF/wG/48dlC6s=
X-Received: by 2002:a05:6000:4207:b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4ec1e51bcecmr4700059f8f.23.1797526820252;
        Thu, 17 Dec 2026 09:00:20 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:20 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 19/43] ceph: don't add caps to sessions whose caps were removed
Date: Thu, 17 Dec 2026 17:59:31 +0100
Message-ID: <20261217165956.2732454-20-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index 50d22b4f22ae..ddbd5f87ac59 100644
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
@@ -4572,6 +4577,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		/* add placeholder for the export target */
 		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
+		/* adds none if tsession was torn down: as for target < 0 */
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
 
@@ -4609,6 +4615,10 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			ceph_put_mds_session(tsession);
 			return;
 		}
+		/* it may be reopened after its caps were removed */
+		mutex_lock(&mdsc->mutex);
+		__ceph_mdsc_readmit_caps(mdsc, tsession);
+		mutex_unlock(&mdsc->mutex);
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_caps_torn_down(mdsc)) {
 		return;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 71778ed6387e..e260baab60b9 100644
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
@@ -2089,7 +2090,12 @@ static void remove_session_caps(struct ceph_mds_session *session)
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
@@ -4589,10 +4595,28 @@ static bool __session_open_expected(struct ceph_mds_client *mdsc,
 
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
@@ -4800,7 +4824,7 @@ static void handle_session(struct ceph_mds_session *session,
 					 session->s_mds);
 		} else {
 			mutex_lock(&mdsc->mutex);
-			if (!__session_open_expected(mdsc, session)) {
+			if (!__ceph_mdsc_readmit_caps(mdsc, session)) {
 				mutex_unlock(&mdsc->mutex);
 				doutc(cl, "mds%d stale open ignored\n",
 				      session->s_mds);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ca2814c29638..06ca11b57a3c 100644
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
@@ -635,6 +636,8 @@ extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
 extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 				    struct ceph_mds_session *s);
+extern bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+				     struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

