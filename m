Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796345711;
	b=zBZFZlnaWuYMVxNvpPm5+WxvpyQoJKgxhRixeApj2bjUEZEW8CxSkZDAax82hkvcLTLi
	 63MLS8uoJaJW3ZW8FkOPW1S0aNxaOwKfz/0dk6E9W5i6PtBTOApNQDJ0O1AfQnpiYPN33
	 ldd4pycVp5jePuf4KT0v2I2PtxqqOUwDNoOAEJZUPYh0yvE4GK0VB4IEpUj/dauVGKets
	 o0hisp2EgVXqJDU4VISwubJPN0QDvNT5gva2QQxU5SAUpNfwkIrocAVJPM0q6iht+KSQM
	 NTRiKQz9KdkNVqBGwGWHRpQwaE+ISkByBSdy+RcN2fYn2nM2DrcFrfKQff2kgIRSoHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
	b=UrjCMuCeDfcjDHmd7cpl4wtCYNLba9ZO9otUZVOZnTwO7TwZzp8JP9q/Vlhojgu/+ieB
	 9q+Y817vHtA78ZeSMKoomTssqQtdmOksGAmZYAS+/YmR5MTWrUBVmo1TZVPhCA+A6zcJN
	 t9uAs9L8ZiIz/niFbspsRG9hyDut89MhCogDrTFmDBZSXMC7k6ZC3y+4KKICxohmGORkj
	 L/RhUBTAba6C1FKQQOR9qH0Ewg9nXsT5Jnl4yu8dfU/hDBPGAMhXF0jmxvmTMZVNOtlad
	 7otAZZNeN+KWLmLSKUMJa8d0uo9Pk/WwkEUGbqCj9YuJdSu8wRZgjvSHxj2vuufPjcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H+Rj7LJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26130606A32D
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 00:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26130606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=H+Rj7LJf
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c50933bdf4bso83420566b.1
        for <ceph-devel@vger.kernel.org>; Thu, 03 Dec 2026 16:55:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796345708; cv=none;
        d=google.com; s=arc-20260327;
        b=sKGZ01q2a13FQUaQDqlWvD9rUCe8nMv59hKniPCG1ZZx/WA3n1vVa5BKqiQLKJ+4NE
         kIMcyvuilD2Il188+B1amOpcChVxzJTRfSWWw3u3kfgabTSVox0CQtRmqpVd1bWjSdgH
         FLXNP6x0BVKkG5FPaa+bgLUJpzBO2r9PcRq6qE7HFSpnir43CZudCd0gNAL7LewmNLFQ
         rFg24gqjt5fnlJUMW6oQ7KQm3trzDLN1lVGddq32dKHwK5kmrCqlFyFjVLCb+5FSczK4
         8W/zUscsVfybp7GE5+2opqsYIhPcTbFwTiZLll8blv/Ly/TBkEGZQmTJvsF/xyQWEwEc
         n+fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
        fh=+XRllIgdlAQW59PmBNtAH0EFH2UHcqU6d9kazuQyvtY=;
        b=dAYDqD76xtyFaBbGbcKuaAiYfFFm7SkxdPypTvyFqq5Esmbj9yF0jKYcgB8wVjWPgD
         5d8AnzNe5mLY6l2jBIhS29a0oZ17EyTKQpyGwLgUaVUHwiI0DsD237czNXIg8j/XoQ23
         B4TjzgIO4ivRj4CvQ8fmJ2kwg45ugmJ4k9yEUvQL5AOmEPJIegZ8DzNsm3simP49dPUw
         SPcpPsp1qkjp07ev8nelofliYKVx0XuOiOhZ0Sn/Po2fPTw1S0tEqK3MyKSZ//p/PNDC
         10qiqQ9hAFjAcudw/THq9+yw99VZ1lHPgt5nvSSpGtNgztGcMOC2ZhwUgmnKlaEe2KAC
         WSdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796345708; x=1796950508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
        b=H+Rj7LJfTvNsy+LbDVqjFPDNrJpSAvUvAJbKEFiX0UIYViYtMvlCaBykP4vlUjwqc3
         GV90CxsEeILRJ4483Mwia76VUv0jdVea5CdAe9dDO0CsOPePPBpaD9QBhTHXu+8ee29q
         0gfxjQDdQC3pOMuEOIKUgUP9975jRah2reQMeCGcArQ9jjFjEKtFHdF7hue2F4ge1w/p
         lpXoaHiCn7Oqo2mvl6R9R22BSuYr2+4EoH1jreVby4EpOwIcnjdOeBrs1M4Aq/OMjSZv
         ZHRigG94gDMXrU4dpElvX2jx4BycmEOp1fgIbBP9GVejFxU+9YRxqCY5m48QN/Vc8NUv
         9l2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345708; x=1796950508;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OuOG1iOs4ZI3ZZ1KumFegmKGyZvkysgnV/S9JCpFTnI=;
        b=ENvYjwkUzxu8aGbaMF5vQPWq6SFrb3uH0FLmb28owd/kWCkVYTrX1yK5tWbgTr+6Z3
         TA5dpEl540KQEnbd3PdQpOpmy7n9B5DhgCTVQp+62ZTh+LRVGd7ullAWxs6a6n5lhb0S
         qhhJ68/tM4wSj3LrZaUnumbFyokf0F+lQGS8nyt7H5TWaqZbDjnH8GSMKY7j1KJCGN8C
         pcY95ddm+EJFAESwRd6e1PJdDRqlJIw1uRDAPQ606b433KVcWZL/pt3Vy446PrBTDFBL
         Dlp3UkHoV/1YzuCMwUt2X92s+wB+teVW4k5kYNmnl8gH2MOTi166xCH7Olavl733tkdF
         E6ng==
