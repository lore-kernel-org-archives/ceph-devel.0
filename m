Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854901;
	b=P4qdohbagj6b4tLZVcWEHuV+TyrqbuRlzvZPehOu8bZlQN8S/pNY/k1h0feJvKLxoXhI
	 JRGHTvPR95vbbZIUn/0Pk+oYj0+qH4pqLrK205V4zr1DGMu47kPeTBfN7bfvIc66s0O6s
	 zeaHzAvVmedoAIclkN6E9l+yZvOvjmjnscqSgFC7ReJqjHouRgj+shrpzNncVXNzETdKx
	 Hv/v6KCkBROEku/5BQ/JcZ0sGbguhZpq85jlIeWLzTF161JGq2Y0qI+7FStRxrFN/ocrJ
	 mp47Yzp5HxRvx4IJzyJlFErSraKjmCGlPRjzmiLHtPM5Zkug1Pi+NW3lbFX7NEkS6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ExR/S6p838tbjByMTbVfpkzXzr8g3g1XcgGua5gdJ8g=;
	b=2n+ywRY02Hh7k4asqGV6FT+eC2Tj4rv/oIoj6nAM3MVHw7FjbdoSaXJ6ZNhJxIBOroVO
	 fRbtvc0RdnhIYlnz/RWlz1Zd+Msgt+otTdFskXanzazobCEG+lGrnKTSMI514diXmLBA8
	 gEoNhDsGKO4a4FSb7oBeM1FTwBjIecwKx8Om5UkvaVyyN/T4wC75qc0H+br9zVhcKwWyW
	 zctNVcOVe0djtbVydcKMelSri8gaDHNpRTmILB9lnDzMiLMEuA5UBIPcJalH/MLOGf/8o
	 GkV+xFDOrY73X5QYm0nluA5rKXQ554Wm1xbV+26Q1dWh7pXkSsBgq8Td7O7OkLhmQWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Er3UofRj;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D51B606A683
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 01:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D51B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Er3UofRj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso77580035e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 17:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798854899; x=1799459699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ExR/S6p838tbjByMTbVfpkzXzr8g3g1XcgGua5gdJ8g=;
        b=Er3UofRj9HL56a1Yj8kamKz5+arv3Ssm7lERdkbloV6c4pC6T2KziOy2QpIMVJvBiu
         ameJHeF/ehEoN3u3DA/hUB0vMfcIjJUXgZR88z/QN+QH0C9IScsIGFq3ef0DQfuaRvh4
         zZgE32M9D0NGZYxF+XXVhvzC8062IWcyEr3ex5XfX9hvsMXQlZhMVLwIu3q3xjdBYD0I
         pcVvkHzSm3BrhD30HLCVfJBhNPkGUlqvNLvebZ7HSb+oL3jCBjSwnOfF4L0r0ggo4H/S
         vr/C8TEGUO4gU4o1mW7SRuFfaMOx4gdydRCcj39XRt0eXlGoc2R+4WJNjBp6Fs0b3qZF
         HLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854899; x=1799459699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExR/S6p838tbjByMTbVfpkzXzr8g3g1XcgGua5gdJ8g=;
        b=rhR/VlZgEiMwbg8KtstZ+Np9qkorbXGlMEWjXDcB1/yYgNiUzXX+AJUNCGa/zDXJP5
         pMc4rJ3RuYBJt0JkPxFmh9AOlUCG41VehhrDIsMGr4NoR5JorqL08W6qI4Gkw5GKi7SG
         vtUcbQAbKwakFcBpp7jNBUUeQdZQbq5lLHQv+x4Twj/73dt7UuuKzwoQOldEMdVbKLtY
         B/2doXWX9acNb3MPLAGObK4AM/JKTzVyKDvMvgJn1Ws98csbCxexZHAHrVNM4V2gIDEo
         mFg2M+7N28s9vDR93JoaVVdjVPQnkzDh+zamLhJgnfrABWGvlo6m0swik3I/fj5cJPDf
         5bgw==
X-Forwarded-Encrypted: i=1; AL+hErFXW1KTsiXWTDyZLQBqKcrjd5Cy4KzC1eyypwmAa28KxiZ95H0B/CNK9pWcHBiQGl6C4/heFHwu712q@vger.kernel.org
X-Gm-Message-State: AB4q+uEhXDdfirun8KBvnCDw8c/yeRje5TDz4c9xSdcFiXIp/SIeRsLA
	Uhg6D5JJ2ynHGBatXbdamkIIjSZAx6Wqfu/0mvYWMZCmM/IGnyMV/2lAvg974acjBbA=
