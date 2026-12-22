Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971402;
	b=CgAJo7N7t4TGFjS6XluCEH6JVIFJb/D8YfqHGeCBIP4Xb+UJTnSLmXM2hgo/hBpOzGtL
	 IBxpjjtsBNQhUIRwIsJohPUeu94VCYmiWg18HuHumO70nQJElSuDKMBOHVwKudRcFLoUe
	 9fydIBOKLIw5OLwsSrhBo7GtgA5UlxaAnNoO8yki6N4AyQrYqarL8lC/2vyNCTXvWU7MJ
	 T8YhGGvDqW7hgCC1s3kRFIYyvu8AFIA5ZjaToTcQ0zAPophNVR63MTsyZ0tIDsDXGXzB4
	 SrHK4OUwFQRLkVkP1vfWZxnJrUZQqVaebEUFSwchqMQxq7arJldUH/fvMUWfjT96nJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
	b=C1mae+LCUAHkoPf8nx1TSR+NHU1xIuQvOOa42NBMgKQc8XtI8TvAK+6cxhdYXbhP9lRW
	 UIAWJIcgk8pvSI82pI0BYyPcGL8Rs3XI45a0tvHcXZ9T8tKlzuJrOuw/5m9Ivd9pGX2+8
	 tQf7yDD5UT2sN9s1Xl7WPIkjdPNpmsYhLkrUy/x/OQAAgBZI9htuJPGHgCxjQwNGfcIhj
	 mAo35u+4EN2dsJr4YpiThzLDsxXn/iOiUH3tpvgGryjA7v7CulNoZwzWKr0GUk3bUf4na
	 wJjoDsSKkvlfjWwh/9CgvnugTIvE7YRl4CNUb6RaUaEy6TirqtalypRvQ5+1EDM4HgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V5DGDKs3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF39606A336
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF39606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V5DGDKs3
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59a3761303so196078966b.3
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797971400; cv=none;
        d=google.com; s=arc-20260327;
        b=GUQPk4ugdvjEl2airb/HsyA1QHrHJmVmJ729XHp1z7KgeuAU1lSvk/4uYpWIw+y5DJ
         rsYvay6oh6rTu4n06VGlLR3ulzZHjM44a2r0BbBSYN6KElZeuvBcX9qHLmxTG2+pjYPj
         PK9KXTdfDNXq+vPLNgPsiW4nDuTSeFCRDKGL6Agwv7U08fRTzTbxOFKEXKhu4+0EanSK
         nQ6Dmn/TI+y6QJQ407zbwC1LjXnka1g9fQRwoe7gBBVHWO5T4ZBQAhckp6Y70a4Wy+mt
         K2GqbLJdH0FoC9Hetlj/Rz2leIPmqQHYmyYTXmHjvzYb0GjkoexZeO5arQpWUOyNHhgI
         77yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
        fh=W6xAt6pMthG4zdT50D9ynR/264VCmAuknWs7ORKa3uE=;
        b=q49ex7lyJ+ZUdyLuaXfH14YnK71/lKkJglG+SWmqZUwqj7OM1SLO0b3jxnVvzNWVSA
         zw3O7XVwGcK++jzaRgNM17PtKBBERK607xOByGJ2pe6gh54nVsUvZmiu8itTS6c6q9xQ
         bDExZtI0EDVSPheyHNpgHFE4wwhE87IPqav/eGm+y4bZyx4RsLc6GhmmpvCHkeh4gdsi
         zCjpueHsS8ExB2GBiHmacuqENsdx8qhZGKYkc22e+sA5YJHzwo84JEImJwdd5Y4S9yI4
         ro/HlAJZdN/LIBWMZ1KEFqd84UARb54Xc7+YOQ6VameoZxGTAWKZ7JyyFMTHOpNF9dYs
         Rf7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797971400; x=1798576200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
        b=V5DGDKs3DOK/cQEWDZWQai4dhXnFYQueWGRM5upfLpyzhr7S5A2QCyAJF8EKwjaUxs
         rGiLdXP+wE109Yv3KafT1Ht+C/T4TBhs2POhv85TRF0oXIYTZj02eBv5tG3hX2dTRGso
         89IUe8f0uk54H/lMi5GG960zMWDfQsbM9A7I5W3D0kw8dbkuqqQ0Xk6X42CM4RKqyUv/
         ifGxolylDJAhWKWHdJhaQgjy684wXiWHDU3drr8i5Zuxc+0SOv/Hqy2f6lDY4fLVOSBe
         /ukadzZPHeWw03631tPvXByBwxt31r7T5l8pSUvyw6T7OjFUdhQCsNxY132fVOnvSL7j
         D8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971400; x=1798576200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2Ckf2xCJ9ZE8RAT2EVpniQ9VSWDwUTK9zhAbmgrMHI=;
        b=KGE46xHniOeTdEyKGWc85SCP5X8nMcV+BzPz79EKDw58CKsc4K3rYB7Sj8dV5Dnp+i
         jsZqx+VWqEkdw4JsTaWZE0Av/gaJ70kuUH/EuKGG/O3LBHGM5PgXISmwMaim30UVMyc5
         LMY1v1yMdzjewzm/3yosnTx9Wj5HU2ElRlaQJsqz9RPLCPOtJzPjREqsliBsjo8xF1is
         g5nGI/sRZ5+Bl26BE3jdimrjV5FPbEwNrPNNLG9bwhqfg+fxwDUL4Amo9c3d2dMVXWNY
         1lYLIY6AjCofTLhkKoKuYhyE+U9eRIab/3nUzxLiihqe+qe9lrw8T8AxUK9CLyyJVXao
         3ddg==
