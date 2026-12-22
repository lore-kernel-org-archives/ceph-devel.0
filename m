Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947547;
	b=ObJjf6bgT5tTn4bhVMr9SMzsdlH7dNzzp1B0Og1c4+pPiOWklKIgN//ZAVQEra0fWtex
	 AAGxSL4u4ZSwnF44EOMK54DcJpeyGSXqGtnRf19lXDz6T3wPX+thoidCQFugf7B0f9p7X
	 CisAcVY9xqYSVBXG0b2mjN1BM8uYNwnlWGJjAbhyxAGhG7jaz7e833oq4rGg3jnd/pBD7
	 NeehWP6i3xnETJGjbCDbKiZtIP2pft1JIKe4Mq30ZwiMbubG3Y8GEhCMflx29WorgwNDj
	 6+VZKobMe4Y2w+WNd9BDSu53cmQ8Otsr0fENr+fVspqueJw5Yz4evYFEM0/uC0BL3aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
	b=tkyVwOQVzkQnUlmZdo0Q8Y34iGwS34DaAxXT7nwjSrd4clwNI/b0rbQg6adR7itN0qms
	 rEGvavlSiTRItQc/wSLn6ahtnNmO0uyBde7JwJOuG5v8daHxRZxNw6n8v5lVVgfFuqsJ5
	 0MU1W2WqphIuZGLS0mCj7ZsR0NElQ1HhzE1o/G4CwREGMJMHj/w2n4rNyDbIl8Oogjy53
	 HR4utrp8Y0g30qQCqL/FiNlCxKUlEhfBLUKXzZQYVyAhi6oHLKDYG+50CKiw4Ze/E03o6
	 cdW/T11I3v8J/2Yjau4NKzhfExoft819r9hcO0WAJXVAfmOJ+dwUc/Bua6FTr/Qagkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dXgHzZeb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AB3606A31A
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dXgHzZeb
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso868446a12.1
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 05:52:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947545; cv=none;
        d=google.com; s=arc-20260327;
        b=Vwq1miCq3UlNMWtYbKBF0snPFSFo+zIgZ08AtyRrH5IQSwry6bXFk0C46tge5vP/LP
         aEp9jSevyOo3U3QN2ZquWZDn9yeRIVco/kaRljWNShOoZTOhKbD6CVBTVtUf7ZwXQVbl
         XTRUTH+6zJez3pK0AwxdV91+I2zzukq1Mw0HcCf8ONx7Ec0d4t3rgLKVFiGkv7KeOFRl
         7GH2r3Tq/gy+45RS596YF+60RnbzV4lEMNu8dWnMwmjlbwo0deZzAuThpENEbFfLxtjt
         a/1c67sXz27+qrTvPMVbiPI7tRvjdn175p4oZ3koiZq17oUW82/Des7tkk6WqcsqLBMP
         X85w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        fh=aW6AIvvgXIy8egGHRAguBwaOtsiMRSeRsJZeBhg3vd8=;
        b=dOeUrXeMe8UA11Rhe+j7TV0JKqiklHuhxYOL2nIvHe/TEHTJpq5+8y49uXZ2PJs0gD
         TwSb75akx+1K5X5O3yFOr7lOpTpk/D5Oh7086Pi0E7aZ3RLxTX/PvxJmiwiJ7lcJpbjD
         bYm+8dsATVeYUfRuISseDUKxOKCleR6MbCpgdv1zbrZ7h0JUU+X7B5xKAbQfKHWDnWxw
         Yyz97pu54e4i0J/Js1qX+jy7Wb0LShNE25Z8m1D+wlPIMr+ux8TUkqZMWJCNejEBARv3
         Vjh+YXKLmx1Vaupy5yMHwXMthqwvsjr7VpGfi/RlmC5fp0vPFmFVgfA12WlxmikcQ8TH
         SoPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797947545; x=1798552345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        b=dXgHzZebiVTxzevEREO4MM8AHW2T7gQMqeXTqsgWE9tB0izAcWd+T+3ByzU8KQ09QX
         x8A1Og3zZjM1nYl6cKdKWKpz2YzPqryT6CIzuL89/bY5xRmAgZanYj+lUHIfyl+6s8xy
         TEaco+9tPekmite461ximo5IDizQUXAFy5OonGc8WsIImDkY6R6NLVWpeiU5KbEP6Bfx
         MWuDISMdmXSYmZmQrpEdyimVAeQnpJ+aXt1esR38F/WhOEbupEuO6izXKtGTCqX26A8d
         H5bcnGSNaZ7zYjOzzXTLmvzrhp6dDe72Z93kddWaSJWCN5bxJDDUTNSdkjZyDzsDtLFa
         p0ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947545; x=1798552345;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        b=ZUqQlwOkxIVHmTZr5McYhGIDgOBAWacIcP0F0z6/FHbwgx6xJRC6b+FhamHnL8inR7
         zCkU/GKr8ugKAMWtOSG8VzGEcC73eoVJ3lL1mBOPME7F8NNNlR5NIzzsfzUCwXbba1aU
         +D8FtqVgpwZxAiBNf5koxwKNYF4ILbmr6P0NVE6So5utttgYA2xv8YjveBibOHeu4k40
         TTH8+/PF1DkOa5JnOXQZ6KmT7uApSC6Boowuz6dVbuP7KEb0A1wxHsbz137quKMG6Bax
         QYh9HDY7tr7BzjcCWNikNEtJz/UUOH2KyUDgQ7oqYQ5pn9DMxHkFRGIGsOpyKNfQXzM4
         sJLg==
