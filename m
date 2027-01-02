Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864629;
	b=5Z/avXmIpvn95Y90RaefKd0yHtdu+XEbBQm/E8N8nJKKUH49z66uLSQvVADEzOoSmw0u
	 qoc/WJBQUyor/IcYcWoMT5SRM2kDuIYHatsyBFzr9vz/7zI/g1FcmZSPdcmVUHw30+Hik
	 rwHsoya4cGb2A/EFx/aNZbiM/nQvbocKs1qyxqGa7XSiEJep0etEnT5LNAlwa3k2DvnUV
	 iNF5cc+O7ENM5lTolyg4j3jke0f6C6ojen13hy5XW9N20eeFUwQhiuYgCeA9wpqurXVk9
	 h1ySHAamO0SHori/FgTN5ljsBaEUGI0XKd8p9/3hYvVGviV45o5gzdjfJ6c/kIWGVAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864629;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JE4jjgevsrBsPiH5FzrKwqZsbDhyCLCi64kRsA7SNNk=;
	b=uTmWAtoD26nF6aWhs+/nfDvOOk2mPOEevxJrLJy6ypTUuYdu+lBlzQvkspbT49GjVCVe
	 sYd41BAWautjdb7YCHZqLakfcoRb+CQoYP4gKIDNYkDCprgwTMeQnYUayJVmgOvQw5WCX
	 k8HY4rudEtD7ny8cB17+pTeEyN9cQeRPiJfl6WEwxGdU4TNZp7Zq+Oqvij7EsDBRNzwwP
	 ZBKqd8M1xyoFQ//Rfx6bkvyezVKsATvi2nKQt0/SSFQH2GowXz/pipaPorKJHFLlTfk+7
	 Q3HUA/Oj2u51NVWNoSjVNYRtFrE/eiLS6Zh04ToSuBdj2czeLPde02Jooc2yDEjuMZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5Bul9py;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8210D606A683;
	Sat,  2 Jan 2027 04:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5Bul9py
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864629;
	b=3q3gTvULpc8kbWrqTqdXGUtW6WKG/nPfkHhV3jLJ67u2ZLJCnsJgQa4+6HXfiKBikRdr
	 XJ4RMbOUexc1WEv5yv+/j0eosayrp7+4FfHFHkelLAKNCcxDskh7fZsImBk42VHigag7h
	 8A8hMA51NJRCGxNeaJbl+F/GNu5eaH2zPD507JLLD/3S+6kWbgLhd02S/Qwpa9p6GzLMW
	 q5JtB3o98CozHSAPeAC9EwZDcROLHVbWHVNqZxLY1a0OO/hNJdsTbHwEca0PJaJRfVCvv
	 pewyiFISjDHH3N9LzVKPzcT7/E/eNjixN+mq9WjHkOtJV4hsgEmwBTRaPmbYRvO3GdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864629;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JE4jjgevsrBsPiH5FzrKwqZsbDhyCLCi64kRsA7SNNk=;
	b=PfDBIymDb46ZKiaw95eiFi+2tJA6aPcnE6s1u0qCFgqG0mj343mahYq+SnE9EPsfJOnX
	 8arUgF9v8wgM17m6+TQ+52QE+eV5gTuZoQaoC+Csl1udxQeXN7m3XjJgkVIxoHuZNcawT
	 o+NvaPumGRGKNUe0W6CrniVusksz/cB/KjzPozGmSFiHK8dlrFdTr+TmxFsHZZl9/GNVc
	 qis3n7F1cYupsLcqrPQbt3a+6jCq/KEYsTD0LijMWbhgaA4P0UlcfUCLtT5A+EReR5Ffw
	 1Bju0xmlPqN0DwgWQVIo55nL2B5xxdvXO06Wk79TxDaUnzUmZ4HyKG8U0v0/UqtTbrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C36781F000CA;
	Sat,  2 Jan 2027 04:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864629;
	bh=JE4jjgevsrBsPiH5FzrKwqZsbDhyCLCi64kRsA7SNNk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A5Bul9pykrsEoeaQqUax6mUu+lfrqiTkkcGCiP54fDWtxioObU+gM3/b5J84w5zPL
	 4w0yzpklZ1Y/S9x71U/AOr2yAWGQDY7+0UmtGxYkhnKc2f21PUk6KSgVV3+y+51cAp
	 tIM0VxBOR3kh2deVYFA4NfA7etZTqYADgogklAPrdJYMWgyzKdV1FA6qZBsbrvneQM
	 T2UXcU76g6JyF+gv4BWjt5TmNTNffVbSDUb4IN6pyicC3quZplhaYutEVOkXY63qlc
	 321v0tYCidUsG0wHsu/GHvG4BGdpWHHOwsMMbqn8Xu1Z/iyOWuYoq9ODoblRfYSSNr
	 gcGzbkj1wkCsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 507545945A;
	Sat,  2 Jan 2027 04:37:08 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 05:37:00 +0100
