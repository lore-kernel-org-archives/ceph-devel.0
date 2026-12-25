Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798172837;
	b=hPdmJVHwrQ7m2l34puebxd6s/gKv6BopcPGjRn2w6gTzgDvQCycBPDl8OhVi4c2hQii+
	 E6lwILon/++S8IWcMFyxIIgutmDneaQAPR0cdOI1DXDn92IKeitQkbXxCHqDi+cLYKK+8
	 Xn//L51aiOIkQ4YHpqxsGEpijKMPj43nFq/GanF79M2pU/wSx5HCwTdLS4u5l3y5xu9xe
	 3xwO4Et5MksVDF1QlmSCVdmKBs+AiLovKk9AIJ7t4EiK07t+aVx4j5qkBSyvUEIE+SQ2R
	 v5ShMVpz7tijwcnoPyZj/cuRxqbzjKD2M3dHoofTE19hFpMUFbovee00ulT7NiF/ufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YFnDagBsVgBui4ZxkQj4hifGRqBkyqG8oqh5qmW0o/c=;
	b=mGoDo794J8IkoE0gr9Y2qIs653TjkJf0UmK5QNBZL7N7FoOEJtbG2Ecz0nXAETv7ho0b
	 reyYBmZ5ynAFd9laDfQOoz4Qww2EYh53ifgKMSP1NnpK2SdEgHuT0umL+IFqjSWqC05WC
	 Itv3UTmImXLhG4LhryWjDWGvTMKSY82fIajwOMIaQRASus1Y5aoa8o2KSNRYnIvK7v8l6
	 UTYg/sbFNEzf7rErW030KGGU5FcjVR7XGGEbTC9H2Z3rZvxDDe1UA3QT8Ib0ZPkyViYk6
	 ElEJrSDzgNLxejqzv7z5OKQmvZh76mZNHR/Li0ELXgBMKMxqrqcuQknsxORKoJAp88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Cp1U0rkl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD1A606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 04:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Cp1U0rkl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so26438495e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 20:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798172835; x=1798777635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFnDagBsVgBui4ZxkQj4hifGRqBkyqG8oqh5qmW0o/c=;
        b=Cp1U0rkl9qlBS44w5oEFDqN3ReWtVn6HyAAHvaFzXBFX5QrSVqYiSeqhue0QMdmk2N
         Myv5Ud8jWKYenkZGcXU7+TG9DwWebqwb29+xxdQ+2T/ReRBjV6bCMhf0AZL+iFGulIGJ
         RineFvGRkHMWcuD7Myh3hHBI/MAkcGTT+uHonFGMHGSbn/G4zJUk5rmOYpORb0FwwmRJ
         HF9i2UPLKiB++3A/vmkYAg5/Hl4bDNTMjnA4SSjqeHGVG8ym15UCaC98dxli9dv0d3Ox
         pl3u0wK5WwOJMvR/kPnwH+LLA0Eese/zbXMNMLIxvxUnBs5VRufJb3lmr9a1wfdIIwa0
         N90Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798172835; x=1798777635;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YFnDagBsVgBui4ZxkQj4hifGRqBkyqG8oqh5qmW0o/c=;
        b=lpVnSrrPNGcrwYfKij5A0xL+JH4icF79Kw/3hcmdrK6tpAeJO8l6sBwO/dEDJWDxhQ
         8OVEUdvPWN7pCGC0yEFq6l73W6k9AkX2pTHUcqGmAWCBOMk83pZ3e+UbFJMZybxlIeXK
         /yYubTzMXaCuDIntKB8Zg6wquue3hGHia49id4DYFk5gOPKQD144Cha9H+5vL4FR4HAv
         dHMg0C+HsL1Xcv1tREuuDoo75hsGEsfIkovcfLEQID2WRxHxxTcW1qumOL1N/CfXCtq9
         Y5TspMtSeE2SuwlZWJgz252erLtOL1PpnOID2IYSQFWkqcA32C767ucmLPCmX3eU83H/
         utpA==
X-Forwarded-Encrypted: i=1; AL+hErFnDCIuZMURR2wLlulI+6kLWgBJe0onOzmAVkHFDrxK/WcZBmsk+AC0QV+KTe9fPqbSBloZ4leWQXBD@vger.kernel.org
X-Gm-Message-State: AB4q+uGppPef7zrq7lJokupVksrSBD2liWcySI+8AVxYLX0sbfBnsA8P
	WjhKmzauOLEM5qMz7XiJ4yc3/9C83PPlDkop4x6trU1pGrc79o1cT7/IZ022NrDJpWg=
