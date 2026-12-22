Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937560;
	b=OT7Hq8P4PbC8OD+6+ZE9ND00BtibyfXuSo8u1LBv+0Y7R8g+HnCINwbcEZH0zt+zmirH
	 6i+TTAKC9B0STbgtZRwn6w7lYlyy52bX3C1OxqPGWpJA8DIAYAcd717zuMmzgiMdHgZCF
	 62n8/JCXR6Emo3fgCA/YV46v+7LMpULuBKs48mJ4eLYPXw+cqxJOCWBYrJe+ECPXouBYJ
	 WF3Ap83XhzOAKOonbiXJ2Q5kS1Qd20h3smTE8fxsEt6sRCLI/XbjQsNCMpofL6laHztML
	 /eRyH1m4lsrebXsD73n4X8Cs4mffHY7Vz+uAMUwppm9u7GR34+Ps+wgn1GCDexMSYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5d1oC+aZqEkHhoyPOPYsraezXufpKwlPTMrNeJyTyyE=;
	b=Xqwsq23N8rFRx3HOQA9ISvS+BYF8btZjx6qwBKh1xZh8dXEgvvZNC3Sod7WYn+PmL4+7
	 Xz2SLn++FZweYJkhvaB476d77oslkxuVKeCFGrI8JRlTcweRGCKW7LCmhSKH+4Bqv6GB2
	 OZOV4m2YXFh6U/IN9soPAWCLD5QvSw+PnY12V6INMPyItAuC2gU0NeBfAI3sKid4ySAwX
	 /sRfRPZ7QxIlhbwL8gmK5GEeUE300IEVoMWgLLLfMWrCZi9PVLFw+o9S1d5fJCIpvTsrr
	 FbFql8s+pmA4ONCVsWZQdfvO7tXXzZCEcUHcUCz9Hu15ShUh7eJoo7D0jambLtBIz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="T2B9yS/p";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C42C606A333
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C42C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=T2B9yS/p
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso367411f8f.2
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797937558; x=1798542358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5d1oC+aZqEkHhoyPOPYsraezXufpKwlPTMrNeJyTyyE=;
        b=T2B9yS/pPoHd0ly2YckSbPSssGBzOqmRH76M4C5JbApLXRLB77X1f9VxIveoPEsuMQ
         fxbbI5zjmkmM0jdmAHcMVWJNJE2DqM9G/ZY777RHcH18DE0KSvNBeeY3BGF+hR/bWRoW
         A2875s9eW+JmIHD7lOMwNOkXJElUwIWqRsP3KNcPVWxX3jya+MHBbsiis36WwAK0nYPK
         CQ2eQWDP1nSYE6soUa6KO3O5sbLYAqTb50oxkG59/KxuXwPeZSWnUFgQGqXdsc1lYkTr
         gDGGT/319yUqr+fv8zb9ypGjaS043BSzJI86Q7yoO7EeUushgVERksAriMNASly5oOd8
         3n8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937558; x=1798542358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5d1oC+aZqEkHhoyPOPYsraezXufpKwlPTMrNeJyTyyE=;
        b=zzTwI/5qAUy7YgbX+33EpS0EAmfCu8dD3n2mqWsnqCWgxnOuCBfWVxPSYz6sNqMXQ/
         yq9CSw98oT7a+AXVVk+XEcPNuQZ6vC0zb/4yOmdXOAgvlfNG3FcwfRcfNPLxcZ4bB7qe
         0ZC1VkUkvc+6BhV0lz89WR/Vel1A0wQsIhhN2nrqs9c/rhrdQuEhQh1EnGsn4ISesoEK
         QonXLl0Oc9uMiRPa+X/hiGE1siL4nthHS1A/NgvXRsjlHTElMir5Xchs3CmvwoSOTRIe
         NQj4vYOPLdVYKY54uflg+d2tf5TZQZJJJ18VzvTntc7JdATefsu595XvNuoNgDO2xSLC
         3HYA==
