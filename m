Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117228;
	b=5mNZldhPNuqkIDQPV0jamcwrco2RCEETnKrzv0oGFBo4OpKsPss9pfStcNUiYhZm7KAE
	 PcH8jg6kAXYg9yblT2I64EGarIFhZNNTtd2Vsf6okAe4rLxSfoarXBXw/kAnpKVP0taPp
	 Fb336bp6K9qQHnIcjg8/R+8IclLYYLRoYNAAS3KMamytG5AbmdkRCLesdK28bG3/3d8Ei
	 8nxP6y83/0AG2zYGHxSewR38JBnzUYV3igkIwhjyJ3HmEPYUWG1QYgLhzmv7nddTL3slp
	 JLsxAvUcQAOJFfUzdSWCGEKNdGCXiLfHZQgiqGDEieqz9PdFvyRaQvqJhc8FxQLxmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
	b=XjhlFH7nZT6p6i/Sul5iPt9Q3hmpa7t5kpcgRZm3UJdOwejWfmDZ08niMcRM8xfF/xtF
	 +WD/96m7OU6cY2CHDZVusAiEFZqQ5ZgOHBPP1DaM8MZS39aIqcHmGq5B+LdoYVfXjKZd2
	 zcYts0WXB9sfGyWp4547w4IFEo+GttglHAoXSyG6NG7emX2G6rvs8urSCjkJx+gzwObiL
	 3Q5PMsSqNOsLQeIZnBhYSCm+Bu9Mf+Pwa0F8W43UZTAMxvLCLIUanSc2ZhW4v3fdo31cY
	 99UzZ1x6Fc6l2C5TBOMcCDxpAEl9yf9xaeRAsKGkopjFfhKa9wjPxng5cgDsBbGEKfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=i5yC6N1e;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE836606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE836606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=i5yC6N1e
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so401475166b.1
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117225; x=1798722025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
        b=i5yC6N1eXTONhSy1f6e0S0FhbhGZDcRN1ObriCWFXtbFomV/dYgzM91JWn4XoROrIF
         zeOO+68GKUWGuGFXgt0IKJ1dpsbRBujh9TP3z2V9UQOqIXtlZdRtFznLyiVjAUBmLYMl
         sin29iY5o/ak1XEfkTnoFLlhhb9QQozeh6aaqirU+hulW2VEZ/83F9uhUh23eVBMoVT6
         /n9/5n6cUxNAq10WuBudzEiHnZG7nr23Ajuu66lrcZu+HMdACwu//XeG5C7I2P+fIvIz
         nX/ZbTZhBqfd8qE+ZhtOPqQQ1a7BSSUtb4jujnRnVf0IHzWNBVMvsG2uXSCLE3R9PSuC
         EQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117225; x=1798722025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
        b=GTf6L1TKGh2FIXGwY1FOrKqxvIyLC7jDtFAR5/JyQAOoz7mzQmomfYsBi8hS3YfdcN
         HUaN2SJhtxG/iYSV4k5QFeX69epO5rzGouRL0Rd9915oMktLJzVqykJrH9iPCRGIFJxt
         iBvRyMMPt6BMj+Oe7/KQEMqDH2aGemcG+EcR2PUtKDHaI+zFjCXoFPewizY0cji6SqhS
         KCHlE581RufJSwxvlSw7nw0zWb893vx2OFHfhtjQ8RVNmwOChQWXzAuSTOw8Q5UvqUZy
         tWJYoUPdivlQ+QsFjFbQMr77Cik52EMUYwicgIMDzcTWftZNFFZVxw3f7QSlxAr+srD/
         lOFg==
X-Forwarded-Encrypted: i=1; AL+hErHserqwSVvpRj1rkWvVsNoyFFfP0Gzld0s75QP//dI6eicmftrJ8dF8a4EJFcxGqiqBFnwiGcgqRI6a@vger.kernel.org
X-Gm-Message-State: AB4q+uE4wCLJNJQTBaEg0fRHvKl/jJrYG05WbI2n2HULFsndBGhW4RDD
	WMIlRG6mQkA4lpaDxTKn/0VWdwepm6TAzfdgw29vSEssYyKXjDZ97j4c8Hm2ltdSBeE=
X-Gm-Gg: AZFdTZdU3oWA86j4N3GRFW4Saqch0rfIhYB0+mZPHXqWjKmFO+j8QrUuRWe6C4FRCmw
	aNo7uF9gjrqN2ChLCXVks2o1+JdxrV/crocaogl5Ndts/UdL+442UKo0Z/y8UVe53VegwxB49wO
	5g8dQkk9RUUXvqEtgUB+Pl1zVwlR3cmiOdpVnyUxISbcE0rsaFfgbGlKEIhm3gN9CfOMJqLsz1E
	3iq5AvHbdgph4OcGMbXlTTmg4T3xYMg+ppwZhI4sZLB2rQlQ/LJh7DAVz8klVkAitwEtZPdhMW0
	48vdk5akluPqnfPPmUaUIFIX9lW4pfEQfLjiTGp8WoWG76qYd+09xezu6x9h3kk87qKj+9MNF7P
	iJbnEpuMMupFVfEuy/9xOPHGhF8ciypIqKiGEwAguznK39i/R88eLP84zPDXevd/nyTOUj2xAR9
	ss3hfLE4e8Blyr9d+6lILoFW03V7ajNrE4PX/BF48VnNEkue2XGgR2kTYYlmAEfhfB5W3CcqxI4
	Ma5ECdpKuPjadrmOik/428zys+fxxto42TY7XNCapHrzsMB1VwC0AAV6P8DYBqj0bdMAttgjwSZ
	fBKWzK0UstezQeGsrMuhtgcz7TTAdPESmAfz1qv1Aue+udjfdMS5IUmH8AJY1sr9KF5qkC/ys5A
	SmDKwc3yRL12ZAmmJR/+mmEYwJ0HlE4ujlbxKXLpJ/FDjw6r01B44vZYUGfEE/CJAROgdiWJcAW
	kMUtJuPu8=
X-Received: by 2002:a17:907:96a7:b0:c52:6163:706f with SMTP id a640c23a62f3a-c59ea94ad94mr559783766b.45.1798117224896;
        Thu, 24 Dec 2026 05:00:24 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm13043746b3a.40.2026.12.24.05.00.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:00:23 -0800 (PST)
Message-ID: <e5cd775c-9bfa-495c-affa-67ef5c9b61d5@clyso.com>
Date: Thu, 24 Dec 2026 14:00:18 +0100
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
Subject: Re: [PATCH 1/3] ceph: move the MDS reply result clamp to a helper
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-2-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-2-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> Since commit ec8d583469ed ("ceph: clamp MDS reply result code to the
> errno range"), ceph_mdsc_wait_request() turns a reply result outside
> the errno range into -EIO.  The async create and unlink callbacks read
> head->result as well and need the same check.  Move it to
> ceph_mdsc_reply_result().
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
