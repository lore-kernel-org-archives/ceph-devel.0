Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797123593;
	b=xNqj5pyRNGT0qmI6pEd6v8AglaEb/RHdIkyV/l3HezGkt+lFjukJzkzIYjCKAmQ6gu6H
	 p2RhWGIyHG0r+NSb+7ch7BOxiUjSH07GHTutzHtKSviyc+L2EEzfwguwRv4tKsiuc+5V/
	 q8DB1ZVfC0HHkN0hhej0tDva/Xpcj5SZwkTsdwxItZhiJkdTYSVWCDybbT8OiuWE1kePs
	 tgvNkDKYFFRf/oBj9zuRjYvUeWOSNsRRZTERKajgdlmivplHDRx7szm4ZmXvBjFdv6cYE
	 0DPl9BF2kieW+TLWgrO/fXATKiwKSncJgPo3spVeMNdbHIeVZL8n55gt/Ot5vpbeXYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
	b=d6vlV2l1t05Fhwrd0BpuBoHG3MmuvPU4GQ8QHBlxR/z5FPd9dm+ohh4ZncEQdvaJ38Un
	 jXLPPrsdFGA/mApMEz5iRxfUN5BDY4TuSkcoiC/iA20IpJcWuVEDNOJ/j68C9QxxoAod9
	 /+Wymz/iEoQrzZXWYqzNgmfRsnDq/zp0Y8sPXFlTKvPWDWQGhk+azH0I//Q68dQA1bLo6
	 L94pFihUxU+VbBDRc5h1tHsOLipggScy6vepO2hp/NxXv0O6PH3zz+myvONi4fYiLF163
	 2Hhw2+yX6Oc0FEwk5eZDiK4iNnLTSzmAWE8ABhUF4iPisNrE90LeVo1DVh8prbdZFlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=krCJUNgc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DE3606A31D
	for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 00:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=krCJUNgc
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso206638566b.0
        for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 16:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797123586; cv=none;
        d=google.com; s=arc-20260327;
        b=PjfNtbJykfk9FiUpd28KO3gj2vTj9h099a/K5p+aDOaBvd08VulXYNH7EE31qAtTTV
         f6kc9qzcGP/8lWuAJS9oqfQ6eEhl03BvIGH2AA+vWF2yEWcatZ3SnmuXJrBRjg/t6891
         KTo/TTtrPbwCPVeRCJX+e0mxrt8BOeI8lPqxj/Vd4+rPsyQTESOWAD+7AitJihL1bwq5
         +AOobLcjBwZTC9E1MHXuFSIkK8mSP+ZLOKgJQ7/5AoTtWYllEtBw2xPszNqYEXb0v78T
         0XJDMJBGH16xAkX8qs7FsRR8Lb9MY9HjcQBshzYzxtmuHyer5f4PSnC0iD+ZI6ZiXddG
         DLyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        fh=6wmjTPAsRIlOv+LFr7QfAUvKR8QfHaYadGY5bbroquc=;
        b=B3Hs2AXkEGP+BvjzAFAL0HJMkyRfY4w1QJogNcMj4/u0Zjyh9H+7ljoxRLF+dfJcIq
         VuIe4Rh4LkE2/56QTxKu3BWLzq9ygisTb4W3ikDiK6qr7yhYr8dgcPH7dZ/sauXBKOJw
         Veaj/Wm4U4PyCF7j6A675p3rfprfwAKG7JrpVqF2VZnBNalKv3ks4mW8PiE1Wx8ARqnt
         6C9DzatZBWVyEFavXm9hem2y7baf0BUkOqnDIkAhLFpJL1esBvPobHOklcpdCML8NF7o
         0eW43P6VwRvf5YBeEfeDi7bmJOzTeTVml5DFKx1vvBsrLJ2bUugUTazPjiwPT80eI221
         8/cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zx2c4.com; s=20261015.g; t=1797123586; x=1797728386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        b=krCJUNgcPVXnB+4ZHfAODdUBkqNbz+8nTKdAUsULS37TATt8JyPoOHUtcxPDcKSnIt
         n/zE3w+ZE9BX4/o4AD3oxfCu277+Tds4PnmlvdvrnQnomXzy/892mln8H+8bsvKzqnfN
         RWvGzER7NrnMC2Jv51eg8EXZA1lXNRn0mALsGvScucrBUe39U1QVmYbqi5sCaPyEfe1C
         kerHz1EZD6nZ52DS/zV/7qUhw2Ym0bvhAX/UlwDLj+M7opMhkbbFmlVXS54og/cwvIB7
         UEkmjgUNjrPBs+m/9MblMeJfKsI9XnF2m/EuSq5rS+PlwEIpUeMxJ0ju82DBYIXxDGOB
         YgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123586; x=1797728386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        b=SxS8HmIqW9HVSGaZVKX1PyiiOD84fuEg1Z+udADxrdR6v7sRM52oadJo9s52dkOtgT
         bWGzy5b0fX+c6tAP3SUXL4T2xPCd4WisLtyIsGo6MOT6icxW03mi9+yqYPHrAW6H1v4Z
         AnJTGgq+tDjoda1MeDR8nLl97DVvLSOnrXDLLk2ZNNAW+u6mSPHUy5RUxAcWZLoxoOsD
         dG7h0ek0/Ps21ipm7eme1KWgiGiBupQmzhEM5mV/jQnvgy7PxxfEK5/xIDGImF0GYzMM
         Y8m7BI71GHAlc9nnFGq1Mimwb9+yLR1l3CjbDrb/H8R53xg5J7sDjyGzRobEgCxhXqIm
         bueA==
