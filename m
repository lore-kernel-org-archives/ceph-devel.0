Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085145;
	b=VBzt2f3Aeed6MmJ5ldFm7n0wdrXiH38p5YbK5FlKh6+dXJmQEB3G1nod6m7pwSPwjXIn
	 MP6VAVGULV30mtzrf7gb7PtXY6m4IMV0O57dQ0oo8cMNy5juBM/fHWkkIkjT6JT29dt1Y
	 oGLLJWIusf84VHH876KkUJI3aRAafjCK6sDYPNLqQ8V9Kso7oiBxPp+QYH5GMjSYlyAZq
	 iKGDd7QgfkVuhh488cCckmjskEBqlqtyIOgG+FTzJbMUSjpgS6UGrsWYjvh6muNiXTsOV
	 PrbbTAfvigg+mIXP0btdKToMBwyRrFTrNWln4kRQKhrBRNkXTkt5reLB31LB5IpMv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zm6UjAIkVDlocLVjeqO0ptznImW+DdKyMdVZfKZ7bxU=;
	b=qXA0iMFgDozXCQ5fAB2nSPezfuqAnuQOnZYFPJ+Ah4CwO/ZCjOdE9xCeYmhlSpsfGOmN
	 ENiVfbX4SP72ZVh75GYC4PTW3C/18hj6JVyXzhSD/VzAOOdWTKCfp5vGIRZcmJxejJ1ch
	 4TQSzym9So6kIwMg1YM3XTlPgH/Z7p4IXAAXc2vCvNNebOM2rNMgQbCz1ucQXtOLslUXv
	 trVhGL/bbtrAO1PVx4F0AmlTJWglZDtPtY3DjiI0MZQu+tUbRQaPehpByzU7dMbVWGQmv
	 w5uSFdOHXU5z6REpM2Mm1XP2/Uo1SdRlErQfwWgPQ72aufShi89+wTn2aupHvtlWaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kiADnkjT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86E5606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 04:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kiADnkjT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so17053955e9.3
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 20:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798085143; x=1798689943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm6UjAIkVDlocLVjeqO0ptznImW+DdKyMdVZfKZ7bxU=;
        b=kiADnkjTBjJi7wZR+s/a8nhSxU2CeDQW4xBWCISDov12BXdQ1T54q1+Pwr2caY+VwE
         38t1yOCSKJlz+LqaUuqozoNhfKyYIcjL8YBFYY5Ozx3ZELG2uGy5ytoCIuk7Lvrlwvyx
         /vmcDYAGQr1sfyunVQKNqQPVnOH6Ypizn0SRt+TCKvHC/6PSmA+v0V4f7jOMC+wB3djZ
         +5oK1w86/F/18nBn/RzZAwQFLtSpNk1ysGRYsa5PIWg93Wi9mcsbgWUq8xXrIFrU3mYN
         BGM3/bytzi1hkr0lgZd8wmX9btLx0E2JFr5ZbBW3lwoAk6mZ5ZnYx7WJOcEph688rsSS
         n+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085143; x=1798689943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm6UjAIkVDlocLVjeqO0ptznImW+DdKyMdVZfKZ7bxU=;
        b=wsy37XRM239rF5USGx6/GX3B+W6AYAiPaoFsj+/0SHmsYHElt9Gsf9QAk1aGiLjY4f
         6NEAmPuxB4PYbpqFnjIAAMtJa73uYYS4Dw9B/C6bs+AlNrBzfvjh7w+ZB/6zv317i+W5
         Vqvu1bhV9VLwOp/25pqHtCjS1/OYoRD9ieCAvmkM1SseIJ6wv/ufaN56sh2qiwUMdetY
         WuC4KQjua5yZQHjzTrRNClk77lkX4JiDy3FrvHXnA+GNs5wBewXGLjquUdM5qwJG7q4C
         cvQXNHV49sule9R8Gx66kS9avCeVVzk5EMB99pN0x0EgFOk7A7MJz4XNbAG5N4LnfdiH
         A01g==
X-Forwarded-Encrypted: i=1; AL+hErGli8gC0arjUituZVr9ewiwt8Cu3tLNRa+Y/9qont1o+TvZquJn+nLLF0w73/wEE36ZvgQ8Zly4qhe1@vger.kernel.org
X-Gm-Message-State: AB4q+uE4AKhjDehmrHj8iPAMosqRhQEHguU/2Lw3j27smivLbf2mGS2W
	MidfDpYDSexO472PDelg8FIsTw1sFIVxJbg6RoS7MKCiJTyPin06wXkuRRCBdB10+kbh1UeHx+F
	IzYmoDXA=
