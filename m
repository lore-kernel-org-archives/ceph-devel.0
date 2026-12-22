Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923623;
	b=3fGa3beUmNW2ICqNfdb8TTnX2aNgRB/sqQbM1MzQe2Jr3d8PrMafX+sfahUPsLVlD1fa
	 80p56nvtkHVGKLPoVktUT1YnGkOeSd9RsMzvllxPsAqnK0FD1xa8/XyZHxUHHhJtXz9VK
	 RrWDrn5MRu1bSGAHdkmQ/TwAHrDcT4Qy96ZehRk/smsfcUt6SPrs2LPYJkowr4xKFVBV5
	 lQnKweEoyYSozw5dxzujlfrD7CWnv/EPsgAnmV/te9Ge+FVOzpU5ReShwbiVAIR7Dl+18
	 zeqefi2mSfC0ViskRWV9zakA7Wz8PXmGDoU9c/h1jVZO4JXbsx1mx2f3PYLbMf38J3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
	b=rRd0H9WbdO/hLgDArIOxVrEJtdp+XSBsxybxyGxfiOPlaorrQYrMDSunhfyeHxpJbUmo
	 pE2hGNUP3/EL4pscQVJXZdt09Avr3hsoyAzWE2+jidaH+HI2g41QxFhUSOWAuYPmAhoVW
	 ReDyDozwFQcM+9OnJbmm5cgsyM5uT91+g+PoH1MUwu+ugW0B35S7oGi/sAT3MC1NKk0HC
	 b3LageJHLatCnQTwnP7p89giyITUBk0ohP7I38ZcDxkwblQUOww7w2LFp2PZD/Yg8khZq
	 AwWHnkE5l1/moK1Hs7ZSmKk+Thb80TBM4pN9yhshqV9lysmAY/AHCMC5elZ1JW74/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OhanFeW8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966B5606A334
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966B5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OhanFeW8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso4189235e9.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 23:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797923621; x=1798528421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
        b=OhanFeW8vQ8Hvnc7QGVnmeg5c1G/JQVvJumKVkvr9L9eBoiqXFNY4fjkhsi3JPT2E0
         niWOcFJKJKsyPk1RtJNKg5mEGE7PTa9Qz1ls/+Hv7sxbdPBMenhvlFWhAH82ayKF9KnJ
         iETBnMyk25mt1H3aRFLMVn6FYOl6K1+fAv5wy4UnuXymoOIaKgGou1dnT97ux8aR3JQP
         Q4wQ2N4dqF/0sJ8AwoFn7uxYbn5auYU0FNfwlyefv/B75RKNETeUPYKuJMguDUTFAhC6
         n508B3vDOVwwjPL7AknVD6hGEkVLHlGWch8jDYZMUNy3FqzPcZgk0ff0Olssqr6gGVA9
         Gjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923621; x=1798528421;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1znwhWVWqbmDjNqQusarkDR3B35DK2rSOKdQIPh21Oo=;
        b=Gp2M+wQjxAQkP5b58ex4kHZ7mbRqEUzjmjCpIIfqBo3ZVRCTNWtwS5nGTvr8Q+YST4
         hHoYFBB/MQVW5d+Q9UpzlmDCFcq+AU7PqUKxtmT78+bHr/f97/jFPSzInGK2Ad6DMaOO
         ddrJkEs2t/kcfeHiH9oPdDjBB/OLj+ahJo805UD7GvPBI8V/wucL50TP3SZU+IOvAEoL
         RusammBSBBdiwf5cHx04Tr+SG+GGBeVTIhwU0xHVx281ZeRushzsc+May32S4Ba4jTky
         p007o5MyMT3VuijgQiUXgEdAGkQnMaiZH9Qz+nWqnJF4m4wvTowqZfutUrGfCEVMqd/7
         2V5A==
X-Forwarded-Encrypted: i=1; AL+hErFd0xkmJtRYM6/RZ/z0NlqwDXaYrkAieGScS2rbO+ywMDDu9HX6X8PMM02BrdqBYKCfYkUjjV81I1Um@vger.kernel.org
X-Gm-Message-State: AB4q+uGtf3vBBQjVhS+3P9ef9XE7wXX3zV5Ros9yqB9ZHhPqoiF7OwZH
	SfkrRh1sg/Jrr+6UtwEhJnli+PflhjDGMLgFDKETX73S5RrRg5qbAkQegZSC3fdt9sk=
X-Gm-Gg: AZFdTZey11XWKNsi7HAxK6CC0YXhvURbe2PyP/St9NvAA/XMpwCmrD6eAnFSphP/Xwe
	+c70sYXo6TZFW4aAJQh8lC9stLa65pvlAuQ/49DdHLkhSV6fpQdfDU4MhJq2+Z/UWXjvDQjo+yt
	GBbot035uRFigWLeQo1dF0WHHV4L70/q0UwaDbJZZ0yQsyNfz86Fp5VakQlwf2ANrCVQv1iqjqK
	PstvWFXWd2KkiNamG7St7eIjr8tCy4m0tOQT+X4IO0hlvZGesU6087lyutVF7O6OQmo8V1cSRSd
	meucHUS/XcnuglXZc/bgbEKVJIEOlgblfRAvzhXg3ycrlDSuTj+WoM/pZlQ+B7dD+21JE0V4a5h
	wmFFh5uFt8VZcWBFWzZ5srnUQ8xs6K0fziNAxHekNiMJaW00xCxaxG9Ti8ilRn/xZ45WaSDw6bK
	bV/6ReM86mJSvxrfv4dzuduVlde0kdlqUNmHKuhVODaF7UXgn3JeVi+R48Xn0SyGtvLUpBsklQO
	GWI70BraTBqmsWVZVzBvLcWSgrpf6oUw1eNQdueg2HogG9+dS0umabhZ6xkWwR0YYnoyzNqgIX7
	biGOZ/rEde0rn8fb/Aq9M6Lxc6yYlrJL5vOV1AaXfg7aJHniDaOD81zFK+M09rUUTlc37AAkFeu
	p8DZL7tNdlqpNzO9CfArl0mtlDmTpWY48Q46meP2nnmOSrhGGmFZremy325Aslii7N6TIeAxraC
	bePJckytw=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr18119705e9.15.1797923621009;
        Mon, 21 Dec 2026 23:13:41 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm3198762a91.2.2026.12.21.23.13.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:13:40 -0800 (PST)
Message-ID: <92cc6929-1603-4935-8776-2a241a1a4ef1@clyso.com>
Date: Tue, 22 Dec 2026 08:13:33 +0100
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
Subject: Re: [PATCH v2 00/30] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks for v2.  I tested this series on top of the ceph-client testing
branch, against a cluster built from ceph main.  12/30 has a problem: a
watch doesn't follow a pool migration any more.  I replied there with
the details and a fix.

The other patches look good to me.  For all of them except 12/30,
please add:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>


Thanks,
Xiubo
