Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797231987;
	b=B1lr00IF0jP4+agQ1X1NBvqquSVmUHTEp5XaegtpCKPzDEj/tI04TWh9nw8cd5R4WS/s
	 dbPVCduiZhBQif+IUDIDxT/bBj3i6g0TfqRTp3l1kx1de2/XiK0qh45m6OdpjPQm24LeH
	 5ZN9O9w+uOSytq+iSDKVoZdzzlVm/xCKdruZgLQYatFb05sDopFsGpELuQ0zq6rzjRVwK
	 BnNEOT/n+/Dzo20qF1MSgPNrHSZNqdjW4OI6CZ+Qm/OrZWMXm4zvV3Xjcxp/oo8dUjPa8
	 fBgAe0jpEpJkPC6jY04DLFRGrGOAJRMOQYWCK7NLyRFiQB23eTv7+lxM6Zvxw1R+OLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
	b=Cf6qZPx3HNCDZw2tU98QzZRbc7itiSCeCSzS1N7i/eNK1EGrvkBNvMRPGcEJ+RANVVFC
	 XQNCWRPv5x6Ax3R2uExRlFRARrd9RkZye0gzXqIUgOB8rzZOM6CUM0VkRSRuFKHkxmQ7a
	 YEAJuWyob2UQHLgbA+a0ORps/RRHOEbMPcuEDXl40UnYzjjFXBCxHeWV3fTo8H0nkeVt0
	 u/tbilfhS8J2iWTGPB+imLTO9DdrA3VP4ilxdki9uezrwf4Xd7Ip5l3wDQqDoZZWYfJhG
	 19M+2iPgBEubTXKNQF/1VW4WccE2NyoSnsQ2A3Gu6875OeQ1zkOxVP5STrH4SXyi/5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuWkcIG8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CC9606A32E
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CC9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuWkcIG8
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so1660074a12.2
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:06:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797231986; cv=none;
        d=google.com; s=arc-20260327;
        b=OdozJmwkF7lzQh9d9kNpEn38+W+Kag9LQ8MvPV3WJD+MVumD/mg0ByRpdaLIZa0caC
         dnUXuZxG8tY5KwzP1U/TGJ2YgK1cbdzZ6cObxa5xGOLtGAM9I639ocVbDzckbme+2PDA
         JAyE/90Ty4QHy2GeKCLcqMiJdlsJ9WdUpL5F9pcsQIkW6g4IS8qB+a5kBNDqGBEhtODt
         27k3SaCCDF5JySTpqxpiRZ0nAA0x0aURcdGv4X62COOp/8FS1K3gNsD/whFT7//gBP49
         Dn4OU+bUOSc7MOvM7WRisxcGc3V4knW2cOAdnNz4X+bQLcpP1VftGbpmk8oh7bu9ICF8
         bORA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        fh=BlVYMOLujgiD9VTJT/MqQyyfp6SOY5lkHn14e4fso6k=;
        b=ZnC/Gr4yDZHkIZkLwI1gw5rO1xmZfnjSQzPrkmqmjEcygIxt2hj8zoFwKxIadiKwbh
         YE6BxoWaoQ9MslRVAaMy5h+YMt2xxWXbMPLhuCrn/I9FpTzth9gKd6pRLd/U6d9rq1tM
         k7fQQsALi2gweVewp0m/NmxQFBIy+ukoYMKxcHeLL9+rcS1sun06kaVtJagKJz4i+g9w
         oZOTBRZILxpOOErvIQi3bM1ssDGCcBzP2HXMDp8uDDRu8Xi1TdigqBildfS6Ohu8KT8u
         322AzdaN2T7pd1Uv5M2XxKV35XxL+oV6QpLNJg7+FTkQzIUy+C49FXL/7VAcfZpQGMin
         qzog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231986; x=1797836786; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        b=iuWkcIG8sjAORZ1uM1MG4KGQctqTz2DRzKceq9iQKVvYc4ifgiYvkBoOYFqN+4tOJr
         jW5F6aSeDNa4YH+kqC+/KIOW4C4iWYZEk23ugYaxhPr6ha1rfJkFr3pFr4V1OznUs7jw
         k6ukw8jJmLjCvwMBLdbhWkRODIDI28uBA7/seZs2XtZN1/IPsoXFQVzXCUD+D1HbItu/
         xcEU5zsQ4kl1XLis58xQm+/dEmuub5St5/+jXct3KRLIPCu1nR9YioV/uuHYnH4scZiy
         u5Z/F0/pJDEWJzAk0CFkjZsS95eJF8Bi9+A218/5C+518n8XQxmxp3T5vDPfJTA5QNX9
         jsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231986; x=1797836786;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        b=qmKAdADYD3YRDrTaM8zmcrbQr7Cs2HV071G7K8AwKQOnhXur5L/PA/3CgdR4/V5tNR
         pkaHXupDH93YeYJpON1k7EjPtEqBzduD7XF6LV0Txd4N210g0hUal6hZTAzm1ZiQ0zdt
         gx7weU4tHuELjL8UlwkCkuud3wHhqPJ9WxaS3+FsW6U54P02QwmIJZ3yApzb8Dg+AVDo
         l74y9JDE3DPlSS5KQYiWqQwCdH7G61t4GJK+q+yThjxuITk4hcsaNCBfWCYL0f8oM5W5
         f9jgUFiUM7nd02To/DRSJYxAgUJZZADQtkmTX5BMOonDlbinaUzNs2biSxwgYe7xtBf3
         FpxA==
