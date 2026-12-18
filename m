Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616102;
	b=XBVvm4M8FEbgBuOJf5/DuN/gCqBH09grGFrI0c8sy8KbvkZG7jgvIszJMO0Dlf02+T/w
	 skF/v4FHLXX9hSsN1sGi19Irdr5SXPvFlTdojhOsgRFDS7aOFyOjKR0/cLkUwrgN4Ho28
	 WoHjUGTcGwgaIyTXeNdtCo322p+AWTkhr0SrtdjoZzl8dfUcIdTvsp3NU0TH4ahtgMqdt
	 xbP5wVfCl2MxrgY0eFlAzj5FAk9psX2gtEidjLDx7fMaEZ0hU7fPSLQotqevVHHUK4MI4
	 EKgNyWVhMGyTIvj9UNLCDuGgWMwPdn8tVVHr1nV7OoRfFlUAU8kJG0ZmlYvAUN4ZpLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616102;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=gYdPfZ3FWfmPvHLoO88zYxZOvtyxZLd1+UMXQyUEPoDkYO/fYf94IWf5JN83B+ABn15u
	 4qC3AoECtn3nEle5gKrf509VADWdo7T6vec7cOUUoE0guQSzghRqhoHt0pq9GXjG9zMWB
	 uWnQ4jN4In5myYpQPXbWNX3hUw+V9kQufXYMSxh/ZQPCGl/uH6WOF+tPCfP/nFQNJqc/D
	 5sAT7ch4kr66M1ZLeOaYhaIVOaxCjsQzWT2Sbe8Dc4zLt3JVEYC9/KGnOIbAUSG7PoDEG
	 0Lku/jisZzplEMbpsZtwBL+C2FC5gZ3erHLzFpnzhhJNdSdc7vTWpa/0vnB2QiPiDWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AojL+mfL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T17WJRFq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBCC606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBCC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AojL+mfL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T17WJRFq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616100;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=AojL+mfL1TmtXvMPPPTD6EGMh7s8FhdQMQcHwkBytxsy1i3YppWqC0MN75QUSqWs8IQtHA
	jPS6P10PYIHKQRI4R+H0ORiicz1A2IY819Z3olSHU0CTQcEB0m4KlAlsqEgcwyMGCblYYK
	WeiHI8ZGgzZszwKwz1R7iQ31A250UWU=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-75-Rmim53npNAutxTkANe1wsg-1; Fri, 18 Dec 2026 17:48:19 +0000
X-MC-Unique: Rmim53npNAutxTkANe1wsg-1
X-Mimecast-MFC-AGG-ID: Rmim53npNAutxTkANe1wsg_1797616098
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c514c051a65so33553466b.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616098; x=1798220898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=T17WJRFqeG1g7c7WhSmJvAtcfEEvbsXkCAFSZ7eQ5tLy9P36JCqh7Ji7I84pCgJOgZ
         mWB+QJ6TWYX2dHf4K0I9R5IiXRZoxosAWyQaFs7F9pZeU1/QpmCxIRpU8E32DJnrM/5E
         FRf6poznsjujicoKN9fF8Iac9QHHRJSBKv7GdSZCypQ+1xEwF79ny4mtvEGEH1M5ipCq
         Z/K+xH5HSgCEcG26c5SSlJHBZ0mRG4Lh+/11SJ1G8SRPSyhOPFdw71O2TXTCimCAFByF
         JrhDcCf9TvA35EF0KP+jyDsuuNgMKa20vi2whR5IcrWwyI6ICspkjQE2be4ZOsAdPKbr
         YGmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616098; x=1798220898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=q1BJSR/rY8c6+fYdtS0kNihQntcxat2SbECBXS1I9e3mz32/aJQF3NoupZ703D26Zb
         Rx1TnzPRFjofISwj7Gxv2qobaC1RRMHJnm/rFFTkELKEe2Ik98+75IVIRYm7eveOMriN
         69y6GWiuWBXCR0msPateKdRLQbK67OCDdtJxDeUYxbTKwdpo18dJSSqRcNjm0LHdUUpc
         KX6m9eQqdhx4LvruYIfFdv3M2lTRxmT+vSw7QFhrdjtA6ZmCS89kGVykYjq77mxZVB/6
         XtGvHtdYRUQG57ieA1rwbRtz8hGlMY6z7nOk5mulokpKn/tqtMDMm+1IwuLJqauTlAek
         7s0g==
X-Forwarded-Encrypted: i=1; AL+hErGOnJ2ltz4yl1d5sP8WNW8SLBlpm02e4amV+6MhC2mRyldmj+7JUhe6Hod6AqZyolRX/LMVDgxanNT7@vger.kernel.org
X-Gm-Message-State: AB4q+uEqINiCzxVk+H18297Mu7KdA+khxmaRVxF7aikojrTDRf/xN8yO
	+g6bO8RZh0yBEGfORoiml4pKHcNYZEjPnij5cd4Ess84Rqyd1VSGZ59CBNSfE+oFPGzF9+cr9aO
	dVOLe2ovrD7zPcjk2paMz2vMjLcLZZF6VfZDOLmWJEkn0n0aIghVKWersnjCKrZY=
X-Gm-Gg: AZFdTZfaXCzqhlyPcIUXR5YGElhlwsUIfyEhh8ee+nvnjr13dRodERH+ho4o/LF8bNi
	rBSa3ii63/anfSLEkiiZlLmv9BvAb3A6XcRwuhYBqcRrS6tw9A/Q8yjcdl2A+dbzp/0bSC3djvL
	TLeGPvyEcfCSpm2zt78l1u90bNnFAA9a9I0BiZ3qYREfdYH+22qqR8wahHVEFZzeBrb5Wiwn/Yd
	CPO85q7H8RpCfIepy4Cu3IyIn5nHf2L6qlwU//8DIPiJgQxfvhzhIpXqFqWekBczwvnfjzMjYvW
	MLDQd2vm5iFiAxi8/jyXPz4tIpwshwcSUU5dR5R0lpuJsdT3joRwcC41pNv0p3gLVFKeS32ZnZy
	epxHEbtWNcvSD5PXsqbXFa/E0BOia/oWkpDOJxjhdy3BsaqAYXr51A6lVN8V51PRFSS2B62xHu1
	NHVkENYlsIFCAvISLnqBhzbofDpLXz77/Era6sY3Hl0lnmFyCBETUamBMLd/3qZkEOhNpFwZcOV
	v23vAMjYUbDGSZMRRknUriLMaPRMvCt7MLBURxLW5/bZGpcDMVkSfRI0r+ZQ+U=
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr223185666b.42.1797616097903;
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr223184666b.42.1797616097516;
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm284804766b.15.2026.12.18.09.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:17 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: fix xattr leak on decode error in __build_xattrs()
Date: Fri, 18 Dec 2026 17:48:15 +0000
Message-Id: <20261218174815.4046039-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214132807.227939-1-zihengw03@163.com>
References: <20261214132807.227939-1-zihengw03@163.com>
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

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
