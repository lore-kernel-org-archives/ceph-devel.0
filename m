Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839586;
	b=xN/lWs3mfS9udVcdyv6Spqimzv/9vBns1FRiYoinLzJ48RtBh/jVE2j0PFRnHhct8ma7
	 TVz5ElFQ/2OU+ce70VA3cNsN5fS5+wdqnxrptknvMKVcY6DD9RU2oASrNzpuEwnRWs8EF
	 ZaZZB4zjCCmiIkKD+8D5UcejTf5ZR7QhifUudpjzR2r42nkXKgATvdG+Q5qAa2+JZ2bwV
	 LaPgspGWtMnQPaIF/ujwOp/jQlTB+hloPq9KpvfpgFnbZ3+hhl35RPH06Oyea5QuJkvoB
	 gTrJfMPL9EOVeUNsudJI7UMRM9SfsHJw/Hb89QgJzY/xmRcP7FCgB4ro1VEY1lGhaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
	b=rVyrak8QnEmc9Oy5YpWZi0DRXTqCLYSAF8CtWgrf2sENmiL4QakNxv6xzVvJILqJa/8a
	 wz0p3ptYtlTcsz8NC2QNOUqXW7QvECTAxy7ZS+09EHl6GDAMKEPDeGwAhPuTF4j09eLwe
	 rhl4Fok8hRm/3+QM8GtJWws9d80/zTacnB0nYiY/NywcK50/0YU0SKZyCTJfDey6/yzXj
	 QvPaXbRiM4CSn23QtvPAj3Fy89tQLM196LYzlAFNgMw4HoxjmWUMCKtZbFVlI4bCLstei
	 gCgEU7OX07W87/zEx9jxXxM/XJGbAFiRqfOoiQcijQB58SlZCutnW5H5Mvt8v9uXwGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LibwKelf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13454606AA5B
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13454606AA5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LibwKelf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1913672f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839585; x=1798444385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
        b=LibwKelfDZC6SSVLFIDKCYKq25ZzZ7+C/9fGDGzAVEe31+TnJr6yyJpkri/0ofXIgZ
         Z7wi6yOSw1Sd6H+1oAbcXY0BpEZCbwvL2sgNWDhS7d96w9V0DQUrrR8X90uqmPjZVn1L
         DsznP4EyQBhoOmS/J20iIiXWjUkHz1RCYS/teNdyTHVuJpvAfZUleEWQVedpa332/nXV
         gatKk91828coAVgOKhSuw6XAx9FXhyDyMU86dIGc1HxUH38o+kMGAJp5R/HZiL/EVF2Y
         A/8Abra7V71tP7jiPPL2kUy5iogbDVoZnl5VnXbFRhSguNUXuRJvvX3lCSu7SvhEEfdp
         U5JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839585; x=1798444385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
        b=q2yI3YR2vg/aM2t/Ud6O65BXVo1+VZV290e2Xbgh2SuNa/OPqIl6fWgzeiNVNTLAqH
         yAatiOWdsRWiRaouHuLaKDvBan4CTGiiPWSSDhqAFyIPNSTlkXCbsx4BlxrDs7ELikDg
         YkmWKYnu5DsNr/hd338dxkB4vjKNsQv0vqlgvYor0Z1GRJb/ujovz6cjk+BUFZ5l1w2x
         0SuLhatDFoxAXvCCN+AOrCejhNVsFiiINkH9Le9qG91vv0P3WtPNL/hzloS1ZeGHb1oK
         +aNLKTj/NVc2erjeL42noPNNqB1LnAYS2UXvqnarPzCvn4k7Od7M/FvbHglhQ0MRte+H
         dVPQ==
X-Forwarded-Encrypted: i=1; AL+hErFihoMg8psr1pOAJs2lep4/ISnb4vUOvGdbaIDPrRgszEFkK7gjEcnRtEF+i7sy7+0Q8oBGPwPKwlkF@vger.kernel.org
X-Gm-Message-State: AB4q+uH9PwZ6bMFb4ttIe2zmUIJMb01ZBmM/hM2/xFNga1eyupNgOg3i
	YFZmmqzP+A9nx2KL87/XDUar1XzBISCU0LhGAF4RdEwLTgfcILZAMES+y0CwKusts/c=
X-Gm-Gg: AZFdTZeBySgZgjIoFhm3pc7GUcWrSdg2Tv2TC9H3DKnkPqqSzgweH3aTCOATQzPA/7t
	kBImCp93Pf2srzqyLPtGVb8hHVHNdnp2AlyAI1A5uJjPxCzdIQpsBNRNJNqesshUcdoO1ifQwig
	Y2dFTtn+SBQMBDs6SHngPg49QyQdART5sXKbtP65l1ySqyiZUD5sgU743Wz871UbFMG7PfhYA75
	vfHreGvuEQFi1cWyv7vXUisw31L44yt+B0aEs5Z+F/9ZDgKZGpdgBJPhPIRf19Rd90FqEs0NCVx
	ETxWxVbTr2eco0QoKCfdAgTPgCq6hkjY3+jvB8oh8OTU4fdSUqgHIwtpR+vho9+GNOmaq4vzobX
	RT9s0G4Lro2Us3C6xBnnk3miVISQbVBCOngigJDRQdPJ7QjAKeFpYMCFKsoYMUN/AZu14ho4oCo
	eW3UclMF9mhX7XFyjo63l8P9WEvCZrO1QPq+d6MT81fA3DzJDqgz6jw2Et4+FuqFyzrAHtCZZ6c
	KZSsVvnH3XIIyG3il+Q+embIEx6yQR2xeaYd24oDoSL2nyfkVCacHcDxqMK7TNZkL76FzRgX32l
	gvF2ha3Et4tUfJZkJ4MLSizlshTEg8Ce65qvzsJDp4jUzHJNkpGSw2Y2CCSNEGa83fgbu9rja38
	kgGC8/CUYFalPepPv3cNbL9UOYjmZ5MkMelnh23RUCThmgETovw==
X-Received: by 2002:a05:6000:40e0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4eee2c2fdf7mr8631358f8f.26.1797839584647;
        Sun, 20 Dec 2026 23:53:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 55/64] ceph: don't open sessions after a forced unmount
Date: Mon, 21 Dec 2026 08:52:00 +0100
Message-ID: <20261221075220.308494-56-max.kellermann@ionos.com>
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

register_session() and __open_session() refuse to open a session if
the client is fenced, but not after a forced unmount, which sets
CEPH_MOUNT_SHUTDOWN (overwriting CEPH_MOUNT_FENCE_IO).  A cap EXPORT,
for example, may then open a session while the sessions are torn down.

Check for both states.

Fixes: 48fec5d0a504 ("ceph: EIO all operations after forced umount")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dc87f1d2a925..174a30367832 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1140,7 +1140,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *s;
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+	if (ceph_sessions_torn_down(mdsc->fsc))
 		return ERR_PTR(-EIO);
 
 	if (mds >= mdsc->mdsmap->possible_max_rank)
@@ -1855,7 +1855,7 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	int mstate;
 	int mds = session->s_mds;
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+	if (ceph_sessions_torn_down(mdsc->fsc))
 		return -EIO;
 
 	/* wait for mds to go active? */
-- 
2.53.0

