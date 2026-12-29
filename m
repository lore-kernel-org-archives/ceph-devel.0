Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506115;
	b=cD+C8z5dufpmphfPuTaO1SADXAE6zbcQCiPOMGPc8Jht9O5XglRle9yBiwfWp4leNW79
	 I3xeUYufjGJIDr4fwRAoneyjcST+YwBAZpMlHEk6axS+jQfZ2HZU9XqslObnwKPqLJc+D
	 aL23vwrIzaLv4rYjd/JdemJLYsuFAb2ibRdMuXMZm/mqKrXML/k88tcvu0HoSzpcTuKhM
	 k3B2HfgxPPeqTF+xq3h5p+95gJAdLuj2rFmkm48K+os/YNSNkvJ2ug3JiLqGB2lxlm3O0
	 kiGGxXNQFawQ0Z/0eoyEPGyzuVVMXy7ZCfrdHc06+Mst0AV9Iy5aVVyEiVmmxrLFu0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
	b=tFsjSQ+rxkzGTT+QrHUL78alHXJV1xOG1Xr40cosJ026ySpJTbqDU/+QfcrSLc3yDHFu
	 ph0ZEdjyeoH8lgZRoevi4xRFxnLoMqkVZQ2Akr5Q9/MZxiLGBsZHOdmseI/f4n8XJIjof
	 UPKT/lIH25gi8Vd2G0oAULlOPMWotRXR8rwV9Fa0EwYmOK1fnBgiuyM33i60/V82pbm0C
	 f2RT6Xx6pKvtwIaevi19FKSztu06XaGHUfcGcB+MuaUGy8hGNxFqkhjUb7yWdbtEMmEdR
	 0R/igx2htIfnn5FblSIBGtb7HqhEVFVhkD3N3f520+Yp5PfoCi8D+oJkI6VsfQdzA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JKBv6Gbj;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACC1606A68F
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACC1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JKBv6Gbj
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so34237625e9.3
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506113; x=1799110913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
        b=JKBv6GbjK6mPlxHzTOEo8xTngOaICCs3zlLcJ5txGpGo+N6ONJUVdQykjPLYMrQ9On
         QRcy5lbLDHCej291UalWWD57ctcjwszAjXW0+uOb3lUdxtcwJ5F4kmcblisHIGbDCXUx
         SmM50tPNdswVtd+AmXgWHQvN6cIXu5wNbU0+IFYqchfsBnioIqfv0ek886P2NvoP823z
         a5YJn8yhleXBUu/AprTUNLHrVJ+emSAfFuTWXuRq7smQCehLVkmbCw9MCZFbgnhB+mAR
         P8f7o9uob1w9Q/zJsVRYqXLiv68oPmBsyJHxJg5mNO/e2buf9A5hn02B/1OqZiQLOnsD
         ZKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506113; x=1799110913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Iz8GL4s6OzjwAKJPuKQRaSvIkBDvR0MXnlOxxLB8as=;
        b=pGmJ5wqn2ToVq/DiDCCktjtb+X+E2Fo4d7q9FETfBc6Xtf3818UrRztU9wjPHvo9fS
         WbUiJxcinwmwER+pM2fxu8CBTzhf5JSiaxBOrmYsSh7GSR+6CNhbHa3lBXE/By8lKW6o
         u8VzjmhyjopjDmTHfnidTDFwj7vhJbusSm1Mjs939z/HwyDzgPf5JWCNdqYSZuO36yb/
         i9fj7RUaZZOOL7Beo3bkwAyGHQ3ceW6XCBMnYk5dEcP8KJ2wzSAupw85RgYOJyiogg88
         ym59eBGmPnS89muc17NHsNqbpSXFGb42z+k6cFo8fqpa194f8Sir/mUVnsirTzzFGndA
         aHjg==
X-Gm-Message-State: AB4q+uGY4zYM+tB3WOlgmHen/GQH9vovhz7d+Mb4gZIwvXJ7O49uKQON
	unJLegOzdE2fpqQEserKZTNjEGACfEyhNFk0t7dNXCS6RrdDkxKFz8BcbHt3mTQbso4=
X-Gm-Gg: AZFdTZdeceUdDLK3dPe5MqW/JzuCsgIP2wIA6hrHjhh7tqCCxOLIxuTpVWE2HYlVmyA
	BDY7N4DdmElF3JMurbGE1P9V0K138OF/4v0NfGsWn52yzExrdhVcHLywOwnjtOByAPuGPuMB78Y
	Z+0VmWG4NUtD7teIqvcnZGOowr0Lfxgl6qiGZ95q0yJSyVVO0us9mC0cH9aGHkhoVbO/jrvLGnF
	kYFyUtIUmMNgxhQyFBGtq65d30BjFOrJ3wvsY3wmkRgS64FaUztm5U6axpIAPFApTkurgcxJv4G
	1ja0g4SXg1KZwVHT/K86GC0lZbzJpZyY7lCYSedeyqCvMn0ywykBXCPUM8k+J/s4YaK4wDdfkHf
	JPbDZM9nU8Aj9hsaC7mpc0Oqn8QO+Xks7ZbkL34/MDfeQFecRtmVQxTLuERA190WuKKAsJgdFyY
	Ajp+OhskRaWgznQwB5EMitVy6ucYfAlWurjRVNPcqhbM8LJj0CouRdZ4FwJmUaXFpdW5AgaHiUK
	moQF/fMWjahF4tHF+kEtf9YHUq7maH4gaWHmIt+ja9+9Kt4PnzfhK+YMsEaPukEAdoAuWggiXTp
	QzQMFTOdT4YSjeMQv3Wzpf3nEj5wJGvELlbtHCZPS6xNVrKyyDYCyj7AZE3pKJAdPDDUTQYo2Oa
	/1MdJHtj9p2u5pmx44XYGkrDnbSiz7NxPW3BbgL4YrGk48BaUR/eTLvPEbgvcdc3VvIntG1ZyaL
	3EDCce
X-Received: by 2002:a05:600d:4:b0:4bd:df9d:577c with SMTP id 5b1f17b1804b1-4bddf9d58e4mr215176785e9.35.1798506112903;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm193067945ad.60.2026.12.28.17.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
Message-ID: <a9524170-ab75-48f8-9c9a-a39531483ebf@clyso.com>
Date: Tue, 29 Dec 2026 02:01:48 +0100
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
Subject: Re: [PATCH v2 1/2] ceph: do not clobber writeback error in
 ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
 <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798169438.6B2DE35B.001.4jwWTR4s7Lzbr9@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

On Fri, 25 Dec 2026 11:30:33 +0800, Daolong Zhang wrote:
 > -	ret = ceph_wait_on_async_create(inode);
 > -	if (ret)
 > +	err = ceph_wait_on_async_create(inode);
 > +	if (err) {
 > +		if (!ret)
 > +			ret = err;
 >  		goto out;
 > +	}

This one no longer applies: the testing branch already has the same fix
from Andrew Morton, 0d669be7d23a ("ceph: preserve data writeback errors
in fsync()").

The only difference left is the "if (!ret)", and userspace can't see it:
ceph_wait_on_async_create() is only interrupted by a fatal signal, so the
task is killed before fsync() returns.  I checked that with a simulated
pending create, and the result is the same with and without it.

So I dropped this one.  2/2 is still needed, see my reply there.

Thanks,
Xiubo
