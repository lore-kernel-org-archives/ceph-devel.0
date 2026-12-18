Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559260;
	b=L91Bh1YPLG/zTIECGUy+t1M/lyiVFD4F07yII+2O2Yf8IlkJ79IDhcGT8bix9eNWvfX1
	 jA2/he6CBRpbvf7H2XJUktJkrEHkgB6chVzgmK1xvZBLtnCvrD8XP7oaqclvpltZbaLD2
	 lV2Bm7yhKkhsRA9LQLU8AHiaXsRw4xcMxMvSVgs21k7FqSxNfYZ0UCtEiKSXXyjxz7M/s
	 Ud1kVUh8o47wKGKATGMZ9iWjx2SFkZG/lsXbIQ2WSbXr+e2bSUH4agF3YjusXGQ46Hzgw
	 7Wa7lthNCz3oxUAdKZQpZvXldvse63ZtYUuxAJb+Lu41l0U8QBuSCHH2uRR6uKAW5XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
	b=kYuOaraijoUtp3ihLBH2fFAU8gLf6eOW89lrI8IL7Es//6LUX6yKNthlCsVZ6k99z891
	 LqnDwT2HnVWoIdr7vDIc4droumGLWJhYrQhOmWVshBr7lE4sc5T21DPfY/EXmPmS/WqtH
	 ZLSqEasZNgwEcq92PP0+Bo3XcTo+Po7FIWaidz51jliS8TCfrBchlppF8eW343UAu4jlt
	 Ff3Bglw5yUDd1GcVZYM/Ko6iSKOnni7nOJ4x2g1Vwu01Pa+BZl1qpZxMajivmlrW0WQ3Q
	 KxCG1xHQ9A+kUCjEy5aH3ZhSi0kHDyjVhCJd9SYY4N/WGc3elQGkgMtEmNMAqKnD1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=eFpMqSIl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2DA606A6B8
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 02:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2DA606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=eFpMqSIl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1298985e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559258; x=1798164058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
        b=eFpMqSIlm9YCCXvgqpPKh+LyCWVG1UouDZKwqGU5NyhsV6QLmIBRwZOeAkrpdFxpc7
         8Dyr6ChJlRdIPa8fOTDiuB7fddPxaGoTinIC5kjzJ8CFipT8Nw39IvPbB3JjQ64Z1iXO
         WMZyaqgmB8+i8dZ8IsZgA3V6iLh9DIPFe1mMTMM5pdMYCGQPMZKKK6ljzBeRnWkYZaWh
         XG242mRuY4AodbJtLoj02uNITEzsAR+Y2+e08q/Q34pvK15d3LzU3eHje/Y1oLmSzRMb
         dOLFhAlpH1+667hv/CYFd70EFQkd0olkqeuNunvhFXGEsVeoZoTjVaF1JBWGc5xGblqn
         kwJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559258; x=1798164058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
        b=KqJF92TtPGHgwDY1l76u9q+JuYQPVxZRstUlnHlOnTVZ0cRbgDz+LlPlQEydgFtN8D
         00uSJhID36cdu6s5yFYVlakb5a6t1SS39kfJT6RE3mEYvM6rTxlPxUjbc4bY4DOFw0fk
         YcRP+p6UmZNrfZl2s+ZGe213Zo3AFSbjtRdar9zmdc0e8SWtg3IGFiURQZ9EXtmH3fu+
         f5+Pc8SzowbT6dK6BeRmlaitiWsg6hOFNhlKW8jsj/EoqObV5l8T7OGyoUIPzEpROTj5
         S229QO2vOtiLsp3f+aDs4oKz557RL6KLZsUK+YQo7A4IE5bGHkAGHCNgOdhUq7d9G03F
         AzVw==
X-Forwarded-Encrypted: i=1; AL+hErGiU2b8b9A+qK7LGZmrnQ3On4MqsRdRik7sWGl5S1vYh8aDsz4+Yc2mIRMoN5Oq8lCuYWS3WG1wBxjr@vger.kernel.org
X-Gm-Message-State: AB4q+uEvEPL4xOlZKnYqJoj1s9KBu0A0hHsN955arw4c9m7lOkIQl93l
	Fw6WeTSXSaQ2yt3WysNtWGQACA67Fo/ar5crHeaFljHq5m1c/ehkcm2bEqyRUIOPrdU=
X-Gm-Gg: AZFdTZcUQHaZpQhUFMxMmXQjGOf32zktyt5eeUgNSaJ/T7JtywwEqKJD9IgwqA1jo7p
	v4rui9IFxI4M+oj609EvGbBwkd6VvUprEqC5fEA/TqV6fyp+KZB3TwQnQFvxgjysm8y90mTjpZs
	VktJex6ULppwsxmzlEQSzhyZ1H2AsfpVQiqqxENjMPt4vmVnhbOrMVFShbiRD7f4TTEeJIHA9+I
	SUVgPXmUfTVHMDnbpRh7BH+WnEY4Wzdq1MxxhdJMKEtK62uYqY0uEE+iDtihMO2t4kjtJ7MHKaS
	V07X74HWIrdcqnuUm0ECl4yTVf1gN9anDEoaOhDiq/dWkClZn0iod6u34PgcoQs1k1BX2tiKLrk
	ISvgWLlcrL4IzpASOTY1PuWmeVAf58HnA/xjkfwV5R8BDut+MM001/FGjrYEt7uwmYM8xm/Lgjj
	oWibrQFaowWMEMtBx+aOhx7JGC3oBGRbfAg2PyRNFdX0XUZccXggKsNfiZT8ATu+faUP7pTCS9o
	ZqZEhgzYSYcWVXrE3xbjHNz6AgekiNlCvyus6tcuJl4qsFK+Vu/PG5SEN76lktm7Gg7s89+dGZ5
	hBNeSrXKY71JN1IbJlWeHg/XUhuHvFp3UP75D8Jgmvdt6O2jetQ/ZCcGOtG/pAKRtjjVZ1QAVMD
	qz3rbTe9P5PvWZKcF0gEjaqqg3Hqb+fipQGQ1UWkJX2iqMJRztLC5Qh2yOzDmFDyGLsyXGbfpj8
	tTUtAHh40=
X-Received: by 2002:a05:600c:8b33:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bd99c90111mr95744295e9.7.1797559257716;
        Thu, 17 Dec 2026 18:00:57 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm85318455ad.39.2026.12.17.18.00.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:00:56 -0800 (PST)
Message-ID: <672d18dc-20b3-4137-a296-f728bac03a71@clyso.com>
Date: Fri, 18 Dec 2026 03:00:51 +0100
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
Subject: Re: [PATCH 20/25] libceph: support one-shot requests to a given shard
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:41:03PM +0000, Alex Ainscow wrote:
 >  			t->osd = acting.osds[pos];
 >  			t->used_replica = pos > 0;
 > +		} else if (t->flags & CEPH_OSD_FLAG_FORCE_OSD) {

Hi Alex,

This does not apply to the current ceph-client testing branch: testing
has 172b962d2b58 ("libceph: don't assume the primary leads the acting
set for replica reads"), which changed the context line to

			t->used_replica = t->osd != acting.primary;

The conflict is mechanical; to test the series I kept that line and
added your FORCE_OSD branch after it.  Please rebase this patch onto
testing for the next version.

Thanks,
Xiubo
