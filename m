Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659184;
	b=c+9oiE5XTtTEorX3cCDj72V33IYR/mmXw7j0t0PbPcQmZS2sobaBQ9OsFFB+MMXpdDXo
	 DdFCy+mYFoP0iRB7et6DhR8wx6YpQobUm9yE0chl+5HEmJvWKZz1ogX18doOh3XNbJu/1
	 nwlxfeIbKG/rBczO/pjnhNjx33DZmyzY0OF1P+lmVsuFsfdOZwjrvgX3VviHgXfxutntZ
	 t+OS9f98gqpqOmQxNVbeSZGdOjp3MCPUDwTPYyEoA7zeyWgRKvMcwqEQ05EgQvoIQdpCV
	 M5Y/qywmGsW6CZhME4LTJiAB0LgZGq+J2oaDayLzcrqE5nN3p765OGHDBBASftFx9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lg+8Ss7JJmy++hr85Ld1ydFKbqNTi6EUd8FUpj7MMfg=;
	b=n/6dmDbBZj+xFXDg6e0U3RlAg3hIZv7+IM2nhkUl/SgvayLH8AjlXbGL+gYkInZ7A4Kt
	 6xNF89qqu1gD2DtawbV5eQBExYg5or+7plhvIEawD3AkSjRN0Jlc9bqOGN+pVYz0R7hc+
	 nCAa2Qp8btknmgHW0vjxNJ3yOtZeg9WvWG65Ruri+O2kHU52LOdy4Ahum02IiSSsXvO6u
	 41x2JbsQhK8gT2xWUT0xxYoY9JqIyokgE/Xy+HPOgUQborYWpYX5subtRP12Ko3kmFYXI
	 kIixdl9NX/PWjQdqxUNyn969E6rSUsiJ4ad0wjU5geSZuhkNw6RC+1pPrrgKgKD13yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=LdAcelLj;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEDC606A683
	for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 19:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEDC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=LdAcelLj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so64170245e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 11:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1798659182; x=1799263982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lg+8Ss7JJmy++hr85Ld1ydFKbqNTi6EUd8FUpj7MMfg=;
        b=LdAcelLjJYX4LrVQPxR8L53Pivhav13p8i6ozBaxm0zx7Hkcq8w2zwHwhP3QoWeLnk
         ArMpgfnrQ1TK/miVMV+DdhS1l5nvLsJHNgUzwCeJ2+29zJoI5vfwQp3FTgk5FjtTEXvg
         YvPz3DGBLRnksL/BD2KuhulRuyDURmjTTKrNxepK9IngK6ewC64HjhDNYvFP8GaKQAMS
         0Qs5W0f0b8mLlZWRVRRWgKm+9gzY0T+Vi5z/ZK+EqmMKX0UJM7CUuwvSAPOSjJ/Fs2BY
         eITvtEzIjlCWwiBBL0z0NjqbBHz0Y++RCr6bt7r113pJpwJ2KEvMw63GY3hVGwBcHYpo
         f+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659182; x=1799263982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lg+8Ss7JJmy++hr85Ld1ydFKbqNTi6EUd8FUpj7MMfg=;
        b=RB009sewDl5Mfkm182+2emGMf9doCbXihlm1p9IFdcBzi6UZNBb7IpZGh3mSoJVtXK
         Hka9FxAoCKHcGg0AwNMIh/vv8PaGBGOu5f8Mi/UP61XROLIyxX+IA3tC2/4aVippdyVp
         j4j+oxOfV1TW2jw2ie42Q8TAC+2F9jwokIUgPBK3F36BWjFImkkFQ0dnJxczBEmqddPl
         mIFZDdlG/ntpLj318byCUiV9G+6XdtcCeVogeTnfaS33/ipzs+N+/njQjhgi4L94gnB4
         YZJkNeS7tpW9FOWCiOIi8Y1TBebPeV+1JaIpspDysnv9ZjVeiUE5ebb3Yc/bf8LFBzEX
         bBdQ==
