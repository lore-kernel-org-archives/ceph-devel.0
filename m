Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=qrfnOW5kvtIwkTuTYtkjXq9HfS3ueqvyPsxxl0BTN6z1V/QXTDUDEAnIXNxTV2vIy0/v
	 +RZ6Srl4xGuvEg5hEwhzfIpMsG56vDSfwxPajDN1QBJJe/PGpLORuKpcrkoucIiYqZcUE
	 f/wc4593xc/j19O08g5g9dQfvigCaiv0pQDumif0XGDBH3lUcCRt5fkQdVwTKiz/63AIv
	 kAuJlBVNtvy5HW54nP0shzJWHbpHsAJkeA15JpLqw5q8dAsF56CNLDgW9ohqLG2oqHqGk
	 B87ATwruTFrCS4JK/6keuh5z3k9MJjgMdx/S1bmgJodBAcSLUfd7wGkfn6aOGU/WRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LTBNofu6bR+k0qCmqcH7FwSGumwzFbifehGAOkfrOI8=;
	b=u8scfptOOVIWQVYh6vN8qieEp1p+pQN43e3C+IgHu/+s6636icW23xC1aLmxiQODII7t
	 KsBBhJS6kIOMYWa50n9Qm2Jz1y/YNegEfRb0LwNiri6sz+Afg+m8ni9uMEvi18AuPa+GJ
	 qZI+oJmvND1WZ2tFQOu9SB4tMS8Wy6HCXnsIboNe7f7JuaJylt86HCVsxwQxWNQKbZyiT
	 byKVSK1PwxUUVu0gWsHu+8UtuUMQk2+Pbja3+GdTfzHGVEGUC0hIQSTbCXBlI2cbltz1+
	 ojuFKUkLoXv+SoeVZd52JqBznQxupGCCrhAwUIKeS9OYllxWsFGRMccaFw3QP96wd5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KGL4tI0i;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B1160A5BDC
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B1160A5BDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KGL4tI0i
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3313875f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839573; x=1798444373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LTBNofu6bR+k0qCmqcH7FwSGumwzFbifehGAOkfrOI8=;
        b=KGL4tI0ijnzJh32BYKwqY32JhRS5+7Tp3Egw39DykezhNP4NOV9FMVRXe894WIdyDb
         QGmX5ZOPes/SeYc1Nni4++qkifwyiZ09NREsTIk+7MbE/ZxjprWUPTsgJwAfqwz4kUMf
         APR9JqMHcvtgsV22jq1yuyxr7vxrxm6SDyc3NdRo8sYb6CvnFiaEx2tWn3t8sadoMxeJ
         QXtJtBgeXuzzhOOj1/9+mOoCyT6tq+bsgu6+ySLmpnhgje5aPdxvWO947S3VLJGLEVTp
         AmHbcIT0+iJHKHRcZ0it1S5UTLX9YMSYFnf2RGAhBcjtswvG+ggJEwlZR3vqepe5zzQw
         /c4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839573; x=1798444373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTBNofu6bR+k0qCmqcH7FwSGumwzFbifehGAOkfrOI8=;
        b=QiyGpnvTeLZCSrmOWi5P1rXjf6AvCdoXzQXVJmienaFS434WhJ2gkrRJYl7Xu++aa2
         EWLbwjD04yd8JjN8Lj8qCQuzKUq78zfuKy3Wzi0x9MPp8FzV5A5XXgTrhFefH8q7Uu4m
         uZbDl65Y6MsYfukQbvkYQDA/5bwdIzxROgssKj7l4gqTVlA/BJwIgd3zEva4vQ03zuHg
         Ih5VkpDkTNYd2+Uj1idpK8QD7+/JHurdC25KkamCLwYbPW2Ebdea9/DHef4Pj6YTbXju
         291dLXV75WSV6A2VEzBty6o7+9bgVhiv/kZ7PEd5a+LjIdUH82YVLlisqoRAujl1Z/Yo
         blMg==
X-Forwarded-Encrypted: i=1; AL+hErFwDAqw1KWai1rNY5zm1EIgFBzwXH2f4XRArhiIdYvqsa8u8/ZCwLQhCZ+4fC+6tRpf0ICs3scRE+S8@vger.kernel.org
X-Gm-Message-State: AB4q+uFnMcMAJm15I9lkVYoAbRiaEjpMCUm264UBO/DXd+YiEAbDDXEO
	vRTjXHWPWlYJvYpO8MtJMlUBo7dH/L7jl4hq5IW9miecRTqXG+PwxEOoGwa4+UhUVms=
