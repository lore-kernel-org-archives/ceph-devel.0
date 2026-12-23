Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984699;
	b=ID4BtdXEtyRdZKfHt1vxx9+XMs1DtQty/c/lTfrqdOCYbcAMkxZF3/DjIDvc7Vyez6EU
	 6EopdigYV4r1mpRHFvq6UXbUtJ8seBgn0wRQ/hbRQdjlQgM5GCAs0683GBaWavt3SJMB5
	 BgRR58Qm6DErrYaJB3CwGj6NFdQu6k6NMchipzg2e7+jqelJCqKTsO9NfdWE6CMk/xggM
	 sdxw76GZdYoIlv1+EHZ1AhP0BCX2v+9Tm0MsBcV8UH/iEhmagesWIWu1RAGKnUhiPwJrA
	 yssMKjk+egVZKQaLmCw7iw3ROxeWZ3RAYTSlPHy054WCobFPkj5Wmjjpjn14KqhR3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kwCep5ULCgXiMBBG5ft6jvVfuOl32FKL71axHqqMZPE=;
	b=NfO+lMyIWEIJJgAFTlC7AlTY4NSMcXkaL1eocZLefCXIHhFOxZUPMy7CwZ89vSRx4CYG
	 lC+ckvU6mNpuukxMiAXL/i6h8shHl9tVBgo+ClxqUz0MoVAoNhEhjlX4fqiOVSJwke1N4
	 OoFBhewae1J1jYrb0hD4qtWkRqFIIlvnKyhezbf7UAYNK3gN3TEc0RSiRA7k6pH211uyo
	 0WgOLH7t2+pp3+cuwifTrtaS0x7hsrgVzmuhYwvNSFB6fuX3Pm/HgT0t2JczhrYUJWKLb
	 LfvySqBeRJkGCIR79ZVl6XrMQcXF8QXNTxwdvFgk41Gd9QhuQE/zG9ins3vQvmDqSvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuCtTRc2;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD66606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 00:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuCtTRc2
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1619517eec.1
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984698; x=1798589498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kwCep5ULCgXiMBBG5ft6jvVfuOl32FKL71axHqqMZPE=;
        b=WuCtTRc2Ia0/qllmdV+K5B80GAZ6KXBlGnCD4zJUxn4rNNwVFsmPc40vfOi0fmpjAg
         j94Q7B9DH+IRIBx0Uc9UVYBY8KLr/x++KwnqDoKVmAl+Xd4w3woiUhru/T9q2AuGGUOB
         cHKbTc6T5UBJeRLPeoHu1lTz4Rb6btvq8TOUwrMqhZPPb/41bizUexUR1FI6cTK0cdiy
         MX8opngTGE8ALlct+M6sZNFofyDjaLkg58rc6uFwBw/7EnMqP00pPQdHiPgtyJBQJByN
         1hIvp+81sitevYvtcgUAUkzQnARAGQp3s0QLOX4NMoPe7ue0vXjiRc4wiGJnza2YUFqQ
         cVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984698; x=1798589498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwCep5ULCgXiMBBG5ft6jvVfuOl32FKL71axHqqMZPE=;
        b=LPacy5uoU/a0IafJ6dhdDcoyEp73M8twLgkcPq5gmzGuiPGPfDrtyt6hZa9E0gKLS7
         mHfO83SWKk9nodJ3ocV16R+MljQzlF/gEQd7X48OVPuhck+emcf3GeP6qAfqIc8dyPSl
         FtJQ+ND7XXQn3zKrlgpe5JkPEiaSlbTN8DWTw9uqoANEapdBMiTxVHi2SM5+VrKLQMgx
         bjqIzFotJmlK59ooiYE4VYIUvWzdYa2+L+LchhvzYgYuhv+54zGcP8FfGWbIgynWBXAe
         pHGaJsZd9YJzw8cBaVQ23Bsl+c7YsF4nmRixhP/rAEueFKvTmfv/WoeyggDGbICR6OE5
         WlyQ==
