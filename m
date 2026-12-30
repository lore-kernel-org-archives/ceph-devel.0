Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594539;
	b=eULk6kZcLb75+OGyUL2I4MEXPflaF+JB8FgPCqvP2HRRECD1cV9hKJZEFIvF29i9w8oT
	 3w9kv36D/x1bNtZRq3IaxNdnkLYSydoHiHj9uOB/lTdDkkrXOszywjF4F8moE0TspETJq
	 RyMKy/NoPNr6Qmlw3SqvcFFKyuwuD/MpkRex6uhHW2e+KDQ2BOGXJmGgqbsZSAblBFiIE
	 DQf4/CDVlVBb97eaDedqCLDGIu8H9J9zMpUfp9SOdIhAs+cgh5a4IYuOFIQiunagW8M/W
	 1rWAHhXnsBtx7xIT7pfLvezvbYEV9y2UBRY3hEBEn7Ba6cUnnN2QHT870nwALf7axfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594539;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=OWOb9htijAQkh4AiFgWTddr+/l9vxW/L9uRWIrMvA6Q=;
	b=RARUxHGrzvjev489pXm5t1KDStWsNKr8BJBJL0ZIXTxw/XZpXxJdUpvjgLOSnocvpQLu
	 g5qbY5+OXZ71gXJattFZxbSM+XjfgoKy6CHhEZGfoqcJzk5bbPUHJ25OfH44MgxAEFq9I
	 YK0AArxdvpBJK8+PbZLChFrDpDB3rUpCzpfSlu8SVob/2/3AE+KjSoNUMDTujgh/DuSNv
	 62KWEKqpiERaFBT1qASFBX6QiCwsz82TNEPgbC4cPMJhY2tc6dofh29PRCibayVdfEg8z
	 7o4wwrjvVos+kZHiHG2LlidujYJYopY5D5pcdiQuYDBP13t067nH7VLr0oUe6vdwudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C48606A31F;
	Wed, 30 Dec 2026 01:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jzXhN3fmlz3mXs;
	Wed, 30 Dec 2026 09:35:32 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2] ceph: invalidate fscache on writeback failure
Date: Wed, 30 Dec 2026 09:35:32 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
References: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Wed, 30 Dec 2026 09:35:32 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B345FE4.002 by FangMail milter!
X-FangMail-Envelope: 1798594532/4jzXhN3fmlz3mXs/6B345FE4.002/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798594532.6B345FE4.002
X-FangMail-Outinfo: 1798594532/6B345FE4.002/4jzXhN3fmlz3mXs/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798594534.6B345FE4.002.4jzXhN3fmlz3mXs@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B345FE4.002/4jzXhN3fmlz3mXs

Both ceph_submit_write() and write_folio_nounlock() copy dirty folios to
the local fscache via ceph_fscache_write_to_cache() before the OSD write
request completes.

If the OSD write subsequently fails (e.g., with -ENOSPC, -EIO, or
-ETIMEDOUT), the local fscache retains the unwritten data and continues
serving it on subsequent reads, even across page cache eviction or
close()/open(), while other clients read the old on-OSD contents.

Furthermore, if the file was closed and the write fails after the
fscache LRU timeout (10 seconds by default), the cookie transitions to
the quiescent state, where __fscache_invalidate() returns early without
invalidating the cache object.

Add a small helper, ceph_fscache_invalidate_writeback(), that acquires
a temporary cookie use around ceph_fscache_invalidate() (as
ceph_fscache_resize() does), and call it in the error paths of
writepages_finish() and write_folio_nounlock().

Fixes: 1702e7973410 ("ceph: add fscache writeback support")
Suggested-by: Peng Yong <ppyy@pubyun.com>
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
Changes in v2:
- Add ceph_fscache_invalidate_writeback() helper in fs/ceph/cache.c that
  acquires a temporary cookie use around ceph_fscache_invalidate(), so
  invalidation still takes effect when the file was closed and the cookie
  already became quiescent before writeback failed (found and tested by
  Xiubo Li).
- Drop Peng Yong's v1 Reviewed-by tag since ceph_fscache_use_cookie()
  changes the locking/sleep context.

 fs/ceph/addr.c  |  2 ++
 fs/ceph/cache.c | 15 +++++++++++++++
 fs/ceph/cache.h |  5 +++++
 3 files changed, 22 insertions(+)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 7ded6c7d5bc8..5e50aa3ef0f9 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1246,6 +1246,7 @@ static int write_folio_nounlock(struct folio *folio,
 		doutc(cl, "%llx.%llx setting mapping error %d %p\n",
 		      ceph_vinop(inode), err, folio);
 		mapping_set_error(&inode->i_data, err);
+		ceph_fscache_invalidate_writeback(inode);
 		wbc->pages_skipped++;
 	} else {
 		doutc(cl, "%llx.%llx cleaned page %p\n",
@@ -1297,6 +1298,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 	if (rc < 0) {
 		mapping_set_error(mapping, rc);
 		ceph_set_error_write(ci);
+		ceph_fscache_invalidate_writeback(inode);
 		if (rc == -EBLOCKLISTED)
 			fsc->blocklisted = true;
 	} else {
diff --git a/fs/ceph/cache.c b/fs/ceph/cache.c
index 289615e58196..4c294ad1481e 100644
--- a/fs/ceph/cache.c
+++ b/fs/ceph/cache.c
@@ -85,6 +85,21 @@ void ceph_fscache_invalidate(struct inode *inode, bool dio_write)
 			   dio_write ? FSCACHE_INVAL_DIO_WRITE : 0);
 }
 
+/*
+ * Invalidate the fscache cookie even if it has already become quiescent
+ * (e.g. after close() while writeback was still in flight).
+ */
+void ceph_fscache_invalidate_writeback(struct inode *inode)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
+
+	if (ceph_fscache_cookie(ci)) {
+		ceph_fscache_use_cookie(inode, true);
+		ceph_fscache_invalidate(inode, false);
+		ceph_fscache_unuse_cookie(inode, true);
+	}
+}
+
 int ceph_fscache_register_fs(struct ceph_fs_client* fsc, struct fs_context *fc)
 {
 	const struct ceph_fsid *fsid = &fsc->client->fsid;
diff --git a/fs/ceph/cache.h b/fs/ceph/cache.h
index 892b18c31741..45334dbbcb6a 100644
--- a/fs/ceph/cache.h
+++ b/fs/ceph/cache.h
@@ -25,6 +25,7 @@ void ceph_fscache_unuse_cookie(struct inode *inode, bool update);
 
 void ceph_fscache_update(struct inode *inode);
 void ceph_fscache_invalidate(struct inode *inode, bool dio_write);
+void ceph_fscache_invalidate_writeback(struct inode *inode);
 
 static inline struct fscache_cookie *ceph_fscache_cookie(struct ceph_inode_info *ci)
 {
@@ -91,6 +92,10 @@ static inline void ceph_fscache_invalidate(struct inode *inode, bool dio_write)
 {
 }
 
+static inline void ceph_fscache_invalidate_writeback(struct inode *inode)
+{
+}
+
 static inline struct fscache_cookie *ceph_fscache_cookie(struct ceph_inode_info *ci)
 {
 	return NULL;
-- 
2.48.1

