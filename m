Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569079;
	b=Vi5N1xUfb4EkwcKWZ+QQhKa30M8DpUwCTbrWLFWFXTYFXbSLmq55MWvCzLd248r+uRfJ
	 WiRXOO/TNgdSMTTKeBSYBBjSaHLIT8zztY8MIgOhiyFmLQiwYbcEfIxwsqzd8vyqwYDzc
	 YFO3BI7Rpg9RVUS0D0YWiFjV2HRBF1HLVF6Xsz4hhFZeoqp0UgEtjtTlbYKsxbqBwY3cm
	 q5aMP28RiLk4/RFd92AETPPTFrgY4u+NAXACqieGnZmQbK7LqIjJGxTonI+epfQt/hVJK
	 lpDG3E5uyU+m6BByXeBBrW4pl9J5LoaJo11icdBdkg6Ximpsx47VoivSGWO2YEZydMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GKMNtH6v/uRzdRbuwlT4iY+4VzyGUItMgM8IoODHRKs=;
	b=qGG5mAnVX+lLAyh8Oj+X9b4EWeNQU+U4sO7xOYeU1hLswQk9G+CmxlMPuwVMzpd9p9Mo
	 Ukv92LYSNYBuxTG0faBdskTVll5rTKFrjlTILUJHES8aQiW6ViXHId6s63wKSmozAIusf
	 9Zewqk+SSnNJh30uMVrJACeBOs4/1WLCg2RNSg81+Q+si460AE+de/O6zarkZ1vcs1CJj
	 HTnCh8f+5VPTkXN5PlTXhFhJ/a/oXx7YHO84WhPlQuT6fbiJd77DqOE56BsSgQd130HW3
	 IIZ51fZsdwpIUGxQMHBJoJ8H98Tqj+fNNOc1Unom5602OuZ05xQShNZIF9uRoJF3WYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Z5I2SEWQ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA2C606A32F
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Z5I2SEWQ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so14992705e9.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 20:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797569076; x=1798173876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKMNtH6v/uRzdRbuwlT4iY+4VzyGUItMgM8IoODHRKs=;
        b=Z5I2SEWQA7UowCx4W7YMKhqa7N/C2h/W1Dpp/eGEbozqjb29ZmNf5sg6JJJBXFm/pF
         v9bfw5yXPBUR3JFry8lCjB/W1sLslGg3wTJAHjXHNNMGGba0gqFMlAnPWKQAui8OIvhd
         u2995N2YvkrZs7NcKPHkBoF+wpEAmdVTyK52yxeK1UqGg/V0lcqrRs33sbM0eiS2wlzR
         /BevD2/YEqKJr1Owt4o+C7bDTxbTDoev864g5g89jnxiMJARc95n1JiMM2tUHu9FMc0W
         oWrDtR2USOXVfTXnGZAFmFAH1MAyN1mnv1hHqNL95Yy76BYw9Uu299dJmZPVBONIZOFQ
         wx1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569076; x=1798173876;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKMNtH6v/uRzdRbuwlT4iY+4VzyGUItMgM8IoODHRKs=;
        b=JQlyFAMKnPNr2YMEbGnRPzduqvvGam4MXZTqWzZT3JgLRUe6muk2d3TQ7QnmD1OKLC
         r5RajM7QQ8LAbPCI0BIs1u6pwOqQlfhSJ8W5iNJnmrdUd6+96jdfvr9zsiDFrI/RxnxB
         l28lYH+2tTWPjlvCDScM40zpgNdAx5BtR3UiLn3jH2ezk8k9t+dKirGVIIvkBbmahEGi
         scaybaX6Zjf/N/aUhbewOkJ5qcoJuPN2v2AVcV7fea5vtVr9SgT4m1qyPM4elN24N3bQ
         z9XyHStyEp4F6gge+v/gzAubjbblN7Oxs2Ni33qOXcy1ZuI7bWIjLdlIMFG/TlbQ27el
         u/ig==
