Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687644;
	b=ayeOhUiHeWsk+uI2P1/xEtZlMxzA9PAZ22KNLTJtY7H5pFmI6q7tAkRPjXMgcVZba/s/
	 /1ZqGkC62mRzi/1KohTrA0xr/qg532urpwkHkYQoyD0zFy/E0NaZoJ8YOS/oe8IwJMzl9
	 ePWURhJVOnPwvdmnUyUWmbJdryNowrrQOA6Pm+wSF+slVg/X7EEu7AGQs5TNhrMlZSRTo
	 n/9Uz2vI+dpZ7QVwHI/UAY58hF04ks28a0oTqsLEcRXLLib8JSOzLTbmRP2iLU+/RO8TK
	 GfD5+FCSNryK0ldFxfPnlo8bSIpNK34cTrP5WA6ZCdyBe+0x9lJBFR5rmZPuvCQeIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6OpL4D6Z+o61yDzS+ZlVspKaa2WHYYipTJXZf1tcvfg=;
	b=jM8pM1pFMbt+WHVCAC1IQO7K8rl24NnwFt3y47mS161G6iWjC+zfH7YOiaIVs2/EL6FT
	 qutLI3twig5Z6MFIxv0FaH6h/tYQ4lDoPJgck8XJQLiiqBggXH+Lo38ubUnImFrjyIRmv
	 jkLDYWk/WA78BztKNojhBT6E4FmPACLgPhK3I/dt9/tubtcHzIzDGwuEo52sGSJXVuci4
	 8+qoWV6PI0VE/4xJ08V4vr5Ai0/OcCoJ9i+AVFfbuk43Jd/WTkHKrNsq8EBX3XkwIXVz9
	 lqFwUhVi2UgwxGY0+zq9n+/2N7RshfhqXnZNIIWL8eECuSOUZ8rjk6QTbIbhTJCM4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HgU0FlA/";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF549606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF549606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgU0FlA/
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f533bc59c2so19405875ad.0
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687643; x=1798292443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OpL4D6Z+o61yDzS+ZlVspKaa2WHYYipTJXZf1tcvfg=;
        b=HgU0FlA/UQVLYtP7QTQweS/3aB+6BOTaXpHZmBHDAm9SbaaGIreQQI6y8HEKZoKGLs
         INwyUIPneOkHlOtspxjKiC81OBgE/ofOUHjZyIrjDMwX1SutuIY8Rm45VTYYID0Z9/5B
         PgiTWk/azYQR3NPfB5oFQ2t7BmlQo7NhJbyBiP0u2nZUckXhMOfx3B1tuhRoQmajP+lP
         MuSA4CMKvNZ12wll0IATnXN/KdGc1vG3LVKAKcCwqGv6ouY77ndZSTRR1WeXmZiWQcg8
         +mGKmGP1MtvFHvICfJbiXcoPyEtE2gZrkK5a40c/Fne+0+qPiGTD4kOLwDaA9B86+AoJ
         K2RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687643; x=1798292443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OpL4D6Z+o61yDzS+ZlVspKaa2WHYYipTJXZf1tcvfg=;
        b=HQZBDoEc4yO+ArAPX+BMGFxea1HUPXE+pOQx3YnIDYRMDA9eeZdWl9C/ZeGLjQZk8I
         Dt6v1hRLMwRmEs/AADmZljlnBLnLtU/P17SCWY/iHKSxPwFK0gt/NK1ciYMiM4Uxonlj
         Qrm9nPMq/Omf9uL6kkFKqpcelc5vGLTxUruXraBkzQgfH2GjIBy43mKzbJHz5dJeAbdd
         qMwnntwVZ4FFEyt9Phy8Vyt0g5BhzunSSaBtrZh68o92ipb9JdouGDlWWAzeVD4QKgA5
         3ssu0efIiNvsHkQFr8vtfbNIYL9GOpd5m2OKGeD3UHYigfhNl9WL9Fh8NN+jFyBEn+GW
         PGvA==
X-Forwarded-Encrypted: i=1; AL+hErGwF0j89wvA+V2seS149DiyaAbo8NZL7vEG5nu0nOKFLKrYqvLmxaV3ljnA6S5i2AetTLRwWTsHAiKC@vger.kernel.org
X-Gm-Message-State: AB4q+uE4TyoNducnTdl3K+oZPECQJoeIivtLsMlZKat7NlKJeSX8JemR
	GfgJ2l/MslFkPBVuLjnF99OUc4Zjl45KzG8LyV1FcAjV5toGBq/21eej
