Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596747;
	b=kKXRSdQwgbplorSYXHQDAO5F2PoE+e0zUgY1a/A7Kq5OSeRK8ye+3yCgr4HKG9AwLdgF
	 C7qxequwlIVAB0dopsChJnUzUz4WAdB5fiZEG/QUbnT/Q3pHvPbvhky3SzjCwOxjCNA6R
	 F6GOmVsl+I6V/XF9ulkgmTafUIq1VaJ/WXOXiCriJFnk5GO9nSsgsSKDbUPAo07ORTutI
	 j7KeSmLR28fMRqumWELFstmtzrzGlzloFPsGsKMIer/3PcvqmHxt58+kNval4uEaUItTq
	 0SWsJYgbA9VcbOyPE/ozvPJT4eivcMO4pFky2CDCPiTxiOj+gp4ocD+jB+EzgNgbUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SwfhL7sh1kQR/XSHoJprocDpUaYAMJHYahfHfawcKMA=;
	b=P2YEStpQCobQbTtgY16U4fcFBWjxj/a1/4R0TyN+qOdEKNH3ZbJw7asDENx9ewK7cOMb
	 gEleEhZZPO1mDguecjAW+LV8/xaa0xOIPA8r1hPYVfxBCdq0x8Gf6am+K82KlmkmITaU5
	 4i9U1Vx/JN4yKWJqaOq9mDlX7Bg6BAeYrejS0yp77wXzour6UL5zsAoUzm8ZuQoUzsdXd
	 Wp4YcILFR9r4rhJYekGXEqqDLXichdOw2tywIEBpD2zypshHCPADo9shksy8kyo3h/qQS
	 GQz6VJuE1J6VjQbnad50dCTE0gXc+sqUCQKfOW36KoRxA0JGkyCqpZoy6c41Tchrkbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iqm25KoW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7B560A6F6A
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7B560A6F6A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iqm25KoW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so1221071f8f.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596745; x=1798201545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwfhL7sh1kQR/XSHoJprocDpUaYAMJHYahfHfawcKMA=;
        b=iqm25KoW+xFnOeP9fY2qqhiuI/ciksWsM7SYFp6IpJWPZNtwfJgvWlDEV2Rg+O/+2l
         HIYDjJ3pRMHI0RpFq3exOCDhf4LHXl0nIp16PvCrAsZnVscHeRBVUoXjcGMrmsi5QOZS
         3yeuPkcErtNo6t3DfwMd/813Wh5rtQ+gAQbCiGfUzG8IWyq65xfYezjo8qYUEf5ebsWp
         ipyvu72fXypUKhzoIp6jj+qT7CIDiTNmfkiGJ9pF+ASeqWDTr2oE+6MJ3DGkujkO5fCJ
         MXB0/1fu4uN/2BOAqOgDD1Zdlt7GMHurClxx+j9jdxAUHP8bu9KzsB/XnfoLZlfAyS3W
         CcGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596745; x=1798201545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwfhL7sh1kQR/XSHoJprocDpUaYAMJHYahfHfawcKMA=;
        b=ZdMyok9zJvYNkY4/q/DWIFdojITVensG4imhMvGdjW+u/kIg7GzUYJFJKBqP3yyz1g
         GY2fYED1J4JrBTustgPH0JJMnFSt7vNc577ddEyOifhjj6dfExMppVd94Ynuhj7m+TOr
         KEKKGQ5t8yoPecN4RlSP+Oh5SYhazkcebY5owMGMyFh+XjJ6oXvte7VaiHOj7NPMxSS5
         birORPamEV5ziBzvAbUIFALvcrb48t3oVxJoZ7+ix08ctSSdPp/91qnBaC4IoEfmKS3d
         zkLkS36OqDh/SiW560vp6hlm6lvIA4Bsae7bPZri4fOFYrsmN42P26dwMw/u02LKdXhV
         2EYQ==
X-Forwarded-Encrypted: i=1; AL+hErFMY6c8EVN54nMlxAStsFlNBK7SCKUPsu2lM+e7+Nw4NHbIfX5U7JHD+uWC3KfK6uA4/+xXjbwAugbF@vger.kernel.org
X-Gm-Message-State: AB4q+uEHnSyjAbgfVzjbS4vTFOMzxAyDG5h5sguacxyPh3dQWj4SxfEh
	Qkyjvp583jxEvTF/5Jl8GC11RvaQGgareu7rGBew6/ovwbFwMN1hVBhpmhgFGQ/4sE8=
