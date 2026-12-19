Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673909;
	b=S4aQFiCP/e92a+u1GeQFBSsKPghMUJpJp3maWO3OIwxE1IKeCHoWNVAMWx+sOEVVuozQ
	 /yvkmsNktccc7sT5RyRfbosupv7bo4vx5LJbOjHHGccKHlzf0RCvIQYWQiorjiiiwXBAh
	 V1Nrz7BrGBiGSTSumVZ43tkqTTvoymbMidwLNylARNeo5GMZiCEvHBfcroLmYxuv2IH8A
	 E56b/KvTPH3yolo61mChVXyY/5R0BvRD1S96wPEgeUycvBLs0DDNnZ9d5ivW8iAlCDYfr
	 c5BCYgPiXpEbMJa1hwptmTSb1LBMVz+hFBk7O3PQdOQ+TGr90BIC7QzVBhsRoHDmg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MSHHPJmiSx8pM58fQGgLSKFSSFmolL8sEZOFNaFpMwU=;
	b=Z/Vs22l15/8DFbfUAcQ1+fQRGiJTIcYp+Cz0pVvvswxBu6gnR3X2ocRzhBtvfkeYpYA9
	 mYTczg+pW/MtnHJMSbtXiNl8tBDLiu2plp3gv7NB+Ijhd1wFCHyivMrfmSmgeSFwRi4vm
	 af4iHj8MayfWv6jkAu5L0tPMdbIvW9EOGbYoLNNTJaC6dmuni/z7OfQsTf5IBeKZafCtW
	 cd2EXDlxo4IVxFc52V4t5LBfCru+9ax0csSr9ltxiDF8fpoba3Y2t+GmtMquEjW3HPMj4
	 96mzErHrZvha7Q0uM1gZZChhiMQMQfwVtjcTvg9qNMsGobcdAnMWGNA6jsw2amWAxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WG0aUb4B;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B30C606A331
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B30C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WG0aUb4B
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1916448f8f.0
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 01:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797673907; x=1798278707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSHHPJmiSx8pM58fQGgLSKFSSFmolL8sEZOFNaFpMwU=;
        b=WG0aUb4BiIq5j1oxBCNEXqv/Yubug1NWwwXaBIq/5IhgPMJXpysBP0cDZs9t6UUbOf
         Oc+Sc6SPdDzeYb228IriIu/eDkq0Y8bTRpQT7BprZHiTLelO3ijavGUZvQmXdZSifyXn
         KKHyxkWS/DA+DQLaGW5aoPAeR8OEAVxBEDaoYinC3ZEWeTrxeiwEkoqxz2TYiZjsm+6u
         I1DOFngzBSN4bRHCCLE/yoYJQRGUlnf0brXxa94m/AZfFwUftTRvysk8ydUpCjtMcSJr
         KtCc1V0BIInmiqoRXTkBaKCrJzeWicyhLlB5QIk18CApA+6oOiwlrm/lQf2kqA9J8hOk
         226Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673907; x=1798278707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSHHPJmiSx8pM58fQGgLSKFSSFmolL8sEZOFNaFpMwU=;
        b=ekY7FoNWxto1XDvXn+UfrbYL4TVwsC7NbNioXcC8Zz5yrsX0YdKyEsvnrymbmr8U1c
         JnxUFeIL6fuxfKbkagfkADnGRVFAZBpxnZ51g5ixZuU+NqUG3keroZ0URgi6CU3yq+QA
         DugmDyhmmAtaTK7TQonNK7lY/qwtSPGCOeuRGifKCXyUe5w2Q20WZ2BFo5FToAQULKVr
         TUTaNzyqpxcDKS7CG75/g2mISdA0hlu05sT16YW+zNytNWP2q3MxH3YCiR6a7lzp1GQJ
         RUnhPOO6aNJ01EH0QUWgxbhI+YqgnofX3qf7MFt6cPL+SyiwiFCLmQWR/sYkRJNWsyxy
         6Ncg==
