Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806128;
	b=n3CEHP6D2YkArz55fn1IDGmfBKppRZKCFEG6zUPbviCicFyE9LFcZLuo6MDqgJiC9+Ha
	 ebe/Sto8yP+T2L8gOZqFo+oxaraS5v6MtpgXzK+C0oRlx3mDBXWzGZR0mIqGm57Ye1npm
	 x971J9Td5pg7VG2JxCFUil5QYO1G26wT/cHSvRla+dynP93oIIdNqBk+nuQeEFrWZscGj
	 gD6E2FpKPRiHD3hnK/J43djKZzvCsV60g0Pz3djxrtnuhg99aADB/9vHHhHY9x3LdGdrl
	 hHY+G+9ve1vIRKTf2n40Cxq5DSyf5gno3nPLV32gVbkYmX3AKymxnae+7guWoB3MY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gkcJHTK/82G58HmzkBtQG6JxEfKK+MAfsElm2I/w48=;
	b=E43N5V4DrOZ8tP5CMJxpytOQLkZqDghOtCxQiVbTQarwi1TBGeGySp26NDyFTAM95dgN
	 ZpleTqZOFyEeOa8ozXK+7z2q/OQp3FdbJdXps21i+QS0cFaZUuIi4TmhV158df+rpxeDr
	 dScS6NECkuGpU81bNz5jklPuPcokeJNic3qM4dvCig/ytHUvsuDIx59jFmmmJM+X2Zmfm
	 At2BcCw2FAAZOn+osvp8QcYg17UUCVgBJj2B6g37ziAPCvJ6yQPHUxzn1cTgkYnmgx+mt
	 wvIor8DhI9NfNP2qrZDVmK6acGhcTq/KDkMlmlP7BbOSouIOPfYAlcw4XVaarTFrCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5qaqY4G;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C369C606A31F
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 12:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C369C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5qaqY4G
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso2476815eec.0
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 04:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806127; x=1799410927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gkcJHTK/82G58HmzkBtQG6JxEfKK+MAfsElm2I/w48=;
        b=Q5qaqY4GHjSNOecvvGRNlDvfqWXBDgvVLRo39VySxtvosvGzxV9UDKiutR8LwEfFr5
         F1uHIWKQpdNvu+2WW3wFgEA34wXs+jdF2zHmkmhGfJFy+I1K+C6owk3lSZih5g+R9K56
         B1hgkEyA/0sR+pqbXR7PzEV8IVn02BMwbSivVISthwQUjE+K2frCLAZpd5Zy1Cr8NeLT
         l42L69x2QIXYXabSqTPfNQaUcze6cwNfBJHXowtN7Sogg8Uc+mjtQRrY7Xd+ftehM5O0
         pNRBBQkhE4UohHEryxEk40qKPgxtMIUiL1NmFiytkcFDHoR+iQgwkFDf8BvD/uX5eSNW
         BZKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806127; x=1799410927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gkcJHTK/82G58HmzkBtQG6JxEfKK+MAfsElm2I/w48=;
        b=EO42TEcPqJ4/3eVJjzoD2UO1pM75nQljQIuMfYi4WW0hkGrREnFw9Uh+xlVyDQZ751
         DdIa+8JHa28Ti8K0czFvyX8YCrxR7s5rcnxb1Q25YZ/46/AoMKtCKIUKvl++GToGpWYG
         +Yree095i2HLt06TbRvJHp/Vag7eYmWN5zvfHAtaid9dHXR8U82bNfvx7JLf/+9tgoI0
         oTHe26PIJMyrsl+1hHaWgoLNk2cj/qpKVlo5wDE8bLK9d5MYh0G0C4iBEfhsQxNBqJ3m
         X+Z0pwxKBgPr+SKaePzAzTMEIFpRLeIgHHEX9opIVRsZLrFyCjpLr7IvTAwGF/SxPCc+
         lFtA==
X-Forwarded-Encrypted: i=1; AL+hErG9O+yOCki+HnnG9SiS8tWzjfaD3DTSrujvcXYqlLCBak7oSOoZT6OVwBGQuWfPLDeIv/ZBE9liTAb0@vger.kernel.org
X-Gm-Message-State: AB4q+uGj5DuzvvmvYidXiVRyitlFRuU/Px0Lqtd0CADwmHOiqZuWzNW/
	ytndym+ucfX5ucmoYiItszAokISpuoAbeurpM1oSZO9bffkpR9sgWZRt
