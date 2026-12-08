Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773971;
	b=uHcFDrfU5kJDhcFJQXe+AjeQrDGvj+b1oFaaVuXTjceeYRsaZ6mLdml66dpXyY0jIOg3
	 g7WbS7tccqYzzuqn53gEZTIjbr7OXnhtOoJECWJDJ8fP1DHQpasAI9KBTBQaXVxww/NPk
	 WqAWHmb7AA6Lsj7mLk/sYV6e6zQO+5SvBpMEBL3+YX+sCTXrNprRTB0S5DZ9vIGTTBV8l
	 +L06nxo6TU+tYo0m64dEKEhtGh5dJKVjWGRDUAhT5oFRWvOKNQ+xPk5M2cLIk3lzUChkk
	 zV5I7g7Lr3nIur67yXpeSKbBCkkdHDcQk7t6Qh/O5HfTovgv9N4YenZLsH3t2D6SY4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
	b=U/LosO6frt8wgKIpqk4dP9oMXE26RMp0018mbdqS1LbqGCk8/O6Pg5O58XPQDJ1B2D19
	 4gVQGjRF4zWCPftYxK6H7BHpIDXO15FF7j2lt4XVOVtW8cIZ3EzdkQz6S+O+C/ll1RTXN
	 C9rrgNpNxeENbrl1qr+hJjryB79ffGxj+qJTfvhHynw78Zk1dyGz7yZ8ccC9X5uF8YuAL
	 DOQXo5zh+8/otHEo+KuZNAGqHPFrFtGSjsCgvSibl6jvO2+rrltq52wLUn+kJerMKVrmI
	 OXKUMSq9rt08tPq4Jh/73Pd7EFWNlliiPBvMkn9ZEMm1cbtLZqfMyecT1mdTLpfqXSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mZkuiTaT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B198E606A32F
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B198E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mZkuiTaT
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so494716a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 15:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773969; cv=none;
        d=google.com; s=arc-20260327;
        b=Dgf4rNrvk/od1PN30kKN0T78Z26yxiusrUPVI/l7YyQ3BWFVtDsQbfv/1qEu1MNrSO
         i9SkWs+oP/Wqq9vf7RHm3fBxeKoVh315UQbZfFwgoLiOb9ZZn2anFtRo6NLWVeO7h3Vr
         V+K6x3vdXcocTQSN2Qy5kyDen+ObInrvxDesCPQUMmc1SnQnC746wEK8Y0K0JjiIUJ9o
         dNVkzeRy3aC7IK6lWEr4Z6sNTMunXXHx+LSO2Yes3kzp32SUCbB0JA5kc6yULiz39T6M
         bLyw3bAlk0WL60PXYen5oDItH4+VlxJaRJmHwAoVF6Q+JP2Rt8IhoSvZmjYPr9RFeWuM
         Ff6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        fh=huBAOg/4QbePWDSijx/AVgdjfwinngSaKjESfchJSnA=;
        b=PGC9iEkPRNetG0DTt1zRAZDWI2Lo1NJMmrf1ktD9BJh0nwTc7qEmx4D5tX4tQ+tkdX
         TMOHdXRv+KIyKSDdeA2ge3Td5wQTAeQGXnMS/IF57SLNVpswAAKGdAVlhByWUIqE1KD5
         fg1T5La05sx4ze+LS9vvBehzJ45u4eAOjvQ89YrSFrueB7rFHeL7pjGMIjsWjEG6CkZx
         fpO1jyq4wCWO42nWif9lOMbvrVslSEc2tGwTMF/mAJAlvg7ArBSBIxb9n/iJiDYIbAvM
         YQikOESKlTB+p8pQdCWSHu8IAhYIHmfYbCMFGc+MlbqAf2W1x7DEv2ttIyFcIUkPUD8j
         Tg0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773969; x=1797378769; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        b=mZkuiTaTG6086UU//tcGZ+32Jw8XZ+uwAAwA1nj6Dj8aeRYTLAHCzfBHLL6TY94u8E
         34dTYtK2LBLvanIlTiWO5Crz1DusSfP5M9CtGtMJAmBdgZcNyoqUEK8sGY9uUOowDHIt
         Ye2F7BpgZ5T3frCk/V3DfvKzCakbY9J2vkTzm9MjjnisjUA6SRAbmyRKBFBReiKFoU98
         ztobnIex6qyI/7NdZhuBmj1rG7gj7oFffmt8XgY/WrsKOH9cDy+bitnrnYIxhL12DpBt
         pvNdg58psZfL8ONmWV/8tTpUSoGCY2Q0rN6NH6glbA6G55I4zTRgICHYU9TswCrTzPZl
         Ex2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773969; x=1797378769;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        b=uWvVa9R1+/mvjMdoDiIC1Mwco2jgnC2DUN0mIuPVakpash7VdGx1ocnIUGKG3yiyS7
         gZpoxq1h2MwJwVoKhppCcaRbc6beNkVr6oHBRcRkEnyZd2wUYBVeVbMf32qAxgQYkug0
         04F9TvcgswzxAESWq6Z4swPNU6u6EIRGkbfJgXcoeWjuZ471WuSJa0iZ3dEquAluMOOU
         /puUkHGICpmLA/ri2N5nx36kA3Fx7JgWX9WREgYTWVadTU1Aa9nd8erpHkUDEywyeBa1
         19gzBg7JPUsENaX+ZZ/3uVdsSxiiMn0zEsg7/XZqjgUffCVq64CLjvtdc3Pj5zUyE+sz
         D7jw==
