Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596739;
	b=fb6/q3g9oPm+RDCE1ij0H2DGCdvrSU3TQWqaocUG+03OqKN0ucF6oZcsESiVobY36JOy
	 2llTMktTxOnEGPeamFu6tuIicCpho8opr7H1uwoTwZukslMfoQVWL7I6AkFHcp1wa1vlO
	 T7sBBKPH2CryYIeB/uLOkGnI+H1BQonupUDTEk06NA2KC+nxbokPYPTjLdnY3PlgkXRZk
	 QX/fGr//xFnrIAjLevs2RUoUTA2WqEGnnwArRpfa/yDy70oe0POsR6SNnFPh32qe/9aWh
	 ZVYHnHxKiYmrSSHOWJ7tx/WzmWI6lNy44/HuCiUnTTBLRZgsLvoOEPYhU/yVV7lNIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t8ntioKXMiVY+FXs158iPB73phzdzz4kIzQ/xJWsoNM=;
	b=yDE9KU6cSs/5bYtO5NzeU/ZwskAg9Qh9uJPYQ/F9UtksGxHnglZGM6rIdx3yujpMdPQE
	 Xzd4uYhDNOWNIJ62SeIfcVANKi3bRRbb9WYbi3A7GIHAtTXGZrqF67CrbjjRionmkDYbg
	 aXM4HOREQ/SUFumKZO31VGwq1NdYGubhHJHnthPfYAX3cTuzATr7VEujZZe15cAV6VeHk
	 8thddIxcpA0ZcsD/UhqNE9Dt6ofRcqHkRvZz3oe+qzLwMYVdkjVcAcMiHKtVaqjWcy/hY
	 kPsIoGy7J2MIkfk/mRCpD1MkPjdh4w4vG9tIqZDm9pgjLJsCp/JllpOtbpBGkKPyxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Aq5nrfm9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B2560A2616
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B2560A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Aq5nrfm9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so18619515e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596738; x=1798201538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8ntioKXMiVY+FXs158iPB73phzdzz4kIzQ/xJWsoNM=;
        b=Aq5nrfm9Ly1OlGqepRT95afgCFE+80V0DStwi908MVnHxnYfqa3X6v0Wc3KMHJzMMv
         h2kI8s/EkK7zfOLMmZYsPQGB1Bt1/w/WNiIvatFsSsMVOLV8zwzL8DbAg4Pl/Wll7sz+
         Hy3ulonzEeL28PdWJEMvKHEKf5dmquxKfeC1ubfTsD6tTqT8Lj0pEdYyMmBmemZuEOy5
         hoABG3NtZ1jA1JbpsLes7AFYDernjFIDQvE1ZasO2PqvACG+Cv/26C5bg4xPb3qJchL0
         w1mn6qJaQOAkATmzLYUDCftRCJN0Kh/UEcqjgCfynNjE2mGbgySh1dfBRU5nWgo9yodp
         2TGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596738; x=1798201538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8ntioKXMiVY+FXs158iPB73phzdzz4kIzQ/xJWsoNM=;
        b=Yi6NNOUZeBvxf556k7h9Q75apYkkoXjdPq3E9ueS21mqVAGiYdRtaLFih0jfe6Wo3H
         goh6lBAe9nmAD2tb3DOBorxvfndpZg0TvYNt4YxuQdXuvJt1vp4JKrXkfQMyOfE0c9Nb
         Lkg0b/Kb5LbKF4Ka4cRcDH4mU1x2zE16tV5YdL8hbTPdznhNw8iVrMqAY/sWz7Cs3Xx3
         RCkopxI0V6fn5GJxugoKjsprr7bE+e5XP4XMhVz+xPrNU4Zq/7da5rWLywEMJHK/5pbM
         NqN5A2C9mVonKVK2PfZG2Cu7YV+8snWS6pVUf6nXPR9DS9bxiCIPiL6vr7EQcKHs66+g
         6gOA==
X-Forwarded-Encrypted: i=1; AL+hErF7NgrPld/Is0Vo4h48UOSu0lV0aquAKsls0bO8BJKM7AFsug00nys65+YfyPI1CCYe9det/+6xuhVv@vger.kernel.org
X-Gm-Message-State: AB4q+uHs8Kupwp3rBWJnLoqMagCU/0o6Mh4XtRM580mwlCHXl+te4H3p
	JY8YF5SFdlLHZubnEUUeq9bcqi2ptsgZ0K6e5UFwNyEoPzEXWq64vQwr0vYgoHAkSF0=
