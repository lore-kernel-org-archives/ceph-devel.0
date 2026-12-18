Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616881;
	b=X+Se7SbXoAB9vcu5cMerXh1cfFk+xIz1frbO91RsMXg/YcFxO2u1Oaosi+fakR/dY4FL
	 YLZs8JR/4dYYttXNiVcvgNU2k9pMztdTvRt/eypf/Hr22630/L8DVG+Ldf6KRx7zBLG1c
	 yBzkW4BRRFmHMs3XIPLw5Y7qWxgTaNwjumMfRdeEVxIn4BajcpOOqp8BmjIsPB29PFMhU
	 yBdyokw4CSjHLSUTmmMg8Y1CcMozQeMTQol3QsITOGLHWKPKSZdhE+wAtStwHBDWktpug
	 Ov55uWFT3KdqSwlifc3EomsTwtWefIICErUtoCxrmPNVHtW/l85ZJSpCg2pNVF1d5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616881;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
	b=ntZn216S4KVpmbp92w8iX3ztqvKCFcPJP0FkGbPWZtzhSKtT2xDehp/x9xV7dDO6/Viu
	 8c6RBjLDuUDSmyk7NGlYShhVAvwJlOOa0orteK1xsYw6wfmkgHlkUpyRDSoBWiS3A/z76
	 3zUzVgjESijh0ZGR5uL+laGNLDEgwI4Wvmpeg8kfSjxUcc6Pns31mjje8Fuk1BFlyiAqb
	 dgL0kUqDk1YtOPCcvPB+sVamJwSwZvhh3VSK1LWthUV24uvN2arCvngm4WCH9VrWmH1jA
	 qTkwe5zVRTKaYOf3WubPAFQhBA6o06+1H6OVtmakwTkCy/CdG4XEV2e2XHwne0qPHsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eeyYLBDO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ndkz9kyq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08ACE606A331
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 18:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08ACE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eeyYLBDO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ndkz9kyq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
	b=eeyYLBDOa8kiTsHCXfCySNKmkxa/6ZWoRyKcqX4WSToKcc5lfDIeQKIvAyINoBTMEZah9R
	8IqsK6LsMZTzNBB/C8NBdkNLPcyvvUJoVW70J5JMriraOQlh6mf39FDueiusx4R9sJYI8r
	SQQK0SGVpA+2PiHgg6cHB3khnt7kaOo=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-649-HbvOXu66NNKAd6VVgE2kHQ-1; Fri, 18 Dec 2026 18:01:18 +0000
X-MC-Unique: HbvOXu66NNKAd6VVgE2kHQ-1
X-Mimecast-MFC-AGG-ID: HbvOXu66NNKAd6VVgE2kHQ_1797616877
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6c368d49ae7so2427933a12.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 10:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616877; x=1798221677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
        b=ndkz9kyqaFmZGZq8DAVn1c5l5CifchPPLC+iNGvu4ugpa9T6LuWbENlswFQtipzrY2
         07tCvBEGKJEOr5Hkv3H+tFnAbKVBA2J3viNGQv445M0lq1vI0gtok2vGvi20qP7Z0qqL
         kzu1zCuUwTZYJrADdoxPE3KE0Hm1wJm82+hpOWD/bhcfCI5+RKt3P+yhrWgEntBySLj8
         iqyPDwDFTBhnCAI/mXnmX0pCvvwSdcsZRe5OlQQGIXT2UTKZ+Nupw4SvKbk+QGKF3opT
         AWwI9qvKa4MnHyz3IqNpn3y6lFOtqxEFBUO6LTqTcDQfPMGBGCTm1H3WIIF+f2bMqUEe
         wgoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616877; x=1798221677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
        b=X2QoQcnJC0R6eQ6Q8Eoj0TjVskMbYnysNUN9jzoszPjHWotbsP/VfDPw0isxjnocuu
         UgMFRPXdNAlsmS0gksDDsBXIJxqkQtR3TXQZCPZ5s0BDgjZhgvq7gc4RG91Ev9+TCsYH
         /F24OLHoZRUPPORlVUUIKNFNJwdDyKpgNTM/0zF5jrGlK4tGUAggHJ06P/J38cDJe5o9
         bVOzXPmG9bJ4B3C4r2kHoxvxhfTRrrhVYmtYZX0UhcPKVg7/llvQQIukTkJIKXWRhjUj
         qDhD+xBx80jh96rSncmAFtqXSPIsSCS5fZPZha2NHRbv3fqXkBtB9i/nKxUU2SxwNRON
         XMzw==
