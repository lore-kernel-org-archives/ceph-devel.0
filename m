Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984713;
	b=U9Fuq7iXbzh0yFLXD8ZMoLFVofpJ9ax7TgjiBmEWxFUunLjRRkmV6ExMLvbuPQ4cT1GB
	 a9evBhYZfNG8PMqPH+LX8QmJVcU/jMXvH972MWjd9/3E541T0Ckl2K96YB9dF+aKzuWO8
	 fUQI0taN+Uo3CQoFIIJznf9V9u+IgI8sWiMKR6RfjsKCzsbMMR0kV5ICF/sXQP4epUuxl
	 jfkkabwXH0LZaZWWcC6V1cZt+SwoN7gPVNZCa1pw5Q+svULqEzfv/RQe1sB14I2EvDs1/
	 GZV91Yn8AxnMudaqaASTxrhyWUeXPwDOSe2q/3d5ZKUOG4UYYhkJIYLE1viYYgDhybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q3ERKoqEj5r42IcEoADuFJwOdtMTcgID0XsU6dzi+pw=;
	b=WxZ460KD8KRGLDOhK2YvUoy6dvsB7uLV/eVICoyhs2CVp253MFefkzj1BNha/hw1HwKw
	 GmibIwUP0aQSR5/KqwiEhfwYLaYs2lnhDyV1Dnr/vUQnIDx5oPjEOKcrVGKvCLDsYm+GS
	 cvaulAo0NCSLZQd6kbxy3Unr8Jah5eHhfAoZZHKV0B28+FaE0i5nqhIPNXfmRwBd9zkuF
	 o1YZe7czMSr3+0R2tAAyzIO+RLGFAYgvcGxUlpq27wmjzYqqvWi84jyTMl5LClhFb/icb
	 tCe1Lrg/T8rkz72dPeSZcP6/LMuJRqNhv+BSvUdJ6dx3RTcUAAs/hBiaOKutHR0tWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwpTwPNP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05512606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 00:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05512606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwpTwPNP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3061897eec.0
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984712; x=1798589512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q3ERKoqEj5r42IcEoADuFJwOdtMTcgID0XsU6dzi+pw=;
        b=SwpTwPNPnX8M1u0qfTYv+oTWRmourdm/TesJqbA4fJrqHE209FYjCU8NNyTxRDcj/a
         dmxc/ohAIOru0BDSAXAgIJiBvBaRmIicFBvietM397mq6edczpclHE/k9M+kVoGKwNng
         85zZiaImX/q8wefe6onPcbYZF5qmjV5W2MKnLBGfSi2f3+idtcmU6lNKul3tynk0jAHt
         7OnTTjToQ/P+CfmSqY7+Su9rxkFcwiSkIjSC3r+1lC7CrmIaT1Lp4VVorIrJuPfYl+Mp
         0h0se1kuh6/ca4H/pRAlJEKWUVgu/fo5tn/3FkVIjVxUW40ssERekW8vdu6/cptjDDaV
         NpJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984712; x=1798589512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3ERKoqEj5r42IcEoADuFJwOdtMTcgID0XsU6dzi+pw=;
        b=ymtOJ2Gl+GUEsgqgGo9lYNlEpr5Hob1BLvnwEEAYEaScpe20R+iSgu/XqmyP9BofJa
         dv5Tg0dZra0MpmE84FXqO73d18T3WOgybtckLbgi6mWxCnPfkALaZ0TB4lYe8EAamEuF
         5yTW8kr+HL5W+CqlrR/RBwSoUF36UQhyGPQKycPvF45icxFTaq1UH6hx+SRtYcRHa2Sk
         FUaidKUyf+4DmSSKWe+2o7w/6Yu/ObQGtbBu7GhbqOvnkU9y3Y1k90KKtoBQPnuRWyH2
         VXos5vSwzCWBjYQZwaOrPWoT8J+Ds4ijLO08veLn+gYQdYqru5qhOZW7RM3adFqGaS0h
         1Igg==
X-Forwarded-Encrypted: i=1; AL+hErFxfzlPbqkuDUHL3YdQ/Xo5HZ4LVzpol9Detmo8wni+MVlw7ih0L7kkuzdcSIWKfCJKoToKKnEN3d1D@vger.kernel.org
X-Gm-Message-State: AB4q+uEnTUGkPMDpaQGuxf7COvmadDk/QMmGBE1Py1Ylbx7AOLit/rsN
	jyRlUR0J7qqockF5jZC3SXHQxsy0M2t11vjXD9AwmDtp559xre4gz8G4
