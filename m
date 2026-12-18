Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586749;
	b=dd3tz+76dXTWJ3YmIiq2lwHkcCRas/zlTbKwsUPs1P/a5zBQTpULeU5ho9rptuzwbjDz
	 YtP2gLUPDimZ1tTvCYbhgogVKGNxPmPJCijUTScy7McdP+jNgQlVscIaji+OqctpM35ep
	 X7Y+GGK4ecKOu9jV1wh9tL69z/Gnzs4Pzn7cEF9k0Id0aPsaTj5ib50lQ1oU4GWFs7hsY
	 gD46g25Mg2Pm1dpwKDI/rzcDE+2dcOPOxp8i0/FGCm91Q3snkr4Zn30/GYR1R2XCVtIch
	 v02P1s3w7UqGr8jPv40rW8e+wpA50FQBkCj0Jhz6waqWaF5RdKryGkorep8NKptGoow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
	b=aQc8NmHxLGE6xiFFiGPY5NIsRyyjT6OWp8ltohsAsJpr6VLFfkzKJ4jrUUBE7yVtkVAH
	 PrXHk5QcUL+MPrlnMKCnqYzcr86t/ExgtcZmoDP5om5uFuN+sGepAd96Px7qbj/pZd+GO
	 yrT4dJow35yNqedVVU7zK8EkPF7lXNEkIcXrIhr0ONPUKEvgsGMlgC/KglW6VJnovU4We
	 hSYnDNAzQkSWoziHymZUioExrDkGTo3qdtYBcM/uYT0qoVH0wystmTTQRt+CHbazAXfBQ
	 y1rNp/VanLIUwJGlrY5RTe4CjcetlLzrt88eEN2e7I668lUMrcu9phq7az//NzUqEYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aqXuoBXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA5A606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aqXuoBXv
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so271178266b.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 01:39:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586747; cv=none;
        d=google.com; s=arc-20260327;
        b=IkWuezko0MpNM4pd93wu0jrRLNPJ/sxU0IbtUGLs6cQtYIuDXPefmZFYWRHAInEOkg
         4B9VSDTbg6kq8e8NxwlSIguJmpy7kPB4uSJisVufOHDr/16k9yTnBzK6sDkw9Wc7tBl9
         YGBp44igPIh0M6MK9KQkBiOfeyB9iKGT3C3UJQTiuYmc/JaNIj6ayAOGdbM2PKipNHb+
         BN53V0au2oxd70nQxQLvbCf578l3jV+AM9cnpnyc0+pdK0Ad83YXkGwWMceh4wZN77eo
         JkISLNa+GBIG2W3ttJCXxz10x+KqeUDTicjlTA9Pg5E6xDuIkYsxrNUdnWEzcqgj0Sn0
         HFAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
        fh=UICyohqD2FJ02jviGpHgtSIn2w5ZqgfeWjFZyjjxzj0=;
        b=LKGVOlc7+dLzzLPkopre6Cu0uMYW1KIZ6E1XplEljBMzVZllf+4LwilYciFFg7PU1A
         sxj/pU2s2CQN0SgQ0wiRS3ipi/3cqyqrYVyW0YsUAQm8d02dfhPjs5PC3rFYhm//Oaji
         EoZp18tz0NWJJi2D9oSD0IIPJTAfO3+OtgqMZqhoEvNcsFg5rxvaUqPFZ0cowJbdTSNY
         nvg2qka+L4D4oKhXnFIOa2z3ZUEoPDEecN6ty6iO6KDG+0SXY6aAyCybmN7IihiQSRCY
         dp8roxJaSdrzXfHJZ0iuzMqVGDLELNTAqfUtd9IGOJtSDH5owJ/Jr1e7x+MnEbhn4HyA
         rhIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797586747; x=1798191547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
        b=aqXuoBXvBlDXfyQn7XD/mdALM/9BG4ZV57ALbY+b3FNK57pCtfmVYxCu66Oh30ELkm
         g8FM31BZMzen3I2JRLkf8hSoXp/bjT20okgX0yIxqGS7j/u7r5gInj3Ak2rdn7Vlp5S9
         GxEGplfEsfcHhsEVtrhLgNvJNdfISh4Zhwh5XEs1Ik1JzNQF3Z2sxeFRfF3bbkZz3QPD
         p7B72r7o7brX2Cr491C+gdUOAWxZyKmx3ir+ksWTO+oQ4UFFtSOGI85trDt/fzBZfzP9
         EP3FcrpxB/c7In1KBfzExiranVQuSh66uaFspCUb8K41qUmg9XLrS9TRgsAmuVjiTNwp
         69vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586747; x=1798191547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
        b=TlZ8wn8CmB0fojkoyLhejqVsOGrhXJF4dNc1SxU30/yZbvjhd85S0gcm+HPcDMXZLD
         1yrdjx92dt9K1SbIM+2DBtlhFavx6qLn7dg5a/02yBBJ3uNPfVthuPR3W26kmbYRSHaI
         Rnq+SkqCy22UwQuQnrIJe8E6yJZOCHQteUmDZ94bG2jbk2cgjucDkHHpdtTDpFGB8USj
         iHOgD3ev3TSKEJrwJAMnQTkXqIydExo/i1pXK0ZEpZReAITYd6dQN4kF3KUCQY/t6Maw
         +V+s067pOb/ABxXjRE3fDwbGNkUimf9i+xR35Zp80inyDwTV2VCdOUb+aYv2tcHnzKFM
         38Mg==
