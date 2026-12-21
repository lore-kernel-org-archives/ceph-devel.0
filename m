Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859196;
	b=m1aGECNvIqHwVL0C0r7hHqmfxPCDY+rNPme7Jb8UeBmkYQKKyJD22FKjUb2KZCqyKbw8
	 NGJOjS6oC8ZYPfYFClNG34poMmS/HbBSt80Rdxi9TIlpirre+qMfhA6wIUVH1Q5e5RBHX
	 5XlX0LDJNWS0CWiyPAAWCcMW/600q2NTkc2CdlgJblKFjemZdA0ssDZQcomwJNcMJ6Xv0
	 TraciGzae33YsrbO7/gZ+smDi0RVjeV/N8wSEB/StQ5m46IzMfMzHGbS++vkvDwhL5Fef
	 g/pcxQlkXAwYELXQIzr6mmZfJagpkme8aSqzbtGgMYx35TExYvQwzSuOWlkXHqetWPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPB+wL09u2cTU8+WzNKWeLguxVg2mBxkW/vCeNmtkRo=;
	b=smHy0wXLuMVHIH+Wg3tN6OcI1y9gZh/FbCAAv3Xmdb5mWUt1rzzf+0KLwh4k83szgT87
	 C081MDp1vXiVn/JCVX/plcQkb00AsMcbWd/I5K7gjdSdarsHWoG5daf3OLsbL66CNUvGR
	 knihXv72XOHJSX6OdEgbnrGQH1weLEK55V5ZK5tjh5EEox4xcsLy7neESklH0MJvpEVYo
	 MaGzhyzkDvF7wj1vYb7/mRKkHDLpfPOJSCbXmTcj70tvceY9h0mrLwWMZORpsFIhS+75J
	 HxLgxRwgHduq3zn3dUHDZ/XIw6kwLF8/EhpvmL5grvpFmjOpLUpX9aQtM3lTDZwFsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KylDLg2x;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCB1606A335
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KylDLg2x
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so9565875e9.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859194; x=1798463994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPB+wL09u2cTU8+WzNKWeLguxVg2mBxkW/vCeNmtkRo=;
        b=KylDLg2xKPsSWwM1XrxZ7k5RAaGMrt1f7GQN7OY20WmrKHgBvEjTGVd76OsGKP8esq
         2Fy2igX92q2wLy4hb64psgWzBzBwM/6erHvEPZbcxAmzGlJDiT8gNUukWROclrVhEJRl
         4e9ML2c0axoaiE8puyo1lJYjWiSYVCf9wxgklAKoFGa60MKEqPltkLBClAkyh92qwpCm
         Wn42bb52rfdDhlTo/KbRajxaAzQGrQhx6ZsC5A1iepKSvlHeMdrCn8MPxPQ0UCC5HvlK
         5I3GXiRgrxeBM/WNyaiM4S30Nu04R4AZ7N7NL+bMPTmoMHJkQyf+1D/u3U+/X4jgpLX+
         YwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859194; x=1798463994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPB+wL09u2cTU8+WzNKWeLguxVg2mBxkW/vCeNmtkRo=;
        b=DqDsTYwZPB6e+jMfvRemQBZsdtvue5rPfz1bOZ4EStW0KeiedpphZaOOSlKkkQlPwT
         n0f5JvOaWwwS4c5zBicDHZwZBHLAjsJabYpF/GdrcC+XoZzyAc0v0owESAkGAZTOwL4d
         +LuT1wGX2coFaYyv+kTkRjsmGdiF86XisoOHnjTjumXJwEVXoZOWkMXmfCvAOXabM5g1
         8QlrlQ8paH0al6YVVQTO9DibYc7FlCmAvJyKl5xmNnJ4Wnjha8zAoxlKeABHaj+aU3vL
         l+AnfCRMRwV06Hj5mc+V/3R3pTN8Wxdp93Q/FNwzxzQhKBZLzh6k5Z2nl1SePseD6Dzo
         DjSg==