X-Forwarded-Encrypted: i=1; AL+hErFBB/ADXlsDsRY7umzde88JFu5zEDANovTVHPhTuOUWgWTtxHBFxbYG0CviEHqYSgNqiuvNcX1o3cc2@vger.kernel.org
X-Gm-Message-State: AB4q+uFKzu6/bN+7AWv+EIvKaqh9YUtNUJ6qvQANRfR/mQNB+J5mWJ2i
	kBb6Ow6W4S5cxUzmKfXjh2vQzpZY1NLwJatVLUAM7hSLYS8m20KKyXoz
X-Gm-Gg: AZFdTZfN0MDGg0crI/WhHcSeVxgS+Iq5aGhZTkCrthZobn0fGaldSq1TnbRdAHARILK
	qQFB/ztsjpp2cZTgvrmtWtujWcEglThjin4FDgOfWAlH+qBNMpVPGi/lWTvAnzyUhOxLyHkKMC+
	lcVKbBt9fHgF1YyQwqeaEbvflivHbevy3vznfL0zYjP2dDg9dXf09/ZDIVKJD0Qw8HeMxl7QhEC
	ELFqkrlziWi+DdFBvL2vsMI3EEcYjNv7hZE38tq+Kw3Y6Tzz65Nz27i6lTpoE58CIl1wyXZrOjG
	QKiSsaVq4YaLB0JBl1sXyjZi/gqlxcflKnZUNLvo6JjQS4zLdsoIeKSkPMPxBwHjoNRy/PFY0oL
	PYwkU65QhdQy/01uHKDq2bKA/TGmr1X9HTDRXAKyzZjthAURjYEWvZUsgwBwm5cWR7vqgjEi9lp
	ffFgkhY/sH9PvuhPS27ySTz5UXefJhwq4Sg90CBiC2WkZkNlIhdBdxQg62r+PnyEyUvy+CIzVKp
	L9gsxC6zL81cK1e2Wt7mepT7dfLXTKbWx/FKci5bicEz4wLYWYVgs9z1FpQ7CbrDs+8umHQL053
	lno+HrOKHtOQpIFzYNVNmwIYRUZuSK+btdEUeLYgWKRDmSY3lrWI5n2359/41D8P3aiyYUfkrIM
	=
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr5126384eec.15.1797984698274;
        Tue, 22 Dec 2026 16:11:38 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm2609547eec.23.2026.12.22.16.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:11:37 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ceph: use actual encoded lock counts in reconnect_caps_cb()
Date: Wed, 23 Dec 2026 08:11:34 +0800
Message-ID: <20261223001134.1210947-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

reconnect_caps_cb() calls ceph_count_locks() to count an inode's fcntl
and flock locks, allocates a ceph_filelock array of that size, and then
calls ceph_encode_locks_to_buffer() to populate it.  ctx->flc_lock is
acquired and released separately in the count and encode steps, so a
concurrent fcntl(F_UNLCK) or close() can remove locks in between.

Growth is handled via -ENOSPC and retrying from encode_again, but a
shrink is not: ceph_encode_locks_to_buffer() writes fewer records and
returns 0, while struct_len and ceph_locks_to_pagelist() still use the
stale counted totals.  Because the buffer is allocated uninitialized
with kmalloc_objs(), the trailing slots transmit uninitialized kernel
heap memory to the MDS as lock records.  If the fcntl list shrank,
ceph_locks_to_pagelist() also reads the flock section starting at the
stale fcntl offset, misclassifying flock records as fcntl locks.

Zero-allocate the lock buffer with kzalloc_objs(), return the actual
per-class counts filled by ceph_encode_locks_to_buffer(), and update
num_fcntl_locks and num_flock_locks before computing struct_len and
copying into the pagelist.

Verified on v7.4-rc5+ (d14d00a5fea1) against a Ceph cluster during MDS
failover while releasing POSIX locks concurrently with reconnect.  A
diagnostic check at the send point saw fewer records filled than
counted before this patch (e.g. 49983 filled vs 49996 counted).  With
the fix applied, repeated failover runs in the same setup completed
and every released range could be locked again afterwards.  Also
compile-tested on ceph-client testing (52117d176e39) with KASAN and
W=1 -Werror.

