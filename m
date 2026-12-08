Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705896;
	b=Bk4WcDXhXmjFOGuSPf/jZNZnyf1Q2/mRA1z3dCiaZW6jJI+cWak3Xc9W3yfgNs8CdSm4
	 8F5rAqrLgleDM5ZngIuEY/yC6c1f90S8Q2q00FVYoEFAGW8oQaBCkSi40PmHW8/bTBq5j
	 I85UYx2ZlA6SAQU34D/+p+0Tx9S5U+MVJ0Cv5EWohL8T8RkJB+IBoOR4XDxZdDdGzj604
	 I0UovMKTMlMxTs0I3ddY0ONgn6OygSUOtAvFJaYbe665gJ9emaY33VZAYCqNWw6mh+EvX
	 ZUvyvUP4k3kFmjc6c564HAuPrcrn66c1t+QCayzL9grIvK06PiWQCiieo6gP8HBQeGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
	b=zjGqHxj8zvnCOmkTgc/sONv+cKKlmklIWk+waV/Rlr4YVpbaoRqd+WmSdzZD2KfK+rmS
	 shhjOEPXgFIxf152bNpJy6wlXkdTvE6VP+QkGS8m5fU3QEhdtgkWvFBcZkHOf3M0eMv5g
	 lzOelCqwBWbD9t/QOC/hr+6QPh0zhdBaI4Gj2hzNiBF2q1qaF8bMS1YgJnrFOVGturjmj
	 OCizMxoCkLRT1yXA6lZZzWH7vv9hxvacO6nleqR3xG198s/aS0OEDYxrH4j4RjsvslJfO
	 0/KMZJPlMhNAa8RDR8u92I3o8NOhr8/+AaP0p23gv7VyuWGjh/4k2awJpE6Sb8lGcoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Eg0sAAQH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A27606A32F
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 04:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Eg0sAAQH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5572d0ab22so107978666b.0
        for <ceph-devel@vger.kernel.org>; Mon, 07 Dec 2026 20:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796705893; cv=none;
        d=google.com; s=arc-20260327;
        b=pyR4OrHLFw1bg03LnSB9aYImLXouC4wr9a3j7bcwRV4x4+PYIFK601nLuDY5rYZ/VL
         d0l4p25L3X01ywxLeR+S9BisaLQglftvaan88JsrkqAgMxuJKzBxueIuugaYIQ68fW2j
         eLHBgC4VaDYmkMCTlUBh5EhM5TR2gHzMn+NkhfC8lQhIPu86bbeVlXPLUy4RV4bgvCxk
         UPCX1OxXIMRM4Suf/duAV6g+q1/PHYPAXG2SMz4IrNY56Yk2Di+3gmoO63BVMcfs6JJo
         2csx+HGIYL7l+tGxCs1HBjBqA5kRTNfBJcgk/7WpQ03X7ZVIHpmTOlb0OQ/orpZbzitG
         TrPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        fh=cVZkR9YXHEXPvmeaqoNeYJ3PEZ7HMaL0SCfW0TnbU90=;
        b=Eti9qe4od86VPA5Sj8LCR9XlzgV48QSRmi+TwHkiHdYslLzXX4CQKNzVidRlrybeHB
         dkpj2C23Y5Zb18O2D7iVxtWMJVGTv19b6kewzKrkVGb5DIrrzZNjPIFU6zviZ2wE8Vgp
         B4q2O2ZTxth1IMhq7nYVO3AMF01ZIfwufnVeCR5oncGtWBT2SccBEq4cp2okomF59MHU
         yK7m436o/HpyUpohjwclBSGkcFJgZ0Yt+Pk2p/tUf8l3v5Sm+4hPgL61ZQ0t7ANYNEOm
         AaZmIKtkB42VYsYKSgKl+tQpj7CThFZu9vmmKDGOu7DAehOaGo7Cpox5B4Jtg6hzm+2v
         +EDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796705893; x=1797310693; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        b=Eg0sAAQHgHQG2TXI7jjTfI7uajiW1dog+7AZjhJeWjzrVM2VZ52l8AskHTLo4OIoxS
         YhFWkW6+F8294F2tsq8+ju/RQUtg+KA60ri4UyuR5LGOx0euDDPSdwrNUc6UuiAz6+7t
         IFdwJJ54weVewA15/TDAGYLzLQrwgNgub0QOJHsaM3jKkPp/UM1GRWdr81ZTEHbWh28l
         f82o/Vj2mZVChlo+frJu5iEYz0bGBdKxwpd2Ly86LTWWUVS7g8TmruF0FANkBQXjTjl3
         sHL1ajDYgUl0XVMSX5Mc5hPRcCbqpZxMMju74tv0o5qwlm29mTs4F6z8Rl8rgBt4q4XL
         Gwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705893; x=1797310693;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        b=tBf9kHWxhtlRJkPS51y7+7ugo3fZbATqUO1wugnjgBmiPWdHsXoLqhySrJBqJqtOxV
         92uIUnOLfOtjsqAVEfEOnvW8sl8z9MLf1hx+kdaJKS9zymhQoJPz+aFKdQ0PJ2i9dR6J
         Z5SGhzeImaA8D5pdfR3pDnj2THyiuIGJQenGqzeK+CcnVjZPPzd7xFpQL0R9+EYjgn8s
         fr61IQu90Fokn1VN87O7hXJwmag8RT4/H3pjG8wl0qxlsP8l6OWKS0SoOnl5zS/IgcP7
         OU7jiPvbn7sxMtBNF53bFMlivJKdk3z61TLBuWXA4B+jC9IdJi9BDxLRsulATW+H5J66
         3kgQ==