X-Gm-Gg: AZFdTZc/faG/7+p7VkQtMkHSUvkoYwzD7kcl0f35AR1BNAMvfTP2Cux322V9AVOjKVV
	BaHMY6ZwoSuGgVkoeWU7O8MmRPg//sdObu5qOnBR2lqmUbRm6C0EVKJ9Scy4DBKx3B55LO0Ds80
	EjjDpGoL+DADyO/wGVJwDYWJ2PoZouUUlYMjoLImwaW3FTp/tG+Mn0ttELwIAMOvFQBIJz+la6L
	ct+s5N6e+1TiDWziuf7LjaLwoCgeM73hruMwHJc/sDoPDogj/a4iqVrgAAGqK43ZqHOyUfiakBz
	hjtago5KbwRdDCTUAaheiPo8Hjct21PVuRQHPuypiHJPEYL1UCvaFt87FWbnmZ9dAp2qM9EURk2
	+zShf/EMJWlAf+IjiB6JM1lMn3tMDw5+10uP5GAvn9PuQWd4zw9aIaO2I6Ksxp/+GAcJ1RYM1ry
	eyaEUMGcErxKuPeDGTuOFL3xB7LvHDo+sPjf0q+Vm1rX9ODVR5P/11rDSP8pOL8l+BnDfB6KpyD
	sBjWgQch8KC9d2XveZ8MKcN2xPAyBXwP2H8vdxvmn6ru4SMhg7Xuwp8JzLdzV5EMa9rWlj3STiI
	fe4/rIMg+e4/hjmj1wWR4tuhBQxaB7gSbWO7yINH+pLdpm0lyUC6gaGjbDsPwhofhVz/+0FxaOg
	=
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr25806656eec.6.1798806126576;
        Fri, 01 Jan 2027 04:22:06 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm78892647eec.20.2027.01.01.04.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:22:06 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v4] ceph: validate file layout from MDS replies and cap grants
Date: Fri,  1 Jan 2027 20:22:02 +0800
Message-ID: <20270101122202.296729-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <5ea2df18-72ec-40b4-81b8-375b05c4f773@clyso.com>
References: <5ea2df18-72ec-40b4-81b8-375b05c4f773@clyso.com>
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
ignore invalid layouts for regular files (!stripe_unit, !stripe_count,
object_size < stripe_unit, or (u64)pool_id > INT_MAX) in both
ceph_fill_inode() and handle_cap_grant().  This preserves any existing
valid layout and pool_ns, avoids rejecting valid sub-64K layouts such as
files recovered by cephfs-data-scan, and leaves non-regular inodes
unaffected.

Initialize ci->i_layout to zeroes with pool_id = -1 in
ceph_alloc_inode(), and allow new regular inodes whose initial MDS reply
carries an invalid layout (such as zero-length files recovered by
cephfs-data-scan with stripe_unit = object_size = 0) to be instantiated
with their layout unset so they can still be stat'd, removed, or
repaired via setfattr.  Derive inode->i_blkbits from the validated
ci->i_layout.stripe_unit (clamped to avoid shifting 1 << 31 in
i_blocksize(), falling back to CEPH_BLOCK_SHIFT when unset).

Publish ci->i_layout.stripe_unit last with smp_store_release() after
updating the remaining layout fields, and check
smp_load_acquire(&ci->i_layout.stripe_unit) before I/O: return -EIO in
ceph_pool_perm_check() (ahead of the snapshot and NOPOOLPERM returns)
and in ceph_uninline_data().

ceph_ioctl_get_dataloc() holds no caps and also works on directories,
whose layout is not validated.  Copy the layout under i_ceph_lock there
and return -EINVAL if it would cause a division by zero.

Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Fixes: 355da1eb7a1f ("ceph: inode operations")
Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Changes since v3:
- Drop the I_NEW layout rejection in ceph_fill_inode() (and the
  accompanying ceph_readdir_prepopulate() skipped++ change, which is
  no longer needed) so regular files recovered by cephfs-data-scan
  with stripe_unit = object_size = 0 can still be stat'd, removed, or
  repaired via setfattr (per Xiubo Li).
- Reject I/O when ci->i_layout.stripe_unit is zero in
  ceph_pool_perm_check() (before the snapshot and NOPOOLPERM returns)
  and ceph_uninline_data(), using smp_store_release() /
  smp_load_acquire() on stripe_unit (published after the remaining
  layout fields, pool_ns, and CEPH_I_POOL_PERM_BIT update) so that a
  reader that sees the first valid stripe_unit also sees the rest.
- In ceph_ioctl_get_dataloc(), check a copy of the layout taken under
  i_ceph_lock, which also covers directories.
- Rebased onto ceph-client/testing (5f079b892c31).

v3: https://lore.kernel.org/ceph-devel/20261229103846.487553-1-zong.carry@gmail.com/
v2: https://lore.kernel.org/ceph-devel/20261225032205.1684143-1-zong.carry@gmail.com/
v1: https://lore.kernel.org/ceph-devel/20261223001148.1211325-1-zong.carry@gmail.com/

 fs/ceph/addr.c  | 11 +++++++++
 fs/ceph/caps.c  | 48 +++++++++++++++++++++++++++++----------
 fs/ceph/inode.c | 60 ++++++++++++++++++++++++++++++++++---------------
 fs/ceph/ioctl.c | 20 +++++++++++++----
 4 files changed, 105 insertions(+), 34 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 7ded6c7..4269e91 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -3126,6 +3126,10 @@ int ceph_uninline_data(struct file *file)
 	if (inline_version == CEPH_INLINE_NONE)
 		return 0;
 
