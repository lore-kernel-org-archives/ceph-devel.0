Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795621;
	b=ECornBJFyule2lBBr/CAcdegW3fm9pkA3Yp4fVerGV8txoTtBFsYPvpEDGN5RydfdOSI
	 G0UvERSAdnZiOuqmA7GKnRVhn7ebOFMVwJ3xTEa0zZhCjAgOlZcdRnUK4aeLziT93CwVC
	 MddA8ZHZ6shuABrMOKLpWWAQyvkq7bmJ+vNCd1/35CJFcfzpf9kzxL3u1Y7GMVhM7XcZ2
	 yh01XTBz0mlk4CttHJeelGuMJEc1NHgkuS3fGckLGJk6a1eaTB5AFn78XJZcAZ30xV8U2
	 FN6CxZJbEz0eNx9YeVA8gG4klkBuHgiL9sbtN7Gchbu3IYA9XoNZgBVw0Yx5OsrRLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qAPDVhd3jmRb1WcvK+UHcVancHT5MXWuCr8yNKQg/UQ=;
	b=rSsCnnfVfMUIlHiPHbq/Jp6V0KPLVbTCKSm5ODKGLOo0STB6EdvWY8QwSPGBkgNgVNXe
	 fv8e+aswHPfTgqNC/C+XUZDsBhonxD7WfKyXk6Sug0DTgM3Sx3q/bC68dcWaN9EOeZuLX
	 919eT2fdtTsiJvkPmlkQlrMq3Iyw3eVMUjACskFdIvy0DQ3eS7GRqOmpBT7J413/QTI+I
	 QSz+/32RSW/FToO2hpKDingyfZpIUWmCkqgaZoD6lBMWFaViji5Im/p/OFvQs2Aqen99M
	 X96IcThr9/AQp3zSK8jNID11/NIPP8ibJSAAN6Sfpa5TmBPAJeG6ruqSpDcOh2HEn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ocXKZFuE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D75C606A683
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D75C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ocXKZFuE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so44253055e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 01:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798795619; x=1799400419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAPDVhd3jmRb1WcvK+UHcVancHT5MXWuCr8yNKQg/UQ=;
        b=ocXKZFuE9dWswyj6pM+9CtX3aEwn2vYj9yqU8RXDLdygupmMzhNnrjEXDIewqXSjC3
         3YHP4Gn5xfqv+Lk3AO5zSHPvrU90co2EKBo615SYUtdHuALrSx5Fhg/IeMFsKsv9vIpw
         eTM5Pv4w8Ts3r3fFaAEu9Bm7R/FKjuEVsWy1kyWPmNP82PDhTiz9Icmt41Rd1KDTReoH
         11bKLQcLogfMf6rD/2EKZ7tCo/ZhAHxnutkL9k4fJAdfNPwEcqpkwPsJaxSQa04GU7Ky
         0sBoSqRiwkiaeX9fapLS4hnqreDJB79UKmmA7aXRupjSpBRfRovyO9qhxrnQlE5Gg1GQ
         XtnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795619; x=1799400419;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAPDVhd3jmRb1WcvK+UHcVancHT5MXWuCr8yNKQg/UQ=;
        b=ZpyIVgZ70liMBP7yy4MCquD2PjRjXPdHKjQaZoVq1kNzJygykgYCMxFcExQLx8UMS1
         WjvGpePscTpnbolAXdbLddASrws1uhZO0VAG6G6FOSbWGfXSDLCFvcDybU3/wtBw7E3W
         30tDsTecGeoNC6P2SNS+g1O3mwAK+hS2U7eIp7x79jbFODsJV7xkOxIQ0uoCq10A+FAV
         WXPeUbESwCrklk4C5Uxn0bLylZViSRRkcYchZyvrF7/T0nGEeZ78IiHo/ZvI/4ckRYFo
         U8WgRgaQ//AFw6PDDE7LoTharUUDiTRBumlXWzF0fDuoetv1pcH76SSON2RST6KC6T4y
         u4hQ==
X-Forwarded-Encrypted: i=1; AL+hErHHG2jsjEbH+zDCAS4cEUpMPHEceBaJWh3uTrZGz0S4r6B9DIXAKgOo9b/uN6qMqsBKYezG6WYenhTP@vger.kernel.org
X-Gm-Message-State: AB4q+uHi6bRSAOueDtqYewDDy//WJV1hryKfuMxTeImdUCtusqyoZr1V
	2C7pVyLE7xrL5b3luGNFhONa8xa7ZIAnE4VXk2IFE1UlCxQ6h4lWjTbhtUZ5n4jjkdE=
