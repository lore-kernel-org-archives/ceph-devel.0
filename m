Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210344;
	b=MnUEi70bPs67e5N7pBehT+lClfCCJzsqjMTJXMojhyZ920S+GQNACu8WFa3WpyJRi7+j
	 rUesp3BPqEGEESUdzfCvPRyjkb6ESK+wHYvLGtwfpCw6izm0aY58sV4j1PF5Tvpq4dNC8
	 ogZYcBuUowHr5Ein9MnKQ7NXazLxixuBsrD7kZhZZQgMOBM3zW9ytwsVuMmTVrpnYr7mk
	 W6ScjyPkKpmZDASeM97erlfwCLT8xzMR12PqmunZdfoWIKnM3L252iVm+ybnpxmQuIr5E
	 yPxJzcjYh2FEV/HFQM3Pe8+TmvMezwl90oUbsaMLXrZHpQ5VMf285g/203OsgRUv1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
	b=k2vTpWz9lEmvH5UV43xrV9LeO7ppqd1tHsWh5PEzbHKSHhF7dLbI6fFgixOap/wibUxY
	 hXuZ31RhnRpJj+nCBQXd7qaJ7leef5LGw9CIE4X8Rs1yKsTZgXkYFlqczE8nosW8U92EL
	 h+aDwSWSStrFQayea+KQKlR8cHRAR221IMTTp4dS/LTWxO9UW/6lrklEs1q9GCz9NWnNS
	 OweNgeB74EvKvuFFvLVUaTaUNsLpT6kgjyXuLw+1RbzjkxZmTKF37IPnxTTH9ahu6uK5O
	 UtCBpxBjJVy3pOI/4PNIAJL8THFNkPkNeA0Dw9TIThfDegwY16QYEOaYPu1IQhHuNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUqrZ9QI;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5867606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 14:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5867606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUqrZ9QI
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1593941a91.2
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 06:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210343; x=1798815143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
        b=QUqrZ9QIOERfCQKCPhc3kMSl7DyvuScD/0F7W8rFek9fXVKDJ1VrQ5ZkJnIOnlnk3t
         avFqm1oeMkkcJWat8n08AEOb3uVGnM3Y6DrsJmcO8HX5aw8fk+OjUyzqb0/TxRLx8ENN
         XswL1KozCBDGoynGmcQETq4R6TYk3Hr4cHqJaADmGxx1yZKiVrQP7L4GqoDUjGFJiEwb
         FkssjoC8SmhHHHGg8DTbGNgqagUGUMzEoTPjLZqB15z0Z+CpESQXH5Kj2vpDQ79d5/AB
         Q3op3bnm54ws/iIBBTibRMEP47IzFQiykzWeu4xLRm3ULNyTR+fxcGqb7NrGdU3Hn5LA
         pZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210343; x=1798815143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
        b=RqzW13FMP45y2VmgfG5G1E4zCy/8xYG9z9HvlpyQrf4G7TX/lSMrNAVvlCPI3EIhSi
         rOVfQx//KDmXeBApmPr6fYD5iu2o+z5DYSMKdfGdwgByOmogOIuEIk9AyX1gV/Erg/8R
         ZOcYfzU13vsnhPOmpFvQEoChqGnenebX0b/7xK8e4RTQRtzqDpWlGduWqw0it53F3c8T
         JByCEQRu0ei1mdzxaISvYk9mF6/BbYFaBj2qHluHcHgpOSsK7zXkKV4O75lUo7ZAi8q+
         fmNLVvMHJTlCxZZ817kelgmqvyaCLOCSCbJYx5n8dKrQLPWh8A3JpSq1pBADwMoYUFNL
         aaHw==
X-Forwarded-Encrypted: i=1; AL+hErG5RfRSH+cvVIrAMoDUrE5OEp8tezRMbsFA17m8BoP0OZCtDJ84pXFe1oKZNPr6nUODzYAr6LO6tbRa@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Fj9D4WQcWCTYzWarai27MoA6SxGwvJaWVTqeJddoz4g4Dae9
	xF1iu35dKPIa4GiaNsvAX7Qi5f1FyS/aO7QfSNF8SbHxNqe1YtHMUyBH
X-Gm-Gg: AZFdTZf+fxVsBPFy9oiTGUuNQb90pbxs1Gp8nXUCHPcsKCE8ST1e4cbRTKcRxLzblHO
	3wZKHtYKfmXaQ+qOSI2ZXs1I1W8ixlegrV/Bsm8993uSdsOzViA0ZTlvUmRoTsdXl+Y210GlWQ8
	Dt6F0TmwPAJ83T17NnHORDE/jDz7T5ZQNvNvwS9ybiWcFZBfQZsC40qj6XZdlyUvqDKO8GX/kCJ
	+qrIkyV7LAb0U0DY3qUkCcp+eUAbErW7l6xVmJbZWaVakU/H3scpYHJBm2XJB31LNd9nWlNVcLF
	bx9MAUrlR8crU2UewV5B+nS/TGf5M1M1UXbAeSPwLV4aOivOyFRomvSrJalV9M1GDEfJ5ayoSUZ
	LCD7NwyMfej6YKLOtibn55f0w8apMIyDI5qh/fwhXu9T/9v0jo66+jic232TWueqfi2/6rxFutl
	G9OxjxmqYXcH8k2KhkcqqMhpdxNdBKxjHMpJWAmmhneY8dl+2h20PjlgRTZKQmgG9ss/hqtOax8
	PuZu0mg7kc34zG7bk8B4zKSbJe41+szsoYMPL5AkW2zI76MLwW8ovqwuCgF0tQUoFCSFCY+cpRV
	oJsUzmtKT/RVgg1Z1Fa/e21R8EqW8ga1E8G2t3aViKsouHq4m99pOw==
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9454060a91.66.1798210343117;
        Fri, 25 Dec 2026 06:52:23 -0800 (PST)
Received: from [192.168.0.4] ([115.69.119.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm6585484a91.3.2026.12.25.06.52.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 06:52:22 -0800 (PST)
Message-ID: <944e2de8-37f4-43ee-9e6a-42cf20cc0b8c@gmail.com>
Date: Fri, 25 Dec 2026 23:52:33 +0900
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
Subject: Re: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
To: Xiubo Li <xiubo.li@clyso.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
 <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Content-Language: en-US
From: Junwoong Doh <jdoh.kernel@gmail.com>
In-Reply-To: <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/24/2026 10:10 PM, Xiubo Li wrote:
> The same return has a second problem from 1ab36c9dfa01. It skips all
> the remaining inodes in the realm, not only the one that failed, so the
> snapshot gets their post-snapshot data. I wrote 'A' to six files and
> left them dirty, took a snapshot, then overwrote the files with 'B'.
> When the first allocation failed, all six files read 'B' in the
> snapshot.
> 
> Continuing the loop fixes both problems and restores the behaviour
> before 1ab36c9dfa01, where only the failed inode is affected (1/6 in
> the same test):
> 
>             if (!capsnap) {
>                 pr_err_client(cl,
>                     "ENOMEM allocating ceph_cap_snap on %p\n",
>                     inode);
>                 spin_lock(&realm->inodes_with_caps_lock);
>                 continue;
>             }
> 
> Could you fix this at the same time in this patch.
> 
> 
> Thanks,
> - Xiubo

Hi Xiubo,

Thank you for testing the patch, and for catching the second problem.

I have sent a v2 that continues the loop as you suggested:
https://lore.kernel.org/ceph-devel/20261225144706.3042936-1-jdoh.kernel@gmail.com/

Best regards,
Junwoong
