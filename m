Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385533;
	b=TI0y0GrXazYaAZ9UDfR0Z+F9i40U4YH+Tc6Pp+TqakrNVGxB11D8cLvpVQ3epYrEJHfM
	 Q3seLQwe2KWvwDUo3cMXX528WmVKSwwI38IZwsQ8Mid+zaCUpHeQooKGMDUd4RAQPSXto
	 mbUip5uFtFbFmxhL/C0BWsa3EMqUls+kdKqjO8L+Ee12HWKSfYC5QOP1rAofNSJujGzKn
	 iSTIEF9GKbOjYhqTf9o/GBu35EhfmbnFRKbpNPJnVrum7GL6KtODUtUXPZs9iYFVHhTGs
	 6MI6mhuTp6mudfXa/notf04HSKAhihtUPw2wsyw+3SPXe8Y3O3DGc4GIE7lMszAzfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r569/h6BgwyRO9snXKh5Hia95ZC9MSYV7lAVeAovbGo=;
	b=0/0f+f84ZBoCmN3iBk1uhCj0f5+freV8Yvor+jUYLip0L7ytFhdeohcdsu909XDrcQqG
	 Kjxr/6FpzCKb6IW4kSA0Lhh8lknMOI2uJAfmomHDHi/jKHIfy7SNYCca3AF7vLHQSdPFG
	 NyzPSi7Lza4Ka9Q7T8015gtuUGezv53w1ps3KLiJW6QI0J0xSVkB37M1e49gw5/Q5crMc
	 T0x7jvgiH2d/n/dU4e/7VB99jxd8v//adAr5+A87Ahp+82GbJWfgkMbrRm9uskb1sdYSy
	 Zcn5D1l5JqhAYlUNnbnZmfr3umwp6DQ4UJX88YqwDHcH7+VRnNvYBXlBe+0F9nMWosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qDRIq7h4;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B150606A686
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 01:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B150606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qDRIq7h4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2748365e9.0
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797385531; x=1797990331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r569/h6BgwyRO9snXKh5Hia95ZC9MSYV7lAVeAovbGo=;
        b=qDRIq7h4R5DEwAWd+wM5YqfkubvvNFCyZNoBSN80C0WesT3a3iSlFeO+o14euwXxjC
         YqovEk9c44VBqn0JVr/p1zg+MXoC8vgaxtBfQZ3m0Qe+LUYcW/QvIlXWrLrP4D0jU4aI
         1NpObz7fRutX5L8+wgycMxIi4quQk4IfrNpy77TA+uFtZuR5Tm0jkG1YYKvmiZMUY+sC
         pvS07kBK8axNa45r7MVfFF4JJ1AkXMxUEZTjBdbV11TZ92oOhRhVWw3yTAUH5jQWTB5A
         ObvVgRKSzWWtompYmxlphGoFknMS12RNeCFykFMy0/pFfREwwISj9cg8yKiwfz67lKmj
         gD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385531; x=1797990331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r569/h6BgwyRO9snXKh5Hia95ZC9MSYV7lAVeAovbGo=;
        b=keHGTOXxWkuxlPixCvB4HPNXubhBdyMNoJYEi2NTmcK81cdfnYbIom5lThj4jqh96l
         S1EFYUhgWi4UlDXRRXxW1vMZRmdGBgTuHJR5v3Ru3t3kTcY8kheNdZpPXgI285wmsnOi
         PEj1/V4pY9fL2dqK3fOGf2i73vj8WAN1HgsjGjYn0nzavkXyCo9q9vml+oQW7zBQFkhn
         iWQtjBUMr2M9IHvvH4B0mDV81ThXMq+1xb3s7pXeFQeeJBc9r7coa2esVaOtj4pH1JRv
         DYIjENB0OlGWazV9RywkhMEyMIRTIOFEp6YWKwBc5DKqBijT3mgKMAUGTkiGgg/8kMcz
         dFWg==
