Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839577;
	b=EkapjkHtGGZ5V07o6s/E9VKRAKFhmROCP/cAv9kUzTiXL3s2PessIBp192u0VDiOXjS0
	 Izs11VeLLiJL/QFMZsupYkNVmgJi7XNZmhFdKDlZxKccz3iRVkBVSIfnQdknXkRtn90Kx
	 LatcYUJBK4YqjHIWU9f6DB9X1aSZAKuqyNVK/7DoiYcp9s9AGCBgyvCgkpCfI5m7I+0iU
	 Nf8G+CkawUgjrnhQJi+dzKy4/q+x6LSXXCI8Tku+9QQy1cgsxhqTEdw/31cFmBr8D7niW
	 /q8ZtUM10UqFru4lT/4QbMe5D8Ips2zroQYSygn4FRa1euYF2gy5f1dRLFIUEqj2hSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
	b=mb0PMh1fOQZ7m/XMztGCfj8iRk89c3f8s77rkNzfPqr2f4HTXgyqimZ8RHjw6ok+yVYe
	 eBeuhQB+C+WugFytmDA6RfI9GacekZnBXW2qmpq7uGBMeKTzUfSgCeAWLvXiEfGCQAgUT
	 0bwC5XEGG6/W4l+v2LmITv/Qrk6H74LfI+2/jGIxxsRGKnhmTKERNAaQFew70ddb8GaqL
	 C5LxwAGqWfonvr8FbtRp5yKtuS2DCe2XWEr1pNxxa+Q60osVejM/ykByAtrkKoVjCxCX8
	 XZhO6P7hDqwkbU4tR1RxRQjOYEBGMFLr+kmh/19jCzuxp5+Jig8XB69MHH/Qa7Dffww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F4YxZWY8;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9509A6071C24
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9509A6071C24
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F4YxZWY8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471344f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839576; x=1798444376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
        b=F4YxZWY8xjza61IMcmIFXywuAPXDPn5qhUe3paVGSsgWhV7Skbd00kwXnPKlZnymeS
         RX/tGYCPadc1TOT1unWdwCoGC7Zjqtsv3fImvPQsjxINWIgi+GEPgSp3EI54EdhVFs10
         bgBlBwxVk86zHZwSIYEcKndJURpWvUGmWSecwvUQlDGw0VPXTCL9Bqpi0igK23d4BRkK
         QOxAdI42ohi3zlcTM8WdSwqsFQp+N09H1xCuxyl+27QgkbUiDNLZPhQ1LomgZPpaXLik
         /D9bBrEPD6XghReNsp1fs6Q5c5ue5bA/FLDkMiL8xb6Ga88i9T5TCkc19smbhERpWUd3
         TSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839576; x=1798444376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
        b=X0X3cjd5S4ooJxUAOCubC28Lm8vYpgTpN6zlBB7gK9bpSG7y7Ii74wLHA3jbWGS8bz
         qibsnY2MtmDWq4xsxtSPLThr4V18mg47YVoqL5EdS5qD5QNnjSbmzy68M71LRcjtBBdB
         F5ySYqzjwHhtMSoTcNgly+UUna/KAPOCsIFPO5dRtV9Zsg4UtNCmdqHZRC2qNeKP7Aag
         B1H3z3Tjb2GnLsXX5GDfPZ9+ITZsU88gxaPucsFdnMXVpDPaC6vxaVvM/OtrygDcdlfW
         C28tgYotbURmgBaLIuRFnSTnIL9fIN62F4s4qFDWfFbmKqvk3Zw06XXhb+MrE9uko8nR
         N3jw==
X-Forwarded-Encrypted: i=1; AL+hErFwsBlzVKfh9LSnaoL/Oa+yZ9Bh7cz45vGAwjlhJyRwi5MejEbJGidAL1P/K9R91j8oN5qdA7pautT+@vger.kernel.org
X-Gm-Message-State: AB4q+uHVFb4uIus6tOI3s1Qh2SSOebCGbvjk/aetkhg/ctvOK+ZKAzXR
	1idcvhnsOZuavbJqnvZ7pRXywuK7fAUcuqIYzxaFcSBbqddtzmBlHx8nljDPggQ2TG6698VPRu+
	D6ydTGDU=
X-Gm-Gg: AZFdTZet+/WJXoveKp0sdm+2nxMiQ/gh7MyMLLsVXMzU/9xxJtks1yAe0vdkh7pi++F
	VCULTMdL7cciE0PAZTRIskKBCe5HusyAAoOL6L+bepF9TdCn6nQBDGzE+xNdwjcGE/wGmAi3Dnv
	GkTA5IPiQwDV4PrURGPR3Qnl22a3FWMmAHGeY5Ot8CVhLYpT93YNRLoxf6Ixe0HjSYFYM+GEjq4
	J3703cTOXaExffXXEoVSW27EJGltERu6pEqJVAFwLRjxZt/eadNy60aErclZCzkRjChy9ZInHzg
	DZ49MYsGKA6FyeVrZOCGmpeb7fUvFtFrpIfONAygkXJb/NE966T6hw4JnHiqO+cTKbXbpsEwdjD
	ieNRAlN9zr0oZDmx5cg39eJf1TcKySvWI45XxDzcrkgNIvofUmvg4l3i4z50cpSIgV5pzAxhZG/
	rD1XyNgah9tak0dFmLLBYIMf6JedBKBC7qw+9EbsQJBGCQ1ZGlEz++fCnTVPVIg1s4DHJxIL5nn
	XRP5w9dQq+UKUF4bnGQ1Mnr/5C3u3FtmwgvGWOASiFf5wyMunQ0LoZe4eJedAtGj+d9TcB7/PEw
	Esb7mE/K0UnQIeXqTmJ1o1H9Ovhfxrp14WUlzIwj45hBd+UU7JrKpAGA6I4wPQeovaU8O2pGmlb
	zdLGVfCq63a7dxLDvksaWrKNx5c25h1hmgbxVz7bN6onGrxyE8w==
X-Received: by 2002:a05:6000:4312:b0:4ee:6f64:b391 with SMTP id ffacd0b85a97d-4eef7b51876mr10170085f8f.53.1797839576133;
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 43/64] ceph: fail async creates whose session was torn down
Date: Mon, 21 Dec 2026 08:51:48 +0100
Message-ID: <20261221075220.308494-44-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b8d1b1c4d737..6083f730f397 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

