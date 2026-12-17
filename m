Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526813;
	b=DIC71W5USzfvybPPeAgZxshOeBEicyyCkyRoqCeFBgCXpEqW3nUEalRdYFE7NO62BLip
	 ANDslu/pH214b+FdUMgDnYUpUGcXi29qEAFYFGGPRCpqNPX47Ez0XJ/ZRmvdIXisgJ5K5
	 bDl6nqi8DP8TAGLzPJkcUvT3g2GX4YQCxnSeqvHfYmzphGwUhvWEmlV4Ahn6gkQBuTumI
	 xerjiP+MZkGV88jlRC1RrNj8akrRS8OFgkfjnFOWyoZObutTqX0WS2JhWfUqXXV65LJrq
	 CU+dy+An4DOaxVNhLIlzEQEIRCffDLqFrV3poW9+zG0IwesNIu1PLcJDrt4SUXm/qqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
	b=CKIxR6QWM9tosciC6+tFI38o0X332tNeRJjhUP13RIYL+KS5K5JW/Sm6uSH185Nk46ok
	 R/pm3+wZ0w/oezfMeYwoqDVAJaTCI7glhclf8XxAjv5ismTkENOYK/XZk7e+GGWNxQXl2
	 pAdWldc4V+1JnYb7o/6h+G+6rvcushEhFKjINZFL4qhIhGOzqEJEaDNdxfY7NO8KxbdM6
	 OKWdiDY4rzyR6ijNEu21BO93BA1rqMBhVY3gKbYlrpqtgCOjo5J9BzWJu+g4YP5OjEIGT
	 pDUCx7Xbz3zX1DN4q+sHw/ReOzofnGzyDE2xNAyzwLGMF3Lu3htP9lcdUxJuHBuxBAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HmI5x04h;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AACE606A697
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AACE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HmI5x04h
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec860521d9so651636f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=HmI5x04hCEppkbJMTcR/13EUy0EhRlklj6orz8ZE+ikLufri13eCAbnHFlrdgArwd3
         4ZQMHhejltMu7NSXOLUjbzN9rLCy3gi9g29GnZ8plYbE6qTMa2yk/m1cg0uMxNX6e5DH
         UjfpHFPjVJKVU1WrX/t0gYwDS7LXeiFl7UD6JoM8CabqXR9bW5faC4mHz/vJk/vD1PXK
         AuTajVFOSXKzkGqEAY1ftYtbuNDKnIbJDl7OYwerOwHseQIIAUtWGYezcpB3VRbJZVE9
         EUbWLwPITKfDabBhuP3QrKhnxBs7KF+a4f4dG7RbyRkyQmnFSRBuxjBoqJ2u8S0fRFW3
         RbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=Fcii20iCpV4I5tkZ5TIYR2A/xgpyon7Y1clGixW/rvheJb+GO90Q27K3QBq7B/FWP0
         rcx8EXGqmtttggmsDg/h1ceEyr9OQPcNXXXB9oPMfAog55xj+c0ncho1Qf/vgg6Pghdt
         aQwnQTckSsuOCUmkJBkGZCRXydeodkZrdWPBKL6mqGQL1qVXSy8kTc9QuzXab0Cm75ls
         JNrreV+0yMtgukeSfqRn5pAsrdxqZDqEX0Lf1hnrEgBZjUqEzARsa61D6ug8fBOTiTht
         omX1ECCuQYBLxnGDiN6UU81jTDSh60Xpj1RkRqk6nA4n+h68P8MKOiRTdIXsp9gGUYs2
         X/RQ==
X-Forwarded-Encrypted: i=1; AL+hErH8bcMEweoOl6ysKgnzggJW0e/OvriPtoJbOzIFDpOEA2+TZBKC0+2HoBs19U8X2Q0q7MntCuYcy5aH@vger.kernel.org
X-Gm-Message-State: AB4q+uH4MQGNUfFwzDOQ/nNNmk8rtIGiGXTk1p/z0cxtu5nBbEVKh4Ky
	ubafWaaBXD2qwUzGCVnF6GWV3Y47ZBz2MVYf7UtA1XhHkZ5sChgSiFcqX03ScY45q8g=
X-Gm-Gg: AZFdTZeHv1PchWCjrqEsWCIaWxRtCCTVvDRDb5Sx7ZQzFPFnoIySSNnTp1WSfQJLUpB
	Fr8Pa4QuygsoaR1ztbrT01aJTtZs8BICf5kUBP0f5JmLYQA8NxLO3+xt2+6FiTaQ1GwKPZP6j4/
	/s8l0EK2WGPVYZ+j/tSyKEFcu74cQ6ZBOdHj08+u3i+yvfPLOQmqR+O/6KyM+9puLL5exbHTYUK
	CZw+M945DIGrBDAdvlaeHJIJdEBF3jJKNiF63Ytlo8ouSc8CFJd1j86m1nu/8nZ5PCQnkEIKQh+
	FfiH2xw0r8xIe+RR7FLXpTnWZT0FpKbWkWn5Oxh7vquLP4DyPSJZw6kQ9pX0YLPhSCGwL5Y57Ya
	89DulfiJE1djhu9Jp6EtZqeKbwQQfgKA/HdMPEErv5Cp0vsV7ZImqsK0TrvkD1Qo0DVkdYQ/+4J
	5UH1pcYK0BuBiOdENh0+vAHxmbQ7agsQ3IocqPz/jcSrXuCI6DyyilvmESWwTkJA6hPrfTySCSW
	DfrwjLcJBl/QkHmUOQo/uk2sSUiaMUDLRjHB99Dfh0nVH2o5T9Cjy/6dgXus6CYIARvKwkLAzNI
	0d9BtXowd6XTWl7T3Rw7LyNFWe0+94UPauJxyh6nz93Zx1+iHxtN43Tp7Nc53VyshQWJ1k+zVYw
	NHA0khnbtytRc1+02fJhQTSlPfO4gwiwDBRw8IpyRv2AvJ/98ymkRYuFaK47luYuACIsDJgEI
X-Received: by 2002:a05:6000:41dc:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ec1f1aa869mr4586283f8f.42.1797526811883;
        Thu, 17 Dec 2026 09:00:11 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:11 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 10/43] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Thu, 17 Dec 2026 17:59:22 +0100
Message-ID: <20261217165956.2732454-11-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  If another worker is instantiating that inode,
ceph_get_inode() waits for I_NEW, but that worker may need snap_rwsem
for writing to finish, e.g. to apply the snap trace of its reply.
This becomes more likely now that create_request_message() leaves a
stale r_parent alone if the dentry was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the parent was renamed meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..b50a99f30c15 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
-- 
2.53.0

