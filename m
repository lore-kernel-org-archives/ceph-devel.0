Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233422;
	b=lYENFL7rJ3WZISW7MH175+0bXwqwlGw/vxf+HnxFvtYs+BCzaU3/YnSJTRWzr4OAchPF
	 x78ygLybj79kBOPXQeoEGAkKQDnu2M7Z08hIq3e/2MIrhWPz8MRasCchvk+6pc9Y/Eir/
	 rYKqF4EeueHQUbGIXVF3FwfMs1L2QVC3ujHuwZjBhGZkkXsqUijx1b7dzKrR+WSOtchq8
	 T6onvL6wlgBuJ7OvpE09IgEzbThvqs3ndEnUkleWrY9fDl7413Ms7fMFh6hPD+mWrk/yS
	 yNbDoJnpXcAVtJ/onuEipGS8xGZnHSlC3oVNlDXAd/ES9M9ZF026Xy/kjz0FszxrTvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
	b=pOow8af6CfGw5X2eEVgoSMPLOgTwhDwzH23bBO31XQuXltUq5UWBWxu8WOZi2TpkBAFQ
	 07q7KRzHr3O+58pKm07K8ElmdmCr5Nbe21CyycF/0L6R7mnbLSEbBnIhkyrlbI6sBmVyi
	 Ta0BvK+owOwlOSVCSLgcnrut7+7OfOpHbrZ7LA+NYROukVoBJ+TgNhfzoCo7QLRJ4q06+
	 KbI+d93Z2oOpj6lQiU/SxMpa7BTK4HCfp0/ooJjhTsXRAc+OHazXSFijCPH0mbhOrWxZy
	 m79c4eAvwwfZS6rrGnYVo185e26Tq5wX1cFrA2UJji5Nw4F8hroKUPwYCB8Lb7oO2xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="MczlOZr/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF7F606BD0F
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF7F606BD0F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MczlOZr/
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso329300266b.3
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:30:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797233419; cv=none;
        d=google.com; s=arc-20260327;
        b=C6E8gtWhQLv9gFOulWh9QDk1MtpEX1cm/7lf8ubR8mpQmkoXPL1DAywhbcPBcmhumf
         VfJxFmWD6vVFakCtf0nBr71NuUXKvvxHwLp4osnGEGyrLUS23X//kWfRzyQp1oyxsO5D
         U4ayXtLrzyLkUcZZakOPqej5WppSo/nHnowrFBnoGpIr0A9OA4A2TTBM+Z7HzaqH84uH
         5H/7OKazhsUvy+7m5aIIGHKBWAlRfxL3aQjt8nYuXfZzujpfRq9sOmEifECeGYk+bYDS
         MVkNp0jQHGDUUqQbPLPxxsTnL+iqXekDSwiCx/sibv49U4Z7eDE7LIgP/A+4bVxdDYaq
         IrzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        fh=rjjYMJGGcXmB6BQWPYR986g57p+qlMo5m/TkM2hk9Rs=;
        b=kJfeQwE5+TBxeYluS+5xTdKx0aqWPbFMJR/9Giu7JZ4xJ7k5xWXSLC1gNMBsC6C1qo
         fP+zgSk2NLxPBBzB/R0NR9OucyHzI9/LTu0A9FqLBpAJKkm7VZgKNdJ7Ej9ZakQ4v8r7
         RGwiM9WUUcq5b3yc24nYnum1Wh0q2e4c7OPicD4WPFgClzU84fRoULVrFpp7bitfFvW7
         FaAXaGUq8OIaUOxzKZ7Vo0GpSlaEqZr6YTM3VspivMpxnAoxf6alzHdJ9NkbxvFREYYy
         XjahGoE3xeaydckjzSCdGCh87K7GGJxFQ4+8zguM3pWGyvyCZ2s63aR1+gTmqUmxQWEZ
         PyYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797233419; x=1797838219; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        b=MczlOZr/wRYTRo1M+vMkN8//oy7AdmjJiz8zOT5LO4Lm2qfHTKXbqpHdwNSXf/To42
         +2U1/5rGgP0vcafYCwtZECulLyzzlzISjQoIfqJ37MQBXWTJH73gnHcJ/t4IVFrbeapj
         Gw0Ie/EvN9lwbmrcYKfW3mtbgz1Y99MifpaFwIfyDDffCiVZKD+b3pZ/hS+wVrErccKL
         k4FFBXS7ajEk6glkiQkv/cutIU6zchSSjk6Z8BFwvDOttL5ps3l0QHnd5kXpYvuegmFT
         tlQKUmgszQneP9a8Z7OU7n/10FGmhkvkS74DmJrGKQrtJuFr0woTaT2jlf/VwvLLXJBQ
         V23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233419; x=1797838219;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        b=LYK6IDCUZCk0QaKoJI2eleoQZaZMQVbkHwWwkdnMAq8hgXpmyI0BaB3Sy/Y6NN4WYw
         ETqH3+q4sAyESeG2Wsc8fURXN+n1C3+WKB99elbDP1Dy4s5kjEdDyhgdTUTUT2Eq32S9
         glfJcPrTqN1GXiJQQavF5WBS8G9HHBfJVRxsPWdvLWJTmfeL5bm+PbGhv5jbNXHmZlmb
         ZZJWnIL+XqQa78HpnTBDaVO1xwgFrQM+4WBLv50wguVEg8cpFw5UH8dSacXyWruQSKCA
         lE9jkRtKQSbLptuPCB6VOqUopuijNt5FTVXGlUFu4MErseqXqARC+1KeppQz1vohB6/0
         K3BA==
