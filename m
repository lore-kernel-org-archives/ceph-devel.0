Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410790;
	b=XYKHYr/8bo3/K6XHQV/fNSjdVdHVsb2eL5cwj38aQ9JIMKkcxG/ESQV/hMbTgHMa5sbK
	 fxQaPJxrWabV6OXuWaXJOG/fRcCZAZIJ3qhvdRtdHwbJMZ8JQwo/zfatj06G8zx3IPf3x
	 XJGKDcOGqzGDNd74nkW38gjxoo56YZihicJrykn7L3w9JUNfMr/kAs8L5Wn5iGs4oEkcO
	 0iPvOteDOTd4xjzMnqZT1DFXzvWakS0Fw0JJI1cPPHetSMJIhtuD6KTHW/ZNLEnerjYWY
	 5+Fame5UF/2YlscsWHNmGvNXqLkXA5v9Cr1O1d3OAS0GMDVC0HtjlaEgRv/4GZAoWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
	b=w+PNYLh0dxnLKDn86+TRsZqbHJxJvGi7FmnNPMEpbC5SiySUa/+hIhW5KbV5x4Z7mf6U
	 DOzxsW/qltMb0ZFDF4fmKpzR0BPuxVXugneOgrwcPFgBDqRQdf3atrOAdz6oARCRx1mcW
	 4oF7pC4cb7Ghv9iNceTdNauOI4rchNd5Gp6W6D8gOsIM6IX2qLqkugo/rwsVL87Xr7TFF
	 JQ7jdnaFGMrrxUY0osm6W+C49vhIfgCuV1M03A1UTlE2KpoA3w0nzRT6BEohVidqKzHyp
	 kzH7PYpfFpn8NWiRbdo1t8YwDr9IjoeRIZRThrRzgjA+Fxpy/vnuiw0+mBh1lTJkDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jnLMm6tk;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3328606A32C
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3328606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jnLMm6tk
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so16604025e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 00:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797410788; x=1798015588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
        b=jnLMm6tkxP3KAFYr+fFv90sHr1Jyg9ihSX4BxemNix8r417VooK/iXaWF+cU7tK33o
         H51dJ/YpHHrTOqlIQ6tYj80B3ytaaJwt8SoZExnNXL0J515de9DtVvUQUmaxKR9Ww7IV
         ZCRHZp7bTQ1lAZG5j2FKOMnucoGlRbB02HTF/mpT/W8+6VXkkdnEQnDxMQV+y+RuNzoY
         QjtgqNK9EC5K+B0EfHU3u1W6xmwuGmj16hnKuf6uKgNWAGBfCEJwWqLJ84ms4bBgqNOX
         eVZBTN1hQtIlN5dRj9JYIBI3kp6R/calRLkahWHLP8qNAff56fSJRlqPW31nfDF80qaP
         mxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410788; x=1798015588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
        b=o+cy2An8uSctqhT/QGJVOHJelc2zMsk0dzrW36nkH10RFp8XNDiy/9VRBnkDzoG/2y
         W+kOktywrebkpLtjyFlyTALBa2LxTDFJAY3j0GOmhDEWnSRhNYZjVoca+VavBzCtSz5T
         AuSuvFG9tOWoJUlW2Ths1drwhekKQ8aK3+fPZoRI0a7tIEUMJoxQ1qkBa/5NkD1wXBmW
         E04Q5tDICYOJJXCJPtCk9A5j8FdB/EFy44N9Mphw6/WScv7w6JBiDDAKsZKWVY3hsFCL
         RLkuhnBThWlAYrP/mWl4odyZdJ1lWydNdJkC+jceHSs8ajsHWyCTsOQd+1D9jpoJfgXk
         zlDQ==
X-Forwarded-Encrypted: i=1; AL+hErHkkSnc/YSFVslekgI84pPFYLQfr3dnnqNOE9ytPONwn3Z9TWAB/cl/jIYB95zE8iss0A4NuhxQ8pXg@vger.kernel.org
X-Gm-Message-State: AB4q+uEF0ZF2Nr8haP2tRqb4BAe/M6IfSIC8vkmz7s9xbZUAoi9UznYK
	6EezpzS2CIPN4GAqIELGTATlDa3Isr0YfK/j5nRbqDf3/ldUKlg9KnPE7VQ/1HdxE+o=
