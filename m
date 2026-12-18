Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596760;
	b=2NuuvMNMabuYHLZo/OUj4czW6cdJ40bnaL2BblUJB5mfp6ERgBnam/yWh7HmYLDJvVND
	 /9cYYDztzLBcIPNVJNThM87SBXhDs8Dn8uoRq/P43srFARUlvbWKj8AwG0HBBZwovAPls
	 kxeLEwUsl8tKPYMnGDoaohMeUXYi4v/Bw0OJUmcSR9Om4VMCpJNzktOnBzPOVzjz6BOvW
	 dB3WqFKESPjyBJ4e/gulFgL9FEWp1J9ZETT7QNrDugVbmLeDKBtiHGVeRdZSGxGvrtPNt
	 OyaK3a1cg4tn5c1fgRw7W7qYH07K5n53iLawR7qsiIsBVMPtaHsaSzXOw+77s7li+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
	b=5Tp5EL9bdK+y8BnrdVtRYv6M4QBtRTNDz8hqIq03utXezDPLoG1Z74XI+gp6Vqviue8T
	 MNTYBV6o7U+p7tBsrTuf8BDyz6AEVnMozWtoZhOZPy80YG2LJJRCKAk7Njge2u7LJo0rt
	 L3yqErfEo/ur+MUraVY9GRlHdaP4ULWcpuFx6COBRJL/w6LViZQHVig8TqrrD71LMuSTT
	 2B60l5E6/fN5yKL6oCZKwN9AgbMmJm64nMe3Za3Vl3V1Rf4IIrjfsyPm+twJtF0RE0fVK
	 Nyfv+ydEKe5p52un8/TGqbYa3PmSIENZFJ+HD2q0RgNrxXuR8PeS6WPz694chTdKkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TGRQHprd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6765260705C9
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6765260705C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TGRQHprd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1007013f8f.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596759; x=1798201559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
        b=TGRQHprd7QVpJb/aH4CxIzgUt0+eE0paxy4v/zJyO9y1Z7AfgLs8TBcMpSmgj6TgsM
         M4gtSoPAKKIry07zBYMQmJja6IzHAA+u7Fik82tZbBwoi8REh1FLqZbc80XgTbHVEv/8
         SyRDWG8Xs1iqUmN4EA4DWlEGCzabGv3gPdCLMaezRuNBwArzamEJc7AQmKf45sAr1Yix
         epEgSCEpbZMGl2OFul9JPGUbZjYA6kNOKy2m9gffJQFYPUe0qGtCGjoY8/A+tRPj8iSS
         s3LkgHUdEzQpekRhLZOWtePNpmAgQRk3yozAVL2lOrQal33GlRxLYMODKb51EwSRoDpT
         ikPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596759; x=1798201559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dr9hGBGmr1WaoA9QVEDtjvQRGzmfupfz5RGDTPl5m1o=;
        b=THwwRMo/rlMlKkbz1PdNKoXx4oHQ8xYa4kM3sDIvdRQRsjjC6e+bAJiCJswyv4Zqx/
         GPqzaFHwJtAuLyd2762ixAdWSOAHEx3lSBtfI+ld0ZatX4yYGi8pxC1lZI69zPmv8kO+
         LYlc0sk5zP7bv3lEwsUg9xwpWnfi3snixdrdsXha7XY+JZfCiLM0rT1nf57zGPSUvwLc
         lRLeAtnF+5gM37/x0ZqpB9OeZUBhpz/vxn9Lk87X2hKiifl3GSUW4B46GpytKva/+4zM
         m1nYaXPwER4Jt6sj3E1n07i0lFab/tOxAudkTFdRXcdmT9i7TOVeBsDgjkfZznShyMVo
         P3bw==
X-Forwarded-Encrypted: i=1; AL+hErFTcixIKM76dI/e7ksJMF3YXIG3ciUGE04B1qvoxL6bgSTTssynRYxUINyxz+Ng4sjYGL2/fffn0tZv@vger.kernel.org
X-Gm-Message-State: AB4q+uGuV8OBpXYk5glDTR3zGgzFptm8Uk3Nmpf6Ns02zXOkTH/eETL5
	lUdel8fJymQ4zE9y2eEvxS23BiuiHvQWH2qhsNem+Zxhk6kgKFh5OW7cFfDMo+s4sJg=
X-Gm-Gg: AZFdTZcOufhq2BrT0JNocUTuMBNT/JDVtjgLJIvrBHWbQdaTY1qYH6SNh0+t4swOgaW
	2e8NQoDlcPcIVoJK9eaFS6ZPrKyvMX+++jqKya65CqWScAxfSNiPX6HEii1fwNE1YwoTmoqbf6A
	KPBlXVrQNjgm5rUB8aBCJ9JoB94wrZM6dMnzr7QrCL9/lXas5jwAPk3QPsg+ZVQdBiFwzVtoXpT
	cqX4hi9KB8pNlpy9WZjEsZ7mzhVWNEMuN24ByjsdtW2v2/kuI4Sht1nwEnEzOL2uyj/c1sJG4lv
	jY08OU7v5D1svauvQtEy1EhJJy3VQrCGfOSR/n4KO65j6EvKf3Mz2+epLEu2VnsgR5W5xNrUo0H
	AiQs9gabb7Tb2gwgMyucYAy6s3iGWEMayoFQx/4PeXl5XrDDYhjiTX4cIgz6gtT0hKph5gGNf7W
	94ZOF5vj+UfMAPBZFEtv1b2QRf/x+LpEXA+skxZcsW6BGmUY8n0dZADyfa2FE7yYY09lXsQ7yXh
	G7GIlluh/G+DEx+9v/GHQHIfZk5NhrSIWTp/8Jn6RweFZ4z0Q0gqV/x1RTjEvc/Of+50h/CGG+v
	h+ni4NLgVcf0dOONhj+GdU0rCi46jrdZW3+D4kXkn/0XecRf6dy/v7iJkLviE69rHRai2U9IiEr
	3oMR5/rIGGR87GX1y9tjfVz05OWc6FphLRvKc5BhWtgHLpv9hnIo=
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd9e0b122cmr84112585e9.7.1797596758976;
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 36/51] ceph: fail async unlinks that get -EJUKEBOX after the submission
Date: Fri, 18 Dec 2026 13:25:10 +0100
Message-ID: <20261218122526.3429257-37-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
the dentry, but the MDS never unlinks the file, and no error is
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
index 232e9089543a..34483e745cd2 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1286,8 +1286,13 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 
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

