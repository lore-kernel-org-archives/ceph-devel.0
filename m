Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541974;
	b=JKps9nyC6f0OMdkk9i5BT4PcItjvqE3DNUlygzxdqLtM1E4eaW/xVSp1atrS9VfuP2Ac
	 yiCz/PljVFSx+klOhiRg2lXf3yZFcUDqakQ/UYfFwqiZ0lvieMjAiw50FoLpkQeQ4l9Nn
	 0P8tmhZSZRFp5dIBOkLuRb91kPrbrlZfdfIq+IbQ06D2sLL38D6sByKkjWZL/efJ6ujTH
	 JSJqNrzjkIXzW2Qqld0Iotwt6BxlK+EhOAO2lqovaAoHnM9guj71iqKJW4m975x9qoYMy
	 9zBNPcPKpNk6jFfKF58X5+9Oj8qsU2sfKlOQQGTapGHXNmQmhh9gL0amtm34y+vdZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
	b=zBp338iLXUHFspp84EFAIa6WHY3SLphKkZJtcqcNPRLmxMVLl17vRcf2uktUk6myc31S
	 HsTpQPS+Z3/NE9dZQdxHJayucCoo3XSRwATaKZDZmFntXbJlS2FcfmqWSjmZF/Nj4IqRA
	 Q2uBfXSM6vfxbP3+ornTqiy7owDmYP+TXsg31X5CmTDRnkfaM40/z60vQN9Qsx4tFKilW
	 vuQKJoGCfdz5BT6Ln1CUi8Hjh/6vq+TgQqshvv58eSg86/Ltwak0NNk68jYoR1PMShG1t
	 Y383NEtufTZQnXElTsyUlHX7oad8xCqKMnL3G/aLw9rVmgZS8vD8VlrPARZDmN/5lRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Irl2E3oM;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57F8606A31F
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 10:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Irl2E3oM
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso57328715e9.0
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 02:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798541972; x=1799146772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
        b=Irl2E3oMkIrwRT3U7Pk2ebCJxqHxmthu14b8sWgU1DDcjQg1hiebJA75XMJ71MYa20
         p9vQKyl9nWTklCAjWV3wTmu8kOSfqCOkkv7QldogYIHiD2P4QfkLypSqT/ZMcNFs3jxQ
         R77268LG28vYLG7v4rdGrVCSlcs5tF5BZEwtbyXQHtMnTBQGw7bYXzb8V2HiHj28dkxd
         PWLqX1bErIzPduHY63cY20ZWyJBTnT/LpnN4tE+Bov5hAR53lUyAFKaHnjBPwYMNfvOC
         X2quc5YXZhFN18Hf1mhA24Y+JRmMUYOpylNa376dWol2tNXBeivBwSJTOgaTqnW+pF3g
         wUWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541972; x=1799146772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
        b=hUZrSZSh/7fYhVuPpBwgZs+6qPQDJb+Fss7uyn2eWgo9+7izUKsSvDn2TOUqWWqztF
         q8RAJ4wXi4QJEPjhDhA3gvdUB/WnkdcaElGfxNK6nSJx9p7LXntrj8jDIqbtTMcGfJwA
         PAUHESww4vhUB+zMGs7EYOtgb8jx6rQ+OzNWraBx8cRF/JzmRivTZdws2I/L0cbQpOPw
         MilTSCX5C8CR2iZCGqkShBiFAtNkwhW34kgFly+913730scDXADy9DiMkpM5w7x1D7LV
         RNGe4MjNbkKOLvkHkcC9H+ErO6aUIjWU3DH3tFGWC0mNvpOCwEtlDsFys2HH2iMYnlyi
         C1+g==
X-Forwarded-Encrypted: i=1; AL+hErEzuAdB5RrGViPEnFANfR0kOx36sdVYB5GIZjaRK0h3jF7swJQkUOAJLx8OUy8vcJN3treGKvbnRpNk@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Sn2SZT3g0bHxwUdQsMdBnYQMxl6UDN4rfIFWEuf3dlV9vVbk
	ohAYJ2ADxz3Mgrx92wKNuO6w+Dh25LS/J7uFIK9RALqJ4M4VK9C50aGumGIF4P1gbUM=
X-Gm-Gg: AZFdTZfeoDiiP4AykhnhqlzqRVN9bIK33pDPzcj2/4srfgMuBmFNIsQeHlBOCidjOT2
	ZS3wTWn7G2RAXpL5Izyx8Xc2kR3lYzOd8n5/6mOd025KOJJMjuz+3zwJP7KOPidXfJ11ye/s4b/
	9ulnnxj2U9iLjC/ETjUmlE890/X0y8uixjs0+YGp6Dvlgjr18ebdynyRcqV/ZDI0lia11aYVQqh
	RA3oVEfytn5KsbfZjgdeFai7obn+0aXhUJF9GqFwaRiurZSqgCtBvlXCzHG9RMaGF+ePMy33GGh
	dgW3tZ542KYwkZSBFOmxYK2o0Vly5tLyAkWBjtxTH6/aRerL6iVYkFSAJoT4g8ctEG9tUBlrwVv
	tYe9kfiiR1mPTAVOnDL23N48JKxFKhRfkchSVshzjiO2ZYOs1aqbZPqwNDgxlxe7V4y8veglday
	9uDRet0J17wctI0JcJkTciAqnjxwhdTqEjXmGAgyzFjO5Qx44he3IuieExxZE9WJj8ZpDNiq9bv
	H4W4NP4PA37LS+JcLAQDiw46PEB4w23lSYphrJ4tIyWbujAb4o6GmF1AFcl8l4vxmmB409IKZNQ
	kpcLdMp8q6Gh7szUh8Qszzz7HRFJlK/PQ5ejwhqJDG5EbHREIUcj5W2xQDF63c/tWvh5Pp9QOpj
	Fml3uwzSvvIemgxAAQhbMMJAIGlZLdsL/bnGBb+5kkbR10v06tc0e1KKoih3ThuD2TL04UBiFh2
	hRpcms
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr317343605e9.9.1798541972183;
        Tue, 29 Dec 2026 02:59:32 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm53322705a91.10.2026.12.29.02.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:59:31 -0800 (PST)
Message-ID: <43c55ec6-3773-4316-a4fd-3b3bf95ec4f1@clyso.com>
Date: Tue, 29 Dec 2026 11:59:20 +0100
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
Subject: Re: [PATCH v5 0/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v5. I applied it to current testing (a4e6d643554f) and ran my v3
and v4 tests again, plus a few new ones, on a KASAN + lockdep kernel. All the
problems I reported for v4 are fixed, and I found no new ones.

Patch 2 has a small conflict with commit 75dbb685f4e8 ("libceph: fix
potential use-after-free on linger ping and resends") in linger_ping_cb() and
send_linger_ping(). I kept lreq->ping_sent from testing and put your abort_err
check in send_linger_ping() before it is set.

For the series:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
