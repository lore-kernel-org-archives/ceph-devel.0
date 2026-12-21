Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839569;
	b=liZK7/NDiXjOXOFWQ937YCj4sC1HrgU8JnaOaMpZO7DnyvzBHUdhrbuxlVwXbex6xtua
	 8OTdcV77Lpp60mIuqrnC2mkEWndfuF4wjaOEGHys/RjRqF0uW53R1+1OKm/kyUZEgHr4G
	 RFAJTVvwY+vI+3ex3ktyRGd54sUII5gvxpXZUlALc+UoSK4QqP5sYGxVjH2afuy8FrI12
	 q2JRgqvUVoLVSvp1LwfrPSYVcN/KBtbab01yLcGyHyBOR3jR72WPIP10mBv7dhWfRi8gY
	 JHdNMHUtSHLR+ymprsbgzHcOdj5vH5Gs/vMiYdLqN466HnGzFhLlU9/b6R+0SM4yjgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
	b=qwsA+lFq0I1njlZjL4BtcZiSGz3hdktjYXfBDlqIDcTAGdNNMz1GjGyjKZQMjeoUri1O
	 I8+bEMTP/RAfS0+TlaFZDW7YKT3M171n8KyjBx+KKtDwbhlqV/uWnuA54vGxzlNnM0Ml1
	 YtGaqzieBzpEDr9LtQlVBDKbbHnLt2GPeRnqzN86YqjXd+2m2tsZ1PCWEaXbLofie3Ml+
	 aJQdj34sIyS6YxtPFtZPvuNk1X2Y+Fn5C49ZKGXJcKjIU99b/v4TReLMKmYkZgCVns2wu
	 NA0/2YR7ked8bmdsvEWAf5SnUPrADpLFU4VjlY0p5i7IeNczYv9OJvg7SD3kZ4rvFqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=fUjHhcv+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE88260A3828
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE88260A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=fUjHhcv+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef23c94113so880913f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839567; x=1798444367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
        b=fUjHhcv+WGajys1qdbQvJnXE1m3XBPN1wwiIGnRMNNyOm4RVkGAoNc3L31wvpo7oOU
         S3T2Q5HMYbjl8qLRwKJy04T59sB1kFixFnQ+S24DbS9/1dd9+3SB3VCX9vgL8jNG+Qxb
         c5sVGpYuSiqyuwKvANFH3JYbBh/o5wZjqE+fkoXSxfmTzfBZ539meh8vCPHIEdg/V3OV
         uPEsqvqPgv53f3XN4SI3fn/TEJEFSf/+3EgT/1PyfQHKToPLyYPMKxeNIafj7Zh/B2zO
         2QLzyHfoyY0S4xK+xe9yqzOYgdBg8JBVNP4pn37t8FS0wFCuxAUHWUULHMCNP/T7c/G2
         Hj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839567; x=1798444367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
        b=LJN43NRK0THg+cPjIbhoMZZf4BTbeYGPIgumcrjKuey/I+/mza1RfPwsgdIX/md2pj
         wKaAb+KPQywAfMv5vZ+nX3CCcPDzkcR8A0G0VXaKnYWhchvWsRnXxwibTHnVBnq99zWi
         784XJBXfkUjlDRhPsJEY0kxhFGNugpef4N2fqoNlfpTNGTzHopFMIZwKmw7QoMSTSO6I
         UHoKsp7reeeU+sqgNGuERaqmbD3l9AOwBpaKSxNY4Dk1rVkAIuujRjcqDFKQaN0EDFGs
         LrwbeageJyxXDRYp3Gx39BGKuW7Ku6QNiPJEOpox5VoPsLrVJ0YyI9fbT9k9EOrcq/5u
         joug==
X-Forwarded-Encrypted: i=1; AL+hErHoC/59eNAtYv0uzBgNAAFBSBGPHvgCp1VjcwWehh2ff4XkackTe/dZ7YbKF0/dW39U3pxVqO27WZTa@vger.kernel.org
X-Gm-Message-State: AB4q+uGfCR5RsrVtl+NGgJuTWRor2pXCdFMXVdEGBhGQiQqKtsvriLMw
	opL/hi/JuvdWWS+gsyiWuAHGDvS2Gzk7u9R9qaSp74c1bH3DL2z04g4E2oWcZyxNUEs=
X-Gm-Gg: AZFdTZdhv/lqw1IZaR1YBEKfKQtexuUzpFEUWO+7jdjOUSTbI0Kz6bk9Cffuj4xLKTX
	8/hHB56QDVC0R8s9iJ6/xn/nnLxR9JQv9+3Z1WuplnGMabxRlSvx4kJT6s9nkh1CxbzADcQryzH
	WpVANIuaa+kjL02K+h9v9CmJ3K+Jm66Rj0uuFJ8Hu4EGf2aXetnViuCFHEssNvhTarN1rW9L0SX
	oF6Sxsmv1eBW719xxESrJU2oRbk0Wqmsk4O+FiPPQjOQVrxU9jkV7SNYee2G1syeWl/98v+r9NI
	07UExvMrKPtmKbEqsYd5We1IF7m9QInT/mvhNyK81uIAZwn63Jfeph63NoFlo6kvy0QRRvZ8lI3
	9WCgghe7VPezVmzDDwiiG4cHTPK0k9aBCshrtUlpVa0dP+r2vdWCop2wOi/8Ji+g6U0I2AS6/Kn
	QWflt1rTi3VYNRMmF/we8CMPCQYWIEgmzfuLHYD90I3DjcGGfBD6tuE8XQwByIQiWdrfeErmjE2
	iaFT4WfGqepg5PQtsJ7DkA9CyJngLMwxn46a4YT73KQhi+u/nuYibHMvmxQemFbjoWDBURYVsVC
	XVQcJgH6koIUuDs3o4MSyqkh2fMfHbKTZB+0ZD3FYKP2VH0GTkWdqNk9HdFJ+8bmb35oTZXwouB
	u/4uA60iL023cHxJ9UYQpCryVv6SXRX1+Mp45dtiVsbVBMkzOAJw=