X-Gm-Gg: AZFdTZfZUuiXDnwslPRxoz5D/SQmS+WQLtqJjLZnRAMgmH3HsodmBpMSFXlDo0P1FvY
	krAZAMbDln5eKbcL9vGDD7gaB8fUvi5yEQHtM3MqopDZGIaIZNP9CP+T2CE1zQdTZ4l3jHEQ2Dk
	SCcyH7C399yaF5G3gmNaZP3qojIT1kK9mIbWrenP2oBMzpPq/HYkXcexGASCPVilfvnia3c16ls
	YBKG+XJCvBRzokZVFeKNg6m6hkO59vg8f67Old4XOreFrzynRfOkEtGQef+vg1tCtwT9DcmEq5x
	+kXs6stbOaODVyD5YzCAxKJ0O1nie6X16TGTrFwvNKfOtUwV2/9VeaVpKbyU7aWXIm7clGku8wa
	8tpd/xC1xjL7nmzljxIk/9c5T9xmlC3VxcLjbbZQqzg2ebDkF+vm4CpC6Fq1JBi4MKVG82tRguv
	ZAiy60JgEn1BAY2286lsamCDWvX4IIqSPDORSL0qlF7tgG/4BgKZ0RCBRRNm2y6piG91ARK5g1V
	U1TVAZ3ObkBEZWMEpSN3nueuVk+4LXM+/eQQxj52Myry0cWS2xnS1AWMpBjzGQmXYPAvts6kax+
	NuGsJwxoqBZyGfrvBRMJ/EXweGVhOxxwspWT2IwdvBEewCnPHkNzQsIX5L1GpHtUvczzdBsOAJI
	SxipFKnWBftcIp9b8FjbUDZPYan9sGdY9
X-Received: by 2002:a05:600c:3b01:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bdcf8c75bfmr185945525e9.13.1798172835056;
        Thu, 24 Dec 2026 20:27:15 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457c28d7fsm4600139a12.7.2026.12.24.20.27.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:27:14 -0800 (PST)
Message-ID: <00d88eeb-2c69-4ab4-95f5-6b0cba00fca5@clyso.com>
Date: Fri, 25 Dec 2026 05:26:50 +0100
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
Subject: Re: [PATCH v2] rbd: don't load object map for a snapshot of a clone
To: Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>
References: <20261224133142.2683667-1-idryomov@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261224133142.2683667-1-idryomov@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/26 2:31 PM, Ilya Dryomov wrote:
> The object map for a snapshot is truly immutable only if the image
> is standalone.  For a snapshot of a clone the object map is mutable:
> it can be updated by a copyup (either individual as part of someone
> writing to the clone or in bulk when the clone is flattened), meaning
> that the object map loaded at time of mapping a snapshot goes stale.
> This doesn't cause immediate harm because these updates just reflect
> the fact that parent data has been physically brought into the clone.
> However, if the clone gets flattened and the parent snapshot or the
> entire image is later removed, reads that previously returned and are
> still supposed to return parent snapshot data start returning zeroes
> (in case the entire image is removed) or parent image's HEAD data (in
> case only the snapshot is removed).
> 
> This affects clone snapshot mappings ("rbd map cloneimg@snap") as well
> as clone mappings ("rbd map cloneimg") where the parent image is itself
> a clone (i.e. the mapped clone has a grandparent, etc).  Intercepting
> such object map mutations isn't really feasible because snapshots are
> always opened in read-only mode, so the only remedy for these scenarios
> is to treat the loaded object map as invalid or to not load it in the
> first place.  This patch does the latter and adjusts use_object_map()
> accordingly.
> 
> rbd_dev_unparent() call is moved out of rbd_dev_probe_parent() to make
> parent_{spec,overlap} error path in rbd_dev_image_probe() more obvious.
> rbd_dev_unprobe() handles it (along with the actual parent chain) only
> after a successful return from rbd_dev_probe_parent().
> 
> Cc: stable@vger.kernel.org
> Link: https://tracker.ceph.com/issues/74554
> Signed-off-by: Ilya Dryomov <idryomov@gmail.com>
> ---
> Changes in v2:
> - fix parent_spec leak on rbd_object_map_load() failure
> ---

Hi Ilya,

Thanks, the leak is gone in v2.

I tested it on top of current testing (44e42d117715), base vs v2, with a
KASAN + lockdep kernel and a vstart cluster:

- After a flatten and the removal of the parent image or snapshot, the
   base returns zeroes or parent HEAD data for clone@snap, and for rw, ro
   and @snap mappings of a child of the flattened image. v2 returns the
   right data in all of these cases.
- Reading clone@snap during the flatten and parent removal: 14 of 82
   passes were wrong on the base, 0 of 73 with v2. Mapping during the
   flatten and reading after the parent is gone: 18 of 24 mappings were
   wrong on the base, 0 of 24 with v2.
- Errors injected into the object map load, rbd_dev_setup_parent(), the
   chain length check and the parent allocation, at each depth of chains
   with up to two parents, overlap 0 included (57 combinations): no
   rbd_spec or rbd_device leaked and no parent_ref warnings.
- Snapshots of standalone and of flattened clones still use the object
   map.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

