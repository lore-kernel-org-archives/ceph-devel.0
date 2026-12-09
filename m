Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776333;
	b=pdBGuMSvLrzv2hJ1Sk0cPuPLfansSmDAZCyfFvf0kHicBu1yPBZMvTfoOVVGfbOJuZbL
	 IhaKjMF48SbSINUBDd6eg1pUlcGawV0sfa8kr1h28LHMVyTNeqGdO6JqmLwe4y9SrXRkb
	 jM3d5hUT18Vt5JoBdqp+gsocBsWQLlS7euUsEX+FC0KNsYmpK+RvF3KrO60ok6mgueAd0
	 /0vyjZLF5/03MjLi81BQwULCWU9bqQ3yH3BQuNipwrukKgq55Pgy/agO9cnBg1y/zkeBl
	 Kvupa/MIzpwYcfIrO422QLhdD7W7wJFGBLg/nxt4yZl5etSFh5kwqlswubCJm1NCCQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
	b=KlNLcsyJZlAf8sCNRrmtI+rquxTJJKw426Dr3kTYYsm4NAS31x1RdLq5S1TjycfHElMV
	 /PmP7xKihQbXlQlS1+1FGbDKqmk6joGUkf4b2nGpAoAuoSrVJ9S7Mh6pG1mCTDHStGBUg
	 vQu+6865l1gDxcshn24CqsaWWVkFNtBZJLz8p47RI/sJj4T8jTN7bLacXF1f4VdKDKqvc
	 Sv9umP9fSpSEmHHje9hg8qIW6JWY+GsyxJOZ5FoqSiXLl/JC/lCaI8B54IUI2LjZNTDfZ
	 wrnGCFxtJTaeeIJguYxw05R35YHTRrD7AHRDFT0LAINBI3p5beN+OtphAzyiRXSbuaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jCCoL0Ey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB92A606A32D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB92A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jCCoL0Ey
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55410acdb0so31978366b.1
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776331; cv=none;
        d=google.com; s=arc-20260327;
        b=QDgeGHlHzcOPn7RAMeC0t3Oq392i7Rh2vKy8lAEHksDOPMiaoJOMg2xfx60BcgYoz/
         t/i4Fwfv6H35AdCvk6uQiurxYcxTMql4ksPpAnhVPzU/h4F1W9zhP5LTfhft19urENNu
         fwn/sICNY/FzNM0ryRtvCszTmdTekrxNudP2xNdWzPgx9axYRaL56uRxY8NrdPhi5hj9
         GSbn987Qft90HrfYPoOWaOS9TATdxE1b9pFAxj6d8t/mA/PxbSSLgE6VNKv5HxHA2plY
         5hij9T6HniwbtoSDFT2jFni6Gin4PsAGY4LBl8/fAMMkSYvKT4zCxt6VBw3IfCJalMbs
         mpsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        fh=MqUtJ6fGn4/YItFBFhVrn0OdZoqV8Y/RYOIVMbfHEd0=;
        b=GhcvGfp/MvHGeSBrWxtk+T+R8jJn+RdKmaUuQD5i8Z3BNYG/HEH2oeE7XAnd56DBsz
         qusJu6FdB/1Vy51juq625t3bg2doDkEpZHZSZoUeskwaeZUCst444HFOHsB0x92A/ejM
         hLn1aRly1h1kUdZ74q69m13N7Lac+Z2Vb64EVUbGRZETFG+i1YvSQDoTrdbxbNZOGrQk
         NhAiPp4vGh/zVWWtP0EXQ/6wOh0JspW9WYmkkzVUwPrBZscWdjcd15VrEw3uENDXhkF3
         +yBYMFHSa5ZhGwCxuZXb0VEq/hJ1edBAqIa/5atehZ6eC6ZGmX/cQTPrjX6XXqD9+5nL
         b+Kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776331; x=1797381131; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        b=jCCoL0EyuFVCJRED2nPAt0/n/kqRj/tK+LHSKsvEeb/06S/m9zfEF5KRllt26JJ+99
         2ndBw2VGnkLz7zyN2UaJ9OiYNCIKubb2yMRwLOZHuTBEnjfqz9vzHGowGlNfu8eXp0bP
         SfI5L16Guvs86uOHT/WZ09YPJBJh1Myb0rYTXEYaMdn4OHO45NyjNqie80OASUIV1Gdy
         9ehE0hZe8Y1K0CoSGabm8lPid9ur9cf6HC3uuPTwPIOBOL3OwgLy9wyA28Wlfi2VLm6a
         OZN0aJK20qzgWXwVyTHhWsIL9p3XZu+xGPkImJM925CwFSvyWLgu4Do9hwkRwHTu+OOq
         lTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776331; x=1797381131;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        b=z0cYAy5ZP6XTFLXGdbnSz4vsrtFBK4eGkixx/rqvHRi34N0v2Lerbi2zHNX8GIqoi5
         FJbCupCtnLzD5A5dwGI1kmaxAKr/3qneQQOp7Ed9u+63lbA7BF3+ljs1vuN+fCWoLzmA
         w6fG6H5UzE49YPz5LkkAEZYJgCo2mhFCm4ZVp3Ps9rkS1eb4eAo5N14p127xV/Y7pdNp
         iBIYVjmPt1oC5SAXXUd9lFbOwNIxCTNPo6SdRH/rmlcT95C12UToRYs+cgdWg2gYB5v4
         PRi1gyNBCaor0Yp49sX0Bype2lGxT5IZ2uPFXS6OQMMpayoG9iRPxHqBuV5veaX+n2ub
         J1jw==
