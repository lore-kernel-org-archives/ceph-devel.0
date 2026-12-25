Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187263;
	b=fVYVjXB2H/Cwy/OUUYvrVXsw4kzn07M0rqeYy5jZHzQSByH6wJpAd0sG0GPSnAxcIE9i
	 tfVm1uGALf6XozwFM7uWP5sUzhHFObBerSt9Wm/IZvKsjH0UDomX5sl6G7Nx0Q4yLxT7X
	 gl1cG6SDZnsETLhVF0XStE+iA/4lMyl33I0RHPeNr1gBIY/LeeZlNgihdU5LSZ5zfiIZD
	 TY5vI8vfkVvuBsGpUOkY5FowWfvydsBxwWXFKHp3W9x3k2L6bwZGrF0O1jol2a556gZs/
	 yz53dKASkgUO+xEGE8LoEjqkt7wT7Umg8Clk/ZxQeYhqcnG509ICfcF/TPpfq299Ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
	b=G9WuKv7xJbHN3SvB5578f7MXFj6wyZkVewMXiT3m73Af+ymt37LUBTJ+z8b6g0k/HlQa
	 6YhI8bt0sKFFE5D8iqvnsO73BUwyHgCvNI39VyeoxSeryn/cCkzjLTBuUN3wwVDoSIeeA
	 XsXEG0e8aL1k6D45kiAMvl+r+Oq+uMO5iC5EFVwUI+cLdgysotefElxuJ5Ig7ZkBbci5M
	 Q4B3pnjVrBldqMg5WJ7aiLO8+TmgcVj9IRAgkcsCrBmQ0kNp2InNUvq3JJISGZcdNuRuc
	 XcNy6sOu3mz7JfyRPBz/SQ0v8/DwXcNRz25UnUGs10wFAUOZ2HlwRk+f0piQ05GFt+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ddWWK+S8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72400606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 08:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72400606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ddWWK+S8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so31890135e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 00:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798187261; x=1798792061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
        b=ddWWK+S8qMSqmJ/5DbeWqA0grmDyBI46P+VgJSA01yf0/0m85QidTrB8Sy+OeYSGPD
         SllQr60sMIj85BdOJiRKcqo2EXl+4zpjImEbehwSRS3yvAqRD6xRhnTqsXdw+Jtd5NCu
         uWlV6Q/uuKq8JGQ7tiv1Wr1XghcaovMTO2hFRD2tUSSEVvkwOugHOd1gIVO8Tqt9eAeG
         Ba0FhH805YOJUal8XzMvlUHJTxdZm0AJ7szp+Ie5hG8UVM7nivhlmn6HdKL3uk0exvRG
         sxDyr8zJc44JLVi8pnUXCYs1iVWj/ZtR2ISGtU9vgOXUmLRiP2kgEG71fXnjBuV2pH+f
         I4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798187261; x=1798792061;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHMDHHA/n2k+q4bKUs/slv62zrJQnd4CCGpOkhcoXn8=;
        b=2KDknmtx7TBxU+Bse2IA67IqUOuBnztc6Z0B5+xTFl2IZW5quMQx+V5ks4GbN1JDPT
         9P8a/ZniCYAhh02spY5Dz6/eGUduD+bbQPwoj2gRmpUwvMsUeK29ANUZAukcWBCewHPa
         kJ4kpCnODyuWZwXYxtf8rfzC5g4U67//8a1wufGqQxnRFbx4N+/OH9KByM1PRUFnVEu0
         K/YkzEqzbZ2xAMhJdd1uAu2jcLlcqOVMck0e512aIw952rL83k2SFSzR2Y/1Awtm3v+R
         jPzq+Avs5dVWVyXVxXY07NL5dKsQG84Bl4YX3cRb06Dn6jnHA8Vnr71p0m+cPkyA15pm
         Mx3w==