X-Forwarded-Encrypted: i=1; AL+hErGhW4e1YRsQp1w2y43JFclOpkSvU+NWePyjTpSkVlO5sgOm6RZNrOpIhF6tt2FG2Cgz589YScNtgNnS@vger.kernel.org
X-Gm-Message-State: APuU4Z+GqBJeWsOcwSPOgfPgbxbZLhDCbq822ntQgN+fkCaT5zM8Iv9b
	mq2kTZ1Fs3cQjRFe62b/umk7hxNJ8YY6L9wiwQRBID3PYSMq8IXOEBmEaZrErRzjQffEqdAZiRi
	d1sSSFCvmYhWXbs5V5vAuR//SqlzxZXKpo9JW0WVm7Q==
X-Gm-Gg: AZFdTZfXZRJC9wjsNL0ldCwzGnekRyWGRoPb4IiHfwH213ab9usmnyjiwfGpqv6EPGu
	6ButYXgVBuQ29VZKPQ6UYJxIBBDRcPiEIkN+2/L7aFRVtqOxQMOaDRYfpJ2qdEH4m8H7cqla6Y4
	TnM8Na0BU85aUNT+S9DQfPszjrY5TBpaZltIt4BbMiIrZi313eideqHFMi/jv8SZyRvSNqfjC82
	vjI+7Dpt1QHXYqN9TPcVTH6xaI3FaPvU2+iDraiEOpgitXRi2Ei7dnOiHWYy8ba7QSkJWkF+v9R
	+fr2G0T91gR1+WvcBp/STpTPOwvtlO2zrNe/wq6UYp+JUky4gCMM/fSz0gqW/6azfqGz+hsfunJ
	3U7mFj1pySTVvNsPw2kxxPbh65IRxWKdEIvpw3cZx9CN0PfR4yZz/dCSUZdgoJA3hrh1nG0zTwD
	PyiSp0ATSr+rIsdmqPrzmqJLY3If200/mlvk4vsd6u206Q84oJtQ==
X-Received: by 2002:a17:907:9c06:b0:c51:37e6:e036 with SMTP id
 a640c23a62f3a-c526237666emr19357666b.16.1796345708352; Thu, 03 Dec 2026
 16:55:08 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk>
In-Reply-To: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 4 Dec 2026 01:54:57 +0100
X-Gm-Features: Aa3M54qPju02ISVMr_FLb3dSLtGixsHesVdeIaOu3dC1eSOcoAJSsLRQ3s83RHg
Message-ID: <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com>
Subject: Re: [PATCH] libceph: reject secure mode without a session key
To: james@jamessawyer.co.uk
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

Thanks for your great work.