X-Forwarded-Encrypted: i=1; AL+hErH/jEt1qykNBveRfqnV0uu2vvsnLVWDSPshqykvaPVzFWmhRn0eTcVryEMYiHRVvaLFebJ+tYk0gEBZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8yD+jIeNjOQaxdYkSfVGR84SH093+3FJZ9fSiKhTPFKO68KycR
	GRnd/CsTHwXS6wLyWQF10fEq0z9E7NrF6mxStrL9FPMzsKQZeDa/kKHDcnCfJ9j+jMiAc/qsaTd
	PRtkpGBGVPRvm181mYPUgHOhdGrEeCkZzaJoREvfSyA==
X-Gm-Gg: AZFdTZcQ1YTDmgm4izidErf4x6FqVLUOzS5xwV2EXgZQH8Zwf7PHEUuH7URsSg2jO5c
	a5nBDH0923uBQSSv/4mNIsQiCamOrpZydoGy7Mu9L0Y0uAkJ2SZ0chSLRG4BEp7Wff56iap7GDT
	vgakA7izjOMvo+QgtS2mZfvqIAjlVgYV12TkVwZT41nkx8C7El8adWKQUK/zMYDyxd5pnbTPfkp
	RbrtUJOFocLhgYElOUljfiigDQjwVM6+R93lNiVZnZVApSZ+CTBbtbr/SF2zaF0rGOgrHlQ+Q0M
	JDYzUypuMpFGfMmjB8ntbfBEqCgOefZPgS79HV68I1iRZH/Oa9xmpeDFqCoElQmYiq60UjOsvlh
	4hxEP7mHHbEqQWxK2qHWg048KLyj9oZur9WlJQUETzTMW+SKXp2Cl7FUJj4xTZNEp2XAckAIkzM
	MQ9QGJCP2If6785SMm1tKOuqbo4G8=
X-Received: by 2002:a17:907:3f0e:b0:c55:9a54:403e with SMTP id
 a640c23a62f3a-c559a544275mr28463366b.15.1796776331232; Tue, 08 Dec 2026
 16:32:11 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:31:58 +0100
X-Gm-Features: Aa3M54rcLk7755Pk2cgqTUjAUcP0IFF1CrC1xPBIhMY3m0GHPCD5i7TmkEh1aYE
Message-ID: <CAOJNxR+p1t5eVKLtM_dCrh6-DGjFmvJnNq5918soMLgkQ0UDAw@mail.gmail.com>
Subject: Re: [PATCH 6/8] libceph: reset the sparse read state when a reply starts
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> It is reset from finish_request(), for whichever request finished on that OSD
> and from whatever context: a request that is cancelled, aborted or
> completed from the osdmap or timeout work while the worker is in the
> middle of another request's reply has kfree(sr_extent) run under the
> extent array being read into it, or has the state zeroed so that the
> other request completes with an empty extent map or with its data in
> the wrong place.

Reproduced.  Kill trigger, plain 4 MiB files, sparseread: the base
returned 40 of 599 (crc) and 944 of 14604 (legacy) reads as 4 MiB of
zeros with no error.  With secure, with slow replies and with
512-extent files it hit KASAN in osd_sparse_read(),
prep_next_sparse_read(), ceph_msg_data_next() and
ceph_direct_read_write(), and a double free in
ceph_osdc_release_request(), then wedged.

With the series: no wrong data in 16067 (crc) and 16041 (legacy) reads,
nor in 26018 reads of the 512-extent files, and no KASAN.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