X-Gm-Gg: AZFdTZcpAbkamfXVHaXj71lYAVUvYsqrU4PUQwOT8V9p9ww3hHM46J8zEbwAn6Yn5hg
	xuqIWL9/y5jNI+H5wecgtY7cJ+qLfwAYYq97f7ZGwLt+gLEZglCO5RDvZXpJKF1d8GRzqL0tWUb
	tI6QCAiRj8pbp9yk0H49gJtoI21sHl+9DE6OLESHR3GFMwFeC3wYMTjjT7pdt8TnxgGlkkAEyXv
	4MIaIVmArFn8GJ8oZOtfBU2pl70My0A30uq65bKkEwobG0Xrl6oLrBpcscGL6ZKcZxUu7oFT+7q
	N9oQg0dz+B4jC2mB6lT+2CoY4smihqfL4Di5QC2ZZMC63/sMYvB0mGE69tEGIoEEmYvjVb8YlgF
	Qou+T06DxoYt0kduTx4AyAAUUWmU0TAkYfzHJF9LOULvDZm73VEtKXhBk/9JBcnNlhcKFIwJQWb
	ad/c0q6DNSDKauKwRAQShUtpYDs6WdcLYlcNwXUP8s8qUbDCS2LpxqCuY4YN/aYdWlyyG+ZXWDL
	rL8OUYbq0jTau+wJ2OPomtS6I7ekQCNxA/fzqcjhlICAU8qjRFd6XyvGaUPI81O7tnAHKP7zTYO
	KKdS6RqVVp6GlSxqH4P5RUiZ1drTqe63d5kyLCJx7DKkUSZ/k13bCrs+5LNj1RuORgwvLTCL4OW
	aFznuOA5zxWrJA0hY5C+Z0fv56Ujn3xRw636yAXRROlz4wuXnu4g=
X-Received: by 2002:a05:600c:e546:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bda5f4451dmr25228545e9.9.1797596745283;
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 16/51] ceph: count only hashed inodes in total_inodes
Date: Fri, 18 Dec 2026 13:24:50 +0100
Message-ID: <20261218122526.3429257-17-max.kellermann@ionos.com>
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

ceph_set_ino_cb() counts an inode in total_inodes when it is hashed,
but ceph_evict_inode() uncounts every inode, also new inodes that
never got hashed: the inode preallocated for ceph_get_inode() when
another one was found, and unused r_new_inode.  That makes the
counter drift down, and the inode metrics reported to the MDS wrong.

Remember that the inode was counted, and uncount only such inodes.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 fs/ceph/super.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index cca3d8bfd865..c8ca6ec9c012 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -59,6 +59,7 @@ static int ceph_set_ino_cb(struct inode *inode, void *data)
 #endif
 
 	inode_set_iversion_raw(inode, 0);
+	ci->i_ceph_flags |= CEPH_I_HASHED;
 	percpu_counter_inc(&mdsc->metric.total_inodes);
 
 	return 0;
@@ -850,7 +851,8 @@ void ceph_evict_inode(struct inode *inode)
 
 	doutc(cl, "%p ino %llx.%llx\n", inode, ceph_vinop(inode));
 
-	percpu_counter_dec(&mdsc->metric.total_inodes);
+	if (ci->i_ceph_flags & CEPH_I_HASHED)
+		percpu_counter_dec(&mdsc->metric.total_inodes);
 
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..a7f8af3674cb 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -775,6 +775,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 					      * the deferred work completes
 					      */
 #define CEPH_I_EVICT_ON_FINAL_IPUT_BIT	(16) /* evict at the final iput() */
+#define CEPH_I_HASHED_BIT		(17) /* counted in total_inodes */
 
 #define CEPH_I_DIR_ORDERED		(1 << CEPH_I_DIR_ORDERED_BIT)
 #define CEPH_I_FLUSH			(1 << CEPH_I_FLUSH_BIT)
@@ -788,6 +789,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 #define CEPH_I_ASYNC_CREATE		(1 << CEPH_I_ASYNC_CREATE_BIT)
 #define CEPH_I_SHUTDOWN			(1 << CEPH_I_SHUTDOWN_BIT)
 #define CEPH_I_FLUSH_FORCE		(1 << CEPH_I_FLUSH_FORCE_BIT)
+#define CEPH_I_HASHED			(1 << CEPH_I_HASHED_BIT)
 
 /*
  * Masks of ceph inode work.
-- 
2.53.0

