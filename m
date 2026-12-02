Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217068;
	b=PdoSbv67dWorB/Ar4DGNgFvd/ZaXGzi/ecaXzH76YZns6vtPcBpSeRH6rIKb40h/5ya1
	 LgxolhT8CJ2I9WbbI5j8SQuQ8R6vxxjo0wphplchJcuMOncFwM7CEQ5Eezn2z94hTKwG6
	 EbNIznLgqzBr3MpO8EcKM7ATsMVCpIN6QM0GOAqOujCPgCgR5qvENkbEH94WOOZuh1UQT
	 ZiOTwBDfTTohxj/BNas44FpXfG9LBBoLbXQT4/nQILjqOMpfC8L3HAfYzRCbyXQPHe/e/
	 y7v7LaQ+3qE9gyHU+pMpIK7AsOHaYrUKRCCLcHbTcYs45N/UPHTddnnECH8lsiueQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217068;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
	b=enHkwglEFMgXVQbm/yj+UZYTOlzw4JN0+TO96Vc8zMargUuHsRut8RV2Jna5RvF8Y7pb
	 IM6smnhFWVgCTGKKwLDPtYa5n64QgO/uFHvITUkyk22hcJ2OA/9f5DVgGflcpM2o+uh+x
	 Z4LnEaXDKWYJ43w9NOdAXFWTMDw9wqWtgSzTEGxoBuTKWh9wLqduXSAkSoX+t3Zw/EAnQ
	 JncLBbPzi4FA+bJA5jF6K9300J3hiJV9ctXdCmtuG3lBsL738oJaMO2oDMSuJtSDZt+38
	 6yOIlQWaJ9R3nEgS8gN/dE276xhJ6uZfdFa8wu76VDwtUjZsB7LT7Ixvt+uZHkULN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VPm3jqoA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RvJSXskL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AEE606A31A
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 13:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VPm3jqoA;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RvJSXskL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796217067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
	b=VPm3jqoA6+lvm1agaWeP4QATDuxUtAovqewTVKHrurjPkKdg6lBM+k6xsWqdD2UQRg3bqd
	MSel9ZVy9OPMC4YNO0bcdXr2CPGMdmdL8qPybozs8JgO7cPX8NtVNXRzddrUKnvanwHIgg
	qX5bp6zGOw+uk/AKtBmdnv7xVaU5d9Q=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-dK4mq0YZMB6MjL6KWCexYQ-1; Wed, 2 Dec 2026 13:11:05 +0000
X-MC-Unique: dK4mq0YZMB6MjL6KWCexYQ-1
X-Mimecast-MFC-AGG-ID: dK4mq0YZMB6MjL6KWCexYQ_1796217064
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c516a1935e3so304143566b.1
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 05:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796217064; x=1796821864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
        b=RvJSXskLn9HZ3qC/okDSSYKNBTYbQ8UDxFH+MTzobNihmQIZPCjRaYQq2iL6QRcqz4
         QYsBiB2YR1yddTxaGZ4KoHZjdxxGPyoRzyE4Bjmjp7tSjUre5SCoDd7HEfKfocudv20N
         UNOqk006/D6cmfPBFPrsFpgGom/X3T/82+XCzRqEsMgvtALYunBxgQxqxQmdwYGRkuXO
         u5SSAE8A4bYEhgYsTDr3mNSPdrgFbI8ZnV6RPniDTU+Bl1qz9uUidnOGsm1VTOYZp53T
         WK2RHbyjsxs5qLEWDVm0klGuWAIF9Jgkk5fhFgraPGR0qPHuon/f++vu6k5cnecMPmVJ
         o9gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217064; x=1796821864;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=it2waSZOad4VrD1UkNlK7qEart22rc+AjGRvUAR+zMs=;
        b=pQMS9Fhu4ViPCYWqtsRzPdX9HdSCBsIkxgUzJI/F9nwI4GqVV/ZqjkbOw8DjEc/gFj
         hqU86H/x9fDBFmKxiRXSRqQP+ei4cUgkKtUlclV4sQoUsxIf9T+RD3bbNxtdkTV3BFs3
         L0bMtib5Gdq1XclXH/oqjrHtjP8TnUZKLHnABoTRRhDBbjNeIlReUsHU9124N1SAK2bm
         LzXKDWibuD4IrEfBQ/iGaYdHsUGA2nYgu8Xu2mZH6Xe/PFyY+TQ0jql9I//VnxsaCnNv
         ira5K2gr4F/4eTnZWTsUE3N7byBr3x8bT+t0LcuOfaWbFsMbtv7KkP7y1Hf20BsW1an2
         lByg==
