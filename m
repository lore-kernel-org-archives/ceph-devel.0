Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016517;
	b=XVCIIBcqGDmb5KQWikDnqFCQLh8yZ5n9A2tuFduwprbLvY9at/8We+dAktJaQ5NWGnad
	 GokrsF/s8PVXq2w31DduNhtObvd2NM/j3ji5NP0e9B4YofUdiLCKJ4s/yUGMU5Er2REco
	 /W32RyguFL/kYhm29S/QEtrYRZVLh7kQR12DbJu7rJemPI8wtcMtOzA+y8/YxN3HaHVDe
	 XYGFHS8XfWW/ykuDOFF2ZWW63n2VB7PIThGAPZYMfDbZnMXFkWFotnv3k5FQdfoYyc0Y9
	 /mczcnlsGSYT5Ko1UZIje8KJ4onQIyzAm+6T8MNUgn+HJ+E2AhaZfppRVMX147FFa/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=G5EJzOEfgDmZSfg30CPLjzlVHWmpxfwLk66wmQ0CCwE=;
	b=m5FAq1hNsjO/G8XQQS+AuXVNUWIHGm/WPHQIs6cSWdXdP+Aeef9ApWcYgKqr+KgeBiD3
	 agQV43xUyoNyQFZ+Dz+vm38fvKY2DEWLwAmfKW8tGWyE9JlGGh5QloX9pL08vmz9x1Lju
	 AvtnDlWAg/Y+2Z0snUbrxkkzUQCDEwInqRD+vyXGEXI7c8RYNqiXEHLFH6GdvC6s8vn/N
	 DBSHhA5XCoawuJcgRYGomyqozZH7yHQQS5dINdR+7idiNpeHXjf4fGxQKXllq0v8htyM4
	 JIbmW+jcC7x8j6Q+Z0DTm+QcqWWEqvbPnD8bkj3ca/vxOztjLpfGpl4Xa7xWI7OewKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=aSm64E6w;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D34606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=aSm64E6w
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e30a5a8so245344866b.2
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 01:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798016515; x=1798621315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5EJzOEfgDmZSfg30CPLjzlVHWmpxfwLk66wmQ0CCwE=;
        b=aSm64E6wLCKEmSf/9bxHtczrdJIN3BZA29tbbUFUCGk5hMsTftsGZSuuD2ucL/4hs1
         my+Ew3U6neqdqLEQ9IyXVDmQZ0R5HhlghfwfWuvzicnn3DpvCFCpCcUv4XQNT5bY+amU
         FlJmz4B9pOqW57zTXe/GNyvrXVuPHBEavQ34wUevDhxyjH5VawJckqVd1KSyDBeM1UdM
         0dc9O8PlwqDGz+AQs2dlWxBpQXWVMX6/KPeeXCA4wUeNI4yOnyqPUt3AjRvAG02uBaWy
         StQc4Se2yRq3eP0IM2pqrrSbWV0Kg5uVYF1hoo1lY7YvKw4AB4o3ueXka1CxjO5LVZU8
         XEOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016515; x=1798621315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5EJzOEfgDmZSfg30CPLjzlVHWmpxfwLk66wmQ0CCwE=;
        b=mIqxbpZZE9h5rc4C9sUhT0SFf1wSbU9Gftqf46xb5hS2q1lQeLhhQ5Vi2t6NHfDBtj
         ASrNloB+0nyEN1fZlvM+bWoAH1tCIAcvItGuiB0bvYALBsHr44ZgOulszF0asBqEKqYo
         F49ZpkIjfYYni02gnTMQ8sIaM4YavbA5OMR0WSkXSWV0iWCs5sBJdyUcJTJVjz5hLlKZ
         aHpBMgTtd0iBz2jX/UCXBuOhaz6GNoDFUokNqQQS8wDA22N0+RRBmN8bNMK1v4czWnUC
         vEwqHxkLbZHehge/k/nn6njSmw8aMTabQ7jRlLKmdTZB7tRwAkcIP5mpItRXUloa+ah5
         JY2Q==
X-Gm-Message-State: AB4q+uG8DJpPDfHr1ivz5sdaMvlvco4LONood3R7yVuFqIDQVvNhjaJh
	+y47WMCtTPBQMne4d6vu7kAyI/obdinxU8R0GDEMN2KzJ6Xsy1uuAGaFY8AQzq8sja0=