X-Forwarded-Encrypted: i=1; AL+hErGeS/lBZvMQA8Mp8Yv7sLk21q+WloVDjQ1V+xEQYLeIXCrOAbB1pK1OgU4Hwg/J1Q5Qjks3GsT23fcu@vger.kernel.org
X-Gm-Message-State: AB4q+uF8CUQiVlBDhCqWt+Pp2nyjTGjs9mqwObKz/R00W/vZfHGAzluF
	T3IO++3qhceWwKlWNPl61Scmt53Io5KCBIropXVO4f2BY8ucU+gxwCjRlpBBgSVpdamBouUM53H
	BuFKSoFml9zYlg9TdpC0hwhV9FZ2dzew=
X-Gm-Gg: AZFdTZf826pw7vrmAxf2oJgte4Ws5/PT128Q8iIwF4kjSZamLXJrX+F6gyv4+d4Z8FO
	11BRMnfIgOHg9OhdHx5wv7MZTl/m8spFsK749lFSGPod/tK8RFR+/+LmcdonKlNWtHTaoNciSe7
	EgjYt43DI4sY0bCxnfNVhbVHj0QOwcJjBmT5dXzTAztlKKDfdqNZAQ2INSazwQvjEzL0iayONd5
	Hh+T3F6g8mf7YV4j3Kx+0I1hje9fCbufKcbKjemFNEBH+t5pU1cDIyUqP3P4dd0q+RxT7oXB0q9
	pI2ZKHgP8ISPgonoU7otnZSnCtsRJb1eq+Imeba4bz5I4Bpi2J8xdFzubmRCPe+3ZLlPobQa6Xe
	dlsTCQDZbxlAIyfSE6G/PP7NYMMotuBlea7YT
X-Received: by 2002:a05:6402:c714:20b0:6c4:faf0:111c with SMTP id
 4fb4d7f45d1cf-6c4faf01372mr950832a12.25.1797231985573; Sun, 13 Dec 2026
 23:06:25 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com> <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
In-Reply-To: <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Mon, 14 Dec 2026 14:06:13 +0700
X-Gm-Features: Aa3M54o1e9-TE_jw24NgXK8A6SMf2iTsuKgzO-Fm3LLKwMQplGBBCCUJgkmtI2U
Message-ID: <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 07:19:22 +0100, Xiubo Li wrote:
> So what reaches user space is mostly a kernel pointer; it may be
> worth saying so in the changelog.

Thanks for testing. That should be in the changelog, and since the code
wouldn't change, it can be added when applying. I'll send a v3 with
that sentence and your tags only if you want one.

Anh
