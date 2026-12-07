Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667959;
	b=gLn0/VVRKF9YEsCtOOD/0Jf2kIpBX/VpW9+0uHOvl7v1fPwrqqXHwHepwDLCcSpODumB
	 /QfFHged+VsGec9TehzVQ2QJYD6GBoOunw8RreWQyG1mPJ1yeOO9gzewGPQ5K5LUS9ZYh
	 BMjyhh2FW1h+2pPTsHzgRAfNSlT3mUxIUFmGavIncLnA3TQBogREcIC3fjY/Apqw/dc1Z
	 rksFrwd9EIPcKZ3jPH7Cw0mJlx3Dp5nz41O5BgZU5oEq68QWFM9Df3q9y/rSLZvdW7ofX
	 ojWd3R9GPjGVdZ1XfzkQC7qljVs1TcsNMRyfJYfec9FPzv9Y+3HBrzv2WOm0+u4WKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667959;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=TOEOGkKwYyooV8LuQXmnUDiSysmIZ0zokAFKUEs0RLcZuPrEUqbs4SxHT5hhjN7hKyW2
	 2iX4ke5d6WdFyII+1vp5KrTfcmGu4qG08rDWZ30h/WiXHNrshnhVr42gpmTcFleOo3mLx
	 v3Frgh0Rcw8TCgZKXqSuuMB5pbnVsxfrYq5EELk78gbfJBLqdc3XKCcoASSaWXfbKz8KV
	 cVtVxmR9NN2uX0UwJS0NAaCXIHZCTxW+qSv6IWzNqPHeDj73H10TrziEI+uwWKoFCxIrT
	 Q6ZkO44MdbKjwEzcjPeECTyBfwTOaOdOsdLK45cmthnoi2R1mk1Z2r/htbGNmb0t4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQQ7FqIh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i3J1tG0g;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5292606A687
	for <ceph-devel@vger.kernel.org>; Mon,  7 Dec 2026 18:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5292606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQQ7FqIh;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i3J1tG0g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796667958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=YQQ7FqIhlENL4w20nKrRPF8rmMMfiRZMoxDBESd3L2z8Gezqft9Yo1HAjXD0iMh26+aEFZ
	p9twdT0txX2XPWWBP6X5Yzl4NABJaPzU1Wkt2n9UUJBouuGD4LVVGkDpZvEjc05KctxEew
	Aqu7sj5QTp6JlLvz1s07/OEFaYvqEhQ=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-217-97WJBsomOnOThK-zL2Dg5A-1; Mon, 7 Dec 2026 18:25:55 +0000
X-MC-Unique: 97WJBsomOnOThK-zL2Dg5A-1
X-Mimecast-MFC-AGG-ID: 97WJBsomOnOThK-zL2Dg5A_1796667955
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so518019885a.2
        for <ceph-devel@vger.kernel.org>; Mon, 07 Dec 2026 10:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796667955; x=1797272755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=i3J1tG0gTHlHoejAZFVFr8Uz+1WRarzOnw7zn1DOrKJVJ2EqUM1Qbt1wTxZOSnVX2U
         lJfcfHfYGNOVWMRpp7LI1N82q4YBlSEkuKfUzCSpw8wHfdX9xj/qozfcOJW6Y8ociOVF
         PT/PS9jUH9o+oATF99iB4HYRjTpxUECvuWIcPcUQhBZHXypXd0HxOad9Z+KaT+xOLG54
         lu+sYOsglj3d4WbxRpDeKZKxSKnEuuEbTgLGIaBz6npcjc92+9oGfLA95Q0Vq5oj4syg
         lEQpc3GAGQtnzjWGpT+2wu7FYiJSPOnZtVnjMu84mHJbeLZ8v9mPAnknqZZQJWMLo5g/
         93uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667955; x=1797272755;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=rYV/xCb7MrPe8XHud644qiTomd0NQ1DD3IYVG3IW2kzjygJt0tM+LfTw8SAlN0t541
         ambppXQR4C3hVrYTq0UluUFIc+yrsCcVxPhkFnqaadozrpPatmArYJQRmljx9ewT5+nI
         VX/rRXy8YC1OiCJ52ieSwPQbOrWb48jfavg1+VUwRe7gBf8ZwgQg80QaMNDALWSEeq1g
         iCq8uBs0SU19sXWiUPTvsJfFtQoPxBG+65H6TxtxCFTmLGNLy/As3evZPFlNbF6plBcZ
         3PACfMiItGJMAvUnNhdey0bGIYZ98gVHBxsRV7PAvcP9Cmc5teLgSX9T1/Xsj1ohzJRO
         BhHg==
X-Forwarded-Encrypted: i=1; AL+hErF6NM8X4/NvWYkwrt8UCtBn5CjWZS28UvNDhCPjjV4gtz2GLKJZgQtOtMwOBVPbCUXGWICLq4qYbCzS@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ndj0bVlLuf2FTbL+GwWA/K/pefdnE0pCj/p4LCdW4bFmx38LO
	Z1leM8lk0uPPrtaaPuTPhobHO2Za1YnZ56RqlMORk2m6U44xsnUCfBvYG8QX4WowPkhSwp8dCZP
	nzBlSsqf0FFWOcPXEsIDdpyPGJPPnIw6l6JafFWn+zDuYrA4MdyijzCzKd/ao1pk=
X-Gm-Gg: AZFdTZfisZbhHCjGmdlRCsJ5Y+TJ6XIVkTQifmSwsow8ZQ179PzJnrB8zJBxP8ZXTk7
	tH4yAGWu/RXn9OVrV5EhHTtEUYgx01B6sv1V0Gx9r41QaSlyKjINlpdrRlVvkByO5Aml7y8+O64
	s8h/TXb7p5A65Oj8PTgwepRZfQYCDoIPbMmgiW6BJ9nTbrrj1LVfUzv1ycqSvokbfiXvAiJvIHX
	mCtJj614B6S42CuyCT88kze3OJCvfC9Jt+9gfUUNyh1giPPKpwRYaNXLQ2m9NecpxfcGXbklk2J
	ftuSOCynNmLIZ9k6k8KP4sZlIz2nwgF946MoASEasgNsjFHiVG9wSUg3QCEZYyY/8fJicHzJ1Dn
	EAXFr1L3OZmOuJ+9B8xssHIAFdGQx5xP0qKeRGbs/XUrvy0P/lVtVVube6S+epWe4RXyafaRF6J
	aP1JYDR9oSWabMUizApY/Sy2d/y5aTRPLflDxKxrN82yqDuZ1rTvVjfA2/3IwR3KkZETy/qzU65
	dxhNKssElXKcdN9IzUJePTxMAeXWwnN7IW91mLZ69W//j+wyaxY
X-Received: by 2002:a05:620a:4443:b0:949:7c8c:54c7 with SMTP id af79cd13be357-94a82f47a64mr1669411685a.72.1796667954951;
        Mon, 07 Dec 2026 10:25:54 -0800 (PST)
X-Received: by 2002:a05:620a:4443:b0:949:7c8c:54c7 with SMTP id af79cd13be357-94a82f47a64mr1669406585a.72.1796667954344;
        Mon, 07 Dec 2026 10:25:54 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c9a8sm990923785a.13.2026.12.07.10.25.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:25:53 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: do not round random read misses out to the stripe unit
Date: Mon,  7 Dec 2026 18:25:50 +0000
Message-Id: <20261207182550.1645317-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201-b4-ceph-random-read-noexpand-v1-1-19f1fa29e125@clyso.com>
References: <20261201-b4-ceph-random-read-noexpand-v1-1-19f1fa29e125@clyso.com>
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
