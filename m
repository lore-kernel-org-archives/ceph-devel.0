Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338746;
	b=Ut64v8/wVCI24kH1NJpPTrXoVSOt+6lNa3dS0aC4eCiJb9V/LWz6Ms9IjCRXz1g59zWt
	 Hg8PWv/JVnR0YpFBdWaSN7K4G9iuKNzZK4KqP5U1xpP4213D0UPR3yQ69Fkb6cEJmSj4Q
	 yJDGxjakaEAmbK4229JqMmzeQ3oeJ6wuqKUgxHumNJkG8IO6JBupUFsGfOhQlVvaDQ+Tq
	 sHf+tcZxzTAHCIgO5yogZMpQqQ6Z2NGJg7Xg+uPMxCodoSDK+e8PvUYDoimzbvqFKM4/+
	 k3lyElZlBP0go2jxq63N7Kur8sqlPblOd9lSY/8QME0oiAecoE80+KK2RVNjrjweyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
	b=mcavghBsDdYEeNSvNHTxut/qZQax+Q+qBzLkv2yGp7TyQvXn/90tkfpxuMjCG7imDbFd
	 +6rCbOsEgYlEieq43EUMb15IFEsqbJdbhsK7xGmZbty7Me8Vrl+GXNBLDnFPV8USUCbgw
	 z5IiBxxW3SpHgiIU1YwaGxbx9TNJtBbth41NdGC5PUoncBNtnFiAN9EF2FVuVeMAuLXEL
	 kUCqdtoepIABNQCNK+qb2A/36uzxbTFtC77xJLpuqdIWiGpxtDC5G6TpcZGrqqPlNaQ8f
	 Qirdvf/6Dg9ps7zV0W9JW1ZNQ/zcMYL8JAggdsHteqHf4NoM5Z59ks7A7mnVc3fqtLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OZAswz2C;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082E7606A324
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 12:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082E7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OZAswz2C
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso673166a12.1
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 04:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797338744; x=1797943544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=OZAswz2Ch59yOQM6sP4bf/RZsRd4UvCFDQdQ3+Ed6NovKfYWW4SFM1Yi8KqwFcizq+
         0L4RsnaO2ScPmyQAD4nLddAXrn9WZeGGTZ/aYEjh2mgx3LHarBEX1Dqp5zaz2i0Zxec3
         qwJ+vqd9JHIoIT8kcoOvaagvmqNPBce5pjowerFbqj76MPf3iY4vaGBIjOuMHLCydTUh
         IG+PecMmqpwm34OJ5bIaVV+3PKEm0sMY55HHXSKzDtfoWmRoFsqPNmELojlGFwK5axpb
         TDaYZ1U0AYSRsvoJsjNmVbuP7iZiCi02BLjUqsx8UZEtFa85lJjxLuNOeMxWIVucakh0
         dejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338744; x=1797943544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=k1FfN7C7sssQ00Twq8Udgw9zE0SdUKca01KT1jPUbc4aMO6omTbGfcWdbknivVmyCH
         lvJxqpxpxC8mDaR0tcYpD6H/6FajocaD10451iceC+ElH2evDj7YYt6EzyAwc3CjFThi
         gl9bIVShiCpJURtSWID0GPf1tQzi37fBTerXCPqkkW41LFutwT1rOlH2lEbIkJr+O3ds
         uRpvFKOuE0+CaCegRBW65ah+vPdhcThc9ll3ju2PbBlEldr995GwaUPksF3bRuAno4aN
         P9oeCmVMFvy8ob90px5FXpL45NB0/DqQ1VLerxzuXd5FTswLyTAO7nFo5UKuo4B7LsPr
         +VBw==
X-Forwarded-Encrypted: i=1; AL+hErEtgtk/r/LjAhTxkN+zj3toDaPq50w1i+6AZijXsh3qvhUvY9GwbazCw11MLJYJSMQp+dzevtUDappI@vger.kernel.org
X-Gm-Message-State: AB4q+uFVchEobWvjC+L6Ew2BK/0NCWYW7wV2hMt6+vjfLBky+7gTs1tV
	h6eS2u/5jmB2br+L+cMj//W13l92qK6bBk5Qt/RilAfO4zcvnl68z8X1rgbuAsMJIVY=
X-Gm-Gg: AZFdTZfbOTR3P2wIE1t2guJDyrlXcDgNYCILra0PnYbWp+1ZzEMblZwLUfjStuHIVZg
	sGis+V2cyxWGORi846DKmV6/4GqVbhhrRqxY8yzDBlHSZt99F9OKh8U6Rdf3dLC1b0DikuwdQ68
	iNkwMfrTqdYjfBqsiY/tkL5dkJhIX8XEzmWSHCtUnoRmey7dE1UisevG6l6FphdH7KnlmFu0F9D
	hm6rwDez3MhLpkvaS/pBTXFLgQBS3gzPUuLsMLB8NcNdT3YWZy0zH6js2wjYHMtkFEJjHSf0LSE
	YhHnti28Hqp/I+cgR02TcPc/TmOhMjanCiHQdrrzk9trLZpU45LOzqIdpu1g5gTB/n+/xgnPaef
	d4/LupV/Blw5vOob5pK8+VmZP2p1RwY9NAGpBFDzw9GzPUm7VvzmGPAPCh82py2QnjW/lyvMLFf
	b88r+O59R3YE+ZbTOIdr1FNU2nfmxwM0ARqiW4dHRrQqSxO+eQD5+vxIA3neVGmRXK/ADiaGsH4
	e3TYjD+A22fSOPymHMTlBvyLd6FpZNHKWQjVSM5Lpm7UBAxiITM6WQS+QbObLWwbYPjmHBAdP7j
	rSwVdY3HUnNx6ucb2yX3+HcAhUg+jzgXgKEg9GgiIv54WXIYaD+QOKQfBut8OMfDy+YSz/mgQaD
	1CfHLAhjHo9NEXyYzjW2qX/Xd/KFUggVm2W7cELzmPICxVEUEn4ULqorm6rnzT2rx7HNAdvxNoQ
	jiBeXT2JI=
X-Received: by 2002:a05:6402:2b91:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6c3c72294d2mr5659362a12.37.1797338744112;
        Tue, 15 Dec 2026 04:45:44 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm3713480a91.3.2026.12.15.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:45:43 -0800 (PST)
Message-ID: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
Date: Tue, 15 Dec 2026 13:45:34 +0100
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
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
 <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
 <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On 12/15/26 12:23 PM, Aditya Merchant wrote:
> Hi Xiubo,
> 
> Thanks for testing this on CephFS and RBD. Holding the requests open
> so you could see the pages in /proc/allocinfo was especially helpful.
> 
>> You could drop it in the same patch, but I am fine either way.
> 
> Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
> from patch 1 and carry your Reviewed-by and Tested-by on both patches.
> 

Yeah, since the sashiko-bot also reported it as a warning. To be safe 
it's better to send a V2  to address this.

Thanks
- Xiubo

> Thanks,
> Aditya