X-Forwarded-Encrypted: i=1; AL+hErFyVWdmSAylajt2obHA1hhwE3SDox4MCQ/xqwMaqvAZnoPnhcFq+5J6Ei+orT94l9phALYXtWj4PBFU@vger.kernel.org
X-Gm-Message-State: AB4q+uEDho1j8bQ8sXmxqHhG5wRPU+c4q1V0C5RSuIg0WfMRzudwDXHn
	m8G+5Q0/SsmU/rBW5vllIQsXC8d+rl0l+lMxXIaCF/uousDr1cASULI5dc83Ue1wLHc=
X-Gm-Gg: AZFdTZeA2oO0X57d30FgH7z9Bes+VQjDge7fnM1MJ307GEYBUlbQd+Ba6fyKgIXUzpw
	JI0Gb8hidVcsKkiIuDcBpMM5K4zOkRu02x4FNwhfqeACGuEXwjBQhvHIIBGKaWsdN8bqyM6PeOu
	j0A1O7bXX3gS+hiIRDwcTXZtG2VLTujLlveILZou1bmVEI6ej6ZtI4mTcB06o+nhXM+zdezcLOQ
	OINSyTCPeGCbdRok3sVqiOVU6mgzti5Ovk1gndET6dzGdquTGl02E6qxBERn1KBm5ltrviD+eC8
	nSs+QrjsP9EZV8yH3BVmM3H4vxV7MDO4vnifQOjuzbznaqlGvpPhEE9ZWxP7PE+IX68SS/BIv7x
	VqmJdKvWA+Y0mO9EXfvq65iK6KUmAfX6seM0ELCGUu9pf9jsM+eGQo0AjufASD4usgfLb6K8EWR
	hU9LrgX7xpY5mYouMKH7rJsRK78sd6bH4k3mPUK9u6N8C3xO1J/2YbVnzAuzWHZKlYLuLyQx3ZD
	S13INqemBjnF6790cfKnbuSR2Lie3A3nuWvvtF0YRpaTk7MQFBwGZbBK20YyRwQb9G46K6H5aD6
	Hlk7m+LxkM78hC3KOtamV65iX+hZFI0uJMFwtRrm3ofprI/odTaTEulv7HUeX6qXmiT/mtLzh/d
	uATyw
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr437170075e9.28.1798659182566;
        Wed, 30 Dec 2026 11:33:02 -0800 (PST)
Received: from winnie.home.arpa ([62.4.45.73])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm897144375e9.4.2026.12.30.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:33:01 -0800 (PST)
From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ceph: fix out-of-bounds writes on a malformed xattr blob
Date: Wed, 30 Dec 2026 20:32:45 +0100
Message-ID: <20261230-ceph-xattr-8cf8fb02625a@cloudlinux.com>
X-Mailer: git-send-email 2.56.1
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


__build_xattrs() decodes the xattr blob that the MDS sent into the
xattr tree of the inode:

		err = -EIO;
		while (numattr) {
			ceph_decode_32_safe(&p, end, len, bad);
			...
			err = __set_xattr(...);
			...
		}
		...
	bad:
		...
		ci->i_xattrs.names_size = 0;
		return err;

After the first attribute err is 0, so a decode failure at any later
attribute returns success. The attributes decoded so far stay in the
tree, but names_size no longer counts their names. With two 200-byte
names in front of the broken attribute, listxattr(2) with a 256-byte
buffer writes past it:

	ceph_listxattr():
		err = __build_xattrs(inode);		/* 0 */
		namelen = names_size + count;		/* 0 + 2 */
		if (namelen > size)			/* 2 > 256: no */
			-ERANGE
		__copy_xattr_names(ci, names):
			memcpy(dest, xattr->name, xattr->name_len);
							/* 2 * 201 bytes */