X-Gm-Gg: AZFdTZflvbt3gG/jlQ04P/XbpRTPFQESiRHuP1u+7ck6qd63A/JBCMj4V7S6CuKWCds
	epX0L+qLc7Kize3w7osR39qn01S1naaRpaDPyD9dcz6z1tEKgEJU41RdWMyMfig2Cpi8/pTEdLm
	Rog8pDCa1p5aZQml+EqCCjYzBz+JkD3s36gdGb0ptYGFDWkmkpKK1QlUZ9kdrIjrrefBieag1Ge
	AnQh9mKegrayC33RThVJgPJgpJQg2iJgfm4LQJiAFmrZpH37vsOrZECLeSbVd8znJyZpMc4QnBe
	nrrMtukQkZ9TWPeLWEakxZPx8tJHKedAk3j+NauIv6vQr99ki2+BOKCbR0zRnTe9tHDbgRDWmRq
	83ynV3zUgfKVtN3XzAgpbY2H1+6ILgmmypDpNRtFPiMMxZbI9S4iwniEbBJc/KZAySZI+aCE8RI
	vqa84AZHeeYyHHmoVU4fT2OCb1Vnj/VeBcYPHv/0K6yF/okcu1fxf3gzKMC1oMGWAYh+SCsrJXh
	sChJ7RYnAen2DEDcKBQZOzidBWoN9LoFtFm8iRH7Px0g5vP8ntUJk77Rd54FPqU5hqRF+GQg3N/
	NFAsmkkY6UxTChZDedu5CjZeCzqsUr5JL0MXJT/HI8eLbQQMl6hfz5O/2EXnUUZIwLDlrTE0XIg
	=
X-Received: by 2002:a17:902:f64f:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f58ccb5370mr14882325ad.14.1797687643027;
        Sat, 19 Dec 2026 05:40:43 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm11959625ad.45.2026.12.19.05.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:42 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ceph: validate fh_len for FILEID_BTRFS_WITH_PARENT handles
Date: Sat, 19 Dec 2026 21:40:39 +0800
Message-ID: <20261219134039.3863393-1-zong.carry@gmail.com>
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

Both ceph_fh_to_dentry() and ceph_fh_to_parent() handle
FILEID_BTRFS_WITH_PARENT before checking fh_len and pass fid->raw
directly to __snapfh_to_dentry(), which reads all fields of struct
ceph_nfs_snapfh (28 bytes, CEPH_FH_SNAPPED_INODE_SIZE u32s).

A FILEID_BTRFS_WITH_PARENT handle shorter than struct ceph_nfs_snapfh
makes __snapfh_to_dentry() read past the end of the handle.  With
open_by_handle_at() (CAP_DAC_READ_SEARCH) that reads past the end of
the kmalloc'd fid buffer.  Through an NFS re-export, the extra bytes
come from knfsd's fixed handle buffer, past the length the client sent.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with
open_by_handle_at() and a 4-byte FILEID_BTRFS_WITH_PARENT handle:

  BUG: KASAN: slab-out-of-bounds in __snapfh_to_dentry+0xb7a/0xcc0
  Read of size 8 at addr ffff888107a6f1b0 by task python3/363
  Call Trace:
   __snapfh_to_dentry+0xb7a/0xcc0
   ceph_fh_to_dentry+0xfe/0x130
   exportfs_decode_fh_raw+0x167/0x730

Check fh_len < CEPH_FH_SNAPPED_INODE_SIZE in both ceph_fh_to_dentry()
and ceph_fh_to_parent() before calling __snapfh_to_dentry(), returning
NULL on undersized handles.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1) with 4, 8,
12, 16, and 24 byte handles; compile-tested on ceph-client testing
(52117d176e39).

An AI assistant was used to help draft this patch and changelog.

Fixes: 570df4e9c23f ("ceph: snapshot nfs re-export")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/export.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..0f311f3da13b 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -307,6 +307,9 @@ static struct dentry *ceph_fh_to_dentry(struct super_block *sb,
 
 	if (fh_type == FILEID_BTRFS_WITH_PARENT) {
 		struct ceph_nfs_snapfh *sfh = (void *)fid->raw;
+
+		if (fh_len < CEPH_FH_SNAPPED_INODE_SIZE)
+			return NULL;
 		return __snapfh_to_dentry(sb, sfh, false);
 	}
 
@@ -427,6 +430,9 @@ static struct dentry *ceph_fh_to_parent(struct super_block *sb,
 
 	if (fh_type == FILEID_BTRFS_WITH_PARENT) {
 		struct ceph_nfs_snapfh *sfh = (void *)fid->raw;
+
+		if (fh_len < CEPH_FH_SNAPPED_INODE_SIZE)
+			return NULL;
 		return __snapfh_to_dentry(sb, sfh, true);
 	}
 

base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

