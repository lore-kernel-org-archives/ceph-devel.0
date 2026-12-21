Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815215;
	b=ce3IijtIgld26xZDGXUe6c82v3Pi+IzZqlokQXy5cfZQIq0mxOdPhq+aXJ0JT1M573o4
	 lDbM2iHgr7usxND8R3zrwPamvIhbYAyq8tmkVbNH4QZ28qCFI7LQ6PVzVTws4PVT4xXUI
	 EwOzIEjj3t6yeD0+bjA4YE86lO4LJSFD76O1lm3P43Uyb4lFFw17vTXjkUsGVGmSJgunY
	 tSQKl0qw5B/hsDxk8lnMULREQhrPy6KQJ9+74bJctK/5FgqhoOruaRpVdDuDusIOsoUBd
	 uWiU95RB3k5VM245AFpY2iPlQEATuX9qpmRUcdef1+JBgioIGZj3MAvfGCj4tijrBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NZrIMilvt/LFgMunzNAEnrE9h2S8JU1e300uLuWFBNk=;
	b=W29EVcXOM/U1+7Wlr5BEKZR6gU7GCNOiEK9hy2vxP2ktpHPq/zhXDJeazDtlh5aC1DKn
	 sp7rLXpOPXC/MDPhZbOtu6NNBqaErynhPdw4lEQvZqh4pQbBYnWFaTSxoWGMPEd14ApNy
	 ZrLDFrwO9eoZOS9axKAzv55tBDhl3O1hTlBR8MDC0+/B9jLadPYyukqVsob4bxBZa6iwA
	 54r7uVkMOn8yuMZmSQC4rGjZcWUCUsixvMNF6qQ8Rvdg1Zqr9HDKDXJHdPvFxhMKk3TqO
	 c1jkuVYsWqvk/upWuAZ8PSL048i2zoIAcbbQBhYppeVXkPo9TYFpq9KCPSBuPG7i7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m4OD1vpi;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (unknown [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0768606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 01:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0768606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m4OD1vpi
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c526cd606f0so560683166b.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 17:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797815213; x=1798420013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZrIMilvt/LFgMunzNAEnrE9h2S8JU1e300uLuWFBNk=;
        b=m4OD1vpi6reAeLktpg+BW6ViiCyV/qzkpMHHLQOUR5JFhvYtjCkaY00Hk2SGVHRm1e
         F/M2kYhAJFvMlZhW++b4/gA7bZ7cpq8+5RfDm4mgVcxvMLi4ulLsxRd58IPYBRRFpWDr
         SEFH/v7DErdlO3I4XkSzBW8mYIipj4iuTYSL9vJgTP4u8dKIjEzthfT+i6YNZ5PP+EoZ
         yXK/oO6giTkEPNIKa71z3ulHZ98M7f/aDbdvQGiOUx4pfSAERRxQyrZpmzInxNLgLOvw
         W6lzuRQyhqssU7ouCXrCOmn+GmjX3jO7dtPHqi6RiGYL7jiBlKwRQ5XoxZrFPJKGBQHd
         gFWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815213; x=1798420013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZrIMilvt/LFgMunzNAEnrE9h2S8JU1e300uLuWFBNk=;
        b=wqMvXlTSuOwCiRRRtqj3erIbwsyl9zlgBA8DNtCYnH3LImT6pOrwEjMjJuZyGDKZSb
         yeLtpc8hk0hww7/a5UvrPBvkBfs/3xg6EomQnn2LDJUdcVJGcKOxoXMj1Tg47FxdBRJM
         iD6A7KbtZBbTYulQNA7DwphGvpTxezTGqbBfyVtzK5dSVj6TOwVyyvrmXvA8SCnlN5Ts
         7jIddDuvapNlgDnBtot3r7/vgddhMjr6oHneyJshkuWay1j/J3baccReN1zWBFRHwDTF
         KvulDzAS6k+0d/vWbWyV33RXIdecLtfO4JFVdLFeIcZxM8pEKrpuGO63IfW7MvFLo0ZG
         bqbA==
X-Forwarded-Encrypted: i=1; AL+hErHRlVlIMabhe1stgRTpxOJURJqcKQlguvvfoe0FdLpsaCHCE4tK8B4TQsMhtOXVm148wXVPf1V2OiuH@vger.kernel.org
X-Gm-Message-State: AB4q+uEGqP9KfWZvcLNRmL51H3leQcsFXk8Kv8vTq5A48H3nSbUMcc+A
	wVis6mXfQzVNtV/g5KwDaPpj3baHpiEM1StwS3K4qTPcTObUg8jAejSnJRbhvZqbMGV2WOa8ENx
	KESyIpp0=
X-Gm-Gg: AZFdTZdb0yVyMUOQg9XUZJqb8zj+FExsC/T9ICqrHR3tFrjSh+D7jv+xTkNfehMMzpJ
	42bbzVt5BjCy9+2Pi+A0YLmTGebiUpCeSP5OHbBkdNk7wVpZbmsFJK6ni3botOBpSYKq+oPTBVb
	yHFAG3AxDFnNdKAWHukWaV9pstGfvnswn679jeJcudEOAAk4wYm97dzIOZVW5/jTSxcAjtkDqrp
	hZzQ2Ab0aBbRnN4f+ckpJsMeOQMmP1/uejJv//optYuQF2U/qE96LzzPyS2BezAFJeN/mLYZ2k3
	96mOEdftnn88dlNLs9tbQq4SXV/9oALzySv8AvUtzPYvYeBLQVwxje99HDQw11xyJPT82zhpVpw
	ih6kUdk1WbyU3SsjuTyC9iS0kiwe4e3LlecFKjTuZ5Iq9BXYGXWmSFTMNBQkFQ3krl3sYiKEMo1
	K31ckcSB+6xqOkTEzi/MoVmwXC2b186c7PvIa9ppxpJSgDbGIBPnYd+v1Y7phjT+01pu2/04H9Y
	L3BlXfn1cA9NS8aWAIkdx/vEAi0gIgHsY2mtcg9yunCGqfpyXH6Q1MzEXSYyIxhbZnlSG4qDX3T
	i1+bBJVclVa6i43YVK+mpDJYktms9pD+f6jN0djlCJ84CERjsBQJJsOO9rLvYLntyOu/seuyfiP
	5EHrYPfIfCDrpl3Jeh169qC3vXGIWd/5gaI4JqfEw7Ic+emV9bEQnY8+uBl4i5tlg20ihdKGnVP
	ufgNaCiLI=
X-Received: by 2002:a17:907:6093:b0:c56:c70a:7fc3 with SMTP id a640c23a62f3a-c599c65525dmr306416566b.15.1797815212615;
        Sun, 20 Dec 2026 17:06:52 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm3892888b3a.32.2026.12.20.17.06.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 17:06:51 -0800 (PST)
Message-ID: <e246ff43-7c70-47f3-8a4c-d3a8fe7eb02a@clyso.com>
Date: Mon, 21 Dec 2026 02:06:47 +0100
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
Subject: Re: [PATCH] libceph: allocate osd_primary_affinity before updating
 osdmap
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261219213053.21970-1-davemadmaxxx@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219213053.21970-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Dec 19, 2026 at 09:30:53PM +0000, David Maximiliano Hermitte wrote:
 > In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
 > kvmalloc() for the resized affinity array fails, the function returns
 > -ENOMEM after having already freed and replaced map->osd_state,
 > map->osd_weight, and map->osd_addr with arrays of size max, without
 > updating map->max_osd.
[...]
 > Found by static analysis; compile-tested only.

Hi David,

Thanks, the analysis is right and the fix works.  I reproduced the
problem and tested the patch on top of ceph-client testing
(52117d176e39; it applies with a 13 line offset), with a KASAN kernel and
a vstart cluster (2 OSDs, kernel CephFS mount).  A test-only module
parameter failed the osd_primary_affinity kvmalloc() in
osdmap_set_max_osd() once:

- Shrink: osd.1 primary-affinity 0.5, "ceph osd setmaxosd 16", then
   "ceph osd setmaxosd 2" with the failure injected.  Without the patch
   the incremental fails with -ENOMEM ("corrupt inc osdmap (-12)") and the
   live map keeps max_osd 16 with 2-entry state/weight/addr arrays.
   Reading the osdmap debugfs file then prints garbage for osd2..osd15 and
   KASAN reports slab-out-of-bounds (and some slab-use-after-free) reads:

     BUG: KASAN: slab-out-of-bounds in osdmap_show+0xfc2/0x1180 [libceph]
     Read of size 4 at addr ffff8881079b0748 by task head/52450
     ...
     Allocated by task 48468:
      __kvmalloc_node_noprof+0x31e/0xa30
      osdmap_set_max_osd+0x115/0x644 [libceph]
      osdmap_apply_incremental.cold+0x3ea/0x560 [libceph]
      handle_one_map+0x235/0x8f0 [libceph]

   With the patch the same failure leaves the map untouched (max_osd 16,
   all arrays of 16 entries, affinity values kept), no KASAN report, and
   the client applies the epoch on the next map it receives.
- Grow (2 -> 16) with the failure injected, and grow/shrink without any
   failure, with and without an affinity array in the map: the map is
   consistent, existing affinity values are kept, new slots get the
   default affinity, I/O works, no KASAN report.  Without an affinity
   array the new allocation is never attempted.

The early return goes back to 2cfa34f2d67a ("libceph: primary_affinity
infrastructure"), but there the arrays were resized with krealloc(),
which hands back the same buffer when shrinking, so the old entries
stayed valid.  The arrays really became smaller, and readers bounded by
the old max_osd started to run past them, when they were switched to
allocate + copy + free, so I think this wants:

Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
