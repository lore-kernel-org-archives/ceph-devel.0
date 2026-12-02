Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217874;
	b=zdUKln2MIg7BloF+yzE1pKg32J0A9uprMgPlLc1u7a7yDm3mcxkMkjZYYHDdDV3M7CjZ
	 EDlCxYm8D5M/+RxqCZMEbl82HjtoYgTpzPyV7ngf5HQYno0g2CdECTppwBvESGqsEkYhD
	 dLCQ5gMMoKip0Ct7VAh6ffmVDGy6q5fH8Dy5PPXwqNDxwtjDfU4tTA9s64AeL5OEx7hXW
	 XY55mOEQb7jjiY+Lo1IlbDf7qeWroxbalR9laxj90DhkXb49DJQ7XLBiPp96buKflDqzs
	 p6PKycU2a6zF3nT1ruXla5gZgt4A+PnJOw3Hbe7A9K8JKsqrOvyrgQct1rlbPYG+kvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217874;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
	b=V+/l7s1LX8grCeSjb/cK95/C5HWzhF/bliWx1kRPJjKTm/dhmPHg95EOsLLO83nBipMl
	 xpoBzkcT4HlurRpqLusj5Pp6N1XNRC7qKZXaBzse0RozVIbEVpHmIVOdPp3mzLotEsx9M
	 AfrHP1zkOm0C3qJtIHOJkkEWtFualcrE5UQeat1sF5yepDFldHZJa4SRaXIuJaGWUOuUd
	 3C2Wh4kDiG1betIqvpeYSP94HuwPFsYMzoboYyvN2LQdrk2wWDvRwocLwYR64aI4Qec0m
	 WAY5z1g/0t7fHk+2rDeAGo/6LBTbn33Ze9Q0QdA+o6xP6SC6U7atV03Arqzq7p+x6qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H3Hzesvs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A0XT8wu5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B56606A31A
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 13:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H3Hzesvs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A0XT8wu5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796217874;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
	b=H3HzesvsvAloBSaI8AnmSBhi0ob3OPfkMikrlZn8OPuY0ffqkSEFcH/iWMAD8w84iQf29b
	SDhDPOPyh/MIfj6Zl29GLOA8MhEkHcKd8stE4ydmNv2wbT/eJiNj2SdAMhDTiyarNGjVtg
	OvxEkgZHA7qnEOXPR1Lhy9hiXj1wr6Q=
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-316-a86RMiYSMc60tzZ_a1_91Q-1; Wed, 2 Dec 2026 13:24:31 +0000
X-MC-Unique: a86RMiYSMc60tzZ_a1_91Q-1
X-Mimecast-MFC-AGG-ID: a86RMiYSMc60tzZ_a1_91Q_1796217870
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b56221d367so6513099a12.1
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 05:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796217870; x=1796822670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
        b=A0XT8wu522ZArPbqmeVpB0M/2rUWS0IpzZP61b2SjSlIDthWXzRIMfA2euWizXpMXA
         nifEu0tKlYSL346j7vxiF8kgD7VMzeH1c5SEyYIZKzkfmD35RP+IAzt1BMG9dcE7RDwZ
         N+Jrr3lReESbB5o6CDjBaiZO0kb9ecp1msc/0GqBOUDGGTOi5r63lOGwdCxjM6ciMvvk
         x+Eo0W6pUuENLlYqsAh70sZmET98+pKPS93ZIHPBxy0JE78pt5Nni+5fN7VCXk5mKEcF
         rU8lOqSp324bf5Zp+8ymEhwhIVY5JBAHo1nRFVY6ofnU1Il4OOeTELUE7Pb2ZaRkCePz
         nlWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217870; x=1796822670;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
        b=DFRq0+p5LT9sxc+NDblSwtpN4jnP9/J3IK40W8KyiV3pjSJhPBerhHn0o+ClWJtTAm
         UZbPkzztPlkmJ0FrP7bCFEKjrzoHNlL15RxQS2uIeGCvJiKvz6B6/UFri+bCGcnUcHVl
         eWf5ypdRB8pQvfGBwdrVtHh3l4GGnItzQtfYG0VohENiDcaPdGivV5nvGvb+mkHIz5E3
         yHadf4JcTUnmxqfKqghy0Fi0xIxbs8zbTScQjUa+doEUnxnYEp22HEBMOyfDp0U+G2Aj
         snWtNqI3dX5/SP8bBHhUPoqhTUi/LJVOpn7yEsW7HGRGmJyFCYcnJHwQKeURaxOOTqeB
         aRVA==
