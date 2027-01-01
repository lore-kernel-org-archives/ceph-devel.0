Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795609;
	b=XjU8XhNQ43KhTHcJU4PtCgO8Qm1vbmFdff50gPDhNIs8Du788j6Ki2r1NKvSI6BHVmdy
	 HAqHp6eyMSWAau6Vk/SE0d0YwXP17xmgFNF06DfNNNphW/aPJaS96X1lJUKOPKT5wSSmU
	 wNssW8nh3Pu7O/gESExMzQihVQazCBGkzzqP50cpgVphVX5IDQyjjazS0onux3lhW8OWH
	 HBpEwbshy1m9A14vmKEAEBwdXIgLEMnoENBoJhTgMWrGHjD5V2R4xBzrGqR+Nl+x4Kijw
	 iIQ5wE5xcGbMF5WxQPvCQyjnmZUZPBhCaxssvvKgJCr+vnWdmaEl4CVAuFXEx4ShceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VGO9EYVlhR+LrrT1OR9ktIFwzhS/wvWHBUFaLgDdNkg=;
	b=gPi/Vx/LoqtTuf7Qpbs5x+vIDjACL8C2yRE9/b/EeL6eUc4TY/2R4OVVS4Lhr1eVAvC2
	 tKFfhTZGm7U8PhL0DQILLi4EWK/ln1HOCJGCSTywr6ka7r7Iwe77NmwHHvlMz6BfJ3+M3
	 WlggV52JsPtpWrAEhDL66CYx2cMMlK0dilMzV+eikIEBQMgX7O610YCFy0Q7zJnChpMQ4
	 k4fE9BgTHl7WzXbvcb6hS+VKFjk5WuvhQwaa71sNhgm9YD06gV213TqJRzoEsUo02HWox
	 HgSwEtzgsC833wIrBpmZ8YaBfZiRuUN50XoB8w4xt4SSyPG0CDK9rm7EkuQuXgBfmog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KjOmS3N2;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330B1606A31F
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 09:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KjOmS3N2
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efdb556955so4349366f8f.3
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 01:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798795606; x=1799400406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGO9EYVlhR+LrrT1OR9ktIFwzhS/wvWHBUFaLgDdNkg=;
        b=KjOmS3N2GfiC6D9wI8Tutpqontn9Xd73Oz2CcG5Gfw6nwc2i7rzWsuACx60AuZYfJB
         1JDITGpXZqmPsB+pBRkkCOgebRxDph6bXVkcUh4s/APmzZYpC74sqDBBO25CBf93N7lX
         mtVGy6I/I1TeIHQqQMe/N+nxWFjfT6uDKLA9rl2MxXi4YwoK+jPyFgg6gZwt98tJciij
         KLPXArC0qxOEccaj0auj7OM/qdpWQco2uTamGxBVLgMSWBXyT6Y6RAAn0b54uJlxBjAd
         9Z+mku6uOZAtziZM/IWsIKq1jelCNl+IM04tnvczn+34pyniQSmMpjHVtkz793iBzvC0
         v9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795606; x=1799400406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGO9EYVlhR+LrrT1OR9ktIFwzhS/wvWHBUFaLgDdNkg=;
        b=ri5h1fwMz1ZC/ZLzpbzLaGwvsU3kC8Uay8nnflJ+XI8CdnWOk9btIzjlb6Kobt2RML
         kYev654fYNoX4gYC7GQVaJRgIkEsX1YwgysGeRGrt/2Pn/TMb/qB5md9IW+Ow05A7E00
         AO9di67a/JSGlJ8oR7w0BH0GcX6r89wtLvQ9XpewvnT8O6fEE5u3aQCLuBOO4/K/FkK1
         S6NIqhD2BcOujKUbrlgQTY6yhQTpzp0ypM1e8NjvEUCQDE6w4zzfB4F+N3nhYVLAXMFp
         HGgLKIvdpqqTk6F4sdQt6ck31Y1+60Uz4f6cLyDqUvTeXirVKAr1+yzZGWvRpiI8Uiql
         w08Q==