X-Gm-Message-State: AB4q+uHhpGpNaygFoDvt1sujVdxeEGQAs3ATQkrJ4IYgzxD4kj5oXDiw
	cRwI05iT47r7aXS21CPr+4KbtZmyo2Z+GWzNhwvy6HZrIDaesDHUf+oM8F6UGROmfuQ=
X-Gm-Gg: AZFdTZd8E4iwyDZaNZ5DjmBymuKeZ/yyeBCKAfbE+w9S3gQEAeewr4Z/MNEgkclTiuy
	h6EoYPK1BiPI/MYBDn7UrReEWxATBPRofMrTJsVsBjZVfszSZfjtoy/bKXcWaxAnsk2Q5F3nk+y
	m6JaEQwFn14l3OEwsMX+v/7lGTBiAQDHSWtbGFrlEPucyN/uGB9n/QWmd9i6dLOnhyfuKnq+h5+
	KZQWwjPMpCARdh/sDcaMxHwN6YS8qOWHd4cDmUgvt72frejincwJdPofYOnr8M/WFXkjYxY3Icb
	pVlrh7Cxf6aS2v4b2/xZDVIzdkitSPwMG8NYsPkyU/e5vJ8REg/HrTsO3J8PvcTlrd96fSwfKvc
	MoGQWTuKbrVFbjET8APusJVuADzJVTd5cLz84jMi4obYFVlC6i3XEfVa+BePt6Syi+dRSv9BcW/
	P6cBC0IJkiTVK3kr1lmn6ll0mMYkxtgPw2Cv1sfiIJTUWe7PgTOnqhudxJp/vYDBtrPWVYmBGRL
	Vc7I+oHXnLqhPk3afziHVHdpX+na0uMvT3P95dph7p78yWIC0q8efqheeWXAUK+5nvZ7P8aDBHj
	oCeduyyrKUfkob/9+SdJ5hTxbyX9PrIlhCujGwX3rHaJ8UZ5LHfnkeTWdsh3AZNBk/k5s6ZqgaT
	3JVxJmHNb+C0GDhXurjParKl2E/q8jdMM
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr188913215e9.13.1798187260950;
        Fri, 25 Dec 2026 00:27:40 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm32102112a91.12.2026.12.25.00.27.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:27:40 -0800 (PST)
Message-ID: <1fec0627-d227-46cb-b21e-10ad32cd1964@clyso.com>
Date: Fri, 25 Dec 2026 09:27:34 +0100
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
Subject: Re: [PATCH] ceph: fix inverted condition in has_writeback_done()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.

 > -     return ceph_wbc->done && ceph_wbc->index > ceph_wbc->end;
 > +     return ceph_wbc->done || ceph_wbc->index > ceph_wbc->end;

The change is right, but the same one was already posted as patch 1 of my
mmap series, first in v3 on Dec 10 and again in v4 [1]. So please drop this
one, I will carry the fix.

While testing yours I found that this line alone, in my patch as well, is
not enough. After ceph_submit_write(), ceph_writepages_start() goes back to
process_folio_batch while the batch has folios left, and that skips the
check of nr_to_write, so done is rarely set:

                 if (folio_batch_count(&ceph_wbc.fbatch) > 0) {
                         ceph_wbc.nr_folios =
                                 folio_batch_count(&ceph_wbc.fbatch);
                         goto process_folio_batch;
                 }
                 ...
                 if (wbc->nr_to_write <= 0 && wbc->sync_mode == WB_SYNC_NONE)
                         ceph_wbc.done = true;

With 60000 dirty pages, every 2nd page of a file, and 13312 pages asked for
by the flusher, one call still writes all 60000. With the check moved in
front of the goto it writes 13312. I will add that to my patch, and Cc
stable as you did.

[1] 
https://lore.kernel.org/ceph-devel/20261217-ceph-mmap-no-overwrite-v4-1-a672de671598@clyso.com/

Thanks,
Xiubo