X-Forwarded-Encrypted: i=1; AL+hErH2MDisRp1RxkUw3wXRwA1W1HAc3pLOanNmym5NuAU1lrYTtep3BMd9c4BMqcL5oV+vB5O9P6ALyZAS@vger.kernel.org
X-Gm-Message-State: APuU4Z/WKeeYwcWWsJW+aLQ7hdIwzjecxUDKY8WXv/0QIezPw33zydRe
	q6iskuV+rZS8kW6aYKEXvuy5Gml3y8vEnafZUadeihc9pnYsGJHvEW1MfuXuqtWOsN9CYnx3qgB
	mgE4ria1wRnbBf6HynSljjur55a0fwvtpq4dG3lFZBMZBfiQDDl8EH0WcQw==
X-Gm-Gg: AZFdTZcRJMR03/aR+fjXaKNbjMzWaNscTh/3l1TcxCR6ERXpKWhZz/ZN3TQZ0GN/3I1
	1+xfRzxZGdXtGAMnuLRjhs+R/dF9hoRrIVyPyMj/teuD4K0qRyFxx14NN2TlAMIHmSuA4bS/ZWA
	/E0YEKw5TikRO0HmHHvw43vf6Anlpd/3mk1PGHNSybYz1WaQiObOCIvis7fVjW83bV0UddT0GMI
	NXq/X/6dG6AQyFif58wCIFmNEg63xhHT/jt4ymrE8ZSFFaawyCO9oHMPU/lWc2atox2QO0mccNm
	EMEAdWMqvJfNueWjK5UZAb5nqgkggaUy21ieny7Kmuf/B0RnFziQRO2dNMJOk5BBTg0w66pK5O4
	eyHMC4mWLCCcEPjWJw532BnFP2IAqyc76P6dFtp2XNEo8YtHGuY2YOx74kKoUPgdCagQ1h9bJ+3
	R4HPqFzlBDYLKGpilDDydpT4gq07w=
X-Received: by 2002:a17:907:3e8b:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c55f39b6db1mr288343266b.40.1797233419580; Sun, 13 Dec 2026
 23:30:19 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
 <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com> <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
In-Reply-To: <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 08:30:07 +0100
X-Gm-Features: Aa3M54rtJDO8_gm1HmDPqzHJiMh0pzekpc7DLCu3QBfk3RJQbLLXYh7ulQbRans
Message-ID: <CAOJNxR+ruQa-H4WVY_sXVHgrfhyhj0XN3Oq9Q_bdzmjKZxuPAw@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

You can wait for Alex's update on this and then do it together then.

Thanks
- Xiubo

On Mon, 14 Dec 2026 at 08:06, Anh Nguyen Hoang <anhnh.4work@gmail.com> wrote:
>
> On Mon, 14 Dec 2026 07:19:22 +0100, Xiubo Li wrote:
> > So what reaches user space is mostly a kernel pointer; it may be
> > worth saying so in the changelog.
>
> Thanks for testing. That should be in the changelog, and since the code
> wouldn't change, it can be added when applying. I'll send a v3 with
> that sentence and your tags only if you want one.
>
> Anh
