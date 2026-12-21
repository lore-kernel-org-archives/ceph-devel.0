Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839580;
	b=X3D66MDDnlFMA/z/GXmev+DrYOX8K94ouLXREx8UbutDbGW4BJlpuXXQ7qL9E1l94Akq
	 PZZh9KYP8pqV5CLPZ6lFmEW4285TwOm9SDzhZQRbJzPHr3Ijui3XIoQypimMzPLqIZSSr
	 SAC603jJ88RS65QiXwapvG2xE4reoSIg61Z7aKgvgkJhc3rEA1I9aCyWwfDBcF27Njm5f
	 G5hfr/hba7Ph6/6zuezuJzILVlYroaFVsLwjDEpeW0MyD+IAXccZPIS/xjQ0ESCqVcuGu
	 tFIndCGeoC1Ujb3C7nqFglxBseHeSsLWEXAwn9Qk/2JdWCWQLPBOMwB48crw1NzOSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
	b=ieg12velRsvZuI+ODt6haT9Ts38Dkb8mtfSt6HxQAFVPDvc7HVYcEoQOXe+1ADa53MJl
	 6nVMozSIb0dNu4a8vPV307++pjbkuGDb4ML8bgH7GoHJYvOnDfFNP2EtcGIqGtahMtEfJ
	 O8J5WNGsHMRipmpeyMo0pNHYheWXNxySw8DoRomCq9DBVdZhYi14e1CZ6bEoe8sRQ237Z
	 ssTaYwRNKVPSMsC5mKH/y3/Hhym2rtsF6y14zTt8ARVmKehDc+wzlmMRZLj3OvIRavxEw
	 iFfzm+JhMbDuvkWD8t4cZ1fLWqB6uBVln6o0YYYZDXbjgP/fTDOkHCaefp/D+QSGaMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GHPcq29h;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB8D6072723
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB8D6072723
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GHPcq29h
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so458324f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839579; x=1798444379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
        b=GHPcq29hl7cMfZJ/URTGzWs1m/RJRuntPij9C69CSN/3QzmfSn59LzRVg4efD2OlzP
         KQk1yIPcHoZJ6iH8rfMZf+pmrFwk1DZfNsdV692L7C6ivZg5yv4pPlaqEXja8hYdBhN3
         H6k8srgvuvzju3o05HkmjjNQwenv16ayiW6FCJdH4Gq6W36/ykz195zL0XbXjWRURpDC
         ZWD4mik83ALycRdEXqnmten+Kwc0h3py1fnUsNorcJXTil+bUwbC43Jye+DaTbKiCoXB
         YUEZcC9T4/iI9fifQ60fWher7aESk1evbX7h19Ypcns+/dDrdYbHiHnuRf7poO0flfQY
         SCsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839579; x=1798444379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
        b=bAfCB1xglN/aCj51y+aoZpYFYc/m8pWBHOMkexXXZKykX++1d4BH9r6XmakbqudFv9
         ltWu/DzNQQ87sMFrkyRLNXFWnglVz1FwJT/aY6KblpmK2kk4nzdZjf2bYZIDojwPO1RS
         FLRtHr3shk2ppBwJvFCmtUCcv3lsmDLh4FXMns/4t7tJDec6Wrwu6WWq7/TqVTVZ7hve
         jO6FSiMvgExgbYvN/I1RYnMFZQCou0P8AkeqkUajg9VIgb67mOrZoszJpET1ohLS9vF1
         kQfCKKvg6VEhVnEfRdZClEdZkSCpxAAlhGd8058gnQ9JovyNl4ea794ePffs9pZDiafQ
         6sGg==
X-Forwarded-Encrypted: i=1; AL+hErFP/+XPTXD1kY+sfBlFUGpRwhaLJbbqrpOvQtTBmSA1frbv6e3SICbucOcojY1S4eQwabFhqnH5+bQK@vger.kernel.org
X-Gm-Message-State: AB4q+uGzorCEavo0tLM0yvK5LASkQjKUwjtN0iaO2ROjO2AGhZx2U2Zd
	tZUA9SVkaUB+gveNWlSMbxC6nvN1+NmHiXE8F1IBN6neesNkAEw5umlWaAVHnKFoGzk=
X-Gm-Gg: AZFdTZf1beWpDxF3+hXhDqNil2ugKMbCm4Y/2X7GQlSlf1GQOkdQg+JDOwHguVD1QHA
	oBMCg1qGrP9Nvp2Qytfun2eGfA4g/uIWy8lVG9GIa+a7/hVhW9sQ+8rL7okg9rNhfHhxf9GdkNc
	awxk5/7KdqiG7+ltZboUpxC+5RO55L8VpZZBRvoiTkHJ7HQdy5LT9N9DD1xqkIcu9B6Au8tQUPN
	fWDReeou5qp+YrxSwa0ustAP047FvjBINN/6kW4hFHvChtkR85pHEU0fjwwX3EIV1EdBJ9otd+K
	mNpQqlOk+/YNXl3d6zw1+Og+qx/lhNL4A0BETzZv/WcyDPNt2wX2B50ZFMl5XO0AUTpyvomtvC9
	3TN7YBHM/QLTONIBcyRqF1oWBuBaTFb+j8WQjhgVsdnJR45ygtHYo5Tlk+wGgCAIiXpGpMh66sH
	wlnftS2kyIyGQA16DSRdH/lBxoIFOXPZPLF72fftq1HVF8M5Vzr5uCAxSTidgxf6/4i1w43bSwe
	zFoaqAbHnQ8aMNFur2YYBMNj4JQTsWmBYHFuhYqXHsZdzP0Konm/yxw6hkwQ79hYc/ofEcX6ko2
	vSvAy7q+WiU5p2L4ZPdlJ9E9VIMq+zI5ZDNT/QOqFBBDp4o+ABO7iBsMsuX7wU8NvNXJQFWSOAM
	wAR40G/ciof7BfXHj1eZaOMd4XFbWKuZlBjhq1fi2Iv7wJ7Imuw==
X-Received: by 2002:a05:6000:290b:b0:4ef:df90:e877 with SMTP id ffacd0b85a97d-4efdf90e9d2mr1919500f8f.26.1797839578889;
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 47/64] ceph: fail async unlinks that get -EJUKEBOX after the submission
Date: Mon, 21 Dec 2026 08:51:52 +0100
Message-ID: <20261221075220.308494-48-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() skips a request that completed with -EJUKEBOX,
as ceph_unlink() resubmits it synchronously.  But __do_request() also
fails an async request with -EJUKEBOX if it is forwarded or kicked to
an MDS that is not active or whose session is not open.  Then nobody
resubmits it: ceph_unlink() has already returned success and deleted
the dentry, but the MDS may never unlink the file, and no error is
recorded.

Skip the request only if it was never sent, and fail the unlink with
-EIO otherwise.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index d7cf21623d8b..9b36b67fedd8 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1297,8 +1297,13 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 
 	synchronize_rcu();
 
-	if (result == -EJUKEBOX)
-		goto out;
+	if (result == -EJUKEBOX) {
+		/* never sent: ceph_unlink() resubmits it */
+		if (!req->r_request)
+			goto out;
+		/* the MDS changed after the submission, nobody resubmits */
+		result = -EIO;
+	}
 
 	/* If op failed, mark everyone involved for errors */
 	if (result) {
-- 
2.53.0