Subject: [PATCH v2 1/2] lsm: tell filesystems if d_instantiate() reads
 inode xattrs
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-ceph-security-xattr-wanted-v2-1-6c0a568374c3@clyso.com>
References: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
In-Reply-To: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
To: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Casey Schaufler <casey@schaufler-ca.com>, Ilya Dryomov <idryomov@gmail.com>, 
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org, 
 selinux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864626; l=6291;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=nccHvpfyQzNfHpgvd5xenQgn1WUNNDgkLya6GIuwIco=;
 b=4ZqgbJd/NU1d6g+60eI7+oHVtcBCWRgFw4IcmhC/CqUmf4TOOBUr2ChyzMeW4D1yXD0rdLreb
 2TRU4AidC/7AV4Ms+2c2Dn+Ze4USs84CDi7fhsqbjdE+yJVeRr0MPA2
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

SELinux and Smack read the label xattr of an inode in their
d_instantiate hook.  A network filesystem can't always serve that: ceph
calls d_splice_alias() while it handles a reply of the MDS, and a
getxattr that has to ask the MDS from there deadlocks.  So ceph has to
know whether an enabled LSM does this.

It takes a set inode->i_security for it today, but that only says that
some LSM has an inode blob.  blob_sizes.lbs_xattr_count doesn't answer it
either: it counts the xattrs that LSMs add to a new inode, and EVM, which
is always enabled if it is built in, and the BPF LSM set it without
reading an xattr in d_instantiate().

Add LSM_FLAG_INSTANTIATE_XATTR, which an LSM sets in its DEFINE_LSM(),
and security_d_instantiate_xattr(), which returns whether an enabled LSM
has it set.  Set it for SELinux and Smack, the only LSMs in the tree that
read xattrs there.  The BPF LSM has a d_instantiate hook too, but it is
not sleepable and bpf_get_dentry_xattr() is KF_SLEEPABLE, so a BPF
program can't read an xattr in it.

Suggested-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/lsm_hooks.h  |  2 ++
 include/linux/security.h   |  6 ++++++
 security/lsm.h             |  3 +++
 security/lsm_init.c        |  3 +++
 security/security.c        | 18 ++++++++++++++++++
 security/selinux/hooks.c   |  3 ++-
 security/smack/smack_lsm.c |  3 ++-
 7 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/include/linux/lsm_hooks.h b/include/linux/lsm_hooks.h
