Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519277;
	b=4H5cA6gkrV+qnqXzLpPP984kRtMLDScL+6a8rLTTrY+jIYmYv6vFGXxTcPn4YyY52i6r
	 UrHlwvd+b4+c6mGQOoit3OOQAElEA++U1eV8eEtzJXUwsWxB1FTuKPJ6xzAatCMd75Ez9
	 4xtUyN7I/e7+1iDldp70JrvWqpcCXb4ehbP8BlZ6s9BbmI8a/O2MQ1QRhKKAYGblE4zUx
	 4MVuyIsGS5MLTJoOCtecsKutC+ovPfzsHBKzG79uMb5ozVbAN8V4aWH10Xy9fA3wVTbKK
	 wBX7RC89SW+Z3P0tq3G4fOyfSX6EpeZy++STtLLrMUA3AFF+lThWXLIMGRqUT3MfZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dBHUiK6OgIEgv/LtTIAngDaSwbazfh7O1qqU8zkOrdE=;
	b=xjYhi6JI9cDMCwj5/nhTc1hkDFFGJUE9A9urzw1sa95Xe/K0yAKJm9PF/M73s4Z9m2Yp
	 mqsCM1VqGAUpTTGbU7N0FaKZOk0Ogv4gZNg8a09GScYPVMHvvu29EnulSR58dBXumxmJD
	 okVuB+VCMqTikTA2+D/Kl7/xjO8ZEKyFn/zXTsFeUlj24h60UJowN/hYuD/LXJhKuC7BV
	 ITHwlQV5c/Dc+S4cuYGGd4O6IQLBnVSwJCMFSqZ12pu3JnTSMev93F48MzjMw9vLPGDog
	 Z9xetU/IUGOsln2XVHkVoQmd7gQP2ETkp4jtT8CIrSXBXUkWGmQ8fwdVVSGjB/j3+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=dz3iGeb1;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C0C606A31F
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 04:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=dz3iGeb1
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f743644693so33187225ad.3
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 20:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798519276; x=1799124076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBHUiK6OgIEgv/LtTIAngDaSwbazfh7O1qqU8zkOrdE=;
        b=dz3iGeb1o+pvYWGn0UJ7YCWhm7w8s2piNSnreEKMXUO2RWwSqI4awZkxc0Bzd8z9to
         WwI9OyAHW43kdMieBR00ECWgVTEeySXvaqf0wSrFUmM4VGO+o5wImx8Tc9R2850rTslS
         ZSmB8lwmEO9hMu357trnLcVi7v7ndylqzySm6Q+9hhK3k6f1DFkDQZ8HV4xL0zrrcGjZ
         ijF3Cj3BB3kh3Q9x5/e+FvkYyHspETW8ymzns7hj/cLvQroqCjpiMZSlj3ssankiKf9Y
         8HYvgLB3gvLMtO10TIdDuq2gSU9VsTiJjc7v/2NiF6Cz74Ov2spQxzh3hCoay44Ex7QY
         1XIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519276; x=1799124076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBHUiK6OgIEgv/LtTIAngDaSwbazfh7O1qqU8zkOrdE=;
        b=ntstlF6UsMrrt+RZF2Uvg9ID2qFVIMhHCH5iRXsGRylg+GkXPvFyBARJjrwBQ+72hh
         zeihiQ59kfr4+V0bDjqGawULJ/0ksqvB+aMNeCukiWqeP4nqLcueWruEexy++ezFcOC5
         YTewJzOXACdJuzgTOoaov3YMBrA2Ua4aZZw8Wv/YGi+m7TMM2+YBSZCfY1oFpPbxuS4y
         oSM4CA0XrEJ2+O79jCCOaPZojipmD6fY+1XSB9KW6sjw1SXuBn2IoAR3cyEx8/3x3HEU
         B+BwEk4Vu6RFvFwjVVx3ZqJfLm81/huPzIMpcbvjrlgkcExy5aPIYo4qJ6ZIP8e71+J5
         C+rw==