+	/* Pairs with smp_store_release() when publishing i_layout. */
+	if (!smp_load_acquire(&ci->i_layout.stripe_unit))
+		return -EIO;
+
 	prealloc_cf = ceph_alloc_cap_flush();
 	if (!prealloc_cf)
 		return -ENOMEM;
@@ -3466,6 +3470,13 @@ int ceph_pool_perm_check(struct inode *inode, int need)
 	if (!S_ISREG(inode->i_mode))
 		return 0;
 
+	/*
+	 * The MDS never sent a usable layout; pairs with smp_store_release()
+	 * when publishing i_layout.
+	 */
+	if (!smp_load_acquire(&ci->i_layout.stripe_unit))
+		return -EIO;
+
 	if (ceph_in_snap(inode)) {
 		/*
 		 * Pool permission check needs to write to the first object.
diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 261bcd3..f76cb83 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4087,19 +4087,43 @@ static void handle_cap_grant(struct inode *inode,
 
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
+			/* Publish stripe_unit last for lockless readers */
+			smp_store_release(&ci->i_layout.stripe_unit,
+					  layout.stripe_unit);
+
+			extra_info->pool_ns = old_ns;
+		}
 
 		/* size/truncate_seq? */
 		queue_trunc = ceph_fill_file_size(inode, extra_info->issued,
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 673ca6f..3c55675 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -746,6 +746,8 @@ struct inode *ceph_alloc_inode(struct super_block *sb)
 	ci->i_max_files = 0;
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
+	memset(&ci->i_layout, 0, sizeof(ci->i_layout));
+	ci->i_layout.pool_id = -1;
 	memset(&ci->i_dir_layout, 0, sizeof(ci->i_dir_layout));
 	memset(&ci->i_cached_layout, 0, sizeof(ci->i_cached_layout));
 	RCU_INIT_POINTER(ci->i_layout.pool_ns, NULL);
@@ -1313,15 +1315,6 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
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
@@ -1344,18 +1337,40 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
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
+			/* Publish stripe_unit last for lockless readers */
+			smp_store_release(&ci->i_layout.stripe_unit,
+					  layout.stripe_unit);
+
+			pool_ns = old_ns;
+		}
 
 		if (IS_ENCRYPTED(inode) && size &&
 		    iinfo->fscrypt_file_len == sizeof(__le64)) {
@@ -1383,6 +1398,15 @@ int ceph_fill_inode(struct inode *inode, struct folio *locked_folio,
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
diff --git a/fs/ceph/ioctl.c b/fs/ceph/ioctl.c
index 12cb50e..defc208 100644
--- a/fs/ceph/ioctl.c
+++ b/fs/ceph/ioctl.c
@@ -191,6 +191,7 @@ static long ceph_ioctl_get_dataloc(struct file *file, void __user *arg)
 	struct ceph_osd_client *osdc =
 		&ceph_sb_to_fs_client(inode->i_sb)->client->osdc;
 	struct ceph_object_locator oloc;
+	struct ceph_file_layout layout;
 	CEPH_DEFINE_OID_ONSTACK(oid);
 	u32 xlen;
 	u64 tmp;
@@ -201,12 +202,23 @@ static long ceph_ioctl_get_dataloc(struct file *file, void __user *arg)
 	if (copy_from_user(&dl, arg, sizeof(dl)))
 		return -EFAULT;
 
+	/*
+	 * No caps are held here, so i_layout can change under us, and the
+	 * layout of a directory is not validated when it is received.
+	 */
+	spin_lock(&ci->i_ceph_lock);
+	layout = ci->i_layout;
+	spin_unlock(&ci->i_ceph_lock);
+	if (!layout.stripe_unit || !layout.stripe_count ||
+	    layout.object_size < layout.stripe_unit)
+		return -EINVAL;
+
 	down_read(&osdc->lock);
-	ceph_calc_file_object_mapping(&ci->i_layout, dl.file_offset, 1,
+	ceph_calc_file_object_mapping(&layout, dl.file_offset, 1,
 				      &dl.object_no, &dl.object_offset, &xlen);
 	dl.file_offset -= dl.object_offset;
-	dl.object_size = ci->i_layout.object_size;
-	dl.block_size = ci->i_layout.stripe_unit;
+	dl.object_size = layout.object_size;
+	dl.block_size = layout.stripe_unit;
 
 	/* block_offset = object_offset % block_size */
 	tmp = dl.object_offset;
@@ -215,7 +227,7 @@ static long ceph_ioctl_get_dataloc(struct file *file, void __user *arg)
 	snprintf(dl.object_name, sizeof(dl.object_name), "%llx.%08llx",
 		 ceph_ino(inode), dl.object_no);
 
-	oloc.pool = ci->i_layout.pool_id;
+	oloc.pool = layout.pool_id;
 	oloc.pool_ns = ceph_try_get_string(ci->i_layout.pool_ns);
 	ceph_oid_printf(&oid, "%s", dl.object_name);
 

base-commit: 5f079b892c317c89c2dbc0d0135e55b33d11a9dc
-- 
2.49.0

