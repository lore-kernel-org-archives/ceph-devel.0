Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866000;
	b=EOQtpGmLobHSNkT05/bnveYJgbKV08A3/YPLywCLQ5mAkjtu6KSDGQNkYL3mS94AMVZV
	 9oW6hvmfnqNHhnC6uIVCNxKORFKd3UvpTpR4XTKTVPpYH1EhlzB8JcEcl5AClRYXlWvJM
	 9fORUku/J4/cZadodDiXqudK97/MgZurcgPUF+FALGQHtNlRyt+xt2oDJv4uy5llBVHCl
	 dvVO+VRKqbbYghGgTJ5Ya7CphlrTBUIcYS+XYF2+1NeFYK3WOblS+Sd1H6zYGEiC9tQDO
	 LWDjSLBDV/c3W1S9OnvGrZit0eciuFrwaS+y4pWBrhe5DSlE9cdhE7xQmwI+ZGmNj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=l2q0I3GdUMSg401C294OM8R2gW7s9Bo7rI2ot9ewegg=;
	b=Xqzr3CRM3swIentrA1BqJcheuVcvrv9D124phhs/rCTMmFwd3G/g2Z/QrsMK4PKYzgqD
	 jVi1egwBcLyYwV86UdEYxEinOd7weCYbo5YO4T/9N3nYJXiqkmEFo1b7IUKVwVwBW8hOI
	 0MKy/DE524yUs04SB66BA1E6Waicm2Zr6YF2SmK9l9R1WTdzRhiAykjb4jjM80sRvHM9m
	 Ij3naCAE/GbvgnmWe/bGhenphlAfxUXylAk1ixEYAhmAXj2AQEp7JM+mDkRQwnsiIqhdl
	 +wjUCE8Fg5LwMJWvhMOFN+i+1CoLRgCAT++HKwMop9ffE+dso7i/tlhEH8oES5RI9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KnJki9fI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5542606A683
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 04:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5542606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KnJki9fI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so58455555e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 20:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798865998; x=1799470798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2q0I3GdUMSg401C294OM8R2gW7s9Bo7rI2ot9ewegg=;
        b=KnJki9fIvZ8sGq2VklRv+hUFOF5SybYSK7rjqij+QG6YWK1rcTXplipy6gLec4kbNS
         mqK/Uwlc3LDcbAkXHnA+iE5avnFJr0orvMU3MFRKmzM/XjuCa0QhLmM5ELzQG2tI7fR5
         zBpHOmuKsMjjY2buL4jyH1cmIJHMgc5fIxZVH3qu+nlbHtMxelO/C4mJ+SKMa4iy9MTr
         7ESbzIpNJ9ivSsQPRuYMI7HAUjLetQOfhb0T4mDTdQs1X8Id3EnQuk5lyH0zfCz7Qs4d
         7a6h5Xl9XUXMxDVU3mZWyNT+wHvW/U68BLBl8d0Q1MCoet99YgnkUp+vF+L2LofYNJnb
         EWKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798865998; x=1799470798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2q0I3GdUMSg401C294OM8R2gW7s9Bo7rI2ot9ewegg=;
        b=VyRHY/cELjbaxt/XgfzKSHwHECTL+l4fbmsoVs3HmQtZGUNy0Ryy4HW6MaW4ZXwV8z
         LcRniBcG/5FXmdMTejZpPz3JVnaZ8YcDURbLy6I/ERxMjFy5cx2SdLhtY1tbqZXTLsUZ
         aPapK0MspmJizI1vRM9CWD2szu9dA40GgWFVhK8NpJwU52JYc1lzSgPxw4wyeFN2aHJc
         SxY4jSDX5SDuREhFxJSq+6H5avAbxJrpoTpIrr0GHFFngxP/l0DieqIBWnGunEj5moT8
         YQGLIdd21nu26vCpJLbxJ3XNQVNQ6EhaMV1JWTKeRduogp3ySCzVsZhJ7AcNFVBxeAsC
         ZFGw==
X-Gm-Message-State: AB4q+uHGIpVF+GLrM/YQo7DjhUvqhDAKmr9NKyNk0v4igyCqDNZCdcDV
	tfQktRjtQ+DQ3PowYQXCEe/7vcTDCjldPQDTIY64aEc4NZjYp28QilFWrqA3Ect8mmI=
