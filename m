Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052114;
	b=AzUpA89kJV35FTTTvhvmYL7ZEHUkBymWaFl9cSivoguN0yLYXTLasGy/mG/1m5hs4ur4
	 yOnb/a/c92pMNbq9N/EYo4NOzH7Wlm9L3AqrRc3pI+h2DoBss6hzDZW8veS1NaBCdpEfF
	 kh4tZKlqNMUb34NezGw73Zy3tYWN8tdhKfM0KMD9Lo3h2eM4nY06clT+F87BPKXLWP7+i
	 rrnYw0OI0Rq/PwNHFd1gNJXDpwtVo3Hk8JcOxSMnzTlU6W8g5kUgF0LweXTGTNxDFbtYb
	 RNdMR7YBAmZU4aGgLIK7dWkEIVawjN4LXJnmdp9XN1aXkynk9FPUq7CLGDisWKukyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052114;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
	b=VJHuK7pnUN54hxc+o1zoMUhSyX67nYUFLIRqsgZQesckBK+aZ8+5nkxfpOt2o7XWteUs
	 rayqwk9i9v6/9cyh256GMFEnLqh2IFPtxIg0sOInFsk/VYwxg6YmphxXzvrVyP8Y8dsfv
	 S25kcVC3opL5bhf3g7ostKkT8jlwvFNcdKFGPZAAoApPGSTsjCEdv+l3Lod6IWtJBHOMK
	 Fj+Qih7QCUQGNexujgj9rW+HP3wY0DMqonqhD1zptg7J1criWHqKeMmlpKtjasF5y3CY+
	 Spp5avGU6maO2W2PHeUWTDRtCZY+5WgeTKZzmK2Tl5SVRRFKYdNUgpHrbGFBG1HVutg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V4lJRuY2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Lu9Meflt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E083606A33E
	for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 15:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E083606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V4lJRuY2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Lu9Meflt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796052113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
	b=V4lJRuY2hf7suUdjcaaUMaGMS33c51deEPmnbqg6SgVe67WlfFY6BlsZ4cprakTYnJIuvP
	hDeKHax1BdhCMG7mF9d3VDouYHS0KtVl0fAFZYolkhnVeLukWFkK5rnvA4fAuNWqzUTl0Z
	IFkGLcCK8WRR2MvYTmyk9YHofgp221I=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-8-sRDukSMNC730kf8Tix3w-1; Mon, 30 Nov 2026 15:21:50 +0000
X-MC-Unique: 8-sRDukSMNC730kf8Tix3w-1
X-Mimecast-MFC-AGG-ID: 8-sRDukSMNC730kf8Tix3w_1796052110
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c49df8fe86eso759185266b.2
        for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796052109; x=1796656909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
        b=Lu9MefltAhcSNUm7tysaXdkVXkoQ/E+GCOosFq76AP+tZYcjGRhQloBa2+tTCa5xW/
         lZcBVwJmcAWr79Dc9Ji8Pg/lbKkgmV9Ws++bqQ2im6UTJGjYnO2aOeFZbUeFdZo1hmMb
         qUkgVHmz/hjraYxbkV9DmvzOU3vBU6slc/6EBOtWZfT0zZEf0MX8iN2VnL0NDecXsK1p
         yWT0+72dXqRtopUXDQ7UEmGu1a2SeTKYbMo5cx3TCu+hpl8mo8zRxhUhY0s9u3hv7/Ln
         kTd67tpmNXpje8AcNhuqRqtq/FQ4w9zbqMCxrAUn5+XFru3fXOD5ySs05seNcfPDSaBW
         rvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052109; x=1796656909;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
        b=GhJNLPiSJm0r8yYHKS/Ks1almjf5zlh+TbVknPyNczaTe1VM0W2tn3L05Tok9JwGR8
         IJpV/4VfmBn8XYFvzzqrKIKaaP3aOmtFsvXjHgmjY07LhH/mYuw/iXLq1rPLJIZVqgLs
         TewqQJP3TxBy4Rt7uGKenuCQ/kU9pUdZPrgNFpGPYNpKVvV+ZT0X8zp7bmObbfXWXTQv
         ciceJhMBMvcaIERyFRLem4O5YrZGNDS7By0SK5u/vDFy6w4Rkr2s3XveDd/Wsi5cDYHa
         PXfpQCcwCFeYx5AdqNJxjASGDFMKVIDYBnt3t8XTibu9xGB5qPaB8b7qgmGDpmdociDB
         /6mw==