X-Forwarded-Encrypted: i=1; AL+hErHLTbQvitDjOxzbdg1VNBlmDmHbwEEDzvIiGtKUpjQnoQdXr3NjVUtkR7NqcefriU0duSX0sYHbSXS5@vger.kernel.org
X-Gm-Message-State: AB4q+uGibawM2VZErQP2QdpHOPu74UVy9axMtyLycgzuSEruK0GY1XZq
	+scq9E2dK9uCSHrnCeadDkGp0WzFJ71+ObZ9SAzzE1uz6GzGNQx70k01yjMlI8exmhcpdYj2aP4
	SDtr3vxvECpwFyjmsK/mcmcsPLW5i678ZsCJTPyhj8A==
X-Gm-Gg: AZFdTZfkBkKTBbMI7d3uUzkEHByzi3rRreAbrptW7cC908Aj3emBSgsV/IKCBIKX7Xi
	fJkWok+Wvs62W/sLF/RrAkc2RLvfsz1SB5G+YBVjD8UT3bmi1scZfs7/wDIh1LFbrgpRjK9HE0v
	3zjcCIYv0IFMCcQg5T4DPJ/baEv1C2xkCPDFM4T77r8ywGIneXP+yhnenXPPdYnXH/IzVP8Gtts
	o/fyRS5vTHzdDZl/RLgbbue1xgLi2PmL/61vIYlKtLad2A10JTA8vojPl1jGqPBjWYvfaarmz3G
	EIyk/Lxk/0u3c7z+QJG9FMWK6WENt+8iM3PlGV9KEjW9m1+TXZVPqhOHnp2JL1wkxkNuo5AwtRE
	ZMGj8e64Ge+AlL18edYmAKc7xErQmYKkK2vjPeYNG4ay6Wmgzz1SsmPhALdQYAmjUZVY+3oOHaH
	cghE60XrRqlRu03asHg64zhlBDZZI=
X-Received: by 2002:a05:6402:1e91:b0:6bc:a422:faa4 with SMTP id
 4fb4d7f45d1cf-6be65e17775mr441724a12.23.1796773969027; Tue, 08 Dec 2026
 15:52:49 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:52:38 +0100
X-Gm-Features: Aa3M54o1iVH8w5FIs7it80je5wOgLJzalJ96ysiEBWLruKjj6fQFhtknZ-cqGds
Message-ID: <CAOJNxRLa=DJ2NfPR4CWHx7JG8VpgOMdzvq7jqorU9vkOZtoCPQ@mail.gmail.com>
Subject: Re: [PATCH 2/8] libceph: count each piece of a sparse read extent
 once on msgr2
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> prepare_sparse_read_cont() receives an extent into the message's data a
> piece at a time, a page at most, but takes the whole extent off
> data_len_remain when it sets up the first piece, and each later piece
> again.

I couldn't reproduce this one: base + patches 5 and 6, and base +
patches 3, 5 and 6, with slow replies on ms_mode=crc (5012 and 5329
reads) gave no WARNING in revoke_at_prepare_sparse_data().  As in your
runs my extents were all a page or smaller, so the multi-page case was
never hit.

From reading the code the change is right: the first piece now takes
off only what it sets up, like the later pieces, and the revoke then
skips exactly the rest of the extent.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
