Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476141;
	b=w2iokcQxg86JD3m7SBX2OxRiSLqK8NiFIDAlwFWv1NSxzC3jUn97VOi7D7kw+sg9CYr1
	 fMPcNJsfpJvvEyFflupro4xcfzwVLeZEQjIfFIrq077QwkRsplvJCdXZYHfVBvTqqTScA
	 FG21rH0ikbuBv+HLBTFKyzJN95VbG46CVvD6Y+LuOLZCWlOv9/UN+19MvpAO3Pzitak/U
	 dDtNk7epHpGPo+tCQjP4YKeHmHSx+Ot+mW5CLV01JGLMEXBnAO+AKZvv3I8U0YGLTKkRh
	 wmFHvBBJU5OqwYleeU0cgHocWPWgZ4pWDSmBW2gTj9EI38pWWCzKlgwnB8rHc5tCipw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
	b=YW2djNe5Jsxcf9vKmbX7Bf++EijqMrvPEbB3knqI9U8w+ElO2qW3jtHgTbPbwGboSCv4
	 b214uxaG2jgXxiqjGcDNIvEaXCpj8KITW1m4bAtC6cQvvI0LKShSS57m1S9WqmoaBF917
	 9ybaxErtseLCj6Im4z3IPdr1w6/WRMKFNpoY89oXN7MGU3lErrZZ2IKVcpBNneN+hdbYN
	 IqnTtzArh5kLKzcRZ+yQ0HVot+Yy9OcI3TN78COmmELTz+eNYWlZjnF6bly8rQHFYPp0l
	 R/VRPZ3aT0Z/XA5PFLnuE4U6pbpcqKqJ6+DY0mlHQd4tl2+F3Gb8501LgULYCoJN7tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px0vNEIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E873606A334
	for <ceph-devel@vger.kernel.org>; Sat,  5 Dec 2026 13:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E873606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px0vNEIE
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67583c777abso2028479d50.1
        for <ceph-devel@vger.kernel.org>; Sat, 05 Dec 2026 05:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476140; cv=none;
        d=google.com; s=arc-20260327;
        b=rVRWY2E66u4R0CRKMQREeztzw6gXmsegxPa8/oOEdftNYrOSCMUlxj++HEq9/QCUku
         LlV3Qx1G3xYZEtNi+otiyyMEqmJv3TSxtnBU+G8hmd0EdJr3dD+S6Waz7LheWw6yBp5W
         TTL2RZosFRhgbhumw77ccZiWp8Nx7oZxuuhpk3pkQE60k6/wdxFx2q8Xpg+Oo8Aw2LtT
         TRxhgUyS3laFMbwgxJkMpoc0v4tOkOrjsNOlcGEAlEYAHiVfeYeeci+wx8AvbavJdSwL
         GRKRFGrkwprOymOQVn21sn3f9oRMC6lalM7Qpf5RfBbkTsYWWNaSNE3+ZYQY2WNlmt5C
         zNlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        fh=Ddb9CJTpL1SvfJyyJHb9WC0uw7RIwY4UjVXerML961A=;
        b=Usi+V+71g3vKJrKOOneWVr8U8hZcVepu/4u5LRrk/tDE/01QOJk28x05DPxi5KH+uy
         EMTi04o9PrX0zrsg72QR/l4Oz6ANdfDqCjV6R9E7wTextw9C4i8pbn2Oz+CNpY4Zq9Mx
         cWZoceiOmCE4glIM9U5IkCe3SipTginKXOhUdyEHmpLMwUGedr/c4Zw3LxOLCQg4CMtl
         9q+mdpW8OyH/O6KAqL1a75Kf4Lo/E5M236ggITArweDKyirKvg6IrMsh3ND5DM8Y49yq
         d2ijAcadb5bNIbj/tuNFgPsh8zhn9bMfOWqKpO59apiFDiM835HK9Eg40Jnh2sNddojK
         gaCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476140; x=1797080940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        b=px0vNEIEyQqss1RwBAZ15vFLqwN2jD79pA6JYXYaZeEToCd8BcFwOEoHDxoXzmWJFk
         QaVNsMS8i12YAZYPLmAQdLlVdiAPFNqk5qwTIXXOoQiXehII5U4IRXUhY3IUK2GcQg29
         CqriZQDxXAP5F/b5L09atjy4VM3r1FRqcq92cI+KQlFaUpETCISj7ADOyEEI9KOSM7ww
         UuxDvVbdpQ+UY/uQKNbDj/A2t8pYiHd7a2TPYfM7BMSdH1z1CLZpOIIqRyzQ+PGGciZR
         JgoiSRRe4K2dFwj6U9ntvLRuMES+w5TpcQJvaU9U9nS/630jEC+yvCSAc6XysF+gfpSR
         D9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476140; x=1797080940;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        b=ivAlF+ueDpxouLP8goy2YL3kg8TzAGuJ9rRHQl8wAzi2RR7cZHbXkMwS2AvtXnZPmG
         LkMZudddRM1OLwnjRqB+n1Riv7p7CqPNGJcOqJzAA1VA9HHL62fR6jc/EJv0i+kcKqa3
         I3mT6UZI2zab45dGKs5/VXrdnSeC5EawXc+JHmr2emKWKvzl87a/Vzq46qNIFuyUuKyK
         2GKvH3WK8VVoLeQ2pP8BECl/ZfC1lgGxrBgKL2V9aS9kNKiP1y9MofewIfy0VcddJA4O
         c0tZI9S8bgLdc2O/zhftBtv2JzqtZptH+vnkauXsQhXVr5iLQL3YEDXtbuRkNaUMYijr
         OvpA==
