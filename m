Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608604;
	b=GrjCPGBvmfl5Dr7viK3Ky+CUlAruMU6VkKUCtHbhM2HpjeKTJFMY61DFOwo2tu6XkyeS
	 8Iem7r/MfAw1mkvyNFbF7h1em6W94dedb2lE77TROL56KznIwT5wzNS+4FKwxz7mJvQfl
	 yiWPLmstwDW+U/fAJLWHMzDj6K2WSsrhKU8EXSietfvG2Z2cPry77F4AOZPpbiZ8Opq9Z
	 EvvMtpkmyNpHdsOriqgNY9IFtJV3mPoeSXnTbW9hiMJ8c+VA8VJF9iMVerkLt7B3wNCUz
	 G2pqisgb2C0iICG61cL2aIKtkFMlitifPUo73yPhGJiUZFnx5v80UcgxNN8/37GfaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
	b=KWt42O5cRfzOpXn3m0Fg8qFqX3Yt/Za8+m7S7Z1Az4LHcdPaJm/xgGiM0EIG2IuqbSZe
	 7ansbHDR2dW8opEEryfthLxbjvmsMuGEqtKBtE7Civ8ChnkfphyM8WCFZLGjh3BbVF9ks
	 runaN9M09Kzp7wRxB2PJU9VgbzQgPDqeg8QCWPOZ8dE7GRdzEISyNfze+0P15kLgmND64
	 jIlcrbTccrTjMVX8E5gSTpAjCxDBnXcqvJsua5jJZGJjIXfYf+JTWUIwKAKFN5uTLuyqk
	 GTU9VA3QkMQ8RWYvApJBuFbRp9AP4ue4gTFGchaDQIbFemk6qU7smr/g7CYUILt+xcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BCNmTf4O;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E8A606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BCNmTf4O
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-580417d2c44so1235317b6e.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608603; x=1798213403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=BCNmTf4OraIgcb73DmI7w5fhaMnQhHN9uvhfZHpkQRyoMKABC0LSE9kT/e7i0utyD9
         gyn+jXJ24Le8+NcCupUw1qBlVK8nhcugClGCb2mFLVv41H5Ldr3Ax755Gz8+VXrGChlz
         DyJcZ7b9SKN05psJ69BuQP1Hhw4UUBI5v5gxNgSZJTn85HqOA/LAzLmhhjb37NL+91AE
         8Js/Fkw3DwG50023TxwwFc4e58l9Z2JH1BkyZRKin3Tw07CRmxpJ0p9+g4gUpiiyP3K6
         d4E64VRa3tFVAeKa82fsL8E2xcUqWsR3Oc4njXzUR4NXygVx66tFJ6strTNtB9hBRe40
         WOxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608603; x=1798213403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=Hi4WufPI4y9b11bEc9So/f/svlbwCZ1EZ34nEEa6cHcA8nthRkMQTAzeU2AXKICdac
         VW3EwlbgdyU621z1tUqANTDGYqt/tkZqgsrdMbFrqQw60cUYgQY5HGZ4araRd0kVF5+p
         fn7dmQb1oWFQaSqQZStfWwKxi7vhjo0dYDz9VYZ26iRekrY5TC76at+sY8wnDe/p8X6N
         yRZZlwHNm7x3kdOD173et/kkL2ZQeWzPjD0pk3jA9CC8kl+ted9BkOLjy7AjhIIJlL3+
         GW6a6W5ohgRbuXIeyWpZHL/V43exjx094xApUaVautIG3CTlxhjy9GBudOwW56WF6k21
         jIFw==
X-Forwarded-Encrypted: i=1; AL+hErHoBgfEfkMyqRrgD2IdC0s4GvAuvyjJYo7h58M59aYGfoP1Y1Q7qTZijxlxgNgKG0n9NhlmWJ91rDmr@vger.kernel.org
X-Gm-Message-State: AB4q+uG0ij9hA2yjurB0BU7zXt11ogNccuR0+55vOGsBujamnkQPhPpm
	N8J4hFLB8FhZrnhy/isKWtgVUBXNyuUX24A+63BKxoLJheAnVZ1846ydMeoWjUgukXU=
X-Gm-Gg: AZFdTZcWsP1D8KJkkpuSDNxpBpvQCb6LstD3vb/M6Zo3Au21+sBltbmL1HwrduhOctf
	XLMaWnjw2n81GwEvGNTRBWuYJgse2mKjxsz37RcYrFsJI6CVm49tf71GqGHy5Apmz/wRyGsVEDy
	NaQ+v+9TbGnZjL63bAZ7971iQ8a/NiDimL5s6rDG7MkZgesnwlZGWvt1FQLqc7ZaOuvdR28B4Qg
	uxwEXg1x78uiz1qQsy10CI01ejRoGwQfZOwJTqJwzhcJHFbch96qvmm13DlDFSrzfByIvPPFoVw
	ntzcfAvonGOL/VZBkiBwLYRdJQ1DiHWS599f42ikkLpTeZX6FXieeSBbJs21f52NMgGeZkeGQQK
	fJbgWtkH4+T/EANPxK2nPLwXNzTFf0kmZKBaCLhoEA3ZTOIGOjhS2n70Qxu9HppQj8Bnr+y/oiG
	A5w9q8Rn6yPyJXHSXYKn/x6Mi0fUeYnz1SqdRYrCNRtTgBcNUQoHvaZFZlYgKpHRhFhq+PrwN81
	dukR6SURIiJWxfvh150LZcOHVQy0ZLijx9kx8o9op6wANyExUghZ2fMRtocmr9Z+DHIiDmcmSx0
	4Dsnw40UiAnxGI6WXM4dl0+yqs5nm31Kpsq96kMS/HBBxVR8NxJy1Kn9Qk/zyUMK51iEc43adAP
	6nqHkWuzUfjDJXV1NqwVyRYpn2eLkpXwF3q++UqILcQkTEAIIW95CcxDzQod3ip8JsKrv
X-Received: by 2002:a05:6808:3082:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5827266c0e5mr3780226b6e.13.1797608603532;
        Fri, 18 Dec 2026 07:43:23 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm8732886b6e.7.2026.12.18.07.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:43:22 -0800 (PST)
Message-ID: <bb4e86fb-4c78-4087-a6a7-915e0c44f1cc@kernel.dk>
Date: Fri, 18 Dec 2026 08:43:20 -0700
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
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>,
 Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218150519.74965-1-frederic.nass@clyso.com>
 <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
 <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:35 AM, Fr?d?ric Nass wrote:
> On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
>> According to Documentation/process/handling-regressions.rst, Closes:
>> is preferred over Link: for a regression report that the patch resolves
>> completely (though regzbot currently treats both equivalently).
> 
> You are right, that one should have been a second Closes:. Thanks for
> the review.
> 
> Jens, if you take this version, could you change that Link: to Closes:
> when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Done, and I also axed whatever LLM blurb you had at the end, please stop
adding that, it's useless noise.

-- 
Jens Axboe
