Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540732;
	b=G9prowYsmffCwqbVaQXB5Hfqgxi3yNGANWO1uyQcDFtK6arBybJ0ywNiJK4zM4T5Xzqb
	 abFEt35/rgKHxRExeBh1GxCCgd4ugN1hjDDS4MwuJPF/ZRhKfS7msLRdYpSbMT0sUm8Nj
	 p6E0gwg+KuZlF+G6n9HvTx2iTcwcaEj+kbQECH2Y+001Q344oTuL8pE0TpAnD0kRQJC2H
	 +alb97oI11LxCCPPOeKXuDoNaSkoZ4aVINdACu+Q+/wOpW8Gknkm9PXNseg0JA5JqlX5q
	 KsVNEaymNyn5iPmelXOABrXluGJDav1nVFVDvVymbCM2RpwG1+aGYfyll3DrnKT12PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydZq6esjuhODbtdEwxGxxoCm+VKfbGfo7FbN8SGIlNw=;
	b=rPY9J9wuMAXlS+vxNGg102Ltigds1U2MoQ+TyNdYPwSv0jNVOMVf3JwFELGgupBJma/5
	 JY60pH0wg4wkwVpfBv12L2KKUVocVI1/AUMltn58pxNFYlfhQwfEdgX7KxBXx7JHkXLYm
	 XU5PCuNc0IPyDWIkEqEvgdIP95iMGhq8j+yBj3U/l8+WVadngF9KXlXupllJwKVlRHFJX
	 /65FW3w5CBZdsOOiKpeXjLiCRI2TQ9zuUCzwwNT+MLqriek1T6ORCBUOKNHP09s4KbnXM
	 YzxIWKOckIzuoWhZ2+Rt84mYIKQAF6WX+cIJ8WC8PryaRXjMp0k37t7zqKjuZo4h9Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbFNzYdS;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B138606A31F
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 10:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B138606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbFNzYdS
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f720af013eso39784855ad.2
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 02:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540732; x=1799145532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydZq6esjuhODbtdEwxGxxoCm+VKfbGfo7FbN8SGIlNw=;
        b=qbFNzYdS7c1lpX88O0w8f0GqZl8BA3cOE4J2Mw7VsjszrlkayR1Wm5BbQs99s00z+o
         NblYpSmUz0aeoirg3q2Feez+j46GWqnhtAhSHDzLMjJ/3PZRhqvujol2JsacFSJ6P7Tq
         3Hc9QvJeENOJT0oVv6Tb0EwGWUZtiBx6JK9DlEHsWSHKe1rzNt+q3G6xKnrVXLRjc2QB
         M0EVSOatvnVqf2MSWUO7FdEg3F1CJQmDuKoQJtINDLEUvfTHxpbdyRRU7DFBg6Ng56UJ
         kQ/a9DA8kTut9ThkJ8R5cUzzcvhhewVg38n+P+rAM0VSK+0824Wbtg1RlyTiBp9IdOam
         EHnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540732; x=1799145532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydZq6esjuhODbtdEwxGxxoCm+VKfbGfo7FbN8SGIlNw=;
        b=tpPFm6E6uM0Xzk0PcEOzbNCiKD7khYKd9swOTf0U4pbd6ivuvQE4GEG+LgtaAD++35
         kM00GI+PT1bGa7sm0obJwzCUOUDp3MPAlTcdhvgwAWW6dDACoFxSgor0ZGDhsZPBRZwD
         q4mOnDz9F9UTPgz+1qjZjy4vIGlwDxFJEHJw+Br6cscFTtdr03zpycjdhWGzoz0KJNT4
         vy3lgLq0VpNX0NcsARDrQdbMG8HLV6hm52KS3rl69nUrXw+PQOLC0zz9MtEbscQAneGR
         LZlNjNt0AVXqprZWXv/wAIqZH+Nv9PjNlh/GXiV7fZZyTpN4AQGPPEm1z/Rsm4wRfY13
         c1sg==
X-Forwarded-Encrypted: i=1; AL+hErEPTqWE6HufQZcV0hc6RP4uaH6AE1IoZiO1rvbHPKDw202I5kQwjRCTTcXxzjzwu8pDp8YE8SW996qM@vger.kernel.org
X-Gm-Message-State: AB4q+uFujQyd9thXm8OBgo2IQ4YotSD2Vcf5UavAIbSraUbz/8ecAR+M
	s2P1CpKPy64gLlR1+aU4WhnhjNGTwaYKY5m3pvj7yqodqaSMOPANf553
