Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596761;
	b=N7fAcB8YKs7HR4wAUnZTCVx2SsjbRvzcxID99N2T10/XSufxByeoxRBi6XqEhKKlOg8W
	 ekfgfvVFXrIodwajnvF5yTzerS6UW/IYLZCcCAajeCVom6Z0LH9dSei+XlLMwScp42Tae
	 E3rPqrBZ52Pr/RPkY4mVt+unYl5v61ybRtd8fXDFGRoXFc6c+TmDgrjrbKGPBHGO9Q1hR
	 U89NC67K5qOI7iGdUSNM5bBVQfpmu7YQ2wLefTInEM0rGOdHLzVAEnNnvCXo1e/pLeckr
	 0VmAd96iTAT2+Y+PatzjtTjWSPkFFpxiEcOnRQFP5NzQrLGRG2NSOQtwQCp4AM9Os3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
	b=5ktMmj3qd67VBjAQ4T/6BiM0ZRwguQAG0sMnD91/k5aMM86WJq7CT/fGh5hqLWYDkDiC
	 jPP4uDWyGKArFuARu4QS35hEdNUo4XvV8Bh0uEGgNZshHUWt3UghSC/OMZZOznBUGKobi
	 cCL8PYCMy/tIVWV0kOgkDzR0c5ddQXkuuDZ/N27jzKGCDRS6VbEpOHqDjZmgsrGKa7TXY
	 S+KQ2tKFxgqSQxyT49I/ZQFCnilKZ1qhfiT5uUGXneI75nYmV0XC6dvpvd1h1Nh+I/wkw
	 1r1K2ZenUKMFuY7MHYaO8N7fS/6i0BIh2gJFvmugFK0e+SZIoORnFO+3F35r6L0bAzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=g1d2i4iH;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2343C60705E3
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2343C60705E3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=g1d2i4iH
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1319837f8f.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596759; x=1798201559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
        b=g1d2i4iHOuxHHYMC50q7OLMHnS8npzdn6xW++TaSklq78CP6Qv0GejYdTKEZuOwWbh
         /Vb5B386LVr5ZAbDiyQkLaRKL9ODpldSvNdJzlVeZQwS3j4IUuEHFPipsjvKriFA+7AS
         AUMmDluCrfGjLzPjGlLUfJ97V8bxV3UCCmZ5Un0vAeIZmJ6JQo36NUHwTUqs8J3qnfT5
         aGpGgGzkxbpCkXyk/INfKctkkQ7/wS1HIYPpY/h37IFZFW8WulWrIvtpeU3UGOthEFzZ
         28MiqXvhXif6nKez/p6ftAPIag0YJVGpPDG+7l7WYpytaLGj941X+8hSJAjqE7PPmqVO
         hqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596759; x=1798201559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEj3CZtPfCUZvD8gJ5oS8vLPlGPT6sZsBWcSlT3+yEw=;
        b=WNtz/Aig/I5RdLQ2tLjwl+CiajrFoi9U/fbTfYbTQu2ud6tRytTNhar3iZjkIeCQ4P
         6tw/cK1i/6FW9/KgvGT3JvOyLDAp2eGe/lxPwVVbU13t9SXFbbZ1o9M740k37RZf6iG1
         DMFUjSYXdXUbQYx6Uh38Jx/FjvEz0DTg/GmFbTk6J1vNywM97oxE0n5Eb8Mm/UQvQrDA
         YCbq+v6zEKYOrHf13Ouo9Kmzl2id6V31UtJEbbkfeUbBbSh8Asm23W0z7g0fIEP6BZ7o
         1VgnMBb1XYKq5NQCcAL0RFAzFbTN0U0rba1ltrzz6fv3JyogXZCcug0FFOasUo/zZph7
         ppKg==
X-Forwarded-Encrypted: i=1; AL+hErEObUxF+F9+3+oH5SrOm2crfRSteIamREv2zSfhO4F5+xZz1GKR9fxykdLaWIL7X4EIxGh0nqI8YBbt@vger.kernel.org
X-Gm-Message-State: AB4q+uGQfGMYoEoe5/i9SPIWoLVInZTXToLLW8A+RCnROvw4eqbwUIrf
	Nyr2cNQwb86uPrYZbcqFmwmw+1XL3EdVSb8kH9/HKtA7wk6d35FqHRLsB/PZqf7t2Ig=
X-Gm-Gg: AZFdTZcgQW9XqxCIghtuDxjQDY3h1oiy3gilXI4/AR4YRT77h2BCASiRYAUVlucUbuv
	OpPZJxqi48ZF5YaP3qSZBa3XRYERkjaoZCreAz6EzilyeRl2LFjFeCDfjYBXTmE/Z0KSEmCeKqf
	+l8uFP4QC1jimqB8Itww2zIm0MN972d8XH+lZMsOg70aiWcSpf14sk4mUpfLsFOKv2nBWdjMgIR
	ry11qHDgFParPhgR9covCgjnlcuFGFefbkYr6cnWv8A9hLXpose+HiW50CsaMheqjiKsj7eXTKA
	vIyNwo/eO0JUIXVdwOcaL3w2jZCf1IYO6YKGzHMECPMWD42eu9t7szUBlnWeq/j8/GknFg72mQ7
	lIKcF8cgWeKx6JZ0v5ooZCrSjy1LqTR3aJAIaM8pmGtiRBb93CceDGaYgqoo/+Kgacx4J2sOLgS
	oXBvBF+e+2bgc4WVcu2KYQOVhSkkpfBZDVRQp91oMZ3T+BHusV6moH2aH8Exy+WGUm3Gqy0Z1ex
	4nIDIPuQ3TbUPUFEyac/Ca1tvda+PF5kKK1fWwPFz7QlLqYdzJBlQpC0prMc/LA+hRlPWL1Ntan
	ek23ylX8uiVxkd2dqt9KwF3A+94eveJl7+fVCD4+5tfFR1vifZY6vxLFdsF/wDJCpr0/RvVnJFw
	ow3x4gJjdUJOJlop29L5YnvguGW9kJORn8oZkYqoGStHFwSrD9fE=
X-Received: by 2002:a05:600c:4f48:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bd9dee925dmr87465545e9.0.1797596759624;
        Fri, 18 Dec 2026 04:25:59 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:59 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 37/51] ceph: reject delegated inode ranges that wrap around
Date: Fri, 18 Dec 2026 13:25:11 +0100
Message-ID: <20261218122526.3429257-38-max.kellermann@ionos.com>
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

ceph_parse_deleg_inos() rejects a delegated range that starts below
CEPH_INO_SYSTEM_BASE, but not one that wraps past U64_MAX.  A range
starting just below U64_MAX then delegates 0, 1 and the other reserved
inode numbers, and async creates with them fail.

Reject such a range, too.

Fixes: d48464878708 ("ceph: decode interval_sets for delegated inos")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index ecae526ce541..10088bfe64da 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -695,7 +695,7 @@ static int ceph_parse_deleg_inos(void **p, void *end,
 		ceph_decode_64_safe(p, end, len, bad);
 
 		/* Don't accept a delegation of system inodes */
-		if (start < CEPH_INO_SYSTEM_BASE) {
+		if (start < CEPH_INO_SYSTEM_BASE || len > U64_MAX - start) {
 			pr_warn_ratelimited_client(cl,
 				"ignoring reserved inode range delegation (start=0x%llx len=0x%llx)\n",
 				start, len);
-- 
2.53.0

