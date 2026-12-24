Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117347;
	b=Qfw8D4zkX3nIJOF1XtI4SrfrumHAlviaWWNHjzBqScbVMi1IxVbdxvmHoVyBYrwuP6Fu
	 4SGWniiu0isx+auDugRXV9TbdmnRJzZ+PZ6ox949K7SDOYmGnrnHxhb7hy+XRmR1aS1Hi
	 J2od3W3L9BQ/lyG6uMmvyM4cU+qdIZNR3/QSNv70tibg3j0Zu83fOAUqrpLJTCx2oaRWe
	 /WiRXgapnm1LmUZPgrv/90oWuredB+QrEb9mQHnDzZbhBJ+nOzQ77RQAaBWfA/JudNuS9
	 Sh4fVeTThbyq/2Pr/BgQ6RVAC6WWtO6alNsscLMwSbmmXexm6PD/Fkekf7Tn2l2Xp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f/ieAG+lnCU7IhArTOgiToeRZkoB/Tl6guusMpLaSfo=;
	b=xx5hz34yD0qT9iCqDNoJ2ecubbqzSvhac43/LUt6DupsBppKrfPkFgXe3El7Qr2myEBa
	 /7XGu1z/IxsTmKt8eXa5g4/s73r6h2Y9ZlFN23gwn8MipAaNZznmj+mwVyMbZOmZbGXbj
	 7rj902qIX6K+qgyTOJTcyJ7sLIPVlw0f621p8ID517YHYYapKBUosN8Tj50FE380TesRy
	 3NglNARg24TNT7dlGoTtgdRcsgzkujcH8QDb+7QARg6Y+pYvzt3IFYv+SIfctkvbTTMJj
	 VLQoSadFgIcun26yfhoAQf9Fu2eq1H2WNJ26Sl2c7oGBtvwvEc9E5ZJ19b0oAY0xHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="lkL1d3g/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785B7606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lkL1d3g/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso24939715e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117346; x=1798722146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/ieAG+lnCU7IhArTOgiToeRZkoB/Tl6guusMpLaSfo=;
        b=lkL1d3g/hs22qYTDD0HFrStRz1e/fMKcHfx7kdPeAdbnPmigFYaH8+w6rlTGiJ7rEH
         G3X3geOLZn+cj+tgJSeEgkbNAoEv4l/7K86DfnkC87J5BR+TeewyAGBYdnZZtUV4TzST
         QE3LO2NLCQoAQU3dlD4YU4L5dG4oho+KY6Qi82u46xcck8LyfXZ0yix5u3MyjyqxcGQh
         HHH6W/VA8zX+pbAh2+evVYpLNaOZ6/4jPE8KNSPoodKVm2Y1tK45kno6be4Nq+M9IaHI
         +WWYUnA685+lruig8cVGj21G/9U+HW9LmKDaDxwTD8Kc77X6VGwvnsJufB2U7olOEnsr
         VbNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117346; x=1798722146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/ieAG+lnCU7IhArTOgiToeRZkoB/Tl6guusMpLaSfo=;
        b=BfxamLjhMZ1MgR+DmgT2J6e+nJmQjW+O68G4Sohqerf719is93gMQLfUYVUi/2NOWH
         1hQ5KbugUmUY/u9O/HIO7qzttwC0fkazZyqNVVSO/p23qOrc27Khrf4nmfcJIa6IvrP8
         0ZDQ3TWUv59lcmvcQ9/eCQFi2MAPQyi4iFlyuSFd05EZBgBWy3cCbC2oXddYve0cLmz4
         8MUz1j9+WzHHTaGrf3NNviY6AXtnlhP5YEgqzrKui2HANe2ShQLatlKEqh8NLAxLRp2b
         TuTxMpinUbH54ZvWiDC/QNppaHE3pNlxccX4rbpzpCV6rLIxBWPiYimWA2Wf8m2ix3tu
         luwg==
X-Forwarded-Encrypted: i=1; AL+hErGsr2SjBAuAvKmkWNJ5G/r8HSZBVFshLloFxvT2nZq7sl+yQUoVWT+U9CgSc0JH0Ch56cfF1u6WVgSS@vger.kernel.org
X-Gm-Message-State: AB4q+uExKcmq96AkIpGpRT7mHdNyO4Ly8vJvbuvNRox9dHDVGCQwNeUs
	AM+yRzLj3gR/1taD4DpSdHybgOBVNgc8cTtmtzHiR3d3ZDoW5HzkT6E+k/B9nxwRZKU=