X-Forwarded-Encrypted: i=1; AL+hErGeHDAQV6IRAUJUhWUyZEpv8C14cncIFE+Chw0RSSiT8eZGKKDJwINLCUN7jFGD7crAt44WsNcl7LXF@vger.kernel.org
X-Gm-Message-State: AB4q+uHVSi+ChJzn7BAhr9AKcfT3b2Feuhp5rF5c+ckl0CDNp67iX/2K
	MgB4f1O/hKcduSUy2sJZrhTfHXyn/Olxhd1/tve8vumJAydVkMsQOMDNbT/ebRH1mEg=
X-Gm-Gg: AZFdTZfsjpAk1Vdo59SA5Ua3Wz1ffW/ioooZrWbrM7htn1RYNC8q2ay+Fe0Fct+fc0S
	aMtHmF1cCPkR4p03hVQ8wKKktC/NILQtqShLWUoLSP9sV4HOIXWX1uMxEuqzzEqIFvLi89HTDQX
	nZYhsFUxjBdeD18D4JUnM5XQkVGWUZMQLgrBKQRLUjQxt6p14+3Acx5hi4UiB9Y/uaKKGpSUrbW
	Xv3LrUGDB2nTwzdT/FN6AeuFlHyGbaLEqIz5Gfa0FJQAYB484W9uR3sk7JiYAVnUrNtWvGg/oIW
	Rkb91pOfpBqcGnTidTW8DjULkTtV7UmrDd54LiKUuiNOpk2d2qFkPHk51I3rWnoeR+Lq9hbpMi5
	G/HPnrB0VC5eljyqwKP3RNZC/XkFFZ/jvBdkI0rHOt6ZJTkEXbpU6SrcDWVqfJ5YWsrrHFNmvdk
	Quk8hoQqt7CV1AvGmUU9lHT670prvuL8Y53GAUSm8cCjk8hJ45DqIGZaj2s6LHvs+TXmLb151R+
	Qv6cHkJI6zJk3mZGrqNXKDLSZepMqCxo25/OLDx5CXrkk95HUoE2BB0OOpftkpIVZBh4WBoUIH0
	1u2yh25NFbNu/t3qZpfreGDpCwFHxcJJ8R1ZhLrInFbZE/W3NjNK7E6V355kLA7A4nKq+qlh1es
	pYg0GZcv6C60BUNpg4B6e+AyZ9A0gct4sEKgHwBRd7BJfrahzmT3yPnNWTCKCDQAMgXk2EvFO3t
	bMMS9s6fk=
X-Received: by 2002:a05:600c:c16e:b0:4bd:8d8c:26c4 with SMTP id 5b1f17b1804b1-4bd92cfe502mr18162065e9.6.1797385530901;
        Tue, 15 Dec 2026 17:45:30 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aeee62fsm472983a91.0.2026.12.15.17.45.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 17:45:29 -0800 (PST)
Message-ID: <975eadb4-8f30-4d91-ab64-4958bea433dc@clyso.com>
Date: Wed, 16 Dec 2026 02:45:25 +0100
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
Subject: Re: [PATCH v10 0/6] ceph: reduce mdsc->mutex contention in the cephfs
 kclient
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
 <20261215134121.3657375-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215134121.3657375-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex

On 12/15/26 2:41 PM, Alex Markuze wrote:
> Hi Xiubo,
> 
> Patch 4 makes CEPH_FS depend on 64BIT. A 32-bit ARM kernel with
> CEPH_FS=m today would lose the module on upgrade and could no longer
> mount CephFS with the kernel client.
> 
> Please respin the series keeping CephFS available on 32-bit kernels
> and preserving the full u64 TID for request lookups and ordered walks.
> The existing rbtree supports both. Just dropping the Kconfig dependency
> would leave the xarray keyed by a 32-bit unsigned long on those kernels.
> 

As discussed in V1~V3, supporting 32-bit will make the code very 
complicated and as Greg and Slava suggested a survey about only 
supporting 64-bits.


The slack: 
https://ceph-storage.slack.com/archives/C04LVQMHM9B/p1784170620800369

The ceph-user survey: 
https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/TS76UPIFI44LONMMDQO4Q2QE5VTJX7DI/

For more than 4 months I didn't get any objection.

Thanks
- Xiubo

> Thanks,
> Alex

