Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712217;
	b=v3+ENVvSFoOYiA2pMH7PxVE33L0ZfNtOF79hN5wvkO5HncORDIG/yzZgFXYOcEMW++Mv
	 kO7FuQ303RkbiT9PfPNE2swYFmgcvqH2FUT3Y+2buP0f1jhrSdvCvNG4j3qvOzaUzj8ja
	 BDvH3tfSJ25ZEILRurQ3rbkvdP7aTgeFuErSB5YJ+gq0a5PzceEdtlQ4lGfRCEvwkqfAf
	 ogZKg+e5bRrLo/0FSJjOWLjZykkLn1BwhO4MrKByzsGFNXqGFXNzVN1r2cBhEIxBR/4oE
	 yp2ACoTraBe4LI6KvbU0xhYrXi6E/2YnA/kT5CZNVERQl3yTGgANcSGwv+t4cmkarJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vdA+hBZBrs/HKHtgaXDcw3X4CAYONvF2Se8VCjIvsnY=;
	b=EV14ycYTiauFO6vJsuhJEPn1/KoUT16UiMKK9qXED2halBToSOCytLD/cY4peToCZ4I+
	 Uoe7em+oOcssp7BoLyxjECexEPheDOG69CCSi46bB9OxTBAsG5l5dIV6W7Y+UVSV/5vYS
	 UHRb4RHY+1RZbY0YboUohrsL7PBVeb4mm9Gp/Tk3l9gub0OTe5JDMfzPU4qlzIPzTGTHV
	 U0iz4f92c4aXnbejzsXrl+fHXKNt6mYK1PZ4wpRaWfeltYB5c5zU2j/HFWCCg/XEKxbsw
	 7PIiBlh0lhLKqiQi6mH71SAppnXbdRlWg9ePBiFGwderoQPTAyXHKsdmiMmjUunq2gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=pRVEOF4r;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FF4606A31F
	for <ceph-devel@vger.kernel.org>; Thu, 31 Dec 2026 10:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=pRVEOF4r
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so46634585e9.3
        for <ceph-devel@vger.kernel.org>; Thu, 31 Dec 2026 02:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798712215; x=1799317015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdA+hBZBrs/HKHtgaXDcw3X4CAYONvF2Se8VCjIvsnY=;
        b=pRVEOF4rkhHHIyN+cdU2l7LC0Ktrt+Of1jEUW/fact5SSVHFahyiVbjVcUQit+z0HM
         SZi0wvZCAdUr/mQ561P483B6ahCOWvl7xSyJmgGhYoNBE16LsP9Bsd7N3QvI4ceIMwYY
         KM7+IL6E4mKT42v/rhl+C+FPBZOYYNLtXRlGA0o/jYAo8AYE+4azXd1IbgvpqC5emcNp
         Ii6iMpsyCKG10HeIO4iQx2Il6mNHD793D3ngr2etMUlkFSNllgJ8wYN5cUdn7n3WzhVU
         gql3Nopt0mCruiDJEd4lGEXeuxxATp9s97FdSN/vQRgqXd08BhhI5rdzrvmEjXHW+GEU
         s5qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712215; x=1799317015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdA+hBZBrs/HKHtgaXDcw3X4CAYONvF2Se8VCjIvsnY=;
        b=afCsAzBe7LfelC3dsOflH/5mKXTtsrzZd3yQaeE0uBr/7qoLNJzXAbC73ivNTUaJLn
         ltDuSY7IXiqvAAxMNdGFM0sKjLYE9BsMvA4z285yGSgRBcHi+Vm/YFjV6Qox86qxMYXZ
         s89Ig7AUkIhVAF/iUiU/bDexktMkjHhcCfvHP9w6I720a3/zLmwmNQXWkgSRD7ooOMBA
         cqYJ//t5L57FmBHR4C2FmnmYgV026CZLmZcQYSq+18iDDCD2Tj3r634FAkCGIDDJVmuS
         3fAE6SEfQrfAkW4xuva/T7BAHWlc2ZKmhS6yrCNkyhsmxAMsRTi0rLDWq8jixTDt4MxG
         g1Lg==
X-Forwarded-Encrypted: i=1; AL+hErEttBmhvxDNC9GTrLHl7XwC0r38MEtPScXS8QVOf3a+gUXK4k/mNvBWuVpS6BOWctSxqNngvJLrr76N@vger.kernel.org
X-Gm-Message-State: AB4q+uGmq97NNUFrJwdF/U5TyHzurtfbJqsW98j8W16piYs5VCqpo7EK
	kqCkDUNlf+mo6yPFQUXSR6L37vRQH7t2cBm/wUY+kvmaOTtFcHr/P9IUeaTroMV9yHIxyWWDQde
	owltRy8CQUw==
X-Gm-Gg: AZFdTZesflyTCCbjDMHTafEN4b/PzYjOAdtds31mNjjP8k5IPeH3sH7jxYJ7FwigDC8
	9FGuj5vCKxHaolo82RwA45KjjQoNt9UGabOEZwteHtmZIEG9mVFiLoG0NiC0PqeuzQ/gIDdiW+X
	1nDK7kAie75YykD3OcB0bNr1yQfyNJgQC2rMyLrWlimlqV2GMmNgNA4VhlljRYPx3TjwdWvhDVS
	j2S0cHPCHkDilM1NlIbDk0Tfv/EI8WfDHzaxbgs9Z1dYKAejztxxt7FTWIpuwTtKJ10DeMjGEpT
	diAaBHPFU+O2Fon+JnuLg+IUA8mkb+DZB1PRKKNe5hrrmXwsUmOq/IUtMFdyU3N5kinNXlrz9vx
	HLJpOI69+XE73LC9poWfssvF2wvgYE/hzgNT6omi8ToXWC79t+FO3dKiEvpTVi9uPC5fP7+LcOb
	6cxocgGPgmod7Jl7MEqSn4qPEiCAZtA0nSJiCzQhOc/ST1nFFJb84Z/O9gX65WFuc3Y92W6uEMx
	a4jh8cdTGWhKQ8UAia2k32hcTDeOzJVCCRs94+5xmFtJDAMVfvdPznp2Mloz3hbJ8EO8fGpmCEN
	6Ucy/gej2Z1YVTAyjCnXDSF+cnmt2etGy5bPsOWlCCU7/cEFxYe5aZlaAG+g2RKvDzcc2L/hVKj
	ms71Uiw==
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr428009665e9.19.1798712214852;
        Thu, 31 Dec 2026 02:16:54 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm889544045e9.15.2026.12.31.02.16.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:16:54 -0800 (PST)
Message-ID: <f51d65f9-318f-4ae1-aeac-b6b4e28f6fdf@clyso.com>
Date: Thu, 31 Dec 2026 11:16:49 +0100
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
Subject: Re: [PATCH v6 00/64] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

My local tests recently hit many of the problems that your series fixes,
so I have already applied the patches without open issues to the testing
branch: 62 of the 64.

Tested them for 12 hours locally and no regression found!

These two are not applied yet, because of the problems we discussed in
their threads:

- 30/64 ceph: don't add caps to sessions whose caps were removed
- 35/64 ceph: shut an inode down if its dirty auth cap can't be exported

Thanks
- Xiubo