X-Forwarded-Encrypted: i=1; AL+hErGEQju5T7VquJxlaHHyeqgc06zbIxflRqww1dBs+P1MXQ+OHGSVuDjt3gKowYrPGU8okDBBpAPCJ6F7@vger.kernel.org
X-Gm-Message-State: AB4q+uFje59rCLeFLNEDVtR5BjYHXwDnRfpCn4pfTCdqXV/1c3ziYlp8
	oa97R553hOOFiyMM9Vhf0v7kwd9UnXyrGDU7eNUGSt7P/xt65Vd0gycoxejcuyC0RwI=
X-Gm-Gg: AZFdTZfMQJJRaN4bL3Ap1dORxcnZZFHKD7Q7rL24OLY13hC90RoIPv2SM8b8+BwRhUz
	y6siPpVeV+2HdZlkKHQE+Tol5VYjnRDLrTxsSyRr+o5k7ujUyYOOgqBD1hQhWJldM2RIPlDlQbG
	1VBd15M7LRwtAnuwGZw5yj6g/eLTieOu4mqDOn0GVOxNr1Mw1iCy/RH328oUjYhAQ5qZaBJobe5
	oiAAbsT8RcZym8L5lzuHJA6mgGWh6GMpRg+gJDzmR2ROY86+Oi60boQJEkdSXrXEww+qcdnQLUr
	YtuhNXiIoQi7duCRUyNHzREoLOhSTwXTzqqpSHVfiD9rFCFpo6criL7tULVMIyrYpFLOcjOc4BL
	rRQhXaIfVMMiSPn6c7JFAz92Ax+VfE6htrInJNbP6e8d5YpeXp6unkj9Cw7Hf+TUih++SAGvKW2
	CU/Tfa6Dznf6YM6qcg8P0P/Pb3Wzlskfehccv5HTpVRqxxI47I7x/agE4rcetVABwKrykev8xiG
	Ci19gURMLvTk0TbMx0CzqZDq9nqj1bL5ntRzkVYKRBIW+mESBjtYV9DsaTt6DCuJZQiKYh74WhT
	OcrjeZczA7Bhs4EPYRg3Hauu8ey7JaC1eNb6eciq8u9WSBLkjspxX/tsqks74xbcs1jBhp1unoV
	eAGnR+3W+vKb7D4OuowdurVkKCx/aW0lWvXzyGfNMfcTYV60d6knkY81PgTEbHF9PA2iqGkcsvI
	e6jCkKOwLe
X-Received: by 2002:a05:600c:4687:b0:4bd:7f96:5eff with SMTP id 5b1f17b1804b1-4bd9e0a6428mr68544975e9.10.1797569076562;
        Thu, 17 Dec 2026 20:44:36 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cad1sm87675415ad.48.2026.12.17.20.44.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:44:34 -0800 (PST)
Message-ID: <aeda22c6-94f6-4cfe-b544-c0c60b43711a@clyso.com>
Date: Fri, 18 Dec 2026 05:44:27 +0100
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
Subject: Re: [PATCH v4 00/43] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

Thanks for the series.

On Thu, Dec 17, 2026 at 05:59:12PM +0100, Max Kellermann wrote:
 > Every patch builds with W=1 and lockdep, but the races have not been
 > exercised at runtime.

I ran the series on ceph-client testing 52117d176e39 with KASAN and
lockdep, against a vstart cluster with 3 active MDS ranks and 2
standbys, injecting delays, corrupt snap messages and failures with
test-only hooks.  It applies cleanly and builds with W=1 without
warnings.

All the v3 tests pass on v4 unchanged: regular snapshots, the SPLIT vs
I_NEW deadlock and its retry paths, late replies, and every corrupt snap
message case.  The new parts work as well: a cap IMPORT that arrives
after the teardown is now dropped (the KASAN use-after-free I hit on v3
is gone); an async create whose session is torn down fails with EIO and
adds no cap, where the base adds the cap to the dead session;
recover_session=clean and an MDS failover still work, and lockdep
reports nothing.

No problems found.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo
