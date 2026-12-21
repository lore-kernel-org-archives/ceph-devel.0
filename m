Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839580;
	b=bkiKWcs5mRz71j5qcorVoVU/1nMzXmaeYMC9cJTeEVW9Y3JIGplx03vLroE/Mj/OQgCJ
	 r0eHcVD5O4qPJOBFASz/rg0td0SgN7viaCIdUAIPXwCxxh7pbSiSj4zDqfPNL0gOYJdvF
	 nzWPEEbOLeE7Bes/e4ukzDAngC+GaW+PNa0ow991ZfcLX478y/0vLrbfcFZDZp300UCAt
	 gfbuHYnjT+p4SowND2CNDvcKuuY5le3qiP6wIJpe2xEZCaETzZmCVmLbsRcvhp3VZGBuy
	 CuMSi7LBzMdBbrR0lBB6Lg5r8KS++cDhfUMRa8DGLI0ZeOt5li5GyjyRJ88X80UQGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
	b=Mg8tfluDK+3kEzvsyhRPWsHpx1E7YZKAM1f/L/Qg35ARrjnD8fzSb0oeKeWLniPJZUoq
	 hSbkg/dwRash7U2Crleqrrw3Bb+B5uPheW4AU90fXFont6Wtsjmyo5fG7g4exEv7wl8Lv
	 7634Y5xDlzQ5tQ1Ceys1pJLgXSB7JJP1i8ezCIAhNbniiPTAU1QfV1T+AanjT5Aobv/AZ
	 12H0YWGF3x1UIkzaSm0OHpAm0qi0JTsHUanHc02cof2mPuUqmnIJgfeV3FYMxULPGyUD+
	 M3b2rPZGIKMxWSpzfveo2oek0i/ROgRIQto2AnE8kZduf/ppdDVL3MKKR76yRUxCFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7guWrUJ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED28660A6F63
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED28660A6F63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7guWrUJ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1773728f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839577; x=1798444377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
        b=a7guWrUJatEoGorIcPMxvpHHxt5QtZ34VyNh73Qd6t95Hwf/kS8ElP2hZeSyFZeiwO
         tM6JXCJFhFeDdQI2Hno/YSM0IXjmLXb2DI+UkM2wPcrpIoDhr2qzPZT9fQoaDWGigzMr
         VzZqSgSM7c/P83O74jNE/j9kiYgwdAsz5jdnLs2bN34SHb0Fr8DjTf4cHc50e3aWXDM3
         DDIDmWQvvFq4S428PgNTnGVIHng1S/ad4xeUEZoYk2LI9fjlROracZ1708HOLS2hklpO
         1A2m4HYq/ufSWSHzVGbNVpH2k6xfPD1PiZYMDOy5YhIQVyRqOjdPHtGfGBhRJ1Qwe2fl
         KMpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839577; x=1798444377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
        b=MrXct2kTIcr6rIknc6G+EKrS58NUFBzjeQEjhqWJbxk2oogrcrnCyK1irfJzX7HSSh
         1zfXFV9L5jnxcrtvlJwKo7zfPA8UyMEoR4tO25NgmrEIZdiH1amY7cnHoeneVXHYLYoU
         UVViKjF5vIxTC0SYN1ddtlv4uDcc/dt6VbegfvKMojVn1m8FMXTJlVkHel4XiRz9CPCu
         /UV1OPb340u79HF7joB1NEJhh0c0L1gVj6lMyCoksZ2vJ9uc2N18lUZE2gamfdJVpkv5
         p+Q48yXpEI54N8vM0OXMaYgQJoQl+qyEl8+byKB2lW2E7KRUbN5CK5AI95+2L9Gcztlx
         UVgQ==
X-Forwarded-Encrypted: i=1; AL+hErFUX5CCeQFLAm0rLC/Rvvd9qCwU0kglVQeRYJ7FSuRccdO8VfylE1CdWsBovNqJTF/gjlklat6M7GQm@vger.kernel.org
X-Gm-Message-State: AB4q+uE5hWzU38xGLpWB6no8BPjKMH5xcI79/FW74hzBcsO5KHkMLHGM
	tONLP5r6RxIIJKfw96L2uX3OhAuZSV+vOY0m4lTCoKbo0E4BXdyN4FTgx4bfOzRxnKE=