X-Gm-Message-State: APuU4Z/o9FdGGiFeUDVXcUuLKSpDbEUHcqoRmwwb8GjDD8l9V7EVRG5Z
	Nk46jNiRXsFyFUXd/Yo4AsiLv0tCFgc7y//G5mTnZAv4SlJUfkKNMt1ycBbqFVdT2iEuoegKXEa
	krTxoXnuM1HFCCwsdm2okRYxY/spS89fzFk9b8ybrwb5iuEBdVA4/t5fyKF0NFwA=
X-Gm-Gg: AZFdTZf7OuM3rBjb+1ITtMgSCPFtDbnvHckFF+jWx/mBXzRjhpjh3IhEDebZWi1JwAW
	khvJzplKcQCVUTjmNvO8+y+pisnl1u+i0zu7G+83GwsPpCGXjLIi5Q6nPS9J13I1z4kzmP6N30e
	9x/b5zB4AjjtPyMPskzFx0IBALUkdHbUPuZlGCxyH5QxDk5GMyEUnczhRnwy4c7VJgJqSyeZxVd
	4C46/cHVPfG09e+jDBnhYsBj/MT1I3p4lLl6hJFOclathrMMeXPtWGsmlWAgJq1XFRGzsnedQg7
	ehCXBXFX9UHW+zhfDuFkYa0ZMd2I2Jph6GF2EnM4JTrEOF/L0TO1VXLtMG4q3mWc74AQtGHPpaM
	bp3c/AkBrFOy0Cza+Wz44r5FG6wu7w/Ey6tf1CZsvpJq33EqqJ8sqWbTT4z9tKS7KvLyQcPgXbg
	Oow9n9/wdx1sw54T28sYuzEvStpHRkjo593LpmMQYuLO4kfV9v+Oe/yNkJqaBk8lwqfNRNTplxs
	LhTq/Tz9KBzDydqyFJALjwr9ZKsRoaR2qLHE8uZ0mhhx4Q2ahlQ
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr2600261766b.3.1796052109538;
        Mon, 30 Nov 2026 07:21:49 -0800 (PST)
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr2600254566b.3.1796052108671;
        Mon, 30 Nov 2026 07:21:48 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1161116466b.80.2026.11.30.07.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:21:48 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ceph: add compression_hint mount option
Date: Mon, 30 Nov 2026 15:21:46 +0000
Message-Id: <20261130152146.4170099-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1795399963.6B03A118.004.4jXqGK1FBjz36gl@fangwg01>
References: <1795399963.6B03A118.004.4jXqGK1FBjz36gl@fangwg01>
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

On the classic replicated OSD path, SETALLOCHINT can create an object
before WRITE handles a newer truncate sequence. WRITE then treats the
object as already present and can extend it to the truncate boundary
before writing the data.

For example, after a sparse file is shrunk, an absent object can have a
3 MiB object-local truncate boundary. The code path with the hint can
leave that object at 3 MiB after a 4 KiB direct write at the start of the
object; without the hint, the same write creates a 4 KiB object. The extra
logical bytes count toward the RADOS pool quota, so later CephFS writes
can hit ENOSPC sooner.

Please preserve the missing-object behavior for WRITE’s truncate
handling: the compression hint alone should not make WRITE treat the
object as already present.

Thanks,
Alex