X-Gm-Gg: AZFdTZccuDG3wJTnHdI8mIwE9dzKGEiCPq764+wnzuuVBFqZp5tQX1kVQ4Kvmli94iu
	LOMUFFu9NOs6S8gaVsmBf3Ct/VMjF0fddPhZ8dQNy+hC6FNPPBAYHyztEE0LUy5aTrWXEDrCNCw
	KGnZJvEGK3LIEdoKT5PUSU1vrbP+M2JCThVFybviYEeslBIuvNpSKvWUMm5NPp+6I+LX4shPJNz
	TYU5+biatoacfv9pSHh0SD6OJIhzOhclXZrejyiDMQqyWqBaK9NJTA4fB3CNoFx7OhoXqRNxsnw
	BNRkfnOEB7DjOaqi1pjWLRUujxAddufdReWfVLeG3DMpfjSyvSUh0rjiqFnnd7Vp6jIQiI8ydWK
	mhoINF9wnenHiVfqxSsgBIESRYjD1ajrjXlMHu3flohzy4NYpRHamVQXsC0HTnM4ZN7530ocdPU
	AS93McCsxqxS5Q1Q3iJI9W1GDJGt9rIf+jW/nAK9nczq+vH9sONnSeX5SctXOmWhzYYyIT/anYx
	zUGGkTBVx36G+y3XMTkL6VuP8v9PC9zAxZj5ulM7t/Y/StXZjqNvSzXENPouGxxvActjO/BRDQm
	D1nBKwuBPQpUP0Kepo+vO9LKKl37HJxvuxuK5fakxB3RQ5EGHxL2jdsAO8yyUgbHe2Cn7uyWS7l
	fVfukQP0Zj7Nh0t/YyNNUzOgMG/+Xvxxfow1UtwgCZUNW/lS+1+A=
X-Received: by 2002:a05:600c:5246:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bd9dee9db5mr93852325e9.0.1797596737743;
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 06/51] ceph: drop the pins of a request only if it took them
Date: Fri, 18 Dec 2026 13:24:40 +0100
Message-ID: <20261218122526.3429257-7-max.kellermann@ionos.com>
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

ceph_mdsc_submit_request() takes CEPH_CAP_PIN references to r_inode,
r_parent and r_old_dentry_dir, but ceph_mdsc_release_request() drops
them even if the request was never submitted, as when ceph_atomic_open(),
ceph_symlink() or __ceph_setattr() fail before the submission.  That
leaves i_pin_ref of these inodes off by one.

Remember that the request took the references, and drop them only
then.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 16 ++++++++++++----
 fs/ceph/mds_client.h |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 5fe29c2b42dc..c0fb13250ab3 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1234,6 +1234,8 @@ void ceph_mdsc_release_request(struct kref *kref)
 	struct ceph_mds_request *req = container_of(kref,
 						    struct ceph_mds_request,
 						    r_kref);
+	bool pinned = test_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
+
 	ceph_mdsc_release_dir_caps_async(req);
 	destroy_reply_info(&req->r_reply_info);
 	if (req->r_request)
@@ -1241,11 +1243,15 @@ void ceph_mdsc_release_request(struct kref *kref)
 	if (req->r_reply)
 		ceph_msg_put(req->r_reply);
 	if (req->r_inode) {
-		ceph_put_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_inode),
+					  CEPH_CAP_PIN);
 		iput(req->r_inode);
 	}
 	if (req->r_parent) {
-		ceph_put_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_parent),
+					  CEPH_CAP_PIN);
 		iput(req->r_parent);
 	}
 	iput(req->r_target_inode);
@@ -1261,8 +1267,9 @@ void ceph_mdsc_release_request(struct kref *kref)
 		 * changed between the dir mutex being dropped and
 		 * this request being freed.
 		 */
-		ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
-				  CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
+					  CEPH_CAP_PIN);
 		iput(req->r_old_dentry_dir);
 	}
 	kfree(req->r_path1);
@@ -4002,6 +4009,7 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	}
 
 	/* take CAP_PIN refs for r_inode, r_parent, r_old_dentry */
+	set_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
 	if (req->r_inode)
 		ceph_get_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
 	if (req->r_parent) {
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..030238d3e62e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