X-Forwarded-Encrypted: i=1; AL+hErGBWO/g3jGmrHypsM7x5SeTDcx5qqwG5LpJZdaTTg68gXYZ3UdJ9tv5hxrV6NKmp4lpslWqtPPedbB+@vger.kernel.org
X-Gm-Message-State: AB4q+uEG2Mlyzh/uaxlSDGbeWc3xKz5ZHnt2jkpp+D5fU5Jo8CPdG/+o
	OMTvpZjJNZgr152OyOOcFI3aJ2jYNqFLaBXqfEglpmFxP3V8TU+I/sUUZQlCbEC8bpshP/Ph1zn
	Q3M3m6l2pQQ==
X-Gm-Gg: AZFdTZeMKI30BHNz/5FLX3E1KmYKYs0HjOZpmuwLm5pCB3ZsUykpXbu57wsXWDW+ZmA
	HZQf5oXi+ob/h3MtTvTfF57jhlPUB/g3ZvBRjnZw+wbHfUxgD2qWH6nEzAg1EOQALYMtr9HPnVN
	+lwU107HnJkbk725lha7Od0XBj3xBQmxLggp/XV2/EnYFKXypAv6j0AofVOcWikP8IKHqqUR8S8
	WsA98IqCTr6/8HE8y+CrPIw/TBml2PwRBUPAFn58FHuQM5ArGsmxO1wi8ujVIIijuLJaKWHNZNT
	OZVN75wd/9KfxE52UjS1J3lKAfxegnb6MMQ3EKofABMP2ZY9t7HV2mWQiHznzKi8TF14hqsdeMW
	w/kh/aQmyLeA1W6zBe9daOvCC3UdDldJhFrE7dywh9OaDmqw5KffO/38zIZWeu8O+m8vAqV18j2
	5mlDJxJLqNZ5NLBabIzbEv7ti/UGbx20LfgM5f/Pha3hD266QWWZSc6SMQwMCFomJg+Ncs9DEfU
	DviC1wsnQs2f7g+za/9sGOLMC6Qwzp4+MEX3HeC07DYJUsAFkvF+Xtj/inzGxbycyDERfK+r+GY
	QHEqBY6NztNZbjjGedgepfaKwt3ouggfgiz+hI+kqW/pwpdLkhQsCDaZ9tkjNVgYisIrFUImnWE
	rAMk3aip/O3mqaPEJiiRI4yUlrb6MMQ45gA==
X-Received: by 2002:a05:600c:8b47:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdb28e34admr16732625e9.35.1797673907473;
        Sat, 19 Dec 2026 01:51:47 -0800 (PST)
Received: from [192.168.1.5] ([112.22.250.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fd6c3sm8492295ad.29.2026.12.19.01.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:51:46 -0800 (PST)
Message-ID: <1ab44d91-2b83-4236-9a51-00ae1a95167a@clyso.com>
Date: Sat, 19 Dec 2026 10:51:42 +0100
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
Subject: Re: [PATCH v5 00/51] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

I tested v5 on top of ceph-client testing (52117d176e39) with KASAN
and lockdep enabled.  The test cluster was a vstart cluster with 3
active MDS ranks and 2 standbys, and I used test-only hooks to inject
delays and corrupt MDS input.  The series applies cleanly and builds
with W=1 without new warnings.  All tests I ran on v4 pass on v5.

For each new fix in patches 6, 7, 14-17, 36 and 37, I reproduced the
bug on the base kernel and confirmed that v5 fixes it.  The bugs
covered are: an inode taken over by an async create, the I_NEW
deadlock, leaked and reserved inodes, a negative inode count, the
replay of aborted requests, a lost async unlink error and a wrapped
delegated inode range.

Two patches need a change; details are in the replies to them:

- 7/51: the new WARN_ON_ONCE() can be triggered by an MDS.
- 18/51: an unsafe reply that races with the session teardown leaves
   its request registered forever, and umount then hangs until
   mount_timeout.

I could not exercise the CEPH_MOUNT_SHUTDOWN paths of 21/51 and 42/51.

Thanks,
Xiubo