X-Forwarded-Encrypted: i=1; AL+hErH3BJf3Mj9w2k4K4V/YhVkCA4dmftUvi0BRMl87etBNJcPt47YogqcZy5P9GHbXCBGh6PzlLgRjMD3R@vger.kernel.org
X-Gm-Message-State: AB4q+uFqtlTQpLTGb0z7z0cuuy9+RcZ38fEkWmuXg/400KLrP1wKf1L0
	734fMLs3hMIZ/fYisHK3pArIAk3gJe/snXEZQTDF62sOiiku6u4+K4WHgY2wN2da47yjbQMABIA
	ftbmuLVg=
X-Gm-Gg: AZFdTZf1VGA2xOIbg8G2chkdR5ijsMCi1+FXVc3E5BOX17l1Y8dJpzYN7oA5Vox0O89
	UOGwblsAfPBISx/ZqsP6TiBJb/nFAeY+2AiL23kuS2jn69c58dtZml20TNnXCX0d766wfHcf08V
	TPzaWGJyld5NjB4GKiIWnzjk8CdqzJGOJ2MemI3Am65CGAPZ7PDdoYhN36SpDJzAXF5gp89pc6N
	SselYA/R6Jwb77Dp1yfnQz11pD5JmBGaW/04fvPrrAgFuw0fOs7Y9B7cfTXY2C4UHjohhcmPDdP
	9Bk4a9o+tQjn9isUlVwoLOcsFyvlUkDGuF+a3k5HB+6vGPTdH8jvq12KaflF0NF5pEAX0AAREyG
	uQQ+773Lnt+YMY4G47yNHtUUaSchBRdDWEEqCRNkXd3V5xF/jVB3RbE6gxNTFQZcSkpm4pCb8Zj
	tLl+o3a5BVhc9LqqzHKZIvz27MtRh/NHSu2kB/5mgnEuWSorDy5zuhgwyjQru+2+FABfaPY9W2N
	W7BiMwDEhCGbxTcVbwSV9KR3dTNlkcqEJqL0j+yuHw9YyVnC/yWv0SHkiT446TiujeIKmHbLcIV
	9G/OeQCiXgdsW9ATBsHHMBJwr4ztdfLPGUZIFi/JDW+RLJwWDUIaHAHgnXd0mLRZ08WxaTlcTLk
	AjUt/PQtQOzptnMDsZm5howtDB3bjBJ3csq/rvpHnKDLzS5Q7sCg+qcYTIJ0AFtmuwM/g08Ak
X-Received: by 2002:a05:600c:37ca:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdb256aa27mr114529075e9.24.1797859194562;
        Mon, 21 Dec 2026 05:19:54 -0800 (PST)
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
Subject: [PATCH v2 2/4] ceph: drop dropbehind folios after unlocking them
Date: Mon, 21 Dec 2026 14:19:48 +0100
Message-ID: <20261221131950.787808-2-max.kellermann@ionos.com>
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

writepages_finish() ends the writeback of a folio while it still holds
the folio lock, so folio_end_writeback() fails to lock it and never
drops a dropbehind folio from the page cache.

End the writeback with folio_end_writeback_no_dropbehind() and drop the
folio with folio_end_dropbehind() after unlocking it, like NFS does
since commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE flag
on the NFS client").

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/addr.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 6eb1b88c4138..28463872375b 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1322,7 +1322,8 @@ static void writepages_finish(struct ceph_osd_request *req)
 				fsc->write_congested = false;
 
 			ceph_put_snap_context(ceph_folio_detach_snapc(folio));
-			folio_end_writeback(folio);
+			/* still locked: drop a dropbehind folio after unlocking */
+			folio_end_writeback_no_dropbehind(folio);
 
 			if (atomic64_dec_return(&mdsc->dirty_folios) <= 0) {
 				wake_up_all(&mdsc->flush_end_wq);
@@ -1336,6 +1337,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 							  folio);
 
 			folio_unlock(folio);
+			folio_end_dropbehind(folio);
 		}
 		doutc(cl, "%llx.%llx wrote %llu bytes cleaned %d pages\n",
 		      ceph_vinop(inode), osd_data->length,
-- 
2.53.0

