Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852617;
	b=YYzVsmseA2Fuc7R76BivPCE6FDJAzi1hOE+ztRWFFG+S/lP+gniO+i1L9uXSed+AP48z
	 H1HKjRFeqr79V29qRObO8kJoS0OQIQ+l87wGpGU687bdEMdh8t5vciRp4TZ9k6KA4+8W2
	 k0Iz8nnRN+VyvquyYp8u9N61AUFxkJgMtjnrWiuT1rdrIdXnlOZXEwLnp39u8MUpYI/0T
	 a+AOAtIMltiLCNSZUTLrUTtzcqAg7mN3PKe3XklKwfeMc0M3tKvm/+ZIkeryMfl8VNgqE
	 6JJZsd46n45i2/PP3Ou/HAJzW1eaeGHB4a0JAk8oUIQQUAiBB/hCDm6uXnVyB8PsCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jnnrZnGYmPatGVWGDA8y74k+tGxKkUrLmzOCDO3gtX0=;
	b=gnXNvNf74BwXJjnrnKqpYiiw9eTabZ5Yff846t2EFMXrglyHNmX+UJW7TEnOAd8XuS6Y
	 nP0Dl7RiPdSH5QMux160lYh45SRpCeeODFr0VTN9JH6q5NszejGlW+Ck106Zvf+BYKvVD
	 Avbg9BgnwnLdi2tpfbgPitR+2zqLNBkYAbSeKdTuV2vBl702n1ZyyJqTH4MsSn0J/L+/1
	 d/Pu/HPCU82v0cMmO/k3rs924HyllRI8FduvBrW7U3FxDRP20l8SNgja5GnjFyL3RbUbt
	 CL86wTu7g31at/ewM7ZpsOSahOQomFz++paA/aDfgKa7mXHQx2ZDMpeuzBfwnJVMLNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Og+dkHan;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C6E606A683
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 01:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C6E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Og+dkHan
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f154008758so4948486f8f.0
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 17:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798852615; x=1799457415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnnrZnGYmPatGVWGDA8y74k+tGxKkUrLmzOCDO3gtX0=;
        b=Og+dkHanYJvfzAbGx2T9GoTWTQonagI2XdkxrsUnRjNOGp3I3GFDqHKdBJHb5zDqId
         GUgeOPJ0TMCSnbrELkcC+3m8Aqc+hjDvJ2JugR/MoG7E2olR2EnHNbtPADFGmboPJsco
         j+nHd5CIlsrbt9UaoyDZmx3V72a1xieSJB/tsE1u3hBOT/R3GbMZRg6lxC1SGL04A9X7
         fCdoIk+gV9TnUduCULOXGfgdtQzMZbqbz9fyOphGPdU1Z0tIYWwymTy3FUbzFfulECtH
         +w5uU042BElUoMRlnyb6L8HruFUqlt8Z5m9Ps/NCoXMFvGFHF4rVZPp30iYk/FW4gOlo
         fXig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798852615; x=1799457415;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnnrZnGYmPatGVWGDA8y74k+tGxKkUrLmzOCDO3gtX0=;
        b=fcFcsNDo0IZynvmflPX/pSJwceALARlbbQ3ngtLaJr3cYMOmRlvQJs1wlZTKlIQczp
         fBtWLQ5aEu65D4f5y+JkL9YDrg2KK/lNazz88F/NHTBFR7yZb5+wMNuMUqNy39jbcJcs
         memYd65lmqTqXGXSWdTweYXWeMAq5Z0XrjZ3HQ4/lR9Ue/V1ugCXuIzOQ6d3XwFpstW/
         BLXOIHcwebKL9foces2UEYXe9Td5+Xy5/cYg7F7TCyARrEJMdq4ayZvaHnWDPJP2VbUH
         ajWnK6MGgX+TndUiW9wY5nAYO6Kd2vEjGPdnVwwN46G7Stb0YScgM+nZSyR5eWU7/T0M
         IWrQ==
X-Forwarded-Encrypted: i=1; AL+hErEKaSzyTIwvh5k5icq9xCEkQAyG/r31m2TvKtSPiSUZwN4E0wGQrvjUUl/UcObjjN7nt8AgOQnOBR3H@vger.kernel.org
X-Gm-Message-State: AB4q+uEqDFUNg9F6qaV19oNBGeb/PHXweA8OsxtU4kaGPTbE5tfq2+RL
	rTnKddfBEXttQ8WR53qwAJahRyGGAn33Vedp66gBtcWPHopxmN8NR4AC/IfyU120FOA=
X-Gm-Gg: AZFdTZc6/eZR+a/ZxdPH5jhcZuyxOp0+SzgqRTligTkbcYMgexTtekBfNQZ3qxYk5ii
	PZzZ2pE51R6wBGvPJPZ4DZ3dC22OdbPbgoD+w+NOT4Bgwgr+qJb2Hl53VRRMSyI0TkKOlhSQ201
	ziYUUgTh09ItD+TFcz5OPtRbUDa2YPN9Xb1TCqas6oim7ta6fudMQCST+oPh59plSoKeGDAEE8e
	aSr8JdeZIN7NwhkzGS+IcG9fP+eYh/Yg00CmqTSVqjr/g6opHeuINh54WMPkYUDMzAT1sXV1JEG
	Nkyer3EQ0rwsL7uN7igq2Dd5VzEvrRWIcMCIB1qnz9SYcosEJtSB3j3vnu+Hs1txYo+TcItWzyj
	8pbqCdug42JE8h82Epo7YLwBC836+iT/rEznYii+81QoBhWgxpxFXVM6Mze42hyHx8muN3zFePz
	8CRf/bJzddIH/i4Er4tZdr9q8O53dSd96JPt7UXGYllghRrFkIJgtnmuwKE2fQ42RK4fJZWaLyr
	4HQskhM6vdVySx8SqXfn24ZAq8YOgCElUKiXdlBOi/9HDEti353UShxIlENQJlpIxGULVD4qgAX
	6VzSUkpJpnpD8QDZNSXYQ57tWcFKhKQBhYzEmeY9AjYZXyU0592ebSoii+RWrsjs8wOQD4AmNXn
	6S2RRu/qGZLgVTlHLGatcznX2/g==
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr379965805e9.14.1798852614942;
        Fri, 01 Jan 2027 17:16:54 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm900009975e9.12.2027.01.01.17.16.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 17:16:54 -0800 (PST)
Message-ID: <737fdb05-96bb-42c8-a05e-f41c2b03db82@clyso.com>
Date: Sat, 2 Jan 2027 02:16:48 +0100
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
Subject: Re: [PATCH 3/6] libceph: support CRUSH MSR rules
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
 <20270101-libceph-crush-msr-v1-3-6ac953081b7b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-3-6ac953081b7b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

On Fri, Jan 01, 2027 at 11:40:27 PM +0000, Alex Ainscow wrote:
 > +		num_steps = emit_stepno - start_stepno;
 > +		if (!num_steps || num_steps > CRUSH_MSR_MAX_CHOOSE_STEPS) {
 > +			dprintk("bad number of choose steps %d\n", num_steps);
 > +			return 0;
 > +		}

The limit is fine, but dprintk() is compiled out, so nothing tells the
user about it.  With a 17-step rule the cluster maps the pool and librados
can write to it, while "rbd map" of an image in it just hangs: the request
is homeless (osd-1) in osdc and the kernel log has nothing after "session
established".

Could you log it for the too-many-steps case?  I tried

	pr_err_ratelimited("libceph: crush: unsupported number of choose_msr steps %u\n",
			   num_steps);

in place of the dprintk(), and the same "rbd map" then logs

   libceph: crush: unsupported number of choose_msr steps 17

Thanks,
Xiubo