X-Gm-Gg: AZFdTZdXpgyZS8UyHOkeUmRA6FIpbV1MuM6tEJEKwsTLLc4MUvUDlBF5M41dJNIQqls
	2aL8S90AvjCdLL6IryU0UsVeT6+GbB5qGnSimmfoH4VydfsHzoSF3DsjGLi0ptoDWgt5orY8EJr
	bEwRePwh1Ji75vWkDD4sHjbcMP0fQ3xKlXKV2wgoDQIbQmfi5Rpr1uRhiVVnSDVJNhflFm9T7dD
	gtwhl3qJAHLa3lm7HlPMsE+XZxX+fA9K4SfWUgxUZcSbXNuCNrwnuNL85mA5+wmdeHrAmpMGR0Y
	gw4lWMa21QjtAowRJHVOIlVHTidZat0CrNvReeRKKv+HDWdAqtincYXOnWPPnSBeGNLRvSN5r9F
	qbDDYu+ILJK9N0I8tPojI4SxlUD4errXTnX9Cznf0bWcwGwWm/cFTbT6iNHMsS0GdsVK2gTfkR0
	PUSe2I6IJ5AUUXdjBIcdIq8EoQb1Kj6IuOhinS/6jp/YvB60i/rOCdQDDJH2iXAwm0olZK6RjRF
	Uk/RR6+nYpRdthYaSubNmg9MaDOcMhtyh/tz/Bvp7YX8cc41i/2oCXkdHBbDHm988Hewnv4zQpg
	ZDe1zZv95JUSf8V1HcHlTT/QxLROPG+LBiqCvrXOpanK4QZX4ENNzWbcMMfhAq8ZhzQafkEPVPW
	n4Z5bl5gYFlpmENjJKw7Z3d6auUbhgQZCG2N7Mt/TKHWURT5m+Q89alZCyRuEHPZ6rQlOvwGUwl
	JDyjiMntw=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr157577545e9.1.1798117345938;
        Thu, 24 Dec 2026 05:02:25 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm11596545a91.11.2026.12.24.05.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:02:23 -0800 (PST)
Message-ID: <b0f6a49c-9de9-4dda-98a0-f5cd5758768d@clyso.com>
Date: Thu, 24 Dec 2026 14:02:20 +0100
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
Subject: Re: [PATCH 0/3] ceph: clamp the MDS reply result in the async
 callbacks
To: Max Kellermann <max.kellermann@ionos.com>,
 David Laight <david.laight.linux@gmail.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261222183434.26197968@pumpkin>
 <CAKPOu+_1YsTfGH+nFFc2bw2oCMjUZ91ZLoAXEWvZD0Gm_cMY8w@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAKPOu+_1YsTfGH+nFFc2bw2oCMjUZ91ZLoAXEWvZD0Gm_cMY8w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/22/26 9:29 PM, Max Kellermann wrote:
> On Tue, Dec 22, 2026 at 7:34 PM David Laight
> <david.laight.linux@gmail.com> wrote:
>> If the value is likely to be bogus isn't it also likely to be something
>> other than a linux errno value?
>> IIRC they aren't even the same across all architectures.
> 
> True. The most common errno values are the same on all archs (those in
> errno-base.h), but some are different, e.g. ESTALE=116 on x86 and ARM,
> but is 70 on Sparc/Alpha, 151 on MIPS. Same problem with EDQUOT,
> ECANCELED, ENOTEMPTY and ENAMETOOLONG and probably countless others.
> If you try to port Ceph to completely different operating systems,
> you'll notice that the Ceph protocol embeds the layout of Linux's
> sockaddr_storage (which is not supposed to be portable).
> At least for errno, the Ceph server has src/common/freebsd_errno.cc
> and others, but some of these are incomplete, and of course they
> hardcode Linux's x86 errno numbers.
> 
> The Ceph protocol is a mess that falls apart when you leave x86 and
> ARM. (But that's a general weakness, orthogonal to my patch set.)
> 

I have test and confirmed on a 32-bit MIPS kernel against an x86 
cluster: rmdir() of a non-empty directory fails with errno 39 (EL3HLT 
there), and a read after an OSD blocklist with 108, which also never 
matches -EBLOCKLISTED in fs/ceph.  Agreed that it is orthogonal to this 
series.

Thanks,
- Xiubo

