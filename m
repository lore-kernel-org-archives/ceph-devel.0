Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526823;
	b=q47rY1BzHryCqFWROXRx1yeLFH1A1z4xFiXnLH8KukOHg1OBFj+BYBitDA0NTd2GGUbg
	 TDIQPwbPU6vfjZySi9F8tDNtZGVMqMp7SG5Zvbh0+ju47cj1+7upUL2+aEpLdii6zE3nI
	 vG7c9pt/0MuLeCLEn+hB4WvqlItBUwHFP7e7pQPg11Y4ls/2LoqSANYVKPq1zZplajoj9
	 Qo97IT+Ni2fPcnL0m9UBuFP9gqr5msSmLXswaWCC8Ekgf/KUU82h3/fP1xhbhU8I4DwcP
	 06sK3nqLVgjSm4oukSonelD2PK9DYdcCZ3KxvwRX7GjHT6EcWAiW+/s5o6VsjbTK0fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
	b=AUMu5aDXn2vLIAAupO/aazY9c8hPUWPH/GbrEPfxrFL7H2r3y9K4auD/jhGvUGhpjDlL
	 WWxu8PZZHbEhDCJY5cO6jgJTl++WWWkSRCPEsG6Ao9ZDFDsFRA2x1BsMBrIs/wwDrX5U+
	 BXVH53Xj0u/6299lbFM4viH8ks1bpQZN8/AbG4KpIwG3jNxcZ++D6yaWbcDfESI0ELBiK
	 kBzfogHKCI02+qjoCMW+pwaNhtxiqo70eb5Crdys01NQ4k1cCfGBg3+204QYj16joJLg6
	 +fcxqsoiytd/pfcFXpXgRRPioYSyWX+Rspd1UbE0OTJkvC+8kmxRIM+uQY3xqjsloDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Ze/282dR";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C74606BDD4
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C74606BDD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ze/282dR
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so658704f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526822; x=1798131622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
        b=Ze/282dRe2hZQQV3HDotNkKxWSx0ztSy4gN42m0HMaZB01oFQOc98G+YExZuoYH4Hp
         45dPufgkZ+MhYvpXqUjU01SdgYFE1W0vsLwcT3hvtZ3UwDkbI8w08V1VSb+1X4M+4Dmv
         wai4wLY2K+Xcv2/C+9lvPj1TbAJlWOfq8woHTj0lvrC5KSL5cbg7V4ZuLBNiYciwQ6ao
         exOYA9W8Li6nAY07U/RWY7CcbgdWL13V2CJrYR89z7GRPAHguFhaBlYSjicoEJNG3EPd
         gyzYtmoXUq2D6BpHIVH4rhW7tawJFBQosqIUk0gW+oQm6r0tU2Az12enshaioCZB0+S4
         Azwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526822; x=1798131622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
        b=XgN4yFHmuKa4vkMt77EiWABoMbLsVUdyoxbbLUZ6pTjF+IHOMn2kxNbS3jF1RoP6Cn
         D+X85nipcnXt6IcXJOiVSPT5dsMPUHA9qhbSa1GzFBTOTBSjpIPH7oHOn7aoOga4d6ES
         8EI7J94Hv/gOQK0qy7YzjTDwLI5+RT1f+khDUPhlOOPw1xsmCtgDWGRbuuY7lDe3svWw
         OKGnXOoUKrK7o5iJGbMG83ix/+tkmETgvn4vq8usVJf5Qt+rWAwz2iuWeP9pAQ6L/5KH
         FJ5SMxXK0/taagFcm/dDsI04gPOc4Jl1+Zlqs5ho/OgDBoypFff+HwDXgF9ZtTxwUH5n
         IAsg==
X-Forwarded-Encrypted: i=1; AL+hErESeNpV1x5HsUswf+zSd7J1FKwIxHeEOOFp4XKkA+AA/aRkntdwDMMl1frgbM5uZOHQJkSvNM+HAGLh@vger.kernel.org
X-Gm-Message-State: AB4q+uHrX414IIGrZDOxigu0s0Jw9VGUAs+r4lJ9JYMPk2EB9EVrNZ+M
	U+NpTJR0ipuE3fB/2pelpBIUnUQxo+XfagkAKFrrEy1zRfKEgfU1BbJZXaH2HAYGw6Q=
