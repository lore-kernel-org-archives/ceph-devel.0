Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126956;
	b=pcdb9QtAPR+OXkM0g6hwxRh7w3Z27HvG5PVy5sh2SPheSfZoSlmKMqoEsRHB+cZe5cR5
	 lZaYTSGvT/Zda3MBiL+ZUta/kQc2oGXAHLJw71D7KOs6P4UQN5pCh8h7mqdctxcKFj02V
	 dAfSLCGDdTaba/k08cwrlSu79GLDgOCm5kWBhfbCrnXgh4MeZmzM+NrF9Px/xQYQ6MIWt
	 F6yEM1g4gRWHogbxI/hrQPLqiNi3dZuUS3you0vg2sqVsejfZwP4Ck5p2jbcQhtBjf7uR
	 /PMCgCliny01fYpqHPAQ7nP4TiuPP9LPvbX6pgs/6bM1ztmybSZX/qlsYvuhbBGIxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LJS1zv4XX7g2SoWewzk2ckeotQnLyewQxBVCwxn/tmg=;
	b=Kco1PrZvkRmSCSR4bETQI0sZQiEu/c2SoJJcSKMY4bqdAo6jdnh7LLx1FmspFjEoYIAu
	 44w1qLVK6BbKgNSmQEXXceb3AAkBoFnVw9Ge1u6ROD35uBeGYL7z5lw4vAmtzzFXqRwQ/
	 XIyDJDNgCfZXQL/W66aqvm9KVY7Emhecj4CDHof6Q7hvQLkGH2hP3/8XY2GO7Nb1DNwuC
	 7wWAfw/s/CkfEo6llZCtWuztOiHcPglx8VpHnbIhd+OUKx4Hp4+9Rn2VFJED8kK3rj5lM
	 hJV1PbI3ygOlhPeXiAIM+H6X2VczMqMjQ3Hfjv5QeH6UkeGne7R6YR3MTZrPbhE0omA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fukJ3Uum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D77606A31A;
	Sun, 13 Dec 2026 01:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fukJ3Uum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246491F00936;
	Sun, 13 Dec 2026 01:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797126955;
	bh=LJS1zv4XX7g2SoWewzk2ckeotQnLyewQxBVCwxn/tmg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fukJ3UumNpILWzUlI90t4JQUZR2jqjY7LArEw0EYOLHCSneAFdhrdRpPlGUivJCW2
	 wCeIBqKxrx0MdE92BEtZhla0RZStJzD3a4QBR7eQrL4tD4XTQqtwqU2iqp24lk7r8K
	 OVQm4u1TrCWnz3krvXwLo0YWYzLKR0JnetU8dV7/ENrLnnB1rUeOk5sFhGp2+C8wjW
	 Fr/c1QecGDPD2WKdIOMZNGlCgZq1DNX4peBxzmnrw3JPxucr472Y+V8aMWTc/4Yap6
	 X3BQVTMxbXUWDdoTPRYS7Pkts86dGuE10+vOFYZF6pIKzaUYIYRWZcWJgYhdlrwxMI
	 lSTw8UFuo7WZA==
Date: Sat, 12 Dec 2026 17:55:53 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Xiubo Li <xiubli@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	ceph-devel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ryan Appel <ryan.appel.333@gmail.com>,
	Chris Leech <cleech@redhat.com>, Ilya Dryomov <idryomov@gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
Message-ID: <20261213015553.GD114276@quark>
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>

