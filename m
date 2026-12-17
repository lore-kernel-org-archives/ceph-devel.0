Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526814;
	b=2BrSPHX+Lji/SnNZeFR+f99TiXzHBy68YBJSeEJ5fW6h39hIV8sJAqhvxGJcSfpKQrZD
	 5y5jAn2PMvZSpLzOIFW5q8bJLPWgMk+Wvf12/lT7ZpPFLn9nNCgGthIw013Llpw9iNSsF
	 Enw+3gd1BqSjmUwaPxq904kVU9eKUa5a3kI5+1SB0mYvHcOOIwp3wUYPDkmofd+zmmlcD
	 NzzI4M7a9p7f7eiun5Z8KJg2t/lu/xZkK7k9JEDmxmrvnQChP4HpfVWdRgUWMevVmjILZ
	 wR4wPU9Tpl2ZfnQBA/fCqeKjA542VboHkr49jR6z5oNCiovg1BzL9XWw86pBizawLkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
	b=kWB8heSog3/vuIQ9Qc8xeJrlpifgz27+Sz7AGQv12qpG4hD34uYmOYetKUey23j4h6no
	 Rgtx6YSiJ1ie2j0x1bOn9fd365yEu2IDrhxNK0W4YJbyrEMZ1UNxobX9jYVwRz7Xa+RAV
	 aFYvmDoZe4Ap4ONY5bLF0fp9j6BaeLraYqW1zc3b9a+zwLaZFzIU3jBo/sj21y1ADTNek
	 9rUxYpRbID0gFmb0vwe7C9/iRALcpo3giEtDvL2pgVfuyVbaDmT4K4RITaMeBZ0GFNO9B
	 DtwlawiI7w2EJEsMxkhtio+u+rR6p2lkjsn6pihZoaVmbnunG8POuNCfoADWYf4BxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IWTIIhSy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C3560A383A
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C3560A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IWTIIhSy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so765309f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=IWTIIhSyhFHIBaFgNQD65+L0UtFW15cPxThzvHOsIdRcI2jcFzL0bX2+UrikVqZdV9
         BEGAmsw3UWXVZeKZCd9V3ktU6Cc1EZ3nCNgb9nUrcxpup6OSpWpfw/adudV5xsVc0WJ3
         ngIqyfmSHatwWz+ilq87biHgvRO2aZh7Ymy1dLi9ZJWal1xM4j8Rg8oQCmnbXR1NBN9Z
         SYGEvcxRFxJuibDaZqEy0cu7aCcnxoVnYQ+Px4pu0ku8Mlfv9GpFATpEwQGDPwUUdq+O
         SB/M4ATsPHf+9EHVX8R3LLeCShCRVriuHoB0yXV3zH4FRWqdFzdrZhJyQgMYdXszJp/w
         q1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=0+iQzl4uPsT/bTEHu+W7NBnd8zPQFcgm0dEgDy+4sYC/8oNjq8FpPSI6nS3ncjAKKT
         GumGfqhEY9UqrUZ45WFTX0GffJexUMBUZmEM5yd9Z8jRTWRVCqBkM/xQ1zJMJkgX/YO0
         QtyNPWy8VGBPA8Nw/6pCLA5SSY2YsPgb81GfXb1j8bQbDgFszb2/QQ/yWLNTepsPVrVZ
         Tq9ucHnmNocdIT0ipp+zT6sJqg+Lp/TIwacnxJHI2TS3UOOAvWMIHRUdlFrEev0Pq2GC
         DlfcUqJPa1HOacq6XAhQsffgtzC6p0H+czJ/wF9Rqfoejb7t4v7W6g0WoHHl7LIL2W5h
         kN/w==
X-Forwarded-Encrypted: i=1; AL+hErEmGUxrdbJekhE5olVFHIZM7yvhsOwbhNLDDH/0Q1jIc3CCJSgSYRwJUanovhWabjiVR3qClC9qL9z5@vger.kernel.org
X-Gm-Message-State: AB4q+uH55pbt254Hl94WYQqlxBBkOo2QPH4cB5jJnuMWWsJzZ9vv81y7
	AhLRrqErs6/9bjT/DDbdqUXelwfmzGNiiA3TMZ7YP8RZb6oKPnGw+7roDtGVfnLMqeA=
