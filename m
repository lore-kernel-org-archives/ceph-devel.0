Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839573;
	b=lHdm6bxI9BXAUZ5JISxk6jieozaAekmGUNxAz34ppEnRF/WjOGqMeKPnuOnP+88XoS4E
	 D9J1bzP6d/90gqwdq5m3gz39mklvCgscU6ekHwM7X7IMMloCsWQU1lryMrgomdFrEo3f0
	 PNWs9pMiMXvN/yjRMq3SsfIHEBuM+N7G3hmInjJs9eUhPBGEZcbqT8LudGXnVzDcZdhgx
	 OSCw0JFsYTQjiJlQqYBued3y0Dh+xA/TB/iSRfxpVWVGjv944sKNvQt2vgHuJR6PSZSu6
	 cqLhTGY10dGv/vvZ4HlvnG5fIKsLshE9+FVjR03ZtM7scnJN1VmNXP3z2x2O4o4055A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
	b=kMNveC3UTQbB+RgILM0euTCU0n7q8wCe8M54O/um8Ak0PGUnRPSNng6YHRByLYFX8cnw
	 R/j9g7FYtm0qrsEDJr+Wn2fEqbop239YgMV0ZLSu8+ExRVKvyQQ3TF9ro1zE650i6EhA/
	 UnBvhzLUKrEqZ7zjo1tkg8LG+rIHWVwmk/WPa/tDxsO+cDIucBPhZAHaav/c9mBwqBzT0
	 ZYxEcJe0sfaELWNKpghWyPXRzG5HuE9NerihYEjd1EqjXWoTm3ntF9XohPAxq4kOZPCX3
	 SFJroN5jKzRq7tup8fMmrZC6h2X2y9MSWP+MChryXeX/2LaSpbQA7D52VcHjuTRBuaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OxMJaRyo;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6899960704DD
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6899960704DD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OxMJaRyo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1228920f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839572; x=1798444372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
        b=OxMJaRyojrpM547CE4C8EAdBVrCBtjva57DH3k/ggFDxhVM5vpgPtSGDULYUIawyAI
         rA7eBMhkI+RxQgS9W9Lv92olGnQEISoFxy9AZZU5eeVX2jAKl5vr/xacxx/lAwUT86oR
         /Q76TvAvXdn880BthW2POKJlqT1GntWVzb83GabQY13Xw1PG7XOQ1NZEFJFN0jDxg84N
         TdH56XSZxvvSkAGmvEtMiLxHbTboK9VZwI+deJIDpskG0v0047Jr9Mui+vte/MnvNPkx
         M5C//BQxmSDUwSRCj+qRKGzENsWUlEQbkd9Xqqyr+d7h+aBVjYYT091QVTozsFjOsz3a
         DjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839572; x=1798444372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
        b=VLml8s9WJQD5tltIjnk4U2UHanw7R+g6u/ckQuQy2ONpDdj1GstE1CBTtl9QWVjhpE
         AGH3oQCb33JwUY5ywlw+0y72VDLEO1TIARn6MPmVMvBp15OimoDjoYE4e/BYvyVvNFh9
         UQ2hZfg8kfSOz1OhLXIo4SOEvBGYY1LKKP02vNN9HdDGtHgJli7JnwXOChWq4KW+Xd8O
         cozyOr/5Epq7dO/eaj68AZ/+is0a5foZcHdmYc6nCXub9L1/b/ydjifJFBRZ66FWbNr9
         kmisvsKhkpEP2M9TrPf/XFhG8TV9DZgQrKFehZKzG1bLIUD89LiS5j9/6qccBbtiTGe2
         m4wg==
X-Forwarded-Encrypted: i=1; AL+hErHttnqKpUzJoCvCMbK/2Pg6GNPbeERggdQnSQATv3pNQmIUX58cJuTUi1mmiPskclOaCauy6iq4pT2r@vger.kernel.org
X-Gm-Message-State: AB4q+uE8kmCP2NBq+2WgQ0P6HqNnHvJZ9mqB/UTSqx3vzIt3FFzK3cjK
	vxD13j/WNo0JA8TDmvAMJodY7F1O31Z9+fM6Y6/c+D/5/vm78dJ9BmnnwdcxtzA+h2U=
