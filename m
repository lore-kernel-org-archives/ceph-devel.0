Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596755;
	b=KAd5TueJdD+F+CTN7CU7CAdA7Tec+3wbDprDPAL6gBVDryI/yQkanJGKcf8UHMwn5SBP
	 Se/nTYxvuet1rQ9beZ0t1/xKPPHxb/krf5chdXnlUK6y7JibYuwK4Sn3YBlrtJF91SOzA
	 Nn/0U3ffInaOCsIA4DFe5nIu3NLm4t3orxYAaAEXDJ+nXgtTWPD+nvnwmK5V4skW22tNV
	 Vc6gwYi6LkKyYEYbB8mVNozHwjAfjeEnfNfB7hdGp5xA2ZWwjE0Qqf9eu4FKfjfyeFUE4
	 pEA0dhIlZc3Y3YKj4qCEs7V+4qvYSINL8pJduDlop1XDRltDOylVYHMEIr5/kaVmDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0XMZjbVJ0zlGB51gGgg3ALhdizaCkswQXkWfQVKrUnQ=;
	b=tRWPsOjb70V55WKHSxMZbsZKHeA4+K8innY2AzTDLocD8Rj+5zJfXpWptgx7owtPKgOB
	 1HppkTiGDE6S7KVllzF5azh6ReUBiuEz3dnbo7TL9TNA0Dn0DT9hEO4sv2x43/a2vJy2f
	 9UHQ6X/JJfCfgwJVTl66+VkHUXNDgus8IYEvw6WxoOaX2RAMj3Y+kERHQVO3pHkxlXcwG
	 YnuSmHt9g8UiwKawtClkIGb0GPepwX8KZgV9/cs4NrQkTFQF3cCCImJLCiGPsoU3hUtJi
	 F9CisoP/cSMw02jM6QV73zSmYHmnOJT0lxdrMieJxB8ILslFDaoUALiQ3LrVx43kDYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=S4STJemp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AC460A3813
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1AC460A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=S4STJemp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16511915e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596753; x=1798201553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XMZjbVJ0zlGB51gGgg3ALhdizaCkswQXkWfQVKrUnQ=;
        b=S4STJempqtVW3Cz5XEqibMXtemf+tiv1lRZirIHnhC7aG0B5z2XDiwRB6fC42ZRQiD
         2WgMW8GuahP1ZynGmVHn9zvKQrde1wmq6GlK7D2JaLxeJyJsvxhPCBpUIOc4IvjGpu43
         +PnU8LmgPbU1XF7Yii8/rhrrUbzyb6qS/fd+ufurOCGwwd/bSBGEXSsU47MmFdiVy27Y
         5hqifxrSAc0fbGsDviuodRO74dXoV23BbB6pmClrE9EXrgN5artnNFtMBji5moaRA6i/
         ilYXBjtymnvUPnbyr4D9JaIw0jPp47tl76Lyct/szPj3cEBRc9gXVc76bBFK2qdKyqMe
         YFKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596753; x=1798201553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0XMZjbVJ0zlGB51gGgg3ALhdizaCkswQXkWfQVKrUnQ=;
        b=JXMW8oGyTK5/4JYGDGnbTzgjDJBPQGoF+7dlRkaA6L8LRzKMmvfKPqHqF0IfL1+0nD
         KX9uWH2ruDIc7kMf7VYKo8kuT3u77QTOpa2tPLY/3wMtCVpI1d+tfUBAhB76TkMyvLdF
         /ZE8WuEoIazgp6wX3cpl3BL3fqRWt9aSaAm0ZeRVT2SVWhN9Y+eG0CKTvjWb5NoEZ38N
         BDWm6085vzqzWXJuvcYZv2Jt7DmFnvSavwKa4R9xoLQECxB//0QK2tBmTSaN0BACO5k4
         kXjx0Lk0cVN7FWveOun5KxibjauyD+FkWl+jJTNDMEufj2FJYbJIHXUXxHXOx48y1o+p
         MWvg==
