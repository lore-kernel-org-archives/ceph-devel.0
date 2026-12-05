Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476007;
	b=5mEkrnQRd7xTSbw1C9b6rGCTpE0vuxzLciCNdnB/ISwfBbzAj92H1NhAdYIK0NnaZmD4
	 zSnlOP/hjz9jiFt7e3y5jYMNNVRva1obbU+dx/yyeasN3I1IezxvALgqTkV6OmwMjbbtH
	 I8NspKx4SgRErCZwRDr1WrgyeR9HzJIh9HtAkVbPxem2Wac2TiDoLzi447l6l9TiXQqTd
	 KLJNs4lhXQ4lJ5bVHJGjx9Epg7bomDef8H5znBCXTnyjIDGUNw+VLFd22dvu3JnJCAoJd
	 MKRAcON7nFrhaAK9rIZeRK8fuchClYW0r3Z6GVkpKA2wFLRzCoxk6zUvGPY0W6FNvuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
	b=3BfWqO4M+QPjfpy9kdPW53CengPoJpG3VQlXvoahCdRco2U4ZW5XfM7Z3Kd7/kxsBS5g
	 /kDwLiKm3jUHkrnxBICWNWTU+Xg2ErYCg5lhY9ftHn/6WBSZotpngd76J4tlfQXbY1VwZ
	 udsbBjDcrF9CfdSjPwwtyvsy9UFOfQBBuNs4i0xorjpMSsfEaXGewv7CLJ64/9I1jzW/F
	 WyekSpUnyayITFsBD3R/rsWXUXlGY7WsntWzM3ieG0tCNCOm/4zxiSSUbDTi/w5FV1wO9
	 vJY9zHR+SqZz0VFdc5D6D4iTYr7W1xoO+BXKE3MG8IHpDDshVkbn3asuXPo3jh/5Xew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UP92YnL/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C494F606A32F
	for <ceph-devel@vger.kernel.org>; Sat,  5 Dec 2026 13:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C494F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UP92YnL/
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db1f6f50eso1933270d50.0
        for <ceph-devel@vger.kernel.org>; Sat, 05 Dec 2026 05:06:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476006; cv=none;
        d=google.com; s=arc-20260327;
        b=BcE7zTcv/OMTQQsgm2a7KHcOrcGwpfjotwTlnfoL8U2wjYx3edZP71BRju1ar8dNio
         B5Cf5Bm45+N4rU8VtBz8s+jv6TnJYh67B6K7H7XcJIFVLGe44cLvIP3jpWq9rucMaBfh
         M5rd+lgSuzBuE5bF7y45OLlqtK92aMafF3BVj7VOuSE7zNsL5ziKFurv5wjnZ1knZwDb
         D9LyIM/avoqqoqm0x97WGPtYKLnikR/vKrK1/BzurXHcEL2XGilgCx1kIg8nqWJgKtNi
         Bt07RzQQLblCMmy6V/gMVKjwF/X7la6oQ99Q6ENiXKT2ekYWM0U6XysrQjDvlqWiZye4
         n4yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        fh=Mp/aEWM4hzoePW1U5SybrNhhL11PESxr4Zkvfiy5v+Q=;
        b=CnOyAr1Z0umRx6bZ7V1VKny8qZ8zFOK1TFHQiQw0suaPHNMo2rZkBgRo6eP4QJ5RFA
         4m/nD8mcTvB5lnyMhfiqb/vlvKG1x9vtJ73P8ZgoYO+F0kiLtPi8fD33GgeaEkpuxMU5
         XgHrAF8VcF7rlvxCrEqQ1Pbi9UG4NwYLW6mBMqqyK5ht59WRp7wQN0T2W+7eojU/aWI4
         CQldoYVyLyMILL650ibW8XlSvEyFwUE8AK8A7XuHmfT3ElRewlm72mFU39mmgsMHYORK
         /O9f1IW2+B1eLPmrTF+R+9YW1i4nqRYQzYjEYZeH7RmRQR46pZgOsGp7MvZ72hzOulY4
         4ezQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476006; x=1797080806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        b=UP92YnL/SkxC5Qr6RyZmFIcY+Bug2g1DrqFebyGm2DMXlafIYVdEJC8xWEhGJKGmsd
         tj1K/RTXBbqXI9RcX3GDIs6gfgGf9x7Xf6d3kXMzD+C4vWQByHWbzrVu1cIk0l3693OD
         u95UJl+BH548XSFRE7QCptpyrgmjfGxrH09ts/6MeIML3TbkzyvW4i/ZojH+r0hmRRfm
         wSRa/fp7wj7ZKe+sSZFY5Du3yrjFA2R1GqYsmGUXmiibdERdp/Vad+HcbfXVNxt+/xU/
         uD2NBwfVna8vwCyyShs5FcIKPR1KvFneiAyhmK07xpmAq0UzurfabwtaiyaSbCIur3eP
         r05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476006; x=1797080806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        b=T7CTVFyUBuEpCDYSP1bzlC44n/E5yZEgzeiXrBqr0EuBw7k03QJ2XpZdT0szrGliEb
         457N5Hb0btkyJEDGQpG9LQKcrlqWUPD/wuI8UzH1xHVFWCG2Ht7qzBD9ksEMlH1R70O2
         kpTjJ8ALmAVcrqh4t2xfeFNr767IN0VNvrx1bXe8dDqX4nWxQJh84uBLdCpy0N3chgrn
         l8u61bt3NM3bmOJlOO+xnwYxbJx1eBYBEr4vu8nL4Honi0SEc1V426GHr8FRIk26Db1k
         mq/E8S+iSW7DzUfdsFPzYOZG1ObWS0w4IavjTIzF26vIIabbalSuXncbMPJLSVTUzuak
         MJCQ==
