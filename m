Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570924;
	b=Naqndj3yelo9n3JQZDTVKUV4pVERG/CX7K7Bfy3PefSOt/5mWFCzQdrxM8IZRSkb6Jee
	 /e6zwZlOogSzKWP5hahwmGv3kjrFnIwIJ6asLJk05FpMLKFt485YPljJxDUKCGOHYPd+p
	 b4l2BecCR+sCzDutyVUUKTUj+kRTiVYeKk25B/bqAWmFlvgszbKgDKQFmdmNBKrd0t08J
	 CQSlAs9ioYoFRgtyg0SEacopcd9Lf6T4e4QYjJ7Di7PZthX7Sma+3MFnmmrRacpBgQ4dw
	 4x6rEht6ukG+u2LmNKuK3/IDEnYADg2eUx865BEbC36gY/UYqEQYA6voQNPDNyO1QUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
	b=aCxC92rIS4BMkclHk56S4gJXT+ecL8O41xt8Z3jhEE0zfvI/9E3Vu+miXj3xOgTFEbnY
	 592wOgnJ9UIrNEWY6su43RwXlKubt0EmT8Hi9S1bmBfzdvttzVZYC2VL/W3oUSyi7mE5D
	 oZtkSbnWAf9rjZb8rXNbDAleL2+rsX366kmzPZo3hhKnJcwyB4hXXetl6N9RTX5mehlSN
	 iKH2TzMhpncuBAO1oOUvwqZAwBvi9zQEhi6MsBNQrny55TKEOPOLJR0h53r23dwluRnZO
	 8twZKRTXIl4CD2isXAnRcEzMKnIxRB9MgdEmsrw9Vzb69f/GnPP/jiTI2UA7lpZ/7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=T8O1ZBX5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD3B606A31D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 05:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=T8O1ZBX5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso12993905e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 21:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797570922; x=1798175722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
        b=T8O1ZBX5TNOpNzUtXLfFjRjKFRwoAK3WlZ/gAsPuomLukCl0Euy4GwCKv6T6xvM+AL
         a7CXwPEA3mstntUeDyw9Eq6vbE+HssbHldIJVLB0yJgn3AT+tlhTQGVm09PLt5Zgy2Aa
         6qw7+ZnNmJ+CsyFgXDMzQ0YGiRCfYwfscQmKN+niNbjqAlbo4HvRDpvkUYi4kGVEoRDJ
         hiZAeEOVjCUi42NRb7mPSHM4qL3qZJmfqE+0c3tWlEOlrogQ+S6A4wG8tV0Z4lq1itJ9
         WfJ/QHf3FZrGuHSgxIILwgJG0Z0aBBvcKHJghoz6/HVrbGm7yMwycXEHBDDC/ygi14y7
         AfEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570922; x=1798175722;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
        b=iERn3RBJTpMxvcUQAYjmRbMjGkDPJoYywUqiK+shkj8818QorsKKpGXm3SdOo8spMj
         ANYaw6ny+uGaf7ANwGfBge1X8WkbOPjSYHEA9OTG3c4fcj8e6N3KEyBBXiGPztilU/Wo
         nHG986ZaAswoRLgjaihPjMIy4jHM4/KJnpKs8KrD+ukQa/1ku+Bn1o4zSuOx+yz9srN2
         ceCyiFs3kksWn0IIt0SEsnFD2Yl7SX/vskIDCFyqpzoSd9cRJDmEf37TuoU5yubM4twF
         d9iHze0qSnODN5rG/r/Y8Z2WW6+U7Tq7OgSAdWhGmlfUMApDYIqsG6Bq42DfP+IxU1FF
         R/lw==
X-Forwarded-Encrypted: i=1; AL+hErFoQPBS33oagJodK3p78U+UdwqGScZjt2a8pYhTjB/Gyd8ipRY/gm0HQe06bSYiq2Wpyh3xOV5Ik1Jt@vger.kernel.org
X-Gm-Message-State: AB4q+uE2H+fK/Mq2RLsWc4yMxzZNLq5sHBJjZBYKAI0iSjRP0nQkve/F
	VUGIXR2UsRSDQroB375AsDqb4XfkUsIEgSAFWJsCHk+PEtXuyHyeHjVQCZytjF/j408=
