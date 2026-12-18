Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596759;
	b=vX5dis/htZ8nGCbuIdNHNB7mC2gmQQl3lcPmIse5uIkWJIqzhzqy2Qkn3lmapv6HexUb
	 OxTprf6+Czsg96OALGB6oSpy19JesEybPwcVTa06jqPdPS0oWvV7LzZvF17iXwZJN3CTF
	 qerMhCfaX4QkWkVTLXl/GvWw+SJyMVC7JKuBdMoozF/hb7CyUJxnKFkW901qCalQQ/ZpG
	 PSw4Upca4drYf7f2/DHrFsk+JnBcGwAwK8djcAP3CsyLVg40LNq+Q6BMZvaM36O9HYPZR
	 uM062nobZLhHcT8Qk4TjRHlqpDYJhy0r/+4IVYWUGhzHkhWjSqUbMMlW90kJJdS2T2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
	b=kwyJokm57MpwA7DVbUi3GJQPNpwvmhlBTX39txSJ/L2h5SpmgjTvMN8Hgxz1N6+RYkL7
	 noNCEumNgeUjYQa4KUj+Pv3EsG2Lqd8Qg+MF9HhEtHokNfs2y9hMSGfY0Rc0v5GXhdZG9
	 c6m094NRXHFNcwMAymWaNnGzEjqL30dJri5HQcK2cQCOMuDFI/KWK4ay9ACZYKbuOfzvY
	 WAZiQLlkZ71667++Ysrdm1eEZ9yJ+nkiXRUbeKA64/4UXG+rQdMzUtKkoi/8xgY2r5kIf
	 Hxo4Fb42V/2tEVTBrL90b3kvvOtY5ppjQeJCqCDst4wcEIKQnSLvWxDpxuw7JHRFcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XgJMZFeU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E26606FA9D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E26606FA9D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XgJMZFeU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1529856f8f.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596758; x=1798201558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
        b=XgJMZFeUbuAdymLKi8/IjzFEBM43xPoTVEuo4fseorfUGlG6fQy1jwXzS4L0lTcwEv
         Qtk0xi+wwNDr0JuKvAtlV8BGpYB6jKa7Vb72dzh+M3/izkc651fFvs/yaz4x8I4mfdyK
         AAo8kkvpBol/mEZC+Y9vclnzsIdKKrowNf/7NwT16iPa600rBjiQNAze/C/pkAzmjAHr
         nDuFAukxtMBEJ+pynrFZgAfUyLQUE7Ka9qrYmgaLf0efRZ+GmFStv7Mn5dlynWDsWtni
         2JMuwuFYTSTd+O7woAwpAbZHqQQtjqzkDa0KekGUc86nhSvxfIo4LnLfThjcxkB3a4+r
         aimQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596758; x=1798201558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
        b=2mVR8o+WnAtWP+IBRTbF4V8xavpGPpamd0F2wHpOFc+4z/T7YMNkz0kBnE8BpkE+cJ
         TchXi4CO/FT5pCnh0qkPO7vzKn112WO48pfrGK045faYbbMGSd6/sW8vSgXeTM98Cs41
         jHdceTAyPFovyKSZuCU9ZqWCYbO38DyJpx31QdFgs0b3cvvUhmi133VFv0DPtNTeuoAa
         iyly5T2FzWu2DZQ1/zdoIdbo0feUqE5vZYCrDYlSdSo3Tjsw76U28BRDmtHXpOl6CRO3
         TCV0rim3OatAvvGiVLsbUdI644NwAwd308ymwPDiyrM/ciEDpaaNyVAOSYbN2giH+o2K
         o+Ew==
X-Forwarded-Encrypted: i=1; AL+hErHh9rn1lpE1srhel/LSOCwnaFSDrobvDoh1vjX6CCtRTMDgp3Une0YKPlLNX4eBRJVk48swnxokd72B@vger.kernel.org
X-Gm-Message-State: AB4q+uE1GLXzku4u3p6OhXlqp446pjui/nXP9hgQBUxBVZ3zZBXHJVDK
	plKCdOV0YmdL9B9g73VB8McA5am/ACTb/PV2vKVKyv1ZdwgJ4BjyaOHKDJb7bLfc3Km4/fjKi69
	ZKYQiRuo=
X-Gm-Gg: AZFdTZcdO256qDaOs/kwFTvohAZkqeG9782gMD83Asv7OBUYnrPDcQcRNoAC50NEDx6
	38VcgyvPwA+Lludk95zrIN2Eo7dx15xgTOKm69sIYiP1yqFHKNpNrzZyI1oLgFPpC8IWkR818qY
	i9vi7buJ35EjZpbG0xPYbBZk9B3GmXizIVpQ1MZGMREXOJ4XfTkiby5p+Ccl0/Kzm7yadB0wPLL
	uagAzJDyK6hwrQtp9LUepXYQ3ZuF9T52Iu62z/qxAeEctWyc5l+/AUWTv+OyVUMM31C+/qAjr1I
	x2uCTCCR77ADs/iAzX/eAuR57eCPaSN3OiVEwDjFm1mhvS7Pn2CxPrhiFtKp7Wlmbe4eB8c+zav
	Tbal4koFhm1uSs05b4/jQWaLOn5tXmZBLlsBoDNM8knt2WZtI1HqquuhU9QsAsp+Q/bw/PRj4Oe
	V7ZXJgkGMN57tbF8SvOUlCI9jcvYjlQc/utt60evUcNBRgFPgoBrsZR1mBJmz3gCxeRtFyv8UNu
	+yNc6kMoKY+ez+1Hy+zPcBsYfiOqHI4gFWPRdoz9s1srFnOeVoR80HmKPU3LGMtV9RbAJ1hBKj1
	dDPbUVNnDpjYNy4kLvhpEWKg1xHRiB/qfmmftjkjj6rYVz5oBEIMBI/OmlWT375ZKGN8eZemQvZ
	PE91/ObHAlizcrRopKuuhDfPelHDZrb8FDxyRI2Nl8m88sZFARGU=
X-Received: by 2002:a05:600c:34cc:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bd9e0a64fdmr94641015e9.6.1797596757677;
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 34/51] ceph: complete async creates that fail before the inode is published
Date: Fri, 18 Dec 2026 13:25:08 +0100
Message-ID: <20261218122526.3429257-35-max.kellermann@ionos.com>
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
index 6de8c5db1fe3..ea973eb80e61 100644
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
@@ -974,6 +1001,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -985,6 +1014,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index b4c6998200e7..239c8d6f3558 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -366,6 +366,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
+#define CEPH_MDS_R_ASYNC_DONE		(14) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

