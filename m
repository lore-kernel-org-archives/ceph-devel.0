Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213216;
	b=cwx6FsMCCfvejbDbuIVXfmvD77raFlOZlQunSQjTcSU8ANDcp588Qw0DC4exT7Zm+3a0
	 fu2HJ+saYPgNlWIzdk3q8diIdRo3n576MlTVIzk5TBxAOmAP36GigZoA6B48mn97oetIA
	 24uhdFTHvIgKQbtMzKRravjqDEthyTiol9qp+1KGxkdyIFW/BSFOxIXkgMo4mMh3vyOzZ
	 ajmhrH5DqgEBy/ffjdiWV7YmcNL6D67M+9kasoZ44UtDnFnVEcKX2w07c8xk1NR1bnpXL
	 JKOxK58H1AS9lSnMiqYQTBhDZr1pSofaI0enCWlBZjDuzqYCRMI2V34Leke2DSnsrwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213216;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
	b=k+L+FwOx6YidWBQkorOSGx9jwMZpAlJntpBu92p2ASVCsOgwPsSrXmYeSW7E8S7tffxw
	 cFE9FZ0u8liKuGXOmVItfqgOdtjL2N20vV3q9gYJGQJhSbXEvyUk9B3RPp211d8Co9Q4c
	 Ln06bfl7dUNyVCaTJUkiR5hNTmH7DHCVNgT4cxSaeOMdS7SSSLyBqfL57GMT/qNrhrq2Z
	 5tJrhAaxC7vlHdzg3JKJBOFmsVYkPk6T5Or9goPzedwZsFBLzcZppPbWtdMjMigTl1tuJ
	 nqiswTa5pq7lwNWAf9N/IBtiq0yeEkQXZXGMKgA+b2X3ofuuv5bn0gYuVYT2IAMAicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cg0g7Iia;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fMpjx8MB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2966B606A322
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 12:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2966B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cg0g7Iia;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fMpjx8MB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796213216;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
	b=cg0g7IiaUzudw+t07tIsnyh1ok+AdNqHtHoDY965KkOedeB1fl1lL3G1V9+ciI2hGEO4pv
	K5uniyUdG5+W3aDSsNDmy6vut2yNQPg4Y6cNMZa9NWuz63IFbkAS4Mjn18qYGv8NjLUeHe
	mfnfWYZ+JPfsiCalWwkvHMpK1zLpFLw=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-398-D75hSmyLNky4ayPR6c5W1g-1; Wed, 2 Dec 2026 12:06:53 +0000
X-MC-Unique: D75hSmyLNky4ayPR6c5W1g-1
X-Mimecast-MFC-AGG-ID: D75hSmyLNky4ayPR6c5W1g_1796213212
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5383c05fb2fso178737021cf.1
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 04:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796213212; x=1796818012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
        b=fMpjx8MBaYSANvvQUiVVCu2JceGxFXrugXCx4FpLtZ+jLoQe68f5WUe24OuXREBvrH
         xl/CveOt4sqgAG0RYcDmgXwkzglV6tzz0aUkrqYB7G1Dal1DKj+/MApGjUevV6vokTtt
         /np999ZW3as8WPmRYOLD66BAbGP42mJkh70C6svQswSXjKXsYqW9oNkePkfRZNi0cyWr
         ZQb7wx4ke7KgXN4MNKTIUTa6V9/Ifd7ewT5xwq/rgwR+mQ/7ClwTabFEfmUy2/K2BYjD
         3Dg710FJgsl7hYx1FQOL6UupDEswGJDdQlynIjz4CQgARHrMuhrEjSkV5B+6u4y5m3Gd
         TA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213212; x=1796818012;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
        b=AQDxEElMaF108BTUn8b38i13fKhZzDwHkbi/9k+domR9KJpbcO6xJv+UkOE9+CUf/7
         3BYmy052fB0mxtB8JLQCXKfk/G/ijCIg/F36b9vYsSf9qvQy2EsglRMTMacpbgykVB4e
         1mIh5zn2Qb6KoOZicYJY6Lmg7DWrXocnFgr8qhuz4Zaq1kqXZBvloWKPAmRebUA8kBhX
         g+byvwtJjcIm8gP/SltPhI1+tsLUtM2jFTrHD9ZHxqKUzJSpMWmApe/5scX7bahOCGE3
         m+7SUBmVfhAGBOUiJR4en4qQh9oEpskXC0mKIGJ/I7G7xgu0SaRlxxl0H/akZNDuMVHO
         giHw==
X-Forwarded-Encrypted: i=1; AL+hErGFi0IwxN6W+pRgWaLucGWMSoVsJrd28U6xYWauEcY/dPT/i2tUpft11Z+Rm9e2Sx/5DM3UkAQHm/V9@vger.kernel.org
X-Gm-Message-State: APuU4Z8LO9qmF5AXkrGNbADgOl4928gELlU7Zt/9zPSfeBSxoIfrOZa/
	tFdyrbwq+jPcp6v7yLgsLdNuZwvA8nti+9TPWF+Lc91I9XQ9CxAPuxE5gPmtiBoFRBag9NOrNmE
	rVDo6VOPuji3Ehuf3fW7VBB62e9DneVBI5Ap23JNh+cnJbjRAPxjDKS/qBSFlWGE=
X-Gm-Gg: AZFdTZeij0ImAN4UNFT5weF7T91n5U+m2ftY+5pKuo4lltbbC1sJcdPw0IEuo7yfZo9
	QR8Yr+D0FMqpCr/CJw4wr73nbVtJDqPzWA0xZjJRjuV4vkdrnooPO1U790Vo7GZ4p8K93FBxcbP
	YNS031cIJqnkeRvPrfWZ65H4bwOYM+dfwwqxr1avXjWfvibg2aWs44chcQoJOcVDHhBCOFPWajs
	V66enm3cNN1pIBrvfBbVLHd7fSWsNIZpUE9QJgsP1G7D27VAqHzmxbpcAcQEbOvLY9cP3NRw1Ng
	i7I0mWKveFqL7v9zLmg7FKWRyHa5gDIxoOmNIKpgu3nzpLg2iOeczdspGeStQbNsZXWep1UkMvv
	WGZufWuuS9A1JKmDIUlmiqiAd3EcDLXw6sLCLgl+J3KhGl5OKa8glMfSDqKci3jaBY21w/A7qvu
	FIC/H5G22kuHwngoC876iC9HNSxFE5ePQ6knehT79JPAYLuxNxc7+4we8P6Qw0Wr4G0Das0Zvl4
	9uoBi3j0Cg57yKa50Fw0dty9k0jmcvrFFXjqN7AmKRnRtNXo3ct
X-Received: by 2002:a05:622a:4d8f:b0:534:20b8:5d1b with SMTP id d75a77b69052e-55d76a209abmr701729491cf.38.1796213212564;
        Wed, 02 Dec 2026 04:06:52 -0800 (PST)
X-Received: by 2002:a05:622a:4d8f:b0:534:20b8:5d1b with SMTP id d75a77b69052e-55d76a209abmr701729091cf.38.1796213212160;
        Wed, 02 Dec 2026 04:06:52 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm335488311cf.9.2026.12.02.04.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:06:51 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] libceph: don't assume the primary leads the acting set for replica reads
Date: Wed,  2 Dec 2026 12:06:49 +0000
Message-Id: <20261202120649.543621-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201-b4-libceph-replica-read-v1-1-6c4436b238ca@clyso.com>
References: <20261201-b4-libceph-replica-read-v1-1-6c4436b238ca@clyso.com>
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

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
