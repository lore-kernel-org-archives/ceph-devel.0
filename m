Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898463;
	b=I7m4oUFuP2TTGu95sJRf9rtNxChZ6FFOavFtvdQRPXUbsJUu1FGl97ewz8yOgTaA0+4X
	 Bs5lEbdfMLamVRlNZ7Yd6lBCuM6KGNWUvpLgaUXoxHl95OIC1qFSaiRf0HDEi7H76WM45
	 BaQV96h6akpTfFX1MMeWcoISAc67p/NLGLc9vfwz7v5zFPibbNfJZJ89eYR6oDzrq95Vw
	 QNUQesORLp57Q4Cr+Tuv3CxkmLB6yl0GV3OLBj0u18Q8fZF0QMse3LoewDypIIO8YN7R0
	 VGRNahElTc1HUOBVhjPo9QDcmAPNYpfgXd/56/eC1Z/nt60ux1IHIAHWiklAGqhq9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898463;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=R19EWOBYZ407tdwhpHgrn+kVI5c8bpVR9z3NL3a9M5I=;
	b=Kr6BVrrc5Uya/kr8YTKEkCac5w334VygYFMQn9F7KKsGJPNXBWl9d9OYaSn80aGpbhop
	 +6sOqrwvhK9ss9UYQhf6vUWlmgAJF/NIoLhRwszSE/ZRYUYD3uMd7gzxj4sl1InsIYMPK
	 8Nq1TFVE6ltMB+Ha89KNIbK6Ajg64KRUiXXvZh3qSPxPSOu05mz9TV59yJyMyK6WsMY+f
	 hauxZddPOzGA7zDeGwesLfhEtrhI/SXOeVn2JhhHdobGTNQGaJxYczdRNZ/mIKxq8aby+
	 hZt1loJ7pA7YU80IzF72cpvMUntCDytGkPT/gy7t1XMTpKqUx+5MWe9sQMHE1XAYR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=M93jaMDo;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ICR+8RK1;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18450606A31D
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18450606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=M93jaMDo;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ICR+8RK1
DKIM2-Signature: i=1; m=1; t=1796898462; d=alepacheco.dev; mf=PGIxYXVqNWtm
	ZTZlNGd4b2lkdTczY2o2am1tcGtobG1tbHhzNmd2YTViZGthMmc0dXV3NnFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:d9uND97aSJC++K0xEfSOW6QJ6hRbofcegDAQFn2sW+02qT94zcc/
	EoHXZDVhW3xAzUs0W8exg1koFpp35zCI3p6jpW++dIqhCgewpSBL2Og3+EhO7iKOeSUv/+ub
	6ZaLYe0IvEmzC7/40fG4RT4yPtP/tY85yBM1Issysqv1OmYCWoRS9FyW4S8XKBmFztt4su5l
	BHDbthUfmQ3ABnxA6ym14h7vVAsGmmBlmFvAyD6oujpJrCUM9iyR4vr4YpQq98AhF0rq9QsN
	nchFlyjGdUvcknQZE7rrxAo616EZxIUiAbIaaMsHovd02oXiz/lJBTBHNniwzdS3VYGjiQ12
	9w==;
Message-Instance: m=1; h=sha256:f6ysnfFXe/LhXoZ51kJrYIkZYlZsRJKgV5LzROT+
	KoI=:R19EWOBYZ407tdwhpHgrn+kVI5c8bpVR9z3NL3a9M5I=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898462; x=1797503262; bh=
	R19EWOBYZ407tdwhpHgrn+kVI5c8bpVR9z3NL3a9M5I=; b=M93jaMDoD/FGlqFGIEv/uRtF9CP
	n3J08S5qOrKfWGCQO/fNk9UU4st2sNvtYCYYrEcBEorc5DCY2lIMaIg8nBDd5dYupjyfOMKUE9y
	Nad1MA5d8YxyiexguRWBIXsmy4fu1uT/iBFZySlEosvjWtwunflO1OGAKeUkHeiaVbWWRX0tGXp
	G9CMIgL2gq+7XdhfQxlhgMFt9CwPqVptgUtlqJnG9yL5HUPWJ1zxhBjPnyjtSdBY5kDJ2f68KYR
	UGFdQz3faqIDalArN2JLc0CqI4fN5vKjjiL+gjoSgALH+r8bNb/jOQR6NfbJZB+29BqNTBOI2oJ
	vkeOywonHdylTLQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898462; x=1797503262; bh=
	R19EWOBYZ407tdwhpHgrn+kVI5c8bpVR9z3NL3a9M5I=; b=ICR+8RK1qnmyTUX1XtBm+SN09/d
	OFkNaIahi8VFQORMQAo0vXO+4YGzOUsCHNYAAjOOcIQH1WkrSwD27f51d2autSvEzkn9xxA/fz5
	N7FCpHxx9Jj2JFmg7y2Mr46sndqeoWIe/LzKCI2kbzvNAne/Nv21HBDtsb1W4ARzitqgEk7vnMv
	nOUBR3XELwKQL8aFGUjn/WRbA06O066hszEGUcdvNdmo6284QIbsmtZXu3yBbnF42p6ejdEBewd
	vxKeRZTHkB4vcGq2GV0dNIYVi1iLJf5wmH73RL7E+j6bXt4S7Oj17w5TddzFje0aspUz4HN+XDA
	U89cki0mTNKS16A==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <0didopCarAnyH0eQdau9NqAlKAs5hkjXAOIz@alepacheco.dev>
Date: Thu, 10 Dec 2026 10:27:38 +0000
Subject: Re: [PATCH v3 0/2] libceph: validate CRUSH tree buckets and renew
 rejected initial OSDMap
To: "Alex Markuze" <amarkuze@redhat.com>, "Ilya Dryomov" <idryomov@gmail.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
 <20261210100955.3007264-1-amarkuze@redhat.com>
In-Reply-To: <20261210100955.3007264-1-amarkuze@redhat.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Alex,

Thanks for the review and for catching that -ENOMEM case.

I've sent v4 based on ceph-client testing (27102e1331bc):
https://lore.kernel.org/ceph-devel/83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@ale=
pacheco.dev/

Patch 1/2 now leaves the initial OSDMap subscription at epoch 0 on
-ENOMEM without an immediate retry from the error handler, so a monitor
reconnect retries the same full map once memory pressure clears.
Non--ENOMEM decode errors still subscribe one-shot to epoch + 1 and
renew epoch 0 when an incremental update for a newer epoch arrives.

Patch 2/2 is unchanged from v2/v3.

Thanks,
Alejandro

