Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015907;
	b=XLjUmRCKmwU2eKT6T+QD7mfQ4TmLLJTbsJW4zUiAcXR8OqiORlEy1xGALQBOUd10yUDo
	 xcyjYDVPBDJai+7Iyt/T2iVbkz2/q/71/dHDNkYUZECiHdFyejVQrqM/rLPtHlz2KgITD
	 iN5ESDQxJmisqhjYZGl/s4fXEIZJco4nqsdWsiy4fQhSunCQCZlfwVQQfibzdX1OPF5Z/
	 DJ+Npzdg4oDixKtg8FKtEJXPxkA37OQ16kAYfp+ydS6Z1+M+JQMgCSf5u8xsywDh9554O
	 jds/2mKODhP4XEB1sR+wHwivOyrm1iOzJ2kSlypr18scclNRdBXfyvqUc4Dp/MK9vEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KuNnD+8cnwo5A+pJtKJ2xrX43ckiW88yUwPXJcRGMWQ=;
	b=ejjeqRwaxeHntgk+O4t0OfWuEHJNQ3I0lNI3Fm0Mh4mEpEwra/FSVo346p0QO3+UX7Ml
	 xqyasdI3Zwcrf35CdPLSLCv5tbhC0s1i4JNrNeuazVmkCiieEgOhKE1k8jtl/pAP2s8UO
	 4PO+tOBH733iIf5eAih6/QF2reVETlbO7UA6BwkNIAnpglTUS+jzN6A09g1FUalsfwWCp
	 fQSL04IlWkaxcguGbh1YRunpgazStEvlApvC13Y+wTvPR31LTUjvGczH7HMYeFMKPlKo6
	 MYPQ7CitlyWTIsP7Un939VQtkIWGLTSemFw/7FH9ilSOgw46bPT5rqS/dQ/UR4aS8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=goelAJuY;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35EA606A338
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 08:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35EA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=goelAJuY
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so1785525a12.1
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 00:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798015904; x=1798620704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuNnD+8cnwo5A+pJtKJ2xrX43ckiW88yUwPXJcRGMWQ=;
        b=goelAJuYFyZBUJKPltaHrUeodce1e3aFlNRdhLYNjql0n4SZ4rHu5GbBGsFTejEigo
         J6RiR+QW8Sw763abhmf9Wh4UtArmhfS1jC9/IkaxjP7MjRBWr+g61vl1qCauuEq4xRt6
         cqkL3ncRzbCgdHBL+VaBPJtePAqXI/wCHWU+e0DtEqCWmZCnQIDOBtdAMkKGNNNWMALq
         HhY8uB1Uvg8GOyRVOBDJFBElTQtOls9vyAdyk4maFdILYaiiRKOXHj26Q85y/KkWkSq+
         wJW0EQ6tAlS6S/UzSrcTTQyuUMgB4/4NoQwYeYAomzZv6oYc0wxvid391+ALvxwdJ9bY
         NhXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015904; x=1798620704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KuNnD+8cnwo5A+pJtKJ2xrX43ckiW88yUwPXJcRGMWQ=;
        b=XBdYkfbr8fVUR7tnF6ZWL62U+krDYS8S1bh7947chMbamz03Bhpcie4xJbjhjbho9C
         9p9F3hOJL2tG1snF77zKlr8crPrPoqzLyHq2gEb4Lgho7EJ0q8bfVHJlxw3ITJWXbDmN
         26ePyNL1Rn2EUvfax0aXSBvzxBfLHGj4nIxPeZ6zd3q38cUp4V1A8D3MsvB0n8cHfNmd
         +7Ijs+66+Y/q9WJ8UZuUcpPBKvOxP4j6CAHc0Wu8f4E8sulFh2b9y9pelT5nRQtmUhna
         hqFXPmPS6bT6lo2CPyCdlqm1pvhPaifqZCXI3cqI82+NRa188ocisuFJg7QcVItg9OwK
         1qKg==
X-Gm-Message-State: AB4q+uG6/yM7TUziI8BW0rbGiEWpfVaXUWq2CKeyRp85TyFN3hyEYCbb
	0QoADicgtJ4V1Qb16XUG3OG3/PXGjVSr3lr/gyVnPGUwfSR0I2AbPV1rzFg8N1pvywLIxzpCwT9
	LN583/1Y=
