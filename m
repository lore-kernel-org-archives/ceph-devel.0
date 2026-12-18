Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608155;
	b=rpPJQ0lNSC7KnMmOdggKvi8sdcKFltF9YDWBhMMMSYqNtYabmO7t4f55seFJStOPblB2
	 vqhtI6j40liFfkSpX78iT8SpMA1LRAY1qV3wLWZ891CSBy2Wpb5liae/JdqydXTmL/oc2
	 vsEVrXkvGLJDQg4joKv7TMLcXmfnEcEH5NIzw+RzIkEmiq9kBSGBDzzylHiZ8tgZJ1B9x
	 RYWHN9meBFW3jb2OWrDCoau4DrmzAMeMiAsdEVGBvA9tCGuaYTtMNhKhVpDcGEBcWGJC5
	 qNJEsgbmAo0QMV9fLZoD72WFQ7zIlAGoPA+5ouT0+AKxcFaUqbBBLIkXsNJsjdj76ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
	b=0LSIdxihZCr7KOTwz2hfgn7d5EAqwR71tbF1lNqLdayTwHyShvvcV7R2myfw7Ig81U6d
	 pjPVoGDNIIBI20SZuxgNhfODTNfDDh8p2BRN3QVbKOdSs8lt5qEcYkLDyyz8n8f1nj8Bb
	 Msxw8kSUxw5/LWtfeX55Xk54zvwOkHINu8JM0YUdpCQLqE8er3BFFGW8AIrfrr3rDgCBM
	 qqZO3XKiVF3DX4c8S0BVngFtftYdFJDCrFMSIiRw2qmjLAP+LZQJ/BSyAcPSrrNazeh/H
	 FmdvOYhwYOajpTEx6N6pui6mcZqHUclw+BluofrmAk28tN1UbhdG++NboNQGx1p+YEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5yAHhlT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1150C606A334
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1150C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5yAHhlT
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so2529875a12.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797608153; cv=none;
        d=google.com; s=arc-20260327;
        b=Z7J5AWuFeVc8mLyMiDM9RgZ1iwwfu5Kfb8pxjIpdzbhukB0yh9tTlQXsCCPphCCsj/
         HzucmgTcFZRdxUxrj7GvhYhP0DrTIZXRoSYgouDyFLUYd/4t4PzG+bAPDwXVry+PdZjq
         BNV7vPQDNoT3URYOT+0rUYMyf8WUuF/IyG9GYDLAPaEKziMDsJM77j4bomigkM1kFLtS
         3xNvvNPmVAVvRMRgmS67qUWVoqnLYtllI4jenOkU3KqkrStA3b2BUiwtDMBB0vZpIgy6
         vlihbWczaczihuOAcRMK0oI/IRLS0TpJWmp1Uf0xJaAxwFTXpLmucOHPyKnxEWuHiDAb
         eFug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        fh=SpuVmILEfIc1WHRmUYK/JPVn0rfJbCXoVjcSL6Juh/c=;
        b=gKFv+JppI0XBWygMJG72+xNcjyvFkBwWhjk8DhTVwFwvYmayFKpBL0Ic3VBYkxNR4Y
         4zK0Y1/ifbSVdphUr2x7dRbhc5SVvR97NmYmVAxj2Q21lNb1qzjFkLEsJVoq6zzuwbx2
         rReTlg05BXgJe+/y5YxpG61LrATiPcrNOQ3jnO7DGCnjsAfG+Vo5NoIhoQ+vVnNUVzpj
         qrR3LdnJWW0Y2B6ymkZNJ+9ENc/Og7Di8pIrFONWqdwD8iICDhvOK3+UG1It6fTtAMsa
         3L3dL6lpJJAIVABz2J2LI1coit262I6/wWPAJQQfkFJ6/XLzdDdoMxg+fjBJoMTmEEfm
         4H1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797608153; x=1798212953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=R5yAHhlTjyVr2087Thm8L910vYupfxQGO9ZskNH6TT7HCWl7iDu341O2Tc0BcJzWWx
         8v6PEFKtjSZ/AmIy5wi3doJuZZSyVpVwzkGC/GYeUkNASphrU5yZvENjl8RetPnTJZ1e
         13UX22X8t0GBVzWEnCfZnffk1rRGSa+xMVLeesfEKNGo0+hQ35NjUN4K20brYJ2vpatH
         YlKPp9yn3vvw4DhjR8sgZqKUBCKGiijYUzFmGgmSVn14I0W917n7gQ7eu9vWm6v4UmI3
         fWEgOrIKr+RQoNjjTHZEHLgNYHMUrD6pDYGEz1OSvvYadTLKFc90XgqAIuDNEyHvO0Vf
         wmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608153; x=1798212953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=073HWBZCF3bU/YZitNcbq6npM7igc2e/nSh2FvZAKloy+giGHAc4mM8go87hHzhK7f
         YS8L3OGx43rR7AkKH1ockN18XtUKSej3yBh8wefOfhvqGKBjuJwaaEhWt1Y9NCqRamRI
         9FwXCjJhI8cxRPYpNd2GH2aY1qYEh4SnD2aHENnhD+ljnoiKYyoxqQxOWIRU1pi3nUek
         l8k0W5IHIE57lg6xt9DdFFdhxXK9/Yt6tesJSPPeALwdi3HVdB4HqV0TeOe3mCOPBYzq
         bs4MBXQICe7MCFmbSOcd7GKzMmovyo3T9xEYcJY03ONiUBHDEG0Qgw8iX479+wprwxzb
         olRw==
