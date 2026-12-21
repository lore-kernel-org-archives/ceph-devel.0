Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859197;
	b=5PrXZQMcU2hDgUDJRgdbVVIfq1tuv3Nj9gRoJOjWRQsB0bNw/j0MChIkay8IMqBVs8oQ
	 hZVMFrRZZTov6CQtFPWfH+QZJaSRV82Ccus5iqs/sLb0a6nMvgPPAhokZDsgBnoCfId87
	 I5vwSDA+FHUKSwfzg63HvVf2ikIsR/ib4JE9aLUbXRQ8azEj6WLxh3egW5q+EquNhT0W0
	 v6KcaJgqlCzdMM2ZMdYI+djP/gYljfce5mbkCccDNwWVVz1ouquDPWYOvC4mVVYCSISMq
	 g/Wk+UFhQ2ydMoIEYxDmkdAa38N2zRaBJob7P2ZS5PEA3BdjRSd/ShfNlSN32RT9hQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tlCOMeqMWQoZFhOPdA/k/MkcISgQgww2pdn1zG/4Rrk=;
	b=Wh3QCplhk5ZyyF9MQm0SETTLbULZ8o9vunyRHR4JhPcy/N3II9yrmGgj03ToBvB7mruO
	 AD71dSzB2cBQDv3ah8sVLnlKRZXAQmQBcWCJxcclJ24uYuwS5C8GXZflu499RUID54joB
	 g60S5/rg2tmd34dP4Ftr4RiYvrDOEvu3rKkOErq2KaYhlEB03SXF/4Gz654zf+K2gxzlO
	 pesZlw9QsQXfGQXDEz5hXjkj+TynUWEf2Kr6cu5OUx4sLiy0nEEUbJ3OZa+vGAOrqHJXg
	 IFpi8Zy6NHSAY6Ysd0XLLZTNabekiydrx413yyt2qd0JDTTHFMh4aqG/GQ3sxleIhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MRbQiOKa;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3215606A686
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3215606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MRbQiOKa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39935405e9.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859195; x=1798463995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tlCOMeqMWQoZFhOPdA/k/MkcISgQgww2pdn1zG/4Rrk=;
        b=MRbQiOKablqgL5mKqaX8jaJ2C1tmDSgbkiA4f6ZWHEy1tAlE3tygy26Hw9nhXIoiba
         LidxTd8qa+ubI+mrjYbWL3DSUzt3zBLQzJ6p02qkMqGn2OC6qbJ88k4Ho/VjB3vfyXR3
         BEPg3Usj5TJp3TE4C9otjvssF7/gQffVoWshKzhobkcvg8MIrcXiLOGIaCM5c4/+SNdn
         HLhcAKMdkuKvh1eelYYxdWVmwH2uWArLyPsrcQ4n3hjz8f3DN5CnLUBka/K10hS86oNd
         V3Auh+o7pQzn0hcIxCDIVpI1YmFlCVD0BTx677k1HNcB5UR/g05B+KoXe+UA1NCFY+yH
         BXBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859195; x=1798463995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tlCOMeqMWQoZFhOPdA/k/MkcISgQgww2pdn1zG/4Rrk=;
        b=2jjx6MEhOwlXC4QmklvB7HSPrcs3Af/qSgUK6WGFVaZYcc1vhQ9YO0zpBJRzEWV2Yd
         r7X3Ky838E5z9AW/sy5UI5odLN4zdFNamXKR1JpYRzwVv4+qZzfdL+R9SCQKwasQAQfB
         7OncDnlEdQGnzn8xVy9KO+gTMFVGMDGPrLA2nn8IWOV3qUQLwlnoRJyt3J+A8zBsjMzh
         z/NZD+bZQjqRgDAenuY3YZZLYz9eSnY5wJBGHTMje02xBoxz7AmOimRdJO1aaA7MWZoW
         OlwZeVI3rIyRz+AeOqaP9WDQE5/WOUPwSWi7fiDhbTDCrjHck+EZA+AgvfgNU+1HqX25
         NvOw==
X-Forwarded-Encrypted: i=1; AL+hErHuqH6XYEjnpHKmTUTAFx++ljZupbhcosOmKFnTgmQH9JmTy3nfJ/oRL7LspVnXhJMyxvIby+AAbptK@vger.kernel.org
X-Gm-Message-State: AB4q+uGGVKpt/CE9VOzPk/0SMp319juDBkbH5Ye4NtAI/95vV9kredRS
	KbmiUfOcO8Su2Isx05RTZP2BrlrdGIyQGhWNRx1nPFdgPVSSrRg19AbrzKauUNaFaMU=