X-Forwarded-Encrypted: i=1; AL+hErFCC9GzsVV/qjni3e3U0vaEKTUhx0Iof6VgWRbbZAsmft8+nnrGzJv9u7rwFenWHdHAA/SDOIA9SBU0@vger.kernel.org
X-Gm-Message-State: AB4q+uEaZgRIRSlr+SJX8kQ84sJ8WbNefdGtoLDoBoycwPu7PjBr/NR4
	R9T+C0e984l/dx4h0XKzmVI3aMfjulLMhjIcZH8IQRjN9rN2HehA5t5560JpL+YiaSRFAk7hS/B
	IzqASEkX0KWnjRBaQ/ZDEK+f7wQUvllKHOOLYDrU3qw==
X-Gm-Gg: AZFdTZfTbVk2RB5p8Dhu7IzYns5ldj9aUDku+uKXSo3JRnd4Wlibhs2+m6xAa/O8y23
	G7/fGWByhu5kSFPtQ1Sdww67rvriIxCxzFcXL3nBoYzVkfahoaFc5iSYhLkN89F2Abc34rc668x
	AJA5VzgA1rnMo515btByyYDOJv9AQU8q8bvJ/rjcasA+Er0DmWoFpd2uB4swRWwlKVkyok/Ue6+
	dlgSWZLKpSsIZbjsosPM3baQruC8oCptZm+qxZJFGvAfShru/bsGbUn6EeOYjUvrte0zmHqtXbT
	RYnhLa+BnZAFBPk0+mlwM/A+YobLAMmPbW0Mw2PWM+ebSETDfzZElDQbJ82l6GA1CKLenvct0uK
	BnxxJXpDwL/y9Aro3EM8GMOzoEiZb0XflQHmAHiE1/cnVO7HORtBvCCuGGnq4vjwrYexD27EbvN
	WRbZjilZyTAoA=
X-Received: by 2002:a17:907:96aa:b0:c50:f1c5:f815 with SMTP id
 a640c23a62f3a-c56a35c82c2mr309090666b.31.1797586746975; Fri, 18 Dec 2026
 01:39:06 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217165956.2732454-1-max.kellermann@ionos.com> <aeda22c6-94f6-4cfe-b544-c0c60b43711a@clyso.com>
In-Reply-To: <aeda22c6-94f6-4cfe-b544-c0c60b43711a@clyso.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Fri, 18 Dec 2026 10:38:56 +0100
X-Gm-Features: Aa3M54rn1P6w34x6ETEfliL3nJ4S2aCtBQWo4hl9RXeHx3IF9AO9fzjYOGGW-0s
Message-ID: <CAKPOu+_Atc25OkOrE8qQFrxgezDGybPobp-+xkX8X+e1Dmhn4g@mail.gmail.com>
Subject: Re: [PATCH v4 00/43] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Xiubo Li <xiubo.li@clyso.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Xiubo - meanwhile I have found that a few of the patches are
incomplete, and I will post v5 later today.

On Fri, Dec 18, 2026 at 5:44=E2=80=AFAM Xiubo Li <xiubo.li@clyso.com> wrote=
:
>
> Hi Max,
>
> Thanks for the series.
>
> On Thu, Dec 17, 2026 at 05:59:12PM +0100, Max Kellermann wrote:
>  > Every patch builds with W=3D1 and lockdep, but the races have not been
>  > exercised at runtime.
>
> I ran the series on ceph-client testing 52117d176e39 with KASAN and
> lockdep, against a vstart cluster with 3 active MDS ranks and 2
> standbys, injecting delays, corrupt snap messages and failures with
> test-only hooks.  It applies cleanly and builds with W=3D1 without
> warnings.
>
> All the v3 tests pass on v4 unchanged: regular snapshots, the SPLIT vs
> I_NEW deadlock and its retry paths, late replies, and every corrupt snap
> message case.  The new parts work as well: a cap IMPORT that arrives
> after the teardown is now dropped (the KASAN use-after-free I hit on v3
> is gone); an async create whose session is torn down fails with EIO and
> adds no cap, where the base adds the cap to the dead session;
> recover_session=3Dclean and an MDS failover still work, and lockdep
> reports nothing.
>
> No problems found.
>
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
>
> Thanks
> Xiubo



--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
