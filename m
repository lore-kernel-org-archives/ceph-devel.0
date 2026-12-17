Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467870;
	b=Wijvt6opb0Xst5uKfUWgwQVAFR1Ia1vcEYM8MllmUanfeofo9hO538RcalVepN7ltZrD
	 YmW87Ph2lDBBa00uUhSAbaUV6TWz7+S+jP6bxEadoGJKcDmTZ0QMRy/t3uPAc3wwUcffJ
	 87/4Xuze5RqB/ghcbVNah2/uU+b5fElgQizMecKP57LZ0oPGuma6Qp4tsv680Cn4uiQN/
	 aIFggt9VDF12n2jKXSmi62sDF4MDOeWHzlm5A66IV06KnB0OLKayyAABhxw8GMkNZbkLr
	 oeYGaKKRKy/8XZiWKh/W+RjPBqzbdNi+anvaDrHiR6GcFjxTsReja/jsiKJa0sz7JVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=71+RU2YAAtyqi7rnOx+U0N0gUOg+FZ/B494RYk5bbnI=;
	b=xOrD4wpnpGiafvtcX5yDD+/HVvJ1D1YHMSXGBge0BzZzTlVjQ+fFu1RoRD25E1kdxQbS
	 /LEaIBOg9QlGxTJt1Evm3Nv6GZvrUphOr3qmfiY+pvtrolcprF/FqfKdYBCkaEAFyswCi
	 Xm+xDIkK58VAx1JZSJ1AoUECHmKidvO7EOYilIhKTcT4gbyw1Xb82X84SP+LvG7mT3Rnc
	 O48Q86icO/1u1H2mbNf6jo4Hr4uDHu0cHqzg+6ZfkSkUNs7R+m/Fif7eGbQ2jqFreuDeM
	 1iRSYPagiKF3S8kxbUIju5qxkY5U34tVBTqf2rRfQWuV18XJ+JwOEBRvcF3E9bH86hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AZ4K4wMO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E801606A320
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E801606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AZ4K4wMO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so1673945e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797467868; x=1798072668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71+RU2YAAtyqi7rnOx+U0N0gUOg+FZ/B494RYk5bbnI=;
        b=AZ4K4wMOeXi1EwmVTfio9DhVorQOTs+sRMo5IrVTYolpGC9beA6kik+1VKnCoFBisg
         FqOxngY6xnJ8/EdS09VNZ1Rd/Tep29FUME/t9SS/vjA2gD25tA4BScJlQciaDxF9/W+W
         HgnoGRAujMCafZ2AC/Pl4pm6wWyXmJ8EK2s9/p4oZd3aZCKhVuT3xeA1hXl7jNkJ47Gp
         kc1O/mJrLNTN64janyhda8JR/z0/WSpcSN95JJDi/vFGXLi7xY3u0wM59Uk8//SinCDv
         ApxdrudxnlsxsscGapJ2Z8Upp+r4DUl10lR5qZzgD+zG6OTIk/YfibwJIcWPxnNl0Rx+
         +/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467868; x=1798072668;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71+RU2YAAtyqi7rnOx+U0N0gUOg+FZ/B494RYk5bbnI=;
        b=JfA9i88s9EwasC6oHLPCBWxp5Ctr50UlNkXektVYfQ/izljedRNeNW5yMF4U+Cg0/n
         +DghFt5Zz0U7g7WeSr/X3Wv4k49MPc2uCoCSCHsniofEN3dYmjvnIwdBovG1YQXmf0OC
         TlgcyLoxwHyQOm/VXTbIbjdcRL8qdFFemU/l1mLemmXtbO+gOG4nW7UcBVMM6RZ1kns/
         uFGHdYTcLtLKCElAwQgGblz1vT1Zq59OtwJQs7YWlOpWQkNr8Hdpz6YEo/9elYHcdiVI
         ObCrdaJNBLC0fQnc8c7Mo/OPlQtMH2xUJO1y+JydjdBQmmYfndrRZV9035SxEZdpcTzv
         qoLg==