I tested this on top of ceph-client testing in a KASAN
VM with a fake msgr2 monitor.  The unpatched client oopses in
gcm_crypt() as described; with the patch, crc, secure and prefer-crc
clients all fail with "con_mode 2 without a session key", with no WARN
or KASAN report.  rbd I/O against a real cluster, with cephx in every
ms_mode and with auth none, behaves the same as before.

While an equivalent fix was already reported to security@kernel.org by
Georgi Steffenhagen earlier, as part of a larger series that is still being
handled there.  That series also covers the case your notes leave out,
a con_mode the client did not offer.

Thanks,
Xiubo


On Thu, 3 Dec 2026 at 22:11, James Sawyer via B4 Relay
<devnull+james.jamessawyer.co.uk@kernel.org> wrote:
>
> From: James Sawyer <james@jamessawyer.co.uk>
>
> process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
> passes it to setup_crypto(). With auth_none there is no session key and
> no connection secret, and setup_crypto() only warns if the peer chose
> secure mode anyway:
>
>         if (!session_key_len) {
>                 WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
>                 WARN_ON(con_secret_len);
>                 return 0;  /* auth_none */
>         }
>
> The connection then carries on in secure mode with no AEAD transform.
> The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done()
> prepares straight away, dereferences the NULL gcm_req:
>
>         WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x290 [libceph]
>         BUG: kernel NULL pointer dereference, address: 0000000000000030
>         Oops: 0002 [#1] SMP PTI
>         RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
>          prepare_head_secure_small+0x8b/0xd0 [libceph]
>          __prepare_control+0xdb/0x1a0 [libceph]
>          process_auth_done+0x2d5/0x3d0 [libceph]
>
> This was reproduced on 7.0 with a monitor that answers a keyless client
> (name=admin, no secret) with AUTH_DONE and con_mode = SECURE. The client
> crashes whether it asked for ms_mode=secure or ms_mode=crc, because
> nothing checks the mode the peer picked against the ones the client
> offered. A client with a cephx key is not affected: it offers only cephx
> and refuses to be steered to another protocol.
>
> Make the condition the WARN_ONs describe an error, so that the
> connection fails instead.
>
> This is a different path from the one closed by the fix for
> CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
> error). With auth_none the handler succeeds, so that fix does not apply,
> and the crash above was reproduced on a kernel that already has it.
>
> The problem was found, reproduced and fixed with the help of an AI
> coding assistant (Claude). The reproducer, a fake msgr2 monitor in
> Python, and the before/after tests ran on the author's lab machines:
> stock 7.0.0-43 oopses, and with this patch the connection is refused with
> "con_mode 2 without a session key". Built with W=1 on 7.4-rc1 with no
> warnings; checkpatch clean.
>
> Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
> A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
> with con_mode = SECURE, and setup_crypto() only warns and carries on
> with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
> on 7.0 with a fake monitor, for both ms_mode=crc and ms_mode=secure
> clients. Clients with a cephx key are not affected.
>
> Notes for reviewers:
> - This is not the path fixed for CVE-2026-22992; that fix is present
>   in the kernel that crashed.
> - With the patch, the client re-handshakes about 400 times a second
>   while hunting after the rejection. Stock libceph does the same for its
>   existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
>   handshakes over the same window), so the lack of backoff predates this
>   change.
> - The client could also reject a con_mode it did not offer. That is
>   left out here.
> ---
>  net/ceph/messenger_v2.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
> index b323b61e7023..85132360a2c4 100644
> --- a/net/ceph/messenger_v2.c
> +++ b/net/ceph/messenger_v2.c
> @@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *con,
>         }
>
>         if (!session_key_len) {
> -               WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> -               WARN_ON(con_secret_len);
> +               /*
> +                * auth_none yields no session key and no connection secret,
> +                * so there is nothing to set up secure mode with.  The peer
> +                * picks con_mode, so reject anything but crc mode here.
> +                */
> +               if (con->v2.con_mode != CEPH_CON_MODE_CRC || con_secret_len) {
> +                       pr_err("con_mode %d without a session key\n",
> +                              con->v2.con_mode);
> +                       return -EINVAL;
> +               }
>                 return 0;  /* auth_none */
>         }
>
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48
>
> Best regards,
> --
> James Sawyer <james@jamessawyer.co.uk>
>
>
