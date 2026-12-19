Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797655228;
	b=TwubBlvILHqcQ1XNqPsIU9mDAKh5mOW4+jnEaVsYlr9lBWWxRsdAlXmgcjOIyKeYdIxL
	 vS6QpLpwIgMZBReEpFO58S78T6Y/6UapeN8G1sLpeCd7fbevlOSR+UkSu1BCebiiR5aEX
	 XJOD2xWdZzwzIdcIGeEzhuAYwZw30noqT2iZCypObDe5eDHYlD/eGwIZNK48h1Ksj3SKj
	 XjOxdzhuJOKF7bvDtq/8y1Nq6JmE3x69nLBl9Ksq+Y7ZO+/pEQZkKQQsMTZry6/CGUhpL
	 hjQD7O4JzHyEKwvryxnUvGXRiTWimmjsWUwfTGcdHrp3vJREmQQHS7z0/UlVuoMbdJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
	b=S38Sfh8aGLLcGmgUDT+mEhAcaeWAiq0FBCgAQLCWz6aYqHUwpurwg+svS4aF4d3tydHj
	 MFulaiXOKK891d78fCbyODZj+oNTxCxb/xDObFNji2m+e3JnNGW1OI3Zai1K9NPn/svkn
	 yAajlo7VU3driBn6QAEUdY5KpiFTtIfayxJfyUjg0rGDP6+PxLWRemn+gOSoAv81hGv/p
	 GH+512Wuhj4H6CfC+lOUscTxKBDgmqxAuLAaLoDWKlya9RPRkUgJ9udioZBMYCbj9MR/V
	 oFSUApGFfn5yfk59/Z6jr2/iHbuDvgM/21QM21NXbmDnItzZ70DthkxHv4vphD5NWqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fEhWBYLw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738B0606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 04:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fEhWBYLw
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5678b92ac1so383298866b.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 20:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797655221; cv=none;
        d=google.com; s=arc-20260327;
        b=haaApMbGMkrz6Aejs1sltyTX1tobU+z6YVThHlhcd6D1Jxz5OuPivRrDqT8o1ch2hS
         /zYUp3qVdksAW3bAhgTptrcuHik1mq4VmTNblnk0xpVVOtKWjiEtDQ4IOy6ZUotF10PB
         32y2Jt4p6FEw1O3DuH9bBfxgtAC+37InG4/SGBeyoI9HyYblA86q6KSykcdAlH3LQCV5
         TAA+2hvjTArXsbT5U9cUM5Va0i0qZU4BSGPNdlgjOyiVIaXgUbXGNJFv1WGLsUGeweXg
         Zt/eXYEfMqbaR7We67sdDMGOB4xJ36gFotTQmaKsRkP8s5Wg9XLMQmMKtzI5hiFTSnrc
         ztbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        fh=TMBj4lYD6hFBb4yV/cpX8wW6qY3t+Y+14F7jy891xSk=;
        b=rck4pVGnCmxVHGr6flNxrXm/K5GFI352VAObMX8kpSBOnu1eujTmVxyi2BMT1IBCv2
         5D9Q9AHNnC05JWMFBPmTUccR0PyO7JpICqGUZN9/1SOXZ1DYmvXi3pA19Vbpy3khIOLG
         Riv8FzuimtwOVop9BF7ex8g5Ok0ZLMnhBoeEXdo47czIkfry43wSpOqh9CtruQUA7d6M
         nKS1Iq5//zV8ZURRhCA8WeeZLfz3PVqnVAwFd0KmnptMs0+X60xoOBtAWbyuP9cM3YYs
         I/cmtVzm8hindZcGvdMHgmbGG08gBq2p4PzUpEk2XjJTIRqziV/GL2wp+hVNZty9CEtZ
         qGGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797655221; x=1798260021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        b=fEhWBYLwqZrGr00QlcPxwxVNGHtllUI35PNcBZryMxudQH/O8T8IhJMYA15uLx+jq7
         r/hQvqkDrtr2kd1RC/fYxbWApffA3L76PbYxI+ZQkLweKRofoU9cp2qcuS+ivyESCBM/
         eUK3MYJT2KQ9IfVoqh9b99BacMvsIXehtR6fGjmQ4amfJZCR8jEB71VswOxO0nyn9CKa
         /r9InutAOEU7VfebYJ++48PcgnVl2dBbtRjujDRGm4Se/ch8O3M5tb6I4j+E9XV2jiAz
         TPADtjSE2ouQXsaIzeJxJlvk5m9kEImnCDIv4bEKw23K9n/dzoy9tBB42incBH54yykQ
         jUPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655221; x=1798260021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        b=XqG0b7gxZBBYFFI2L2bUP8x7C5lcqvVSniADfsw/US9bJJAGAlvV+mi9nz4Xx0ATrI
         ukD5NaS8bFdQDQzWq38KD1U1uHp9LMaUYHDv1A8q1ClBNftfaRGzxZBe8euFCJnWD8gR
         Km7+J413yHDkqEfY2A+0S7JypHCbSi0A25PMbp4zeeGm3HR6Ittyc+O+gygaxT93BbxG
         sQjodRkV2JLvlRqqkbptG+kUWmOohK0+zaH/nK94Y+vHr9I7Tuj6AeLIn/KoCoah2sMB
         6N3bL6UaLb4ptu7r4V9KlytFTPc1kPX2UlT1m5n3eN1YZafoutDV3/Sp8RWS1nGy+RpI
         n5vQ==
