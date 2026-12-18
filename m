Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608661;
	b=l68JZ22qwZrXYCx38nCAhCjdNFuJyqLfbgLbqmJHG/YwaAyvJMkJGGJuRoKFnhDrdi5C
	 Bs61uaCPszez4p+nLp6ifGZVsxMO1bwU2r7BzeKR6LWVSyr1T9x3oiobN/G2+r6ICRiJ1
	 8i6KKATKhlxKF5qIzMoGRg5MUMauy+HHrqcALrFSlcYktqvWFG/u/ram4CXKohaSmmjac
	 m9lwtPS/9fD100O+44MYffWFGbyKcf369Xa6W2MVS2KYEGr6LOgatWRf71yL41rsMB7Rf
	 J3j/H1oHLO6ICdz8L+Pe7p0/FjHZGF3dE7RuenuXq0dRNc2aDjrTOfakIIftRPqpghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
	b=pgSoS8hdNqvhifV2Qdi2oB9GGZMg4ZWRc2AZmR4uLx5JtwaBmQ3wkv60jZ9WeLWI04PF
	 NH28oCaO6052FbfQXgQQ+qOZJZwuim1+n0EGwB8NwKE2THcGs0JY3f0qi4sX7iGoGy477
	 KehoRdKxnD9BcQ+GhQHaa8Um4yIqO7J8NqztzOs++m83DbyGl9LQ8WMzJfFtCeDAe5c+k
	 u1LjoK1SzmSJ9HKrJ9gx+wV3hlvyL4Z1cFo6HNFw99iLmtcPUAOMs2Ml1YdV5ZhijIbDI
	 6XNYe8pI/33yHlvFF7Gu+0HNsk72WnRMiD6GTYjCr6IZZqhtjPWfQHtJ0tvayPSzi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Lco3ZmeE;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657F1606A32E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657F1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Lco3ZmeE
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-499f20c7054so1148969fac.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608660; x=1798213460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=Lco3ZmeEXMieTpYwTXppvk1OvdfTdgfBCzUjQ4QlkHUc4wQ231rvzjo1w0GYfDFox2
         F9fKi1VrwlhNLv5CZk7uKVmWuBtQfjez13tFJ9O5UyzF7Q85/O0MNxrEyGa/kjsdhoiv
         lqBi3c7Cyydiec0YgLLaGTsmHjs964cKkV6ODyRItE/ih9BggHrWnLgpoP8xv5+rl1ia
         6KMgFVISIsI9XeDayzizX9bOzhG4X3xUX5DzlnCuHhUr9O59xAgnaulvMXitljiszil9
         dFLq6PiOIvK4QhHjrfqDpnWBqi1aWKE/Po6jLZa4aw9K6GxqaIvr3H/+fU+bEf2Vnunb
         r3hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608660; x=1798213460;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=lLFqZHkXs2fVWIgmOLWhfIgFKBdB0G/Y/hv+w19F0rDNfVM/Ka66KSp6FHoAWRaE/C
         h9DFAIz6IqYG7naKv1Rm0rI/zujKHtIPnbXI31lk1jlkUElqU39FVIUd7wKQrmpP8rVb
         OS47RR7ZekPkzVmY2QSDPssKOeLOeacCAon0g9IxHnGjjQVSRp7a2VlL5VuytpeKvqnb
         IsUj/Rk4itaZl9/r85EMts7bBUwpKHt6BmVjdtFQefN80sCCos/cm4pNGHEq6LK75BSf
         rxtLkY/i+Xst4HUryS/sX7J6TWo7HZ5m8oJk/u7c4GuXyN/y9u4d+t1q5VHxwhh5XuDj
         3CPA==
X-Forwarded-Encrypted: i=1; AL+hErFfwx7t/G/IgOocaoAdjZJOsPkTlWdvlnk/Fg+SKqtHbqh9FalOH/WWIupx1dS7O5nx2y2dcxFuLXd5@vger.kernel.org
X-Gm-Message-State: AB4q+uFc2hSzCAQXB037E+JVLjdWp+x802RvEgGUmWYmWq9TB49tJBeY
	BgjJSVHY9SGICgtdaFm1NjkNbwjYv2SxmvIDqa2NqHgYj6SvGGKWYefb3HHJ5rQvq+g=
X-Gm-Gg: AZFdTZe75Zjxk1hK8RMq0rAVmYaW8O43KSfJQu/R8t3BaTF66/WIgU9keMpbzRxoVZU
	Xpogvv/yj1CVAFKzcWlsIZ9FzquHprrwkKXqhqc+3VEakI8fhuRVMgacfiWaUWNxuDbhaxcmEd/
	tfyOIltfveOr6rZRfFhDEjWlQMMdlOyi1P93mw18KSVQsXEl9ODP79WtG1Mcsgf4Tn5ayLX6Jtw
	bITMWbkVrvjv2qNfHj+X0SkEykfAp+Qc6+dGjcje9Px+A2GxMwROm5L98L2nIwkztT6fU+TS3dl
	N9ZesTExOIrMA0YHWGh3SD9ZQ/IH0TfOQEOMfTdPMqCCU1qXrqEFUlfJzhrESU/uPk3UWFOZuqF
	fZlUL9CI1vkmurO/m6d2VD/mFwtfEs7xismCxPygtQBzVT4P/xjU2tNIRPnFObtDYf/dOHiohap
	6yGcWhGvqQ8pnZvvT9C3y9KG3uni4L53jgaXjCP5hSrXJ7MJa+U7t3l+6BG7XZrjTFAMBUvk/19
	gzb4Vib7lVBPuTsUU0x8h7/nSV1AOchLS30rFv4kFkiCcf+njjKJddUFp/0AcydVfPUCOJ/BOeo
	b+v7AR2xtmUME1BCinMP8OdJFLk+vMdd9RLcnnjcO3kYqXxw2OPoFx+c+TyUih4EAq9juoSjOeR
	zKZoSH2gYPTU9RzbJI238/7RL+qi0mG+8lbdlfUyMx0N9g7yjW1Mxks4GBvSwzXA4TA4n
X-Received: by 2002:a05:6870:3190:b0:47c:f23c:31ff with SMTP id 586e51a60fabf-50c8d17d423mr4603217fac.11.1797608660420;
        Fri, 18 Dec 2026 07:44:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm6467399fac.17.2026.12.18.07.44.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:44:19 -0800 (PST)
Message-ID: <4d8534e6-46af-44b1-8a15-39a75a9a4db9@kernel.dk>
Date: Fri, 18 Dec 2026 08:44:18 -0700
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
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Tian Xun Ng <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
 <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
 <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:02 AM, Fr?d?ric Nass wrote:
> Hi Jens,
> 
> What follows is an LLM response to your message.
> 
> On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
>> What follows below is an LLM review of the patch.
> [...]
>> The last sentence doesn't hold for block devices on current kernels.
>> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
>> generic_file_llseek_size() only takes f_lock when
>> file_seek_cur_needs_f_lock() says so:
> 
> This was true from v6.15 to v7.4-rc2, but it no longer is. The
> condition quoted in the review was the wrong way round in
> da06e3c51794, and that was fixed by
>
>   1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

Agree, problem is the for-7.5/block base is -rc2, hence it doesn't have
that commit. Not an issue once merged.

-- 
Jens Axboe
