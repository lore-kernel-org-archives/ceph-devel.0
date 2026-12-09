Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824295;
	b=OasD4cy/+B8b8+3MtlDbA28LRogqVkDOGLhbwibFRAMc/lOh6B2LlZ5E6LucU1nKC86P
	 gekNtg9S34vbB3eKtcB4h3+t8XyAjFsNtw4qKMIzFve/PjEbRXXIW88yeqn18AvQ0qH6x
	 bpLnsRAV+fyAVACxCqx3kGSSKr2Q/LqUcpo5jXd9G2eshzZ7KW/0y+YFL4GI1C2fwMuLp
	 2co1NbjbDRiFnHlmUDTo20il/EsToZzjbBmP9geRkUgxyGfkJNnOUy+IHE7N/Y4W9L1e0
	 kAjrTksmwk1z3RodL03s2UBXjdn0pf7jxAa10p06OaUB1MV4CFcy199rnuBhX/aXE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824295;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
	b=yoDCEfUznU4xaM7nBB+MO2U0D5tNRp53sxpdlZFm8YVwd/65UiA/9m1oY5XXHAky6x5B
	 5znppwuf5WSgR2Y5ALtfkFgASrDkZMEgYy5tjjX9mu5U/VC82ESOmKr/F5ARsVCKwcHew
	 L7MFMXyzKJo9tttAKpSfTt1QemtiC9pJQ8lK2Aq/aVN01h44eK2T4r6lTUPr8dMDcnRqT
	 noKBKUEbTj/UbHbAmUpNBWrtn+OLi4/EZ9P5SSMDJ/m2izzCMQhrPX9Q4v0BbQRIHFlCL
	 kustuHE0HAw/20sVRvvCWD/tlAMLMkJLZge0Sgkr7p46Psfxz4Vln+kwqYErdagKC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e6Mj8zR0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GaDlu1BN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA71606A339
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 13:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA71606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e6Mj8zR0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GaDlu1BN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796824294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
	b=e6Mj8zR0oT9Xj2kTiGXt1/5++sNNQosDovSQRHtrKYDFtkycQX9p7AsNcQpqo6xMwnnlPo
	uBZ/2EMLKhsQGmD5cjdEipJTQorSNn+Gjmu+Gw8q9J065k0ozR8n3722UonIaz5tiSt/YO
	px3gyktXhaK8S8X1AU/0BjtbnOV5+98=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-326-pgfrED4FM769QIBjL_JPsA-1; Wed, 9 Dec 2026 13:51:29 +0000
X-MC-Unique: pgfrED4FM769QIBjL_JPsA-1
X-Mimecast-MFC-AGG-ID: pgfrED4FM769QIBjL_JPsA_1796824285
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so161055985a.0
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 05:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796824285; x=1797429085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
        b=GaDlu1BND0ZgO23uxL7HZoQrrsoqXryTZHHo7XRMUGTHD9yYiJ3WYln1entF6jHZKN
         /+KcHjtJxhNIJBnOE+Ta6tNewnQByJBhjixLRYdLpQtOrEo0nHPwotXTGec8s0OsStZB
         W9DX/GKkQic9hqtQj2OFVlP+pQecJ2RDb9uuFs40gNdU9fGUZB3sfPqXq+wsA+cJ2B6T
         rFESmmM8KdILzjQt5BUr1pwQB+rNunyk/+8B3VCrarRMvPTaQHOgCJ0tv0e9CSq1/VIF
         aEfmxKwjbzm24cE7haR2vL98DapuEJIUx6WsAe0AiNTOaa59TgI3xLkZy1cdYFdhvgj6
         X2UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824285; x=1797429085;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwyrez8gIaAkXt3apLvrR1VK7TuPE7vOVOUst5pRPIc=;
        b=Dl60/QMDZ7pWqNsRyPuGCFkZG0okBSLN6Ij6n3tWsC7mEAHJrO0OOoKy/L0wCXpzpL
         0pL6Ae8M7kEztqMSj/zQm++TRePrTJmu7EbRzUzV37yu5hOJsP06Oj7Zp0gV7/fygZkw
         7ZWhF37OgNRy9Oz+SpIayDAS1kGM1UKSBA2JRPd1QQSRH4dnd0VM2kHA0jAWp267qMOF
         +YybQIbhV0LniuULHMsMK5QSf7DxM9m7nWkXUeRoFD9CLbFh5bGrHBzzUip+DwUyFS7G
         nUoHEy6lSoZn6aIyAgaOiXvZz2MnC9/V4ZfL4UI6bnExI5lzfIOy+T7nkIhuag549+bo
         rrYw==
