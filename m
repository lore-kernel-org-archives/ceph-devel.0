Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839561;
	b=nxUHGR3MEiJ45IwSxntg5NmFcmn1nEVQ32PlaQkxFz5SyUweI6PFQtZgb1B2sSAxHrxh
	 99J7cznjZ0FboW8zs90S8dVSAzD82Ar1lobdYUO1O/mFJMCYAd+lkGtc+tjKpdFn+R4y4
	 Aw9ukIpooTNEEDgaGg7nYBhxa7B6ff29+l25+JonvU/5i9l1zpltCgQVKEsP5hBI570iE
	 b/WUJudH8R1fAgIoWoD8ZEcGAVg73USfrRWKwK4CiRHMTCOG+xWBiITcq9E/HqA16du2n
	 PT63NJa8F9daqd38kVPjkVh4bhqQBs7i0EcgMRzpE2kDTQ4aiW1OWbvcLoM9ThTVAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
	b=iBefRMy0ZONHuMa5Mj3bTj2iuIfp2B1Jqr4gdGxlsU5/qKvqYqwxoYUFWogCO5LTdfVX
	 BdxwN605BfMLFz2kPH2Teo8aFH0RbFZFiWz6202Tbi9eL3AQ1/MpHtlYR32cXPpgggQ5v
	 lqCdFrLKGXsGMheeTwRiCR5Ep9wZDIc2fQsYiSL8ApKZtjpThl11l/tY5idE3T8eyfjkh
	 JBEmO59ezZs0TCNMQtHLDeJbhA+Dr8EdwCP53i4XDfSHfh45A2GeHtA08fkMVTZVFPcmB
	 Kh+dg/NNQ2yon5HlZdpoQ1adhE/RU73NW9ZoFRGKlQ69dXwb4pSja4r77AkztbR/uTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PHA8xJaV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA74606A69D
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA74606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PHA8xJaV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706706f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839559; x=1798444359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
        b=PHA8xJaVKxkS1DgkTo5ojv2aOSzkCrP4vvRMPMT2bo2fcOw8R4wPAhVs1GvpqxbV3k
         RaC9mL0tQ5vF/Hs4gYAM1Au7CX2sMWjZDxV34rhzb081J97+UXAsJtIpPgx8Y6vnKEU9
         16vy0Tsdt32QSG2PkbMvdu9FgOm1Uo6OLAoQwHefcrQZVJrHCSnUpsPIZ+LI3EFlTir4
         WG+0zGNtChDPHuRWne8TB53qDnVjjel9dgyxrSJDyAVLIdUPuH/ueK0uv3BfwkoN8lW0
         eN2yXSbGvh2WpBRoOme7Qlycqd3rwmW6zgGns9TjZGvWkCq+yJ93cMyM3SRCSJlAgKyq
         WFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839559; x=1798444359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
        b=0MqHuydQJStVHkLqR+u58SBEcQ4/NBp4dTgYEiSFRGXpRgJcGpZdP3ANvgpziqw3+y
         0oZUQUMCz1XawAlP9ZwIUHchBy2i9qaBVJkRJzxSFrHxgtXqNHRkOPhhgPmRu5uAmTtw
         LDzbOxykjlH5zWx22x32yP9CYsW/5S/jSCl5ESCxR93QRO68kRxHg249zKia5IVrefdT
         N+5nj8wQ8MS76xnw1Ko3ln41harR+d2sRCa3rABKIGdpc/pskd/+7pDvAKBePRYhI2vY
         3hSVlf5yeIXdjPM3rPSXXlWDya6t3SYgntggd6AQPYjtI5TKy9NDeR/nTdsGtccqU1vl
         7ULQ==
X-Forwarded-Encrypted: i=1; AL+hErHnVCmLtm/PM6G1DA74XEFtpDsaNE/Kzw+En7oeAxVZRn1palQKzKmp3AVBRpr/AU9zrpiVspxgrIa9@vger.kernel.org
X-Gm-Message-State: AB4q+uE1MZxlKm+tF+SQPx5bRYWeTEVHzASFPRwNOcvJ6XO6xmEcFV0X
	6G3In0wMyH1QjVFx0UNAeIlBjK0T2dYBEtBp1chXyui7zW/HhYJyZAUZosD1+bqUCUE=
X-Gm-Gg: AZFdTZfE0Le27GwgtX0t038yqSOjNAO8k+2bdzIvRar/GkACIlM0l3GtlkQNjTMeLpW
	bA37J5ghU6jHezgL4k11+KI6qZtaRHchbpEGC6jlu3sRFazzRmT9ThztWlWIg3sMe0uJ+LprcCD
	1sKB7FzfmaSX0xlXTss5bGaN/6Xy63c6hnNRmF9btqX/MerRM9iEVmGFRt9tMGf3cEf83yJ2QgZ
	cmyHL1ADUycYMmYCauOxOGAWR93yZOTSaHfoVFSfi2DMctKRrBKRY09egc7IRXmdqgvMN3yzctj
	ZRyVgKf9VSComYeVubcrC0epc11A6QyZRIPj9RLq2cv8UfqskUOBx/lzdiFfQMiPyQOjigNAo8C
	wD+yxUR2xgNvz2ZYd9FZwU1gc0K8DEYLdTHrmGHtO3InUPC6gMbd1Qj1Oi2MxF1emh0l8rsfZ7v
	nrtTb4RzgZbKMitANRVEood6PD/nfEc8i3LaaQFxe9axTmWoIvO0XvuziodEkgb8+rhOreNkSji
	YnN5uyoo0cyN9yoRbQzUhC58x2L2QbhtiMoo0kKUsPzFzH858QJg2569WN+8UeIVUdRLLrjvVJ6
	IH8G8azbWLLfyQ8qgM9A3NnCgHxgGuWIUE1Rn1aNE2ozGk6yDDo5e04IFHGgio2FFBYmdXynnlg
	S3fjnDnNA5wz5HzCwXjj5xO+34Vc8csfpZ/CtqQNQdwIu+hI4ytemaydLe+QpfY1dVlWNBXA=
X-Received: by 2002:a05:6000:454c:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4eee37bf86cmr7038237f8f.45.1797839559185;
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 19/64] ceph: release the new inode if ceph_get_inode() rejects the number
Date: Mon, 21 Dec 2026 08:51:24 +0100
Message-ID: <20261221075220.308494-20-max.kellermann@ionos.com>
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

ceph_get_inode() consumes the reference to the preallocated new inode,
but returns -EREMOTEIO for a reserved inode number before it does.
handle_reply() and ceph_atomic_open() then drop the pointer, so an MDS
that replies with or delegates a reserved inode number leaks one inode
per create.

Release the new inode on that path, too.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ee7074f0b69f..91ea0d87f9d0 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -286,8 +286,10 @@ struct inode *ceph_get_inode(struct super_block *sb, struct ceph_vino vino,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct inode *inode;
 
-	if (ceph_vino_is_reserved(vino))
+	if (ceph_vino_is_reserved(vino)) {
+		iput(newino);
 		return ERR_PTR(-EREMOTEIO);
+	}
 
 	if (newino) {
 		inode = inode_insert5(newino, (unsigned long)vino.ino,
-- 
2.53.0