X-Forwarded-Encrypted: i=1; AL+hErEN1Yy4Dt2T9OyUmTz/RlYRvyfNVbBWgVeMh2gZDxJW1Y/XfoWjoiQu4Xgz1SR/fii+wdRlMTQkUaup@vger.kernel.org
X-Gm-Message-State: AB4q+uFC8YrNjECBc8sySvmDE8O+5aGaHrS5qjuYLWVsOjkqGkLD4/Yz
	PVJCkriHksqLxrjypBHxyKglX92DHPE4VHE6D9pXUSLRK8iWfyaN5HWPjyUUuX1BhTQ=
X-Gm-Gg: AZFdTZcCRPQq12I/v3jC/jcY6R9Cgg8NrB0NbFLPTHBbGluGLQ3iYp7mfjj3ucCvtiH
	ZCUbh16zPmzumEo5Skqy297glkGysiy1h/SzAJ01bUtqx4FdTVI2OM9dNtIDwK0Xg18HdcOIbAZ
	ufGiRQJmm02OYfr7J5gj1t7C7GYhCeqw0b4Xm/U/gw1alq+mwpTRutlzHCQGcdw4I1Q6C0rknzA
	qaXXTfp5xCIJdjO0o7zZ2kZcfp4xPp9izYmNepYNgHpZlq5IGMbDN1wDwSq9ghOt1z/FGq1WISO
	08I2j/sCncuyc9vMDG216NwKa08VVL9F56F01bYvPhL5LVM9BRLww0/fNyfJ9PeHsQmVMixxUxR
	iOnrWw39Lzgx03QSlbQmbeacLUetggYVQlsYt5wlpEjBJ7N9FCWxqJvl9U7gP7YiV3isM+hO/U1
	giUCuRVN8nMNPV0LGYF1esEZR5tOUJNsWiVY7UhzMlV6BdAEDxvIJuPTy62xiEPZwSbWPw+h70d
	SCyo4uG4MejtSLdw7k2zz/ezhlYftb1AtD00KrbZtCsxoARH1KqVw/H4tqBdOzN159ouXdNCXtU
	Yxg1krO16WnNys3xKdfjmz87BRiHyLFdOETeAkCduJFnw3KTF9swbi3mdNrKLqnJamy4qM7e+lM
	vr3Ef/g+RRcaBAcoSLVZcoKLBFYEdIs2gEvYdckPRGx8yNGShH5E=
X-Received: by 2002:a05:600c:4e09:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bd9efdc563mr89834385e9.0.1797596753103;
        Fri, 18 Dec 2026 04:25:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 27/51] ceph: don't wait for an async create under mdsc->mutex
Date: Fri, 18 Dec 2026 13:25:01 +0100
Message-ID: <20261218122526.3429257-28-max.kellermann@ionos.com>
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

When an async create is forwarded before ceph_finish_async_create()
has linked the new inode to the dentry, __do_request() waits for that
with mdsc->mutex held.  ceph_finish_async_create() may need
mdsc->mutex itself: in ceph_open() since commit 845ae9d4926f ("ceph:
check the cephx mds auth access for open"), or indirectly, as it waits
for snap_rwsem behind a writer that waits for a reader, such as
send_mds_reconnect(), which may wait for mdsc->mutex.  And if filling
the inode fails, the wait ends with a negative dentry, whose inode
__do_request() dereferences.

Instead of waiting, leave the request to ceph_finish_async_create(),
which resends it to the MDS it was forwarded to when it is done, and
opens the file only after that.  Track this with a request flag
instead of the dentry flag, which nothing waits for anymore, so that
the request of an earlier create of the same dentry is not taken for
this one.  Move the auth cap only if there is an inode and an auth cap;
a teardown of the session may have removed it.  Publish the inode
with release semantics for __do_request(), and clear the resend flag
whenever __do_request() handles the request, so that it is sent only
once.  Until it is resent, reject replies to the request, which was not
sent to that MDS, and cancel the resend if the request is unregistered,
e.g. by a forward after an abort.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- reject replies before the deferred resend, and cancel the resend
  when the request is unregistered
---
 fs/ceph/file.c       | 16 ++++++-------
 fs/ceph/mds_client.c | 56 ++++++++++++++++++++++++++++++--------------
 fs/ceph/mds_client.h |  4 ++++
 fs/ceph/super.h      |  2 --
 4 files changed, 50 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 7f2e2f9e6722..4212d625ef7b 100644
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
@@ -778,13 +777,15 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 			WARN_ON_ONCE(dn && dn != dentry);
 		}
 		file->f_mode |= FMODE_CREATED;