X-Forwarded-Encrypted: i=1; AL+hErHLCJsmp5VzMESdb1zP7a8ElVnOdYv/cr/TE3u2fPxFXR+Ez25/+xWf2nEKupIdIq3k919mMkr8rDu4@vger.kernel.org
X-Gm-Message-State: APuU4Z/pzn6112sjFXELqkUEROV7TJUqvxhXqg7NKelRwKGyjvvsojm4
	N+QiXJgE23cyxirpbsA0V6rJiv4ORZfaVfvLhTAmtxfl+gk/3PyWKLOg0sugXEeKpWOFDykecUo
	TTlmHbZnnubRpQrhAPWXu+sTijAM0tonYDyDVK/7R6Q==
X-Gm-Gg: AZFdTZeWIsskagYlI7F5fZgGXpPYz7cJbXi2+VqsgxdhWoJeMEzZz21n4ZLYQQPlVoM
	WzNtreKIffTx5pQZvTTMekLbFTtw7XvJR5WPlb24Vhb93MkOgTjc2BNw5PZLPbzwO0Rdxz20o99
	C54EDFcpnOcwRkHnS9jzLk5UUnUfjX3JeOZE9T0l4XfhPZ5bIHOfXhi2x05+DeBCnlw0gsXsM99
	JLPDkYCSDSoewdI97sgn2qtwYjqEv1HCjVOKgyD82y6JHIPLUbNE1E6LZOv6zJRQbP1Wi5kPCOD
	9ocVwqPJrGKsFXIC9TxRrfnDuvu7cVmoHJN/9nIOvh2tMyFkxpszzxNrSeH1wvQgYx2c/+TqfhA
	+Oqizkl5mzAVTGvMOZ46yds2lJ9WVWJ8jwLqGiy795jEJmfyo2bBgE3I+v4wMaczngvbkvNrxad
	krLKE6NFeb7+6aWwwbrqOoj47D+80qIxbDoEbr5KkKiALwi8qY
X-Received: by 2002:a17:907:94cd:b0:c55:8652:d133 with SMTP id
 a640c23a62f3a-c558652d541mr21185166b.28.1796705893335; Mon, 07 Dec 2026
 20:58:13 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com> <20261207141958.1560962-1-amarkuze@redhat.com>
In-Reply-To: <20261207141958.1560962-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 05:58:01 +0100
X-Gm-Features: Aa3M54q31H08g1TylQd5FR66EDtW5-36QqOsmhdH2sYvghCJgtKC63ErscxNsPI
Message-ID: <CAOJNxRJa3ei9NwFWKtdhMM=7g_3GZuMLZ1pGcD4Ahv4ZWVXuJg@mail.gmail.com>
Subject: Re: [PATCH] libceph: re-target OSD requests on PG merges
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, 
	=?UTF-8?Q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Good catch, thanks.  Reproduced it with balanced reads on a cache tier
whose pending merge gets backed off: the reads on the replica hang
both with and without this patch.  The base-pool-only check predates
it, so v2 adds a separate patch in front that also checks the target
tier's force resend epoch; with it all reads complete.

Thanks,
Xiubo
