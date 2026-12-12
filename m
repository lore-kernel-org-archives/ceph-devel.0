Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119651;
	b=YD2eaZQ+4BoizeF1SzICM3FEeM0LU+6hSL1jCF5Kf1L6sV7cw30ZOcvHtUbsOlNe5uxV
	 /Ib0bYxzyuCRK7wyRNFod9QBUUIWHEOs+wVcR1EVPsV5WUWpcIzRbiMTXiEMI+bCSAlcu
	 3c/Md12IvlMtMqKmclcgFvc9jLu2t057j7oEIUIv5Mool3uFLY8VNVGGYAoNOs8F0f55d
	 hPHz6PGlwTMpv+68daKFucveyAo9x59gIwiCepj15BFrQbJfZheGag9HdbwJdQtg0AiDR
	 46dGU6IU7FsTwuEKlkR6PYdtP8CSmg++yDwzZNU2EuFF9xsCF5R3J+RKk7E2H7Kcpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119651;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lKEnvTJxIyMs4cIi0fzKBeFnG/F4S9OyKqBi8hP42js=;
	b=Xt4YWlzdUJpO6+pdI3zKY3sYhXiPWp5p6lOIWdwFKtpRwc4WcaDyzQ37xKKHgWWeaxWB
	 /vkHBHk+JCyNocuB4Xnt8RJIjUbogZCK8q6ob0VoXpwFsiLG3jsSRhWU3FMq/p/MHnAHh
	 kq/yLRZDcaeItC3m0uIaU9woclV1+crlL9mD1rHDlnLPkS/ihfBPpc7y54vgIV6ewRIyl
	 guf86zz3uinulSlQ61VKr3usGxAnM01es+X6K4mK2x3LwkU2UeZIcWA0+yKNuGNxbziLg
	 p1nIBGKTc+zXMA/UDYjPjyGkolD3y2whYJC0wOY/REG52zibnigm8A1Q609orH3Q64A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ry9M+PIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36263606A31D
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 23:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ry9M+PIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE40E1F01562
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 23:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797119650;
	bh=lKEnvTJxIyMs4cIi0fzKBeFnG/F4S9OyKqBi8hP42js=;
	h=From:Date:Subject:To:Cc;
	b=Ry9M+PIGIOhmHJ4rWP7SDo0c0mGMMXJhHa/XjDAmsTZvcTqV4+IDiiseKt6DBj13z
	 9dQHenL8swqglttkIyOK7i1ghRHvVn5PYb6lNUWMWcvahDbVHKHi8qH61PncDvq59o
	 faPxSPghlE0cG3DYASohccERbFshkk62y6/wkeBKNc6FUQo2BZWXRQimuZt4I0BCgv
	 cDrzH49VUUlpz5dyePtVYRv0HLaakLGBXDPHSTMRddV5Lvc4QiX3aXY9xw3BCKBTLY
	 yMPCLOKqVd5l3E3QmyE7iM28anXk+bYrn2+f7l6k1rwVR6RKbNqYqMY+VS28NkhK8G
	 NHn2ZWdE/jXuw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1378339e87.0
        for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 15:54:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErErN+zp0kCbfaRtfHTgNpHNno1/vHExt/UBFcrpVH319Kw1axnnYXqnN1cAnBjXcOqLcWboSsufYSsb@vger.kernel.org
X-Gm-Message-State: AB4q+uEUUDvetADSR2p7jE6DqOQXUnzzW5z6kRC2taWGDf2lXu0UQYt5
	9n4OfdnrdPURargIgGyLbd957CKHL0O1iiVWhZnstrW0dNIesp0ynoo+bH/yjmcTf9Nl+ZITPNW
	XAQzGHALc7HnzGWrNZ9Ua4LJ07ya8lzY=
X-Received: by 2002:a05:6512:32ce:b0:5c1:5a40:ad5 with SMTP id
 2adb3069b0e04-5c515e2e6ccmr663121e87.5.1797119649584; Sat, 12 Dec 2026
 15:54:09 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Xiubo Li <xiubli@kernel.org>
Date: Sun, 13 Dec 2026 00:53:57 +0100
X-Gmail-Original-Message-ID: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
X-Gm-Features: Aa3M54rQOsuPyeBmDmdVyHApaYvepakZGNgHb_Pjg6bUiQ0MED6N0At06WoyOZI
Message-ID: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ceph-devel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, 
	"Jason A . Donenfeld" <Jason@zx2c4.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, May 25, 2026 at 01:43:58PM -0500, Eric Biggers wrote:
> This series applies to v7.1-rc5.  It is a proof-of-concept that won't be
> merged until there is an in-kernel user.  Multiple people have been
> asking about this though, so I wanted to get ahead of the curve and
> provide something that people can experiment with if needed.