X-Forwarded-Encrypted: i=1; AL+hErEe9DLGRGvwinDzlDxJvXBZYW6bH0PHjoGPt1C2H+yl7kc5Iepal8bK15coVynTd/xnc9DxFtR5QoSq@vger.kernel.org
X-Gm-Message-State: APuU4Z9F8vUoaKMBt1fVzcpG17yhjc7RNUcTbli69w+WlFZq47ar6Jzp
	uYoJAwtPiQtnIoOmpxQlGxsHUm9FOVvcY9kSI+QHhJEjke/W4m5KEDvv5B8RfV105VbVsrOYRiH
	/0kz+U+oPVXexKmjk7KZeiVmJrcqPTeIadTghiMGxPx4CEug3SWyzlVY2OROb/kE=
X-Gm-Gg: AZFdTZfYrfO7Fs9I9uOkYQyiUBchQhCJxa/ECK/S0dU3qRaX+9Ukof3f5qCnwxX8Q9c
	WhlaITtzfbMHGigu9Oj7NMjGXEszOCKVgtMLO+9y8DI2SY8gW4d6eiypBy/FCg63cXi6kHX3ZXu
	EDcrwaBZ1bvhcXelZU2/cHe9c6e04cjDCi5STrHjTVQULKpZjilHn6NpEM1yRbtTrHnsDQrcRnv
	rPrzmWnTlq3hK6PBlgH5Yqf/1M5/kKqkq5JXT9OU+gTs3M7P+DLmODv2x0os435IEzjonwEfY0m
	hoOmg6KezUNviDA5gSspJQkuUtkwwbGvtGddJc8HAhc3Rd9Id7H6tl8wKYqLP4XSnkinEWo3uOj
	rlrC8iR2NVNWmb1Ylv5wFJyPXyz3wPgG7ERvVNE0ZDhIpkt2+9cTeWe4KUd73B97Lsr7F/B4wvv
	syI3u+9n44XsrqcF8KdU8jGAxIIheJYjWnZJHyX68AwNjVaVlQlbPoyzb87dJJUre8jFKorTWH8
	3lIky4qpct2UzLnK3UBovbyvfGo4HSOLsB/ad91UrWjx8IIr5aI
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3328775366b.10.1796217063857;
        Wed, 02 Dec 2026 05:11:03 -0800 (PST)
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3328773466b.10.1796217063475;
        Wed, 02 Dec 2026 05:11:03 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1390543766b.3.2026.12.02.05.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:11:03 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph: support pg_upmap_primary (the read balancer)
Date: Wed,  2 Dec 2026 13:11:01 +0000
Message-Id: <20261202131101.582425-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com>
References: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

Your separate "don't assume the primary leads the acting set for replica
reads" patch addresses the non-leading-primary replica identity case.
Even with that patch applied first, two issues remain in this series:

When pg_temp keeps acting [A,B,C] while an upmap-primary update changes
the up set from [B,A,C] to [C,B,A], even a read correctly identified as
sent to replica B is not resent. B can discard it after advancing to the
new interval. Please resend replica reads on relevant up-set interval
changes when the acting set is unchanged.

The new incremental decoder adds a fallible allocation after the live
map's epoch has advanced. On failure it can leave an incomplete map at
the new epoch; a repeat of that epoch is ignored, and an unrelated later
incremental need not restore the missing primary. Reads and writes may
then be sent to the wrong OSD and stall. Please make incremental
application atomic, or invalidate the partial map and obtain a full map
before using it to route requests.

Thanks,
Alex
