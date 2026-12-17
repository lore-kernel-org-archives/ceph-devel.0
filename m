Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526829;
	b=h/y/8E4zemqGWSakDsj5udUgwHxIXQ6TamVV0B+ZnJV0zAmEmdk9LjSTh6qZL0IIKrOE
	 nDvQe5J73hZohqMaImQkQ1eJSDNFHevU/lU/lxpokY220PaB4TN0x5gmLQaT+kbK1dlsX
	 F34o6VGimz2GSXaojS6UyL6U3u+jemQgd/4rJKmVQOCDSkfG+qti65B0kvwdfFVigWLjE
	 fCag/+ZYUR/YhzMTGXXTAa4fNH93dzDTLqO7xFvixsRTcghstRm7NBBAXPw2bVrZHgq7u
	 X3Gv/KpG0/U7wwz4NBujUCB91zLoJ/xA3y2h98mGNVhZvl9RB2x1CbMbqaZD3vKSetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HHVSqG1GRMcLEiZWRHOmMzVtdbe+GGqckqFPG4/MTAk=;
	b=m5MlZHmvwU6zPt1tHrFMIDH3LSsoJ6uRinRe3GUAFkhxSpIaguB0cz6nI7qLGdOodB+E
	 piPcJw3DgMxlf3nG6ODI8PlBaIpyWrrtL0bmhDDcKSQFcg7obDRVbOTazyU6N/3JkmAHM
	 hIWcglSzrgDmTWluvu6/Mv6BfVeEPC5k4+Gbx/B0LtuPPmI+Tqs/+JQXF6a0VSPwtuOJc
	 TyoNel+NsQ+V4z8KzbvXya0qrV0koT1U5MLsFtTPVN4qTA3pdMakPQBLFu+hpu6QCSn9T
	 hNHHlxUbG9lfNN7WQ9IAgLB+VCE/oftIjLehfw+NAX+tHInNJdtZD2OTOJ1jVF01wLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=I12cfyr5;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7151606A875
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7151606A875
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=I12cfyr5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so10140005e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526827; x=1798131627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHVSqG1GRMcLEiZWRHOmMzVtdbe+GGqckqFPG4/MTAk=;
        b=I12cfyr5xxIW7Z3VxfKOFYOaHrF7wRNmTNt0CC+mvoaWjcC2iJvCuONflcc2jV16g6
         H7lUS9ffNAj9AFtBk9LSCjVZWVWlYqtmU8V2gTReqEzzsU/aJNv7Xjlz1U2aaU0N3wFV
         ZwKGY1+OGjj9rDsukG1ukn8otOlccsGxA724drz0phn0l/XYrSGXkDcJRjXObqD3I4dQ
         XLPe+K1RP7o0Tud3Am9NdFq6kdfaUqFi0zIJxwpK66G6+1CKcbUhYPqI+V+aIQZAgFzZ
         VlahzHlbQVmHCx92S2TV478lqlQ37I8FkLEdyDovqvdl48RjHM1r5WbiJ/LDkE0jd4Kq
         A3Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526827; x=1798131627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHVSqG1GRMcLEiZWRHOmMzVtdbe+GGqckqFPG4/MTAk=;
        b=gE72Vb7+cL5y57CE3ICQKz2UKo7xt2yE2tXbVL4zfs4MxuBeMqieZHZNBnuQYYUN6M
         PtV/9pgWiTIPbBdj83lvT0YVGA5GvBQ2TEmqnfF9L2NjK6IOXpKdzsB0biDkjdH6lb3G
         8AHBZeg+byR/dDDnSFMQ5/QD5ryZGXnxU64nKr0PVRfR+2DvCm76o4v2Y7CDcDZaKCJ8
         0iv/ZPDwZNnjW7JeH8NPua2EzVzVAj1A15DGXXFLNJEgVRXhyiZ+4gyj0ePigbEdMN+T
         910+WGA4ze6x0TLHWAfuDy4VY6PrUmRU/ZveLjHyAGzJ1poYjFbg7FN0nK3WXvktaa33
         IThg==
X-Forwarded-Encrypted: i=1; AL+hErF7AFc7TKIIfoNtcVD6CzTPtj/JigzqU8ViUym9IDK8wjmypK9rMxanjw2GfGU7JnYeI8p6INoSSrfm@vger.kernel.org
X-Gm-Message-State: AB4q+uEoiWSuBmGhwArWMIDyOwn+7PVYSF/7KbAAWdg8SFGy3LsT6XLE
	mWOiPYZl0/zetRwHN21E7HYhcR9icFCfF9Y/quzB/1m+eosLKtMelrOPKPyj+oNDW0Y=
