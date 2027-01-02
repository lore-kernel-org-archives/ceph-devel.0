Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864414;
	b=PP/srYi8nlnjM9mQk+rFS2GLcUu4+m00YFOme7YL+sLhRaMoRMzn3omv+/Rh8e5eIzx8
	 9MbLzc+5WJmOZVRJMCqF/fCf47cwvprKFT57Hw2LM2a8x78z+oCYRa9HEefBPMohbIu12
	 zAB/7GEr6mgGhueazXzkzOjoe9k/UNjL/95YXb75Hs0vSEWXVxDlbAnwr21e0zdnuOEtM
	 sf/9OK6E7sEyyFh6XH7FrcrvhbUNvn12L4GBCzQkrbGuqNwJtc5jjvEKgDbumyQbXPNEt
	 pAKwQGIDbzi0KIIGA4uKa/+xW6fX9o8DAVK8PyeUdvu33m5KH2ajuzMy/SewBhzlHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TSIuYxESRDbG6LsZa0ty9g7Z3ONHhJypHxeoJgLH8A8=;
	b=322VNPlZUdzppH3WyvB7MYsKXMImAVQtbMWdnGPfDLz3jgaYUmazfSKb0X5x6pWx1myu
	 vTK0yZ1PY8vONkGzw77r+TWk4hp4s/Om8Wd6RthZQiVRyvMK/+x1w/+d3L2/EiFusp3sg
	 it2N80wrJSWnXQHBn4QOYgXayY3STUcNib1SwA8blmXqyNPjm4g5bDuIWX8wBjs8VcSIZ
	 TdLAgLEqWGRQ3dmRSpT6JluShbgmYTmbNg8P9vQ5ejY2GKCDneiqqxZWIVwuCknNGARag
	 j2tDIOs5q7Ivc17Qtlo+o8wj3zJaavsDzTzTlbHqEimp3qghYtfCob4BfJLTFZJACrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qoM8gtsb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B346606A31F
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 04:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B346606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qoM8gtsb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so81832225e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 20:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798864411; x=1799469211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSIuYxESRDbG6LsZa0ty9g7Z3ONHhJypHxeoJgLH8A8=;
        b=qoM8gtsblHUtL29iEMqBjgYizliDa8fWB6RDSuuFyTbNcEGlrH8c0bXVLVFnlBYyUo
         sq1In4Lpby8GiVgfYH8MvBi5HHg1fRNIEi/4hz8zn9DkAM2sP5Y98T1qB8HOF8rnKefd
         EuNCQentL12sFwonJcyfbJDP8gy7duvlY57WXoIeo7QE+zbDDdNn/b28Z8X/1yRe/MzH
         Zh+tbV7zdzgsvSfDHtMV0UPkEUW53kAYyjAeo91rEHU00R/sbkXiPXMzgYveJ2NpCl4b
         yR9U4z9niiHq582tWq8xscHMC+hsL2C2GoeDWkFF5yb95B31oHZOOKpCPOcB078RQpRg
         YCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864411; x=1799469211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSIuYxESRDbG6LsZa0ty9g7Z3ONHhJypHxeoJgLH8A8=;
        b=MNohfbYXNYHJSlEp1G0Qf+Ic2ZI1hCBcQkqIVNP7h+EZBzl3W3Ovu5OFmAbkXotaG+
         uoY9ofVAZg50tIADY4ED3xa9l/5yayNjQvby0j4tFaW6LFYlFaDUv3GhaWuqapDYLJRd
         8eLiRi7gKoqCbmiGEsivUngLR6AczJ4TwDD54X4NSNHyR1nneKr/n2bYCkijFLxHAyE4
         nRwyB43ni69PCXAcIzpMVTfRxXiwN/HoBCigzYtDlzcygAvTnNZpnYS9tmSSxNpps9iW
         9UdyXGRY+vkpbl4mh2XujrpFNP++4oa3abcA18vXe27SWZ9+77kZcoU2bxhVC2LCFATA
         pDaQ==
X-Gm-Message-State: AB4q+uFTzZ7AV8GP+sBOrqxWxFQlIdN8QawAy5go7QQGHj7RQeZfyJBf
	Ei/bHo7p9H6sV6429EyeeCvDKPLzFGc/y5LzoQi7XaD7rg4tkVcFS/H+Utta9zrcqP0=
X-Gm-Gg: AZFdTZdqCxjyHfJfEUkUlAsMnBGm8vTiFzExekALx72RQOMm1cpNTyWF1pRFYC9FeIz
	riE/pqFhO8UjtjgMmXKpy0ZHhdIXRbQUPpKRS3OLqHsVEQWH9yNIuboCoZsdIxwm3WX7J98WH0P
	DFOkxeQao5vCuOFi7CMteDJf/6F3CUl9zVYD0s/CcvNu9d2XQfG0tADQz9puxQu8aaCqCHXeJWj
	efOnq4GKtTqKYJCGK4XjqX0CbwTsPLVxjpc4iUUpq0F0lP9Wb5xyB5tbB0Zzgy/wwKDnBCa55fD
	LkOKjHqjtvNT0WBykFW+eN0wxt5wMXuNAJTI5LYf9pVsUgyhWSbeijoz4tpxNyqglE/mzng0X71
	3tRp0oAmM2sUH7BVePTJANF4OeWRzc5NtXKEpS7AsDCgPZkAyssazVt6nI+EAxGFfLdEmB8frGr
	dT3axTZUQTpFJGyDjUedMJXBQQrji36LyMG/9j+tqmv7stYcAzbR/27TPDPlqrR3qLuFZ/bCh9b
	1pNBk9ZDNs2QHuV/4IEZTGnMT4Y2WpncJ+9420FWZ9lcE12LNErlseDWpGTfyq2h74mtJWAXobm
	85nMB6d8kwARlZWOD+dkDV0ZMXwBleKLT6pYuwiwOzIGlj3RrQcKB30Ur4QgMvtMF1UyRBYo1ts
	K42+P
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr536660685e9.30.1798864411658;
        Fri, 01 Jan 2027 20:33:31 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm61656560f8f.11.2027.01.01.20.33.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 20:33:31 -0800 (PST)
Message-ID: <f0ea0eda-9b84-47a9-bcca-80997e674446@clyso.com>
Date: Sat, 2 Jan 2027 05:33:25 +0100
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
Subject: Re: [PATCH v5 0/5] libceph: support pg_upmap_primary (the read
 balancer)
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi All,

I sent the V6 to drop the 1/5, which will base on aainscow@uk.ibm.com's series， 
and 2/5, which has already fixed in the testing branch.

Thanks
- Xiubo


