Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211338;
	b=LC5tr961B7U81BHVqfsNmpu8cAuS+AL+QYmqXMLBWTsMcIJrVMA9NKtkZt7JXwwpjmQj
	 wT64hWZhjsqlQ6a4n5S8oav9QeMkaJW+TxN2+nrYpiqiCfJQHv+DevcULGBUIVQQ+wW9S
	 n4waaPJk6yrbpiAKb9+Yk1zJUOuxoO0bRvwQKEzBpMlluJZdR6X7amlXyt2ewfBDe41/0
	 Mr7qIEkZdDMaaxEtrJkJ6uheSd/EqpxnkB4A4k/HvjPhChMv3VQCtg4lyJKX33FyCDeHx
	 O2vEPV4S2loxtdYkSE4x3cBV4voOdKmaphXojLxUV/c75mDPFycjnGWRo0JQ1kFVCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211338;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yEVuPtctuJlDuFoauh7/6Vim0iJN+79A2z2Qitad/9Q=;
	b=cfqHKpVxk/pZJRvpNIIfgdwPQvvMt90r/LOPUfB52IOU6LHHdT964TQzqAQbErCMoXmj
	 it/Kad8CwbTpKy53eMC236m+wI0nNbXfOdTtEITwXn6sHp81BDtgq0ceISXOrPgBN6ubo
	 dtu2HGtW34qG5S7kUR1mmTy5MLjwTQPSnE3GaA9/yJx4JyFyMIWoGyCDkax2eKPapL3pI
	 QTHux23ZnmygtEmGrxUuUCen/bPhQDp0Lov3GM6L6oDw/hCNUXMtD+Iyd11ytNZhSI8nl
	 Qpe19os7ptMejctyu4tnL590xJMeuHf13yzFMSQKs/di6Nvs68Lzc/vdIrnFDtgpnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtKT9+DA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AC3606A329
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 01:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtKT9+DA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB61A1F01568
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 01:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211337;
	bh=yEVuPtctuJlDuFoauh7/6Vim0iJN+79A2z2Qitad/9Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dtKT9+DA51YkqQUSiZJxNonjQQ+cC2MUGlQrmwQrXz4K9iD9oJzEZ50j+s1Ro8TyG
	 WlX3CKH85vA97SSJa+sm2PzsWjvOu/G353AWSyGz1EDm9DuyAwEoluSQJ9QC1AimpQ
	 E/kiElHjePW/lWba/kXGnQTPvXuS41CCwjuDgwYVcxtZ36bBd26HVIUvPXQWRaQ8PL
	 MVnLn0d8uDo2kg4mbKXEND8gF9utus40sHNelNyPuglLHI8B/4s89Wqj/78ppIvvR4
	 4DxJeBxvu5XwcWLvP/cc5kGey012FiKBNjYSd4ritZCXMaYtiOiCJp7joPdGME0hc0
	 L0zmnApWUUXsQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1927868e87.3
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 17:22:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4rocbEehXVYyatVvFxSupLfPnPS0tcHIPerOfBi9VDO2JGeyyG8Sr5E+i8OotCyLUEr7QmQCL5gl3@vger.kernel.org
X-Gm-Message-State: AB4q+uHsaYi0BH8oAwdYYyaO/96obGj24UGnKUIYSFg7d00+7u2MhY99
	LrcCBSsB2IZ3oRensSd46iW01nP1GwtZil9013J1uEhS2K+wNu1hhhd7LWBCGzlxXIySaSEoirY
	Sh02WfnC06MvVb7cJ7DJO3gIr353c1F4=
X-Received: by 2002:a05:6512:4020:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c518977679mr952546e87.50.1797211336218; Sun, 13 Dec 2026
 17:22:16 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
 <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
In-Reply-To: <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 02:22:05 +0100
X-Gmail-Original-Message-ID: <CAOuZWzzoCQSFO6=Mm3eqQBNnoRBEhtOSHErjatjrrN3SNvXkiw@mail.gmail.com>
X-Gm-Features: Aa3M54qPQ2du075QcAunqEn5s-Fp5rjWseY54QiKI1l_wpqPID4jjfH4OV8yQko
Message-ID: <CAOuZWzzoCQSFO6=Mm3eqQBNnoRBEhtOSHErjatjrrN3SNvXkiw@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: "Jason A. Donenfeld" <jason@zx2c4.com>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ceph-devel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jason,

On Sun, Dec 13, 2026 at 1:59 AM Jason A. Donenfeld wrote:
> Based on the recent rumors, it seems like X25519 might not be the most
> appealing thing to use in new designs.

Agreed.  X25519 and X-Wing are gone from both the Ceph daemons and
libceph.

Thanks
- Xiubo

Jason A. Donenfeld <jason@zx2c4.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=
=97=A5=E5=91=A8=E6=97=A5 01:59=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 12:54=E2=80=AFAM Xiubo Li <xiubli@kernel.org> wro=
te:
> > - Groups: X25519, X-Wing
>
> Based on the recent rumors, it seems like X25519 might not be the most
> appealing thing to use in new designs.