X-Gm-Gg: AZFdTZd2fPwpWrzKOC/+hN5MynAM1HcYOFkbq0ZuUSXEUmDMj+Syzqfjgm+m9EMnSG8
	3tlSE+EZUvroRaA/5r9JtBhWjiYHit8Hhhip8/Y4E81+ik7QBCRcZDLNX9OZTCscepu8brHuHn5
	kRl4G6AmKf3PGKnqVnqZKgDvkuedb0h6EqEAyNZYhtyFNw57E/cg8noSHeIx9c08/r5RY9aZpE2
	zIJY/2ZFHCajnNTndANQnHx37exJZjxTcm/PuiNyJv7RE+v5VhcFSlQUz6bXGjzeOBxGrTCm6Pu
	Pjfi5k9G6hguI+Bu8BnWAmK19AetjzerW+kG1OwJEAU4GbeEi7BRHnwEq2hhtyjH41R5lH1ZfTZ
	uY5YOBzx1uKddcKOon30RkBXr6CACmam4KVMHRrh827vC8u4soTDt6l+vh5Hcw6gZF8VmH6Sknz
	IB8eJeXzjprxNCB1Gs48RrqtUZTdr7b5L/OlG8tIfWF7IKcTTqw3BddVYGDAFMy1jl8J1c51akB
	Qh96z/SYNZr4/JlyBstSaj0jYxTacb1+ett+dnjriVWRgJ5eysvWB23zNOv7+zOrp27ld7hnpBw
	/7DH0IED0yOIOJfgPRRLy33Gvc+I92H/E8C4A18XUzhNfXtnD7ze9pgE9TTDtKVp5g66t+8Uf3B
	SL8AKMNMRd10meg7KOgJR2hblAN3n7nXc9kma0NG7FeuY8L0N16OFJGOxNtBxOluhqxh2xLY9sT
	T1oA9n1Wpa2Eued1pdn+3QPk5PxEWs
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr123428015e9.9.1798085142661;
        Wed, 23 Dec 2026 20:05:42 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm19936527a91.14.2026.12.23.20.05.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 20:05:41 -0800 (PST)
Message-ID: <9bc3df02-4c86-4a21-b4de-c233b9759bff@clyso.com>
Date: Thu, 24 Dec 2026 05:05:36 +0100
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
Subject: Re: [PATCH v2 4/4] ceph: do not fill fscache for RWF_DONTCACHE
 writeback
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
 <20261221131950.787808-4-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-4-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> Buffered RWF_DONTCACHE writes still go through the usual Ceph
> writeback path, which mirrors the written data into fscache.  The data
> is dropped from the page cache, but we still spend local I/O and local
> cache space to retain a copy in fscache.  And while that cache write is
> in flight, PG_private_2 is set on the folio, which makes
> folio_end_dropbehind() fail to drop it.
[...]
>   
> -	ceph_fscache_write_to_cache(inode, offset, len, caching);
> +	ceph_flush_fscache_write(inode, cache_offset, &cache_len);
> +	/* the cache would keep its old copy of the dropbehind folios */
> +	if (cache_skipped)
> +		ceph_fscache_invalidate(inode, false);


The invalidation is needed: without it, my test reads old data back from
fscache.  But it drops the cached copy of the whole file, not only of
the range that was written.

With a 32M file completely in fscache, I did one 4k RWF_DONTCACHE write
and fsync(), and then read the whole file again:

                reads from fscache   reads from the OSDs
   1-3/4 only           6                    0
   1-4/4                0                    8

With 1-4/4 the whole file is then also written to fscache again.  And a
128M RWF_DONTCACHE stream invalidates the cookie about 130 times.

This comes from this patch, so it needs to be fixed here: a small
RWF_DONTCACHE write should not cost the cached copy of the rest of the
file, and it still must not leave old data in fscache.

Unrelated to this series: while testing I found that reads with "fsc" can
also return wrong data (zeros or old data) on the unpatched base, with
plain buffered I/O.  I have fixes for ceph and cachefiles and will send
them separately.  They merge cleanly with this series.


Thanks
- Xiubo

>   
>   	if (ceph_wbc->size_stable) {
>   		len = min(len, ceph_wbc->i_size - offset);