X-Gm-Gg: AZFdTZeborzbAqKSiTfeUjukWekvQWItpxNasC3a956P3zKh8gFOf1iVVixcapfwllK
	4i7riI+iWfUQaw3zW4hygXtk6gRCx7yvBZKM9v59talT6xO76Kdubk2yXTMVBJRWv3SAO+1ZaWS
	piC7AU2RnqXuMFLNt0Mb1rsehpLvTRfAqD8NUzEplbMGYoAwuafSRt1azFjom8qfiiLY0HhgKuf
	b276THbyl20GdO0iZJY99QtHSKh4CvloMO+kyb6MfhioDo+7OFy4+BYxB51wp3C4gcCWZYy8LfA
	veMpiELfBTkKcnBRPZLOP014PPn5m6WcDb+nZ0fxUA7uBw18m3J6PpmR91ycsddd4/KYFPLyKJ1
	0j+UsbvbC+i6dwANc+SQ0UjhvjZvG733CBp5Ohht5oxeI53BqAn9M2WTfpLj6JuWGjdOZZp3DlR
	uzajJzkneBhg7AkfO2sGjUBpVxJ+41Ty6ldUp3UoMkFD5Hqt0BkoZgjgH09jLnaapEAFaPVpeB+
	GF9iuJ82Z9EDq/44GmW1Eg8q7E8IrLqwJAfqOhxuBHDzFAWEf9J6s1xrcQBRKqXXxV6tjRyqHxA
	4NqyXcNqg9F6jpcSc4WNjB+r7DT2kBhwE1lcKKSgU7UKPUyVbZWr1hEhJAt7MKrdVvEB+7PaXmM
	8GLCUBuFVLvStbcp+EK6fYRkmwADWiwQDBeiWbNvUkiRAM/zjMWT8kqcjbseL01VzI7pjdmxfmD
	K9LUD2cqs=
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr30633265e9.1.1797410787944;
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm1905337a12.24.2026.12.16.00.46.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Message-ID: <1358c6f7-f1af-415a-9570-92fcc9f276ee@clyso.com>
Date: Wed, 16 Dec 2026 09:46:21 +0100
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
Subject: Re: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
 <20261215134443.3658249-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215134443.3658249-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 13:44:43 +0000, Alex Markuze wrote:
 > Please address the reply ordering and export target retry in the next
 > spin of the series.

Hi Alex,

Thanks, I reproduced both.  They are also there on the tree before
this series (the reply race gives the same cap_id WARN in
ceph_add_cap(), a failed target reconnect gets the client evicted),
but the fixes build on it, so I've posted them as a separate series
[1] on top of v3 [2].

 > Please mark a reply in flight under mdsc->mutex before changing the
 > request state and clear it after trace processing and result handling,
 > including error exits. Have reconnect defer to an accepted reply,
 > dropping both locks before waiting and rechecking the session and map
 > on retry. If reconnect wins, close the old connection before dropping
 > mdsc->mutex after the in-flight check so an old reply can't pass the
 > generation check.

Done that way in patch 2/2, except that the count is taken in
mds_dispatch() for every session message: snap, lease and quota have
the same gap, and it covers every exit of every handler.  With an
OPEN reply held across a failover, the reply is now applied before
the reconnect and the WARN is gone.

 > Please track the outstanding target reconnect separately from the
 > queued work bit. Set it when scheduling the target, retain it across
 > build failures and have delayed_work() retry while the rank is in
 > up:reconnect regardless of s_nr_caps. Clear it on success or when
 > the target reconnect no longer applies, preserving the open fallback
 > once the rank moves past up:reconnect.

Done in patch 1/2 (NEED_TARGET_RECONNECT); a deferred export's target
that couldn't be opened stays on pending_targets, which delayed_work()
retries too.  With the build failing after EImportStart, the client is
no longer evicted and reconnects within the timeout.

[1] 
https://lore.kernel.org/ceph-devel/20261216-wip-mdsmap-reconnect-fixes-v1-0-5b3f8291a6af@clyso.com/
[2] 
https://lore.kernel.org/ceph-devel/20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com/

Thanks,
Xiubo