X-Gm-Gg: AZFdTZdVUfh9kIVykZfMGraetI239wedpLzPuXEUUwgC7CLl5jYpRau0zoiSdD535jd
	xqdLRhS8e0HgreRtBKKc9qIPZ4oFDEOALCRmowlBKzhdypYpsE6I9cgW9cxFfjEZiSoaf7I8T5m
	184zNsNH/nHY7wskQhp8y9Ah4iwc4HvBwIQ9O305RNhe3KSmoVAWgCXaMFS0aO0WyZAYe+jIRxc
	rANg6AV2+CuQZndEoZypklI8WHvY+U6WWR8hwtvbDvof9j4Y03MNO7g6r3tQOPi/ugWiC2FfVwh
	CpctDEmOZt7SB7p5YKEpQqEWeK5Jg0/7oaI6ZAP1kQSFMAQteRJZ9Sihnhdyx5n+grceiHzIRXV
	79DD/Tps2XA+cqNf3yH5zLjgmTcl0HO0kHlylxuPbAtFJePStVOO8XyrEtmZAz0w1weJ2Q5Clv7
	nkPZfgtEWBbllELkNvMGojDmtFvmTo5Yhx9fVCvtR1OVTOKmihCsqrbdOsZh8fFxPY6HcXINsEA
	0DN7XzXiWEp7bXF8cc4g7nhaOENJwK2U+WU7xb+f4lWi110e87+Eb5h6QBOV1hbKLum3yyGZqI1
	TFKeIMhhO3iCiIc/dC+da8+1sYYKnaPKy6KJeYePqTolPfB0TccJhqBq/ni9Os8P4P1nFSxyApo
	=
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr4785173eec.12.1797984712142;
        Tue, 22 Dec 2026 16:11:52 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm31015139eec.4.2026.12.22.16.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:11:51 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ceph: validate file layout from MDS replies and cap grants
Date: Wed, 23 Dec 2026 08:11:48 +0800
Message-ID: <20261223001148.1211325-1-zong.carry@gmail.com>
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

handle_cap_grant() and ceph_fill_inode() decode the wire legacy file
layout directly into ci->i_layout via ceph_file_layout_from_legacy()
without validating it for regular files.

A malformed MDS reply or cap message can overwrite a regular file's
layout with invalid striping parameters or an all-zero layout, which
ceph_file_layout_from_legacy() maps to pool_id = -1 with zero
stripe_unit, stripe_count, and object_size while clearing
CEPH_I_POOL_PERM_BIT.  On subsequent I/O, ceph_pool_perm_check() passes
pool == -1 (CEPH_NOPOOL) to __ceph_pool_perm_get() ->
ceph_osdc_alloc_messages(), triggering
WARN_ON(ceph_oloc_empty(&req->r_base_oloc)) for both rd_req and wr_req
before submitting OSD probes against an invalid pool.  If the layout
carries a non-negative pool_id (or the mount uses -o nopoolperm) with a
zero stripe_unit, zero stripe_count, or object_size < stripe_unit,
ceph_calc_file_object_mapping() divides by zero.

Observed on v7.4-rc7+ (0c96cc29d540) when a malformed CEPH_CAP_OP_GRANT
message carried an all-zero layout for a regular file:

  WARNING: net/ceph/osd_client.c:592 at __ceph_osdc_alloc_messages+0x579/0x670
  Call Trace:
   ceph_pool_perm_check+0xeef/0x1bd0
   __ceph_get_caps+0x102/0xe10
   ceph_filemap_fault+0x348/0x8d0
   __do_fault+0x10e/0x2e0
   __handle_mm_fault+0x1a13/0x37a0

Decode incoming layouts into a local struct ceph_file_layout first and
require ceph_file_layout_is_valid(&layout) && layout.pool_id >= 0 for
regular files, leaving non-regular inodes such as directories
unaffected.  In ceph_fill_inode(), reject an invalid layout on a new
regular inode (I_NEW) with -EIO, ignore invalid layout updates on
existing regular inodes so the previous valid layout and pool_ns are
preserved, derive inode->i_blkbits from the validated
ci->i_layout.stripe_unit (clamped to avoid shifting 1 << 31 in
i_blocksize()), and initialize ci->i_layout with pool_id = -1 in
ceph_alloc_inode().  Similarly ignore invalid layout updates for
regular inodes in handle_cap_grant(), and reject pool < 0 with -EIO in
ceph_pool_perm_check().

Compile-tested on ceph-client testing (52117d176e39) and v7.4-rc5+
(d14d00a5fea1) with KASAN and W=1 -Werror; the fix itself was not
runtime-tested.