X-Gm-Gg: AZFdTZdaSkmMEOfZZFEbYKkIMzvRYoQBn8FL0uVl2doB0/MwLH7ZrsXK1p4BjUBpVBz
	JnYYUs+ntZWp5BLPceEORZOAlnxu/zUMGLIgHpnBMfflzOqTA3S8xqZ3g1mpK8Vxi1fxQ8x2Xyt
	M2qw3oBnN6R/JlakJBLAEukeZeSlR/TGEVXRYZwthdF1/42h7/kfYV8/zge+ZR8RxLRMdQAAMvx
	iMUPHu84WTYkQhKoPoQAkVK+7doOoZpqN1ELM3Hk1IxNvMJVTYHvxhPMtfIGVxa/NSmfWCLYLO8
	zksFxzDe4uUWWoXSXH5O9dsvRicjmQXv7SkWEsbSoJ2LIy9GhCEOO22XFt06SxbpIy0Fbg02BIK
	Gb0rataS6Ao3mFBVSqToZwvOLjDcIUWwlAJFKY1qKpv9Z/6/NjvHkSst3Gp6kWekLvca85fEIZm
	FFocZoFi5bgnaQvgTZYa3HJr6JIhBZC9BENwDz2wBcZMuyDCEOYlOWWvcuXrLlVcNl+jp6bI1tQ
	0lc/g0a7Kt2KBQ1nZEKS0qSC20h7vS9hE6M6rahQHhW6p7LHbjqxKVHnZG0WoJd0hpVSD9NimZZ
	gxtCVhbCSrbPr3EGZlDKSlLFFfq4KpdXVxPwJihEdDAt9frEht8LlwqpMx7peWLDToQkyngSRuN
	0BN0PS7sCPl+68CPF8pBwKRtswHNhv0Br0DryMNNdbQ0Z82v67jQP0F+gBS+pCDdYozjFQV1K
X-Received: by 2002:a05:6000:4b1a:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4ec1e610b33mr5183113f8f.31.1797526812553;
        Thu, 17 Dec 2026 09:00:12 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:12 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 11/43] ceph: don't wait for the inode of a long snapshot name
Date: Thu, 17 Dec 2026 17:59:23 +0100
Message-ID: <20261217165956.2732454-12-max.kellermann@ionos.com>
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
Content-Transfer-Encoding: 8bit

parse_longname() looks up the directory inode that a long snapshot name
refers to with ceph_find_inode(), which waits for I_NEW, or creates it
with ceph_get_inode() if it is not cached.  It is called by
ceph_mdsc_build_path() via ceph_encode_encrypted_dname() while
create_request_message() holds mdsc->mutex, but the thread that
instantiates the inode may need mdsc->mutex to finish.

Use ceph_find_inode_nowait() instead.  If the inode is not cached, e.g.
because it is an ancestor of the mount root, keep the raw name like
before: the new, unfilled inode that ceph_get_inode() returned had no
encryption key and was not marked encrypted.  The callers no longer
need to discard a new inode.

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/crypto.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..234275887f85 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,13 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +228,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +309,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
 out:
 	kfree(cryptbuf);
-	if (dir != parent) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != parent)
+		iput(dir);
 	return elen;
 }
 
@@ -359,6 +358,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 		dir = parse_longname(dir, name, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: the raw name, as if not encrypted */
+		if (!dir) {
+			oname->name = fname->name;
+			oname->len = fname->name_len;
+			return 0;
+		}
 		name++; /* skip initial '_' */
 	}
 
@@ -448,12 +453,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 out:
 	fscrypt_fname_free_buffer(&_tname);
 out_inode:
-	if (dir != fname->dir) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != fname->dir)
+		iput(dir);
 	return ret;
 }
 
-- 
2.53.0