X-Forwarded-Encrypted: i=1; AL+hErH1ilVxCYnHWarWGpQxAcY9Pwl6DDP5jVmYDzf5HAzk02GHlsd8sW8g7MkgEVx/AC5XUhyN/vgfTCux@vger.kernel.org
X-Gm-Message-State: AB4q+uFm1QuCuLa6EKIRUV2Q6xxpWdn0/RdAi4fPG0G0vRpPZ81Q598A
	w8rVVrlqjWu3uUndzHnsO5ypzQ5rvtuZR5XGL/yASXf94rVt1rqzIQe5RqNkKyLorDadeiQMptE
	LmF8OzQE=
X-Gm-Gg: AZFdTZcNb9vNFM32mGvs6rZDhphr2xFcWKaMmo5FcDBGxcWv+RtGVGPrubwJK86FU29
	Y1wEMBght5mMiDH8DAbpXVdlmx6Km02Yrh1zyzma8iOXQZvmmPdzz4kcKzL1oAXoSy31QgrSJ8B
	zuJ5JL2A6qQ5uLOK/lVckMirw4NghnTKTIWW0FnKnRfuCPqTMUhwObGrwRV3od8sJdwXtBa5wAW
	ZS2CtcRarj9njPqSpInvJ9V2J5AYbIgcmkCjeKejqSthAZV3rURbfuQEnzoWXjCnz81oXTZ4QwR
	j/Nt2X0+dq7D7cjJrNNOpsfx5m2Ko9ihkakZGASdLLQJ9d4Wsbsn9K91kUVer0WGsIMNs+OfucF
	VP3B1dcrEIoUVzcbiNDQduRAZUyy0y4amO7Q0oeqOtYUbGJg8vuhlNvjMSXloybDItgD52bi78i
	soUkVGw6mSGdSFjd4SWmyr4GxQsZWCtQAOzAX9DnL6cyNuovUajj0gOjJPeqLyVDKN0oGmGlhTA
	q3vG7ZbfWrRur1tYkTs2w5ZJshyvocN03i3fHV3HYfVOrjCOydZGjG8UlshF5AuxlMAH3YUV1rj
	o15KNR6wJh7AGcaa4MrOgMu5MViL09HWJt2gDGLMSCJX26VIYSb7Y65vjNyUo+aT4fyyJnMHU+D
	wRmXUjXPr/rjfkQEMAvl+qc8duw==
X-Received: by 2002:a05:6000:1865:b0:4f1:558a:6508 with SMTP id ffacd0b85a97d-4f178b29b64mr15904989f8f.0.1798795606436;
        Fri, 01 Jan 2027 01:26:46 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f18da294b6sm197265f8f.49.2027.01.01.01.26.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 01:26:46 -0800 (PST)
Message-ID: <f2af1b51-d36d-4a71-83b0-35f6c463d55f@clyso.com>
Date: Fri, 1 Jan 2027 10:26:40 +0100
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
Subject: Re: [ceph-client:testing 7/68] fs/ceph/mds_client.c:1096:1-20:
 __verify_registered_session() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
To: kernel test robot <lkp@intel.com>,
 Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org
References: <20270101083452.2VCrWVMJ-lkp@intel.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101083452.2VCrWVMJ-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 1/1/27 8:37 AM, kernel test robot wrote:
> tree:   https://github.com/ceph/ceph-client.git testing
> head:   127058de295206664fadfb9e80398bc4975ac0f5
> commit: 5ea2c768b117b81a47561acbd7114ff1a9301238 [7/68] ceph: assert mdsc->mutex in __verify_registered_session()
> config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101083452.2VCrWVMJ-lkp@intel.com/config)
> compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101083452.2VCrWVMJ-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
>>> fs/ceph/mds_client.c:1096:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>     fs/ceph/mds_client.c:6495:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>     fs/ceph/mds_client.c:1909:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)
> 
> vim +1096 fs/ceph/mds_client.c
> 
>    1092	
>    1093	static int __verify_registered_session(struct ceph_mds_client *mdsc,
>    1094					       struct ceph_mds_session *s)
>    1095	{
>> 1096		lockdep_assert_held(&mdsc->mutex);
>    1097	
>    1098		if (s->s_mds >= mdsc->max_sessions ||
>    1099		    mdsc->sessions[s->s_mds] != s)
>    1100			return -ENOENT;
>    1101		return 0;
>    1102	}
>    1103	
> 


Hi,

Thanks for the report.  I have fixed this in the testing branch.

Thanks,
Xiubo
