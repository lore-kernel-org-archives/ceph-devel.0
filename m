Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466437;
	b=ymRPa1yvKOBOM90FopR/lAkVStjKS6KbP4DScSMDqbU566Za+HIPBWKHVIrgnw7Jf14U
	 8QfPzZ2aOPK7bXWlyxW6C0j0UpBUMX5liBJsqcYFARQYvbAhAxrCPOA5Lj98K+kocOD59
	 lTG3nN5Zaz6l+JqkyLeIMlG2SvhNI0sftucVd8HSvxbXS3U0EMo/vVvbBgj1mlOxEtw+k
	 o5w7a4c7Su+/G6nBUQEXs9KG0G1AusROvwACt8lJs+b2MYyNzbLyhJU54DHNVdA06NXws
	 a6XIZ72kZq92S1AP4hZTTaG+L4HyGmOC6r9oZbDLxjrO/d07YVd4LZ5grSWDeKgaFdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
	b=gw8Z5ABjaN50Xr0gpBv2toYZwo49BIvr1DKvV+ZLldtb022sAyW63rX4gFTFkSBft+bN
	 ARuULe+Nhq1uu4m9K1PwynH7haWPBs0Tku9gexFeUHMy/WAJztIUN5Zv6TQ4dMN6szKpw
	 bEhH6ddo8xahroPeZkajM+Q/eH1wpLhJbzeGu7+msTcITUuLpszfkRvs1bbNrAgI9DHn+
	 68xc++o21oxSPAi4v5CPD+zrKH1zlgJBUVKQvFlnLB2ouVCe/+XvBJG4ygTARp9GZqaL6
	 vo/LhtDqmeVmb2nd1LsOW8lcgkOi0cd91zWjKtA3C9Qfps8BL78AiX3/vdczzco0Giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TW2HkxFW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9533A606A320
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9533A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TW2HkxFW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1606535e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797466435; x=1798071235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
        b=TW2HkxFW8SYQ//pIFziXojau8Y/9ZZPrWg5qD/r9qrvIIy+O4/auL5X591DgOTq3Nd
         Clo4jNAC0ovJGVzX6kbXFqN1V8BXB2nbhbcMy3lALA+gmg6c3ObbJaV5F4y1fHT78O6J
         i+MknuNBhJSpc/OjMd7eN2ulFNWKBQUelYRJu65+3vhKy47OmcRGqgzQrFBDtwyqVCCa
         cDI5K99st2/2B+061YeUCA4yLg4vbaRvRAqZrf7cC/YXE/eH5LoR64wHbZhJRMrfG0/R
         ReDq/GtFLAYqc1N6sjCm/wCSCiWUhp44wPc52EdXjuCYeKvycT31iVnT96TFnnOo4E5f
         YUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466435; x=1798071235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
        b=FwEw3P2O8vS6ZfrruEOeuY8GgIDpgCvl2FQQD9NfCW3dr0yljW8BRCatziEkDcHwSA
         XE0HsZhhc9T7FPfIS9jDSPWsvPOgWvCRHRt1KE12Nf2rskm6+x36jYvNTsd0KcbYAlt1
         W/lUc7U2rbfzCTJ8hy9HPtjOJ6rdgwIBqGUDUOOIqLVvKVNgr0/NxIftpClAS3EK4Uqb
         ajO6Qg7BD7iupBQm4G5YYr6xQhiybvojT8bhFL0Aq4efyXc/AKLXsnhx5Yz/JNwuP39q
         HxSB0f6lMqc8xkcGGH49gs9hkgxPxMd/C0zCTPN9Yx3SrkiFmC2L55gu66CtbMHl5kyG
         yLGw==
X-Forwarded-Encrypted: i=1; AL+hErFhRXuLzN5j0k/rD3R+jJTA3P/DaTOhVEuuwXLEc9WJ5mo5FdMqaUh7rf3/bDKfrfzL+4SWT/qk2l1p@vger.kernel.org
X-Gm-Message-State: AB4q+uFdfEQ6Myk9G72sbZbxRRO8kS8BG7lSsuzMEQU0x7qGEAYR5AMF
	QVSOSC+UsoDK1w8JxK2g59cFh/knkJGulxHS+69auelxzpa/7Sv5cw0H1bqlrIuauAE=
X-Gm-Gg: AZFdTZdYTAtUTWKFg4canoyjCtishlE45JSmDqqgQUIasj2HnH+/Vp07PtxtppzPNLp
	204/bSO9r2TOs295UhyHsZxlwXElZ7BiAoFWWKrhxY1RWnDEo3MOzRUvUgkG9vw/ijcWbaHt1m3
	+nR2VTtoQmq/4bIETCQpzy7jradrOFXWkv+1zk41ngtoZigJwn+IVPb35MdMIi5IXqPLQc/z1S9
	YFHyrpQdjEoVsnYvneFJcM4YjZlSdIXDKnBIxgAlEZe9uq5rLM8vuSl/D1fH3R666o/fy2/e5WE
	h1+Sz9LAeCoIyW/TYXIx6ArZYP66fqDBydao+DTT/26UTs6RRyM4ZB3yw1DDcVpdw1shQ2t1Tqc
	V/dsF4I3p2T7AB513CIZr5v4T51nAa9uEZ1y5hceQpFo6ztOJ62AsYVbJobNN3zhEJFcGectrnA
	expCOmWrqPX74eU6nDG8W6lHLsw5zMrbW07yv2NANfbsJekaiKlavlrGcJACUChQFMmQyHSbXFE
	WZbifnUD9QiZcOuFx1DQgZQ+5jncMACNEJeHrpyysy0WcNNyiG1Wrl+xpr7rh9fGWvDjVhvNO6z
	xZz+HVWIVV63k82eeetxawBnuRyn88zdDJRPMpeQps5grut4iAJeKceR3zqAQNfnkZMRfg7BLZP
	q9pbxYJ2zxVdmOVbIdn52tMIyGjaoIMMKt6rxk0rJlcEvynlq05WZbmWWZQypPYvhNUK56TWC/b
	K91gEr3+U=
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr26792245e9.1.1797466434827;
        Wed, 16 Dec 2026 16:13:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm37007a91.16.2026.12.16.16.13.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:13:53 -0800 (PST)
Message-ID: <2cb89710-4977-42d2-9ed0-02b203dc62a2@clyso.com>
Date: Thu, 17 Dec 2026 01:13:45 +0100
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
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in
 ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>, Xiubo Li <xiubli@kernel.org>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
 <20261214110600.3744103-2-max.kellermann@ionos.com>
 <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
 <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Max,

On 12/16/26 4:51 PM, Max Kellermann wrote:
> On Mon, Dec 14, 2026 at 2:22 PM Xiubo Li <xiubli@kernel.org> wrote:
>> Two things, though:
> 
> Both things here are older pre-existing bugs, and while fixing these,
> I found many more old Ceph bugs, turning my simple bug fix into a
> rather large project. My stgit stack is at 15 patches now. Sigh.
> 

I also found that many new issues found are not introduced by the 
patches themselves, in this case I suggest to sent a new series to fix 
them. Else we will need to update the series again and again without ending.

Thanks
-Xiubo

> Will post v3 soon.
> 