X-Forwarded-Encrypted: i=1; AL+hErFULMmSA45PmqAPwqzEZrJI0Bw9BjWZECnlgxIVMhyLtoLrKCCpfR5Jss6fNfMO2ebGUb1enwnP5NBj@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ2WzcGq26gFI53tyChIKZINhTffdrywcPWIik7Pmdx72Um+u7
	nS834+39jW1W7tCYWZ2/3OyyiR0A6AgyokGkxxVW64wePDJe4ScHShhLdoeclv365JY=
X-Gm-Gg: AZFdTZe1GHnhX6KGCqOmhwIP1Sj7hrYN5tvd0ccBFvcplfTl3URteIW+ch6tsysgKQ5
	UfAUDKBDDLzSR9NnR1tnULrnuYP8gazIxK10V6fF81rdEpKtTiuNaJEf14X6mGEbg/l+WTFEgZF
	HAgPIstzrdGE+mUkbdJYIgVqSuGxHukUkaPNew4UWIgSN0Qo0OBNJyA22A2K7nGjxkdIhopL/ni
	Pnm14KN7Tre1LbqyYLzvGSmbBBHT6nzQcfpWz2j/3ucSyDNBNh/pE1kgI5xut7BrXgFNo4qOZ4t
	Vb1+9w4RxKT7c5CrQToKhm5jLPqzL/IzVpkB8CI/AMdipGNMJo7hbxfw3aKbay2ow4U+EML1RpO
	/jyJRC3zSDhlQjV34wNLZhBhu8u+ZNNL6qxeW9savrWujdHF3cjt4f6kwjYcsZ2PYkvL2f5WZ41
	7le3Z/izxO73xiusRf5O7a9Wdnh7xqjdtW1VYc6JrFNZEsOfF+59aulztqFklS77cI9eWlDvPLb
	wx6+BGEHiy6ImvISt83XcwFk4lGRWZ61qJ9Jr515NTFktPGHzAgBtCjIDxaCnMD3/B6ZKprDvSk
	qlxKlwmKJ5/W5ZdSVY75cEaD1cu9XtLkEdq0lXGEYe61Cefx/QbruAhqy99nm/AjlErTT5OFLDh
	hCip6+tRxwQduq9kabM9e5U+B+gWa+3Dq/14rhz96TIL1p2m27Sd9nD9L5SCgaL/5cCnemu7jX7
	srwt4HKlc=
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd9e0c02f9mr3397075e9.24.1797467868047;
        Wed, 16 Dec 2026 16:37:48 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm58307435ad.64.2026.12.16.16.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:37:47 -0800 (PST)
Message-ID: <12365d1c-8ae7-4ad0-8853-84711abefe32@clyso.com>
Date: Thu, 17 Dec 2026 01:37:43 +0100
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
Subject: Re: [PATCH v3 0/3] ceph: don't let a mapped write overwrite other
 clients' writes
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
 <20261215132455.3651188-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215132455.3651188-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks a lot for the careful review.  I reproduced all of these on v3
with injected delays/failures and a test module that pins the page and
stores into it:

- i_size: a pwrite() extending EOF into the last kept folio during a
   head writeback lost its tail on the OSD, though fsync() returned 0.
- Pinned folio: the WRITE sent live pages, so an intermediate store
   through the pin ended up on the OSD.
- Redirty before folio_end_writeback(): a second fsync() skipped the
   folio and returned 0 without the store on the OSD.
- Snapshot: the write fault spun in ceph_find_incompatible() with the
   folio locked, and the unpin hung on that lock.
- Op 0 of CMPEXT+WRITE: on v3's base a failed message allocation freed
   a stale SPARSE_READ op (double kfree); testing zeroes r_ops now.

v4, rebased on testing and following shortly, fixes them as you
suggested: the length comes from the size read under the folio lock; a
pinned folio is compared, sent and taken into the copy from one image;
a folio under writeback is waited for and rechecked, not skipped; a
pinned folio whose older-context data is out moves to the current snap
context, and ceph_find_incompatible() waits with the folio unlocked;
the allocation hint and write metrics are added to the kept requests.

Going over the kept path again found more of the same kind, all fixed
in v4 and listed in its changelog, e.g. write() bytes that could look
unchanged and were never sent, unsent runs dropped when another diff
request failed, a retry redirty missed by fsync() and direct I/O, and
evict() waiting for its own writeback.

The tests for all of these pass on KASAN and release kernels, as do
the earlier tests and fsx.


Thanks,
Xiubo