X-Forwarded-Encrypted: i=1; AL+hErEx0L2Daq9R5CxpRlzHXjsxjp28dRtuVnwVu2xRJMYxbTsYsKAQI6I6qAhkgNy8648yL3nF41ut6gO6@vger.kernel.org
X-Gm-Message-State: AB4q+uEu8jz4AGVvV9pw05FvYBWTkZh+Pl1nrxo4Z6G+P5STWrffveKG
	k6frFw2sC8bgAR+5zdAg9ssu2kpj+/03aX1wuQUygEDISXhQzldH2CJxwUsAcvgGmvzflUqp5rx
	PNuzSVgz7GC/ux0lDG6Pf7+o6WPRFC4AD8AGU8dMnig==
X-Gm-Gg: AZFdTZeIMQ65fdqQZWLz8I8Kik/Tv5Afa28GrBW/WlfIa1X5yDmuT7V81VXpOQzDdYW
	+aJ91tH78qpxRnfMJiwx8xr9grtT6RXRA+8nPC1kXIMUu1vWwaxXD2wA4hJ3znj1YzOgQRuqy3p
	YhvxEhAsms7N1IuuuoTiJSwGlw+WTh/87cStwKKdqC5wvNHG1MNQbkoBZEkGvVvEPNWHVlHffis
	KFLbuiC0uVcTtXhkHzplQLxLCJr8n+UChyhvoa5AVZ++nyQbGwqPLaZ++rZiw+StS9JQB7vx7yJ
	nxykm4kAdoab5N87nNqE8Qi9cuBR3xJ7oZm2umOcHGltzdXBnZ/TP14ea1TY7OhrsdhM14T9MU2
	xj8GDG4vkHHLHQC+DxCnPrwNZ9m8+c/z6MB3dEw1/urUB1kJ7mmYG7Je3BLSlEh8PCX4DK/gK1G
	2fmKl8uncBGEc=
X-Received: by 2002:a17:907:86a1:b0:c51:5589:355f with SMTP id
 a640c23a62f3a-c59ea5e33f7mr243327566b.5.1797971399788; Tue, 22 Dec 2026
 12:29:59 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221134958.810317-1-max.kellermann@ionos.com> <20261222183434.26197968@pumpkin>
In-Reply-To: <20261222183434.26197968@pumpkin>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Tue, 22 Dec 2026 21:29:48 +0100
X-Gm-Features: Aa3M54o-C5kFPvZOo7RcedwBarH_wvU0IXVtoskuE3VsfbVZfSVyidmdxzgi1cY
Message-ID: <CAKPOu+_1YsTfGH+nFFc2bw2oCMjUZ91ZLoAXEWvZD0Gm_cMY8w@mail.gmail.com>
Subject: Re: [PATCH 0/3] ceph: clamp the MDS reply result in the async callbacks
To: David Laight <david.laight.linux@gmail.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:34=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
> If the value is likely to be bogus isn't it also likely to be something
> other than a linux errno value?
> IIRC they aren't even the same across all architectures.

True. The most common errno values are the same on all archs (those in
errno-base.h), but some are different, e.g. ESTALE=3D116 on x86 and ARM,
but is 70 on Sparc/Alpha, 151 on MIPS. Same problem with EDQUOT,
ECANCELED, ENOTEMPTY and ENAMETOOLONG and probably countless others.
If you try to port Ceph to completely different operating systems,
you'll notice that the Ceph protocol embeds the layout of Linux's
sockaddr_storage (which is not supposed to be portable).
At least for errno, the Ceph server has src/common/freebsd_errno.cc
and others, but some of these are incomplete, and of course they
hardcode Linux's x86 errno numbers.

The Ceph protocol is a mess that falls apart when you leave x86 and
ARM. (But that's a general weakness, orthogonal to my patch set.)

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
