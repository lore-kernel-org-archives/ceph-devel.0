Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070478;
	b=RtgPe1ytU4Tckw7Sf0TmMHS/NNNE1PMpFfkY3bmyTenZvXlvBBzCXJrHbalzEiuVg1TH
	 NacVCAbXj+fl+YPzz79YWFDO+sMtRm9Qns11xPnnsZEsvn/G2m0Af7B+OQsPkr0MZJhGX
	 341JmSWRAfy9yz4+/FdoyeRVpyifwPV1wp/wGjLPRnPyV1cSc2DG5m0t+Snp50kbJ1Mgk
	 ii2XCJlbMmCVALJCU91Tz8Tfv5/ysbusDGBgGUv2+GH9MsXWeRd0kDAFXFPHg51O9/+Lb
	 6UAJY//m+An37AwuCZCVOobJHGlpnncSUig/oM9sZSVFx/vm9QDlCwF5URvGdkoyd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
	b=H9V3EbYckZh08dxykDLGtA412Ak1eCR4p8e7mRUBcP5G6ic3qpRg/PMz2Yth7m+q/OuC
	 lOTFkx5NJWNt9hoIhD74mmeRgXC0Tyc/QUFZKjaoh/A+VWYvUatkUNJC+5B/NuFnBDpoi
	 l2GRy9o7G+oU/XqT70X5FRIgPXZWjnAVjodySC72JYra5iqbAbKHiMoSOBQQIKhcOiKkD
	 P9fPVdBPBVsY8tHnC7oXw3LDgnh1+zPl4GT8piT1o39jrXQKc7kWGq8/vQcL9duRdNEgE
	 23bk7Yvedw30mZc0oX4Lwl2dY1DzojE9hA0wuNbn9he1Xt8aZng2z7jB8IXWlmQBVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="q/0EZCmp";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7631E606A333
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 00:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7631E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=q/0EZCmp
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e30a5a8so347058766b.2
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 16:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798070477; x=1798675277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
        b=q/0EZCmpQ2jv7xErWwyG1ZwHzW+ej/iiXqYWHaLAFpWpnYAf+/axoAjN/PD7WvFan0
         UAWDih54pgkCGdgkqpfbJgD/EUm2u5gV3paBIMogLMPyWLhg7LNQlT96Z3w4XYB+VHDg
         BryLbye9dp7gdulfAfbr46kfUj+3dalhNBuUQKURPvb3P1JlX9d/FxXQkPTmPtNsJDhS
         0k/W2j3IE2OxaDCWLv68Yfqd152GosFfAFfCv/E/y0kgHA/kk40gub/BeoDYcl6avG35
         x+6g+FBlqxEz3hpQabdPL0Ldkkyq8raD3/jtwwQLfvCytrVZHUxhERs61qdN84oaJcHU
         sYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070477; x=1798675277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
        b=cGgN+sFlP0Eu7+bzPRU2h1sne9u+1Z93gwx2PSy31V4IXInZSKn8AfRKRcRIaDRYIB
         EmWldrfTFJe3Tc0PgEWiW1RLhCzFSc2mBru7ndQHtgfHgurDKp0nt/zRN8FYayrCE9UC
         321XEzG3W/cFEdVPhNA1UghIwfcJ1gN+4QdtcGQfxMALZpzjiSD1ssZj3rghAOQP0R+w
         DKYThOrTPjANgYEz5S938TVFR4LUVLsSFZCiAaX3SGnlwKyvaLRCrSkPK3JoRwAGguNw
         XheFMG8KRkl7dEVsk3Fmwqns4fBUvd3GjAmNXnr7yYcHmZeh/bF2Nr7tdjeS6AZNTX7o
         RUBA==
X-Forwarded-Encrypted: i=1; AL+hErF91YEHlXg6V/0BLQFQqMdgOKd/NG7BS4AoFf40GV/Gd/FlfzRlTmCSQD86Rz7GzXQxG9r5U8LOaM4K@vger.kernel.org
X-Gm-Message-State: AB4q+uEFMjNHz6y8fROLqg4FuXfYWNF0whsg7/ob1qvLKMbVuVHCa4LT
	ZyXr9x03UouPA9zF6atuuVt+0Dh1NfuDTing0yeyhtV4WPC78OdGOTLs98ygD1z9tzQ=