X-Gm-Gg: AZFdTZe0V54pXiVidCeKqUI6IJaGdCCmOMNvPd9T3EbxNM+cKGdYEb36Y0lGx0/7g3R
	9n/14H/j04pfjUaN+/xWX5ZsviHscbu19u+PF85hMj3oXGyzs4t5zp7bVRzhzp2Met3IjpAt/qJ
	Dz6zlSFWa5/bKDjBc5FrvwDyEAllBRJ3Gb1SEVNGWudAuf3LPwt5oCpRdUjcf06YizVPzJk4NGH
	xIZT/vVqqTLc/jSWMgijFfEiR4CDXJvdjPRiD3yaVuqtnYyT3iD2egVqdUa23jUG/ZQBn+IkaRs
	EoHipl7v+wT3QbeXJ7Iue6U/FUgBVXz84TsrhL859mwHATUHAKA6lyC1wD1wExLF/dMGSj+FJqy
	HNKJYpf3TVUgonvMpjZY7bSSFJlz+Uj+iinWZ2PxZQ0cGaTd83SGZvODC9krQMlZj3qDfI+00iW
	W4wRsJgFcVmH42F8/Ty3BQ2R/Yma1YMx6QMkJ5sTMJyO/FBbHqt1smoborojJVEchGUe89sQ6QS
	6WmOVwzd2f8DTi/+kTnUoDtT7/DgbN/DMkImQOPrqCQmWfjem9nGrzUifxI9iOb1ygZ76Rprmi+
	Gw76SMcwZYecDWyN5enVzGUm3Gct5Fy/kesFQkZvo3mdMHLz1kOcRxb2dI+qRVk9/y/kltDuH0a
	VWeaZ2Ho3RM+LKW4KN6bd4MRqUQvPf0vjodroYS8B8greWawYNOrbbT6h3XlGxDI9gsVprIgF1t
	QwLRyfCqE=
X-Received: by 2002:a17:906:9c82:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c59ea82ef99mr329955566b.41.1798016514508;
        Wed, 23 Dec 2026 01:01:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm17614627a91.17.2026.12.23.01.01.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:01:53 -0800 (PST)
Message-ID: <5fdbc4ea-c9e1-4613-b390-c269e26ece7e@clyso.com>
Date: Wed, 23 Dec 2026 10:01:50 +0100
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
Subject: Re: [v2] ceph: unregister aborted requests in
 ceph_mdsc_wait_request()
To: Alex Markuze <amarkuze@redhat.com>
Cc: ceph-devel@vger.kernel.org
References: <20260829-b4-ceph-fix-abort-request-uaf-new-v2-1-b5e73c6b2550@clyso.com>
 <20260905155747.3447366-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20260905155747.3447366-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Sep 5, 2026 at 15:57:47 +0000, Alex Markuze wrote:
 >   1. fs/ceph/mds_client.c:4038: Abort unregisters requests that still 
need an unsafe lifetime
 >      Xiubo, `list_del_init(&req->r_wait)` is the right UAF fix.
 >      Always unlink `r_wait`. Call `__unregister_request()` only when
 >      `CEPH_MDS_R_GOT_UNSAFE` is not set. Leave an unsafe request
 >      registered until the real safe reply (or existing session-drop /
 >      umount paths).

Hi Alex,

Thanks, you are right.  I reproduced it: with v2, a mkdir whose waiter
is killed after the unsafe reply is dropped from s_unsafe, and after an
MDS failover with the journal paused the directory is gone; base and
the fixed version replay it.

I went one step further in v3, though, and only unregister a request
that is still parked on a wait list (it is not in flight to any MDS).
Keying it on CEPH_MDS_R_GOT_UNSAFE alone still unregisters a request
that is in flight, and its late unsafe reply is then dropped as an
unknown tid.  Tested with the MDS stopped while the mkdir was sent:
after SIGCONT and a failover the mkdir was lost the same way, and a
killed readdir of 300 entries left the MDS with 302 caps issued to the
client while the client held 2.  Base and v3 keep both.

v3 also moves the r_wait unlink into __unregister_request():
handle_forward() aborts a parked request on a forward sequence overflow
without going through the abort path, and a further forward then
unregistered it while it was still on the wait list (WARN + KASAN
use-after-free in __wake_requests(), reproduced with the unlink only in
the abort path).  Such a parked request, and an unsent file lock
request whose wait is interrupted, are now also unregistered when the
waiter returns; they complete the waiter with 0 and were left parked
and registered.

v3 adds a patch in front: handle_forward() resent a forwarded request
without taking it off r_wait, so a further forward for a request that
is still parked added it to a wait list a second time ("list_add double
add" and a BUG with CONFIG_BUG_ON_DATA_CORRUPTION on base, with an
injected forward).  The parked-only rule above relies on it, since a
parked request must not be in flight.

The handle_reply() change of v2 is dropped: a request being replied to
has reached the MDS and is no longer unregistered by the abort path.

v3 is on its way.

Thanks,
Xiubo