X-Gm-Gg: AZFdTZf/nvbDnXppK28/AEYLsTbqsjBR4hWgZ9utMgdI6ROffuLzdkFaDaR+AxyAmTP
	2UtVJAeWSiahndFXe49pv5OLcRuSXJosIaCrtyrwW1P6AoA7cB7Hy8IXGcFSpzyIrAoowKA+9Hp
	UIyxVYtRAzf1lRSVL/q3KxaiarrgQP7sOr9+UE55nqeFrVBTXj/T8LXiCKBC4rPOOLE4iwSFwHF
	4RJaKhaC46Qwdk9VpYOGo+lEM1fTnw363/Lg0w0vMWUnx7NYQM1mLUy/baIe6+KNzS6DVhzw3Rm
	Dq895WmNj1L6az0T1Cu89dcT9uukTR07PxsVZ6z4Q8ffyCUsWuFPOPn1FUtDhCYU/mCMUh3UESi
	YFwgtOoUwhQlg8e6nAz4qhcdvQ1vw/M0B/Xqup72bGrv9Rs/gH0DEF/riw2Wn5E8jC94qQVflre
	Xa06WseFr4/q9btNnQxKR5JXfMd1v5eWp571lI5SO0SZJZBf2ZSx3ejsxcUT/ql92AmyWOEMQiW
	SDxthUWx4plaB5nLiJ95+2f+hN1c96QpCIr00I7fwp8mylLTRnZvDaI6f3BlLgWCRkccMi/hy2/
	eoi+jX/z//pe8Ge3kMiXPjlDO1H1b1eUbvfii+LVoCioA0vy5uzM4wDgnCwCaGSWP2X4fS2T6ce
	j9gIhVVhYysMfNY3SymERpLrR9lWt2APLHePoupxw4GSS1WhW4GEPsHIF+yIreOE/rpfmVkGW7p
	J7njns3cw=
X-Received: by 2002:a17:906:c141:b0:c52:55ed:709f with SMTP id a640c23a62f3a-c59ea5fd546mr320973466b.5.1798015903975;
        Wed, 23 Dec 2026 00:51:43 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm10500146b3a.37.2026.12.23.00.51.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:51:43 -0800 (PST)
Message-ID: <a103177a-019d-400b-8bbe-8fd6cd65629a@clyso.com>
Date: Wed, 23 Dec 2026 09:51:40 +0100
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
Subject: Re: [v2,2/2] ceph: don't wait forever for undrainable dirty refs in
 vmtruncate
To: Alex Markuze <amarkuze@redhat.com>
Cc: ceph-devel@vger.kernel.org
References: <20260829-b4-ceph-fix-null-oldest-snapc-new-v2-2-71fb4aa49968@clyso.com>
 <20260905154632.3446719-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20260905154632.3446719-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Sorry for late. I just missed this thread.

On 9/5/26 23:46, Alex Markuze wrote:
 >   1. fs/ceph/inode.c:2357: Skip-flush fires while live cap_snaps 
still have dirty pages
 >      Xiubo, `i_wrbuffer_ref - i_wrbuffer_ref_head > snap_dirty` only
 >      proves some orphaned refs exist.
 >      Skip only when there is nothing drainable, i.e. `snap_dirty == 0`
 >      under the existing `i_wrbuffer_ref_head < i_wrbuffer_ref` guard.
 >      If `snap_dirty > 0`, keep the flush and retry.

Right, thanks.  With orphaned refs and a cap_snap that still has dirty
pages, v2 skips the flush and truncate_pagecache() drops the cap_snap's
unwritten folios, so the snapshot loses that data.

I reproduced it with test-only injection (cap_snap writeback held back,
a vmtruncate to 0 triggered on the inode): 4 orphaned refs from a
session eviction plus 4 dirty pages of a new cap_snap s2, then release
the writeback and read .snap/s2/file:

   v2:  vmtruncate skips at once (ref 8 head 0), all 8 folios dropped,
        .snap/s2 pages 8-11: 0 of 16384 bytes correct
   v3:  flushes and waits until s2's pages are written, then skips with
        "4 orphaned dirty refs", .snap/s2 pages 8-11: 16384/16384 bytes

v3 keeps flushing while any cap_snap has dirty pages and skips only when
the sum is 0, as you suggested.  The base kernel keeps the s2 data too
but never leaves the loop after s2 drains (the original hang); the
orphan-only case and the NULL-oldest write case (1/2) pass on v3 as
before.

Changes for v3:
- [2/2] skip the flush only when no cap_snap has dirty pages; Fixes: now
   a6d37ccdd240 ("ceph: remove the capsnaps when removing caps"), which
   started purging cap_snaps on session loss and so made orphaned refs
   possible.
- [1/2] read the truncate state under i_ceph_lock when filling the ctl
   for a NULL oldest context, and describe the caps.c WARN removal in the
   changelog.  Fixes: also a6d37ccdd240: a NULL oldest context for a
   folio still carrying a non-head snap context needs such orphans.

I will send v3 shortly.

Thanks,
- Xiubo