X-Received: by 2002:a05:6000:29d6:b0:4ef:e29:396a with SMTP id ffacd0b85a97d-4ef0e293c49mr6172480f8f.0.1797839567204;
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 30/64] ceph: don't add caps to sessions whose caps were removed
Date: Mon, 21 Dec 2026 08:51:35 +0100
Message-ID: <20261221075220.308494-31-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

remove_session_caps() expects no caps to be left when it is done.  The
callers of ceph_add_cap() that hold s_mutex check that the session is
still alive, but ceph_finish_async_create() adds a cap without it.  A
cap added after the teardown passed it trips the BUG_ON() or outlives
the session.

Mark the session when its caps are removed and let ceph_add_cap() add
no cap to it until an OPEN reply, or an EXPORT to it while it is being
reopened, admits caps again.  An OPEN reply for a marked closing
session (forced unmount) is stale, and cap messages of a marked
session are dropped.  If an EXPORT can't add its placeholder, retry
with the replacement of an unregistered target session; otherwise,
handle it like an EXPORT without a target.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- retry an EXPORT whose target session was replaced, and handle one to
  a rejected session like an EXPORT without a target
---
 fs/ceph/caps.c       | 36 +++++++++++++++++++++++++++++++++++-
 fs/ceph/mds_client.c | 42 +++++++++++++++++++++++++++++++++++++++---
 fs/ceph/mds_client.h |  5 +++++
 3 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 6b4c3b516395..45a7310ad825 100644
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
@@ -4499,6 +4504,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	u32 t_issue_seq, t_mseq;
 	int target, issued;
 	int mds = session->s_mds;
+	bool replaced;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4565,6 +4571,9 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		tcap = new_cap;
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
+		/* added none because tsession was torn down? */
+		if (new_cap)
+			goto refused;
 
 		if (!list_empty(&ci->i_cap_flush_list) &&
 		    ci->i_auth_cap == tcap) {
@@ -4582,6 +4591,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	up_read(&mdsc->snap_rwsem);
 	mutex_unlock(&session->s_mutex);
 
+open_target:
 	/* open target session */
 	tsession = ceph_mdsc_open_export_target_session(mdsc, target);
 	if (!IS_ERR(tsession)) {
@@ -4600,6 +4610,10 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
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
@@ -4611,6 +4625,26 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	goto retry;
 
+refused:
+	spin_unlock(&ci->i_ceph_lock);
+	up_read(&mdsc->snap_rwsem);
+	mutex_unlock(&session->s_mutex);
+	mutex_unlock(&tsession->s_mutex);
+	replaced = !ceph_mdsc_session_registered(mdsc, tsession);
+	ceph_put_mds_session(tsession);
+	tsession = NULL;
+	ceph_put_cap(mdsc, new_cap);
+	new_cap = NULL;
+	if (ceph_sessions_torn_down(mdsc->fsc))
+		return;
+	/* unregistered: try its replacement */
+	if (replaced)
+		goto open_target;
+	/* e.g. rejected: as for target < 0 */
+	target = -1;
+	mutex_lock(&session->s_mutex);
+	goto retry;
+
 out_unlock:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b7a5697bfbcf..c1faeb532d14 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1124,7 +1124,8 @@ bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	alive = __verify_registered_session(mdsc, s) == 0 &&
 		s->s_state != CEPH_MDS_SESSION_CLOSED &&
-		s->s_state != CEPH_MDS_SESSION_REJECTED;
+		s->s_state != CEPH_MDS_SESSION_REJECTED &&
+		!s->s_caps_removed;
 	mutex_unlock(&mdsc->mutex);
 	return alive;
 }
@@ -2107,7 +2108,12 @@ static void remove_session_caps(struct ceph_mds_session *session)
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
@@ -4608,10 +4614,40 @@ static bool __session_open_expected(struct ceph_mds_client *mdsc,
 
 	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
 		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
-		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+		/* not after a forced unmount removed its caps */
+		(s->s_state == CEPH_MDS_SESSION_CLOSING &&
+		 !s->s_caps_removed)) &&
 	       !__verify_registered_session(mdsc, s);
 }
 
+/* whether @s is still the registered session of its rank */
+bool ceph_mdsc_session_registered(struct ceph_mds_client *mdsc,
+				  struct ceph_mds_session *s)
+{
+	bool registered;
+
+	mutex_lock(&mdsc->mutex);
+	registered = !__verify_registered_session(mdsc, s);
+	mutex_unlock(&mdsc->mutex);
+	return registered;
+}
+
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
@@ -4819,7 +4855,7 @@ static void handle_session(struct ceph_mds_session *session,
 					 session->s_mds);
 		} else {
 			mutex_lock(&mdsc->mutex);
-			if (!__session_open_expected(mdsc, session)) {
+			if (!__ceph_mdsc_readmit_caps(mdsc, session)) {
 				mutex_unlock(&mdsc->mutex);
 				doutc(cl, "mds%d stale open ignored\n",
 				      session->s_mds);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index c87aae55cef9..161210453432 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -284,6 +284,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
 	int		  s_cap_reconnect;
@@ -639,6 +640,10 @@ extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
 extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 				    struct ceph_mds_session *s);
+extern bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+				     struct ceph_mds_session *s);
+extern bool ceph_mdsc_session_registered(struct ceph_mds_client *mdsc,
+					 struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