X-Forwarded-Encrypted: i=1; AL+hErE4re4RJ/HEcsmpsl/+JsLpZIBESuNoTvnXCHSjyBpNsLJexuTMMqo6iM0sVLG/Mal0WCeZKsLmoPra@vger.kernel.org
X-Gm-Message-State: AB4q+uFELwScWo2/xQSJUcJGdPGLwMAMuQxhrb+XiM9mKyFRhYsptdOV
	xVecmNdsKXogx3wWkoHo4R3jbHI5VnNqrwQmT55/DzqVNHo7R9Kk/Lj+NuNutTBma8fGQlxHm7f
	ZsJ5ZLpI=
X-Gm-Gg: AZFdTZcAxzxGBksrbDwfqWHNAENRy9hk43ivbnsgqAUb2PLPZ1MAHbR3zD8gOq+0y80
	MrZ+hg0EwEZ27Pe9O7n48zjHwyJ4UB/YSzXS8cxIZWRLrVKv3BvQnRu4a2p/AtqkWTNHfE6aB5X
	jK1in7VvXDcmR2iwJHOJ7QSvVX+7hnG2ePLaG30fcsXhRi1lQSuUR7qZGzwDhD6E+yoXlBKrLmz
	nY2dsEzmKhgPsTCsC7fV4YHnSgDFhY32gGolAX9t0ecoWbEkyt5556VDAa7XTTgcAbnjKAq4+g1
	PqH1/Pd9qcC7yzKv96tUfWstM21Y54R4wKEYT/NfFU6+QJC/YecGoqkwVw79JVPvHEBK565cwd5
	t83MC5z4McwdctYE/uArTvy+/hUPwB+eHs3Ms7W2Xr3pEHY0FZ1kxoGTmZYunRTnF3UdLykOcZg
	3NQ0w8GKy8L3y1/8Vk7n/21ZG4jqxDtidH/hy/UdF/zyqxvMXray/OHlAkbykpdk/CFOkJczhmm
	gT0/7xxtLg5awVLp+SMt+eSK6CyJ/Nic2Gc7YyWKTltfUbf5Ypw76rNiahF1nsUqIvt/PmlEzgU
	oSGy5qKqOdS6WvHNuZCokxJP4dLFUziSnvKys+MXcXlHjRwDteoHbgMdnJK9k0xPGs4I2evv63a
	dWVYB6pDMpN6Zw1WGaUlIyyXqXyFWgJtpsngoRUgZYXIHLLo3oZPColkg7f6M3nqrinGq6vmOA8
	C8AnEfTVG3
X-Received: by 2002:a05:600c:3b92:b0:4bd:d10f:feee with SMTP id 5b1f17b1804b1-4bdd10fffd6mr30831575e9.31.1797937557661;
        Tue, 22 Dec 2026 03:05:57 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm66224735ad.60.2026.12.22.03.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:05:56 -0800 (PST)
Message-ID: <ba4dfbd1-16db-477a-8ed9-68b7029cd169@clyso.com>
Date: Tue, 22 Dec 2026 12:05:50 +0100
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
Subject: Re: [PATCH v6 00/64] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

I tested v6 on top of ceph-client testing (52117d176e39) with KASAN
and lockdep enabled, on vstart clusters with 3 active MDS ranks and 2
or 3 standbys.  Test-only hooks injected delays, allocation failures and
corrupt MDS input, and counters on the changed statements showed that
the tests reach all 64 patches, including their error paths.

Both problems I reported for v5 are fixed: a delegated number that is
in use gives a message instead of a WARNING, and an unsafe reply that
races with the teardown no longer leaves its request behind.

Two patches need a change; details are in the replies to them:

- 30/64: if the target session of an EXPORT is evicted while the EXPORT
   is handled, the dirty caps move to a session whose MDS doesn't know
   the cap, and syncfs() hangs.
- 35/64: an EXPORT without a usable target now discards dirty data that
   the base kernel keeps and writes back later, e.g. when the client's
   MDS map lags behind an increase of max_mds.

For these patches, the tests fail or misbehave on the base kernel and
pass with v6, or the patch only prepares for others.

Thanks
- Xiubo
