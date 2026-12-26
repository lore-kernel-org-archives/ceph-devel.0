Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283425;
	b=Py0oVpCiI2seCBzR11xpVEeiYHxt77Ia5hI3DvkRFRo4TFnue9S6Joae9nvHc315QgtK
	 hXdu6Xqq2LbRz+22bOeBEkc7MbB6eay3xguqMUw2wn3k6IIi/1Rqx+osmmPJa/HKNp47J
	 516NBsQ8qalFsjFvU9++/Ip8quEKVy09a3lRf+6wdNb5BR81hkrK/gysLYA13fNMq2FgL
	 dzIJ/qhIuc9P1y5sRgUg3YUC00tmn59gcL+nRivIG/wtWWei4dZGUHweuxj1Vt5FwC/OU
	 kjpiVMuU4Eg2efFRafwv45WjrJROV9Y2hea88w92oqIhZaSzIdy4u4WHRtnc4dVeYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
	b=fI51kLH2ZikITZuIBnvPM44ADwrqDUr2wWpgIuedYylNeUYj8T0Y17OGiSExIY7VAsFp
	 psDBCP5M1wpYLu55wWAUjAlcRklpPcmZQzu2VRPrY5HOn6GNHceTnJ101iBpx6CXHtUvU
	 7hNx7HO58FpRcw1YQEXdKna9VxDnNgjpWwf/kAba1wMGXpqcfQWa+aYyQ8XswvkIIo+G6
	 NsohvnQIBilIXxW792fGIPJfT1jW2GYU0eH28aXHhk2xn9fh/xshColeMM41ovaFAmmks
	 7TUETQPli9wvuzlSYa41UJN48guqweFihMOlLJg9LVhzsjURlLQWhCNs64SKUMN774A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=EVFrcNL0;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4CF606A322
	for <ceph-devel@vger.kernel.org>; Sat, 26 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=EVFrcNL0
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so5236265a12.0
        for <ceph-devel@vger.kernel.org>; Sat, 26 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798283417; x=1798888217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=EVFrcNL0hnWZ1OJ5nL3Yg6fx60DiZHii0SWpTqTMs6BDjxBX0eHjHV6GYQEDGblYKy
         mcA/AKvoDZkIK9LZP/Gki6YgxGG6JelgEX4UZ0pDp+88oep8vD6cWEvLnq8VREtFwNI2
         fssI/Nsx4WtKVtpHOoAtsY3EqlnY7Zpem4lNk1zydoYTGZXGcs7QnvRm3x6goaUN/BnR
         u0WSHot/0VxJrifMeAERJUDqD5ZpoP+jyOnFTt0qArixpDdk6oS10AHhXZM7LboL43vS
         tYKNPVCdcgiGEUbwfBsjmUwnMWXBKdNZJWqIXo1AHMEtY0fFVUVPlvFQWBkYC05RP0am
         7sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798283417; x=1798888217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=iM66IulQUDn8p09ZPOXHSreuaoOgMb1f2+b9hiTi5ORY8rfe+GfsC5nJWAvG3L5nWC
         cApMzPowb/47HxBqfWnN7MS6e+vjWo0O1kPInGYblcFqQY5xIczqGVknJO2myhD1qTps
         zFz7el5fI+OHTYTH6TUIddQJj6DLvjqvj3CpepV5eNkZ376LicznqmpKWO/Sw2N7pgSm
         Os2cA2WnDgHEpVscyXyT3aB4hkGoy5OAoO2JAkJOly0tb/3dbU6rF/V30fK/RMk3i/wV
         gXv1xOxabCjkjeXaM76xE3bsIwPk3QRyUISrXIvsK6e5O1GGT82ubQKRX2JF9dFgSINe
         Qvwg==
X-Forwarded-Encrypted: i=1; AL+hErFCa6vrbDjgZpIZBw2H+R/MOmArxxITbiQ+4CRHJ/fiY3wbLQekLDRnszu6w/sTTRRydlZxGAgwKZc3@vger.kernel.org
X-Gm-Message-State: AB4q+uE2faTPKwAYFac7mYOTft5J4lSOHulAZz/IErXJ8czRGak9HZyB
	OQpGZ9ga7Io5ghkuUvPclIW7PfcjpSo5bf8nVsM0VEcz7lgypmCnZAdPgsTNkaWjUSY=
X-Gm-Gg: AZFdTZdFrTZpz+4jCGdRtCWxKAs25KdNlBbn7JCxLRFd9ArteTH6YGoeePKWhoMIXNC
	jNcC/HoHE6EWI5Dv6hst+FTmnuSAr8QGDxdXJjeMAarR/pQqIEIQRY3WcLgENrRjnJsFlD8jcIO
	fC+207Ed/I1EkB57SQld2QpJv/tVbmKzjWMrN0I5WP3qOK/hWbJmQQp4pMADIv98m21zCBh9isd
	5VWjCnnty/sqoRKshojForqHkrYkDtMm0gFo2M/8Mcn9z35PYTlp4LiCJvZL9mZ+/HNIR51ZVnR
	6vLIT13ecrEjxlZheTeffZNKAEbE+k4JXgMdXI7lKvX9sWX2kzbwqeDYlnZReIKkHDoYagnudBK
	lZfGyXYwT7ZHe57GUw+GjI8r77LNRupAsuCY3zutRrdJ5YcGsH3JoLutXexM9LsRBewnSC7QyHZ
	FGlq0YM8njq5hhvsmELrcejvkPzN691g5LU9P4ROIf94J7lWZH2VUhdp5WvcC7tG5KcP1fp6Wp0
	b+RNWDg97at8nZAuTCxE1c0Z+bxUBlauh2Fuf/VJRZ0ZKX4jznm+te0PtD2pKbhEU2id76ixh68
	RF/FGX+gW2S8ZiQoamNknqwHJ2wRYYHW+oisuYsdx6OwCe15H4r/aGmxLA5Xi+onUQ6wiu3fnhE
	eSMuvyOAJlw+MaaWeee6GhaOFOtB2SekqTavRaAGEVjupFsYns2+wDSyt2QMPuY9OpGtm7nuepP
	cUN85P
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr7074335a12.40.1798283416837;
        Sat, 26 Dec 2026 03:10:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm16562033b3a.26.2026.12.26.03.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:10:15 -0800 (PST)
Message-ID: <bc20bce1-33da-43ec-819d-051b5b2ec79a@clyso.com>
Date: Sat, 26 Dec 2026 12:10:07 +0100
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
Subject: Re: [6/11] cachefiles: record on disk that the backing file got a
 hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
 <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
 <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 10:00 AM, Markus Elfring wrote:
>>> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
>>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
>>>
>>
>> I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
>> exit, so there is no unlock path that a guard would save, and the
>> memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
>> open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
>> scoped_guard() anywhere today, and the other four users of size_lock
>> take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
>> shouldn't be the place to start a different style.
> 
> I hope that development interests can grow also for further applications
> of scope-based resource management.
> 

Sure, possibly this could be fixed in a patch followed in late future.

Thanks
- Xiubo

> Regards,
> Markus

