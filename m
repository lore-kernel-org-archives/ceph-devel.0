Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796304293;
	b=Whk/B5muXRjvEb214enE8nrv6Wv6XNlbcwgv6J932J4FsDV2Xm6KZ6l7Cp7UnGL0EA0a
	 TLnq5fqy4xvfoDtXKqZKhZBQQgpQws0KssaRyINkxy4q7mIwc7+6e+VgXNnU1mXP0/Hg/
	 11zLYecgls7oRsPim2k0PQgmgP0SnIfOBVprLDuXuhiTHmZla3DqXF50UG5FE6qGTlzGl
	 E+y4hNHtUqIe0hN4LObhT6eiwT3kSZ9PiGhT4tcr3xXUaVTXS/DN6x7ZYuJH2p0QFTwno
	 bzcHx6Pn4fOSqRdUjbrcbsCjLDWUHAwIuwukofUjB6UX1HsI1XXmOPr7uRxJVAKJbJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
	b=moxK3YmlINjt4b1NN0IhFEcKtlyZcKRW4L+IuIz3YpW32rLF0342OjejvLValdwgYRcU
	 YnuYSdocXZ3hHHSrraLy31OQT1+cvc+T0qHd5g6ifCAEOqHpYoXDohdsxNEnT5LovoAqj
	 zkt1TobJs4Q8qFzpQn7A21v4U2SVSUpfXc5vuImoZgSOkyl3PkGNeRlDExwJBHVffVQs9
	 lQwg3jdFQQQrOO+m8o4oYhmOWDito+k01uffIvLW00BPUCTiENl6I9htRIL8KyaZaTazT
	 IW8Et0kyDAg+RV6Oc18DSV4Hg1qD08y1pz5LFVTW9dRJZnOCL1cLUn8Hb3PB7pRbHHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nY53ZHEr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAA0606A682
	for <ceph-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAA0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nY53ZHEr
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c511c0e2826so1683546166b.0
        for <ceph-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:24:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796304291; cv=none;
        d=google.com; s=arc-20260327;
        b=SNrYqs9mWVce80hDRc0P0APCyDtmWfeiY6MCluNyzUh51hSQ0JoX/XLD6D09XnjeKG
         zTYfuEhRWCa9YvzRIm2307av22xyCWIFit6crpH4das6X5y83fEYzaqpDGnGs5bkhBlS
         18TeLLjcMQ960evL+MGowwA6Swd6reC7oMTX9/fz+MNlmdbB1ZwThc7S9D8Ew6yavF/Q
         MMGZuSroVLGf49qmNx6Yf9xHTWa47gE9PKrzjRXUs954Uom41ZSRYA2/WU/p6qV6u9zq
         BqUw3pFeF8HJYEtaDw1ruorfKbO+Fc4I07vs5SUor3WO7UzLniad+2gYfLGTIMvI1kQU
         cVyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
        fh=6tQRm4jRNv6R+hx8taDr+ENbO6APJnwPpF6tr07ldf0=;
        b=Nc6SLq0f2PRt1xg2wY7pJaWwXmyPA6RKy8hV0UlConYTWQMEatlYVAG+KxAA5IZciZ
         E9lcFUmijRBL6qWzT+eOBcByoxVcRda/EaZZF/RGEYmqrcC9RJPVc96tNcwi5iosPCso
         Ga6RA5c78tCQY4LjSAhQDQtcpUq0FUaa1iIl20G/x7R7hQJrLIB/Tjvs1BObFjuTpVXm
         r4BfHKRJ51QLxjpxMTND4aCMDiIS/hJF5CKXqXYgH7Trf1+N7XdFUgK1bc270zmeOgxv
         0GjY69hyjPZmnAXEEyBp5JD3MDizJbCwWHN9St2Ccll+5/2s/ByicJ0aZZ1v3zI5aAg6
         l7zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796304291; x=1796909091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
        b=nY53ZHEry/+lHapGICWP2+s1MTYBP/5CJueCUhrHWOvTuqTYhuXmSmBwMg8N25WAVO
         snOFQ2OszcqblCRkpB4ONNVEVnzvpMZ7rPLDtLKdBEfN4dzZRynBro4sPXObzuYgIEEb
         SglyY4mkDYq0dtoZP0fRfkhZup1u8s5AklICoaA4WVBh/Rt2nRyIu7R5a47syZXbSz5W
         MXq4a2qyjMGS08Vr+4FG1VTcgnoIGBmyCAHgiCgsr+6TI6ZQ5WWiB58X5iv9LnbQGj0z
         prFifSQk2eu8SEyuQg0HEQCGrSHqrZyPTJVvWaYEyPTSWswvoonzjhUZEyJ8zTDahdMR
         g/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304291; x=1796909091;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
        b=zLTZlaJDrPu0IDgE28Ssgl7W5Q9j4kBA19yiSAe+Vi3QF43g0bvWmY5tM+jUpiQvtW
         24QKCtJHhG/lHwI6fxotrsObWjki+6gKZCIY29xch1BNl+1cEiPscUsLDqlxbBeHeCWj
         fVb4G0UeZCF88OQ8sVxM1tBA7CpUfDv6+7KM8Kq4lyCs4JzirQwQvUT/hMvfmUGjQpCH
         3I/SNJ24B7BopnogDm8z9JRr/UkpVGoo+Rh7Qe0PvznSv/lp+/2+TUxw3vP8OEv58sZ4
         PZgQ4b3RJ6rsQYsOgbbh3KhScg3ss+1lt5qDBEyCTvIuj///9C7pLyvthAkAl8BXl4Dp
         44qg==