X-Forwarded-Encrypted: i=1; AL+hErESGwDFizqLsyiiPkqcHkA+sF7N1TrAFW80nWziIARy0Hy7sZRQPv/26FLNB16nn0UioYgMrpaaa2Qw@vger.kernel.org
X-Gm-Message-State: AB4q+uFRPpb6XZhH7QnPWTnGeonL93AzQOTb26dFaOedHq2yYFLcz42A
	DfnKD1/wOoBAGsD6r8Og5SeWgXjylNLG2Dk8oh+SS+cgzlRSN3gtL9Ki5XkYfal88Nfggpljd5s
	TTcJSmoTJ8USJt3xeFxcFeWBODEgl4xeyVLIQqkHE5w==
X-Gm-Gg: AZFdTZcqTfTMHDyw9aVulGSbeOoRvS7oYrPEOLPMi6MWCl60tuW7EyTLwGwfDZtxWi/
	ENJzJwLV0/9q7pWfiFdUen/bUlV7jK6J//FFEv/H1MpuILwTpyt6M0HNRPpQjraKQulsirDh5JA
	ak092qonp5aYarf5rc8HbfIG4g85r6N//9krtlCsSF9sNhq+8n1HtyvibJnO8FQaBMXlb2xuwVS
	Ahwv1LQ4bADchAGXIubC/gXfo9gCuZnEirOAzokgWBa6g0b22xiL0aUSYwr6PzRZ5BopIMSuD+i
	gfBFAbjk2c2K1Lmhrqr301O05ZxhapjB/SKx9TFL5Xuf7mXEk1NhmzBgklZRL6fFmvEHHfPdKPX
	hGkrNtAFvg7crbPAyrt9sfgoX30sAhbHv5h+skkkY8uBeJJlT0/GcKN5oO46fwbxAq+RVARF6Zm
	AdN5R7WZG6v0Wi+uZB4QF6ecUp+nWVCRFxp2obrzIDyurbMvYCxmiXhQzSuwCoF+v/n2em
X-Received: by 2002:a05:6402:3991:b0:6bc:919d:107c with SMTP id
 4fb4d7f45d1cf-6cb344dc1c2mr3721239a12.14.1797608153481; Fri, 18 Dec 2026
 07:35:53 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218150519.74965-1-frederic.nass@clyso.com> <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
In-Reply-To: <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:35:25 +0100
X-Gm-Features: Aa3M54oTIBOTyuHvKGWZYXA1RpfhapmFatpBLDr9rBbUeBxP5TwoWIkg0m-vRtQ
Message-ID: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Ming Lei <tom.leiming@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
	Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
> According to Documentation/process/handling-regressions.rst, Closes:
> is preferred over Link: for a regression report that the patch resolves
> completely (though regzbot currently treats both equivalently).

You are right, that one should have been a second Closes:. Thanks for
the review.

Jens, if you take this version, could you change that Link: to Closes:
when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Thanks,
Fr=C3=A9d=C3=A9ric