X-Forwarded-Encrypted: i=1; AL+hErHXaKOn3lfxj6ny2BVNRd+JpYNl/2FmkvmXIOSlos/jBbRXxbmsOq/Z82DiZ+TJDfAdNMjTF3R4yOr5@vger.kernel.org
X-Gm-Message-State: AB4q+uHW+eivBJBn6iQRAmXzJkPahxahlf3Oq2ayQhdt+xgGVMw1IXNC
	9ekXsQdYg/9aK1fltyS9T3eiUC7nnZW/pSqZpqFKXBlsI7nbAVIYYGRcMs7Hwg/kZgmL
X-Gm-Gg: AZFdTZdaAZUQ8cXz2Me3qS7EP1rsfuGYKjO7pfzmM4JkO1/h31b2Wz1ddyfQg9TW4AV
	7ZlsbEmZDVQvYl+7NKm7MmNcQCcmFfw4mEWJQEsSkwK3vjdcyr6CqYGY6SsOx4AWA1HUDOSbwqY
	OwNxnkpVYdpsH51Bvh6nGZ5XAoTKfg1KFGv01SteoSRtR+DIqzGi8hFiW03h6f1C9cyaWL2UU0l
	t/N+Xi+IWZVuHHsCubhVixcNoEsqaELirVq8Xg0bD9vMxc/K2Q64pj/lyBk3JPdtwklYNaTlexE
	JWtnXF0WE3VZ8OAKpATuuOpPdweuxMrOQJYmR+jg2PWHc2Wl+he/Z4GdUkOUsDKZ4VOCkpOS+uN
	1cY8Gg285gxts50wbcVuuyJ/rRspEevsyWgQILvOYLCBuLeU6ZHTFu4ITW9++eiQWKocKFV+tki
	W5BINU8UDBhKZ4BzBuLpKpDnuWmp+DLm0mJW+OKHr8tJB1ObLoltzvH/2xQUKgQLtW7ZoUig6A8
	vaFvKAozTyARwl43fMA9mFq+HDQXnZunrg/VjqJnQHDI+lqQFwhTdoAtYHzB27jykv/yEaFRu/l
	X9YmT0+6g/7PCYb0BTvmwkM9HREGlP9aAkpz1vlOGvHj3SkWLDje1M2HsBF4J6rEfYI=
X-Received: by 2002:a17:902:d545:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f7722fd370mr184596615ad.25.1798519276447;
        Mon, 28 Dec 2026 20:41:16 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm116639635ad.47.2026.12.28.20.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:16 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Henry Martin <bsdhenrymartin@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] libceph: fix client panic on MDS message with data but no data items
Date: Tue, 29 Dec 2026 04:41:10 +0000
Message-ID: <20261229044110.3453445-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012143210.1681034-1-bsdhenrymartin@gmail.com>
References: <20261010073543.2912416-1-bsdhenrymartin@gmail.com> <20261012072851.3431644-1-amarkuze@redhat.com> <20261012143210.1681034-1-bsdhenrymartin@gmail.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Henry, Alex,

On Mon, Oct 12, 2026 at 10:32:10PM +0800, Henry Martin wrote:
> For an MDS message with data_len > 0 the first hit in
> ceph_msg_data_cursor_init() is actually BUG_ON(length >
> msg->data_length) with data_length == 0

I can confirm that this BUG_ON is reachable. Our fuzzer hit it with a
fake monitor that sends a CEPH_MSG_MON_MAP with 16 bytes of data, and I
reproduced it on net/main (38541e187605) with msgr1 and with msgr2 in
crc and secure mode. With msgr1 it happens before the client has
authenticated the monitor.

I also tested the patch. It fixes msgr1 and msgr2 in crc mode, but
msgr2 in secure mode still crashes:

  kernel BUG at net/ceph/messenger.c:1070!
  RIP: 0010:ceph_msg_data_cursor_init
   setup_message_sgs
   ceph_con_v2_try_read
   ceph_con_workfn

In secure mode the data is not read through prepare_read_data(), so the
new check is never reached. All three cases go through
ceph_con_in_msg_alloc(), so a check of data_len against
msg->data_length there might cover them all (sparse reads would need to
be excluded).

I tested only monitor messages, not an MDS or a real cluster. I can
share the reproducer, and test a v2 if you send one.

The crash was found with an AI-assisted fuzzer, and I used an AI tool
to analyze it and to draft this mail.

Thanks,
Piyus