X-Forwarded-Encrypted: i=1; AL+hErEIvy/YripxopduTkTiPbBeiYVAZXj8LJmlekVhynQLXOR/reEKZRhc2lwcNQ0+yRSKqCjL139lIEVi@vger.kernel.org
X-Gm-Message-State: AB4q+uEzSlrPtG+qwtXmMLUE5XnxzXIO1+D8/ARKAGmDuZ7SXtY8ABkN
	E1MjgzgTa4aefDDdxhkg9L/Kxdno+eD8DK9OLdKPIff5zZyQAFQcRDKeuZSw7qjyfzgwvMv03dc
	HyuhWJPAsi8IAk9s76eILNvRCTawHeFI=
X-Gm-Gg: AZFdTZd1UZ4TBzzYmwFYih8fAVDDFsGRpVue8Apzw70G2GLB/qDC9nkHWmyve3Hp+87
	jedMeO3zYUtgUKmstRhIgIqp2GbNZnHjo5hoNvZhplFmF/LFbOn2VKPviX0sWZSJUiL4n3nDu7n
	s0YZVYomp4e0gIsp1LtEWmhvO5fyeyG7RWP++H1IibBVuKeKLItuPrKmThJ5rNOf7hfNgLJ0Qol
	30INawR1TFtvYac4kk68nqAREfVabANi0O8RMmDecnsZxiDQI7Xp9aoIz/TxNVMFUbCfVXMjPLI
	aK6RLou7yyfhy72j23I1SwK0JrSrx6WV0TUSUF0LnTecJDAZ0zJ4Rp2xTtM9+j0GtpLTYBTlYt3
	WmiMdwR5fX+GNvUl7m6l2YdECyzGPi7yTYSLB7dnSXytsdP/khpEnflovUnQC50SwDg==
X-Received: by 2002:a05:690e:4399:b0:679:93e2:2002 with SMTP id
 956f58d0204a3-67f724505f3mr1565257d50.80.1796476005850; Sat, 05 Dec 2026
 05:06:45 -0800 (PST)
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
 <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
In-Reply-To: <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
From: Michael Bommarito <michael.bommarito@gmail.com>
Date: Sat, 5 Dec 2026 08:06:34 -0500
X-Gm-Features: Aa3M54qNP4jRlqqZUH4t-e9-GMdycOpLi__wLSYEF_tpbVDZSq290KY7GJrbdyg
Message-ID: <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in ceph_handle_snap()
To: James Sawyer <jamessawyer@outlook.com>
Cc: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com" <slava@dubeyko.com>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:06=E2=80=AFPM James Sawyer <jamessawyer@outlook.co=
m> wrote:
>
> Hi Michael,
>
> Is a v2 of this still planned? I couldn't find one, and the bug is still =
in
> mainline (checked 2026-12-01).

IIRC, the question is mostly about what Slava wants to do.  You're
welcome to submit and take the bug, I submitted enough already this
year :)

Thanks,
Mike