X-Gm-Gg: AZFdTZfg/mDrbtgg+fJG4uvGhgsL2R+ujrTeOPR5HmYeK+CeIL4FwECe6mP9AqfcrZ/
	4qTMDkZpphEvg2xfqBw5408tt2HywWLtZxs2b7y7+uAp6tL6QriLGjrRfUGBBxcDKMc8DxWfUTx
	J6iVKbUk+4c2x3zaYk1TEkrxcRBimkUTHv7D7ndV4qCKdij5TYisJE4oiE8PO06aCc5taBZIrnT
	XQnI7qkfJMSRqbtgYVSnKQMU1UiSJWOGMufqQ/9nBsVN2EUfjMUlXlFhAJoalHlQCF05bduELc5
	Osi6pChfVDvNm0DuU/inqzcpQ1eZkHjWkaSm9SfHv8rRzfvn8z/AWPCJvqQ820j/9O8bUhX256F
	jaCWxc2EWEH9OkUmW9f28YknA3zJw/t5/xtV/KMk2bnrhJlxdCu9WJFguU4H+Sofnk1AC3TXdbO
	3RvaRz/XYQg+GPzgS73aQMieXgoi87Ylb8uT3gMwzYdA3yCS3md1gY/+o24P0dLZx3LSOHmsYBX
	A6fQmjeD1x6KvgGRXZDNWLkrr1IPoFZJQjv5cYg6FCyk2UkxAz0k038l6RazRq20iZRi7Wa/fVI
	aGICAMH5fA0D360JEuyH+05l8QZtD9T15pMNGfxYWUI6vSbxtmLjYcxOooXjzzwEW2eEMm/CIKP
	4IX60wUN+3fBDf8OsFBj6Y0DlExFdez7+P2uIfgZNnERKC3zmSMWgJk21F/G68xxo2w6NnwjBr5
	F7mGBF1B8=
X-Received: by 2002:a05:600c:3494:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bda5f72c23mr10349685e9.32.1797570921751;
        Thu, 17 Dec 2026 21:15:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm786714a91.4.2026.12.17.21.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:15:20 -0800 (PST)
Message-ID: <35871b3e-a968-4c78-b187-2595b0c23a2a@clyso.com>
Date: Fri, 18 Dec 2026 06:15:12 +0100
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
Subject: Re: [PATCH v2] libceph: Avoid unsequenced accesses to jiffies in
 dump_linger_request()
To: Nathan Chancellor <nathan@kernel.org>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
References: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Nathan,

On 12/17/26 6:45 PM, Nathan Chancellor wrote:
> After a recent improvement in clang to warn on unsequenced accesses to
> volatile variables [1], an instance appear in dump_linger_request(),
> which can break the build with CONFIG_WERROR=y / W=e:
> 
>    net/ceph/debugfs.c:269:42: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>      267 |                    req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
>          |                                           ~~~~~~~
>      268 |                    lreq->is_watch && lreq->committed && !lreq->last_error ?
>      269 |                         jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
>          |                                          ^
> 
> Per C11 5.1.2.3.p2, accessing a volatile object is a side effect. Per
> C11 6.5.p2, unsequenced side effects on the same scalar object are
> undefined behavior. Per C11 6.5.2.2.p10/p12, the evaluation of arguments
> in a function call are only indeterminately sequenced with regards to
> the function call, not each other.
> 
> Add a local variable to hold the value of jiffies before the function
> call so that there are no unsequenced side effects, clearing up the
> warning.
> 
> Fixes: a407f9961902 ("libceph: include current latency in debugfs osdc dump")
> Closes: https://github.com/ClangBuiltLinux/linux/issues/2200
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
> Reviewed-by: Alex Markuze <amarkuze@redhat.com>
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> ---
> Changes in v2:
> - Update C standard references to be more accurate
> - Slightly reword commit message based on my improved understanding of
>    the standard
> - Pick up Alex's reviewed by, as there are no code changes
> - Link to v1: https://patch.msgid.link/20261115-ceph-wunsequenced-v1-1-6910c560ba9b@kernel.org
LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
