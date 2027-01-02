Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852706;
	b=edz3+hycg3D7Cesmoc2+3v9rYyId24QI7r6UA/XLVkVfX1AibcuSoO1W0SD5OLLgKBBn
	 ZBJkNja6RNog22s3lc72n/u5jvUQUXLj0muuc9S/cnW2JJikdR/y1+nOQzOZLo6+SjV/H
	 pDHrsQ0dSkB4hhnVcar59wVBQk9h6vkGApSAt1rECBsjiGTr1cAabXddjVkhT1wpVnHSK
	 QOVDehR7bsO5V7HHsU5CjVctdOrHDMIY8hM5A5VoO3CAq6fw0pd5bxDXVHe36TbPIEyl2
	 15plW4BxYrImZCqFeU+tbDa1FHpeFOI+XQRP8Dfx3cQcqczSbX4sGKEIifyR/FRU8RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kDoAiarOhSYOfMVTvJhg1ztSDvKmrIS1GjKVINf+gWI=;
	b=qMFy9QxC2DHZdT7r3N1qjJmSYK9kK2ME5U6+v8eZNIeksI8vFaedl3HKJ64i0Akjhg+7
	 tqaH6LEDucvxBa3g7ByUwFmTmd7GoSzfjRBIi9ZzB9iqS3LrArzdTEP6neVgZgcBWsJHC
	 BdN91V0MAqbBMG6IT3zwIqUCyh6/KqESda+wM2MfoyGqI8fie9ZV/S+xRUhAfZG9IGu59
	 q12RncdZ6BRZ2astLtdCqPSoelujL+9pNbFw/egHIRara1t7DUMKRCA4UNzVL6ABaEr6I
	 A5UNTrEdnMiyS//pBH7AU5MuJr0cbBXA12Z5eqOcPuGA/i1uIbBcUw9Xob6LYgu2zRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RxnlZeuQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07581606A31F
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 01:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07581606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RxnlZeuQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso4014251f8f.2
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 17:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798852704; x=1799457504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDoAiarOhSYOfMVTvJhg1ztSDvKmrIS1GjKVINf+gWI=;
        b=RxnlZeuQV+a/Rf/fYr3oS2XaiCA9vlG4AtsQKG1HyLW/w0w9YazEe+s8oY+dNKh0Fc
         52XC5cxYV0SEbNAikQ12uP9L68sDUqdF9lrsNixYLUj6Yow7sUQamE7GxAoQSVTYs/4H
         XcsNqSBQtBfffSWy0dYe7u7N0rgiwYM6SabtTrByQzAYtbezJfyIxrZ4K1sWJRz62o6a
         36Z4ShR9bQYvst7LI4l8g/VvME++nV5qxm2CcFy7fWB+Ya8CbWW+IEvUCEbwIvMEB296
         lsOngKS/UDXkNSZdnCeLzcIHyXhdH4rQuYiSTG9fpZuph1w38bh7w1xpfLk1zZKB79m4
         McJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798852704; x=1799457504;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDoAiarOhSYOfMVTvJhg1ztSDvKmrIS1GjKVINf+gWI=;
        b=Vz0D4ImfuFnIBFY7iJad4D0+HJY06/yh/i4i/N2gzJHDQJC7wlTymgo+kzLRkUfuJH
         n7qT6VKzes7lbzXG3I7FUU6dQIYTJJq9WaBgCqkHaIJk/YZnG3xhgatUtKLzRrA5vPuQ
         fO43Zt3yy1EeJnbYpyWCeNSjvb2nzyZLNk3iVgTMM57K7U2bnLGGy3+y5ZRRHWkGzLwS
         RmKf3Ckj+CDfEFAwoqMfCO8A90NFTObKbfhG8wYxtQqt63tdImaNB3LV1MjSLWHsHSqu
         c6mmretuEU2OPmYNduZ8b4BKtNQ8QxWCM8L15MR6k846Rn/7wFpbuzDHKhWVZ3COCd0V
         4rKQ==