X-Forwarded-Encrypted: i=1; AL+hErHgZVHc2Y1fKfDNAJOGJ1hlMSoieisYprJA9Eo7IZ6YXBqRTdTtXFSwVvZtlaJ1OruSRVuUW+emVkCX@vger.kernel.org
X-Gm-Message-State: APuU4Z8uJ4fbDAkBHqczy11DwWtdlpoHY3Zop5zq4SK1bcL/PFdrDTxE
	EoruTbn8sjxlkRUCvANLQZm82eaD92Phz2O0tVfCVpFp70Q5JV0flKtYFWhQROMSLz7UXj0N/6M
	HD4XwkLlH4X2YS7iZ6Zbc69qA7r/IPES+r3c9UyvlfcyyWlkGnWl9djbQUwflLoQ=
X-Gm-Gg: AZFdTZeXZGMNJ/FV85McjkwROSsLy40dzIeERC0ss/ahqZZGXy9QBFZAz37IFJAYXz5
	EJCPpBheNNZ+URaosdeMO6cM4jVd1d9BzGhQvDyRGUJhn74aKiig20h3m7mDyFKuNUnZ4Q4MEJh
	KaZZ9zgXXpX7z6W7oxj1RDPxR2Ohz2tgLS/3id9XxaWLLjXzVaxjEfOVl8HWvmgegzeiq9FXi9p
	dU38+nQ5XKJOuxZegO+68rTG74U+zPKjBfqOwGv/KWJ+O763X6lLvMLSyQXvEbsEJMwLScJCZR4
	C71vPshWCbG3weKUE9yy0CRH/l7JfpaUewWngnWvtY2Ijwx7yBXsMbu6XaKzxaTcQOQxdSFZkhC
	MasefhZSf/cJIPkP++8I8igMpLzCQgU8lzs4F1YS1kgnV/A4dhHm1GjDIvpkHfv5IJHC3roeTrg
	LhYAoaRSUf4iyKCqpmUkjbSxd+OQfS/Rg4Ky4cD48vlwENjhdV1KVJvWyLI6baqzKdat2hbnofQ
	FtQh9ahvOuIOwQX27Bn8X8pLjfMg9DsgPjTAWA7U3dg1nMN0Ook
X-Received: by 2002:a05:6402:1c08:b0:6ba:bdfe:e47a with SMTP id 4fb4d7f45d1cf-6babdfee5c5mr18549314a12.41.1796217870053;
        Wed, 02 Dec 2026 05:24:30 -0800 (PST)
X-Received: by 2002:a05:6402:1c08:b0:6ba:bdfe:e47a with SMTP id 4fb4d7f45d1cf-6babdfee5c5mr18549303a12.41.1796217869669;
        Wed, 02 Dec 2026 05:24:29 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc6192392fsm721589a12.15.2026.12.02.05.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:24:29 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ceph: add compression_hint mount option
Date: Wed,  2 Dec 2026 13:24:27 +0000
Message-Id: <20261202132427.599967-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1796092809.6B0E3386.002.4jdlVG5Ycqz5sWq@fangwg01>
References: <1796092809.6B0E3386.002.4jdlVG5Ycqz5sWq@fangwg01>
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

Hi Daolong,

With a compression hint, ceph_osdc_new_request() allocates two ops for a
direct write but initializes only WRITE before allocating the messages. If
a message allocation fails, cleanup releases both slots before the hint
slot is initialized. A slot reused from a sparse read can still contain
its already-freed extent pointer, so this can double-free it. Please make
all op slots safe to release before a constructor failure, for both hint
positions.

The initial (1, -1ULL) truncate pair also puts the hint before WRITE. In
the experimental Crimson/BlueStore implementation at Ceph commit
6d531bf08b7c, a first direct write to a new file can then abort the OSD:
the hint creates the object, and WRITE queues a truncate to -1ULL, which
BlueStore rejects. The classic OSD normalizes this sentinel. Please
preserve the initial no-truncate semantics for Crimson as well, without
reintroducing the missing-object problem for real truncates.

Thanks,
Alex