X-Forwarded-Encrypted: i=1; AL+hErFYH54SWtn/uCV6dO4ug7SH1oBiSw0ENg1wbGunHTDEG/Pfnw6FMDjb1leUeFrhSQK1/1fD9vGJca3p@vger.kernel.org
X-Gm-Message-State: APuU4Z/gOTibdUne6iEbg8kDQ/6r8Bl9IcW0+I/2hRC7/mkENhX0OUXD
	v2oZYDSF4H+h9duKoTowEkGRUfh8RYmvuaTLfcTb+AmJByus31eUcTBSJvfKxP7UMHTCbU0NsHe
	l0pL0SzKGO0lqfgn20+r0Sm/cV+Arw6gzWAt+V6+Kc1v1FsbuV5uf5XIZWz6Eq+R0+j60tOc=
X-Gm-Gg: AZFdTZfRD1wrJgTyuuzK9Q/0BBmEPUEwnv++vCJXA/+yM3wYA4+EeR7QK8EriusGpZj
	i/amVlOutEKzhuXO+m03R8cge8ksYBsBE0qMkE8NvNapxQHtW9OcMwI7g1QJw6VQBTswdTb07LM
	EZWDOW0q8DcorPMMOE5kuR8jpGlBhPf62Q5c11JDungI+jdtt0x3bGLJi5FGgzCLm3YBvwRENQS
	58q22TxrppljcwHOH3phh2YiiHEVimUNrk0r/CcReaiiQE463rohUcjgp05tqUC3cG89Jdtx2cg
	lbcTiQx0lEOi31jStzoR0fuv4xqFktkCLW4N81SJlQRRxM1BfGP4Pz9R7vwxhriBieax4repdTr
	IMULlEk8KSedXHoez4Mcjgbs0BJ1My1Yf49e1u98RkmGmWa/sk1nqiPK5B+FkEGU+ygmncuoDbN
	yZfdsoKsJWcaq5WxfiwKWjPPD9uiEzI9YIJO1ZoPfMVghnMC+/aOcVgvPliDn/gbliU0dCplbCa
	EwUdSI6KFtWATaT3zNifJwMaTLj56FoufUbwhReaWsn3tmigWPC
X-Received: by 2002:a05:620a:199f:b0:949:569a:a3ee with SMTP id af79cd13be357-94ac2e49fcamr482957485a.20.1796824285533;
        Wed, 09 Dec 2026 05:51:25 -0800 (PST)
X-Received: by 2002:a05:620a:199f:b0:949:569a:a3ee with SMTP id af79cd13be357-94ac2e49fcamr482953185a.20.1796824284977;
        Wed, 09 Dec 2026 05:51:24 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebe5dsm181182585a.7.2026.12.09.05.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:51:24 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Anthony D'Atri <anthony.datri@gmail.com>
Subject: Re: [PATCH v3 0/3] ceph: serialize O_APPEND writes across clients
Date: Wed,  9 Dec 2026 13:51:22 +0000
Message-Id: <20261209135122.2663178-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com>
References: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com>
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

The ticket in patch 2 orders __send_cap(), but not releases embedded in
MDS requests. ceph_encode_inode_release() copies the whole implemented
mask even when the request drops an unrelated cap. If __prep_cap() has
cleared Fw and the size-bearing flush hasn't been queued yet, the
embedded release can reach the MDS first. The MDS can then grant the
next writer Fx with the old EOF, and that append can overwrite the
previous one.

Please order embedded releases that acknowledge Fw behind the matching
size-bearing flush on the same MDS connection. If that ordering isn't
established, leave Fw unacknowledged in the request.

Thanks,
Alex