X-Gm-Gg: AZFdTZfm2b7MPMRC4YHiH9b7ObG43U+X36bvsS7Ar4BSaq0uxatRi7or0YJuynYmoFx
	hxMdw92oeQXCuVwq2GP8Awcn4ijhx6ki4JzaFC/iQsmw2LXBaTJbq157sefmb+l1t4i3Q9dLVO7
	fCONOcxrBSp7nZaFoVDAyJEqc/0U2hmLzEtg8Tqy8+7ssRW/ISblVJZ1qsp2Oi5V2nsyQjD2Uq/
	9d5YurjH1H3LE/tyZyYuDkK75yLfJdJh7isXC8bg79UbtNfY6YBrZJ2a0ll8lw1FSi3mAx5iOb7
	uClwOFrVlnnJunp1UdUPlydkoK7DL3xnorQ5gRMiw/0/w0XZQIcpjfa2WlBacejeAyYv/Ahs2lh
	j3Oo+9I7/GXIWZN4Zpf9urW822xEdyLY3o0JicSX4LV1hrU7ryDb2xKBo7NuUhdxxGVUC2gfkIr
	qOmMASDKnrilM48e6NxLkQSKuENrQLC3xKNCordOxVzh7b3iV9rhin5JE6UcRR10eXPTJ2U4lok
	QwVMEFgDdao0hJWz77NviuKM36A/LughnBDoJCTuEGIoIzHz0JVNE2WwJV8D0hl+Ehk4qeMj68P
	SRgwL/RR2irVoDb3ZLge9Se0Iu55nwXyR5/y6KFkOoj+EfdSg6RdBembsIxHxRz6hqSqGa28a6r
	FsZ/aV6Yydh5YtGyKhnk/fC7fO8RIhDYfWgFFvkWoyh1mQfmHQA==
X-Received: by 2002:a05:6000:18a6:b0:4ee:af0c:4232 with SMTP id ffacd0b85a97d-4eee16fba19mr10184015f8f.26.1797839572662;
        Sun, 20 Dec 2026 23:52:52 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 38/64] ceph: don't wait for an async create under mdsc->mutex
Date: Mon, 21 Dec 2026 08:51:43 +0100
Message-ID: <20261221075220.308494-39-max.kellermann@ionos.com>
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

When an async create is forwarded before ceph_finish_async_create()
has linked the new inode, __do_request() waits for it with
mdsc->mutex held.  ceph_finish_async_create() may need mdsc->mutex
itself: in ceph_open() since commit 845ae9d4926f ("ceph: check the
cephx mds auth access for open"), or via snap_rwsem, behind a writer
that waits for a reader such as send_mds_reconnect(), which takes
mdsc->mutex.  And if filling the inode fails, __do_request()
dereferences the inode of a negative dentry.

Instead, let ceph_finish_async_create() resend the request when it is
done, before opening the file.  Track this with request flags instead
of the dentry flag, so that an earlier create of the same dentry is
not taken for this one.  Until the resend, reject replies to the
request, and cancel the resend if the request is unregistered.  If
linking the inode failed, fail the forwarded request instead of
letting the new MDS create the file.  Move the auth cap only if there
still is one; a session teardown may have removed it.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- fail a forwarded request instead of sending it if linking the inode
  failed

v5:
- reject replies before the deferred resend, and cancel the resend
  when the request is unregistered
---
 fs/ceph/file.c       | 19 ++++++++-------
 fs/ceph/mds_client.c | 57 +++++++++++++++++++++++++++++++-------------
 fs/ceph/mds_client.h |  5 ++++
 fs/ceph/super.h      |  2 --
 4 files changed, 56 insertions(+), 27 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 40ca306bcfa2..11aaf529727c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -683,7 +683,6 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_reply_inode in = { };
 	struct ceph_mds_reply_info_in iinfo = { .in = &in };
 	struct ceph_inode_info *ci = ceph_inode(dir);
-	struct ceph_dentry_info *di = ceph_dentry(dentry);
 	struct timespec64 now;
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
@@ -778,13 +777,18 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 			WARN_ON_ONCE(dn && dn != dentry);
 		}
 		file->f_mode |= FMODE_CREATED;
-		ret = finish_open(file, dentry, ceph_open);
 	}
 
-	spin_lock(&dentry->d_lock);
-	clear_and_wake_up_bit(CEPH_DENTRY_ASYNC_CREATE_BIT, &di->flags);
-	spin_unlock(&dentry->d_lock);
+	/* before a forward can see that it is published */
+	if (ret)
+		set_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+
+	/* forwarded meanwhile? */
+	ceph_mdsc_resend_async_create(mdsc, req);
 
+	if (!ret)
+		ret = finish_open(file, dentry, ceph_open);
 	return ret;
 }
 
@@ -916,7 +920,6 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							&req->r_deleg_ino))) {
 			struct ceph_vino vino = { .ino = req->r_deleg_ino,
 						  .snap = CEPH_NOSNAP };
-			struct ceph_dentry_info *di = ceph_dentry(dentry);
 
 			set_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags);
 			req->r_args.open.flags |= cpu_to_le32(CEPH_O_EXCL);