X-Gm-Gg: AZFdTZdnn33AhBr1V2mHnKRrn3ceHWZuI/csj1Yt1I1D4/sJx06r3MqHx87tfMnPXdo
	oUjjXuMt+A6JkKjDEtwiZKM8CzWaXTZgemrgKtKClehJVFQ0FYLRr1VWY+5JMpdaa7W4YvEeFx2
	vfnJaxceKBKSDD72MmAaMvwG2pNdChDne+CrqT3n557iyNqPVZV4Q6sCquf1PCaO29ldiTxs3I/
	0cYtnbwJaTLIHQTmRsAimZW8YNdcwowErW0gpsylB60KbhgIMKeHgtwfqMisMFnH3TJyNamhTzr
	zl7lFfnTX4O+2aTzROO+NbUUtJjuIlM13hzvGQ7w2SxLEKwEwwJUX2Wxd04vzdD9BOuVfpHcI8w
	dIf+yiAh0WE/lkSs5Mjsftds5/Jk35iv42OGQT0yudWzOggAQtRJ0nLyeGe8YqP55ZTOpybLpXe
	SPRUxNRw/Cl2y5qV4qInZVdPhqCI2C/nLLDTBOEln2XNKnxc7tVQ5X1YS2AH8rop3XCA9jIBWZE
	iAyTdnmaF3MDwB2D8dg3Jwrt6XIeXTCn4a9+S9qu3GZF4fX3VZTZxuJjel4B7+QXjXD4zAypEQN
	IB95/20KnLogn2hla4ePlNoYbSPsNoj9BgauoWMQlivYWqMGYuvxSHTRU72gxKkWkkiSwQUyQ9w
	uMWS2FAxfVkCcofCjAUj+wGtELF4cicuPhq2nDzoNPtZ46NE4nIU=
X-Received: by 2002:a05:600c:8b66:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdb256b11fmr113653185e9.10.1797859195213;
        Mon, 21 Dec 2026 05:19:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm203804935e9.9.2026.12.21.05.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2 3/4] ceph: support RWF_DONTCACHE
Date: Mon, 21 Dec 2026 14:19:49 +0100
Message-ID: <20261221131950.787808-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131950.787808-1-max.kellermann@ionos.com>
References: <20261221131950.787808-1-max.kellermann@ionos.com>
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

Similar to commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE
flag on the NFS client").

Set FOP_DONTCACHE on ceph_file_fops so the VFS accepts RWF_DONTCACHE
for files on Ceph.  netfs_write_begin() gets dropbehind folios for
such writes now, and so does ceph_write_begin_noread(), which gets the
folio of a lazy I/O write itself, with write_begin_get_folio().

Unlike NFS, Ceph does not need to defer drop-behind until after a
separate COMMIT step.  Ceph's buffered writeback completes when the
OSD write completes, so writepages_finish() drops the folios.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
Link to v1: https://lore.kernel.org/ceph-devel/20260401053109.1861724-1-max.kellermann@ionos.com/

v2:
- move the netfs_write_begin() change to a separate patch
- new patch: drop the folios after unlocking them in
  writepages_finish(); folio_end_writeback() never dropped them, as
  the folio was still locked
- use write_begin_get_folio() in ceph_write_begin_noread(), too
---
 fs/ceph/addr.c | 11 +++++------
 fs/ceph/file.c |  1 +
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 28463872375b..987f8e6f0999 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -2409,7 +2409,7 @@ static int ceph_netfs_check_write_begin(struct file *file, uoff_t pos, unsigned
  * Returns 1 with *@foliop locked, 0 if the folio has to be read as
  * usual, or an error.
  */
-static int ceph_write_begin_noread(struct file *file,
+static int ceph_write_begin_noread(const struct kiocb *iocb, struct file *file,
 				   struct address_space *mapping, loff_t pos,
 				   unsigned int len, struct folio **foliop,
 				   struct ceph_dirty_range **drp)
@@ -2427,9 +2427,8 @@ static int ceph_write_begin_noread(struct file *file,
 			return 0;
 	}
 	for (;;) {
-		folio = __filemap_get_folio(mapping, pos >> PAGE_SHIFT,
-					    FGP_WRITEBEGIN,
-					    mapping_gfp_mask(mapping));
+		folio = write_begin_get_folio(iocb, mapping, pos >> PAGE_SHIFT,
+					      len);
 		if (IS_ERR(folio))
 			return PTR_ERR(folio);
 		offset = offset_in_folio(folio, pos);
@@ -2500,8 +2499,8 @@ static int ceph_write_begin(const struct kiocb *iocb,
 
 		r = 0;
 		if (lazy)
-			r = ceph_write_begin_noread(file, mapping, pos, len,
-						    foliop, &dr);
+			r = ceph_write_begin_noread(iocb, file, mapping, pos,
+						    len, foliop, &dr);
 		if (!r)
 			r = netfs_write_begin(iocb, &ci->netfs, file,
 					      inode->i_mapping, pos, len,
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..cf7fc4e9d954 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -3364,4 +3364,5 @@ const struct file_operations ceph_file_fops = {
 	.compat_ioctl = compat_ptr_ioctl,
 	.fallocate	= ceph_fallocate,
 	.copy_file_range = ceph_copy_file_range,
+	.fop_flags = FOP_DONTCACHE,
 };
-- 
2.53.0

