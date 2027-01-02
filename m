Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900776;
	b=3YhxbglxYhIXkRIZTCuOqTy2zZe4O5zZY7BWebRxXM0ex11EUdfqjXubzbuHilU4hwxX
	 ZwW3RoCHQG5k+KaYJY/8WZVAja5KIBFiw3DdEubGM5YgYX0lv6ZTwrURFrr+eXiMecy1I
	 ovlihhh6L2WEKyFZldU1dPAVaJRNINKgAH2toKYGx2O+LaDM8JXtch7KKAMTzHZaHu4kC
	 s75nj0pw/5HtBKRgnd6ud/ybI9DLxs0EoOCotfn+6qy3Ehl97QempkiTnKhCzIQvdcLSH
	 1epDrJn6RZh7EVovRHbCxsgFTIYkJGK/Yh0noKGUuw52xXXQSmMGaYer24lDDa5+1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4nbQbzJg31kGin07M1cWQwkirNG0de3f/m4NlY5bDAQ=;
	b=uPvJWXH4/LIfuQobJWtmAE+/jFuigMb2CWf3tF13cO1INI07a35eltfao8r2c/zPv03g
	 VZ+xuYkTHIbF+0RNVHzYYACKJM5j0sABKOZ7HVNwEgWNgUMGu+w+5RoJKHMCrJodRmtFT
	 nprMymz+l0CJpJi81zwSZGbwXrleKjQHQDhtOT3eBFvGbl7msxXhYpqjp8vAZTZw2EQ0M
	 O/jG4tpItG8IMuy6LVG9CMD5JhtF4O8Jq1J3FnvM7oNBVKX8c06amMRj3gbIoi43x5k0p
	 oknJpAkOT6bMopWWy34OtbHZKglfzl6wzbWiSnOJsxL2RCiUjFtuaaSmfw+WA/TBTJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sywhhzYI;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F663606A31F
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 14:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F663606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sywhhzYI
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb70efaa29so1378210a91.1
        for <ceph-devel@vger.kernel.org>; Sat, 02 Jan 2027 06:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900775; x=1799505575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nbQbzJg31kGin07M1cWQwkirNG0de3f/m4NlY5bDAQ=;
        b=sywhhzYI0weV+SMuzes9Z6TkZ9KSNJ7rKUXkcj8h89IGMImXvcfGfi+mX+jM6eeRcl
         zic4WiEGd5YmxUsp70XPemF3PUuvMd8ddAVzM3L0hM7NKlnIYTanNMXvRJm/qHjHjoa/
         zn6A/RiZBy5zSrpSW0P5d7o1katlbr/FUD5/P8zaT9nVWJYULoUOAzEONDU+1Shm+OhS
         0d31oCsm1JDFy4AepE7G1uakmzue4ucNL14v/OlpKzEUcNZpB/uLZ8xR/Qk/AoM7DFuS
         JwtyBeOAf5o08cv3yT1ZfqsuI/ScCFvDGmGBZxZZ25mrgVuLwV5lArbdqmigPtkolQDY
         5NuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900775; x=1799505575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nbQbzJg31kGin07M1cWQwkirNG0de3f/m4NlY5bDAQ=;
        b=1Qpzf5tk3uhNHo/Z/lG6tN41ewx6IAdBCgQBdct05XSxL6AMDluRi1+CEEQhDqsc76
         ertEd2j8HOOpqi4AP3jEXah5VImrLR333iW3zS4o1gk6ebxr8Vur21OyQbQHYJeRSP3N
         5vvx68R1V2wyRq8ye64LcIxC8seJvN/hnnTsVkWUJbX4OSId/U4aUZvcMCiGQLZ848aI
         AfWIEyXb1NPH2QmZ1G0NKAVvB6yQ4PmByFx4cu9I7+bwh1iC3df4KAXagRlKut+HnJbS
         ur8tb0r3x4R+A7QnGci0Zp2LexS9OVN9dOAOZu5MRgxaHOVkLpG4gDsii6LzXkDwYNr4
         GKJw==
X-Forwarded-Encrypted: i=1; AL+hErFz0ughqLnIT009LI/uvgXNH91zf4xOgBdIshGwRLHbn/tOvtA8FAjTxHhxtZC2IA0idOYC+4Jvx2YE@vger.kernel.org
X-Gm-Message-State: AB4q+uFnJ8qevYPBO93baF7hajBLRRHhWbLpb4ob2bOr7QULHSxijI6S
	+2I5pTJNpdj+mSPw6751qj0YQWQna0DWBAWA2ODLOsELMevqVE+J6oXpsUFx+r4a