index 13621e9e233e..02f72479a1ab 100644
--- a/include/linux/lsm_hooks.h
+++ b/include/linux/lsm_hooks.h
@@ -146,6 +146,8 @@ extern void security_add_hooks(struct security_hook_list *hooks, int count,
 
 #define LSM_FLAG_LEGACY_MAJOR	BIT(0)
 #define LSM_FLAG_EXCLUSIVE	BIT(1)
+/* the LSM reads xattrs of the inode in its d_instantiate hook */
+#define LSM_FLAG_INSTANTIATE_XATTR	BIT(2)
 
 enum lsm_order {
 	LSM_ORDER_FIRST = -1,	/* This is only for capabilities. */
diff --git a/include/linux/security.h b/include/linux/security.h
index 40831fab5470..72c4e6187f25 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -573,6 +573,7 @@ int security_sem_semctl(struct kern_ipc_perm *sma, int cmd);
 int security_sem_semop(struct kern_ipc_perm *sma, struct sembuf *sops,
 			unsigned nsops, int alter);
 void security_d_instantiate(struct dentry *dentry, struct inode *inode);
+bool security_d_instantiate_xattr(void);
 int security_getselfattr(unsigned int attr, struct lsm_ctx __user *ctx,
 			 u32 __user *size, u32 flags);
 int security_setselfattr(unsigned int attr, struct lsm_ctx __user *ctx,
@@ -1568,6 +1569,11 @@ static inline void security_d_instantiate(struct dentry *dentry,
 					  struct inode *inode)
 { }
 
+static inline bool security_d_instantiate_xattr(void)
+{
+	return false;
+}
+
 static inline int security_getselfattr(unsigned int attr,
 				       struct lsm_ctx __user *ctx,
 				       size_t __user *size, u32 flags)
diff --git a/security/lsm.h b/security/lsm.h
index 32f808ad4335..655c95f8a97f 100644
--- a/security/lsm.h
+++ b/security/lsm.h
@@ -27,6 +27,9 @@ extern const struct lsm_id *lsm_idlist[];
 /* LSM blob configuration */
 extern struct lsm_blob_sizes blob_sizes;
 
+/* An enabled LSM has LSM_FLAG_INSTANTIATE_XATTR set */
+extern bool lsm_instantiate_xattr;
+
 /* LSM blob caches */
 extern struct kmem_cache *lsm_file_cache;
 extern struct kmem_cache *lsm_backing_file_cache;
diff --git a/security/lsm_init.c b/security/lsm_init.c
index 8d5ecea99c46..f194ebc65b4d 100644
--- a/security/lsm_init.c
+++ b/security/lsm_init.c
@@ -286,6 +286,9 @@ static void __init lsm_prepare(struct lsm_info *lsm)
 {
 	struct lsm_blob_sizes *blobs = lsm->blobs;
 
+	if (lsm->flags & LSM_FLAG_INSTANTIATE_XATTR)
+		lsm_instantiate_xattr = true;
+
 	if (!blobs)
 		return;
 
diff --git a/security/security.c b/security/security.c
index c50f833d55a6..40dc5e17630d 100644
--- a/security/security.c
+++ b/security/security.c
@@ -82,6 +82,8 @@ const struct lsm_id *lsm_idlist[MAX_LSM_COUNT];
 
 struct lsm_blob_sizes blob_sizes;
 
+bool lsm_instantiate_xattr __ro_after_init;
+
 struct kmem_cache *lsm_file_cache;
 struct kmem_cache *lsm_backing_file_cache;
 struct kmem_cache *lsm_inode_cache;
@@ -3792,6 +3794,22 @@ void security_d_instantiate(struct dentry *dentry, struct inode *inode)
 }
 EXPORT_SYMBOL(security_d_instantiate);
 
+/**
+ * security_d_instantiate_xattr() - Does d_instantiate() read inode xattrs?
+ *
+ * Tell whether an enabled LSM may read xattrs of the inode when it is called
+ * through security_d_instantiate().  A filesystem that can't serve a getxattr
+ * in the context it instantiates a dentry in can use this to find out whether
+ * it has to avoid that.
+ *
+ * Return: true if an enabled LSM reads inode xattrs there, false otherwise.
+ */
+bool security_d_instantiate_xattr(void)
+{
+	return lsm_instantiate_xattr;
+}
+EXPORT_SYMBOL_GPL(security_d_instantiate_xattr);
+
 /*
  * Please keep this in sync with it's counterpart in security/lsm_syscalls.c
  */
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 0ec1d1a0df78..05d1ccbd29ff 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -8105,7 +8105,8 @@ void selinux_complete_init(void)
    all processes and objects when they are created. */
 DEFINE_LSM(selinux) = {
 	.id = &selinux_lsmid,
-	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE,
+	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE |
+		 LSM_FLAG_INSTANTIATE_XATTR,
 	.enabled = &selinux_enabled_boot,
 	.blobs = &selinux_blob_sizes,
 	.init = selinux_init,
diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
index 3a4a33568297..442fc3851e00 100644
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -5411,7 +5411,8 @@ int __init smack_initcall(void)
  */
 DEFINE_LSM(smack) = {
 	.id = &smack_lsmid,
-	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE,
+	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE |
+		 LSM_FLAG_INSTANTIATE_XATTR,
 	.blobs = &smack_blob_sizes,
 	.init = smack_init,
 	.initcall_device = smack_initcall,

-- 
2.53.0