X-Gm-Gg: AZFdTZdqODmm5Hw00lSEj/ZFVRW75cn2SWVJjCcNyrBDFMofxBNKBHD+0BlzQ6e/J/0
	TAdi+v7zmL3lMevPsXS5DrQTgN3sOhzOkpp2YJYmNjYfjLyWfaFQ0HCO2DyoXPBy9OXKeq9AugK
	ZmQWepbM50LZtabRPf3mb1KxXlE9ewh9cET0Mf7R5WL2f45sbprYypW8Zt9lMJIn5NfNYRIkbqJ
	BFLxhy1fT8amrjrXgquvTSOuJsJM60Hs14KPdGG7Fmy5rPScZd3PEbIT+4z50T8icVnBC2Gk1aV
	HIjdzeIFu13b+n4FuBPH8n7Hfz475+YJE8Eun6MPhRMKOoaqs7i96fSLrypN3lwLqxGbkqhwSdf
	dQ2k9zIxr6x2L4b5djXoT1+1qKRZht3P7tXmnEhFVvkumL6wwJZkRjZpqXFZtcz+4cvpLf3AOkl
	hRiZesKSG95n4BP7VdEmsuHBAs6LSzb0BjD6fgTnpA4ZYKLtRHVFFnvjxqd3FUVufRSANwNn+7H
	QpnsZhaMjwdL67RsmTNkQ+4hNlRjmGTn4UzbjQee5eGDgOhO45vzBB3PR71Y2l+bzDc9R3ZxYPL
	dAZb2lZMUlrtjP9W5VJxtnJMge+9RydB20PznTClGaNIk0JXpU8APU7D1rUAEn0kc2vsHNokjUK
	9/3cP7ktl3ue5fnOc16YgKIWg2blDZqMTKOMy6RYhyNIyB5EQkGgcglRo/BWeH1aWU/R+vak1pS
	cEZCuknq/in7lrldk7sC9zt+RoJOmV
X-Received: by 2002:a17:907:d402:b0:c58:f229:450e with SMTP id a640c23a62f3a-c59ea957352mr482869166b.46.1798070476263;
        Wed, 23 Dec 2026 16:01:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm11895989b3a.34.2026.12.23.16.01.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:01:15 -0800 (PST)
Message-ID: <b5f02341-34ae-4ac0-980a-48fa82336bfa@clyso.com>
Date: Thu, 24 Dec 2026 01:01:09 +0100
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
Subject: Re: [PATCH v3 00/30] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026 at 04:08:01PM +0000, Alex Ainscow wrote:
 >  - Patch 12: a watch or a notify follows a pool migration again.

Hi Alex,

Thanks for v3.  I tested it on a KASAN kernel against ceph main, and the
watches follow a migration now.  With 6 mapped images and their pool
migrated once:

                                              v2       v3
   watches on the new pool                0 of 6   6 of 6
   redirects in 20 idle seconds               24        0
   watch errors (-110) after marking the
   primaries of the headers' PGs down          6        0

There is still a problem in 12/30 though: in two cases a delete that the
source has already applied is applied again in the target.  The details
are in my reply to that patch, so please don't add my tags to it yet.

I also ran these on v3 again, with no bad data and no KASAN report:

- CephFS (EC 2+1, EC 4+2, replicated; buffered, O_DIRECT and 4K reads;
   with and without sparseread) and a krbd image with an EC 2+1 data
   pool, with read_from_replica=balance.
- O_DIRECT reads against full-stripe writes on krbd: no torn read.
- Readers killed, timed out and force-unmounted while their split reads
   wait for a stopped OSD, and split reads while OSDs are marked down.
- Writes and reads of PGs with a primary-first pg_temp.
- A replicated pool migrated to an EC 2+1 pool under krbd reads and
   writes, and a CephFS data pool migrated to another replicated pool.


Feel free to add the following tags for all the other patches:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
