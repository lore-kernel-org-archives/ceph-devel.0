Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021296;
	b=oMQKnajyGIzYGFRNk8th4P+6xxNVYDEjJp7Wa4JePmRSIv/TOkwDXiJhu84QY2hEr+8/
	 F0knOr+FyF3obXmtwNghhcK620wJ9UTH9hYKsFMWPGAhJI8Ut2KK1TwhQiXbeb83gAZPt
	 14FRK6UOGO/Mfx1qqStIx5hWQ03TrDpNgjgEVqd66ufiBZOxHaprvprcQBQCXSkC4pqIR
	 vQD9+U4oGS/8gcUdLIpzq3QQpRuEyKXSRVe4i0PrIBJwh71/R2c+ie2ufnmxgTsYZn+sT
	 44mOAJ1ENaGb7kizGYc27nOZeBUGDLx/ViM4FxVLEbmz+/6hscv24KfYadew/wqhYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
	b=fsmNxgCcABgQK+tMOZ+huARdl0JCvb5U/7CY3Ppir2lPW43uGgqD+ssm9m1YlocuEvzJ
	 /SAQWkGJbBZ+RlOGVJte2c3Gi22quhIg1In8vNX/ypDWh/nb2s/gyRndaG2c9ZR+kt0GR
	 0V9rApwMSqZ1swl0cSZCriGGAU7MEg898qzYxcqJQtujsge8fyvbo8yFMiwJW7zpgJol+
	 t3o3N9PPXU7C+Nn1SW2cux058AkzHAufrEeCOAxRVfqKVvTMJ9sa6kjt4WKRl89NHE1H3
	 cMSn15Tv7sxTBzwikHuYCCYbAD/S7g72zo5l9AQ35Vf/RshlJONpoWeMpkc+IgPQRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tne12QqP;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6857606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 10:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6857606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tne12QqP
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so647840eec.1
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 02:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021295; x=1798626095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=tne12QqPZSzc+iYnv/QuaXH8OD1aXiSuf5crKFduWoyoBmA6q5eJcEHtWNcl5JpPsG
         5WaLCPV72NCNGyVru94P3otaZwphu7f2qUqHU6zR7GYlhKP0ersNd0krsqyDq/cJfPNa
         6a8nN1ZdrGUvMzLmj5Qt6iQSSvLfCElXRKyENDgkduqRNQCHIhcbH9Ajr6ND0TlQS/Bj
         shfDkaQiBF10hkHIx+ztD5GofpNxQl+/0R9h9mQRA9Q3KVwNNJgCq+ularoHkSrl5nIS
         TzxxplXd68oDp32r3PdRCqj3QQbYjaDxooZEG32KXH0hjAvbCqG4IUz1udl4cEKV6GK7
         zmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021295; x=1798626095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=t+9Scn/xpRoZ/S4nI7R84voX+3GcySfoB3zjBnT3BF8PQ1cBNBi9h4Iq2Jfk4Bi6Mt
         WGLZ6jWyb43IWCUOSK/etERwHWpmwh0UjWVmfbZF6gZOk7LQU7ZawnwXnNZthW4vdq3g
         TYeioJIK+z6JzEo0Mp0+iDKGK8DhYUkVOJn0AOP2as2veF7b9IRrLv7pAHpRY1hngmlD
         5lJtPphr7ZlNENv/g90j1kbK9Mo0phcJDHDL/p23gBy4m9JXYNbHIcJc2Tl8uJvpxu4y
         qbedytYUZst38O+omWNY5MghcEe+cSIOLRDXDPLsJIpcS1I+jngKtCzBMYrT5Gqyvwd7
         W74g==
X-Forwarded-Encrypted: i=1; AL+hErFg3ulThYGyjUQcUymCrPlsfWq80vA+l3vyelz9EWRrAiDFh+o1t0XoKZCRHuncx4OrnUjduOcJPlxI@vger.kernel.org
X-Gm-Message-State: AB4q+uFTpTZotBUhjaGkc7Vmiss/N1mk73BtRe+3TyOZtPytcNhipSeu
	j+UsoO5qTHi9LzQb+s46f4b8tj/N3q5T5ZSiJsVQRPOWKOjOLYNLz2Nn
X-Gm-Gg: AZFdTZedG71ZgHmdSGXPscS0g6skskd1q+YoKFiocGuz8pTv8SQTe/Mqt34VE5Noa7L
	yhzcMdOzD4AA/Er5z6DHanFXPVXDnFWoWTSLpCT+IfCRApY6VVM5PGmscVcAqbhfC57lyqAOor0
	/tZitYhxE0rfnTsnG6c57rf7lG+GspvLZo4Tg11yG4qqzi2vaiPcjUHyfzyYMFcr/oAF0RHJDEe
	z+PjZMd7gRNoG0UjSEusXB9j9ZM3cLSJqf8uTfVLIbpJ3hz6ENNyOPH2dyRZhF8Aym31P9J5HLh
	AQXPzo87hDfoqfCni93yFXYtLyyyUBbChrh/CaaZlWzKDtVePXwo+kmOVCcHFj9ANt1uUBvybJ3
	dR++2d1ye6A5KNnQmhk5GHY1fYdkVJg6kaXdWMr8X9uj8Gh1R3HKX2UHd9OcimsAi7/3l9CHYZb
	Ogfe6QFrldylHFe5S472NN3M/5Ttvn6DRzmrV9rZVSAZBha86tcygEzmm1ll4eQp1vWQMzQ3F7E
	M5Dc/Wdavl8F+GxhuJsM4ZS9nmL/Mt6mQZKSzxOomU29cWjR+jTfwjcFhXP2YK/KKk27UC9DLPe
	VIZ7Fk/lJ98bgZDyYYEs+WpKUta1rJAElNtjQ36U1jLUvTK0SZbROA3O+GzwvnESbClq4sZm1eF
	93XjCvsIvT1qEjVlC+koUhJRcwW9Xf4V0rvsxvd5osM8yXwLCFOyIWjlZzhsE3rYWPQY4hLXhlY
	Dfzf8FvmxAXbXah2/Bo/I=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr6898034eec.26.1798021294864;
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
Received: from localhost ([2401:4900:c40a:f886:c5d3:fb4d:6e1d:238e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm10032131eec.0.2026.12.23.02.21.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Wed, 23 Dec 2026 15:51:26 +0530
Message-ID: <20261223102126.39446-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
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

Hi Xiubo, hi Alex,

Sorry for the slow reply, I was away last week.

Alex, thanks for the review and for picking up both patches.

> To be safe it's better to send a V2 to address this.

Both patches are in ceph-client/testing now (7ccf52823ddf and
52117d176e39). Would you like a v2 of patch 1 that also drops the
<linux/pagemap.h> include, or a small patch on top of testing? I'll
send whichever is easier for you.

Thanks,
Aditya
