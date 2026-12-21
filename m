Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839565;
	b=vOR60rZQlaC16YqUGqSIAi723fm3+Og8iDzU/r3gnWkOT3Tv1NhhfbLsZv69B/+T8Icv
	 ntGmDwJFac2LLi3AM0G9uOvE4FoagJq8LRgClaORBjISBj556DUQ8UVLBXddQfzbAUmTb
	 VRQEOcrLEtmacFrq7+yI1jwtMLbHjNuSEnwDzQPNLMKyCvezy6EWw/GNP7YVB2iE6V15k
	 x+9dXed2nqGFvNVc+IfWF6luRv8osBlCjk7+AhDYFlgoCk7Fi0EAwRbMu73nW8dk1Xga6
	 r2e5QNNw6fqm8ygigVtNQTyB8vnN8pHqArox4njOrs72tFGw/MohQjOv4/L9UGRCuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
	b=C+77U6yN1Pl9A2JU8zBOJ+4LI47pd2V5xwCaXoJ9Oc8jF2Vz3R3IXamSEgfV/2PDA8Rp
	 rM0F7kdxYd2MTSK2992kRcaxjMCGmJG15tohgEUWkZR7LcnXPAdxUy87n3t7V0LzUw4yD
	 WNV1ylyURl8C3gzngZAvByOfkvoUJmQhlUevUWuCUsnFofAr6dft9NdBsjpKoVGBWIXn4
	 oUDARuerE5h9hriGGyNdEmvZMDaM/8nwpq7Y7X+czvRgHv6IWcXo/Nv75ptzrNZ1cZeG5
	 5wSdQYnWPNMfR89rLbFTH6KN8hSSr/g/oZ6TLkh/tNaCTCrfnhnMeHgpXjBzWBmpPwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=egQSZVQq;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E50606D34D
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E50606D34D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=egQSZVQq
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2259195f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
        b=egQSZVQqhMM3nlSC0PvGslyS+mwtOr6NnLOVKGfhIT99qxVw/Umfqz7w4eDDQIGpow
         b4Q12qjilep410NPDR3Zv01SRJXSgC3c8HfGS4sUophF7QOGCa9pTvZJH6Fy46DqRitp
         JH5NGc9KmSJIypvUE3/yaTp/jW5L2b2v53OjFEAtoZ4MEA5cqL/OcBQSG8wdff/8uOjL
         HEP9eCsBnxy44Cxdf/p8ngDFncD5gEHvhU/ZgpZfWOzRqTmMkApY1VZCRcqxXMtZlioi
         9XeQpFPhrTHV8P50DFNidiFKcJ5VloQ3DXw5dLJNQniUlSGCSlxGNMvqG5E9xFIDj0xF
         iWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
        b=X1C5L8vBn0DkLnZPHDI+TwPwUowkHFOqnJorVmxMTL153pQiYxrJ5jEkjUVvOBxiEF
         eAlBhOg96JN4c5p0HeaeWjrgvRoWsQ+oZ/8KaPgFbRW0/YUVBCn029+n5G9He95wQIXD
         6hx8dxSBGj7Z4eAjEJ+p2C6rmeSALdo1PSK4vh0KrcNOXxOAhR/1+hdOIqD3OJk74yEM
         ZNk9f4UJyW7bXVmsbKEDowAsRQT61ARuHz9QhrfQ1wzwozf99d1Er/9+MfvqISML8ReC
         MYZ+I3YI83Wrseu3uYVPe+49OZZq1AXqAqJXRkR50DR3BVmYXLpbdFLWEIrbtqnpNuzu
         xd/Q==
X-Forwarded-Encrypted: i=1; AL+hErH4eWOnlvVufLunQ7HCjA5eUItriX11VWrdANnxVlpYUUF78UfBdajF+PPA7tLuF/QCISdf4TRU5xFG@vger.kernel.org
X-Gm-Message-State: AB4q+uF3LcMSJIDsAQX2Zdf7qCOE1TYvjdDf5iP9zKy9SAPtPE6+AN0e
	Vl1+/rytzY8iTNuZDuU3idCDB0aOciyzzeBljWebDBT8iNT5U//FHTg5IDUC6iOp8Sk=
X-Gm-Gg: AZFdTZdwFKYA6fGEj2ilR4M6PdnqrSUjLCQaXTp/8VwbWibQ9l2l+w4GtbeEMJ6zboq
	AToZgn6weWgl0lY9+YGsYj6Iar8UgN79tYCzka/vvsZDVf9v4HmyZ42IZ21xYubvclW9TLCPSUF
	tY1PqW1o5odA68HCDY9gZKCLkQx9QhDxehNd4H3NwkK34G9IUdrYcUOAO/1o4pu7VdPpdEzCfSh
	v4ginihZ+AmF5RBd/JEWNni5w10iGgtq5d9pU7brsa7SPHYSOsrT4utFzVGGoQP4l8DbLlKgLPp
	xtPmlfHjMnL8zNrvIDJ23uqDfoDUdBq4zltV8/tehC/HAO1RfA8qnG4PJKSNbCOmeOaQFWWKb5j
	AuXavxaJodNWjZ3Dk+Ke8NDN/yCklLv/+/Rewpr3lhv8rlxPNhi6pNXmfYSzrhk01fa/NZCDsl9
	tNF5h7koOL/YPNEyt9wfwQZMyzQWTrZBUDwOw3gbIkETDg/+gFdNIXYJ+QsVB2I43s2AfQCc4b8
	hgH4VWQ3QjkfYWTkaROcClFfS4WymBo6oq67cfrNJMMVIb5QZ/i1eePZEEBaZH61oU45uNqjHhF
	kXIldkRH+CKb5nYFZcenv6LD54se/9UaoAafOHAWWCPzn+3rF402DnWL+vhRE6S9J6GH+z0cVAr
	azcieF6x0/E9+4QBepDTuGbweP42u9KZWiuRcRMKnRiiwQBciOck=
X-Received: by 2002:a05:6000:2405:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4ef959564e3mr6638947f8f.32.1797839563592;
        Sun, 20 Dec 2026 23:52:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 25/64] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Mon, 21 Dec 2026 08:51:30 +0100
Message-ID: <20261221075220.308494-26-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index bc88dcd9bede..f4af7d1218ef 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

