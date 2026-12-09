Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822896;
	b=bU9blAIgEFzLImqdcWBbOcHSeVlTkXau3YvQ67qAYlkYHK7Fbty7b61Rm/e/iZJzRRxn
	 K/NmFxHGywk4/YhLLbQUup5f80yYQ6NTuWEh/NdeaydPl/+nEDmCKcOV3io7UssQDUeN6
	 f5M+AjhYc7hhCngSNJ5GJyfAQrKoErlxPrwMoqHIVjcSAhQH3GHvVbmeNEWpAGLtYsMv8
	 0DgxHnP999itG1H8B6EN0+WIZzvuveR0oWMAU6AMGGInPNQIVKijoC1ypcoOwzSYtydKF
	 HNsmr6T7gLHP/JBiVAh5tHMDFBV6LZsSLhvIwcE9uJFEHUgZjFU3R8J0AJBxOKIMMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822896;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/hoX40oMowfmd5NQCUWxU2NSiMP6jQs/fB18mPKWl80=;
	b=ND5Il4E3EegAuV5eRKYyvuUio01zrabRL2VjsL05Lhr57u8UQ1R6Yq9o58mvmgDxIGyJ
	 8gz9Lme+qbr1aYzB78KbiGLI/y4lLXYhs8PpJVc7A9aainaHKRCi5vlTd0HhWwLLr+2WJ
	 jsi2DRNQ9xK/jQq8gl1EP4laPd7R0Xf+5QEB1DsmB3TMkoRbY8/GWyCY305xi683Q/cin
	 8JYCvoVaXibb77DrRuW6eLBFlEJxalsHPGwe98TGTP7EZRf9c8XO0B3TGPXeUXPcJMji+
	 YE5jIfbFLZQNBybvBU1FJg/V1WFj1cvAu38G0vdErVt294pA2PgiKZIn2Jsio0sim/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=VfFS9ier;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KXVR0fcI;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A22F606A336
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 13:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A22F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=VfFS9ier;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KXVR0fcI
DKIM2-Signature: i=1; m=1; t=1796822895; d=alepacheco.dev; mf=PGIxYXVqNGts
	bHB3c216aXBrYnRya3Vsc21wd3c2bW40dnB5ZTczd251dmhneno1bXZ6cnFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Qfbih68QRuk1mvD7Fb3YpNRxa5XUPB4neysRjTmSV+BCqXf7Ch+Y
	Jrlj1lkQhgpa+Hh6QRO+AVo3unaZL1buKg/MbA7h97CpbzHH+eDtHL2Ge4OO36RRJYpSEVUN
	+Hfi3JVs4IweWb9d78dG4YujZHB7ZHSyavPSLoiwqRC1DC+8dnG+WNysO7A705VAqKen/nEV
	O4hpuqKSBH4tHpmWpWQ9PAWfmoTXp1KHgsmBIyGWSdGJ6XK13ehRkVSwwAZ3fdpACVWbLHjc
	YOiKJ6QxTh8zJGgNGjuw1j4+i6m78dZ1RctSQKubhss7hH2H49M6FQhVYqEiPvmYEUHAmTdY
	ww==;
Message-Instance: m=1; h=sha256:WnZ9BJyyI64iUZnLl2KJLB75ySu2V1ygsLxagx+2
	n/8=:mMUEBuxaOHHOpiM4ubURwifAH6J9ncTLTL11ltSpxys=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822895; x=1797427695; bh=
	/hoX40oMowfmd5NQCUWxU2NSiMP6jQs/fB18mPKWl80=; b=VfFS9ierDqMzvwzNig4r3ai3HNl
	3PiiwRNkuy7crf5oKowvfgiICsD0fw8kcaTi7Ho5I7gVp3dWuii35QnBXs5DVtZ4/KCp7g1PUex
	1/CpkBUb/XeBYX4h8o6aAQzzLBwRGmD/0+AutoFG901g+HwWlpXEwNbP1PMft89LKINOVlDpOvG
	A/UIeTrTVyjzj3qgS/wXhMhk1gkSzKMl1Ruu1mSAVdFjyVXdDVURfhG17+t6qGfM1n3lGnMSkvT
	ELPzCxC2PyCXE9zC+bqLADx/kbEE2RgW3b055QJU7Lg6IGJnOjeajAeMKOpkb3iXk11PXI9q2lN
	Hq310thPA6OT2QQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822895; x=1797427695; bh=
	/hoX40oMowfmd5NQCUWxU2NSiMP6jQs/fB18mPKWl80=; b=KXVR0fcITy710cRTphgLeXr6v8s
	wNKzMVNGsqc+hYXYWhQktUYfae1i9mBlz+2eFrugPumDFxsIch7kLRqrzfstwPqok5BIe8YHJr5
	fRCE45xLS2Hu2pKDj61gp7fYZ4Dfum3ygGHUmBHfRlsV9tyX/Y+l1s89vo/Kb0zm6xkENALQYEl
	0ZiYftRlSIlGwn2Csf0auei8DtBhRfYki+O8tUzleZwG8OvKy7jAo/1zkGq9o8yJ4P3xSy6uBfq
	MmBgWRaHKRFuVf+Pa+ZuhdfSKcLlWVjCo3JZGN0ZHEqDGYvZcJT8otp45bP+JBsHUxW+dRanAE4
	v2UQBJh+DmGSF9Q==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <WYovAKpOYfuNNhnle1ccYKAa78nap7dOKAau@alepacheco.dev>
Date: Wed, 09 Dec 2026 13:28:13 +0000
Subject: Re: [PATCH v2] libceph: validate CRUSH tree bucket node counts
To: "Alex Markuze" <amarkuze@redhat.com>, "Ilya Dryomov" <idryomov@gmail.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <HOS7shEqZmYFywmmpraekk264lIViqxNtVRZ@alepacheco.dev>
 <20261209093607.2583044-1-amarkuze@redhat.com>
In-Reply-To: <20261209093607.2583044-1-amarkuze@redhat.com>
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

Thanks for the review and for catching that stranded first-mount case.

I've sent v3 as a 2-patch series based on ceph-client testing:
https://lore.kernel.org/ceph-devel/aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@ale=
pacheco.dev/

Patch 1/2 handles the rejected initial full OSDMap in
ceph_osdc_handle_map(): when no OSDMap is installed yet, rejecting a
full map subscribes one-shot to epoch + 1 so the monitor holds the
subscription quietly until a newer epoch is published (avoiding a tight
resend loop of the same bad map).  When the monitor then sends an
incremental map for the newer epoch without a base map installed,
ceph_osdc_handle_map() skips ceph_monc_got_map(..., 0) and
unconditionally renews the full OSDMap subscription (epoch 0, one-shot),
including while the one-shot subscription is still marked wanted, so the
corrected full map is installed on the same connection.

Patch 2/2 is the unchanged CRUSH tree bucket validation from v2.

Thanks,
Alejandro

