Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072891;
	b=IdjAMB/5x47odKyK19i4MtbvmfhSKFDngoUC4JD0f3hMUeZBsCprrQIEpHZU+HHIHEVj
	 S2qQtxIZuefP5uMER+sG+mIKGXJzPZT0x1Os/kLwxSXjqyK28cVGENF7zHkWMf7Qqg5AE
	 DcWocR6rf6MuCyOoRXNNA4ohAouNvrpJNNaed2iQ/w33aeVGcgxz10g9Z/Ny69GZJhaQr
	 OKyeYWGlPVuEteJkh8swadmWOvEPxW5dGZrX8D0mUh2R+6r8N3MIbls+pYnk0qlB/CxYJ
	 OPEhndza7p10VZq5zjCyvL+k6FYERcv38hINsNsWXs1v2V0+sXy2GqKyOpgVmsM7HGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
	b=vMke422MvC0F/nGxKJCtuHQTmgmc9Mby/e//TYotb5rVzPpRYnrgT7NjIyFmMxe9rz4S
	 H/MdhgcZP/Lf/uT40kFeqjM/QqTlKWszWrIk6E0Jiph/UpWJM1umTor/uolXXvi/IV911
	 /yLCviZ0+4uQUAplANQgIqRsUB25oMETCWt1E3mhZODnPY1AwL17gtEP3LvHH1Lv2iqfr
	 z44oIN5APzi8EYa8rFrFog5CYlop80+/OaNgFkAnnSx6i3qZZY9JB8CYo2N6MQ7xH7PAZ
	 b10wMWsoEvBotIq1gVyottSYknVwMIUAW7c402xhu2q06FdNWvxyVyl5umyoDTJybag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=E2P4OTT0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394CF606A333
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 00:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394CF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=E2P4OTT0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so16960975e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 16:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798072890; x=1798677690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=E2P4OTT0V7uleYjHmYGtzCiTv7eQVW2tiKbq8x2g1OnHgUlZ2TTe5d7hlK5sMV3x6F
         iCCFn5HTz+c28sIlWZ3kewz2NmXXpo2PUnI/PJgQZ1FMV9DnE/foui4QX/AuQlmT/sJN
         +ULTPGvLPuF2EEaa4z1kk6tnCkImFsTJMF9wpn/ahKDaCJae+KZ5XKnr+DjdUrbMMVE5
         mzeIFHQwDFoq50vujNCawpfOjmiX4jUmdQgBAAeCih+F5n3bHYmkD4pRpGFHEfpXauBE
         9BRStXk4cQ3oQcqE0Ri7qiVfh2Lws3qX/M5cqY1HzDypyaZW0sKA/9QGf42w+UG1My08
         rZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072890; x=1798677690;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=LMWSI3G9IXQ5yckJZ8nwTFTU8MjkkA+oeg6tA0iIHrVwBijlabPprx9TzdLJt+Muq4
         6CBEMxDDcj3oeZkE7aVAwXFCaj68up+sXP/wygf/PnqDPVGxIbB2uBYdZ53BLBEyVAff
         LpPSozDkOYCQHC0RrPQ95UlgBSgsG/lw7fnuwlIaLhJqHwuM/mvW+w6tDOBr+itiLghU
         00bf4gOO80Zp3BfKGs5uXkdhjbB/ps754dr7UM1wc7MnGUJW9sej1biyAWB+7/ykyQkH
         KtycxJbdfAxbb2tIgwF9QcndjVUG8rfJJ6F8c7U0Tny9uFYAfnhfjIF8cH6Qbmrq2E8A
         hyfg==
X-Forwarded-Encrypted: i=1; AL+hErHXZmAL5uCHWu6kN7zhefJTJzYG6G4K+K3RFb2gKZUYGNXttwVC8jnYMyyLncOEAovKYOoNVW/D2B76@vger.kernel.org
X-Gm-Message-State: AB4q+uEkvtJXr+S/WUw0JpsHxK+1eJtnu6blEnCN/iVrZu04YlhwM3rq
	tL3+j3N5ACMk8k45I/1hsb1FI9T621vfEql6N+iQfA3AnPYh7El/1U+lFsWjJ8ADE+k=
X-Gm-Gg: AZFdTZerdLCX2b4RsNx5OadM4ad+ECqGOSA+efTb7Yb0WUJz5DXwQ79HIVEMkRdYvZ9
	4FsC8yZL32E1DqzR1/drhdd9Iyfa2UfK+QoUPPXOmY3AYis2s003Qgfc7phiTnXjZVFS926/1/j
	Gn/D2dRAKTHhyGmdFSBs8Yw2s8/+a61Pvqzkv5Fvs1hYPN8tryqvQ1PCKdsPMbhMMqfyuMg01Xj
	NoQGQ2FKLoorcFC7jairQo/0WO/URxerUEVKHZWc0idX+dW714fw7CEFSKgh2V0qD4z42FYhP6F
	cT+5uMSKYud+ktOmOs3KACaJNopAtwN1H/ORW8qOle0TQJJQdDm6/x/qHf5Ko7OKAMVCrVCfF3F
	e4mrONhII41ITLbV2o1zYUIDGF+NUucAvCYhTee1ot/EsNW5hoYUoRvNc0jk07AtT3Gwo6Ids47
	E85KLmDka4ynaV6e1VWw0GQN47yfISLdz+V4npjV2KqzlSvSB66yaFISw0vjYGx/aOgWLjhUwrA
	/XcaOOIm61TtcC8JX98MHS+0RIJ30R+1Xy5XKeMyYtrQnSjlAizkRgupGZuB75p46/J2nNJ6am3
	Hb4V4zUf2FaL+RhUihzAZOALTiTb+hTW6k5QdJTse9pccIQjlnfOP1udkEjs4TGp26jEStG6w6d
	7hTRDmjsmiMx3Foqj3fLuMa2D/+Iuj7Ql9tGidYETgTCBvaD3+gQD7ypU3bAEyiBa3YyVSHT9G6
	0wEd7ABS8=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr133599025e9.34.1798072889713;
        Wed, 23 Dec 2026 16:41:29 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm104501895ad.9.2026.12.23.16.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:41:28 -0800 (PST)
Message-ID: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
Date: Thu, 24 Dec 2026 01:41:21 +0100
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
To: Aditya Merchant <adityamerchant08@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
 <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On 12/23/26 11:21 AM, Aditya Merchant wrote:
> Hi Xiubo, hi Alex,
> 
> Sorry for the slow reply, I was away last week.
> 
> Alex, thanks for the review and for picking up both patches.
> 
>> To be safe it's better to send a V2 to address this.
> 
> Both patches are in ceph-client/testing now (7ccf52823ddf and
> 52117d176e39). Would you like a v2 of patch 1 that also drops the
> <linux/pagemap.h> include, or a small patch on top of testing? I'll
> send whichever is easier for you.
> 

No need. I just updated it.

Thanks
- Xiubo

> Thanks,
> Aditya

