Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028933;
	b=sHpH5Ifa19BC4nCHUc/poBkHFa9En7iEQvWVQ9g9YQkGSf3DU4MnTefssbqvdbYXe54j
	 UWB22FOJTVh2mRW5C5X54AZlO6zL7knSGWY04HOZRE2kEdBmuhJQHEor1dGXZBc5i8tN9
	 QaKSbY4TGZQLYPRaJHOj5GdreVKrsTje60u8ootZXrOa3scRaBHEwAYl+DB/jA5Xdpijh
	 rJT2OEjaQSp31YuBn+GEbwQddF8gn6/EhF/tpvXwGIiZikt8gFtLmfyCQqH7/eP97wBk3
	 +BnOi8UesuO64o9XNMZHvpQHR7UKFr/hyK4pN4WuD+eeuudFl1Imsb9HU/kOsJaxOwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
	b=zhtYk3Np3BYxzNEBEiIq7ZjESHRy6n9ZJ8h3uyPwI2bOCJj+Wc1qArhOMM/YM0I8PL4W
	 MWZ9dIvoTi6m4y8+8lgbHkHe/lffhaAtOs3/mEDVeiIOMKsJvIujFiP37x5Bxl2VIGzHn
	 AtMUEG5mGPiCNapuQKrsIff7d4t8sSQdn5KejQq0gg/Yzp8vLuCi9qtKg9PgTgEKZq5SZ
	 +ZQDtTZmKqE7PCb7a3GK5G2PEaAMRBFP5UPjCxS89e9friCgjVwmtQlxIABr4JA0vq3/d
	 JW5BvGF1Wy3/Ut/b1/uYkhawKxS3TUQXvzF3TLnIS0HEgv5jYZeHRxRXgNz9dN2VDSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Qp4jE7Ge;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5E0606A333
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5E0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Qp4jE7Ge
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14644845e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 04:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028931; x=1798633731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
        b=Qp4jE7GeAmy25hbiaJKgkhz6cw0BfNqJKt14juai4jrASvc50kI4AYDxSra1gANPDP
         oG7fX89LzWM4gtH+fq934E4WWq6hpdkwCBaIIc4jJoYFKxw6eIjPhlxfZFgJB8cmGiiO
         c4j0B4cVVmJDKiP4lrZITsJJwbk5oFVzC6OcMSXMdLf5Oh9I9wzxFvZWPQ4LzcYCyuF0
         ZXHGls6VtdLbDArlK2l5N0/RbRsasWDc3LVtuROyaTHSsvbqIc6Q6/cGw/UdDifxS49Y
         7IS7pd0JbZOv5afrnLZjU2JYxEYvowQXndiApYi/72IV24VpJits0HnXn47q1batmYId
         a0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028931; x=1798633731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
        b=dUKeYUrAExtWd+auMEAJGAQKsi9xV2Ybdw5TRToPVJeYkM1DEBU5LvYEPE9C7LA45w
         WfM15etFRPckuSzABvSXmFOxzq889AyWPMT1FbozMesPURscIHgACCuwejkNjBNlSoM4
         ZC5vZAT2sZYDAprocEm3gDEKFAVJTs9Z/XkdpqkSQ6XEoA9LpsJc1pGMnhp351gLbKBB
         nqJ60F6mJui+DywKHpF0hO/UdtwCh6bTgCmdy0ow1KRR+KdWs09E/1tpZ2DX7iv2ZLbv
         RqkXr3s5KICefVFUW6l9oLo86IPXcpSQq8ZGegxOncDVEJkG+wG2UEYy8AtxVRU1PPC1
         x1+g==
X-Forwarded-Encrypted: i=1; AL+hErG86KCzQ50wqu3a15UZLuZK6svfi+d/phREG//KzpNuczVj8yzeVGxxK91VXhzE8liTrEld60AeahS+@vger.kernel.org
X-Gm-Message-State: AB4q+uF4ITxAmQdm0bNyaKhKa/fYnpuXa0EPLsO5jvt+CsiIBYc3oFid
	+QUyk5+GLh4DmWDl6j+GL5WCZUyWcXzwonRxRtP/wWPGFwFilaYEnD0TnMg0NDwRlLI=
X-Gm-Gg: AZFdTZeLfXS5qM5Lt+z4Mc+3Sffz2f5ooCwKDfLRbFGrzv3IrRRyTQ7QM0zaDKGsgHV
	SUiXDt6wqobOFvpWy42u+iY+zdIWp3DUiWVwz3asBy3U56KCdU7iBT2Uq8r0JjDk/fg2GjGrE3F
	BurXgYxGyzIF1bSCX4+ceKQampp3T6MINNhZg38DZGaBB4gjDCMKOBWf+Fq0h2RxGx/bAId3/0f
	Xtkmh3jHi2x+8RrTaVxh9pXdesvxQzjaUQW+RGw7p89OQ2Wp7uKNBvDvLFccTWSIpixE5haF92q
	UZcYyk0QQyG3/gnY6l1jqiGaztD1m93+tvnea4NfhVQDluG7v4iRtw5UkRWCbl7DuAIr8/NKNEA
	WHB+w3U2ghcplsKHUjoCJTrixOxpI/WaUczDXctdxRDGtkhjtkZlSfWAzrbx9y7ciQ8Ycnxy3KQ
	mG1enRlR2Qk4QlvXEgxS5lLC8JAi12PpOiUNwM/acgzl+EOUB5IMlWdd4LFzZPgiNHRh88A/ss+
	D2lMhhkjuEiLsxgwRu2CzinFWqVPOlIzTox7muy+wMELZdN6XrTTOnnqM7jcVnxKoiIN34/5Joh
	I+gRDcOwnlbjUMWd5OC9sDDw3CZC2zmYaSpvfhPan4XvzmMSMWG1xYU14PitX4Kw3vTUW0IQAwA
	Tf59KfF7TuQKYQ1aLFH+na+eQkEzw9o94J9N9AMGQ0iA540tbTgvjNU1DV74nYt+4tAuH9cT5Hq
	8P6gWWBso=
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr95888765e9.31.1798028930715;
        Wed, 23 Dec 2026 04:28:50 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm1533932a91.3.2026.12.23.04.28.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:28:49 -0800 (PST)
Message-ID: <8cec5288-456d-4b5d-a110-f2baee67c54c@clyso.com>
Date: Wed, 23 Dec 2026 13:28:44 +0100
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
Subject: Re: [PATCH v3 2/3] libceph: add per-owner abort context and abortable
 helpers
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901131.6B29CB49.002.4jtcFk4sFGz23wJ@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901131.6B29CB49.002.4jtcFk4sFGz23wJ@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 1:58 AM, Daolong Zhang wrote:
> Add a refcounted struct ceph_abort_ctx so a caller sharing a ceph_client
> (such as an individual rbd device and its parent chain) can abort its
> own in-flight and future OSD, linger, and MON requests without aborting
> in-flight requests belonging to other users of the same client:
> 
> - Add ceph_abort_ctx_{alloc,get,put}() and
>    ceph_wait_for_latest_osdmap_abortable().
> - Add ceph_osdc_abort_ctx(), per-ctx active watch/notify callback
>    tracking with ceph_osdc_wait_notifies_ctx(), ceph_osdc_cancel_watch(),
>    and an optional abort_ctx parameter on rbd-only OSD/cls_lock helpers.
> - Add ceph_monc_abort_ctx() and abortable variants of
>    ceph_monc_{wait_osdmap,get_version,blocklist_add}().
> 
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
Hi Daolong,

This looks good to me. The test results are in my reply to patch 3.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