X-Gm-Gg: AZFdTZfdyEwIw1ReFAamZbVLipYfsIPUIqr6qLUO9nRa/NY5KA4v+1Byq5aanIIjF3C
	/PXMuXp1c3L9zra/UGlM2Rv6/CYxLtbSW/Bk4nUqWnJ4n/92PHsJ5jaJ8fc0DYiQMRXcwyG/X6j
	Xqi2HHtUDDZBnS5Lr0pnhCcVWjIs7PIJW/OHuovMCOiZ3SjI82d7ZLPO66sszc+ue6JSojJ49iT
	Lqwn1hebFSJQQ1UqdiEpfU47yvtaW9JzHOyHOAP2nJvpxaxikYSBaEhyg8E/M52y1/RkU747uw3
	e7vKjWpamInInJIdB9MriDtFZLAzL8gzVT134pszJjfwE2vB8OR7fuXngmqjgLUCQiTUjuxUEY3
	uNHCKrKwldZQ2fxBRP3WVA63Xdk/szDysVMKauMXHfk61//QUOBgokjLMFows3T6NpJsrLzQX6Y
	KxjjoTjV6hlxpQotFnpDBNmAlYvxFbDUTrcssMXS2jL5jE+ewJuwYyTCs7ncG/anVvzhlW79osL
	TZ2EX1qUKWkcsmdoxtnzAOoM8xsMUGb5q9BmwG+MFkIht/jpBvROydC7uskhcUXXUweFTVCqEKT
	UKg/NKvYZur697HVBjnL83Ozwb1Pszi+yjY2Zuv6C004NfT2eiZFuVoxlcqLOGa1OsZb+T2JKSH
	rEf9Vtg==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr545397605e9.34.1798865998242;
        Fri, 01 Jan 2027 20:59:58 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1094002495e9.6.2027.01.01.20.59.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 20:59:57 -0800 (PST)
Message-ID: <b1eb2cc0-4a27-4729-85a6-a2605f72d7a1@clyso.com>
Date: Sat, 2 Jan 2027 05:59:52 +0100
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
Subject: Re: [PATCH 0/4] ceph: writeback and page cache fixes
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Rebased to the testing branch and Drop patch 1, which has already fixed in the 
testing.

Thanks
- Xiubo

On 12/19/26 8:53 AM, Xiubo Li via B4 Relay wrote:
> These were found while reviewing "ceph: don't let a mapped write
> overwrite other clients' writes", in code that series does not change,
> and are independent of it:
> 
> Patch 1: fsync() (without datasync) returned 0 after a failed
> writeback, and so did an fsync() restarted after a signal.
> 
> Patch 2: writing a folio of an older snap context from write_begin or
> page_mkwrite oopsed on a NULL wbc when the OSD request could not be
> allocated.
> 
> Patch 3: an AIO O_DIRECT read into a shared mapping of a ceph file
> dirtied the folio in the messenger worker, waiting for a folio lock that
> writeback held until a reply on the same connection: the connection
> hung.
> 
> Patch 4: a folio faulted or read around while the file was in MIX (no
> Fc) stayed cached after the client got Fc and Fb, and a store or
> write() into it wrote the stale rest of the folio over other clients'
> writes.
> 
> Each was reproduced on testing and checked with the fix, on a vstart
> cluster with KASAN + lockdep and release kernels; see the patches.
> 
> Not fixed here: when the client loses Fc, writepages_finish() and the
> invalidation for the revoke drop a folio pinned for DMA (an O_DIRECT
> read into a shared mapping), and what is read into it after that is
> lost.  Keeping it in the page cache makes the client never ack the Fc
> revoke while the pin lasts (__ceph_caps_used() counts any cached page
> as Fc in use), so other clients wait for it.  Nor does patch 4 cover
> data read without Fc from the local cache (fsc): netfs reads it without
> asking ceph, so it is not marked.
> 
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> Xiubo Li (4):
>        ceph: don't lose the writeback error in fsync()
>        ceph: don't pass a NULL wbc to folio_redirty_for_writepage()
>        ceph: don't dirty the pages of an AIO direct read in the messenger worker
>        ceph: drop a folio read without Fc before a store dirties it
> 
>   fs/ceph/addr.c  | 135 ++++++++++++++++++++++++++++++++++++++++++++++++++------
>   fs/ceph/caps.c  |  20 ++++++---
>   fs/ceph/file.c  |  84 ++++++++++++++++++++++++++++++++---
>   fs/ceph/super.c |   7 +++
>   fs/ceph/super.h |   5 +++
>   5 files changed, 226 insertions(+), 25 deletions(-)
> ---
> base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
> change-id: 20261217-ceph-writeback-fixes-0e22ff2f1c4f
> 
> Best regards,
> --
> Xiubo Li <xiubo.li@clyso.com>
> 
> 

