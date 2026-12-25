Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168931;
	b=Cqm8lPQd19EY6t1owEGPpcPvRFdD7Kxav8XQUPOThsLxLKlHPTkutKwfBze523BYX9/3
	 O0kgUEJ3lSK9N0j4Lf5tgnewZs0EZ5qL/J2c3d7FwO388xidLTfvuVb8xpy1ERTamrxw/
	 9EwtKM2BryVLl+VcXUekf1EYfL6sayGa/yombrRMgsdR64AB3uajJ23Vca0vuR9EyIcah
	 XIRA9Sm1QLN5QFMWB3g4AtByXArVyTQ3rK8z/0+k/sT0wCyozuuCjEGsE7xCI0qmG3+QY
	 n/XSSd+xvD58gWTbxkxp9zYtyFRtS39YwUqqPYsehSeVDvMAbuVEwfCHo7XC2EQ69JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B9vFnSo8lYTg+KULTqSMzmW6Sm6ficg7Rcg29Nqmzis=;
	b=MwKznUAQCwCpDbrIIeq4w4mQckd4kBI5Umap87pwqfXKgKgazCF6NNGg0x1dHyX3tD4O
	 fQU6+qPJvdGJkt72RJzzrQDwnac/+r0iOlZRc53taWWU1qOLwBd9qSZ2oej8gKHbgLDek
	 TzURcAKlJPqnwg1nVj09R0VZXWdpl06eT6/te6cwd6K/JF9znJlC3QLlSsQGBqf0xuQz8
	 numRjJ38vNPk7+BaL66bN+P9Wzj1JxBUuEuRyy2fE91Ey43dQl0P/xM8FzeHqSdp5Nbpe
	 PGlcdoM4UKHe7et6V25mAAhf48sOsJOpueiJpFNUTUQD4aMXH+iZCO4rDiGm8VTQIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLad2c1p;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C6F606A31F
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 03:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLad2c1p
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6436425eec.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 19:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798168930; x=1798773730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9vFnSo8lYTg+KULTqSMzmW6Sm6ficg7Rcg29Nqmzis=;
        b=xLad2c1pRFTfMu1LOO0RajI96kyTmo56hSpbzwyh38Vq7fkfPuh7ivJYEGgFrI7W3w
         MIgqrrKHP5a7U/ULCWuUANGBMxvC72L/ZpZIBH7FleJuSxsunHFpDR+f3Vk12ce6QRA6
         05RFBt/rhZeafca8iCukLsEV8N6N7WQmrRoSAS/FpKoXWYHZeQ/PM58CAhS9DAqLh+SM
         bnv/yotDJe1gZoTDMThn/xCw00SMLrezqFSNMa8eIvGeZY6ouw2xBf2yDhm0DNyAq//a
         SZToe07t3IIBwlxVT8I4VDgR2IW7QJUspCQo7MSDxGBbuLRoIdU2II56uLyo+EDF/Ku+
         qIAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168930; x=1798773730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9vFnSo8lYTg+KULTqSMzmW6Sm6ficg7Rcg29Nqmzis=;
        b=BJ595oPQ7wF9TD7mrj5QT61ewV2AN21cLdyFc+aoZO5RXa/8h7XZyZSwY7/xYU/Gnt
         P76Oh3t31ArU4ad050C7+nabr8qGM86QSR8Fs6Hci05tTHfxjJaRQ6g+06UlecvnGoL8
         +39t9ckbQzgB6PrfLdca4zT5alzWFXuj9Iq6mOdttyY+iKt/oyUUnxZSAzcuZqFjIDbD
         liBe2DHuf3d/fKaYDsM9CGDWTMf5lIJqj/p3znECrzy7lcYxP8TZbIuW/W+47OqQzf5k
         tN6GxlEyikwSeNHyjvYCIsoMDNr9qAS/8aJcJy/cytmYLA1dpa/bigXtPlwDk/zU016f
         YVLA==
X-Forwarded-Encrypted: i=1; AL+hErFLebdn5nOvAukZsB9Ob7XDasrThxmGnZ+F2UEOFooaoEIN4tOwQ4xnRi9nOYcT1tWDxY6Em+tnzqT6@vger.kernel.org
X-Gm-Message-State: AB4q+uFzlxuDZ2K5ZLrGY90nP5EDl4J3Imx/ZU2yyWxpGdlVmOdI+LPz
	zpocWVkmtStW44eMMr4g1ZHgqy0tqGNtas4rErCgjJx+bKZw08Y1GHar