X-Gm-Gg: AZFdTZfpTAK/eilc5jlYSfUZpGI/w/a40Zdv6ImcFO+NAIgneMMXwN85LjcwMUPJEAm
	NxyWBWKcjEPvlH3br8Mr0cC8PjI0rJ+C5bk4GoKOrFGWRV/2fq9tzYAb7YN9C/K4UA6cOdEDWtk
	Pk+lS3ip7PfU7Vle5czwB2fE+kPS+F1szP1wkCUbQdGnveEEi+lG4ekNrYomlli7phT/cohuu5t
	EFCargDmnsesmu+M+8hXmOc20siGkcsZY5sEZ8B5yytnC4WD2UV7Agn0HcTdFNeHrAopsUyb5hK
	RL0wlP3Kml8dwB880fqls4icQLqNPRzvhr8w/Hi9sW0iVc2fic5tBzg3lP/V7N8iN2qgj0/9s/J
	F9AB88Srj9F+B9kkFagLv/gpatuUZBXI/Y/7hXRrExQzI15t2XvWkxZO0b0yeMS666R5HCMV2F9
	zGyuqSSoVPrzijIyyze+ts/XG6LFrCaUzMLDF5uyU2NnWfywplCN0gCaKcJCwzpgnMi5hHqq61/
	LlJ+N3g67bZkxVz0VEXyBANYrDNoPi5SeI8ydsB0epR3tDhpcEZsbCsObk3z0y1ky03r6WG7nXz
	HXDtrJlhZ28q2nBkJ1YKn3Ht1mItX+KDFojob+RPgBVgkRjFNWH+Zkr6rHRsloKUBe4pqHPtG3D
	V9hlK
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr422342705e9.0.1798795618884;
        Fri, 01 Jan 2027 01:26:58 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm1007923715e9.12.2027.01.01.01.26.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 01:26:58 -0800 (PST)
Message-ID: <267ed0b7-9c58-4d74-a3e1-b613f89bffa1@clyso.com>
Date: Fri, 1 Jan 2027 10:26:53 +0100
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
Subject: Re: [ceph-client:testing 33/68] fs/ceph/mds_client.c:4629:1-20:
 __session_open_expected() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
To: kernel test robot <lkp@intel.com>,
 Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org
References: <20270101095322.URDu3p1m-lkp@intel.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101095322.URDu3p1m-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 1/1/27 10:02 AM, kernel test robot wrote:
> tree:   https://github.com/ceph/ceph-client.git testing
> head:   127058de295206664fadfb9e80398bc4975ac0f5
> commit: 72908c34c468a9ee51e2b9186254c6b8399967a8 [33/68] ceph: ignore stale OPEN replies
> config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101095322.URDu3p1m-lkp@intel.com/config)
> compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101095322.URDu3p1m-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
>     fs/ceph/mds_client.c:1107:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>>> fs/ceph/mds_client.c:4629:1-20: __session_open_expected() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>     fs/ceph/mds_client.c:1124:1-20: ceph_mdsc_session_alive() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>>> fs/ceph/mds_client.c:4628:1-20: __session_open_expected() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex)
>     fs/ceph/mds_client.c:6585:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>     fs/ceph/mds_client.c:1949:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)
> 
> vim +4629 fs/ceph/mds_client.c
> 
>    4619	
>    4620	/*
>    4621	 * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
>    4622	 * expected, i.e. the session is registered and opening, reconnecting or
>    4623	 * closing.
>    4624	 */
>    4625	static bool __session_open_expected(struct ceph_mds_client *mdsc,
>    4626					    struct ceph_mds_session *s)
>    4627	{
>> 4628		lockdep_assert_held(&s->s_mutex);
>> 4629		lockdep_assert_held(&mdsc->mutex);
>    4630	
>    4631		return (s->s_state == CEPH_MDS_SESSION_OPENING ||
>    4632			s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
>    4633			s->s_state == CEPH_MDS_SESSION_CLOSING) &&
>    4634		       !__verify_registered_session(mdsc, s);
>    4635	}
>    4636	
> 

Hi,

Thanks for the report.  I have fixed this in the testing branch.

Thanks,
Xiubo