Fixes: 355da1eb7a1f ("ceph: inode operations")
Fixes: a8599bd821d0 ("ceph: capability management")
Fixes: 10183a69551f ("ceph: check OSD caps before read/write")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
The ceph_alloc_inode() hunk overlaps with "ceph: initialize the stats
and layout of a new inode" (Xiubo Li, 2026-12-20, not yet applied),
which sets the same i_layout fields.  Whichever lands second can drop
that hunk; I can rebase on top of that series if preferred.

Link: https://lore.kernel.org/r/20261220-ceph-fragtree-leaf-v1-5-4e07e45bd766@clyso.com

 fs/ceph/addr.c  |  2 ++
 fs/ceph/caps.c  | 44 +++++++++++++++++++++---------
 fs/ceph/inode.c | 72 ++++++++++++++++++++++++++++++++++++-------------
 3 files changed, 88 insertions(+), 30 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..b1a851291396 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -3457,6 +3457,8 @@ int ceph_pool_perm_check(struct inode *inode, int need)
 	pool = ci->i_layout.pool_id;
 	spin_unlock(&ci->i_ceph_lock);
 check:
+	if (pool < 0)
+		return -EIO;
 	if (flags & CEPH_I_POOL_PERM) {
 		if ((need & CEPH_CAP_FILE_RD) && !(flags & CEPH_I_POOL_RD)) {
 			doutc(cl, "pool %lld no read perm\n", pool);
diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..da417d32f54a 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4021,19 +4021,39 @@ static void handle_cap_grant(struct inode *inode,
 
 	if (newcaps & (CEPH_CAP_ANY_FILE_RD | CEPH_CAP_ANY_FILE_WR)) {
 		/* file layout may have changed */
-		s64 old_pool = ci->i_layout.pool_id;
-		struct ceph_string *old_ns;
+		struct ceph_file_layout layout;
 
-		ceph_file_layout_from_legacy(&ci->i_layout, &grant->layout);
-		old_ns = rcu_dereference_protected(ci->i_layout.pool_ns,
-					lockdep_is_held(&ci->i_ceph_lock));
-		rcu_assign_pointer(ci->i_layout.pool_ns, extra_info->pool_ns);
-
-		if (ci->i_layout.pool_id != old_pool ||
-		    extra_info->pool_ns != old_ns)
-			clear_bit(CEPH_I_POOL_PERM_BIT, &ci->i_ceph_flags);
-
-		extra_info->pool_ns = old_ns;
+		ceph_file_layout_from_legacy(&layout, &grant->layout);
+		if (S_ISREG(inode->i_mode) &&
+		    (!ceph_file_layout_is_valid(&layout) ||
+		     layout.pool_id < 0)) {
+			pr_warn_ratelimited_client(cl,
+						   "ignoring invalid file layout on %llx.%llx (su=%u sc=%u os=%u pool=%lld)\n",
+						   ceph_vinop(inode),
+						   layout.stripe_unit,
+						   layout.stripe_count,
+						   layout.object_size,
+						   layout.pool_id);
+		} else {
+			s64 old_pool = ci->i_layout.pool_id;
+			struct ceph_string *old_ns;
+
+			ci->i_layout.stripe_unit = layout.stripe_unit;
+			ci->i_layout.stripe_count = layout.stripe_count;
+			ci->i_layout.object_size = layout.object_size;
+			ci->i_layout.pool_id = layout.pool_id;
+			old_ns = rcu_dereference_protected(ci->i_layout.pool_ns,
+							   lockdep_is_held(&ci->i_ceph_lock));
+			rcu_assign_pointer(ci->i_layout.pool_ns,
+					   extra_info->pool_ns);
+
+			if (ci->i_layout.pool_id != old_pool ||
+			    extra_info->pool_ns != old_ns)
+				clear_bit(CEPH_I_POOL_PERM_BIT,
+					  &ci->i_ceph_flags);
+
+			extra_info->pool_ns = old_ns;
+		}
 
 		/* size/truncate_seq? */
 		queue_trunc = ceph_fill_file_size(inode, extra_info->issued,
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..a8d69c875666 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -655,6 +655,8 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	ci->i_max_files = 0;
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
+	memset(&ci->i_layout, 0, sizeof(ci->i_layout));
+	ci->i_layout.pool_id = -1;
 	memset(&ci->i_dir_layout, 0, sizeof(ci->i_dir_layout));
 	memset(&ci->i_cached_layout, 0, sizeof(ci->i_cached_layout));
 	RCU_INIT_POINTER(ci->i_layout.pool_ns, NULL);
@@ -1121,6 +1123,22 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 
 	/* Once I_NEW is cleared, we can't change type or dev numbers */
 	if (inode_state_read_once(inode) & I_NEW) {
+		if (S_ISREG(mode)) {
+			struct ceph_file_layout layout;
+
+			ceph_file_layout_from_legacy(&layout, &info->layout);
+			if (!ceph_file_layout_is_valid(&layout) ||
+			    layout.pool_id < 0) {
+				pr_warn_ratelimited_client(cl,
+							   "invalid file layout on new inode %llx.%llx (su=%u sc=%u os=%u pool=%lld)\n",
+							   ceph_vinop(inode),
+							   layout.stripe_unit,
+							   layout.stripe_count,
+							   layout.object_size,
+							   layout.pool_id);
+				return -EIO;
+			}
+		}
 		inode->i_mode = mode;
 	} else {
 		if (inode_wrong_type(inode, mode)) {
@@ -1221,15 +1239,6 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 		ceph_decode_timespec64(&ci->i_snap_btime, &iinfo->snap_btime);
 	}
 
-	/* directories have fl_stripe_unit set to zero */
-	if (IS_ENCRYPTED(inode))
-		inode->i_blkbits = CEPH_FSCRYPT_BLOCK_SHIFT;
-	else if (le32_to_cpu(info->layout.fl_stripe_unit))
-		inode->i_blkbits =
-			fls(le32_to_cpu(info->layout.fl_stripe_unit)) - 1;
-	else
-		inode->i_blkbits = CEPH_BLOCK_SHIFT;
-
 	if ((new_version || (new_issued & CEPH_CAP_LINK_SHARED)) &&
 	    (issued & CEPH_CAP_LINK_EXCL) == 0)
 		set_nlink(inode, le32_to_cpu(info->nlink));
@@ -1252,18 +1261,36 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 	if (new_version ||
 	    (new_issued & (CEPH_CAP_ANY_FILE_RD | CEPH_CAP_ANY_FILE_WR))) {
 		u64 size = le64_to_cpu(info->size);
-		s64 old_pool = ci->i_layout.pool_id;
-		struct ceph_string *old_ns;
+		struct ceph_file_layout layout;
+
+		ceph_file_layout_from_legacy(&layout, &info->layout);
+		if (S_ISREG(inode->i_mode) &&
+		    (!ceph_file_layout_is_valid(&layout) ||
+		     layout.pool_id < 0)) {
+			pr_warn_ratelimited_client(cl,
+						   "ignoring invalid file layout on %llx.%llx (su=%u sc=%u os=%u pool=%lld)\n",
+						   ceph_vinop(inode),
+						   layout.stripe_unit,
+						   layout.stripe_count,
+						   layout.object_size,
+						   layout.pool_id);
+		} else {
+			s64 old_pool = ci->i_layout.pool_id;
+			struct ceph_string *old_ns;
 
-		ceph_file_layout_from_legacy(&ci->i_layout, &info->layout);
-		old_ns = rcu_dereference_protected(ci->i_layout.pool_ns,
-					lockdep_is_held(&ci->i_ceph_lock));
-		rcu_assign_pointer(ci->i_layout.pool_ns, pool_ns);
+			ci->i_layout.stripe_unit = layout.stripe_unit;
+			ci->i_layout.stripe_count = layout.stripe_count;
+			ci->i_layout.object_size = layout.object_size;
+			ci->i_layout.pool_id = layout.pool_id;
+			old_ns = rcu_dereference_protected(ci->i_layout.pool_ns,
+							   lockdep_is_held(&ci->i_ceph_lock));
+			rcu_assign_pointer(ci->i_layout.pool_ns, pool_ns);
 
-		if (ci->i_layout.pool_id != old_pool || pool_ns != old_ns)
-			clear_bit(CEPH_I_POOL_PERM_BIT, &ci->i_ceph_flags);
+			if (ci->i_layout.pool_id != old_pool || pool_ns != old_ns)
+				clear_bit(CEPH_I_POOL_PERM_BIT, &ci->i_ceph_flags);
 
-		pool_ns = old_ns;
+			pool_ns = old_ns;
+		}
 
 		if (IS_ENCRYPTED(inode) && size &&
 		    iinfo->fscrypt_file_len == sizeof(__le64)) {
@@ -1291,6 +1318,15 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 		}
 	}
 
+	/* directories have stripe_unit set to zero */
+	if (IS_ENCRYPTED(inode))
+		inode->i_blkbits = CEPH_FSCRYPT_BLOCK_SHIFT;
+	else if (ci->i_layout.stripe_unit)
+		inode->i_blkbits =
+			min_t(u8, fls(ci->i_layout.stripe_unit) - 1, 30);
+	else
+		inode->i_blkbits = CEPH_BLOCK_SHIFT;
+
 	/* layout and rstat are not tracked by capability, update them if
 	 * the inode info is from auth mds */
 	if (new_version || (info->cap.flags & CEPH_CAP_FLAG_AUTH)) {

base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