X-Gm-Gg: AZFdTZd6QyRaxD3wFxbKXzmolmBvRnUZ9eHc2JTlvIs+Bvv2JEQjIiH2FG8kaJODhNB
	gYS0iqANzMKYIpQ3ll9/UWiay+7kfEfLFWp7QnKs7/j7cHZHSf07aXJMFe9mA5Xv2diXkoooMOU
	/A3/RxUMtRxQxxlgQFNKSV7+AwMtGL2bExhYAoQGeHMs1CjIjRrT6T9ixgmuq6XgVUE12M4PcLF
	yNi2VhYeA2R+0txFuykDq19q22mZzM2e8osx5KWQ32PiFt6EzeaKMxZBjDI7MoPtax3AEip8MjH
	g3Pq5HS66s9bVnqVYKVG487zSyD9A/t+oM6P9yR1HyIOUMzq5drTzk5CrclOO2hyr7J49BKVNIv
	c/ZmNrOIl5h0xi8rxdV/9NL0qW1KijehBqQq3rW6NyW6Si2BuiOnwomH8wx9LeVWwVmdPCu5str
	R00sjhB7fJi/SpX2s/jFGo58jmFasq80+O2Wq0D2pzEG+v7cHBx8ukd1QpwRHuOy3dcONbhLunG
	liQC7CMgHeCTqi1OUmcp4P5M7yS5T7543Y6mXXRX/6+BOfVzTh9kqe0qJYBfOvOT4dwpe9UZC8q
	6Baxwym955fvE0Ya5Kmahj+IvC35HyQrIdbDt5uMEY8+vz0JTbsU0HB3ZoOLpgCmZwKW1W7v/7T
	9xVd8z0qmlCrNeAzSMo3u
X-Received: by 2002:a17:902:cec8:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f771d43c5emr177530475ad.9.1798540731373;
        Tue, 29 Dec 2026 02:38:51 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm174748005ad.63.2026.12.29.02.38.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:38:51 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v3] ceph: validate file layout from MDS replies and cap grants
Date: Tue, 29 Dec 2026 18:38:46 +0800
Message-ID: <20261229103846.487553-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <bbcccb2a-3267-49da-8c58-9f73dea95ec2@clyso.com>
References: <bbcccb2a-3267-49da-8c58-9f73dea95ec2@clyso.com>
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
layout with invalid striping parameters, an out-of-range pool id, or an
all-zero layout.  ceph_file_layout_from_legacy() maps an all-zero legacy
layout to pool_id = -1 with zero stripe_unit, stripe_count, and
object_size, and the callers then clear CEPH_I_POOL_PERM_BIT because the
pool changed.  On subsequent I/O, ceph_pool_perm_check() passes
pool == -1 (CEPH_NOPOOL) to __ceph_pool_perm_get() ->
ceph_osdc_alloc_messages(), triggering
WARN_ON(ceph_oloc_empty(&req->r_base_oloc)) for both rd_req and wr_req
before submitting OSD probes against an invalid pool.  With a valid
pool_id (or -o nopoolperm) and a zero stripe_unit, zero stripe_count, or
object_size < stripe_unit, ceph_calc_file_object_mapping() divides by
zero.  For any non-zero legacy layout, ceph_file_layout_from_legacy()
zero-extends fl_pg_pool from u32 into s64 pool_id, so a value exceeding
INT_MAX such as 0xffffffff is stored as a large positive pool id and
later triggers WARN_ON_ONCE(id > (u64) INT_MAX) in
ceph_pg_pool_name_by_id().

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
reject layouts for regular files that would divide by zero in
ceph_calc_file_object_mapping() or carry an invalid pool id
(!stripe_unit, !stripe_count, object_size < stripe_unit, or
(u64)pool_id > INT_MAX).  This avoids rejecting valid layouts with a
sub-64K stripe_unit/object_size such as files recovered by
cephfs-data-scan, while leaving non-regular inodes such as directories
unaffected.