X-Gm-Gg: AZFdTZccP6QkRkkckrvhGz/SHlFPPvuW/IisplcutAgm6JPZVQxhhP76iSeoEKFeyLe
	L/1JMog6vXRbwPILCNaJ6Y/JLeSSZeRBxlsb+sLeL1wc4OmN323hPITDHcyScTUEqRQmx5aW1kT
	dBsrTwj1EQQdR3CHjh8MZ7hvVoRp+hijjfe+GhueJaeMF8pPL4msA+dpaDFSTUC1DKAZP6LqP+8
	Ay95LKpqE/EjRokWjM1coXPrk75GQoO0mxjs02KoG07AQcpylSqCPoQ2FHEfjE1EkAgTi+Xa2tA
	K/twaQHosniRFOyRMEIHYcT8iEHaeG/XzGqRrEofnTlnkaAIYQRiVIV9xAeLzcMp0ym6siKTFJJ
	Qr1Ibz4Ue5eJKWuZ3u4yhvDlUHXsXc1NzKHe74mQd5L1Nx6rjZqszwRTdnLB6F7VJWRIAxwDfdO
	TrAa563wWpo9NuUFFMu+60IpWtpzw8DDuKvPYDvWxEc4XwGcmrCFRvWXvLnyfq8kKd0aM6ZfvCV
	U7rLLmG3vAXt2tIk2LGt8Qxly+PiqKabg3/9j9nt0t+u4CKv4XWNEua43UpJQw59JR+gB2j3660
	6t39WwFHJLfAgHR8pc2xIWILwFNOFFRUdAtlu+WbBQNfXFy2AVjWvR4rChXL/2RKOGCj5diEHrE
	=
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38b181e9f53mr15054394eec.1.1798168929744;
        Thu, 24 Dec 2026 19:22:09 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm11458358eec.20.2026.12.24.19.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:22:09 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2] ceph: validate file layout from MDS replies and cap grants
Date: Fri, 25 Dec 2026 11:22:05 +0800
Message-ID: <20261225032205.1684143-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <d729f10a-9715-42d5-8fd7-ec727a5b23ad@clyso.com>
References: <d729f10a-9715-42d5-8fd7-ec727a5b23ad@clyso.com>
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
require ceph_file_layout_is_valid(&layout) and
(u64)layout.pool_id <= INT_MAX for regular files (rejecting both
negative pool_id and values above INT_MAX), leaving non-regular inodes
such as directories unaffected.  In ceph_fill_inode(), reject an invalid
layout on a new regular inode (I_NEW) with -EIO, ignore invalid layout
updates on existing regular inodes so the previous valid layout and
pool_ns are preserved, derive inode->i_blkbits from the validated
ci->i_layout.stripe_unit (clamped to avoid shifting 1 << 31 in
i_blocksize()), and initialize ci->i_layout with pool_id = -1 in
ceph_alloc_inode().  Similarly ignore invalid layout updates for regular
inodes in handle_cap_grant().

Fixes: 355da1eb7a1f ("ceph: inode operations")
Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Thanks to Xiubo Li for testing v1 and catching the fl_pg_pool > INT_MAX
case and the unreachable check in ceph_pool_perm_check().

Changes in v2:
- Check (u64)layout.pool_id > INT_MAX instead of layout.pool_id < 0 at
  all three validation sites, since ceph_file_layout_from_legacy()
  zero-extends non-zero fl_pg_pool as u32 and values > INT_MAX (e.g.
  0xffffffff) otherwise reach ceph_pg_pool_name_by_id().
- Drop the unreachable pool < 0 check in ceph_pool_perm_check()
  (fs/ceph/addr.c) and its corresponding Fixes tag.
- Rebase onto ceph-client/testing (44e42d117715).

v1: https://lore.kernel.org/r/20261223001148.1211325-1-zong.carry@gmail.com
Review: https://lore.kernel.org/r/d729f10a-9715-42d5-8fd7-ec727a5b23ad@clyso.com

Note: the ceph_alloc_inode() hunk still overlaps with "ceph: initialize
the stats and layout of a new inode" (Xiubo Li, 2026-12-20, not yet
applied in testing), which sets the same i_layout fields.  Whichever
lands second can drop that hunk; I can rebase on top of that series if
preferred.
Link: https://lore.kernel.org/r/20261220-ceph-fragtree-leaf-v1-5-4e07e45bd766@clyso.com

 fs/ceph/caps.c  | 44 +++++++++++++++++++++---------
 fs/ceph/inode.c | 72 ++++++++++++++++++++++++++++++++++++-------------
 2 files changed, 86 insertions(+), 30 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6..a09f779 100644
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
index ab5d556..472b2f2 100644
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

base-commit: 44e42d117715711c86ac37ede5a11e52dc819903
-- 
2.49.0

