Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506170;
	b=WxOvl74FrHaP+chBhsPLdoFone0jwT3nC2miTq9gMY0YDuCoA5qzIODxm5VR5xZlmVEH
	 Okry5rJB7QXYV/y2LIwgY9ZQSHDTO2xKd7Gm38/ixbydp+qbJCou9UXIz+5JH0nzPC9G5
	 jJ8giGjVzUUbHzKuYe1PPzg5Fmi8oikHC+KAfuxnmgUYf3fWQxatrgiaovmdfaNS2nJK+
	 sh3adrsa1c1m1Ho2kO1HCsDZ9L+owY/X1BixfUbNpTHGOeT+sFkTRyVcCYBl4Ar+PUmub
	 gPbwNFeBJazr2MQe+gywsH6iTdZxixNsxYy8vN9oQ8LNFvI0BoBkAewoUC+W+l0vM0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
	b=R+e5Ket3IvNizt7dn5VlxcFpowyZHvgo6vw0O3pIOOsK6fu7B+EBYGcPBnBybRZbp/BZ
	 IMxyPc8c5Z8/5/igCEATff4gHy8NCapa/AbnYUwtsFRzyBPGrVuVeZPVbgWw7t2lwKVyx
	 NpZB8b+RsH+Ml5R9GR95LHwhcWJwe27W5g+bu0xRqFY7V1hpMZ0tiBQdNZUARlx+oBFTC
	 ct7q8z30jCSnDAN9wockxzjrEajjl0RIEuJtNqgRYq+xuP6cf5vDFMaA4IWcxHkgKZWS4
	 fla/3KlPY/p6qrUQSUpE9Hz9hTqI1W+CR2wOLemOpiqD2rHLWBAi4BcRWANr7E1+0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DssjEnv8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F4B606A330
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 01:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F4B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DssjEnv8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566b9e2899so932543766b.0
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506169; x=1799110969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
        b=DssjEnv8RSzZZPATOVOgiaHNV1kx9w5FsP9O8ODkPsFvzlyDW1UknszTvqi94XT+K9
         nrG599veBWNvNcpBCIAXGRdAyOtMkidZZ4xnqNz4PPxPTsxq5gzV83zEBjE1fLb72wZ0
         nCxYwjf14GiGFWgawC6E5US/4y/LejEQuJrPHf6m/u0iyU8CPrO++hc7e8aqyZYQIhnt
         K/EMIFEIlVgGW6TojNXMTi4RPDk3bHnJwcVGNQlxp3aodTqIjx361Q9wyr+KWhQ+xclq
         WUr6on4zdJ2k3qHka6IMREoGa+sBsfwaZHUp73VAzMRfSpIJjoncgKgetjYspKqmS+nA
         NWiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506169; x=1799110969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
        b=Ade5Gej3u+Cx0ZNTSWFGhQlEpmMf/k46PpLHeBMj+GoYioJ2/U+NyrcSE45UTzbrF0
         tvtdNHAYCvf9WzkRy1w10aCJ2BsfWt/Coh9LBuRaLPY8sfKER3eHIC2Gebv1VUCSmkG8
         gMLyqaKPAE/45D0TR1hQFraQsAjthW4O+mh6+dO6jIHIHcoffOlYLv6sAPFbQ65Xe8x6
         8B/HN7+IRnFnxV9ri5T95y4UuaO1YF0CBB4bN/znvvuE43+ZMJAlaL6uoW3v9y+dYjBZ
         aYJSfVxl7NSma0Px6PnuNCN/UaqCu/slFKU43/79dneb6kV9ZFslLaXo2fbkJXf3Rlvv
         pLtQ==
X-Gm-Message-State: AB4q+uGdMzxii8ibWpsWt1dgyxiR4IKUwUFCnDFubom4dkCoS9RG4hi6
	C+71yQAr6YYXa1/ruwqqeJBhcToiUo0dYL6+ShGaV+gbIrX/UkhsAyUmYzgjY+njo5k=
X-Gm-Gg: AZFdTZeMLkUq2vWqxw4ufSMOJckvc4tRivuVLjSN2l/acLUO7vYRnoLE+gX3pMfabSx
	VWDXa8pt9tjPGYu41TbL4UVheOul7KrmsXcInijOZlfByTWsTR/DROteOYoskaUKMItCOl55LGB
	0CobvVj/QCpLP2zAw7WHqXgWI3sIKobw+R7eG16fUARVqE0FYoU7TNjbw3lVGkrvEM/yuwXPYJ0
	jhOzbUBUDhSbvicLY0jF6aafrje9SNnd7lCy6iotB9ShTyC3wS6Usm8XjIulcRl1iKwHxZyqoz8
	Vt+lWSfZuZiiJTmZKBqJNhIhxxTE/IvPZJEtbEabDUfq8o6CJNytNCDr+BbiCELy/Kb2+Iv30Qx
	mopD01xlpyv0JSVMpCJZErdKs+GG/eS4t0R2VfDUYPtKwmH2xBn4dtv1NlD9k+bojGqEV5A5oe/
	7I1H+JHnr26BcksyW6MOrcPpfYieyOODsRZL1MUZcMkAKI7wgNtbDw+GctQCvqomh6gFdnFN4kC
	GQ/HA+krxZUSFAYKxbZuCrqdkfk7ss6pJIXX80paX22waELf5ykZtVLQaLmC81KKKLJGMdoIVlf
	L8p7LFc+1EUusiDKvOKQNZH/f1DEMptK5tIzWYkbdA2nJhnr2BrZVfQD6OtQgnH6wQQY7VXC/k+
	9dQDxY4lFr4UkTYaGXhWbupCNxmuTjDwoVD2I/twEPjd6eHXh/1GlbKg7SI9rJv+CEN8WNDYIEV
	4hvqe8
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1225905166b.33.1798506168957;
        Mon, 28 Dec 2026 17:02:48 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm20940211b3a.19.2026.12.28.17.02.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:02:48 -0800 (PST)
Message-ID: <dfcc3718-8fa0-4c48-9817-6776417f3618@clyso.com>
Date: Tue, 29 Dec 2026 02:02:44 +0100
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
Subject: Re: [PATCH v2 2/2] ceph: preserve writeback error on cap flush error
 in ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
 <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for your patch.

On Fri, 25 Dec 2026 11:30:34 +0800, Daolong Zhang wrote:
 > -	if (err < 0)
 > +	if (err < 0 && !ret)
 >  		ret = err;

This is still needed on top of Andrew Morton's 0d669be7d23a ("ceph:
preserve data writeback errors in fsync()").  With the data pool over
its quota and a signal interrupting the wait for the cap flush, fsync()
returns:

                     without this patch             with this patch
   SA_RESTART        0                              -ENOSPC
   no SA_RESTART     -EINTR, then 0 when retried    -ENOSPC

Without a writeback error the results are the same as before.

Applied to the testing branch as is, no need to resend.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
