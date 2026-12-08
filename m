Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723445;
	b=DYiILulLmstivmBNvDP/zKK4aK+JliAJCfrJXWQ2C5giPO4Iem0JhKUBv79BDwpS20A7
	 uu7gZEh/af/USRv3BaePPrIjXbGIhELD1h8jZWxA50eJ3B2l1/6ao8PUY4ZyAhDVytn5a
	 VbEYK1Ug/9IEcj9FaWCs/ILd1+6/gLkUsJN7imSr13Bl1Vvrq1iI7zMWTgAb3KE4+QnRW
	 QyrCNRARnwfilAh3c37gGMaCdUKyI/gIIN8BQEB4TEJO9LGmkkDuzNWW2KJ29bzfnFRBQ
	 k1tbYKQxLj6s79UEFQfe62SJvCzltbbDqMzFukLbH4YPcQIqiypVD1xzaEFkVGe61sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2ggPzUjq5X2d7FQT0d37XIE9rVCSKcUOIZWsGg1PNKU=;
	b=TtVAwU1TDNpgUUx9YECRuj0j/3QldKv2prPLqQFXV3hIUzQiyhp1niwLI7Vd5EpIkohy
	 Di7w/39o+Rdn8foaToLaOgUht/IurxYK89tyEfs/hen0gGBY/x32ELrHRDPZvTVPofa+/
	 bvspwyj8RjcoOfk6obSdwMP5pMfypmeSP6PL7KgdL8Rv/PElPGraId1DkBZ0Q9U7qEF1V
	 XYN+8v/eeP25rE3lmzGofW9yoKNARoVMOS0xv54+6pUv/5wE3mYAggtb2Zg/z1K57u4y+
	 fXnm1ANENiXX9mxqrFFjP7NXQ1x6xk8CkPsO5h90Z1oltijC2Nalgi6Lbgi0vRZWgnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YwMv9DPy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12DC606A31D
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YwMv9DPy
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso822016a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 01:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796723443; cv=none;
        d=google.com; s=arc-20260327;
        b=q2NQtTzmOgyJKuRZ4uhiKiQwe3PItMFXAYvALrs8UnTcLOv5tKwwW4vbpAsznW0+61
         oAq2jS0L8d8MMJDC4LbHtx8T41HSd56LeZEwx69uhntQN5QoklYe7wZBNDNFR1oRSZI1
         qLM/pVFGvUj1usTGog+nH7kMyGQN4CAFTE+NAUf7biO07mKQmgjE5/oyIreO97ACNHxi
         bZnd60DS+h8NcvEHWauF2Y1ZIXVul0BSA3ZXK1TdvFK78s+fWqmFFUYyuHLZEgCrlQjU
         Ml/hsG2Js4s7H40Yxs2Qya6IPGEsYEQrHRfBpuPkaN12mZgioqRvYNr27if7ZcvTMN69
         AJKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2ggPzUjq5X2d7FQT0d37XIE9rVCSKcUOIZWsGg1PNKU=;
        fh=YM2gQbjsp4+D6EnWI5gtjqOHYD2JXM36pppXfw4Iimc=;
        b=i/Vj1AHJ0n/dg/bAjm6W0Vm7f/k/9KFKbvYTAKDqP1T/NJgRIMCgWehZ9AAZvBmvVX
         Ctt2KIlHgrN7ayuHXePZj5RhXPjMIhjgAMKmLmv6CeEVmmnuNjDfjNKozBHDMWUD4GGH
         MpDxq1oPXzsgeC9giSBJxNzZllpe7LBHKj68lrevzdhOeAkPDeA41d1p12Yqjf8a4gJR
         rI9FDAdZWqI7y4wMvJoaiXyKt43UneIuB6JbIjaIs7s+3qk7tYw7zTicJ+Bukacpn2Yy
         gg9RxfoagnRl+HD9KgiF8zzlWYz4nhEmn2ybVGeKPzCYWvauUtUTrDL8ezEAuhqoCoJH
         qTvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796723443; x=1797328243; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ggPzUjq5X2d7FQT0d37XIE9rVCSKcUOIZWsGg1PNKU=;
        b=YwMv9DPysB+EaFWAzw6HfMeZXN1zJPdeUENd3NKso1JuMGcFUOl34sYDGhyS7CqUEM
         VeRJXwjFvg+S7IbvPNeX+MiMWM5DtsgvDhe6kFp57K1RJ+HiUduzWHO0w+/bC1ruRHAc
         GfhI8O5hT0ArnIt9rC8vs/Iz2t5V31WC3TxGWdm8QNOT/vOCmnqFFfvU/6RdUUJbSmqq
         uLj2Q2n7pKABOSyL/pNiU3WbbFRYiuJLF62Orgt2KkN85JIjl6huz8j3ddk81gQOv6J3
         aN5/mUI7YS2ZwMWAKzE+IVRTINbInVEQeh1H1Z0fKZBELXWglR+finUuRgG9yJeqnStM
         mjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723443; x=1797328243;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ggPzUjq5X2d7FQT0d37XIE9rVCSKcUOIZWsGg1PNKU=;
        b=It6rnT6Uhjlr7XjAhvnFxJjXYPgDGQPiq7O+D1ZHzLzfQeEY6/xrDYhay940VyRWI3
         a6ztpZf5+6bHdFCkOUXPzCzKoYLfMDPz6c2G6HoPxnro50i/SSbU0/hTSOvQ6YLhhEPE
         bmpfneChXn9PLCURBq5JMxEqTnI7LIW+b8y7cLWA4y8DDohCQPYMB6ndJEptTfgLnJ7M
         tmHZcvrjXxbmRhC6uvDrVCsM95SXFdYxB1J7NWvt7XCwD0mwUxU8HwdxXlybwsejORQu
         noALnlhpoFha7MpSZAjyFWP/B8X5B1N87zOwNlJpyqfmUcWfx67Klh39+gGPPFoU0xPf
         VzpA==
X-Forwarded-Encrypted: i=1; AL+hErGSxZP6bNs3UMgTO/2+bfuo9yrtwAHicaqhLeXeRlnqKBINcAzLy+B8f+c7/POLgAKd6vGYQjl4oQiV@vger.kernel.org
X-Gm-Message-State: AB4q+uGn7ik7dby9ZlOLX546slUjgBDa3NnsIMPgfgp6XCeMuEY4ZEAS
	HjmTArSIXkgSJ6Ex0Evr6QVuKD+Kbu2SLhMNwKgwU2nLX+BiecfAt3wYN+gEtWfp1bnJkB/+L1o
	/SBEP2ASzrUDFeuIc2hQfr69ymSY2N2N26SB1GjLfeA==
X-Gm-Gg: AZFdTZcW/wFSJEDkpNBkGY+8fGDKCHOyHt7OWUkeR8mdaD5uRwBNcHxiS1SRCyflpyY
	h1LX6Z4DYPa072EXAqLcC+SC0c8qrMxViuyEr5Uar8sPWZxWzrj//9dvY0hOZeap+DDQTSZW5Bt
	hi68JR8clCEhbhvFPQMC/naWL+phKl9DNex38BeXGH03fyf9GVFq1LIUkFxJeOnOGxk3Y1fvwut
	CgXhC8iJIRxO8TRbeNZ9PBHYWoRYRpjbUBh9+rapHGadsvEs6hvrJsPVKXnG4tMjCUaU4OcyMp/
	U3bYjnB0UL0zzD4uIIE6NYMXGywAbZi0ztIim2KhLYAZNAO3C+QLP4+CqtpeIp+JZkz8SrbBah7
	H9k5BmxMioLafSkTvo7DtRr/oRzKVIciDc27UqLCqZp7lnczk5bFDqTUdoyyerW6z2tiGayRdDn
	lR+tnbwy7esf4tFcjeXnsFIOHZ1dAI
X-Received: by 2002:a05:6402:2105:b0:6bb:1f67:1788 with SMTP id
 4fb4d7f45d1cf-6bcc21395bemr6531952a12.24.1796723443245; Tue, 08 Dec 2026
 01:50:43 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206205549.1573571-1-zong.carry@gmail.com> <20261206205549.1573571-4-zong.carry@gmail.com>
In-Reply-To: <20261206205549.1573571-4-zong.carry@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 10:50:32 +0100
X-Gm-Features: Aa3M54o7AHYD9qr5QYciS0QEh1WIiIZIp-oeZLn4EDuhhe1XfkPsv5Q71J-dID4
Message-ID: <CAOJNxRKXXz0Y6kQiyJEq1BKTdAxbrM7LBfzFELx4c7QvRSv++w@mail.gmail.com>
Subject: Re: [PATCH 3/4] ceph: match extra reply parser to request op and
 avoid dir_entries BUG_ON
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
> -     BUG_ON(!info->dir_entries);
> +     if (unlikely(!info->dir_entries))
> +             goto bad;

After the op == r_op check below, this can no longer be reached: the
readdir parser now only runs for READDIR and LSSNAP requests, and both
always allocate dir_entries. That is fine as hardening, but the changelog
makes it sound like a reachable path. Please say it is defence in depth.

> @@ -851,6 +852,9 @@ static int parse_reply_info_extra(void **p, void *end,
> +     if (op != req->r_op)
> +             return -EIO;

The replay compatibility depends on this check living in
parse_reply_info_extra(), which parse_reply_info() only calls for a
non-empty extra. When the MDS replays a completed request, it converts
it to LOOKUP/GETATTR only with an empty extra, and keeps CREATE/OPEN as
they are (Server::handle_client_request()). I verified this by killing
the MDS twice during a create/mkdir/symlink loop: 9000/9000 succeeded,
with no "parse_reply err". Please state it in the changelog, so nobody
later moves the check up into parse_reply_info() and breaks replay.

Thanks,
Xiubo