In ceph_fill_inode(), reject an invalid layout on a new regular inode
(I_NEW) with -EIO, ignore invalid layout updates on existing regular
inodes so the previous valid layout and pool_ns are preserved, derive
inode->i_blkbits from the validated ci->i_layout.stripe_unit (clamped to
avoid shifting 1 << 31 in i_blocksize()), and initialize ci->i_layout
with pool_id = -1 in ceph_alloc_inode().  Similarly ignore invalid
layout updates for regular inodes in handle_cap_grant().

Also update ceph_readdir_prepopulate() to increment skipped rather than
setting err when ceph_fill_inode() fails: previously a subsequent valid
entry overwrote err via splice_dentry(), marking the directory complete
without the rejected file (causing subsequent ls/stat to miss it), while
a single bad entry failed readdir with -EIO.

Fixes: 355da1eb7a1f ("ceph: inode operations")
Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Changes since v2:
- Relax the regular-file layout check at all three sites from
  ceph_file_layout_is_valid() to !stripe_unit || !stripe_count ||
  object_size < stripe_unit || (u64)pool_id > INT_MAX so valid layouts
  with sub-64K stripe_unit/object_size (e.g. from cephfs-data-scan) are
  not rejected (per Xiubo Li).
- In ceph_readdir_prepopulate(), increment skipped instead of setting
  err when ceph_fill_inode() fails, preventing a bad layout entry from
  failing readdir or being omitted from a directory marked complete
  (per Xiubo Li).
- Rebased onto ceph-client/testing (a4e6d643554f).

v2: https://lore.kernel.org/ceph-devel/20261225032205.1684143-1-zong.carry@gmail.com/
v1: https://lore.kernel.org/ceph-devel/20261223001148.1211325-1-zong.carry@gmail.com/

 fs/ceph/caps.c  | 45 +++++++++++++++++++++--------
 fs/ceph/inode.c | 76 ++++++++++++++++++++++++++++++++++++-------------
 2 files changed, 90 insertions(+), 31 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index ee1a6ec..7872ad7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4082,19 +4082,40 @@ static void handle_cap_grant(struct inode *inode,
 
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
+		    (!layout.stripe_unit || !layout.stripe_count ||
+		     layout.object_size < layout.stripe_unit ||
+		     (u64)layout.pool_id > INT_MAX)) {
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
index cdb4622..991387f 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -654,6 +654,8 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	ci->i_max_files = 0;
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
+	memset(&ci->i_layout, 0, sizeof(ci->i_layout));
+	ci->i_layout.pool_id = -1;
 	memset(&ci->i_dir_layout, 0, sizeof(ci->i_dir_layout));
 	memset(&ci->i_cached_layout, 0, sizeof(ci->i_cached_layout));
 	RCU_INIT_POINTER(ci->i_layout.pool_ns, NULL);
@@ -1120,6 +1122,23 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 
 	/* Once I_NEW is cleared, we can't change type or dev numbers */
 	if (inode_state_read_once(inode) & I_NEW) {
+		if (S_ISREG(mode)) {
+			struct ceph_file_layout layout;
+
+			ceph_file_layout_from_legacy(&layout, &info->layout);
+			if (!layout.stripe_unit || !layout.stripe_count ||
+			    layout.object_size < layout.stripe_unit ||
+			    (u64)layout.pool_id > INT_MAX) {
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
@@ -1220,15 +1239,6 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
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
@@ -1251,18 +1261,37 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
 	if (new_version ||
 	    (new_issued & (CEPH_CAP_ANY_FILE_RD | CEPH_CAP_ANY_FILE_WR))) {
 		u64 size = le64_to_cpu(info->size);
-		s64 old_pool = ci->i_layout.pool_id;
-		struct ceph_string *old_ns;
+		struct ceph_file_layout layout;
+
+		ceph_file_layout_from_legacy(&layout, &info->layout);
+		if (S_ISREG(inode->i_mode) &&
+		    (!layout.stripe_unit || !layout.stripe_count ||
+		     layout.object_size < layout.stripe_unit ||
+		     (u64)layout.pool_id > INT_MAX)) {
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
@@ -1290,6 +1319,15 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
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
@@ -2269,7 +2307,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 				iput(in);
 			}
 			d_drop(dn);
-			err = ret;
+			skipped++;
 			goto next_item;
 		}
 		if (inode_state_read_once(in) & I_NEW)
-- 
2.49.0