X-Gm-Gg: AZFdTZemStu8c6iJaOhMKE57xD7Vr9WMMlAvEemtJhQI2bwNTSYXgOnES/FN3a5Hepb
	aoO0a5Jn85biOsXZ/U0nOaiBNjZFiztTx1LnXEtm4nhQ+Y6YsWfTebjnjrod721qFW5YPmrzyNn
	zdKFY9jaXNnX2d0ICkUKylsiMG2Pa9fjW6qEBKA0zYPQlmqUweM2l4JBgyRPWmuV7WEe4SgAfn6
	1+DEEvO2FkSzLTmu0a+J8DTULeflL/7jf+adO49XfV3Dnei0Fk5Fj3EjNzDzo9mutpQ+277sR7p
	62K51giSs/Z2my+3D7Y+91AqRkXCH06XwrGfJYqlCHOuJ65KgBAH9qQOaVFCcSxdtdMSUg9hJ8m
	0CQmxRC1X4Tj0Kz9JOSNN3A/7T1W/cRumHxBfPmElKWc/ezBOLKNXgED3fHYv5H8indYOyKczBx
	xPQkEjFN9o8vN1/o4mAyGkTCnZQqie9jLdWhMICAR9j9cT6+4a1V72W6gNNOe+LophG//CdzX/J
	N6Um3KBhdge9IWgULLqOHJUugFknmNOZPOfgt6oqAoVrIpPkwXGDGdRjLZFmjhQ1KgnR/VpCUSS
	ifrsKe9pfUZJx7sLON5mc0nVXLzDW/tggVePfhFAG57/mRM2P+V426KQaxFfNwSgd4noa1DV5a0
	i0VoG3E2nOsSmfUR4kiXeNElBOmQcqUAHKw+NR0ZbmNpH/et+EfY=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr50552865e9.9.1797526827250;
        Thu, 17 Dec 2026 09:00:27 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 28/43] ceph: complete async creates that fail before the inode is published
Date: Thu, 17 Dec 2026 17:59:40 +0100
Message-ID: <20261217165956.2732454-29-max.kellermann@ionos.com>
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

If an async create fails, ceph_async_create_cb() shuts the new inode
down and clears its CEPH_I_ASYNC_CREATE, but only if it finds the
inode.  If the request completes before ceph_finish_async_create() has
published the inode, e.g. because the MDS replied with an error
quickly or because the teardown of the session failed the request, the
callback finds neither the inode in the dentry nor a target inode.
ceph_finish_async_create() then sets CEPH_I_ASYNC_CREATE anyway, and
nothing clears it, so everything that waits for the create hangs.

While the request is still marked CEPH_MDS_R_ASYNC_PUBLISHING, leave
the callback to the creator, which runs it after publishing the inode
or failing.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c       | 35 +++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index d5fadd0077b2..4bc546c72f0a 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -620,11 +620,21 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 {
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct dentry *dentry = req->r_dentry;
-	struct inode *dinode = d_inode(dentry);
+	struct inode *dinode;
 	struct inode *tinode = req->r_target_inode;
 	int result = req->r_err ? req->r_err :
 			le32_to_cpu(req->r_reply_info.head->result);
 
+	/* not published yet: the creator calls us */
+	spin_lock(&dentry->d_lock);
+	if (test_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags)) {
+		set_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+		spin_unlock(&dentry->d_lock);
+		return;
+	}
+	spin_unlock(&dentry->d_lock);
+
+	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
 	/* MDS changed -- caller must resubmit */
@@ -671,6 +681,22 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	ceph_mdsc_release_dir_caps(req);
 }
 
+/*
+ * The creator is done publishing the new inode, or failed: whether the
+ * request completed before, leaving the callback to the creator.
+ */
+static bool ceph_async_create_published(struct ceph_mds_request *req)
+{
+	struct dentry *dentry = req->r_dentry;
+	bool done;
+
+	spin_lock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	done = test_and_clear_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+	spin_unlock(&dentry->d_lock);
+	return done;
+}
+
 static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 				    struct dentry *dentry,
 				    struct file *file, umode_t mode,
@@ -804,7 +830,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		file->f_mode |= FMODE_CREATED;
 	}
 
-	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	if (ceph_async_create_published(req))
+		ceph_async_create_cb(mdsc, req);
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
@@ -967,6 +994,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -978,6 +1007,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index e21913f21eca..301ffb1e9cdc 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -365,6 +365,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(11) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(12) /* resend once it is linked */
+#define CEPH_MDS_R_ASYNC_DONE		(13) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