Fixes: 39be95e9c8c0 ("ceph: ceph_pagelist_append might sleep while atomic")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/locks.c      | 11 ++++++++++-
 fs/ceph/mds_client.c | 15 +++++++++++++--
 fs/ceph/super.h      |  3 ++-
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/locks.c b/fs/ceph/locks.c
index 4ddf38d..cea54a0 100644
--- a/fs/ceph/locks.c
+++ b/fs/ceph/locks.c
@@ -484,10 +484,15 @@ static int lock_to_ceph_filelock(struct inode *inode,
  * Encode the flock and fcntl locks for the given inode into the ceph_filelock
  * array. Must be called with inode->i_lock already held.
  * If we encounter more of a specific lock type than expected, return -ENOSPC.
+ *
+ * The lock lists are not held between the caller's count and this fill, so
+ * fewer records than counted may be encoded.  The per-class counts actually
+ * encoded are returned via @filled_fcntl and @filled_flock on success.
  */
 int ceph_encode_locks_to_buffer(struct inode *inode,
 				struct ceph_filelock *flocks,
-				int num_fcntl_locks, int num_flock_locks)
+				int num_fcntl_locks, int num_flock_locks,
+				int *filled_fcntl, int *filled_flock)
 {
 	struct file_lock *lock;
 	struct file_lock_context *ctx = locks_inode_context(inode);
@@ -500,6 +505,8 @@ int ceph_encode_locks_to_buffer(struct inode *inode,
 	doutc(cl, "encoding %d flock and %d fcntl locks\n", num_flock_locks,
 	      num_fcntl_locks);
 
+	*filled_fcntl = 0;
+	*filled_flock = 0;
 	if (!ctx)
 		return 0;
 
@@ -527,6 +534,8 @@ int ceph_encode_locks_to_buffer(struct inode *inode,
 		++l;
 	}
 fail:
+	*filled_fcntl = seen_fcntl;
+	*filled_flock = seen_flock;
 	spin_unlock(&ctx->flc_lock);
 	return err;
 }
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208ac..8aabc51 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5107,6 +5107,7 @@ static int reconnect_caps_cb(struct inode *inode, int mds, void *arg)
 
 	if (recon_state->msg_version >= 2) {
 		int num_fcntl_locks, num_flock_locks;
+		int filled_fcntl, filled_flock;
 		struct ceph_filelock *flocks = NULL;
 		size_t struct_len, total_len = sizeof(u64);
 		u8 struct_v = 0;
@@ -5119,7 +5120,7 @@ static int reconnect_caps_cb(struct inode *inode, int mds, void *arg)
 			num_flock_locks = 0;
 		}
 		if (num_fcntl_locks + num_flock_locks > 0) {
-			flocks = kmalloc_objs(struct ceph_filelock,
+			flocks = kzalloc_objs(struct ceph_filelock,
 					      num_fcntl_locks + num_flock_locks,
 					      GFP_NOFS);
 			if (!flocks) {
@@ -5128,7 +5129,9 @@ static int reconnect_caps_cb(struct inode *inode, int mds, void *arg)
 			}
 			err = ceph_encode_locks_to_buffer(inode, flocks,
 							  num_fcntl_locks,
-							  num_flock_locks);
+							  num_flock_locks,
+							  &filled_fcntl,
+							  &filled_flock);
 			if (err) {
 				kfree(flocks);
 				flocks = NULL;
@@ -5136,6 +5139,14 @@ static int reconnect_caps_cb(struct inode *inode, int mds, void *arg)
 					goto encode_again;
 				goto out_err;
 			}
+			/*
+			 * A concurrent unlock or close may have removed locks
+			 * after ceph_count_locks().  Only the encoded records
+			 * are valid, and flock records start right after the
+			 * encoded fcntl records.
+			 */
+			num_fcntl_locks = filled_fcntl;
+			num_flock_locks = filled_flock;
 		} else {
 			kfree(flocks);
 			flocks = NULL;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af..89bbc9e 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1576,7 +1576,8 @@ extern void ceph_count_locks(struct inode *inode, int *p_num, int *f_num);
 extern int ceph_encode_locks_to_buffer(struct inode *inode,
 				       struct ceph_filelock *flocks,
 				       int num_fcntl_locks,
-				       int num_flock_locks);
+				       int num_flock_locks,
+				       int *filled_fcntl, int *filled_flock);
 extern int ceph_locks_to_pagelist(struct ceph_filelock *flocks,
 				  struct ceph_pagelist *pagelist,
 				  int num_fcntl_locks, int num_flock_locks);

base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