X-Forwarded-Encrypted: i=1; AL+hErEEs++RELoeDiRzIHj+dbh0SohDasSsINZXMIEVAYObF6arDU+HoX5RxzD00KjEhwDToMwz3ZusluKB@vger.kernel.org
X-Gm-Message-State: AB4q+uFpn/DY6tG2rRzl1RiWnFrNsAxpV5UneBNUniX6R4meEPYRzwhM
	6Z6r5enbs1qwCEAvdpPjpjg0LZVDnR/QhSma9E4HV7ZH9GTeqBpJ5oSJbI0dIFpc8mTG9VQXHkx
	h1UQQ+Wls0IR5IWw0DEFN3jZw9jk5zd9wpSMIlmG7gA==
X-Gm-Gg: AZFdTZeMnaICkp6h22d+VDuaoizguwUw5/L61QeJ+p5sYDRxQGujZwjVZxnw1DGQUwC
	AP+SIY5cX9SjadrVUnVyRgir/MRdGlGl0T+yQCF1g73pwi8wzsNVsg+uqsLYnmDoxBPKK3xuwOA
	52Xma0YEq8EpuqLtbBaO+zRrHIkhqcHMdeZHu/IBrSMTt1SWeBUcv9d2Hro1AHyWSdVbzsvJf0y
	Wc4uxf3Lv1Kg1vu1rlpp26fBbCZqwjEpteP2ObPiyNmflln2IdK4HcI8ZgFihdm6PGjPM1VdGB9
	NX35GLbKdwX50eCE7qFPjBzdyaskF00It4F+5eAun+u77SZIHiEkC+FvGRfycbPMxPe0tLeTsxc
	zJETnuVl7TF2wAEuDMC8+8fEQ/P10KruaoFeitSeWoAVk+YnY4mjruB9BaCa3tkh4wTCa+Eyedb
	Av3ZVUC5LchiGAYFKhw8RaMOcXVSg6ZNMA5t16nlgHd9Wa6rEo6CXw7+nH9JatvpAGOjh6Bg==
X-Received: by 2002:a17:907:2d25:b0:c59:90be:188d with SMTP id
 a640c23a62f3a-c599c20d7a4mr22022066b.3.1797655220144; Fri, 18 Dec 2026
 20:40:20 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <47161558-3330-43fd-ba43-a41c57db507c@clyso.com> <MN0PR15MB53483E576C1D98EB6AC32CB3EC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
In-Reply-To: <MN0PR15MB53483E576C1D98EB6AC32CB3EC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 19 Dec 2026 05:40:08 +0100
X-Gm-Features: Aa3M54rW5xMaWWyz1dTN4DxnhyISmCSxw-ATTj9Ljl4mHJvF9ZnWKBimFh4Hh5U
Message-ID: <CAOJNxRLgAnx0GjDf7aw4zAGqyyxdACiC1j6by26OWK3KmRcaTg@mail.gmail.com>
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC
 pools over zones
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 at 12:24, Alexander Ainscow <AAINSCOW@uk.ibm.com> wrote=
:
>
> Hi Xiubo,
>
> Thank you for testing it so thoroughly, and for the fix to 21/25.
>
> I'll send v2 rebased onto testing, with your fix folded in and the two
> conflicts resolved. It will also drop the note that ceph PR 73794 is
> under review, as it has since been merged.
>
> May I add your Tested-by to the series?
>

