Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861008;
	b=qj1sbxIAatwoQQRInRnTI2k+akRqAgWOAi+NPbLzn/lY9OWp7yr3VdqiZMM6tw/V8Sqh
	 IV3pBGDz3mKWTHgiCh9SoaJmmWSqx/U0AGBkV4aFbCKYNxQ9R72jl/wr1LN1uQDRAfC+R
	 mGlSkQ8pTE3wqVXtoKW/ApK2+3HUJvCs8ICD8D+/HB1rpQ6nmIeuSzaiAJztZgDWLH0RE
	 9jY2ITYO+iFsZzDIiV4gzUHR7OlkkicTdK4QqFPSCjGD+OlJA6s0I0EA4pcMZNjdsYl4P
	 +PIvu7uAf24O618Fad/WOFeEd26neXnvyUQKuPlJtOvHFgriLy826MPpMLRHFM0jQsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
	b=Ofsh2AxD/tAOL0fP5HHrmAEOFx3Y2LgtIpYKzHXo53qaSaWzLgty6n1YKyOFkIRnZBUy
	 ZDCTXxxto5vmoKWR7SsT9aSN5WQnhHhWs8iHo4u0j9SeU3AGWo5xUQg+pFYb8EbUm+ce7
	 AypgCeFNOjVxNt84o88HlaID0Mfeivkm/k9YQhFeR/dy4wteCYMUhi7yfX08p+dOBrWpl
	 3EOWGd+QwwfgxswGKcLd7YxodQFQZM5HD1y/cxjmnEBCNw6IdFIgQ0BSp1VropUOIZnIq
	 him32KqcQDNVMKelUrJxQieE4eRA+5/QjdXbpFFMMiCw1SCjXI9VlxUCW+GLBIXhGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wcy9KjF8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B55606A33A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B55606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wcy9KjF8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so1467095e9.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861007; x=1798465807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
        b=Wcy9KjF8OCOqVmZwu03IrPZrDbmgAR+ZtrZC1akeOnD53F4vCIHx+zBe9V4entRlDE
         0C9GYr27W2PxyHhMR09MIMXy4fq41JeCLsh1ITAhPyxdogkAdhPYQyefjOcWuVpSrPTq
         subqP+0ojFavXf0rSUSnV+7dD5qkvG0Gw1n9vCCxfG4fH04Mmlk8e0WeEJF+VztGhzbV
         o8SheqQxayQEX1WHpEPd2sI0G2TwmzqeVNj3uKR287l28VmmEUMEwirqANau4991xCSc
         NhPhh5CyEJjORBbgySA+BkTweS2MJuS7GDvgbA56dyYmU0Tb1cB/HGBjMezLCr8K2hBN
         nZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861007; x=1798465807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
        b=av61JdAtCt9dDyhmwk+xQlMuFUH12FOLlxw1LrzatgRmhuuWemjHi67ARipPZMO20K
         hAGR4O85o/zVOXDQxX4ylbT1v6r5qqeDwPEUPzEgrEO9wuF6vjnRR0ijBmm8pZ16vEqz
         6runQrjZcpxOUefeGL3tnJOxYGdthD5iI4jR8871vDkPyr84c4j41imQODMGaEcM17PA
         GVFZKyNIs8s5k1RDMlETA4R6J/UqP52qRq74fPl4sh3GlIJ4IGS7Dx9fonYt29UKneJR
         nsRi8JTwjOYTfDQDO45lKLb0VnMz41pgDdlnGke+mkFqs/jkAGEs3z3frR5UIVM/sAM9
         VuCQ==
X-Forwarded-Encrypted: i=1; AL+hErHjp00bMPxv2vPQqd1/4sCRfNWpnTwtVtGsIzr/36GKOWCiF2eSpCiNlmX5KAUWY1EKw48KKA3vUn8W@vger.kernel.org
X-Gm-Message-State: AB4q+uGoqE4Ob2ZIWeuhqyvcbZgFLspkqwXK6mdiixfEhizfTap8syG5
	+Kfa2YUnXO6EmAt/Crco7Kgf9RyGSnhtwh1WLeQNai2nfjpaSijV1tU7zSLatWnhOGg=
X-Gm-Gg: AZFdTZf08ptPm+JMJUAJ3BxTWv41kBXzIkbMzlVQe3fcecaLcgYn+gFJ1/g4wjMpU0Z
	fxPEnFqSVbeWUxZhHqAT4CibvvXT7UCEPPJMVpBXmsgxER3h6IaEOsszzCnNvpjwCCfrzbBsu4T
	+OAsYj09z0ARIvGFp458W73PvbSPN996ZaiRkrJtngUvotVsGHDzH5mhyLdhTwYxHkws7wHsil7
	Q65ijrir/HBKuQXaB/NcDfwCFKfRN2Q3NLvQpDBmUrmc+HAxPHo35metLJ0kIkpbtcTZYiCHwK8
	0EcuOkfmG07Fu1lZdT8+MYV4EwCjQJVU/4nuaOS0wMd8FIg+i1j5vNOmwc/yRloY3MWJsbD42ns
	j1fmwnoVD4S75rq7Ay4aZOBeMAUVW6KczA4OSaHlETh0gbnicXrmbm4cNEbwPtVqthveRWHtrkN
	kCeAtlpiXzDZnUiNJMdkKi6cAINnw7km0CszTNexK289drJSXd2KuZZKQ20Dh6udYpVu2Jz3TZX
	OZDrJpPnmsACY492G9WRk0nQr32LB6OtjdRQ/Z8IE/E9Dyv/hEByMjYZK82ZBJo1tuQ4UT/WlXM
	MG1DAFdiLhhGgn+sUHT7tLY7EElP2zWGtOuXAVzmhFW9zwEjiTbaVfOr036KcM/Vi6cxZW+ma7a
	3a5eKc6pqHLoCQSL6Zt32jubTOLitGVtHu/YPb0oTgne9uWjtCmTslRgC7UOf/GAcc1atshTyPA
	==
X-Received: by 2002:a05:600c:8594:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcce28f5emr655665e9.8.1797861006788;
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ceph: clamp the MDS result in ceph_async_create_cb()
Date: Mon, 21 Dec 2026 14:49:58 +0100
Message-ID: <20261221134958.810317-4-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

ceph_async_create_cb() passes the server-controlled head->result to
mapping_set_error() without a range check; values outside the errno
range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
like ceph_mdsc_wait_request() does.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..5aa7ea0e693c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -622,8 +622,7 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	struct dentry *dentry = req->r_dentry;
 	struct inode *dinode = d_inode(dentry);
 	struct inode *tinode = req->r_target_inode;
-	int result = req->r_err ? req->r_err :
-			le32_to_cpu(req->r_reply_info.head->result);
+	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
 
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-- 
2.53.0

