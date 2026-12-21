Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861008;
	b=FHRfzCXc5dPi4cAOwhHs0+vKG/5axW9Iglk5xmWyP4p8nlR8pVSmgsm9mDFdhJsq84FS
	 WNSsn5/G5CpmVdxKf/2uXp/2rus+wL4iIeq4VsEKcTPQdwOat9N5AiHJT9XPtzV+YzB/t
	 lu5Y5lEsoL3ViHC0myvq6XGxnVQvC73sdJ2aFW82FAKRkj9Dl8duciILaQRa7860pVItn
	 VqcblPqydkJmTMr0Kaajuisim0oLSRcDjfCN0DM/jK0tdUWKyxySNiISoyQjocoYHvSnZ
	 SY7PicPiYDojVISUBfETYFXWdEy4QtNkeHP/4GM1nF+QM48rF44SJ8eYQQYXnD1aXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
	b=MEJEJtyrmVdLDp/g32Bge0Nhzju1xV/6vEYX8VTcvp48O6rM1B5zEJKXunCXfJ/asagA
	 1TpuRuvbViSy3nMHymGUibLwpgAQ3KaIh0VJ+tNhxYFJKo7TW64PRPuRgVWmsFTtoiENW
	 06Ks8YSOy/M/i5HxpLXUlO9u6ausUzRBQ51iDOP+8f+zVTTlxmPCrFUoLxn4Uj7g5wVmb
	 18fWkzVgSdlOAsU4ok7WCrTmDL75Q4WOCyOA/c+5JZmRHY6bweg3w7trVRv72T811dvHg
	 0A6fDcvqQK9uyEufK5L+NsNrDN3tFUzMB5CLa5Nklqwou55CNpInzcFik31NsGzjctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Hn/lpw7l";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E397E606A68C
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E397E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Hn/lpw7l
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so8600925e9.2
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861006; x=1798465806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
        b=Hn/lpw7l/yTx6H25O8j1uX4V3ukrnsQFrvJq/cvCtM0oeWkydhJBpiRiqRatbNVGy5
         kClhILVz6zrQfwu9J2+ZUa3EdRNDUTzDMa56GqeSSe0fKwEPzJeAhZ5HDrDC0kap3LN8
         sZv9SdZuY1sJckPOLIUUzPsyxbkeDIIQh2PMMR4ZzaOThYPpylh4beUFKvrBNybInwc5
         O+cg92BM6O5dLzPTNiy/+yL/CTutOaadSOehi4ilcP8jIXiF6XpAOZMPE1hQriUBpfim
         cjpVpT8j7eMpyGn9K7wfEs5Iz91TvUD6a3/AAQv/QDnuH+8tfB0rqM1IG1hDDMMfz7TJ
         fFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861006; x=1798465806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
        b=bIxkiGLt7nJaHtCtfbkucObFizMRYD2pT6WSYDmEvuceindkGNrddcDYOSbmk5iM/O
         ccO+qrTucLn66owfDcg7pi54wepWn44t4an1iTl7n7JEQFetRdj0m+Ah7UnAg/EnwYmT
         is5sZhrd3HAic0K/KATeVw4fYDT8hyfljPciDiN7Rl19DEPfHa2G380DV9h1UAErt0on
         6Ve8Aan3C1+iC90Cc531+1k6NAv2FUSB09cpmTfKwoYontASJ1lDdpMn+lBBVXMS+zCP
         yd9GWKznosMe1gBMSILR3U0EiqYiEfWf8cyAxaVezWrgNd5VxuVtKuqIlp5jbr4/J1CR
         8TIw==
X-Forwarded-Encrypted: i=1; AL+hErEBp+UQ4DXz9WEK3gMw3pNZsYCTjuq1MxY4tM0HTocKdtlTh4TRjmPB6IuU/1PZZ1xVH1tDHA/QT6fB@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ldCoxPQhhskpTuVopzl+X3OI8vqEp0O3r0gL66aGRHS6O2wf
	jPPI94K0lIE8KufCpBuIpbIqM7D2lGsOZ6aht937vEx7xSe4qb8C3PcypI4FOT24sKk=
X-Gm-Gg: AZFdTZdvi/n27zMdP8DImRiQzgPOuInW87APwbWGfZf+hJW3QNRprgMx1rTx5qlEWgw
	ClX5e/UinnITJy5Rr/tCkEQ1K7x1AkcE1zohgGlYUeiOJKQ4+g6XmjDEu+G7t4wgemILuPszrtZ
	uGjLc7kaxzXXRipSYL3uoHtmOlnaaxNO0y6Q1b2MxR2uur75JosCgruHOvwmrrCbEb1exRZGNvx
	7n4nd2CvlV60pLqVez2nma3901s4SbGDh1Bge4FHC/a5sNkEFuksJ/xQ00MGakRYiLZtkxf/zvP
	69HNHU7ZmOGyfPN0Wu06pJVEO5WXriT1U94eUdn8z3IRF9tpvI0E3uNIJ/VUMufptSx5cYsDzNQ
	kOCN9DAWypYVCHBEG9xhl61/hkY4hospRcAEbVSyPvKDay2nYj/RRTkyZFtIxVrB0Niodz+eghI
	DhG3/NWNUMARJRGJd4fOVycSGV1rb8rchRNQZTvXOnVFhZ4MNcv8n84qObD+49FmP23452LTctM
	I07TgYs150dFkw3gCUBDBfE+xPNgG7yXz37o4SmIUjKog9reuLWqBv2RW4JSZ49rd524p1TAfCK
	82ibmJbZKqeHYHeVqYUCmZMyuXx72pW8RmLYExCqzGE1W6i0A01oLQSOk9DYGe5+J2MT3Q1y9Fe
	qtQoRUioWTatH6mFxElESTDWdXItdYYvNxgw3z9dEsJByhxlNKJs=
X-Received: by 2002:a05:600c:198a:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdbca20643mr78365545e9.30.1797861006034;
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ceph: clamp the MDS result in ceph_async_unlink_cb()
Date: Mon, 21 Dec 2026 14:49:57 +0100
Message-ID: <20261221134958.810317-3-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() passes the server-controlled head->result to
mapping_set_error() without a range check; values outside the errno
range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
like ceph_mdsc_wait_request() does.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..860c98e46bc7 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1268,8 +1268,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
 	struct ceph_client *cl = fsc->client;
 	struct ceph_dentry_info *di = ceph_dentry(dentry);
-	int result = req->r_err ? req->r_err :
-			le32_to_cpu(req->r_reply_info.head->result);
+	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
 
 	if (!test_bit(CEPH_DENTRY_ASYNC_UNLINK_BIT, &di->flags))
 		pr_warn_client(cl,
-- 
2.53.0

