Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834889;
	b=2cdKrjgcvy0YNldOz5V80qw0sZzaq0DepI6axchsJ5aZltsLvx1D8tXDVyrU+KRfvG2U
	 9eOmkii1hsnrVite7alpIHDZZ7keibjVdsorJktk3OlU/orq411RUcUMr0fUIxQKki1NU
	 i8s/NmjKYOmezGaY0gzITzNemiG0Qg+qgXYdiSi+88DqQhYPeFEa9BP55Td6iBCxhkQ7O
	 UsufPc599wpWT5wAhvMcJojP0wL+Wnsk4ivvOKKIanUEYaJDAp5vVpv+PQghRuH1mLkpC
	 dmvvzd1j+4dh0NjImenCDkro+FyNNNlsTIPVhSRkkJjTpVpRYTDFnru/asryolU776g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834889;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=dK5vSKzJ8Td/fpz3qR/MIhRBjf8rcH7wtIjfCf8D0j9N+xh3z9Yj6tPqm1vQKL4Hg6Xz
	 R4td8pXMKf06d5sytlJ9muucpwKmVwy01wwbeacbjVeGzJlilp/C787YHjeQQgO19xrq6
	 g5KF8mwXQaxgdz2xzUDkcTSk6T9mFixXTxZXVqff77tWfQ7zvtVL2KYEyuWM6gVIpOHbR
	 aSc3zaYVcrm3NCoKzTEG/aN6EZoTycw6BzdbFJ650+SEw/BP3EVviN3sb3Um97MQFBEKW
	 TlY7h8fqLi6U5fnY+aKkEKLzJKjE/EQ6KZzxFLfxK7PwcIEsWd6yKGualNXUueA+Ufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAEoeGJ5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rtrxL2jj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEA7606A33E
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CEA7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAEoeGJ5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rtrxL2jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=VAEoeGJ5uQihwUHKv5ctXUaXYTxySQy9RZnCNfngJYRf5pcyVE9noNXz2FepBr/s5I+eLw
	bxSks4RX3Uuhcu/zQHg8D94++0USNsrOJsq6ZRRTKOsLaThGWF9gDm3mUrF2mLSHNUbT1V
	In5LqHpec9+LR313rEPcPLSlIvqETR4=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-440-xh3Mbgz4O3KpnBRzSUa-9g-1; Wed, 9 Dec 2026 16:48:05 +0000
X-MC-Unique: xh3Mbgz4O3KpnBRzSUa-9g-1
X-Mimecast-MFC-AGG-ID: xh3Mbgz4O3KpnBRzSUa-9g_1796834885
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso190649085a.3
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 08:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796834885; x=1797439685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=rtrxL2jjl2OyMgTkzCoKUpS9AgEA7NkPz9Jb+5+UVFBn6fpGatEkGZxZmeStKvjvpl
         e5RQRHBuCWEk97HgoZEeRW3DwFnJQUztjMcaVZhDI8GbGBmlO4hBD1BVqqsJe8MpeLmi
         BkaYFGW3UeU9PCyEEHB5+DeYwYO3vdd52bZmjzSbwsEXQzh9Vrvca1dGiJ5tcpf7EVc2
         vuX5Fspu+1ERe4iVTS5AYNPaPE/n/Ha6Uhvi0Y9HDcPzm74W4UJ6X/H/S3tg2wyGHr46
         bRJtd52j1qlrkJR+DlIgsyVyGy2pw0TkOzXO5DMO73yr2sY8gbq5JEZjvdcNoZ+yP1gs
         fCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834885; x=1797439685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=RjmwC7lk6QqcteQxXV9IGuG5SBSXnRsCM94AkAn3WELaj9PKhrndT6/DDo5B5BoTqM
         tBHrsfzpzPmlWX5Rh8GC2uOdTFouSxtEaAnZ05uZjKI5aFfXjsRJw68Z5O7xJlW9mmrB
         4bMaL1EE39H6o+QvUxXKEaIfOzb829xodELK2BniK0yTz01e3RfypNfHq7diYp9PNJge
         nDsGW+0RaA4mZDpNxMMM+3Y+1wqTJsOPAhoc5qfzD4XuLZldPgCYpqT2s5afAU6Vin7X
         0DDLG/KLce2iumo/a1EiQGnS+nW56w4NoXwjiM7F6tDNJxvqpawkKxBN1H/y/m0KjkiQ
         Z8Vw==
X-Forwarded-Encrypted: i=1; AL+hErF+65DiqgAJE23s090J2Ao2BpKVGOmSIoGc8l9t/IP7FeOjdJmoCPc06neeGumxlHeHj5rZ2T58GJHi@vger.kernel.org
X-Gm-Message-State: APuU4Z8mIsDcx+GZPhPyW80rvSAYmIIUyN4XoScBx2S1PDeREJZ8RgaQ
	3rBTdIVD0AfDXUAZq3aSyHJTB3v1DEmL8x8Ikoo3u64oiX3H/6Djwv+8CCzzKr2pouQNccl9Ltv
	WGmRDYtgYnQHschfADka5j8UY00nikcXLjN2AKhR2Lp5CfzvgnIBa2otZe5xGmPM=
X-Gm-Gg: AZFdTZe+3qea7l+2nK/AuqyJ8tQ/SOIbRQqq7I0I/fHjfHnSzGyOQteahZahzpbFCC/
	ZEDvjFbYxhadtJVBKRpPbQW2dxCgKqrLhE9AYuEO/dZRmRiVWd7Z9JouUVpRR91ftLzhN5LT5j7
	dxAJeR9kKnG20MbEbnC7cRjG84u+ZrB+weZwuMQ9s1LslLn6VYlBYsqF0oiDpPL9Aen/4bzcROu
	L7lVjJwEWkKRo8aev36F+Ktd6amggN2bcr51aXh8FFPmycSDePsrgEabNyBz4s6BggGRTpakf7R
	V3PaC9zfLT5MS44YJyDzLrPMLCQneTDCFFzjY4tPpff+G5rInlgan8Xjy5sD5NE7WJlQHm3t99L
	hPde7prh29a0hnSAtRo93PM2IaMD5pxmdCmDVsKeY60TcXU88eAgaU4iA8aL5oGxu2Cy0Oa6iiD
	4KaZbI+fX0f8GVNGwdu++PYDJsvhJ9fCh0WlUT5sR68eICPdGZRg2qhFjuaPEYsJCXAwIppzOxy
	sZTsboifoYH0ngF8JofkKMTo3hENyysNfv9/bF81mOWuyg+T3NB
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr540445385a.62.1796834885082;
        Wed, 09 Dec 2026 08:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr540439285a.62.1796834884562;
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebecesm219439385a.13.2026.12.09.08.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] ceph: add compression_hint mount option
Date: Wed,  9 Dec 2026 16:48:00 +0000
Message-Id: <20261209164800.2765796-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
References: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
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