X-Forwarded-Encrypted: i=1; AL+hErFKwPBcUKX2En+WyS8n+qWjKjR31QejcQgkYbuAJiYbv0VMUIyiVwi5eQdrvhqLEsc0b29qtQFORbd2@vger.kernel.org
X-Gm-Message-State: AB4q+uFyDSg7oB5k90qk6nzWr16yznjYWcIq7bYlyskmewpNwQoj5hu9
	QJ/sQubQOV+AqCuTZOrnEHizafpPNN0DFBPHTcp7RZJrgj4YHzexsJeFyepZFHA5qYWJZcz+PAa
	2xSctUWrEzMauMnH07TeP3KJc/C+WQvY=
X-Gm-Gg: AZFdTZfRUpNfy/f/PM1GtD2ml/b36r/jNnxnUanfrCdEPnvS0nDrkW2LCCaaPK44aXW
	JX0vD1aM/gwli31AP5Ls8sof89XV95uGfpH3hRTCR62L45xgyryurnamNFw7sxW7wR1dqRmO4lm
	f8kPc1yrqdkcSRa8u8DCa5/vgt6JPTqd/necKj/17X+KqKSr5ryvOFxbVTCu7rmLNRZRcFRUSAc
	rAEJ7VYgmX4CsohiyW6zwZDa65oP6Zo5kWW6Nb3jCUzCYR09e60k8GkekRtHYRuxhCn7iKwx4oD
	8L+GE9VKt2/v8i8Rem9I2XFRKlA1JzgDptINefl88FFK5qbixtv+iZ17PkyumhCATwCH13NMndw
	EVjnqClUcASLnu952ln03W7ip8Ahp6aLqyXHDsF/x/afxJw6DP8g4tmNDFKh3oBuX+w==
X-Received: by 2002:a05:690e:4813:b0:67e:a188:101a with SMTP id
 956f58d0204a3-67ece08751dmr2546322d50.54.1796476140299; Sat, 05 Dec 2026
 05:09:00 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
 <179633199559.40644.16064698474384532671@jamessawyer.co.uk> <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
In-Reply-To: <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
From: Michael Bommarito <michael.bommarito@gmail.com>
Date: Sat, 5 Dec 2026 08:08:48 -0500
X-Gm-Features: Aa3M54rOsC1YdskKJz3iSZDyUbTWEJe3a1kqKJVvuo9GXFjcbrVcuSK0NktVBoE
Message-ID: <CAJJ9bXz-TWbBu2jFgneSb0VuHS1CsfyNJXG4JH_7nGHB7N25Zw@mail.gmail.com>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in ceph_handle_snap()
To: James Sawyer <jamessawyer@outlook.com>
Cc: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com" <slava@dubeyko.com>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

> IIRC, the question is mostly about what Slava wants to do.  You're
> welcome to submit and take the bug, I submitted enough already this
> year :)

Upon reply, I see that Slava's IBM address is now deadlettered.  So
maybe the question for Slava is whether someone else at IBM should
answer.

Thanks,
Mike
