Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029116;
	b=ojBrbSnJ7cFwg1T9YZzV1ohfqEt4tRJYd6+k8SHGzLjMP8ml+DChzIZAulW//O2BYwNF
	 FOd/r3uCLC4aV2MQfH8V8p2hwpuc9bHujP+ALwmuL/qtWfjfcLxPCG0OJX6+jwwHICT+W
	 nC69baR7tu6TsOdByCcRko1h/2W03iFjsFa5D331NpmBgOKU47wN1lmDNmDmh06w9Qn+B
	 ued/kxuiO7URQJXM34j5ZMIonM9nUlmiqP1G+g8G82EUYMXmiOZxaHlbio7FMnlPzC+zt
	 24SJ3t/9Cbmy2YNcAv8K5gdOQL91qNeswt/ncEVdbogiMUddVzxCAnSJcZ9YSdWpDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
	b=CkreEnDXf3Fds3cHq46bd8gqU8s34lzEY5/I3Cxt2Fus99si9UH3Xls2DM0aFNFk9O4F
	 bSgsBMLWwZHN60SE8wZDcjKLcVhfD12QRif431dYy5V7LhzbbtRJPxoyL6G9rsBCR4ADs
	 0fI4qHtuc3NcPIcgE3Bs7H/ebbD0roAGIMUaWKhGrY8iFTZr9l2vq6JJZp4cbwuiSn/VM
	 /RMGNg0KVP2Eg3Z+V1TrwCrUcxvTvIkCyr56LbvCUVOZUSpwRVgOhXTrESgqBlFjZ4tjv
	 pOPzHr6MOSd9LYkfWHAKFZs5BITVzwDBAgB+yVrDR+tp6IBHHPOtzOC0NU5PWcpVmZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AJdt1onn;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F349606A333
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F349606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AJdt1onn
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so2822149a12.3
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 04:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798029114; x=1798633914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
        b=AJdt1onnMB5EvWoqbY6Wm9GNjPFuO6xpkr8+IuJGcLva8QzgNr1BkPIPDLWdrzcNGE
         RVR2b8rHIFkEv1R5l4OH1LyMw1n0S5E0lqPttZnREtHs2CtXIj43ckTagih5iMn9IDwA
         2jD8hHf51VCVNR1qwfHte2f2B/E4wVj1A/z5yQNSOZ2MJBmI2aenT4QGlT6D2gpHqfwe
         Rdj+mVlN9DRpUbgetkgXJ7rgoO3csGIcbIqhs2qgzuNwFvqL9ChzCetFT79RUeQ20Ict
         DcqFEfIqtF8gmzAow5gkvXNfaoj0dha/a+2s9zviby11Gy5G6ugQQAyEV5AWYP1/nsc4
         G9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029114; x=1798633914;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HflFCRLQrPzXKFoOZgc1x15Vt7/bxKveFSZgiuKHplQ=;
        b=wg7xB4YFzrotRuZ3fDMRxpvap3ezSQZxHkWlCf5s0dnB/EwtafnWJ4Wimwr42MNrA5
         QEVEDPsY2i4vfnnNmpfMWSnQQTQxxJjJaut9D6e+XHu8aqRNU5Efa/W6hDvrZjP6K2M6
         Xs+dP+Qr8h6RHGVRcjx5jPy3YjjRvaoCgwm8UT4C0DC9lr6CbCNINU1B5SPln5QRK+G5
         2GFItPtnShU2JZ2RnF6NjVknIFtFKwUf3I7zG16I9uUDt3AN+kvjuLKLGVgqtJztui3z
         c+NgFwhCViJ4aMYsvrwiJKP640ZDeYzucMSDvDjc8FmvG/e3VXz8vljRKaPhnET3odKm
         xTmQ==
X-Forwarded-Encrypted: i=1; AL+hErGYaoeIZ0p7v4BgS93mZHMpsK3Yw1sj7j7DXmX3o6muDASyar2n0e9XSXpKLf4LfJHoB5rzw2SSpfBm@vger.kernel.org
X-Gm-Message-State: AB4q+uFjaw+JCuX2Si2YVi5bQcBvuE3sUsiZtaWwS1AOqLHwtX09PPlH
	5B9wzt9QN4A5xqD/DGUYG5Os61yLV+7fwei6Q8X50GwJGVG4lxAsg9s9zwb9iIhGwc4=