X-Forwarded-Encrypted: i=1; AL+hErF97aqyA4L3f7V2bh10GrkVDiMO+naycf4JVkkSz7mKqvgMFsWYWsggKxXHozGdaE5AWuoKU6SePpXS@vger.kernel.org
X-Gm-Message-State: AB4q+uEwZuOAZIjFSjdldWqju85/a+BVqx4sAW1feFq9mTJiaNJQASl7
	OT5BiXsUDM48BweGMMY0LY5Vta/0TChGwxHYgc/UDQ6ITKVfnhJ1lV8LhmGimrgkMiJKB+CkfXP
	WHN8fSwcH0orOQRV/RRzUlMr0RlhCPeqDs7sDr/s73q0HkwnMjrYjsz6Xmt+Vvcs=
X-Gm-Gg: AZFdTZckOfdKfx8s71v7bOp9CQYaVj9zIf8PP2GfQO2+32fDES7Wmm9FOPY4iAjutWT
	1sjRrkQADqyAEwgV/yCF9Z9r/dMjUy16Dx2HVHy2OG0QTnOEiX13Os+oZ5XjzhDxARRXwE9hSlA
	p0NDK6Tj9neNgrppqbBEBzElUua/AIc1UIHFAuByAHZOsWMP9dZq33uEyx2UCURLgLnNL8Lepzp
	AIGicCquVo3kR36uHAB/ajcAUOScCmlImS74uXGi4iU6KsiJdwDJV017dwWJVNx+Y/L2BQXLU32
	RTk1/2geMdgve/9Lj6AFFAKp9/ElIA5zT9fqIGaMxnwNmate1eFbb2qdp+lSVISLn9///0mtqAU
	xN38MEXTmSIxquWQsQKQahxjNuVjHO9MRoi6jpy8J5d71hyDNCnP5+TGPjob6eyM4zGnahMuL+l
	J0A7sr7naxWGlBxDqX6eI5Kurxm7hfAzaPbgQcrLJn4zE26rLaoKRiZKSKIb9nu/vbFI7RIPHEX
	u/n86+inY/EhXERVP6VghE15U9ZCx0sI8Lg3GLt3y2uBDToaap8b4pgxKV9z4o=
X-Received: by 2002:a05:6402:4598:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6cb350a6ff7mr3681524a12.37.1797616876859;
        Fri, 18 Dec 2026 10:01:16 -0800 (PST)
X-Received: by 2002:a05:6402:4598:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6cb350a6ff7mr3681353a12.37.1797616873169;
        Fri, 18 Dec 2026 10:01:13 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm4194619a12.21.2026.12.18.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:01:11 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: add "full-force" unmap option
Date: Fri, 18 Dec 2026 18:01:09 +0000
Message-Id: <20261218180109.4048710-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01>
References: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01>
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

Hi Daolong,

On ordinary unmap, ceph_osdc_unwatch() can fail to allocate the request
or its messages before calling linger_cancel(). RBD clears the watch
handle anyway, leaving the linger registered.

Unlike the old workqueue flush, ceph_osdc_wait_notifies_ctx() can return
while a notification is queued but hasn't started. If another mapping
keeps the client alive, that work can still pass linger_begin_notify()
and call rbd_watch_cb() with a freed rbd_device.

Please make ceph_osdc_unwatch() cancel the linger locally and drop the
caller's reference on both allocation failures. Keep the existing
cancellation before waiting for a submitted unwatch so a timeout doesn't
drop the reference twice.

Thanks,
Alex