and setxattr(2) writes past the blob that it allocates for the cap
flush:

	__ceph_setxattr():
		__build_xattrs(inode);
		required_blob_size = 4 + count * 8 + names_size + ...
							/* 41: 400 short */
		blob = ceph_buffer_new(required_blob_size, GFP_NOFS);
	__ceph_build_xattrs_blob():
		memcpy(dest, xattr->name, xattr->name_len);
							/* 441 bytes */

  BUG: KASAN: slab-out-of-bounds in ceph_listxattr+0x2ce/0x3b0
  Write of size 200 at addr ffff88812493b6c9 by task python3/649
   ceph_listxattr+0x2ce/0x3b0
   listxattr+0xd6/0x190
   __x64_sys_listxattr+0x119/0x1b0
  The buggy address is located 201 bytes inside of
   allocated 256-byte region [ffff88812493b600, ffff88812493b700)

  BUG: KASAN: slab-out-of-bounds in __ceph_build_xattrs_blob+0x307/0x700
  Write of size 200 at addr ffff88812b438108 by task sync/659
   __ceph_build_xattrs_blob+0x307/0x700
   __prep_cap+0xf60/0x15c0
   try_flush_caps+0x56f/0x6d0
   ceph_fsync+0x1d2/0x10c0
  The buggy address is located 8 bytes inside of
   allocated 41-byte region [ffff88812b438100, ffff88812b438129)

Without KASAN, with slub_debug=FZ, SLUB finds the names behind both
buffers, and the unmodified MDS accepts the cap flush: an attribute
that was intact on the server is lost there.

  [Right Redzone overwritten] 0xffff888121d14b00-0xffff888121d14b07
      @offset=2816. First byte 0x30 instead of 0xcc
  BUG kmalloc-256 (Not tainted): Object corrupt
  [Right Redzone overwritten] 0xffff88811afdc140-0xffff88811afdc147
      @offset=320. First byte 0x30 instead of 0xcc
  BUG kmalloc-64 (Tainted: G    B   W           ): Object corrupt

The MDS chooses the length and the content of what is written. This
needs two parties:
 - an MDS that sends such a blob: a compromised or malicious MDS, in
   every messenger mode, because it builds the blob before the
   checksum, the signature or the encryption; or someone on the
   network path, where the MDS connection is neither signed nor
   encrypted (msgr2 crc mode with signing off, or auth none);
 - a local user on the client without privileges: anyone who may list
   the attributes of the file, or, for the cap flush, who has it open
   for writing and sets an attribute.

__ceph_setxattr() also ignores a failure of __build_xattrs(). When the
first attribute is malformed, the tree is empty: the new attribute is
added to it, and the cap flush tells the MDS that this one is all the
inode has. setxattr() returns 0 and the other attributes are lost on
the server. Returning the error from __ceph_setxattr() instead of
falling back to the synchronous request would be the other way.

Fixes: 355da1eb7a1f ("ceph: inode operations")
Cc: stable@vger.kernel.org # 6.1+, 6.1 and older need dout() for doutc()
Signed-off-by: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
---
Tested on master, 7.4, 7.3, 6.18, 6.12, 6.6, 6.1, 5.15, 5.10.

 fs/ceph/xattr.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
index 60d43d039820..ad9edce91b18 100644
--- a/fs/ceph/xattr.c
+++ b/fs/ceph/xattr.c
@@ -877,13 +877,16 @@ static int __build_xattrs(struct inode *inode)
 	return err;
 bad_lock:
 	spin_lock(&ci->i_ceph_lock);
+	goto out_free;
 bad:
+	err = -EIO;
+	__ceph_destroy_xattrs(ci);
+out_free:
 	if (xattrs) {
 		for (i = 0; i < numattr; i++)
 			kfree(xattrs[i]);
 		kfree(xattrs);
 	}
-	ci->i_xattrs.names_size = 0;
 	return err;
 }
 
@@ -1264,7 +1267,11 @@ int __ceph_setxattr(struct inode *inode, const char *name,
 
 	doutc(cl, "%p %llx.%llx name '%s' issued %s\n", inode,
 	      ceph_vinop(inode), name, ceph_cap_string(issued));
-	__build_xattrs(inode);
+	err = __build_xattrs(inode);
+	if (err < 0) {
+		doutc(cl, "sync (build failed): %d\n", err);
+		goto do_sync;
+	}
 
 	/*
 	 * __build_xattrs() may have released and reacquired i_ceph_lock,

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.56.0