Hi Alex,

Sure. While I will test it again with the V2.

Thanks
- Xiubo

> Alex
> ________________________________
> From: Xiubo Li <xiubo.li@clyso.com>
> Sent: 18 December 2026 02:02
> To: Alexander Ainscow <AAINSCOW@uk.ibm.com>; Ilya Dryomov <idryomov@gmail=
.com>; Alex Markuze <amarkuze@redhat.com>; Viacheslav Dubeyko <slava@dubeyk=
o.com>
> Cc: Jeff Layton <jlayton@kernel.org>; Kees Cook <kees@kernel.org>; Gustav=
o A. R. Silva <gustavoars@kernel.org>; ceph-devel@vger.kernel.org <ceph-dev=
el@vger.kernel.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel=
.org>; linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>
> Subject: [EXTERNAL] Re: [PATCH 00/25] libceph: EC direct reads, pool migr=
ation and EC pools over zones
>
> Hi Alex,
>
> Thanks for the series.  I rebased it onto the current ceph-client
> testing branch (52117d176e39) and tested it against a vstart cluster
> built from ceph main (0689d850668, which has the pool migration
> series): 6 OSDs, EC 2+1 and 4+2 pools with ec_optimizations and
> split_reads, a replicated pool, CephFS and krbd, on a KASAN kernel.
> One problem, in 21/25 (split sparse reads all fail on current
> testing, with a fix), and two rebase conflicts, in 12/25 and 20/25: I
> replied to those patches.  What I tested, all on the series plus the
> change suggested in my reply to 21/25:
>
> - Data checks on CephFS (EC 2+1, EC 4+2, replicated; buffered,
>    O_DIRECT, 4K reads; read_from_replica=3Dbalance): no bad data; direct
>    and split reads both taken (442 direct, 432 split in one run).
> - krbd image with an EC 2+1 data pool (read_from_replica=3Dbalance):
>    fio crc32c verify and O_DIRECT reads of 4K to 4M; 20482 direct and
>    3641 split reads, the image reads the same with 1M O_DIRECT and 4K
>    buffered reads.
> - krbd on an EC 2+1 pool: 64K O_DIRECT readers against full-stripe
>    writers for 30s, 3251 reads, no torn read; split reads that saw a
>    version mismatch went to the primary.
> - Killing readers (SIGKILL) while their split sub-reads wait on a
>    stopped OSD: the cancel path of the split ran 20 times (one
>    sub-read cancelled, one already completed each time), the split was
>    released, no hung task, no KASAN report.
> - osd_request_timeout with a stopped OSD: reads fail with ETIMEDOUT,
>    later reads are fine.  umount -f while split sub-reads wait on a
>    stopped OSD: the readers get errors, no KASAN report.
> - OSDs killed and restarted under readers: 21011 split reads, 915
>    sub-reads got EAGAIN and their reads went to the primary, no bad
>    data.
> - 9/25: with one OSD down (noout) the 2+1 pool gets primary-first
>    pg_temps ([NONE,x,y] with the primary not on shard 0).  Writes and
>    reads of objects in those PGs work with the series; with
>    is_primaryfirst_pg_temp() made to return false, a write to such a PG
>    stays stuck until the OSD comes back (more than 10 minutes here).
> - Pool migration of a replicated rbd pool to an EC 2+1 pool with
>    ec_optimizations, with a krbd image mapped (read_from_replica=3Dbalanc=
e)
>    and a writer (write + read back) and a reader running through the
>    migration: 423 writes, 82609 reads, no bad data; 24 migration
>    redirects, each resent; the watch moved to the new pool, a resize
>    after the migration reached the mapping, and the whole image matches
>    the expected content afterwards.  A client without the series is
>    refused by the monitors while require_min_compat_client is vampire.
> - A client without the series (testing as is) still works against a
>    cluster with the stretch_zones osdmap flag and EC pools with
>    ec_optimizations and split_reads: the same CephFS and krbd data
>    checks pass.
> - rmmod of rbd/ceph/libceph after the runs: no KASAN report, no
>    "objects remaining" from the libceph slab caches.
>
> Thanks,
> Xiubo
> Unless otherwise stated above:
>
> IBM United Kingdom Limited
> Registered in England and Wales with number 741598
> Registered office: Building C, IBM Hursley Office, Hursley Park Road, Win=
chester, Hampshire SO21 2JN