@@ -945,9 +948,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				goto retry;
 			}
 
-			spin_lock(&dentry->d_lock);
-			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-			spin_unlock(&dentry->d_lock);
+			set_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
 
 			err = ceph_mdsc_submit_request(mdsc, dir, req);
 			if (!err) {
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 208ddb043a18..6e770602e889 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1392,6 +1392,9 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 	/* Never leave an unregistered request on an unsafe list! */
 	list_del_init(&req->r_unsafe_item);
 
+	/* cancel a deferred resend, see __do_request() */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_tid == mdsc->oldest_tid) {
 		struct rb_node *p = rb_next(&req->r_node);
 		mdsc->oldest_tid = 0;
@@ -3785,7 +3788,7 @@ static void move_async_create_auth_cap(struct inode *inode,
 
 	spin_lock(&ci->i_ceph_lock);
 	cap = ci->i_auth_cap;
-	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	if (cap && test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
 	    mds != cap->mds) {
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
@@ -3821,6 +3824,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	int err = 0;
 	bool random;
 
+	/* ceph_mdsc_resend_async_create() must not send it again */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_err || test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags))
 			__unregister_request(mdsc, req);
@@ -3960,24 +3966,23 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 * And then the auth cap will be changed.
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
-		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-
 		/*
 		 * The request maybe handled very fast and the new inode
-		 * hasn't been linked to the dentry yet. We need to wait
-		 * for the ceph_finish_async_create(), which shouldn't be
-		 * stuck too long or fail in thoery, to finish when forwarding
-		 * the request.
+		 * hasn't been linked to the dentry yet.  Waiting for
+		 * ceph_finish_async_create() here, under mdsc->mutex, may
+		 * deadlock: let it resend the request when it is done.
 		 */
-		if (!d_inode(req->r_dentry)) {
-			err = wait_on_bit(&di->flags, CEPH_DENTRY_ASYNC_CREATE_BIT,
-					  TASK_KILLABLE);
-			if (err) {
-				mutex_lock(&req->r_fill_mutex);
-				set_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags);
-				mutex_unlock(&req->r_fill_mutex);
-				goto out_session;
-			}
+		if (test_bit_acquire(CEPH_MDS_R_ASYNC_PUBLISHING,
+				     &req->r_req_flags)) {
+			req->r_resend_mds = mds;
+			set_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+			goto out_session;
+		}
+
+		/* don't create the file the creator failed */
+		if (test_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags)) {
+			err = -EIO;
+			goto out_session;
 		}
 
 		move_async_create_auth_cap(d_inode(req->r_dentry), session);
@@ -3997,6 +4002,19 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	return;
 }
 
+/*
+ * Resend an async create that was forwarded before its inode was linked,
+ * see __do_request().
+ */
+void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+				   struct ceph_mds_request *req)
+{
+	mutex_lock(&mdsc->mutex);
+	if (test_and_clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags))
+		__do_request(mdsc, req);
+	mutex_unlock(&mdsc->mutex);
+}
+
 /*
  * called under mdsc->mutex
  */
@@ -4280,6 +4298,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	}
 	doutc(cl, "handle_reply %p\n", req);
 
+	/* deferred by __do_request(), not sent yet? */
+	if (test_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags)) {
+		pr_err_client(cl, "got %llu before it was sent\n", tid);
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* correct session? */
 	if (req->r_session != session) {
 		pr_err_client(cl, "got %llu on session mds%d not mds%d\n",
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 161210453432..2540666218c2 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -366,6 +366,9 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
 #define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
+#define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
+#define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
+#define CEPH_MDS_R_ASYNC_FAILED		(14) /* linking it failed */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
@@ -657,6 +660,8 @@ ceph_mdsc_create_request(struct ceph_mds_client *mdsc, int op, int mode);
 extern int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc,
 				    struct inode *dir,
 				    struct ceph_mds_request *req);
+extern void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+					  struct ceph_mds_request *req);
 int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 			struct ceph_mds_request *req,
 			ceph_mds_request_wait_callback_t wait_func);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index b62e0d4cdf5f..381dab003087 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -368,8 +368,6 @@ struct ceph_dentry_info {
 #define CEPH_DENTRY_PRIMARY_LINK	(1 << 3)
 #define CEPH_DENTRY_ASYNC_UNLINK_BIT	(4)
 #define CEPH_DENTRY_ASYNC_UNLINK	(1 << CEPH_DENTRY_ASYNC_UNLINK_BIT)
-#define CEPH_DENTRY_ASYNC_CREATE_BIT	(5)
-#define CEPH_DENTRY_ASYNC_CREATE	(1 << CEPH_DENTRY_ASYNC_CREATE_BIT)
 
 struct ceph_inode_xattrs_info {
 	/*
-- 
2.53.0

