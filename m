Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829858;
	b=Bhzcifk4Ar33QJOlWNYlRCzxZONy4S2aCiZjybRUhHfNKY5GfnGjm1oYxTGwNMWDzH59
	 gUBHGyrRDifpanpx9CfWxnJZ/F/Y3ERnhH65naOGZuHOKCEsQjWdo6k/SrKjKqEgVf/s/
	 jYkLjCNkLfDt9MuHjfiXk6eGqEx7BO6YE2Pkcl5sVJImAnr3OxxPvTOMcgwjmr5KtbJwX
	 FId4P79u5imLxoczYINPh36FQF/jGhrp85iqGeUo9Vh0MoCReIGxyGmvDQsAtCLEj1UdZ
	 9UwKBgqC6fvJNRYBVIN4jRNwe1MKXrmTSNPSTBMm+LaqcujWBb0eMZH8bwY2JF8FTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829858;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=L1GPmlis5gtOxquHgFAE7PEaQHVGSBqnqpKPm8sioWSUU1RpEuBFFxovLxjBPfpIxT48
	 GsAfFoDyfxpMGyv9ltTNlsz8d5BTTXDbdyD8iBYmHnmrMBbi3ipnsHUhi+4DhxIMp7sRV
	 OW4YOb+TxlZFEuCq6k5as4khgOSEuPswq9RTGFQz80GnWD87vXBNON8DKKZXluEOFYbxt
	 qSzcIkmhfW5UXdCVXK3cm/RCr7f/rqcpp/uxmO7yWcEUNEuUckpNbyxnDULTIudEqiSO3
	 TNXnDKSOQrflPQl8u8ql8WxLTi8BmC3wFwQrGEnkybyWyFgnJXHClZJ9X+L6RnLGwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WIfytvdo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqxJU31L;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2AB606A6B9
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 15:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2AB606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WIfytvdo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqxJU31L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829851;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=WIfytvdoZPAwl5qh9InqEYc2wWdKRWZRwFlviv1ZfZ/BG2Ag3X2plhgtRBU4jqSOVVTRTC
	cz0oRkb6wr3PZe1RtYU1ihvxO/5ETl5GA5OQoKaW+wNqVELJgEpI+KyUFhQwGPDNPqy39F
	wmgRbSpxlwy809tQAydMKGv0RZOMkPg=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-XHl15QIPNrmAhT9MAq5Z5A-1; Wed, 9 Dec 2026 15:24:06 +0000
X-MC-Unique: XHl15QIPNrmAhT9MAq5Z5A-1
X-Mimecast-MFC-AGG-ID: XHl15QIPNrmAhT9MAq5Z5A_1796829845
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c558bf9b24cso73639066b.0
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796829845; x=1797434645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=OqxJU31LY4n02ohCxQz498f8Ijr4XWAsdj74+n3YDfBIjmQQKBNvu4ZHwtoeG7/4Bg
         QSOFFS2Q3oEd0A9XD3ktvWZZBKtaWzTTBS9D7jBpHtVSbpy1BZjyAMJ4HWiLJcwGlc2i
         NuO3/UKgQohtzj1mSAN4NBmsHsWChpuqL9snkkdxIkt2iUBhE58xaqPbL66Cqn/U7eNe
         znk9V1JfuAn71uD389W+g4ytyw6pU3TMQFeNhpcuqkUo4aTAztIrFlpWYzW3kIJAjPIw
         5qngQGbp0WQrWkyR38xpTAer+XBE5CudrurDqwiGOJQtYx0y5zKlDg5VQbJbDPqcFh4q
         TDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829845; x=1797434645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=G3inLjsbFx8j5rC7lnkiPy6KOQ74xSePbKYZ6HDK/+BR1Fexiw2JGeqBUc1WvWWIvp
         JkKsN1cUCkBzJA/HHMU9HgWBiagwGj+on9VQucK3/gRyafYh8g9TLvxvaVrr49BJ4De3
         hiFwUqVX8gnPaxFlQc+/E5feHrjzZeGhezuWug3WxhwEaj8+LzZ8AM3zXewVzBd2Rc3v
         GNYvV76Z7UrXQba0WsRFFbE8vvHRx6/btR7T3gzETCmGEyZE+82HQq2bv7OSIfaqyjrJ
         YyzhQ7Iwum2H90iO5ZHZnLjFYBRo+kulIHOHPqIHJn74Urbs91nOBVRceLhnGxnJhn/n
         tawQ==
X-Forwarded-Encrypted: i=1; AL+hErFsGei7JhXlgsLDt8+QMpfXgDsPAd1N1SvvKc5w8zXdpRugbJ0AmU6rcbjbpaX+LWmrDyZwA5riF5EV@vger.kernel.org
X-Gm-Message-State: APuU4Z8GAqsyNjW7Q9bT7JX62e16HYnqYl6DukkgOvkLLPsCIEUqVm7A
	fOHlfhLScoVBn5A0ZVq0bp2U+IKBxSSdcMnEOig1NLoccS8Dig4lsw1+dDJtIjmbeJs8+8dF/W2
	KNFQx8vyTqIYnXzguXucy7lVh6XUjjthpYuOebwI/8Q7w686A3S3/PCc/745kiiM=
X-Gm-Gg: AZFdTZfe9OFWRy8w0L/lO/a0vRcgS7J0ytdSDdNaGY5mwtpY/jl9DY5PqbtgrrNPjMm
	4WDpfQcyiytL0VkyW2nPYATeU2oxgAIvhbga8CFEWUNKiDzToQjNaPcewHrz5zcH+KsfqzA4y5Z
	sDQ2b8lP4T2F24yE7rEK60gqBmBId0pVEc2TnSGFMpEFSKTGNU42UampCGKQGy3lsLQo9kajU0v
	Xmg2vt+HgNCQMfGFt5HOF0uxEOCo0jqzTUZz5Cg9kbJyVbID7n00gS4jGL0yJez9G8PVngizsIN
	vb//yGNbgiwbzbsddd76ifJ5nza58O3PtKcIOpY3xvbRGn5r1WpJ7sAsW8ejZRkOCqP2X6ZCiD7
	VrWpxTzdYmr1UbWAauh04z4LDFJHVPqQzzjboxUNlakvKpXS1KM//CQFUSEOwU4pNq3OqELHN7G
	uz0W3B8I/X41DlhK/7/uAbr5v0jCiKR4k+EW8EDs1KjW/O+ON36UdUBj4F7j7CxDUEJ7ixDeoEb
	dx218bx5inATxf4AJMijNLb10KgvYTfAJcjPmvRlsLTaSHepboX
X-Received: by 2002:a17:906:1695:b0:c55:5de2:9e47 with SMTP id a640c23a62f3a-c55964883a0mr177172466b.22.1796829845383;
        Wed, 09 Dec 2026 07:24:05 -0800 (PST)
X-Received: by 2002:a17:906:1695:b0:c55:5de2:9e47 with SMTP id a640c23a62f3a-c55964883a0mr177170066b.22.1796829844937;
        Wed, 09 Dec 2026 07:24:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm88135866b.64.2026.12.09.07.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alex Ainscow <aainscow@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Jeff Layton <jlayton@kernel.org>,
	Milind Changire <mchangir@redhat.com>,
	Chris J Arges <carges@cloudflare.com>,
	Andrew DeMaria <ademaria@cloudflare.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/8] libceph: fix receiving a reply that is revoked or finished elsewhere
Date: Wed,  9 Dec 2026 15:24:02 +0000
Message-Id: <20261209152402.2751986-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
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