X-Forwarded-Encrypted: i=1; AL+hErGkwtEkqbw1LYCLN4eCYQqCyLD6fXztKfGe3ciYIoYe6T/eU/U/DniJ0hfFDpUc5CF6tFpj/fRPU59h@vger.kernel.org
X-Gm-Message-State: AB4q+uFYzAgfhBaadHm5Rx8AQke1N5Doh6WbaX3+4/YhPClxjbvyvoK/
	SOgAQLdifknh1IIGDU5wHwHA/tLeHrZWA7m/XUk3+//2BUgQdn3i2ZYL1aaN1KcTzOkk5DqqnN8
	fqLJ14ClTNRS5oOCqbtUNo0pj+JcGq/85XHMeTsGN1w==
X-Gm-Gg: AZFdTZeKnjHlfy13GReFU72wkB1ewyOB6h7kd5SFUktA5t1RIOt/BLsJd7yuH+f/qXL
	r6D/dZ4wuo16cwfi/NNZ2zDOhrS2Pib7jW94GsB35U/1wG2m/PuZr/kY7n3Z89u9B76xDAuAJCS
	4hPwOMW1xdWxR/ku9fw2Sp3/eLHZf0BBVhZH+S3OkOrGmPubbLmikkP96mpr+7NXC40thO94M0+
	lw2qHnxySwnZgLVteQrGmjfHzKUT0Fmk2N153y9PqMuL5EPoKQZqV75bvKs5mO72JxBYv4OlHAy
	Dz6ujtT11rnAdPnH1kB4uUMFeYJoT4N9zQFqB4i/84AyYQANM75aCFbaBRzN0gajtkhVBfu2c9I
	Di0mN8GryCn/HYoTUEefDth4uAV4heJd4owtXwXz2+bIKg+LV12+ET1Kp3ntMw3d9otfKpq5OFA
	jxcetlpokDwnNN+ngWeFnWBi4o6/vuM+TN
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id
 a640c23a62f3a-c59ea828400mr138034166b.37.1797947544916; Tue, 22 Dec 2026
 05:52:24 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-36-max.kellermann@ionos.com> <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
In-Reply-To: <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Tue, 22 Dec 2026 14:52:13 +0100
X-Gm-Features: Aa3M54oEPwizmplqRdhEU7dxMkOkrzQhJ2TYtuDiTYSn5BvNvibR85QlT9vvbRg
Message-ID: <CAKPOu+9MYp+TAw8EwszYXMe3GvpfQ9mud8P5-oDoxebUxbmE3A@mail.gmail.com>
Subject: Re: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap
 can't be exported
To: Xiubo Li <xiubo.li@clyso.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:39=E2=80=AFAM Xiubo Li <xiubo.li@clyso.com> wrot=
e:
> v6 loses the data in the same way when allocating the target session
> fails for all five tries and the IMPORT arrives about 4 s later; the
> base keeps it there, too.  When only the first two tries fail, the
> retry works and no data is lost.

What do you want the code to do when no reply from any MDS can be
obtained for any reason?  Wait forever for the situation to resolve,
in order to avoid losing data?

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