X-Gm-Gg: AZFdTZcy1LyUfQu6/OqUozxAXC0n67fLCKy4Q+hpgBEp5ojaWxW6ySzSCyCcM1ERHRR
	nP1zJVta/J4GoAEpMOf5bjtLNRep6i3nMu4alyPD2+XVUArzNyUhSYTzlYDCNkD0NND3WJoKc4H
	NBpCoBp95hF7fK/AXwFAmA0fDRXEac1rfQ14i5KQK1jA3zme9jQvIIC7BXL5+ENpCYvb7r/9kYI
	9Y+OSYZqs3AmCbCrEqXljQEdCrBmAQhboh+CMhArnAjtOVqWE1RnDqNEx66+uv3W55xrgNfYM9L
	xu3PIhMGlVpjWawzbIqI4xRR8WuRHJ94QAa43tMbLFouJtCTblBcNy8Iw2rox1Z17gx5TWD8lci
	X2r2v07+an4HjqOasxzzZ0vWyRW8o8Uv7o2l56e8Jp+2AxtMNdHV1P+5GV8ygk3zxnDwrpIphQI
	NVhyNxfwhXsxOgWqM8bBe3wNNIuvGRufTknaiF/YFu1g2mgSiLYnVNWxHWxVFSpqAWWhT2A5JLn
	iOylg/HMVTtADyBR1YwttDM/5YryJzqq0JEiVTF2aHbm/uMpPS17g8LHl8Oa8WVqBQ9UWm4rks3
	1YyfIbN0uenRqmJD3rifeXZMjM2X1lLzLXkKDHgEAavS7cxH7zBnMBlkSek+uNQjSvj7aJ+SuX4
	bh7c+nkX86NAlcOLQv9GVSMlwzLjXQVrgUJISenbZpu52gcLt0Q==
X-Received: by 2002:a05:6000:4201:b0:4ef:d1e5:4a3f with SMTP id ffacd0b85a97d-4efd1e54c20mr3213560f8f.28.1797839577536;
        Sun, 20 Dec 2026 23:52:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 45/64] ceph: complete async creates that fail before the inode is published
Date: Mon, 21 Dec 2026 08:51:50 +0100
Message-ID: <20261221075220.308494-46-max.kellermann@ionos.com>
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

If an async create completes before ceph_finish_async_create() has
published the inode, e.g. because the MDS replied with an error quickly
or the session was torn down, ceph_async_create_cb() finds no inode to
shut down, and ceph_finish_async_create() then sets
CEPH_I_ASYNC_CREATE anyway.  Nothing clears it, so everything that
waits for the create hangs.

While the request is marked CEPH_MDS_R_ASYNC_PUBLISHING, leave the
callback to the creator, which runs it after publishing the inode or
failing.  If the callback has shut the inode down by then, fail the
open instead of calling finish_open().

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- fail the open if the deferred callback has shut the inode down
---
 fs/ceph/file.c       | 38 ++++++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index a1a87129c307..7448de1a0cb4 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -621,11 +621,21 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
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
@@ -673,6 +683,22 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	ceph_mdsc_release_dir_caps(req);
 }
 
+/*
+ * The creator is done publishing the new inode, or failed.  Returns
+ * true if the request completed meanwhile and left the callback to it.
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
@@ -809,12 +835,16 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	/* before a forward can see that it is published */
 	if (ret)
 		set_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags);
-	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	if (ceph_async_create_published(req))
+		ceph_async_create_cb(mdsc, req);
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
 	ceph_put_mds_session(session);
 
+	/* the callback failed it meanwhile?  Don't open it. */
+	if (!ret && ceph_inode_is_shutdown(inode))
+		ret = -EIO;
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
 	return ret;
@@ -986,6 +1016,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -997,6 +1029,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index de27a9118507..7f4f759a9ddc 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -370,6 +370,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
 #define CEPH_MDS_R_ASYNC_FAILED		(14) /* linking it failed */
+#define CEPH_MDS_R_ASYNC_DONE		(15) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

