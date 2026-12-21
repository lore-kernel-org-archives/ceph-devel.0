Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839584;
	b=sR3zvNm1D9ErhcPmXV0rHpDOZ+OTKsMT0KW3M7gNY/wT0NtQm1CjvdkzHC3XEtKeTXA7
	 uvk1GObttnNMs0noMItfyauRsHZqQ4S9GGW6Tr5gNw8JNFHdEEMhWj8GXTYWFu4eq39ft
	 7pmhWaCmjS5w3nMMA4T1ZDonjI1AiYGdnPClxih+3wrIa6Rg08hGMKB9S+56D3I4NfCQv
	 MxZ96b/wCa6kmMNVcOymp36NEKoC9otzcE1nNjS5z9EkOP0VeYSdte0jW80hFo7/1Rmxf
	 2T9O2hTqJ2cBlRsaYZbwhSwezMrg8oSnDi1mipPMG+iKkS1BjtaYgWuAvDV1LEWaf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
	b=0SN1ZG0xie6AB8K75Y7s25F4ZK2uEspEZLMViDTvWFynDLvinx0DlvU1IFBRM1nXS3Et
	 PH+sTCLe04xqWmttPma0symnmk+O1ZChoqDocu5oMyaZWinGsmHapclCQfG+7sbnbloGH
	 ag40AAtPP9ykCLfEU1jj15wkNC37X9M3Kovt7sCEgjviXNzqrNXNgjLiDYZTV4Qgv6Fb6
	 zibK+TuYVyhP932aG1LUSrVj4nB1ibtUWaYTh1E3ZoNbOz4qrGGaC1H2euBSQ5Raa5za4
	 c3UhyI/MX4+YHmTmaIaNjCMh6hhXUytSKWt8P47zkH1fbBzkK8O/UsQw0//Ea4wr3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LbIAU4Iy;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725D06073DC7
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725D06073DC7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LbIAU4Iy
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24076185e9.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839582; x=1798444382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
        b=LbIAU4IyzsJ/uxJFppPYcVwPhEmcJBaNaVyX9C8WRx1khJTIdWQ5hXMm+tJ3GVfzl3
         7NQs0vwYskj+KLQQGvsN4aMU+hyZrH2nzJP18OrB82a/RWoWnbABMQiy2ksn17l4LNyj
         wq31UAcssV95G8LTJ07wxc8YPhhEltDhJv7+5KsRvmir951jFljK0S+b2TPHAPWHbUw9
         zTO0J9IOH68JiIbb9EbzJfsNBu/RjlX77ek3hLhGdTrd566AZ0MfHKBg7ufi/aAXAlVM
         3FlzdO3Uyj7SBLBXDCgBFw3oN3TRj6wsX35GWTLZ82ZMEuo2MFUHTw4kd72h3Vaq/U7V
         N0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839582; x=1798444382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
        b=RtdTSNIUFgpBScSmhrHLZUe1a2BmJr/SxQzMsqHx6c2oAhY7twDgEdewedSeWyNgZP
         L9zOLDIOR+PqEoXzHUaXDn0b71EOXuVdmlSXhKWR/FqHVCNirvysZUzoQuHPRrVc6h60
         zP7J/ykvwAGEA5jm73hGhHZlFjag+3/ym4/WmMkxdsrCQr9H8t6GmX16iN1HNIPN2hWT
         jglLcorTcLiBwIPkoBYG6AaPs50w3PkuMyJQOrXotg+I5XIdS+rq18iYLaAEEutO+8F7
         MJp6+ZFgySM9guGAA+d4JSdBs4rk1ZxeXl5bVZYyEvMhav2fSYGoiAArlPkuifH70PCW
         Gyrg==
X-Forwarded-Encrypted: i=1; AL+hErEZ5iRbCTmvaiNiERVHjcD2JwD2/20atrE4r3TWy1R+ytuR1BUBEPaHipl5eJ8ExZS2/sgkrWqGCJ1x@vger.kernel.org
X-Gm-Message-State: AB4q+uFIay0eA2dgV3Uhhz8WdmAdad8sJWTG09cHRsEkBdG2OeGq2l47
	NZv+bbgR6pLvh4EqdKO9iEgX+vZPv8Y5H7en3ryrDZ7FyKXUMXtfzYvMhCaYCz0Usks=
X-Gm-Gg: AZFdTZeBa9HiKyPdVT+az8aqXIWLrOAI9prN5+ezgkMMzqMJcgAH32mgtpXJtxIDs9y
	1utNV/qrsTFUbTNWW7u+yKO//VwK1guzwBlMjEu7j7xmhgDTBgYOaFRoVNLJPuc/TI5d0zLOZZd
	O3IsVWer4VAYwC4fCXrBPWFIa+ozY6jqzzo8jPHaxLgc0mu0MDh7unC6lXLHnUw4nhaTmgcmjJo
	7mYMSI/Puui445rnbIJPlatLRZFyF+2uI+LUZtJU+En+juUXYj6zBiCoYb13ChNsKBzH5+sFYNL
	vA5nJreJJV22j0dg1Hf0EkuA2+s+IXYwqii4Bd2ZYp+TYQWvnUObm0MvMhO7i+lgLN5VbPPF7KD
	ewuoSosqwTszr9z9/6ZMNTq4DlUq71hwn0wRbQTtLGtDiie16cCXwRZ8XMOuTLLID2pkjL94HNB
	OhauiVraE6owvvfw5qU50OaKAWjfBrWzvoavM0eRqcoNrfSRDtgAhZVliqF0HI3pTqUzGxweiHv
	Hr1oGkVc0qFj6PkxziearY6I5QBq61i/5fPrCLmTqm02yKqlkMlHgmpWwpSWAMR/A/RLGi32w6P
	pZqsASgUp/3vVXl+GGJPzLOW2psqIuzJu/1B1Z2b7cQwm+WxIGuGM2oA5nIwyDREGQM26AXVUwl
	oXuJSiDnqpknTnJ0qeWOir7FxBorNvjKICfvtfMFHv4NSOmMQYA==
X-Received: by 2002:a05:600c:6610:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdb28c2582mr109022125e9.19.1797839581886;
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 51/64] ceph: drop replies of requests that wait for a resend
Date: Mon, 21 Dec 2026 08:51:56 +0100
Message-ID: <20261221075220.308494-52-max.kellermann@ionos.com>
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

ceph_mdsc_force_umount() cleans up the requests of a session that
stays registered, then kicks them.  An unsafe reply handled in between
links its request on the unsafe list that cleanup_session_requests()
has already been through, and kick_requests() skips it because it got
an unsafe reply: unless a safe reply arrives, the request stays
registered and delays the unmount.

Drop replies of requests whose r_attempts was reset for
kick_requests() (handle_forward() resets it too, but resends or queues
the request under the same lock).  This includes safe replies: after
an unsafe reply, the MDS omits the trace from the safe one, so it must
not be taken for the whole reply.

Fixes: 48fec5d0a504 ("ceph: EIO all operations after forced umount")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index bc29fb8e62c7..021b5b39d2e1 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4335,6 +4335,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/* cleaned up for kick_requests()?  It resends or fails it. */
+	if (!req->r_attempts &&
+	    !test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
-- 
2.53.0