X-Gm-Gg: AZFdTZehzlSx727xG/eLB1uHIe9GdwDEcEnd/MTpYoJ8nPyKGZPbIVPCzDqKLfp50iy
	VJ2ba7SdSbF6ajJjo7pbiO/L3reb31tSq2Vf6PwE2V0JIk/tLR2vAnu7Ia5mMhjTAY4xXgOcnUd
	5QZNHEpqBZVtQYHoaHXmjSQ3nScUyf+W9s8M8fjkJnoKBSH3FVRQD3rMtUdwzGLw3DChruhJVkY
	CwmQS+6meC/HjCKBY9BRhw7mjN+niLHvDk1ayAbypUKieMJT+zk9lh91VM6K0m4KcYc8MC/Cn7H
	duUadEUn8dXk5Wh6kkloawumbi+CaE1yI/M3cjuFB7vndkpUITCVN9xkBK2BBCzMzGGVrHL82us
	geixhMLHN17/x5KOfeVba0GXOmjfgoRKIOmkUK8kT9FkE1oESuVbspsoOTCMnkeXzsnj3hB0YPi
	bwFF1qP4KhdnNmcbK32eyHrXmYj2TWnKVY6AKJeWFSag/3iNfrJrxfTQ1nvDvMo4/HpJt8tEbgL
	A6tUTxn9PmYlv2321q426vDV0FflQZqVvoLAHKvP9kIzOY8iIOuXWpeSNXRT2QsTFJkXNRitMUD
	VhTTNKPcVn1IqFRw6w0fKdZJMwqLdFsydAORPQCdSSoIc4r5tRjOp+zUHzAnGDTIeUtJJuoC5eE
	Vj/Ti5cNU+Vj+Xs+eeNpwEQokyu3BxkcX9HxvrQfFAH+So/412OKu
X-Received: by 2002:a5d:5958:0:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4ec1e70a041mr3511710f8f.17.1797526821629;
        Thu, 17 Dec 2026 09:00:21 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:21 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 21/43] ceph: don't wait for an async create under mdsc->mutex
Date: Thu, 17 Dec 2026 17:59:33 +0100
Message-ID: <20261217165956.2732454-22-max.kellermann@ionos.com>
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
once.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c       | 16 +++++++--------
 fs/ceph/mds_client.c | 46 ++++++++++++++++++++++++++++----------------
 fs/ceph/mds_client.h |  4 ++++
 fs/ceph/super.h      |  2 --
 4 files changed, 40 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 941cb3717de0..8823f256da93 100644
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
@@ -931,9 +931,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			}
 			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
 
-			spin_lock(&dentry->d_lock);
-			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-			spin_unlock(&dentry->d_lock);
+			set_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
 
 			err = ceph_mdsc_submit_request(mdsc, dir, req);
 			if (!err) {
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b93de80c6e21..025dc7e812b9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3767,7 +3767,7 @@ static void move_async_create_auth_cap(struct inode *inode,
 
 	spin_lock(&ci->i_ceph_lock);
 	cap = ci->i_auth_cap;
-	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	if (cap && test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
 	    mds != cap->mds) {
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
@@ -3803,6 +3803,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	int err = 0;
 	bool random;
 
+	/* ceph_mdsc_resend_async_create() must not send it again */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_err || test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags))
 			__unregister_request(mdsc, req);
@@ -3942,27 +3945,23 @@ static void __do_request(struct ceph_mds_client *mdsc,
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
@@ -3979,6 +3978,19 @@ static void __do_request(struct ceph_mds_client *mdsc,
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
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 06ca11b57a3c..9d0832f6b5b4 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -362,6 +362,8 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_ASYNC_PUBLISHING	(11) /* async create not linked yet */
+#define CEPH_MDS_R_ASYNC_RESEND		(12) /* resend once it is linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
@@ -651,6 +653,8 @@ ceph_mdsc_create_request(struct ceph_mds_client *mdsc, int op, int mode);
 extern int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc,
 				    struct inode *dir,
 				    struct ceph_mds_request *req);
+extern void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+					  struct ceph_mds_request *req);
 int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 			struct ceph_mds_request *req,
 			ceph_mds_request_wait_callback_t wait_func);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..1754da0a07a0 100644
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

