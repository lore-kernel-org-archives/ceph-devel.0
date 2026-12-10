Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872114;
	b=Q1mAc9hl8sd2mEgeYeQHHTxbvruSlmEDnK4MJMXH8WOOAc79L9LUNw6ssNqxEITTWnxH
	 fZ6Fy2OmkwRZaL/7MYLxuT5L53BGfHuH6L3krg4XcLXotJ3xg/vvsApsuzNczgWwaeUnh
	 gEAEdsRPy08KaA3YwjHxSob5E47bTL3i1igO36jN/CbMo7sxhdoHdvSAnPq5LmVBhJULK
	 6Y599T2k3/8CNk4ucfWqFnlDVla2j7fMm7T3TqpMm50opWsJSYZRE5HAZDH2GLt5kGKeq
	 g/F0l85YWAs2GH0M6deF74DJA1f0RWavXVntesb6ChhZhCpTBG3sMydnGwUy/GmltwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
	b=T5YgbiFYhmpEK4YrLohn2YNOwlcR+tVSVEFnEzAaYG3f/fgS/1FBKtZKfGA+KRtHVGkJ
	 I+aKLVXT16jO+6M52oF+V4gFSb6ks/5x5XbTRDygevpNWgDmUoU6d+7PyNy85H/z/N8OE
	 U0h6iZ9jms39HEhmsZHUtLZSOA3PulA2v4EDjFxzTwPPQWknlbO3OoMhyHCbXBuwNCL4D
	 cnznUS6QTA2fvlA14ZDC4PvE/uEEsSCrILJw8SpgfJDllGTPwgHJkXwaiIhj1xq5SsIQ0
	 nhKaiJHcy0DLvAVO+r/g/jIJ5lhPb1Ru/yIGBcKJvltps1Uksd495/V72ggq3GyYjMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6FD606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 03:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c54f99933e8so32554666b.0
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 19:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796872101; cv=none;
        d=google.com; s=arc-20260327;
        b=UoLAO72bmrPFB96sWhUblQ/L0oFtz71d5F1o2quh0S/sE/rKO4zn73+Nuer4xUIUc/
         MmBXkLbprlnjyrOFHF+wuiPxvlGGAIUaHDuw90vmIb2YAn/kPoRF7tXyBRKk+jC+9MJo
         plXDatN94OtZX0I/jhK5NYnMIR4wru8c352gTb4pc4vaRF16IXufJgV6sPVmSWkbCsqb
         YCjCZBSu0zVsRqv8nW+iPS4o2RLdeoHbDSGiGQJCtDQVAGpgEmIGnYgJnJAPvLzFTUBa
         9SUCtyaMNfzBMu6oOSZ4dG5ndlezs/BFpXuVWT9K21Zxd1Mg7SdCRfuiG2IuZuY0erLw
         596w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
        fh=igqD3wAn0qVKfoNqdEZROfgSFQQs5fqOritN9Vg2fvk=;
        b=Djjry5KEgmlUkwq+qAiPNc/Y3xRAuVIstD2tdxTVtQv25yBwFbtVzNz8BcolmuvzU1
         TJHTutWTp+0Qj2xT1XqLHoRfkbx09BeuMjGU8nxDtN+os96l4izTl/u1v0fwPNQ8P28T
         g1deeFCuL0mymsEZtd5HHaYjpDVDq57I68kvCNUtNEeu9c6YcTKD+Ji6Sd5DPBa9l67s
         AJd3c9q9ZpxzjEZB68Dh0WFeNxkOjgOEiEvV4dbUAHgyIPfLD7CJcRuELZdnbWMVqxMD
         jqNtQm2MYwpVytB+71CKcj7GboR9bdaI7MGjT6e9dgSMABXHu1iK2hAShsmcXFeAYopR
         awgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796872101; x=1797476901; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
        b=BaKwHx9K61jA8P2KREyNBBgw2Ot2MvFiU1/iCvWjjcu4o6IW7rOihd8lSqxnca1m/F
         kQfbZ1mBbf/CM15oN95OEEkx7de2IzUfQoisr1wmMuMY8VEVGlw3aYvPaT+qgVdsNGGH
         ZerazO4iNCR8dDtGV9aPyFj4Hu/bZWfX1m/ACfqYJi7W1aBRAs3Y4wtQEurATk4MHAT1
         a78CPlx80Kdfkq9h+yU2zsMMJ+eapJSaQnZXjcw/4Oh9xjMGY0C3sb55W2bKeoAWMYDQ
         qMspul0R5zvt4gJgjdL3f576f2T4WDLy8jq5WgS5tv3knuCpJL1UfQHSP2SwgXQG5CBV
         m9Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872101; x=1797476901;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
        b=qGtO88B/qd/Lu5VbnHRPd2sevZzNZSmGLw5snK9RoSYdeAREztSoEKMWDqpiqzW8BD
         yyZ5d7vCN5DagJ3CFK0AnyTGTn24ISWejXxvoU7GIgU0/zof45etmAsWmU95eRMLqa7o
         /jeYrFPf0NzlSKipNMKyqqIaNygz1DeydAj4TuoKYy+5rh1u1kermuz3pzkwbjKvhu+T
         vGi5vajqnZCKtOK4iUGEfnUIlBbbR5NYClLmDV6oaX/XHPq8XiQcN2M6xEr+LWaOBy8P
         Y6uti3bG+qfY59PTG67EeUWfPUb7eW97Fgu5n533NlQbNR1MY0BHMECaHnsu55qe/8al
         yIDg==