X-Gm-Gg: AZFdTZcmvnojbEVX6WL3r27cs8UyCubLs8qbB+LEL4Oz9V9J4bT3X3O6zFO7AHup9Ur
	WCehQi+EmOCDdKVLd+5TFyYeqebj+zlWxKjX1K7lAkY3XdFTIJOpE2aA5+td/1tGdTVexswr0g5
	fL9NOGCqTXVMDwlY3nfS0TTqc/5L3vonIEO/9NmZVWfSWDrxqcHHOmLdLRUF1GWfJpczIzI+67+
	kJHK0h7+fBaO14Ge/30oW7SudZDkvD+fzdKSdjnkVK61sZ2KQtPuTnSVKLzCz/Y2ZOrCdUYVNH2
	INQ5mqvR6v7H8ncMGthsrr9oJWW7sV3hRL6CxeJs7jL/hD+bOhQwxT+yNwDBoEHmEXhdZrqebfY
	J44orYuT4L3nRXUYibiytG0dZvCdX8HFkM6dA/1myPet2Tgd6jqZgMAJkKQns3Wj1hIrnLFfJnu
	PSdMSr/Aev6LBXbv01L2ckjge2WBqJ3VOa5yxN8J1UtUUuqnQQC3hTjH1UitbE/0MOy8fLeMWl/
	WoOUhu8GmsKbD0nvTwGkLm1VPryaAn7Sa7MGQGy2zHnxIkEGNeYGdF8ft92Mjudz27JVJEnwQoq
	18t9/j0E8JbsHYAJB8e7vGGJavjlylblS4fTl9+Jl42hTQbEI7yM7baqkuKPzgR9HW+lML1g0Np
	jGwYsNA==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr542872365e9.19.1798854898951;
        Fri, 01 Jan 2027 17:54:58 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm62153934f8f.45.2027.01.01.17.54.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 17:54:58 -0800 (PST)
Message-ID: <047a0672-cb1e-4a96-80be-e04f2450ccc5@clyso.com>
Date: Sat, 2 Jan 2027 02:54:52 +0100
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
Subject: Re: [PATCH 0/6] libceph: support CRUSH MSR rules
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Jan 01, 2027 at 11:40:24 PM +0000, Alex Ainscow wrote:
 >  - Against main, the mappings differed after the tunables change,
 >    because of a Ceph bug, not in this series: main's monitors send
 >    libceph re-encoded maps, as libceph lacks SERVER_VAMPIRE
[...]
 >    Squid,
 >    Tentacle and Umbrella send libceph the maps as they are.

Hi Alex,

The mapper works well here, but this part is not limited to main.  On an
unmodified Tentacle cluster (20.2.5) a client that connects after the
tunables change gets a full map, and that has no MSR tunables either, as
your tracker 84096 says.  Only a client that was already connected gets
them, from the incremental.

With this whole series, msr_descents 1, one OSD out, and an EC 4+2 pool
on an msr_indep rule created after the change (so no pg_temp), 256 objects
written through krbd with osd_request_timeout=10:

                                     decoded     failed writes
   connected before the change       1 / 100          0
   connected after the change      100 / 100         13

The 13 objects are all in the 3 PGs (of 64) whose acting primary differs
between the full map and the cluster.

libceph can't fix that, but could you correct the cover letter, and the
changelogs of 2/6 and 5/6, which say that a client with CRUSH_MSR gets
the tunables?

I have comments on 3/6 and 5/6 too.

What I tested, on a KASAN and lockdep kernel, 16 OSDs in 4 racks:

- Your mapper against Ceph main's in userspace: about 710,000 mappings on
   random straw2 maps, with weight sets, with out and partly weighted
   devices, and with several EMIT blocks: no difference, apart from the
   43,000 where Ceph's asserts on an empty bucket.
- 6 million mappings of malformed rules and maps under ASAN and UBSAN: no
   report.
- Every PG of 3 EC and 2 replicated pools on MSR rules against osdmaptool
   in 11 states of a Tentacle cluster (OSDs and a rack out, OSDs down,
   reweights, primary affinity, a compat weight set): no difference.
- fio with verify on three krbd images on MSR pools while OSDs and a rack
   went out and in and OSDs were marked down: no error and no report.
- Ceph main: set-require-min-compat-client goes up to umbrella with the
   client connected.
- A kernel without the series is refused once the map has MSR rules.

Thanks,
Xiubo
