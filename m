Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080350;
	b=cDM9fZmDgf7eueKlsn3aCEfooT/Euhl/5EDkfhvUbXYDeYyhOESo7xnxyY2E7c9MRGph
	 9ST4H5bacwvlEGgpoaXFcI67/Yx5BpcJb51qPauYXmcC1BKgwDfRMPXtrirx1nKRbrMJJ
	 cuBGLgmozbNvcVHJq+UTpLXcLATPVKoPZ3ua/r74CAjoxTOoAz+SpAYGHrRoNMnPHB3MO
	 DwrvJ1hkse6TVMFyVoxIx7fNy1YHAbLA8wv10ULDgdXloa6je08Fyse0OO4YEUdUIH7sp
	 r6/nlxTtnI0Ac9zUBe8u9BueBI0CLZC6CsQmUiskY975wVrxHsFMdIjdivzHdzXj1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YCvkp9Dng/4OxMNemjhuUPJaG5YBYnH0aBLGaWfv1HY=;
	b=i2uV2Zg7UIyMeryOECMhZL0TZ4pXmrdfjY4J9WxDl13H7UZVKdqDJl+INpEugWKqzsm/
	 Z2sTnWAPnp76wj4ZcdCWSESU7BA3MiBZ5QDNZZeJ+h0sqLYk3ZkY8hyeSQpXQr6E+neGf
	 /tNYd9Oa451aIA9/89n0P7qGNc97zl+TbcNWMeocKWB5zZdR4BsaONvhdp0Yzp9gGyHfK
	 oDWu2kSEGOjfG7B1C8g3eZwjII7YnK6wp81k3WfwWFQwb0EDRx/vEzZzVKkz8U0cmIQnA
	 jSJyAq+lMdcHKyuxmEmHh3MqKj1g4aVrLYFtjmebUY2/VYHWV4iBIoKDLQ2347Jvn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H2UZMGCb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A2D606A334
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 02:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H2UZMGCb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so19425975e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 18:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798080347; x=1798685147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCvkp9Dng/4OxMNemjhuUPJaG5YBYnH0aBLGaWfv1HY=;
        b=H2UZMGCb8+G5opdhvge2ycAZooHaH0ejdMhISU8Y7EhddJT0aLCaGIhOu4zpzUB26q
         1JTFy44SMAbgWdMVajgSAowjPi1M3DUw/jHy21ldBpL6L7EwF4T+nJ1+z36dROEvAInP
         34w2L9/RS+fVPW0rv2pwkVyVR/znGGocruIEXFD4IdwC1UuaJeGwHE8MH+nGjByu4+If
         X30EXK6iu5SR8JGeGtbm6Wg4FRohHT1AiGg0T73gJCdGGHst5LYd/IxUrlgZY4xqTIjx
         qCHlpmYNaH4XBWt3lyaByKMQbHzxnExWwq8fWJ3ar/gTKMhQhnbEsqtd7jOjdk313cmN
         CCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080347; x=1798685147;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCvkp9Dng/4OxMNemjhuUPJaG5YBYnH0aBLGaWfv1HY=;
        b=OC5rwN51LIj3zOeoteIKqNpXJBqMBkRwPPJ1eEZCJkRwWt/ZuwGkbmWD4J2iBmbADW
         AkqHoMT6YvsKtN6f5ts9NJzmabAMjzuL2FuwEJALGGTb6YuF+4TxNjLyTYArihdM3KUE
         MpQoqpz7Va3yFiTf7v3fWOpiXZoPQsqU+p82a21l9Bhycwty14nKTnhA9KloAAaC/D0X
         G7RMskvDqUmQTBUymq+xJJGAa0Qowgul1VWFV4I7ZJ6t2WdNXbfDtN9V4or15mJV3Gq8
         2h0alE2A86LCbjIImd/v/iCe0OcozIvjD/z0m52KxPaB7FprJ06fe9tEx6W9mz0dYzhL
         x7NQ==
X-Forwarded-Encrypted: i=1; AL+hErFhp+DPS+k1APwPNSYwmIiUWnAR4GSy9kH6WpV6i33YYCyBavYXrwexIpeGq4670hTSuA2GLqekenwU@vger.kernel.org
X-Gm-Message-State: AB4q+uEDZ+DyPpMjxSgGlCj//G1lu/nnk4+SwMxGdA0ycvS7DPmQ2CuN
	npmEBlEH6a4e4+cHtMpktiE16g1i9Dqclco3F4LIm4aoOUu2QEZ2WeoV5X7uyl3FUOmPsFA0zsK
	54ufHAwg=