On Sun, Dec 13, 2026 at 12:53:57AM +0100, Xiubo Li wrote:
> Hi Eric,
> 
> The Ceph kernel client (libceph, used by CephFS and krbd) would be such
> a user.  We have a libceph series, built on this one, that adds a
> forward-secret and post-quantum key exchange to the msgr2 "secure"
> connection modes.  The userspace side is under review in Ceph:
> 
>   https://github.com/ceph/ceph/pull/74488
> 
> The kernel patches are not posted yet; they depend on this series.
> 
> What libceph does with it:
> 
> - Every secure msgr2 connection (CephX authenticated, AES-GCM) gets an
>   ephemeral key exchange inside the auth handshake.  The client sends
>   one key share per group it offers, the server picks one group and
>   answers with its share (a ciphertext for the KEMs), and the shared
>   secret is mixed into the connection secret with the CatKDF of ETSI
>   TS 103 744.  The key shares are covered by the existing pre-auth
>   signature, so a peer that strips or replaces them is refused.
> 
> - Groups: X25519, X-Wing, SecP256r1MLKEM768 and SecP384r1MLKEM1024
>   (the draft-ietf-tls-ecdhe-mlkem hybrids), and ML-KEM-1024 alone.
>   X-Wing is the default, as you suggest.  The others are there because
>   of the compliance rules our users have to follow: BSI TR-02102 lists
>   only the two NIST-curve hybrids for TLS (neither X25519 nor X-Wing),
>   and CNSA 2.0 asks for ML-KEM-1024.
> 
> - The kernel is only ever the client, so it calls xwing_keygen(),
>   xwing_decaps(), mlkem{768,1024}_keygen() and mlkem{768,1024}_decaps().
>   The server side is the Ceph daemons, which use OpenSSL 3.5's ML-KEM,
>   so every handshake is also an interop check against an independent
>   implementation.
> 
> Two things we ran into with the API, and one small thing:
> 
> 1. The ML-KEM functions are in the CRYPTO_INTERNAL namespace.  The two
>    NIST-curve hybrids and ML-KEM-1024 alone are built by the caller,
>    from ML-KEM and the ecdh-nist-p256/p384 kpp algorithms, so libceph
>    has to import that namespace.  Would you consider exporting the
>    ML-KEM functions for general use, or adding the two TLS hybrids next
>    to X-Wing?  Other users that follow the TLS group list will likely
>    need the same.
> 
> 2. keygen/encaps/decaps allocate their workspace with GFP_KERNEL.
>    libceph sets up connections on the writeback path of krbd and CephFS,
>    so we call them under memalloc_noio_save(), which works fine.  It
>    may be worth saying in the kerneldoc that they allocate with
>    GFP_KERNEL, not only that they might sleep.
> 
> 3. Minor: when the public key is malformed, mlkem{768,1024}_encaps()
>    return -EBADMSG and zero the ciphertext but leave @ss as it was,
>    while mlkem_decaps() and xwing_encaps() fill @ss with random bytes
>    on failure, as a "safer default".  I checked this with a small KUnit
>    case (a public key whose first coefficient is 0xfff).  It does not
>    matter for callers that check the return value, but the same
>    behaviour everywhere would be nicer.
> 
> I found nothing else wrong when reading the code against FIPS 203 and
> draft-connolly-cfrg-xwing-kem-10.
> 
> Testing, with this series on top of the ceph-client testing branch
> (v7.4-rc2), KASAN and lockdep enabled:
> 
> - The mlkem and xwing KUnit suites pass (not tested with fips=1).
> 
> - The kernel client against Ceph daemons using OpenSSL 3.5, with each
>   of the five groups, in secure (AES-128-GCM) or secure-aes256
>   (AES-256-GCM) mode: CephFS and krbd I/O with the data verified, and
>   the daemons see the expected group on every connection.
> 
> - CephFS and krbd with SecP384r1MLKEM1024: fio with crc32c verify,
>   OSD and MDS restarts under I/O, 30 minutes of socket failure
>   injection on every daemon (each reconnect runs the key exchange
>   again), 20 clients with 74 connections set up at once, and 300
>   mount/umount plus 100 rbd map/unmap cycles that switch between
>   SecP384r1MLKEM1024, SecP256r1MLKEM768, X-Wing and crc.  No data
>   corruption.  A bpftrace trace of the libceph allocations over the
>   churn run found nothing leaked, and an earlier run counted ~150k key
>   share allocations, all freed.
> 
> - xfstests -g quick and 30 minutes of fsstress on CephFS over
>   secure-aes256 + SecP384r1MLKEM1024: the same results as with an
>   unencrypted mount.  An earlier round did the same with X-Wing.
> 
> - A man-in-the-middle proxy that strips the key exchange feature bit
>   from the banner, drops all key shares or drops only the ML-KEM one
>   is refused every time.
> 
> dmesg stayed clean throughout: no KASAN report, lockdep splat, WARN or
> hung task.
> 

Thanks for trying it and testing it!  I can address (2) and (3) the next
time I send the ML-KEM patches.  (Also, if the memory allocations turn
out to be a problem, we could add support for preallocation.)

So you're asking for 5 different key exchange algorithms: X25519,
X-Wing, SecP256r1MLKEM768, SecP384r1MLKEM1024, and ML-KEM-1024.

That's a lot!  Having to implement so many different algorithms is
always something that's really problematic from a maintenance and
interoperability perspective.

But I'm afraid you might need to check the news, as well.  Everyone is
currently working to urgently migrate away from 256-bit elliptic curves
due to upcoming cryptanalytic results from Anthropic and OpenAI.  See
e.g. https://www.anthropic.com/news/joint-statement-cryptography

Unfortunately, that means that new designs should not use X-Wing or
SecP256r1MLKEM768.  Nor should they use X25519 alone, for that matter
(that was already the case, as it's classical-only).  The patches in
this series that add X-Wing support do not make much sense anymore.

ML-KEM-1024 alone is not a hybrid, so it should not be considered.  The
push for non-hybrids has been from the NSA, who has now started
accepting hybrids when interoperability calls for it.  I do not think it
would be appropriate, wise, or necessary to support a non-hybrid.  Users
who think they need ML-KEM-1024 alone for CNSA 2.0 should treat it as a
policy issue, and solve the problem by working to get hybrid use
approved for the use case as an interoperability exception.

So, the only one of the 5 that actually makes sense is
SecP384r1MLKEM1024.  I would strongly suggest just supporting that.

Of course, from an implementation perspective, the kernel will have a
clean ML-KEM library with the first three patches of this patchset,
whereas the implementations of the much older NIST ECC algorithms are
ironically quite far behind: they're available only through crypto_kpp,
and they need a bit of work and proper tests to get them up to spec.

So yes, getting high-quality implementations of the NIST ECC algorithms
into lib/crypto/ and offering library APIs for the hybrids with them is
definitely something that needs to be done.  I would like to move pretty
soon on that, as it seems other people will need that too (though
there's a lot else going on, of course).  I hope we can skip the
temporary step of a public ML-KEM API + crypto_kpp as a workaround.

- Eric