Hi Eric,

The Ceph kernel client (libceph, used by CephFS and krbd) would be such
a user.  We have a libceph series, built on this one, that adds a
forward-secret and post-quantum key exchange to the msgr2 "secure"
connection modes.  The userspace side is under review in Ceph:

  https://github.com/ceph/ceph/pull/74488

The kernel patches are not posted yet; they depend on this series.

What libceph does with it:

- Every secure msgr2 connection (CephX authenticated, AES-GCM) gets an
  ephemeral key exchange inside the auth handshake.  The client sends
  one key share per group it offers, the server picks one group and
  answers with its share (a ciphertext for the KEMs), and the shared
  secret is mixed into the connection secret with the CatKDF of ETSI
  TS 103 744.  The key shares are covered by the existing pre-auth
  signature, so a peer that strips or replaces them is refused.

- Groups: X25519, X-Wing, SecP256r1MLKEM768 and SecP384r1MLKEM1024
  (the draft-ietf-tls-ecdhe-mlkem hybrids), and ML-KEM-1024 alone.
  X-Wing is the default, as you suggest.  The others are there because
  of the compliance rules our users have to follow: BSI TR-02102 lists
  only the two NIST-curve hybrids for TLS (neither X25519 nor X-Wing),
  and CNSA 2.0 asks for ML-KEM-1024.

- The kernel is only ever the client, so it calls xwing_keygen(),
  xwing_decaps(), mlkem{768,1024}_keygen() and mlkem{768,1024}_decaps().
  The server side is the Ceph daemons, which use OpenSSL 3.5's ML-KEM,
  so every handshake is also an interop check against an independent
  implementation.

Two things we ran into with the API, and one small thing:

1. The ML-KEM functions are in the CRYPTO_INTERNAL namespace.  The two
   NIST-curve hybrids and ML-KEM-1024 alone are built by the caller,
   from ML-KEM and the ecdh-nist-p256/p384 kpp algorithms, so libceph
   has to import that namespace.  Would you consider exporting the
   ML-KEM functions for general use, or adding the two TLS hybrids next
   to X-Wing?  Other users that follow the TLS group list will likely
   need the same.

2. keygen/encaps/decaps allocate their workspace with GFP_KERNEL.
   libceph sets up connections on the writeback path of krbd and CephFS,
   so we call them under memalloc_noio_save(), which works fine.  It
   may be worth saying in the kerneldoc that they allocate with
   GFP_KERNEL, not only that they might sleep.

3. Minor: when the public key is malformed, mlkem{768,1024}_encaps()
   return -EBADMSG and zero the ciphertext but leave @ss as it was,
   while mlkem_decaps() and xwing_encaps() fill @ss with random bytes
   on failure, as a "safer default".  I checked this with a small KUnit
   case (a public key whose first coefficient is 0xfff).  It does not
   matter for callers that check the return value, but the same
   behaviour everywhere would be nicer.

I found nothing else wrong when reading the code against FIPS 203 and
draft-connolly-cfrg-xwing-kem-10.

Testing, with this series on top of the ceph-client testing branch
(v7.4-rc2), KASAN and lockdep enabled:

- The mlkem and xwing KUnit suites pass (not tested with fips=1).

- The kernel client against Ceph daemons using OpenSSL 3.5, with each
  of the five groups, in secure (AES-128-GCM) or secure-aes256
  (AES-256-GCM) mode: CephFS and krbd I/O with the data verified, and
  the daemons see the expected group on every connection.

- CephFS and krbd with SecP384r1MLKEM1024: fio with crc32c verify,
  OSD and MDS restarts under I/O, 30 minutes of socket failure
  injection on every daemon (each reconnect runs the key exchange
  again), 20 clients with 74 connections set up at once, and 300
  mount/umount plus 100 rbd map/unmap cycles that switch between
  SecP384r1MLKEM1024, SecP256r1MLKEM768, X-Wing and crc.  No data
  corruption.  A bpftrace trace of the libceph allocations over the
  churn run found nothing leaked, and an earlier run counted ~150k key
  share allocations, all freed.

- xfstests -g quick and 30 minutes of fsstress on CephFS over
  secure-aes256 + SecP384r1MLKEM1024: the same results as with an
  unencrypted mount.  An earlier round did the same with X-Wing.

- A man-in-the-middle proxy that strips the key exchange feature bit
  from the banner, drops all key shares or drops only the ML-KEM one
  is refused every time.

dmesg stayed clean throughout: no KASAN report, lockdep splat, WARN or
hung task.

Feel free to add, for the series:

Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
