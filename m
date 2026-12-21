Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839578;
	b=lCfPHN2lTpQB5CiPH/48rtkCxT9I/9p5oZ9D0DU2kkeuM3gm4UpVuZN91PC/iwNvqQPq
	 cemmqjPLqqbf3zTngvvk5t2BT3cGs2tHo2n/7tuMCwE+p1NnRO6jENgsc0csF6TnG6Bxa
	 IociF3L9h6+elXGMzjHt66D2MYZQ8nD/Nxg15iEPdiAK8hc652Wzm/EXZQIFQP62IqZoS
	 XnCEZsx9LQy1wFqNDF/BpIE2ZIr6M9roEbCLiYfvNL753cUD8WL/vBGCygQVmXCRPDEnO
	 OU0fAtHxYkYiXxyX/AL9O2O2f7daBqUhHgJwjy/i4eK7KDScPXmfe/5EZXegxH6bTgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
	b=kldlEpwOBWX52GpK/DZQ3XL1+dbKMxsfxzA5CF7tcRCwvzbaR/fAKM9Aup0aURb7oII4
	 Rl6mmOWLeuGi3oqGy3tIrwxgkWWoLUIQm8wxJ4XCnTxJXF0Ck2+P9VKgE62upIxaAzA6Z
	 pgvOWo1K4TTPov7fcuSVwrFYvILSfeD75WZql9Bf9PnafRVzHh49rG3NxDgWqy5dJPAL4
	 THpYPKMkU39ylD0GGs1Ni9V+3uTKPugrD13lzO6UR1d6KjUWJ9vyLyNkMhwruqL+6hHH+
	 qpC2DBFLxBgd4vas/VVR6l1wv5Gs8cHcvHUXSq5tXqgGcNYiuEV28Mrm8c1s935tHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=E74lY2w7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E4F6071C39
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E4F6071C39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=E74lY2w7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2293079f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839577; x=1798444377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
        b=E74lY2w7RFJo8M+pTys5VUC2Zl/lFMPPNUWs3iBUS7a7gl7M5b3uURjV5P5W/mV2Be
         5c9BUWhJBnWCMlmU9PT7VGDx46vBujQ+UEPLPHEU+6u1rzSZmugzrucMpbF1YgnWbSwg
         r/5cGOG8ZXxMubi5DH+7Wr422ooUtJHZEcl4PpQebookqhoLJIPb5BGaGGkaIVMh47Ei
         3o5lNnmlggGVzSXn7AGzX6fsrbq3/GGh57xP2p9owKbAQv2gR/WV5gD+rdV6RjIYyvDP
         P1vAmEDA4fQB0qp+aUXCmvwdUyYltw1xKzNhgElsdxIDP8xvq7M5bK/KoCelZkx4npFI
         C44Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839577; x=1798444377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
        b=X+1fIN3Uomk27C40OlQ6/1Gu6QaRF0G+At2zewcv1hRLU6Uz2CPU7tay8gNd77Rjdg
         dcZtMWkv2fqkesM+mPxIL8qGnnEBDCZGNxtEC4oyTnEFwcq7yXVivyHyOt19JcvJDfHo
         b1mI4F8eUhDyoyuxOMb/m7H+yoAgf1QpRDTk0SO3BJTdLuHeK30acgnj5qS9oP0jWoFE
         U+DFzcTe+/tUkeGy0RPRJRUA2YR3OF27YpckSBoCY3H1vyY8E6hn529jwn3LXibQVv0C
         SrTE/NAw4WfQWcXm53h8RXbFA3opWF1T/ZqNkukIr+pOtYfGW1sLuABYbzcUCrEqOwxP
         xZpg==
X-Forwarded-Encrypted: i=1; AL+hErE7sMyRQ0SVpvOEUF/xh329gRBj920KMmwO9TrfSDJJ2SpV0xPj1op3XyAfsSFyz0/wOnjTrHaSrY4u@vger.kernel.org
X-Gm-Message-State: AB4q+uH3JvamwmI/H7wm670CjSrdu5robBFo0E3+RUdXaz+L029Mmz7a
	rTGO1EYSIheS3JtOFLibBLSbCSkV7z/dWQOGMk4U14Se37sixGzOqjFbi71GDlnBvoJc4hVm1uB
	B5o8ZFOc=
X-Gm-Gg: AZFdTZdipckG2bTwIY5MBoI4iJVLZB9539nSfvPDpXfaqFlKZfRakPLrp9lrqU/3sC2
	vT207X9z8iSPn82SDaZX2oG7aowqjDKlxEl7+FKA8iO6o+MXGADTGzEqCtWdQOmGZR/tdVXa4nB
	k5CmGzvOM8rxtcYM/HzJWgzpLDOnY0+qPD53NZtVqKdplw/uoHfq8lRRCJZVpJ47F1vBT1vRotp
	oD37KAuBld6Y7TtbcRup/Wg4mpcGbBlJA5xeFMA/YVdNQp/nZiChQhWb05p+RKEJtSdvBBigvE1
	Ceh7rqCcW502wTZMEHqr5zXU5ml9oLEqR8ReZReUOgSdD87wjPhl9P2gWZEFxJ2XxPNs9TjYmER
	+c2eWaDMP5r/NNIMcC5sdSfa/Qx6C2OmujUJ/J4AZk5nfLE0Wli5Pprc9unqiuYV48f2nmHsCen
	z96D3u7U/rh5WHPh+1iPDREwW6oD52DBri29ND6NrwewisLTV4gcwPmIGNHJ3+nMQsuYkgTaKQS
	dcVzH4+Upz1f8M2MXfJNznCDA3V3P2Gv2uhV4cr8fGPYtgat+GIlnpcnInU2kQVVRyGt5SCDB8/
	ImoHiY+z07fZ7Hem+YyMflL41iSVNGoMGiZ1l8jvPr6ErEg+Px1P3zYL4Bcs+dEcWr016xXxoDb
	JXLDIeyvinbdL7/zl3YIEv1O2uUZ004Mc1qS1NGHOIzeGUT2cDQ==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4ef75642939mr8092619f8f.54.1797839576832;
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 44/64] ceph: don't kick cap flushes of a failed async create
Date: Mon, 21 Dec 2026 08:51:49 +0100
Message-ID: <20261221075220.308494-45-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.
ceph_kick_flushing_inode_caps() then dereferences NULL.

The inode was just shut down, which removed its caps and cap flushes,
so there is nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6083f730f397..a1a87129c307 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -649,7 +650,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