X-Forwarded-Encrypted: i=1; AL+hErGqkOA1v+BDpQ2jhU4BbO6HHdvAXzBsepUMkXMlbMA/hQ/EU6MM3WzmdrDE+VyyvF0mUNpjeFTxnPGb@vger.kernel.org
X-Gm-Message-State: AB4q+uH+5Za0HQTtN8NpqzMcums/8z0VXCvuI95ewMmstEN2sgluDLQu
	WW8jGnKrFwMUoP3yAQT0itFz4CzcP3HOfNyynsmBK2fX/FIbzipKIecSxMPOSU/nGyQ=
X-Gm-Gg: AZFdTZdnBaDxea9vdEAXgUg3vqPjJOoq/Fc09Yqkfy9jtnP1unLVk4UatvZx65fyk3y
	kbxIc/5xsR+6QURbPcTWrKl3tD9RD3Qo+dlyq+NRawGFlEpRirSeEa5MZvvH3iMReGKZUyT1qs5
	LA7b2R/hQlbvDeBz2zpIMtkSjloasu2jOlZa5ryy6tAohJZMOetUAJ2jRYedSWntB546ONzgB/b
	jKzoQEEo5tWI51nfWj2yt/tPVKURHeAYTicXWCsOhZp8LWvyt/ABCvfHJBInKeXL5iOGGZ3RPI3
	OgWCHrHywFh0sqMKoYcUiGi3Q8RCLBKIP830E/mVNh7EmtJ0h+lTuQQYxdagwVblkYy2BE3PpvB
	5mHxIk0lD9lSt4WEyw9sn/LEDgWnvH/QE1QQlKF++dTb7Fdr7KMRgFGV4q6aEmbCMFItNLc5wz2
	tWJK9nS+as3ZQgreUF/SFzBx3KReBkyqveuhGEsT8ug8YkKAz9a5p+HZSxvDLkB5xNaykcb9E9N
	/LLwDaC90yN1C8tn46hkdfmOutZ/H+n5+vJACq02BcBSGfJRcigJ1ulHQcnqxj6lxTqHbuZyYFp
	DCYhhdhJ/iqZKCjZkG0AqSXECOHclJwhqsJUB2qahV9Y5gFXGMybpcxRTEE/b8D1xY7QC7sOSn7
	WPKc+
X-Received: by 2002:a05:6000:3111:b0:4f1:515c:6e98 with SMTP id ffacd0b85a97d-4f1515c7422mr42320602f8f.19.1798852704027;
        Fri, 01 Jan 2027 17:18:24 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm77106615f8f.24.2027.01.01.17.18.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 17:18:23 -0800 (PST)
Message-ID: <1f8cf520-1169-4005-a8c6-37d6600dccd8@clyso.com>
Date: Sat, 2 Jan 2027 02:18:17 +0100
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
Subject: Re: [PATCH 5/6] libceph: advertise SERVER_SQUID and CRUSH_MSR
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
 <20270101-libceph-crush-msr-v1-5-6ac953081b7b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-5-6ac953081b7b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Alex,

On Fri, Jan 01, 2027 at 11:40:29 PM +0000, Alex Ainscow wrote:
 > +	 CEPH_FEATURE_CRUSH_MSR |		\

With this patch but without 6/6, MSR pools can be mapped wrongly against
Tentacle, even by a client that is connected when the tunables change.
SERVER_TENTACLE is one of Tentacle's OSDMap::SIGNIFICANT_FEATURES, so the
monitor re-encodes the incremental for a client without it, and the
re-encoded CRUSH map has no MSR tunables (tracker 84096 again).

Same test as in my reply to the cover letter, 20.2.5, 256 objects written
by a client that was connected before msr_descents was set to 1:

                 decoded     failed writes
   up to 5/6   100 / 100         10
   up to 6/6     1 / 100          0

Could you fold 6/6 into this patch, so that a bisect or a partial backport
doesn't end up here?

Thanks,
Xiubo
