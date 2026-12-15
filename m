Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333834;
	b=fanZayv6dMCe/Euee5yhEqAQyb09/98djhjrq5Jj3BKOLtKiUWeRDweGkcPvED2JyMDR
	 a2ylzRNisNf924yfVnAazhZh6TJp6gyGLNhND/BQM7Tcb+bhwx+lPK4pzPoDzXoo1IVy1
	 hVmIekhvuDbZqT1suueCppJRvQmcFAbfm2UE3rBQ8QscqFJl5/1AklNTuXHUA49FFb4Cq
	 iO74KVVzpfYHwjswaDOLjAVyfhr6IeFI6nFB0RAYQmVOD16OG/067W1c3lRNeh+9w7LfC
	 NMQKQADjpsReheXX/plSKdRoo64I4mD1R0Kj9Oaukeb6sPy6BfTlWDbzvkWf7pIFqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
	b=RV+Napj19tlGUR57IDAmICeCpbGuswdS2srlvXrJ0/io8iSVjSVKnNp9HHDuJ0hLh/PY
	 aIRoT2i1xcCVak1CdZB8wE+QHnp8fSBa/G5Nm2+bv9DKytWHPAPFxEpcm3leO/qPzNBGq
	 GyrS55tgnE3pk58dun8/oDPULZXWtMM6cRqO7TqFMO1dtUl59VcBLw562k0GfNspTavsj
	 EynCyYZ2xmBhOEsi9wfbg0Ep23LA3F6pfSAiGJ0DFuC3uuVCGcRm2cU3xh/duW5AiBY0z
	 FeUYjjc1Fk47ZlZoTSD8TNMfwqyjz7EAQjafMGffVeDO2WNjwLX5B7Vb+nlGuLvN1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmIdMkTn;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9E9606A31F
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmIdMkTn
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so629280a91.1
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 03:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333834; x=1797938634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=JmIdMkTn3CUtCdjDtYDzWdCugxyfiLWunvlhC6BQ55V80AfTNbAJHGXnME4jg4bPHP
         +8wwrcDmz5ENNPrJLgNnOTJMSQz2SWKlxf4KS20f0tMo8o7TivRSsZkuvzbEoHU7eQhx
         8NCngR8CvFY5bRLr2Ty225bVQM08Kfq9eQxaB/IaPTRwze19fw/Mva+lpI7ItcDKAMkY
         BbkMXkMWodEB8mE7/MV0T1EyTE85oY0d/BBIeD6IQrjHoAYshIOz9LioxQvy8iKhRdhL
         2sUwaXynYbUKiY5MABngxEdVLZF8FBgsZDiqqk2m0BuHkz/rnmfOqS7yoACsea0YYlHX
         omAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333834; x=1797938634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=uGmQMrVm6wJTkYucGy0wU0iEdZrkUll5ijewajEBqelpFI7Fst6OpM9WfVIj5agmza
         ST+oaTvL3H87qZHpN0BmUHEPnj+fODPgkrBKpOIhlakJqpziCOU0F+jZm02iM2/KdL+f
         u+/qCxNME8xc4aCPczJWkyAz+siUvEM+2s1XvhDDL4qF10fFoIfDomBU6NqJfAA2HVVI
         mjbk7YmmkyH6xkDctGAMOZyVL2pGfHGjMfjf/+d73gyQjz12gRbXzPO+SqxcNizteYuq
         RzIRLYerDbopuVttlicaQvWPgeK+X2Y8CflOcFcX257DGmxWBWRUJ7b3My+zcj8LTyzQ
         zBwQ==
X-Forwarded-Encrypted: i=1; AL+hErHPRFd8ipkS2NEfRzrTm3kTvaCwn8zEUfaIt7PcWJbtMjUQSQJpkqosSTKlmdqifSRrB762cXCAuf6f@vger.kernel.org
X-Gm-Message-State: AB4q+uE6+ZBYb1jpZ/Gz8nPXLKhLV7sV/u6qqT4C7v762jwiOdxtkly/
	/cA2ZcIgzh7/Vu6c9cj5aHFWSgqNPZpkcOWJF1wS5VKyRDeHUCUVyPHD
X-Gm-Gg: AZFdTZdcV9SynrvOGsK0pxVlruSOHU7B6B1HjXTD+3A5Aa7GfwBJYGm/lnaTbtnfHWI
	9tkF+6OLw+psAfDNaHK920eDmzSs+ExcYm21xvpN4kIROhopKtYR+s3wGbSuHp6HEOmEayd75MQ
	6NDyI2pLOQnMgVtBW0DOwkWz0c04xaEalp6AUZO+9cJRChKHUpeTbu46+dHxYUabfpZ1vKejXA5
	3knRw/XYDzYQb3Gje9L+M1FxUrwQg7jfIO+DuKgKMYMVl8J/PZgJWKuL64uM6e5e5U8X5Enixn/
	mXd+3RB+daNwZFmRsQhQuqU7SeDgqykYGVgf/6uNsNrLSYOfkn9FJBK9xSU7h2Q54RTmGyZ+Kgd
	Z9ZxybOmz5u7xI+Xs3p+v0Ij81QBjUtVYtpFuJNPuWOJd5t/H4vxm3Dt02+eTWvtsIBQLbpaENM
	Qt9ilXVJkJD6WKzqEY/iTX5KB6rJhxaFAUy1HWnnTy5xb2ATHr9ePeUydnRjt1tsgQYlkD+0mBU
	Qtywc+Ufg8xtsIYwsvmPmD9haULZ7i7n7JSE6BMHyZzCkagsEeUmDcerb83hmAOXCLg5UEMaJCP
	bYw4vXhGTeGNJTK4YtVFpXzO7nunQ5d2ZR6bNw51GJzo6EiX6iQmbiW2ggck4jadNXuUgjdZmcb
	Ye87GOOwWunjKDuolqwvhKL99RFusJG/NhQlZ2GkIdo9RauE3F5k91AXEXZuc5BHVPDRX+7lF0Y
	FEvuQKBdNYG5Je/nbHw1/hIRDgQA==
X-Received: by 2002:a17:90b:2e0e:b0:3b8:ade5:7aa8 with SMTP id 98e67ed59e1d1-3b931cd9babmr1196890a91.18.1797333833711;
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
Received: from localhost ([106.222.205.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm14090623a91.1.2026.12.15.03.23.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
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
Date: Tue, 15 Dec 2026 16:53:46 +0530
Message-ID: <20261215112346.12098-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com> <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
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

Hi Xiubo,

Thanks for testing this on CephFS and RBD. Holding the requests open
so you could see the pages in /proc/allocinfo was especially helpful.

> You could drop it in the same patch, but I am fine either way.

Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
from patch 1 and carry your Reviewed-by and Tested-by on both patches.

Thanks,
Aditya
