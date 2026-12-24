Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077933;
	b=XRgQDNpsw/C2yfphuYjmXNof7DnNd/hooeTVAa/Tsyyh2YooPb/9/0zKMGnBomswP1wE
	 yK0lYA5rEWQdWCx/byUKdJoB7nPvreswuDtDH49v0p+Rbs1GIB6OEu76ErvE8eANPLT35
	 12OHpnWlwRBJhQk2mkKku0DFkkuHSXuYILJp61C2sfeivWHu4aVUiZotjnzS7DHv/7DKq
	 KGQWbyRo/DTQltf71mUcRDMFPrxGqSRkoEkB+hAYxYa74fnZ359/cexJV7ixKh6vkOIi6
	 Vk5XkY7OFBPiy6Qcu/aRGcYAcsZG1JrzgCgnypjGSjlM7oZolV+EiVEgryoc7fzCXLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rsQX+1cH5ty2aVMbz0cTGE/C8++4H41YO4FtF5hJvnM=;
	b=S0um0Rd4GE0ZXUDIGmUO8kg+F7BuQOxYUdT2efCJTiAfnGBO+n9xEJdCZgYao0eGj1aI
	 BHIjBREJrUXR8HQlBnJ/m3Y030Pp9U5cs7Fs1mylhyY2Orw+N+EW34d1P6jsufueI4ZfE
	 Vx4ZP3goeqGnreKr72Dv6zGVeDOSDwdnuCMoz+4Nc0jHplC8EpmcCWpjPBp16ldnLIbZC
	 unEZbHUouP7syRTqcdWjftWZrssxXGSHSvCbQiAPSM0kFZsxntTyTgnaomp7OnpVJUViO
	 zYGQ/lsNLBeyRpNjKvWbU5WVljhW1Kh36zU1A1/FUPijNH9xemDlRj/H9v0K+KF5Vtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lM27GNO1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F920606A31F
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 02:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F920606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lM27GNO1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso21274215e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 18:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798077932; x=1798682732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsQX+1cH5ty2aVMbz0cTGE/C8++4H41YO4FtF5hJvnM=;
        b=lM27GNO1yykVmuwEP07SpFbaZ4YrYBbn8sfIa5TwrfA6yoZa638qy9LJqCn7klSVgB
         462lINdaOhJyUk20bYVA4zfn0lNijJbbc+Lv14acX64N/5rJ2sFB1BNGXzeLuzdpE//u
         DGsQKlhMO6v55U6iRbYX/IvthX/EYg51nfRL7An0iyokw438JtfyJkBFY3wvzgiZnQzv
         WT8qaIE8+j1VLyeqFI4f0BsKoML3UBVnK69i1csYN015uMtdDKtWAACV//v/MnZDI9Bl
         JuQNVj7L91xY8LQW8EF0Q3ZE1UNNVZCHgfLgtz5AT4t6To5hM1gT7/5dv7lJFIyhsQtt
         T2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077932; x=1798682732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsQX+1cH5ty2aVMbz0cTGE/C8++4H41YO4FtF5hJvnM=;
        b=AS4MpDr1laQjRdLOIgoTjSHPWJ3D23r6WkrrNxNAks1BMxpsmTsCRkeaYh+Ze0VrKL
         4rpQaOZy5fYcd3dXLS9g9VINyh7cNBsV63bQ4077cpjvZus+rupQmA/qxTO3ci7mHdzj
         Fq+uTqgSHOI5I3AK9H35AhfLyLiGS3QTLMa9MvPA2Q/7LJ93kSGqitU9NyC7bRZ0py39
         KnsNgMK2V1cSLNRrX3MH1EnoW9Fv4/ez9VMGksJP2kCxmDGoOm7sErS8d3NVZhd6nvOD
         Uty3Y9O8PKivNP2IEpDXHeR+IX+vZnTu3cdc8M3Er2z34tb97yYuXnoFG9CI82Otryn3
         i01Q==
X-Forwarded-Encrypted: i=1; AL+hErF2SmNvcfWmVils9ZfPWkRdcmlsrsegVijv5TmaIKmxoI0efR3y4pX7s+A2/Z3eEBZSx2UZI3xT1oCo@vger.kernel.org
X-Gm-Message-State: AB4q+uHbGL1shJvp9ayTSDdFr0g2XVDoh4/FZH4clkJ/8pgIloH4/5I/
	cYaRXpOVV/uDLeFEw3EfAo0ZJlQu4L82WUr3ScaDMJVlR493WDNyPuRhlXGqlQJaAiI=
X-Gm-Gg: AZFdTZfei1icJjqUroQE/ldxMSPWY1I4HvkqFgMs6ftQTmjj5P9PXvv2RBENoZLNRK0
	4r5dCdhhDw3tLNuEoCeOKQ3aFH6HU8ZazDXB78kz263ALWaU2GaHHZzuZnieKc3S5JTdHeqd9Av
	usWLT1/ZIqyGgPVB17LcRNm7b583qxqRJIHNVDTcKWh0+Nxe+JQ5EhZTwfz8g1K3lnJDXz0/z8w
	5EkpCsTHE13xgHPOkaPZ0sXbhI37tu/fhZhtqqjO2gCupcIqVE0UWPGYXcVwVWjA2Z0MNs7Ddr/
	Z24wm+M/8hmOuYhSm6kEKvaU+cNpuWDAow3UoXhGONwIfbrlCaBwvMqqkHO9ROE+s4QdC5Z3J4c
	78juKA3LSodbmAdddzZnRTnDHUlAbo0ZCMdoDuV0HyS9peqVIYjAJ77KsqgyeIpR+wFtN5BgjPF
	fP7Bu45n1K1s4DLuB+SXGb8ZA/jUCesuzUPUkpc4YyhapCUsKdWAB5PVU1eM/YklpqYOMwsSBNe
	ccm2vD9XWVwfRnCmq6VCUYUZm5Q8p8kxze1xlWKHoXHpvL8HJAgnIKJNyf8XN5qzVzr/1odIJOu
	IncsN3WNaB96/YU1fszQ4nNVW/LmPZK0f6+TMr4ShN7Q/dwW15zjUheNu0x/dlT8nGyA/yaf0pn
	zJo9IWHRKuiEaNPq4CHfMBnUf1fxVUO0TzkeQH+LY3Gc6ttQj+AE3Rog6cQztjBjazWLYMacZeM
	/8YHfRCdE/z+SW2Ma5rFwXYms+GmQP
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr134801265e9.1.1798077931737;
        Wed, 23 Dec 2026 18:05:31 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm103615435ad.21.2026.12.23.18.05.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:05:29 -0800 (PST)
Message-ID: <68f45a12-5130-4ca0-8d7b-bf604b95dc1a@clyso.com>
Date: Thu, 24 Dec 2026 03:05:25 +0100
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
Subject: Re: [PATCH v2 2/4] ceph: drop dropbehind folios after unlocking them
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
 <20261221131950.787808-2-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-2-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> writepages_finish() ends the writeback of a folio while it still holds
> the folio lock, so folio_end_writeback() fails to lock it and never
> drops a dropbehind folio from the page cache.
> 
> End the writeback with folio_end_writeback_no_dropbehind() and drop the
> folio with folio_end_dropbehind() after unlocking it, like NFS does
> since commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE flag
> on the NFS client").
> 
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
After a 16M RWF_DONTCACHE write, cachestat() still shows all 4096 pages
in the page cache without this patch, and none with it, with and
without "fsc".

Code LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