X-Forwarded-Encrypted: i=1; AL+hErFizMDTRxWno9Dq6mc/7+MeXXqDVaR8TCM+kYR4DVYoMSNFMXI2YVyoitKi1QWc49gnabjcPdrmQ+Bu@vger.kernel.org
X-Gm-Message-State: AB4q+uHCMbBrF+x/a/4Eiju2FhHcllNClHQ7KhwTn0/ik7YkMXmHKGON
	DhzWVUJV45tbgVpAGbORu32JQjRyR1GOb8tG7EYKo0kXC9dSqQ1/QomJG1Hp65LkzfUGyB+IjSA
	gBKqMgPtHF4EQgw/XFMDq5oeCn48Aq/JfRyUGqDEPDw==
X-Gm-Gg: AZFdTZdcQ3AK3igedlz/LOnO+hN1q3QCkPG2Gw6MXVkScjP41u9Dq7BnmalCSAEn5DA
	KuMQkYsPAoYACcB6fhcEwBrxWnkm93WX+QcBpiWvmMwpse9sJ3qrbmnxEBkv3uJCqX0QT/73IlF
	L9ZcqUVKxvhlm/b7jAebpVBOUlojpA9ytEKpA+o3Lu0B2Qy0FpZgPW6UJd3r7bJLHgSGllEj+Jq
	skBj7T4M5lBZ1Xge64Wj35KoB5pOwzua9rm5yzrkzf1qArCCqEegCJld9E5Q8cmZK4ASqB6pii4
	jNJ8q0JA9kam7LIwEC6ck/9fum5fixM0BmQ7l3Ps+RTi4OBU3bxEji78C9+Upw2wLJbkX/oA+be
	tLXexjwQckUcAtH1Z3lWwg+utB6qHAsE1+jtWZa/d9Q0+WtcIwvHoosnLnDK2l2yW2c+NVMSjxp
	BDP7jn50ToarZfF7mxucFBqfeueQw=
X-Received: by 2002:a17:907:3f8c:b0:c51:5589:355f with SMTP id
 a640c23a62f3a-c5595cf161fmr390955166b.5.1796872101268; Wed, 09 Dec 2026
 19:08:21 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com> <20261209183557.2791871-1-amarkuze@redhat.com>
In-Reply-To: <20261209183557.2791871-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 10 Dec 2026 04:08:10 +0100
X-Gm-Features: Aa3M54rdKpZzMWbXoYIqwADPNZvQnxU5MW2G2sCly3uxCFYgIbuihdmOiHm0evU
Message-ID: <CAOJNxR+=iVazB7ycTtnBAAkgVpU+hFkEPJ0QTjM4QyN0qGG9PA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] libceph: support pg_upmap_primary (the read balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

On Wed, Dec 9, 2026 at 18:35 Alex Markuze <amarkuze@redhat.com> wrote:
> I'd expect the client to wait until it has installed the full map
> before reporting the pool missing. I'd be interested in how you see
> that case fitting into the pause you describe.

You are right, and it is not limited to new pools: the epoch is bumped
before new_pools is decoded, and __decode_pools() drops a pool whose
entry fails to decode, so a failed change to an existing pool makes it
look deleted at the epoch the monitor reports as the latest.  With v2
I reproduced it on krbd: writes got EIO, reads returned zeroes, the
header watch was lost, and mapping another image failed with "pool
does not exist".

In v3 nothing is decided about a missing pool while the map is
invalid: the pool checks wait for the full map, such requests stay
linked to the homeless OSD so they are scanned again, and
ceph_wait_for_latest_osdmap() waits for the full map too.  All of the
above then complete correctly once the full map is installed, and a
really deleted pool still fails with ENOENT right away.

v3 also stops taking an older full map or the FULL flags of the
invalid map while it waits, and adds a fix for osdmap_set_max_osd()
leaving the OSD arrays shorter than max_osd on -ENOMEM.

Thanks,
Xiubo