-		ret = finish_open(file, dentry, ceph_open);
 	}
 
-	spin_lock(&dentry->d_lock);
-	clear_and_wake_up_bit(CEPH_DENTRY_ASYNC_CREATE_BIT, &di->flags);
-	spin_unlock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+
+	/* forwarded meanwhile? */
+	ceph_mdsc_resend_async_create(mdsc, req);
 
+	if (!ret)
+		ret = finish_open(file, dentry, ceph_open);
 	return ret;
 }
 
@@ -916,7 +917,6 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							&req->r_deleg_ino))) {
 			struct ceph_vino vino = { .ino = req->r_deleg_ino,
 						  .snap = CEPH_NOSNAP };
-			struct ceph_dentry_info *di = ceph_dentry(dentry);
 
 			set_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags);
 			req->r_args.open.flags |= cpu_to_le32(CEPH_O_EXCL);
@@ -938,9 +938,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				goto out_req;
 			}
 
-			spin_lock(&dentry->d_lock);
-			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-			spin_unlock(&dentry->d_lock);
+			set_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
 
 			err = ceph_mdsc_submit_request(mdsc, dir, req);
 			if (!err) {
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index cbb3333cfa5e..1e5a96096a2d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1381,6 +1381,9 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 	/* Never leave an unregistered request on an unsafe list! */
 	list_del_init(&req->r_unsafe_item);
 
+	/* cancel a deferred resend, see __do_request() */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_tid == mdsc->oldest_tid) {
 		struct rb_node *p = rb_next(&req->r_node);
 		mdsc->oldest_tid = 0;
@@ -3774,7 +3777,7 @@ static void move_async_create_auth_cap(struct inode *inode,
 
 	spin_lock(&ci->i_ceph_lock);
 	cap = ci->i_auth_cap;
-	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	if (cap && test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
 	    mds != cap->mds) {
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
@@ -3810,6 +3813,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	int err = 0;
 	bool random;
 
+	/* ceph_mdsc_resend_async_create() must not send it again */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_err || test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags))
 			__unregister_request(mdsc, req);
@@ -3949,27 +3955,23 @@ static void __do_request(struct ceph_mds_client *mdsc,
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
 		}
 
-		move_async_create_auth_cap(d_inode(req->r_dentry), session);
+		/* NULL if ceph_finish_async_create() failed */
+		if (d_inode(req->r_dentry))
+			move_async_create_auth_cap(d_inode(req->r_dentry),
+						   session);
 	}
 
 	err = __send_request(session, req, false);
@@ -3986,6 +3988,19 @@ static void __do_request(struct ceph_mds_client *mdsc,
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
@@ -4269,6 +4284,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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
index a1aea1dfe841..e2f1791727dd 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -363,6 +363,8 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
 #define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
+#define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
+#define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
@@ -652,6 +654,8 @@ ceph_mdsc_create_request(struct ceph_mds_client *mdsc, int op, int mode);
 extern int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc,
 				    struct inode *dir,
 				    struct ceph_mds_request *req);
+extern void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+					  struct ceph_mds_request *req);
 int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 			struct ceph_mds_request *req,
 			ceph_mds_request_wait_callback_t wait_func);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 499197d5cbbe..ab3682ef12dc 100644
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