X-Gm-Gg: AZFdTZc3jnFeftFcblCCsplBw7UE6N1WobntwxFIXm38oGw780Rto4OE+3OVkCyzgdy
	CV1jMvuuOmCJnJNByjuqo1gYRln6rDdMfXGqfJGaL8kq6IzzM73Xz1px3TZjwMRHQb69LPfCuz0
	UBx6CaeesOnI87MJcNZkIcpQ5go2/sak9XeVg/GtUavS2+aL/lBzq9qFaY9zW6do7GBreVILNYu
	Xcz7KfeQRGAzjn2ri5hzh1TW9zXcyZBVSZwomfV7ZqDfbtQ9oUBMYjgYkIwayQs0FH/gfL/SPZu
	r+2h/vhJ9lOhAoVzu0zI/8uTpQ53q5tsuyxarAwixm54C4/7d6kzyYTeG81vjE7crSLkcGhGheb
	uQMXpfio4P6WOdpPTxLBbRyBTbTcmkMyz88bEjRg9KrNx72dM+L10hBmTWR5wWXTkP3WzRM14gN
	MY1pCzCtvlT41QW5nKwd+l3Vcdc2yna71CKAC2QYv2KjmG7iG9jMeVtTP9ZbhvPSHr91hTvD7kS
	MnfueP0NecOI8gJSyzVVRZr6abwyfHq5j41lozYVBylpjfary7/5yhZ88VfhpNZycZk0701Cvo9
	atE1GQE8f2NTTRfQHSRdR1BrJtUOAhUDGkg7q2iUFUOccIzT+4oaDu0GcNVa5148DwhYUc+b9Nu
	HvBI2EcLsp2r5NHR4HfZdr0/qjNvO6Bv89g==
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr128917255e9.3.1798080347425;
        Wed, 23 Dec 2026 18:45:47 -0800 (PST)
Received: from [192.168.1.5] ([112.22.250.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm18839047a91.15.2026.12.23.18.45.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:45:45 -0800 (PST)
Message-ID: <9543b260-7631-44cc-83a4-0301a720f0d3@clyso.com>
Date: Thu, 24 Dec 2026 03:43:27 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] ceph: support RWF_DONTCACHE
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
 <20261221131950.787808-3-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-3-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> Similar to commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE
> flag on the NFS client").
> 
> Set FOP_DONTCACHE on ceph_file_fops so the VFS accepts RWF_DONTCACHE
> for files on Ceph.  netfs_write_begin() gets dropbehind folios for
> such writes now, and so does ceph_write_begin_noread(), which gets the
> folio of a lazy I/O write itself, with write_begin_get_folio().
> 

[...]

> diff --git a/fs/ceph/file.c b/fs/ceph/file.c
> index b3e6da844762..cf7fc4e9d954 100644
> --- a/fs/ceph/file.c
> +++ b/fs/ceph/file.c
> @@ -3364,4 +3364,5 @@ const struct file_operations ceph_file_fops = {
>   	.compat_ioctl = compat_ptr_ioctl,
>   	.fallocate	= ceph_fallocate,
>   	.copy_file_range = ceph_copy_file_range,
> +	.fop_flags = FOP_DONTCACHE,

 > @@ -3364,4 +3364,5 @@ const struct file_operations ceph_file_fops = {
 >  	.compat_ioctl = compat_ptr_ioctl,
 >  	.fallocate	= ceph_fallocate,
 >  	.copy_file_range = ceph_copy_file_range,
 > +	.fop_flags = FOP_DONTCACHE,
 >  };

This enables RWF_DONTCACHE for reads as well, but with "fsc" most of the
pages read are not dropped.  After reading an uncached 16M file with
preadv2(RWF_DONTCACHE), whole series applied, the page cache still has:

   without fsc:     0 of 4096 pages
   with fsc:     2560 of 4096 pages (2816 in some runs)

They are still there 4 seconds later.  The data is also copied to
fscache, which 4/4 avoids only for writes.

The data is correct, but the flag doesn't do its job here, and it is this
patch that enables it for reads.  Please fix this in the series: with
"fsc", RWF_DONTCACHE reads should not leave their pages in the page
cache either.


Thanks
- Xiubo

>   };


