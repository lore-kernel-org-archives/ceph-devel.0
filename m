Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826809;
	b=DdtskKga7Bpr6dKcWlSU3Lfn3EivQbPpsE9DdWKWY01iuezBaI42g8cLaJNBIYCI38yu
	 5My5xMu0H/d5zXBEfOABy2cwdTU/OtgVFqyFM9IoaKYhIXv/7L0XUUlOL2ElBsq17lEQH
	 UWbr/oimNME5i2pKvw/4onYHqhS92GvohUk+yYb7YXOCW89Y5MYeaJTX10FSvwuKJy1vk
	 nILLlueHh2toFBSlCZkQI6J9fGhD0/xg6dDw9z0j/rS0kBm+FctdycI/iySbZsMfaU6ga
	 49nM29ynG+MBbOP70Lyfr/22aTc+lEJT2fiPswSvmyH3qcLTg6gJZV+uXuKxpVjhO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826809;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=C3Rgttotw4KiBl/61/UrX+aHD2NGx+TEp6+oTlgaVp76QystK0DqRZcCrRbtBlFf/UPx
	 ZmBRcXGkat5UaOucvAWgqPdyNYP+I6J4hYD2ciHGkIxONwrYKVqENvKcqX4WE3xpZV4Sl
	 ga/8w19YvaF3jBnB2S3mYSCVmuPCGAtbl7imBkZNaXrq+5JiFBqD3ZAXyAsYJMOCDVpIw
	 oyATxGU3rnfyhXDf39qJ4dtHRrRzK6wpSrhRGMJXQ2jXn1JXYQIm7oAMN6kJG50lB7JAP
	 Ag86mc5vmBQjhsb3lgxHNx5Rj/CrVBWc2VgxQp7qpJoAqwXqIzuVPxULbCHG89iNvMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YsnMFSQs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ItHfgizj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4DC606A339
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 14:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4DC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YsnMFSQs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ItHfgizj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826808;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=YsnMFSQs68Kb2zX2SR/ph+WtEHIckQRmkv112U2bwghgYRoiORJcgPOLI3N+wjDaZb0Xkh
	37zvSzFNFKK2Hfcthltm5ni/KPA1ZWnMb/CNslt4FCnJSPpuVlZAvNXhplxo4Q8dcOkLbV
	pbzeRL8x16xFvoYF76FLW1frzjRiWME=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-kqZs6PgoPteDEYuZI09cgw-1; Wed, 9 Dec 2026 14:33:25 +0000
X-MC-Unique: kqZs6PgoPteDEYuZI09cgw-1
X-Mimecast-MFC-AGG-ID: kqZs6PgoPteDEYuZI09cgw_1796826804
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b8b0fffdb9so472660a12.2
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 06:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796826804; x=1797431604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=ItHfgizjUgjG1QLsy6GZmFMFvyuNikO1MCpLGJjS+My6L3mWoPIHkkthYfNBSnMIx6
         fXuCItXlAv4KwUNfe96nhLFH5dy2zTYmtKdb1pqND3K9U2ocj8AIq1wyU2/qdEwfpaFZ
         r3NCG1t4yspn+o/xVSMfu6eznBWo645B5cFK2qXrwCJ5PLt4bpyArEYoP3qpGor8vQJ3
         5zdulvKS6JUh6QmebbFxJskOA4ox5HEHxVU0C5x/hVT28mgIxcYRHlGzlJKFhLjw8QXz
         mgmrXnKQP5xwF8aTvWwwvyYFYIZywXfy4s8cU7vePtJqP4WvLek2KE2hd8UeSQpjDFEu
         E9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826804; x=1797431604;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=op3QWpLCEXYJWgIJfBOJusuGOs+WACIiJGWqQX5CWrFy0Wq5m/k55jrPphpnp2u5N+
         Aj8pDapUqF2Nv5a9ctzDYjZA3UV/HyYox3J7iOwTsWXx3UlnuxGyoGYK2+0dEQg9Cqme
         GWYpb1kohUPq4TEtG89A3H/qw6ez4x054mMLKj+z+3tbttOe2PkbReBqOCCIO10whzjA
         pKtlwQxPxpBo1SrRttb0aW7TlcJFqfibh3Bgb06eTElc65YmdMa96CJ7q9ClB9PeCJO/
         mtnOb52xhOX4ax6ts8GuSzH3TZsbe4LVdDUK5oqPk7DH4AYpX9gLbcnyNbPh9pK+uVwF
         divw==
X-Forwarded-Encrypted: i=1; AL+hErHQRN9be9PaKUO6Qw0hINAEk4U5IrN91Ja4HLY2fFSMDAzyZWubbHTjbgOgpCyiU7It2J8hf6mKgikN@vger.kernel.org
X-Gm-Message-State: AB4q+uGrnQkiiBaSaBqhsv7WUiMKeiDvFBJyFOkxKPq+uihHxWD/iI2J
	wjMjdBGepmRNTldOYh/MRFbp0c0GJj4Q4j5vrfZyMkDs1pLsMjCGUpi5NmQ36c1BRJI+/l4AHxW
	FcJM7O6QEVc75iAcOPFBtVUY2VsBBA2ZgUOo++HcAcLOVm6CO/5yKyhRqNzgVT+k=
X-Gm-Gg: AZFdTZc7qa4Aj6td0Q8uYDoRkO2/ELdav4e5LDJSKfyKAg/ecb/Y3Jj0uZsgFTqfEEI
	C+2jSvUvx5iaeTLXJ9uWYwAOOHU6BuI9A9EYh1ifCHOENa58yLUhxOskupqwqXyKGgGujCIPx9Y
	NlOabwQYLy10+QEMPMl+ym4BiL7Vrk/j1n66FdbzZQM9jZ8zxdLs0E+7h/ximErEn+FqV2B4nnK
	2j01SYGyPoD3pULLChrlAL7nMuJaKOuPjZyxXkdrhFY0gJI9S7jZvL21Niug/phCE5AHekzEcp0
	rGy0PWyYuGQ+aG5hVmCOgqv3Cu/Xp5Yazw/yePBrEKjA7b5xAPw04IhwMvBN8+CDUzbAkxhGvgi
	YTIm+XnO8PS9khNjp6j23eqJKigGhsv2oecc55sTZDfQ0brh9d2SPXiJh4Z+amYXKJS+9mIWv/i
	XrjS/XrR3mlrfA1/lFwCDtXALHV+QiviJExpw5Qjy4epZ7l+TVZqcAbVLr2VIqPM15BJcYV/1Cc
	OFjxlWl2yHamf+g7VD+qi9fFbNodeCFE1BS+un3PPCU64J2plvU
X-Received: by 2002:a05:6402:e86:b0:6ba:eb4c:aa6f with SMTP id 4fb4d7f45d1cf-6be65e1a6c1mr1888221a12.10.1796826804507;
        Wed, 09 Dec 2026 06:33:24 -0800 (PST)
X-Received: by 2002:a05:6402:e86:b0:6ba:eb4c:aa6f with SMTP id 4fb4d7f45d1cf-6be65e1a6c1mr1888205a12.10.1796826804166;
        Wed, 09 Dec 2026 06:33:24 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660728sm810774a12.25.2026.12.09.06.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:33:23 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Yiming Zhu <zhuyiming@kuaishou.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph: fix NULL ac->ops dereference and hunting state on auth failure
Date: Wed,  9 Dec 2026 14:33:22 +0000
Message-Id: <20261209143322.2712290-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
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

Acked-by: Alex Markuze <amarkuze@redhat.com>