X-Forwarded-Encrypted: i=1; AL+hErFdAS3BmTLNqk6k2HCSpeq80Vffb+u2weo2TD0oePwCTVJZN3bFWrh4tNhgAL5V6u8pPbCtyxlST3/W@vger.kernel.org
X-Gm-Message-State: APuU4Z+JH3hX+gwQrtgXAeGtFQp9xXZnvDpALoWLZhMVOeEkeP9UlHyf
	xYIqLeRtFbx5KsVFelUnYcMqQlJzW6za+Txw4JtsZQ0m7T5IUeXt1yHUtvdamO87Ew9OjaAl3Ym
	F1bDY9qbTjtykSabx+DE1Z6RdoIEVcgmGorv5cGvbfw==
X-Gm-Gg: AZFdTZcSskhGefYlOOYDzsMeRBY9sCJscSoD28LzvrIECl8OJBni61jVxGTgtkMyQQH
	dZeHGFPJC7H8W/n3r1+1difyWB6ZQDf/17ySt74p/DO8WOyY+oe49qRXWUpBGChQgmFNC04uXbD
	ksCQE3+hZV69OZzwFOm1p8WgFgmrIHrOHtamvNa5X1Mh1LKYO4rolQ/8lPWP0eXDpY7yCtymnKO
	3Zq8Eb7ZCiq1G9io5oXEl5NTElM+oBBr+mxUrjaDykhoVy1Nkfpbos3/21tMOafxDpeN1Dg6goC
	PSytijLYMb6I9W0RxFt4R8BHyQy2ie6CMhrU1rIe0EGBB0DxPVOZKRYUsc22TpunlWpxlYZ2hB8
	RqaMyOfDtVkpSD2BBpIj18iB45dRO86eGOzpcHm6QD+wj0N+1LDW+pJ8ba8vtdyfdsNi6U0/TAA
	qy8OJVItc4WGewRQJrneXioINYvPE=
X-Received: by 2002:a17:907:e00b:20b0:c4d:22e2:1a2b with SMTP id
 a640c23a62f3a-c513a47e2ffmr2397588266b.1.1796304290574; Thu, 03 Dec 2026
 05:24:50 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com> <20261202131101.582425-1-amarkuze@redhat.com>