X-Gm-Gg: AZFdTZfuRb0cM/pwd0TFCcJ95+IEeyXynYoABJNudC0Ul+Rou1fvCrXgFbb3eEeUXxO
	hVfPq8IOn18c2dtdv5B7easeELCpbErqqajGRQcxozQt8C1/rSBoEbqBC/foocfx19g0ot8r2P0
	VTb9A/diH+Lj2Wp6qn/TdDCQ48kpfspiKzLRavIiiM+uKXvPY/mVk3Q1eJ2ahhQsgo9+cXIKcjw
	YUR0RaBq/wm/npV2AKXU16ZVP0l7WyF/5PssShFgay8pN8+U/yxQ3ca+svSEupS6NI5TVaiHxqN
	V5PAUznY2dUFCEzHNlJQOh1YFt7ptGW3AJUdKkVO+pelUhvAc1JR9kNGJHeBe/a1iO2ShikPk7c
	jPaQxk5mNF8DwGZ+C2e61cbLYlX+YxwZOaac8zakW+GMtNYDtD100Rce4Q/JISLc96SZHstCfxE
	qV9S33cTJ4u7/xDZA5UKvHJFMezryjQ/huJnU5Tx9k5+RMGjV6BGb75M64JdOTPtSvI9r4s7yHG
	C9XmIW94URPocsyfILzt1GRZ0qB6Q7U86SvgDR0BWz6FWiBNouk/zsCcl/KBn/ZT/Vb4uOGnd63
	dxcvIXhh6+/lQfd+S1fO8d+SSoF+5X2kzMJTvnD5NJfP++E=
X-Received: by 2002:a17:902:e746:b0:2f7:395c:56f6 with SMTP id d9443c01a7336-2f772300127mr470670675ad.2.1798900775197;
        Sat, 02 Jan 2027 06:39:35 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm214813655ad.5.2027.01.02.06.39.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:39:34 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] ceph: destroy partial xattr index and propagate __build_xattrs() errors
Date: Sat,  2 Jan 2027 22:39:29 +0800
Message-ID: <20270102143929.3937493-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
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

In __build_xattrs(), err is initialized to -EIO once before the decode
loop and overwritten to 0 by the first successful __set_xattr() call.
If decoding or overflow validation fails on a subsequent attribute and
jumps to bad:, __build_xattrs() resets ci->i_xattrs.names_size to 0
without destroying the entries already inserted into ci->i_xattrs.index,
and returns 0.

This leaves ci->i_xattrs.index populated with entries unaccounted for in
ci->i_xattrs.names_size:

- In ceph_listxattr(), __build_xattrs() returns 0, namelen is computed
  from the zeroed names_size, and __copy_xattr_names() overflows the
  destination buffer via memcpy().
- In __ceph_setxattr(), the return value of __build_xattrs() is ignored
  altogether, so an undersized prealloc_blob is allocated from the zeroed
  names_size and __ceph_build_xattrs_blob() overflows it via memcpy().

Reset err = -EIO inside each loop iteration, return 0 on success, tear
down partially inserted entries with __ceph_destroy_xattrs() on error,
and check __build_xattrs() errors in __ceph_setxattr().

Found via AI-assisted code review (Gemini) and manually verified.
Compile-tested only (W=1 on x86_64); not runtime-tested against a Ceph
cluster.

Cc: stable@vger.kernel.org
Fixes: 355da1eb7a1f ("ceph: inode operations")
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 fs/ceph/xattr.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
index 60d43d039..9d32d1d2c 100644
--- a/fs/ceph/xattr.c
+++ b/fs/ceph/xattr.c
@@ -842,10 +842,10 @@ static int __build_xattrs(struct inode *inode)
 			xattrs = NULL;
 			goto start;
 		}
-		err = -EIO;
 		while (numattr) {
 			int names_size, vals_size;
 
+			err = -EIO;
 			ceph_decode_32_safe(&p, end, len, bad);
 			namelen = len;
 			name = p;
@@ -874,7 +874,7 @@ static int __build_xattrs(struct inode *inode)
 	ci->i_xattrs.index_version = ci->i_xattrs.version;
 	ci->i_xattrs.dirty = false;
 
-	return err;
+	return 0;
 bad_lock:
 	spin_lock(&ci->i_ceph_lock);
 bad:
@@ -883,7 +883,7 @@ static int __build_xattrs(struct inode *inode)
 			kfree(xattrs[i]);
 		kfree(xattrs);
 	}
-	ci->i_xattrs.names_size = 0;
+	__ceph_destroy_xattrs(ci);
 	return err;
 }
 
@@ -1264,7 +1264,14 @@ int __ceph_setxattr(struct inode *inode, const char *name,
 
 	doutc(cl, "%p %llx.%llx name '%s' issued %s\n", inode,
 	      ceph_vinop(inode), name, ceph_cap_string(issued));
-	__build_xattrs(inode);
+	err = __build_xattrs(inode);
+	if (err < 0) {
+		spin_unlock(&ci->i_ceph_lock);
+		ceph_buffer_put(old_blob);
+		if (lock_snap_rwsem)
+			up_read(&mdsc->snap_rwsem);
+		goto out;
+	}
 
 	/*
 	 * __build_xattrs() may have released and reacquired i_ceph_lock,
-- 
2.98.0

