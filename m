Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843269;
	b=tzLgIkzo+EWXYP0zKfQYjV6VbH+Smmfm98oyFcKfw8OiwisXTw5v7FXnyUACMrj7ZalN
	 Tapt4XPhR9Ed6WT/aIGVmDX6y/LZ3urtbjAablQcZmn+W8pfzs5qMsqzJv4OmhaDp8CFx
	 HIPQ3cMr/bhIDwqhVwvZ02hGu226FNUbxRUugiI/OBgc3YVfrk0vWMx33hKNu4MQTxCEy
	 pH+BqCu3MgYxyMoJRN7ZzWCDf7PjxKmgYZB0fyQWvmXmMRJmjPpASG21jDmLDp32Xi/NB
	 85/bwltOrKZkvweUb0Tc1YC30aFRW9bzr9aoQgh8ygDY/X3Z5OOzLJ9xsyZlfBLXezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xLtMB/JiCqWFteD8AZgXw+IC0tC1CWPf6mhftbqZEBs=;
	b=nFsT75RyU/0nc1R9aTIwZSbI4cCsGa8YddItWAhH5CSoJmImxCIxmcVXFe5rLtkugvz0
	 yuTc+F6dTIndn7sxg8GEHcJA+Q5J6PGVMcabP0JfoArr3DY/9FK5MlzxKaW4ptLW1TADW
	 RIhBZcuSZJOOwO1ryYeQquuwx9i1+RYfm6+Ub3n2h6MjzEsl/IuObzKH4O+wZsGxe9s/a
	 iMYpYKyvAk6zEkFAiy3aPuv5Pcd+wpp4iJkANvhLJLi+yjCyi1WNUNrQ8CnlnH/JDkxcl
	 0rNR+CbII2dsW8jM83qcAY9qQwXqk6TOPfGhXtAzHOsHLvxJ0vuSHySupObyIPL8rOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hsSeXNXU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF847606A681
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 08:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF847606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hsSeXNXU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so27522565e9.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 00:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797843267; x=1798448067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xLtMB/JiCqWFteD8AZgXw+IC0tC1CWPf6mhftbqZEBs=;
        b=hsSeXNXUYkzIRePFQdpiVfq+T11UyCn9IJ7ZRKCRNhafwusqAB/WlaCM5zNNis77SH
         J6WdoVpVMMWfDFokkyCbd3JysHuW5Z9MP/PnXvorISiW0xvYVjgHsRjim3uE7hbgLc/C
         tOFoUBBHJviqWudYBu8XEZts8jwYce26/1C6wLsfaow8fMyzHkEiYYzCzkloOaoIXTeF
         R/FdBXcPUpfBdal4q+ZxLTzHnivCB+9lybRqzG4E+MBzo4TtV18II5UzdCk1EivmRrI9
         ZZPwXIuz+EjPSvxNS0b1dIUhBPifaIxKF5q9tb73yZZ/5Snd5hELc3CBt1WgrdKGpLTf
         BYjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843267; x=1798448067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLtMB/JiCqWFteD8AZgXw+IC0tC1CWPf6mhftbqZEBs=;
        b=piu/BPrbCdRrhFCzu9wOkKzaPZYzWSFTQNN6otN6QEBYMbVvI50AP2+ZoNllRBAe6t
         5GX9vf6ytruXlKjjUQWNtgHPu4PC9jijD+RigDj5v+jd/R70A9Yje6gV/L5dAwBkUlP6
         EsHf3D+88ttWlyMtlmeg/QTK5gEKGvlXtgoGdaKB8xpBVav0yfVibvlPrJe71+AZuahe
         t0M/cXsEFL2lsTwln+pMXWrcQfe9JzODll+EdI2raim74bGDobQDZ7Wfzo6UCrIhPUMM
         e8a3qDNE7JsnI8+QumzToib13Ih3KRHpx2qx/2Ys11a7dS2aLIXbUoVCob+6oA9eNtcy
         JXAA==