X-Forwarded-Encrypted: i=1; AL+hErE5Qh09QU7kdC6f3AHutXfr8wR5EhQkR8vQCZDQUDiX7+mZFKgqTx9Ue2zYCV1ONSd0MbgQJVybDPPp@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sw2WMmg+u8xFujh+3a9lWu/odOvkT2Rwbf4DKwm9FV8SH57+P
	eez3AFIJ5imFLDxkvUOgIiStrNmXfkBvfu/0zCsmiUvm87+6cDD0/762J4W0xW6sgJbq8QWI/Uk
	khlP4N/hG7AGGLexl650s9G5C+4k48weP1P2+/2LbfPI=
X-Gm-Gg: AZFdTZd29Iu23zKlckn/djtO195rk8qJQTloY01aWC11WDBckUjwqgmpTihfjKB7W0J
	T9vEWKM6DoALyph6E2WLi6xFVEF1jU3nNgA4RclZa85vn50LKevFgutLNSmQqMrPcuEDtyDLuxL
	mGM2qD7GVCIu//dF8Z2Cp0kslCVOGiz+39g77X/VpFKcl5BmkljldU+uZk5+bm/r0p7dgzDIbW1
	yj1iyw/iUCZ1+FTyERt0ABVgqE11fJ3IWVXGU8Nc+D3TJuLlatJKs5HGmswTrlnnxzToQKEe5Hq
	uOTn6+XoSL58ykeG+fakjfiEeUoo3aThCJ6GsMLxnLRdeH2cNriLSyaNjiLQWWVJkf5VWlyR/HP
	C9iitnVRKKdWwjDjfknRLGbOzdLqXBb2gZuT2BfwD5in+n9lVArkzVbNVcV7f3/jdX3OwIuEHsr
	NePRHLKp9loamopwzQz1FTKKuoXfLowmqNrrXba/J7aNjB+KSwNA==
X-Received: by 2002:a17:907:d310:b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55edd72146mr143838066b.26.1797123585941; Sat, 12 Dec 2026
 16:59:45 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
In-Reply-To: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
From: "Jason A. Donenfeld" <jason@zx2c4.com>
Date: Sun, 13 Dec 2026 01:59:34 +0100
X-Gm-Features: Aa3M54qQ2tUURPSRVK59Go89YpNuPlZKQ5Ne4kwfpblXbtYuvEFr_kSJcjKh6fA
Message-ID: <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: Xiubo Li <xiubli@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ceph-devel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 12:54=E2=80=AFAM Xiubo Li <xiubli@kernel.org> wrote=
:
> - Groups: X25519, X-Wing

Based on the recent rumors, it seems like X25519 might not be the most
appealing thing to use in new designs.