X-Gm-Gg: AZFdTZf/TeATK69ECULNCp341sWohZkAAh3Bvmi7jYUd2qoTz4oOy4lpVg2z3uAWCjn
	61T4I6c8e35myHKdBTcYdcLBi0jcrPmlR4tMwlYoX3CaU4pKv5MKAgWzy2aTfDKT6uYhtzd50+J
	xOBiQzwFVwAYnaVO8BeWPt+h+6Q7zkjMAU+Xnb6bJ2K/tkrXeE6yiFNXWE/QYJ8yTdHghpcVPc6
	PFLaS+oXFaI2s5hWkadrPPHw8vUjExz6dx0RqDdC+ktCXIOb/DhxSLeAqjsa5hj9ydKNrxCmuGg
	yZlSIL6Q/Ro+jMMZWnn/jN5NUfNyInIy6AppFQIHinsGk5+B3ck4z6JQm5qmGwzEe11CYUSpSve
	K6OhLr2xERrN/hdonpK6eZC7eIYfA2KfTxrtsMwKPqht9L4fjfvZwyMTtmbGcYw++LGqXKGaRUE
	3IVEI5GG9WJulfCCGqw0LGHZ7CHMmqDAOiNajoHlfhNQUxVdw2gaUqmil6iUCluPrkp8EFkzvdl
	7/r9MbEDOU2fsED/lZ3EVuqq73WxQ4uUwGj6U5S/XJrVPHt9qpX0R2PZAmLu2nzFO0bunsMYxyQ
	ux9wfqnaw980bg9r64XqZ7+WKhboHDfKV0P7eM665g5Sauzf7X8iZ9w3VLiuHhBrkDcxfRcOH4g
	Cx1XoAcB4hGTzmINNF5Hdura6FXJ2LNcpwe13FX2Z3zOj+vbcRmo=
X-Received: by 2002:a05:6000:2dc3:b0:4ef:b417:8a9e with SMTP id ffacd0b85a97d-4efb4179d72mr4903282f8f.22.1797839571927;
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 37/64] ceph: move the auth cap of a forwarded async create in a helper
Date: Mon, 21 Dec 2026 08:51:42 +0100
Message-ID: <20261221075220.308494-38-max.kellermann@ionos.com>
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

Preparation for the next patch, which must cope with a missing auth
cap here; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 8aeab0d2550b..208ddb043a18 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3769,6 +3769,46 @@ static int __send_request(struct ceph_mds_session *session,
 	return err;
 }
 
+/*
+ * Move the auth cap of an async created inode to the session its
+ * create request was forwarded to.
+ */
+static void move_async_create_auth_cap(struct inode *inode,
+				       struct ceph_mds_session *session)
+{
+	struct ceph_client *cl = session->s_mdsc->fsc->client;
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	int mds = session->s_mds;
+	struct ceph_cap *cap;
+
+	lockdep_assert_held(&session->s_mdsc->mutex);
+
+	spin_lock(&ci->i_ceph_lock);
+	cap = ci->i_auth_cap;
+	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	    mds != cap->mds) {
+		doutc(cl, "session changed for auth cap %d -> %d\n",
+		      cap->session->s_mds, session->s_mds);
+
+		/* Remove the auth cap from old session */
+		spin_lock(&cap->session->s_cap_lock);
+		cap->session->s_nr_caps--;
+		list_del_init(&cap->session_caps);
+		spin_unlock(&cap->session->s_cap_lock);
+
+		/* Add the auth cap to the new session */
+		cap->mds = mds;
+		cap->session = session;
+		spin_lock(&session->s_cap_lock);
+		session->s_nr_caps++;
+		list_add_tail(&cap->session_caps, &session->s_caps);
+		spin_unlock(&session->s_cap_lock);
+
+		change_auth_cap_ses(ci, session);
+	}
+	spin_unlock(&ci->i_ceph_lock);
+}
+
 /*
  * send request, or put it on the appropriate wait list.
  */
@@ -3921,8 +3961,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3942,32 +3980,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			}
 		}
 
-		ci = ceph_inode(d_inode(req->r_dentry));
-
-		spin_lock(&ci->i_ceph_lock);
-		cap = ci->i_auth_cap;
-		if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
-		    mds != cap->mds) {
-			doutc(cl, "session changed for auth cap %d -> %d\n",
-			      cap->session->s_mds, session->s_mds);
-
-			/* Remove the auth cap from old session */
-			spin_lock(&cap->session->s_cap_lock);
-			cap->session->s_nr_caps--;
-			list_del_init(&cap->session_caps);
-			spin_unlock(&cap->session->s_cap_lock);
-
-			/* Add the auth cap to the new session */
-			cap->mds = mds;
-			cap->session = session;
-			spin_lock(&session->s_cap_lock);
-			session->s_nr_caps++;
-			list_add_tail(&cap->session_caps, &session->s_caps);
-			spin_unlock(&session->s_cap_lock);
-
-			change_auth_cap_ses(ci, session);
-		}
-		spin_unlock(&ci->i_ceph_lock);
+		move_async_create_auth_cap(d_inode(req->r_dentry), session);
 	}
 
 	err = __send_request(session, req, false);
-- 
2.53.0