X-Forwarded-Encrypted: i=1; AL+hErFfMSyew+t7kmzslYt4gnHMuXBCLUiC3sQ4o2q3AVqurSipv2p/wxnI0srl5G/3l0DPXwUUrTB7tsre@vger.kernel.org
X-Gm-Message-State: AB4q+uHI0DHb3YMygXMovrcbgK4vqQst468PaojTBLywcrm6iId6u/8F
	MYaAbAi9GGo6F4Dd57L+Bi+X5eNe77KKXUdgaqq0KeUiX0J8emP58M5uUmH3faVevbI=
X-Gm-Gg: AZFdTZfeLedsuepb3sIBPAfcoBSpTx4c2EXHCgUFd3e0tgj4gypsFmogYo6sf4VN0+Y
	PZx7JhX2YcQxUAu9wJA0YS7Jw9k9HWzqTSt6av4zzVQuo9642QYqrRBbDid3FVGr+SHSOi3SEnC
	9gb+4qe1kFjtdQF8owlIDPdkSwR49PnquuRRqooTr+BKtnFthS7HnWf87m5TxiJn6+ZzbCjRW9i
	TJIZjCmTrgS5b8m5Vmn0Htfi0kpdXu4mqfP8VwgZFAp+R5CmJASgiSqpUGAAqz9ZUFP4RqoHSFn
	t8SU0PVVHW+cCeK2g+R8apJPDKZ1nnhnDIsS/1Z85VJu1tqWwdRt0l4YAP5+J8YOpV++rZES0Cz
	wT/fMY891W68i1xjLQUad4AU1amgvWbwLPeC5Pz/RTrc5HFQgyikD2jOBolHyxfUNY0xNXiODg7
	bvj36qlp6ehA+Maa4WGl9+Xf++ZgP2iDTzwBHupiUO1t2/poqYmUJfqnkBdXOxySSCe1rDEvFJA
	0vWriYIhSbcG/S5rx6fjVxxCcej8Dh0yeO/NVTLbTs/Oefg62HzdINCu33kqk+IsRIsm4DwJUQ2
	569sstqSViXH8XmKVjoQtWFWxyfMYy4cpajS5bf46H1yajeKwqXlehhLonPgjhJVqVZP5mcejMY
	n2hRMZbTQgNuQvMiwkofpSXTXsf+hGOffp+oYd1Mq2wpOo6Vf0Q3EDLFLrG6g2nrR9xPf4srwSU
	h5Ty2UFI8=
X-Received: by 2002:a05:600c:6303:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdb99bd135mr68984525e9.2.1797843267183;
        Mon, 21 Dec 2026 00:54:27 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm5201171a12.12.2026.12.21.00.54.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:54:26 -0800 (PST)
Message-ID: <33e1e984-a4af-41e8-ae8e-ca69941d3317@clyso.com>
Date: Mon, 21 Dec 2026 09:54:22 +0100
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
Subject: Re: [PATCH 2/2] ceph: read cap->mseq under i_ceph_lock before sending
 FLUSHSNAP
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261219134027.3862820-1-zong.carry@gmail.com>
 <20261219134027.3862820-3-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219134027.3862820-3-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

I tested this on ceph-client testing (52117d176e39), KASAN kernel, 2
active MDS ranks.  A test hook ("kfm:" lines below) slept 15 s right
after the spin_unlock(&ci->i_ceph_lock) in __ceph_flush_snaps() and in
the capsnap branch of __kick_flushing_caps(), with enough spare caps
that ceph_put_cap() really frees the cap.  Meanwhile I evicted the
client or moved the directory to mds.1 with ceph.dir.pin:

   path                        cap freed by            without   with
   __ceph_flush_snaps()        session removal         UAF       ok
   __ceph_flush_snaps()        handle_cap_export()     UAF       ok
   __kick_flushing_caps()      session removal         UAF       ok
   __kick_flushing_caps()      handle_cap_export()     UAF       ok

(KASAN: 4-byte read at offset 88 of ceph_cap, i.e. cap->mseq.)

 > Without ci->i_ceph_lock, a concurrent cap IMPORT
 > on another MDS session can remove and free @cap before cap->mseq is
 > evaluated.

The cap is also freed by handle_cap_export() and remove_session_caps(),
which is what I hit (I did not reproduce the IMPORT case); maybe name
them too.  "Compile-tested only" can be dropped given the tests above.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
