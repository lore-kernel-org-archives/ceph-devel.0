Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526811;
	b=uEGMZTaI/RTPqHlQostUUTAdQVK+fuZaDbDejZz3Oq/sdB/7Pw8APb/6akPG3S+ukoc6
	 E8E/6N9z6os+3R8A0NaqZCy2gQTBt/X4MDqbKDqrxvZbu/f6eZsGAvqpblTAJTo8UuRZK
	 RN4ruGWDZI3h4Wn67omIdPrkl9hbL6giY48e4F34QPBgJwDAwtBjaH6C4IY0HnNoVuKtO
	 Bt7K4fbgCV3adSmXD0cpjv4UI0WaXJFb3tZhwikH3CKgbkp/kGF9twOhxj14wPQNhhIjj
	 4dABfsBJk/ZoX7q80lvyk0Z5lWSLKDDlB7Oymbzr6cygG/13bP+vT6dlt96bywiqQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
	b=wuYg3/X32+IQkPNxrxNg+z8/SpsQIPUO05qX+TqHpFjoxj+0g1IMG2PRUVqeD3y/FGNF
	 mBt/LtuAVrFHLIFrBs9hKjLtMwp3p7IxcPQe9fPXig0JyfQO2Uk/O2lVA1OMNZy9kDhiH
	 TUjq2eYWAfvzaeDZvzetq/q3x4TmuHs437S2wROYRbXbENECKsalVBG4zDllEEqnJUik4
	 /9PlZfTSZpFj80HEHJ0vY8csOvo8EZ7Mr3sLrzdaAUCGrWMpMWYgSG8aZ1mfXsyCSZazv
	 p+9nYR82WO8weiBrU/NSzpO/ASxTuOKxMulefqsvreu6z5XG/YeYHnJZt16baz+L3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZVSM1nUW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E281960A2602
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E281960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZVSM1nUW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9190605e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526808; x=1798131608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=ZVSM1nUWpyTh02nUupA3jAPGOdNwOWVmB774R6pIXjglJHWWvv8OziAFCi+n+llz6d
         JfxXSUEXfa1e03KMOKvL7fcLBK22Bo4cUwj3Bhl8a6h1QsnCMV22FaNdSD/QMXENdZih
         7rRMZgMFPhIbCqhsgARgX+zd/r4RO6NnBkIL17WNmZIFtGNddzelDxrwbJ32EGYx4zcx
         olU95cFBysTGinS4q0A6AtEvH5cfPFdONXOCPwBRL8sz5x4/5W/p0lIv4ZB9RucOzO76
         SZzH2bd/jsJrKEFCFqGu/+jkG7Or3YIetyxV4/sosbUI6sdlQsmiI6vworuTQLaaSqw6
         Vxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526808; x=1798131608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=0xSsYz1NEZDiEYJGm8d9SSqF9eDeMjytsubjhl0xJUx/toHut1YfxeX+UoKtWnxryA
         PcxxPo79ar/le+mrC3hvyVEWUdPOW3sTZxH1CBdH8A6qSexRkmQnJMtZMpxd+P0MmWVk
         xZ7kdCheyaKc7UzLmq9B2upK7vEmcc/f0g+usetG7PLJyKW3KuLi4bZTvUfuFBWVfn2J
         6zt9f965yKVhMuT7JURMVe7qdz9tTnRRTd/dBQHQAlMQh29Jvn4XKRMpo8vNFcC1NP4F
         buAa/UC+2lR3xZKQg4xzX9M470b5ubFsDFVZdq8xbZIrLa5x18YN3PNYJ4ueZeojw5iP
         RPvA==
X-Forwarded-Encrypted: i=1; AL+hErHEix5ko3Wf5UY3pm8aH9sf0synouvJ5DFmGvHuQk7aSKWVo3v7Cb++zCsiaTNTWUr15LoU6jm2Z/Ho@vger.kernel.org
X-Gm-Message-State: AB4q+uEBMyU7wvkJMVwrstdSsDll6Sku7z0hgZMURVw3FrEZTcDFEPiW
	EgLGJmRbVEAxUiA4tUn0JEIqsbGahtKEDX2unhs36pz0DESa2YW8o21qVMHTLyhf1eo=
X-Gm-Gg: AZFdTZdgnnjV3XiCy9DVspS+yh7z+b1iUhhNVG1gVYiERqcf3I522nbjiBsaFEPacBA
	8VCqQ6kI+kVACaPFDX4QzLqnf9UX3zD3n1bwcDSOYQITFFT+F8b3UmXpofAbvGyhfwTOXJLZdZT
	d4rAhfLrtESXIhxWzxdm1KOjH2rCRhOF+838pzhbIjINgX8/aY08DpGzr+/xgdFd9snSvzIZAbz
	tMAN9/Ij9Uo9FZzcjcXcVH29Gg86jeSt5atG37OZBSFcOgL8uPkFwmbo4uQnBjOpTbgKBzZ6RRR
	kLygijfqEd39d0kO00uj04a5GXDL5DDBbJz2UzQA7Y/aDFw3o2a0bur9WAh1uRBTvbnkWboDgl1
	mKACCT9VKbXG+rHiwfRk+MWUcbu7eqOD2Bl2c+Gn60VbBNJLLakl9YiHJy4Ig4gQCsnijaZJAgC
	6ZkJpk2c5SHZqbjSEsrm9F3zFgAuxY1r2Uy4MEe1HeyfbU3YxIONBB6gROiivN8Rry6faxvc2qd
	46LT8MYvW10zenaJ3uVFYG8XX1Qco3E5MOa7k4rGxuVvNGSSLVv0SNLFrDXCjabaqaQ9e6gyg6t
	BhmTf952D36DX8T9YAaFisFEkxEB79UZ3jmhSTw14OrbOTQrcV5xHrZRKlHcYCfgzpO7lldcfbZ
	+P9qKdZFR4GIg/041khJ2j1Vlh1llmNO7FyVu
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9e0b49f5mr41350565e9.15.1797526806943;
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 04/43] ceph: don't link the unsafe target of an unregistered request
Date: Thu, 17 Dec 2026 17:59:16 +0100
Message-ID: <20261217165956.2732454-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 63cfdc9a9846..49df651408d8 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1376,8 +1376,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4376,10 +4375,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0

