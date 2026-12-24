Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077874;
	b=h1t8MSdsCTBcOljZXzq9ISgNLZ48wW5ZiOgA+5a4JGZ8iaLUr1WuZvlG5N0NhsdIow2+
	 GR4hDurXXqIISD12f/Q5NOOaaOl8Q9ymTxz6cJnmsIgN21KxsX+njPruVZRFO2q6yeMXF
	 HXDvZamlIqP9MEP89WMbt0h8Ndryic7p0ZXLTzzPMjxNV8GuIZUUNSzKP9ojbhrWUiiZA
	 x7gwC1tglNtT/s/iXUNgzd/JTPmy4VkGQNxrVeFVEF3Ys7l6ugBz3Ngw710kA2LgM68vb
	 0fru6P2V8N1Ulo0VHNQobG3e0jPvaX2+tOjTUwEPe+nmTA4QbitZQ7daw1gazjXDO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SSs2rwtXBUrXV29XcldMiyDceejuVQYWx27pUejiYH4=;
	b=n5FSW0DN0uqtoAljFaEmtuQAe0FrcXpB9HqtT+q9TWwIrwwP7BrqNyT/JAR36so3RdFF
	 S71dtANtCZFJHT+5AvEYn8Km0FQT0WByP5EvbHupZD8EAeFkrZtjpRr47M8bILSROvOmU
	 OJoKHvNSAKFaoo3qWX602hrWNkuo6B83hfSRvn7fYwdn8Zlg0LH4Yx13B5uQS+5fpzsoc
	 LvD8fIorU3U/PonWzBw/RE4YkygQk0zbGJfqsG7FixdGTHzv77NosMcXenXrrNqSkeb+i
	 EbXCCuGR9inbEJCbfudF/faIYuDxk4LYQHkyZcdUrsa8WtFzS3SDrPUdCtasJyvli3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zzqk4h7w;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A160606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 02:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A160606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zzqk4h7w
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so16821905e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 18:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798077872; x=1798682672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SSs2rwtXBUrXV29XcldMiyDceejuVQYWx27pUejiYH4=;
        b=Zzqk4h7wDjBhxL52XxIlBk5YbmQa9aK/lnu/W5lmf4PRxhijKQOi1dxQa4WyC1vgWc
         qxhJwVivqQKCsRMFxC8el3ffGm6mgJk6O51ElAIRql+aA04jIRyjdJVoZy6rdVdEinG4
         GbsnwQMH/g2d8oFAQIkZQUYWPi3pcYPIDwaRxuZppsOr6K6unnY4WqLK3pYplq5bgSWE
         TBR/XSt7f2sInb+qU9qsWi/A3tVuKqp7DKttlC7OSUupTwobNs/+w9bYevA9KNQD+Her
         NjLuKu2SaqSdkz5xiu4uOk6J7oG1sm3oOTSA7qGN4pN+njS07yZ8JUhXkvO+fP1fa8hQ
         +vjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077872; x=1798682672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SSs2rwtXBUrXV29XcldMiyDceejuVQYWx27pUejiYH4=;
        b=NEiDAzDG2TwNwnLCLdHmqefk1XMdx6MIIswf4unFfc8ZYjJKGhNaZNESPKRTBrv3HD
         +9PtvVIcQDzflQK0rtJpo6FXGHvm05u2d3eJ3iFJg7RBhCJh3h4tVX0WQTpNg6OIDFfU
         ZH6+m8N+Xue7UIK/D1lC9fHs739U6t0PAfNo2JdYzoP2cH+jsBXZKHBguHbEpr9MYbub
         IAMqnnlMODClzZ8/m9tVRmLQqzhreKPLAnfYTbwgsT502VgYQYUQ/AomYkD3S3P0XhaJ
         2OQpkJKhJ90UF6hMMun/mGSRP8vSuQsihNLgzzCAqTgb0NqouWp+PvU5q6pFcQeYgsjK
         dWcA==
X-Forwarded-Encrypted: i=1; AL+hErHr5K/yc43Xs6rOh+EUsSiWfXdlUsssBO9ExgF4LvpWi37EeJWkQtcjNR6iObXcemBiFFKI3Qkpf+YI@vger.kernel.org
X-Gm-Message-State: AB4q+uEe50N0lr2W4HrtN8hO8Q+UixiBGJjs6PcQiPG6NlpAkucQ9Gh4
	dxTuJ3wv98YVbmtJffmvQkh2hj8PRELLrmYlUJGyzNGy5ub39CyWsVdT4B5vYRT1KLU=
X-Gm-Gg: AZFdTZdJTdI1YI2wCuK0zBgguQ7HmFjoPOd2IP4U3Q2/wfoMHq1RrspkPpwd2z3MUNj
	DJYTTWzc8SsUbg7vlXIeDJeEpyoBHeDvnPJNe/TL9hau3xNudE81LWG76Hofz0hg3S49oRsabVR
	p8HQBwIz04bcxergI80Jl34wxoQlEoT296TAwFRwEDE89tpw2nhv6i/4nkgtDhVUEXrdHcPvm0e
	YZ11wjB1qGcYRJY+gb3cCw8PqnAq5UOrpMZW28fhD5CTsg+/1mOFC6Bj6iq8DDzYOfUgvN/AVgg
	/nqxAxjyXjcJwf95HIK6G8WmsNKyZ8dZr3OLVTT9qTQOokWDPRaOiqavPmy1PGeHtoa3D7UwW30
	X/8+QowS7hPpn3sWID0mNO5oOmBAJKd0hsA39CzGHD9YwU+xTig1afEXzwpX/7Q8UbPCKpcbHhG
	/aEo3+1lB+J/7HzB/Ytbz6EgP1wACjQvt0TKBv7xUBtR0C0FCqLnkUFHg6YXahbXaZx4a1yd1ZQ
	KlHrV12sFtL5sQ0oue/X6kS6YwSoRm4o565cgXfgI37uuhOdF6s5+qmtPUqZzYuehZtiCjc+Zbm
	vNfBotp6PLtlM3ORH7/FzhbAh3HbM8jKv3ijux1ey4ecUfh7ioS/CiWYVsXo3D9oh76e/EOwSoG
	xJ14OIUBZXXnh+4jDwmARBXB8noaFuaQV90v4EEtGvUtsUNOBDZ/HaKfhNH3lztLUTQ9co6O+7y
	lvYRVzyF3uNtIg27IxCD1PmBWHKyeJ
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr109282555e9.35.1798077871892;
        Wed, 23 Dec 2026 18:04:31 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm21338874a91.17.2026.12.23.18.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:04:29 -0800 (PST)
Message-ID: <c4d3bb24-3555-402e-86f8-77d4c6f777d1@clyso.com>
Date: Thu, 24 Dec 2026 03:04:26 +0100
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
Subject: Re: [PATCH v2 1/4] netfs: pass the kiocb to netfs_write_begin()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> netfs_write_begin() gets its folio with __filemap_get_folio() and
> FGP_WRITEBEGIN, so it loses the IOCB_DONTCACHE flag of the write, and
> an RWF_DONTCACHE write never marks the folio for dropbehind.
> 
> Pass the kiocb to netfs_write_begin() and get the folio with
> write_begin_get_folio(), which turns IOCB_DONTCACHE into FGP_DONTCACHE.
> It also passes the length of the write as a folio order hint, which
> changes nothing for mappings without large folios.  Ceph is the only
> user of netfs_write_begin().
> 
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
Tested on ceph-client/testing (52117d176e39) with KASAN, lockdep and
DEBUG_VM, as part of the whole series.

And code LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo

