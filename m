Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776032;
	b=25AvdcX5J0jk9WNenWtrUST4Re/7e0ymq/6KhM3W4fv30ZEovOwniqb7o+VXQiDDIZsl
	 2A7rSEwkkUQbzadpTclt68LYmRihSv0sZdU2qtJZnMf6b5mfRWS2mGdCDpAcL9O2Fvy9/
	 u3lMczmFKAU5EeiGcuNTWJZOAcHKchIk54Xgf/QpKeTMOb9eY9cKjHUMMlcHPB0xHXwSp
	 ertbbbsmS9p5nPKsfik+O3lzI9X9Kgo9hKasp/+hMzPedFzQSthJbWY3MWk3tv0CiE9L1
	 nmqlfKbDYDI6SCJFLSfnyzi4HGpt7I0ybEFkzVTf1yQr7JkRN7g0ITQCc6pfCZgjetA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
	b=d5DDzIR5ptm/FvipVUvho6hFFFxrpoysbqZt/i1WkSd9dk2mg8Qib6t4p5/ufZ+QJO+b
	 KE2k+sUyUZqHF/finbwjQt5S/ZXM3O9bKpTrB2IkU4KlhMQTl8rJCeZnyWzGwqwmt2sE2
	 vvF8yAHVS/ywXzlaoCg+eWgwjHs7OZXlpyzBZx6NZIhMBZeWepO6BB/0/gTezqGcUagoB
	 BP8khsVHFtLnYB0EAgDEkQkY/kBaOhu3v9/m9LG89ovZ/RZhifDw9sUP9kd1Cy++ouO3l
	 B/0cnb6YLq4FvyaRFPgNx9XE35NoFAr6hAis8UWB3zCdnwk0anqcrwnp+HV9KER6f1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nfmpdkjQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35987606A333
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35987606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nfmpdkjQ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so523208a12.1
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:27:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776030; cv=none;
        d=google.com; s=arc-20260327;
        b=LkMzLgdOwX03p1QBibn4XHxwwquNChbLmAWOYLlCC9XyMwbXWVvQbSwNq0tNCRjRli
         SZddsqSJxHPS8cxPN5eNz2pGW2kzZMu/On2uMWUtvWv94fxwBv8oKlIj4M4HHPg+2eZt
         4GDIdh+DCgzgWp5IJPO6/xlmSa1aL9mMJI/4PR/ftgnmSluw3XDvLg3mWNDJzgnRfcFZ
         tzvOF0clCEVJJnqf1Jcmu6K5n+zpUpoUI7wSKaGN9xISDeb0SCM4Pb5BzfHwXGIcsmxz
         dCuQNNbMmvvM12pkQG2s1NTLde4WkZl5GJSD6Qi1lWXFjRqL/8ZPFzD3W919SWCUasRL
         b4BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        fh=lnmtvAtDlUcISnbO28OHss2/hsMX08qfp5T7TuNqjiY=;
        b=KQHIn6KUFQjj/dFEUgV7mwKKm0ENy4+FTVs6sc4UORIABtRT/xoL7e4b05VpSnDSRJ
         gfjOovpVTusE+7+ctDIduIR8CVFPzJLuY/SGWiclY9GAPq/cK95Tic6fRUJVUO8H/R4R
         y2jmTeWYpRx04rpZGBdqmqjxL8yfkUFKVo1LnIBLaur//RAi+Pf8lBHhEJ2UkJzl+Mvv
         ZrN05rnhI1NxnIwXiM2LUgv292QIedmHPnvLT96sT3sS9ito6BZy85vBItF+8YBvQ0/A
         6agTyKnFxxiqByvb8UX85/xQCojXk9LlGZUc6Hhe8x55Z27HbYtjjdg7Mf/jwuhYttKP
         kIFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776030; x=1797380830; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        b=nfmpdkjQyVrdk/F0gruSuTv5wJuTldIoM0iuE4spdVrdk3BRsfsE2sZHjjZGRm/L/z
         9oRbVKDcaDlLqxkVwle4qDPl9GnhpsrZQIF6b2MYXSMB97alxXA8pCrqIEJq0r2BuXOY
         Nc+eOSNLxkm5jgfPGs9t+uCdWkr1M/IE/Olh3NE+GYkB403IVwfIMwq8WCte92qJzdDS
         QOvq8MIwtZiOD4oquNFmhRRZj5RNAO4mq3T3O6o9uqIUHm/qseSXIN1M6Qbfjw0yjxrR
         lrzLVoepmtgBP/lNlzryg7e9qJjbPO4LCWPrK5XGMpEiJe3IiHQAGOgMpaRPYZXZIB5B
         WhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776030; x=1797380830;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        b=ijRfIbWVWP8HDbBx/EfesITnae6rzS01lm8qIAzJAda5Ode8KutwbylpgHxkRJabmN
         9X+emB1+NbsgyWWnL9gAN/t5N1ZSpakspYC/bhhL7xXy0qhg2q+MFbTq81JVaopYPY//
         33h6CTJ1Hv61SSyZ95PBjINfcYFbADn2koN4A0c5LsrwhjmeWGqDUyzzPHtV6ivE7EZq
         80voFu99FLVoKvrj3bnhaAL4Dlqpo2+RE6JH0RctesRmU2H2H4yk96XyTHMBI4SKEmL1
         7S0GmOohYP4THAj6Ibu7ANoulIMudSGcSQveqhLv+VpXueCk0JdPZM9jRQrf54+hPkIn
         dyBg==
X-Forwarded-Encrypted: i=1; AL+hErGovJqI+9yRdRGSHbmMzxeYekGjX5RNorf+Dc2dlUpSwW6hqQ0CK8PIgBFeDcXZL0vFwMkSiVQQ4u6C@vger.kernel.org
X-Gm-Message-State: AB4q+uGPmezt3z15BKt3rBYzACIw3EMzF/N5zDSYelsWvin4quCwd9GN
	qF0prqSqQSYEwVVXw06NgNyMjeMmZ8OTZuRX9p17lek4Jd4in5WcSUoVzaluPnS8yZrQjiAkyGM
	iAsQejmi1+TR5jh0PLB9PdE8+huvvcfgykMfp1muIKg==
X-Gm-Gg: AZFdTZd/y9ndhaJ38tZFaEXzUloqNKBV7SnhmNQQu5vhAXPzctRxULGnkhjSVekdzrS
	j2oawMrxSjILH/tJaiLG8JK3aZFRGTmH1fk95FmZxp/dSLvImpKHGJ0AKQVgTIuQbJ5xNOgCHyF
	bxXTLtwP1nne32oj03uuHMrmGCJavaNf5aO13XTJS/8k18/BP/ruXackhxiIerTl0oGd/3sXLL4
	dU1MwerUzlKwbi2eMLPisR3b0EtS4KQBhplRNN5VFV2JvU/UTDMH4Dz3ESmdzm1qgPnwaabAWVP
	EIwpaAE/JjyJQhD7m+5pg8g4O+O/4xrMMRFATf5uWc/uEXO/YS0dayGWckg/iJJJstPrNEG8qGK
	bHCc1EFa6BMLaBhkr5PJhMW9eTy+RcrztTt+vE8NWc4pwutTvkQg1zBu7ft7rangBY2zfcjSIUf
	2NHnawueS5TfT9PnQ4dIC0jAG5OJY=
X-Received: by 2002:a05:6402:5d3:b0:6bd:3bfd:abcd with SMTP id
 4fb4d7f45d1cf-6be65df1597mr504482a12.21.1796776030672; Tue, 08 Dec 2026
 16:27:10 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-4-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-4-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:26:58 +0100
X-Gm-Features: Aa3M54qHym3biE2t3URmKcysADmvKzPhgx1jhwRTaMb5ODRYAJH_JL-E3_G7DpY
Message-ID: <CAOJNxRLYTM=JwjuGHJH-Ofove69hVgw7RUQU8+o=ytoWxes7ig@mail.gmail.com>
Subject: Re: [PATCH 4/8] libceph: skip only the rest of a revoked message on msgr1
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> ceph_con_v1_revoke_incoming() skips what it takes to be left of the
> message: in_base_pos less the lengths of the header, front, middle,
> data and footer.  But in_base_pos counts the header and the footer only;
> the front and the middle are counted in their kvecs, the data in its
> cursor.

Reproduced.  With slow replies on ms_mode=legacy, base + patches 3, 5
and 6 (this one missing) logged 190 and 198 "try_read bad tag 0" /
"protocol error, garbage tag" per 2 minute run (and ~240 with base +
patches 5 and 6).  With the whole series: none in 4755 (1-byte writes)
and 4566 (64-byte writes) reads.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