X-Gm-Gg: AZFdTZe0PVrHvxg4WiPlEMLtPLzS+LqCqyP+JAtbVYKLr0nbf9nCTFmn70VcJpba6bO
	W4lwfC/1WeptAgCocduTxDviGdiv9l7PPE1hcqhSitGnSMudRAi766Qr73RLyaFjFR9z5PHsW0G
	snCrvGnPOHvSIdd0ambqUyPCILln1RVLnmMX0gTwsaLFE2EcXpqoqB97kF46sp0ac/fNZ9SBQwn
	GDjKZDyfpXAEowvHg3fKWw5qFAAUM4TbdSLd2LjFijUdhocxH0NO7WmEZ5YdQY9L26m3FTVwAVE
	FEdFsQH7nG8sYxso3LNmWkn3VZ3yZ292dG9hlBrZiMF18lXzziA+butNwv77S7tiKQ3G6SEh2tD
	+kdFp1OvN2ZZMaMauX6wEMNpUQE/d133W1wCwUm54YdsFNOvBNVXPpNDzf+Msovr6Q4DGy3aLPl
	e8Bs6YYjlO2fBaadpsGPJDA5uyBUPXt9hwKbngsXznsTGLoB6PQqja5k8og108bwM/AoUunOmJj
	FVQGC9ZKPnRs4MC2MNRgQSFnxATLJsLd1OaJK7BcAmZHRGB0V34yxGSinv6pvsjGrof/MeY10NP
	Hz/3kXRDZm7IwOQSoEmwk9g3LK4y8B91SqIbDBHwzhrtQTsT23HvLBigajnDk3Pem0uNnqw64ff
	HWc00D91MPWfQdgK7bVJVFtpRhzTxYBqpJGTz9gt+LJFB/dmiB6pZrsfyg03Bm9j7ix6nF2GqpT
	LXh+C5nYg=
X-Received: by 2002:a17:906:d54c:b0:c59:9709:f352 with SMTP id a640c23a62f3a-c59ea82d96fmr470881966b.46.1798029114600;
        Wed, 23 Dec 2026 04:31:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm10925696b3a.27.2026.12.23.04.31.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:31:53 -0800 (PST)
Message-ID: <b9622b7d-aaeb-4fa3-877a-93822934124f@clyso.com>
Date: Wed, 23 Dec 2026 13:31:49 +0100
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
Subject: Re: [PATCH v3 3/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v3. It applies cleanly to current testing (52117d176e39). I
tested it there with a KASAN + lockdep kernel and a vstart cluster with
1 MON and 2 OSDs, against the unpatched base.

Patch 1: with an injected failure of either allocation in
ceph_osdc_unwatch(), and a second device keeping the client alive, a 
resize of the unmapped image gives a KASAN use-after-free in 
rbd_watch_cb() on the base. With your patch the linger is gone after the 
unmap and there is no report.

Patches 2 and 3: "full-force" returned within 0.6s in all of these 
cases, with no KASAN report and a clean rmmod of rbd and libceph afterwards:
- all daemons stopped, with writes, clone reads or reads of a read-only
   mapping in flight, or with a mounted ext4 being written;
- a "force" remove, a plain remove and a header refresh that were 
already hung, all released by a second "full-force" write;
- a lock request notify, or the "osd blocklist" command, in flight;
- writes held back by the pauserd/pausewr flags.
It also waited correctly for a watch callback that was still running, 
and for lock work that had already passed the RBD_DEV_FLAG_ABORTING 
check (both with injected delays). A second device on the same client 
kept its data in a loop of 30 map / write / resize / "full-force" 
rounds. Plain "force" behaves as on the base again.

The remaining points are about the documentation and the changelog.

 > +		Because "full-force" skips network unlock and unwatch so any
 > +		aborted in-flight writes remain fenced, any held exclusive
 > +		lock and watch stay on the OSD until the watch times out,
 > +		after which the next lock owner will blocklist the client
 > +		address -- terminating any other mappings sharing the same
 > +		ceph_client unless mapped with "noshare".

1) The next lock owner can be the same host. On a healthy cluster, with 
A and B mapped through one client, I did "<A> full-force" and then 
mapped A again. krbd broke the lock of its own client and blocklisted 
itself: the map of A failed with ESHUTDOWN and writes to B failed with EIO:

   rbd: rbd0: breaking header lock owned by client4160
   rbd: rbd1: encountered watch error: -107

With "force" on the base the same sequence works, and with your patch it
works if A was mapped with "noshare" the first time. Please say in the 
ABI text that this also happens on a healthy cluster, and that mapping 
the image again on the same host fails and takes the other mappings down 
with it.

2) The lock does not stay only until the watch times out. After the 
timeout "rbd status" shows no watcher, but the lock stays until the next 
owner breaks it.

3) "aborted in-flight writes remain fenced" is too strong. I stopped the
OSDs, started a 4M write, did "full-force" (the write failed with EIO) 
and resumed the OSDs. With another device keeping the client alive, the 
data was in the image afterwards in 3 of 3 runs without exclusive-lock 
and in 3 of 3 runs with it. Nothing blocks these writes until a new lock 
owner blocklists the client, and without exclusive-lock nobody does 
that. I would say that writes which failed with EIO may still reach the 
image.

 > -	spin_lock(&rbd_dev_list_lock);
 > -	list_del_init(&rbd_dev->node);
 > -	spin_unlock(&rbd_dev_list_lock);
 >  	device_del(&rbd_dev->dev);

4) With the list_del_init() moved to the end, a second plain remove that
comes in while the first one is tearing down the image now gets 
-EINPROGRESS instead of -ENOENT. That looks fine to me, but it also 
changes removes that do not use "full-force", so please mention it in 
the changelog.

 > -	ceph_osdc_flush_notifies(&rbd_dev->rbd_client->client->osdc);
 > +	ceph_osdc_wait_notifies_ctx(rbd_dev->abort_ctx);

5) This was the last caller of ceph_osdc_flush_notifies(), so it can be
removed.

Thanks,
Xiubo