In-Reply-To: <20261202131101.582425-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 3 Dec 2026 14:23:57 +0100
X-Gm-Features: Aa3M54rqqJKbR1nQ8eQY8BdqIBRIDNtk0kC_LDDeWJeuSOhx2QzFlSeYvki8tvM
Message-ID: <CAOJNxRKztW26Ge+hyycvdesoQPnbhm-Yzw1=qv-1JmONdNiRVg@mail.gmail.com>
Subject: Re: [PATCH 0/2] libceph: support pg_upmap_primary (the read balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, both points are real.  I reproduced each of them on a 5-OSD
cluster with krbd and fixed them in two new patches that come first in
v2.  Neither is specific to pg_upmap_primary, though; both predate this
series.

> When pg_temp keeps acting [A,B,C] while an upmap-primary update changes
> the up set from [B,A,C] to [C,B,A], even a read correctly identified as
> sent to replica B is not resent.

Right.  PG::can_discard_op() on a replica drops balanced/localized reads
sent before same_interval_since and expects the client to resend on any
interval change, but calc_target() only resends replica reads when the
acting set changes (Objecter does the same).  Any up-only change ends
the interval, so it does not need pg_upmap_primary: with nobackfill set
and pg_upmap_items, a PG had up [4,2,0] and acting [4,2,1]; moving the
up set to [4,2,3] (acting unchanged) and reading the 40 objects of the
PG with read_from_replica=balance before the client had the new map
left 28/40 reads hanging on the two replicas on current testing, until
left 28/40 reads hanging on the two replicas on current testing, until
the acting set changed after nobackfill was unset.  With "libceph:
resend replica reads on a new interval", which checks
ceph_is_new_interval() for requests that went to a replica, 0/40 hang.

> The new incremental decoder adds a fallible allocation after the live
> map's epoch has advanced.

Also right, and new_pg_temp, new_pg_upmap_items and the others already
allocate after the epoch is bumped.  Injecting -ENOMEM into the new
pg_upmap_primary decode showed exactly what you describe: the kernel
map stayed at the new epoch without the entry (also after a later
unrelated incremental), and all 31 reads of the PG went to the old
primary, which dropped them as misdirected.  Making the whole
incremental atomic would mean staging every part of it, so v2 takes
your second option instead ("libceph: get a full osdmap after failing
to apply an incremental"): the map is marked invalid, new requests are
paused as for an epoch barrier, incrementals are ignored, and the
latest full map is requested from the monitor (epoch 0 subscription)
and taken even at the same epoch, after which all requests are
recalculated as after a gap.  With the same injection the full map
arrives right away, the entry is present and 31/31 reads complete.
If the full map cannot be decoded either, it is asked for again from
the timeout work, once per osd_keepalive_timeout, rather than in a
loop.

v2 will be:

  libceph: resend replica reads on a new interval
  libceph: get a full osdmap after failing to apply an incremental
  libceph: decode and apply pg_upmap_primary mappings
  libceph: advertise SERVER_REEF

Thanks,
Xiubo

On Wed, 2 Dec 2026 at 14:11, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Your separate "don't assume the primary leads the acting set for replica
> reads" patch addresses the non-leading-primary replica identity case.
> Even with that patch applied first, two issues remain in this series:
>
> When pg_temp keeps acting [A,B,C] while an upmap-primary update changes
> the up set from [B,A,C] to [C,B,A], even a read correctly identified as
> sent to replica B is not resent. B can discard it after advancing to the
> new interval. Please resend replica reads on relevant up-set interval
> changes when the acting set is unchanged.
>
> The new incremental decoder adds a fallible allocation after the live
> map's epoch has advanced. On failure it can leave an incomplete map at
> the new epoch; a repeat of that epoch is ignored, and an unrelated later
> incremental need not restore the missing primary. Reads and writes may
> then be sent to the wrong OSD and stall. Please make incremental
> application atomic, or invalidate the partial map and obtain a full map
> before using it to route requests.
>
> Thanks,
> Alex
