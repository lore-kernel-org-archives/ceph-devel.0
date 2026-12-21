Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839550;
	b=CnfxPOlzI9CvZHpcmv2Gmd0fvATy1x9SJpY+muEnfa3YzUN7EKDu034pNpDEofWZEZhe
	 90vulKvg0Q2shgP1G5ueDYjL474t2PzEieM8DdW9WJshy/d3SS3sIZDrU7Cgp1CXR3YPY
	 lpKiU1Um5cNP7/lQJyYio7pqCqxMgHqlguQ5bh0D1JTkOWv0t7QQX47izSmhW79spw5vf
	 dWstdJmu3Ep9JEsUDTY3ZCoqziBsPKHaZHlM68VCZlvnySeoemBBmLxC5hRRfm8cDzTMi
	 Pc6WroHPod1mL0KnCkkGjN7WwJNpNmS8eetL84tgkVDSSJ/2FA7Vln/yWk++oiN2VSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
	b=Dr/jsRWvPdegeIF7+KFBdT0fGnLDgyDHuatc/VJkwec66oX2k/LhDDYkFxSdN32zX0A3
	 k0VBMf+ngkAexSkq+TL3rrQ6vHJyPhAC5dFpbP0Mbzp67KPD9rPT+B2BtqD9M6TNqawXg
	 GGdnxKK1Korw9DSWkJ4IywfZVBGY6qzbULp4N36A9QVdev5l0jAeqTHmkaJ8eRu7eBkcl
	 Exc3mNsyUX37CKES0qrZ97rI8YJocfvuY5M4Vm9ZY+/quOa6zOnveho+Xmth2Qex92lYn
	 D7tU3RORDfM9SHyrj8gPkT1+gnBS9wp71JGUHwCI7MKw4aVZ4+zq5Eg3JVsUCdaZAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dctXDaxG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3830B606A33D
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3830B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dctXDaxG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so28480975e9.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839548; x=1798444348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
        b=dctXDaxGflycHK7XAhUMnTKInGurr75cUpR2UKO8G2ZFb+9ITa2TW8GMLljnXn1Emu
         29fLowlppV45pXOBEXXbsMfYkcB7Vtg38DhMDGMnZJpWJCz6s5jorGijetZfOyNOPxHK
         WyU3gOGXMrjwzjgOuRUpcZ+/JACc5aLa63ecLuBk8KIfjvrTfSwzJSoGA5JRd+Clzjg8
         3vL8KZDjIo4/GAWnR/mxaZFKHCLXsbQiE0eMZMCf1NtcsojEYJJDiaZRfiiGc5xpGLtQ
         6Nru5SbcP3IpiicKgBNu6FIbamzycpA+hAbUinIQhIlz5SwDTXkCbQiqoXxxt4PRVw4Q
         +PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839548; x=1798444348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
        b=il/cu4dUA7ndkjlDH359Yqpkuf69EjVhfop4TDGs8XU0teUfRpi71aELFJugHqe/9c
         lGliexGb+ZthUZBBjsOOpOB7E+YkivDg4iuQnGqiG+j+4Ro4oIZsanjIUKqGUPQ8K/Hv
         j0ekUf3aM104oVdQspgbH8oKJE75NWRMlqky8ShFH2AT23n79D3/RFvTCeoZQKXOfDcr
         kdN5h/GtYxKSVgTyLF0go3H3dmUpOWajN+OyZr8qM5XJmKiDIMRtSSgaZ2QEdMa/oxeI
         kRYRwhdNlLQ4gS8qQvCcsPDxSv3nqL6B6ubEU2hMwGfDXXQdBv1imbexIWw9fzbnviUo
         GOrA==
X-Forwarded-Encrypted: i=1; AL+hErGeP/ydKoW8dLoHSl8w+8ru4rkkShFHQDFqug/Zl3nxOb62uuF+iOvmG/Cz9HqPwqRoaOwtrQlmja3x@vger.kernel.org
X-Gm-Message-State: AB4q+uFsJxFcXLni5qCb3RscpVxnHSSoC7xyZx52F9XJ94/UjmTmcfWD
	QbVElKn74PkidDgvWupnRrpjtafA3suogxM3rMRHiSvJswMU89so3qWFuMGgVRY+1JE=
X-Gm-Gg: AZFdTZf1JoGTWh3S85hEICUdeS6gxmSdlK1ePYlEDIGaQiKV2gW+CbBarF2myfn5wGc
	LHv9X7Lm6vzve9kwlOQGG3YT3NeQAJd2SSz1j29dqX1h71Nvm/4Vpv/gArgAS+EqgyCXYLRPzML
	NLTYYDr1a4bbJenrJ9CSkljYTcv9LVa5Ec0GDM1tIsl6Z9D9pMuzg5kXIKc6eD1Ry1ZzPSS0O8N
	7JwLEeo5zaY8c/Ku/gSPadmWptoPdLjXpBWQkFx/vWgZX+Hf7MJmk5L3qHJCZ6gGAkl448eZR0u
	gobLttJxUcEJK98sIZGC6SasDDMVD+7qmtaYdc2IgtJwav1ScGImXAE/wzw71zdvfs64wtfR9Yc
	0v9lk4ipA6jR9Cia4/Bo6MPvElvjXMu6yDRVK0A8NkSx2Qab9rzquxIJTJ/Fdj+Ty/QSpwIAf6M
	lc2EN3Mk+tbFHr+yMf8F8HwlZgmwWWer2R6/nDTthMfY5fvjwvmg6a9dSv25QyJgoQ7xB+iEcmC
	sLzO3I+1/GeFqFttml9rM6+HZIdodzWOM0zZMBfvw90T1hLCrxhoo/krU20S8U6v5b2wSXCey06
	PDXXEiLEx51KUhKN71f6/vgvk6uk1m3amkuePlWThNnb3K/vjZK/VNV/+qEjyTqXhAVO/xDXZ3k
	sB1ToOd5CiIYz+d1SrWnARQhXTr42v14SbsrX3f8IsEpnOSRw2Q==
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdb25331a4mr108431705e9.6.1797839548644;
        Sun, 20 Dec 2026 23:52:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:28 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 04/64] ceph: don't link the unsafe target of an unregistered request
Date: Mon, 21 Dec 2026 08:51:09 +0100
Message-ID: <20261221075220.308494-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to s_unsafe under
mdsc->mutex, but links it to the target's i_unsafe_iops only after
filling the trace.  If session cleanup (forced unmount, removed MDS
rank) or wait_requests() unregisters it in between, it stays on
i_unsafe_iops after it is freed.

Link it only if it is still on s_unsafe, under mdsc->mutex.  Then the
item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() test it instead of r_target_inode, which
handle_reply() may clear concurrently.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 6f9c555ef229..bcce96444cf5 100644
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

