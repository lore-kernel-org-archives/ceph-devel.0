Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718684;
	b=JIEkkRknmagIMppXBKNwBywEx5dSpQ0cmIv7piiWMEKLk+E7ykQrV1UnLxkHKPagtRWl
	 DH8yoCqbRdObJfcH8MIw/WNDUAvE2cmS7TGd0CkxuASDyuQpQQacamDCvnEvVp8S2l5d5
	 dISK0aSpHf9O/2TQS4fbEN0WVbz/KiaafQAFOG1o/fRJO7v8QxCJjpuqD68k4ggM2I0Ua
	 IE4ytY1CSvgyESpF0YGOJF+S/ajOniJxJS1hhLgkzk3X0WlAg8gD4iE8examPHOGu4Lcj
	 eCCbpFJpSdIeH8K586FH008JH+imrzAIVvX/hGgGQ8Gh2sQP92gpBPRTdO+RyZDNFIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
	b=HYLycavauSduQ5L+I+ksimBxuI1TByr8dHUFROwP71Ob3ZwTU4NgEZTENUkMdqLV6Qq1
	 l9VArPWVAJ4hJlbsOUWrrcZ+Y/0rmWx8Exl3+QH1tfr9Qjr0ZvqAMOvCMUWTdNoHZJn72
	 nbtKrqmTD3nXw3fXSoClTa0CAcabOh+uCYB6Gpy4vHcHdsWF3qpUQU3k+lsaH6f/cXXcH
	 zFFKpv7/kWUL2raBKMyaCRgYc7iUwfNhtr0dE9Mxbxmx+0btluseHBU+R9QR7va+f/2OJ
	 yC0WQgIcHY66Mqd+NeVJBSjcTc+MYPcmUZMd9tHbnYWuuhpyA8kqwW6a5NFerDSSOvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="nRS/zJfK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD2E606A6B3
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 08:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD2E606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nRS/zJfK
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso5312332a12.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 00:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796718681; cv=none;
        d=google.com; s=arc-20260327;
        b=OQpKcTPWCM2XhBiFD6z6350VpA26dR5PiSaK6HzqHC8EuLco/x9NyFGr/0Sx8chIrA
         5vkluGKrLg/aPgjfeTlHLvwYIIMcc25aulOqIsZZNbRQBzlC01861iORcMb6yvVpsqGB
         i2Y0uOuQDipNXxxlyGh9yqgDDPkmcXQcWeIyCX1xarJ57yGyXElyi0CKiKsZoq7doDzm
         UOa9dgJZDxVc62QaRoLEEQCDFOAK5rNyEVLC/S2WGb8HRhMOfs7OEo7zSS2bo9oL//Zm
         qTiPXgzYollfg7zjQmEuZ5Q+54Qxdhca4MuOUR0WR6ziRjYmBsyowAID7EH1irlblwOx
         SbPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        fh=BdH7eZEpjO5KKmZiC3OQ1kpK1ssblBcUF92XELYxBmc=;
        b=omJekNS6DyCsdYmQvhvdyEI17oqRBvCeR2I5EvGUGVDkQxQQGzzQ14eKr2Cq3mhRF3
         a23wYbRji+AraPynDNOu4yuIo9Sl19GRdwUW24UhGI5gh4khj+uUdDQuwDhGt+xZckI9
         rXYl/6ML1fArCfQ54pT6cjYMPbAPJthHkVGyaOuv4OUc2H4w3CN8tEQSz+7OmnG6xkJ2
         vlgxhfBCty3PE9C5cWkuv5CkeFfaZuAG0cEuk3gdT75zfbMobTi8N4mpdt5e64bhOdMm
         jkWc/KQPWsBsqEnI/D8q4jFba/hCazoTe+M7m9JbnGjtPspAq6DQE9CLiy0JoRynJbO3
         wDGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796718681; x=1797323481; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        b=nRS/zJfKqyfKpOP7+UzUyzPTES4RSKz36plEiqY3YFZ7O4ti08VgsaiqQrlOAZ028/
         9SRWLmvOJP14XznhzzUXoeqvgVkWuMxZLdFyso0B5eFtPkEygtDDahaSm++AXUVk/m4A
         jCnHmEIoLercC/4L1Lf5shBMyuuClwuRMpXCWD7qmUtd3I5iLaQK8t4XDjtk0X6RmM+M
         P0qKk9eEZZCZr8U+zuWtlOVEOQBsZZtbAZzBPvpOdUDNsyCglMjHAmii6oTmXEWTm0+d
         Os9xdL7SrUzZYeYafADAZl/m5G2Z1JTYM4iF0W74Mcsn0rIo9j0xntdw6kyA8HzbS9IZ
         Kx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718681; x=1797323481;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        b=frEhyR/omopXpznaswTn4l4It/forsMAvJH5yogSqGFiI/WKlu5+ABwgUOBkMGIFq+
         P787o0Q89bZHli98Jlyv81PkFZG4VqrY0+kqhMWeSDGOluJoa5xRp4dhKsTgz2zEFfdC
         2x4zPif3JTvwOVqzryCksPTpZdTMt4paZO8NNMLDv+EC9Hravay2mS3gEBgBOaBeZIWu
         unwZryL8Jwnarr/Z3gDh8FyNqgj/UK8yRRGy3aQ36zXPGBxwDy/5sycbkb4ORdHNvo3e
         gOJy1sqNLZecdkatbEdSS6QBUMZdRrDFbAgPUhGma10theN5Hxu60RGntqZEA8AcJIkr
         PSuA==
X-Forwarded-Encrypted: i=1; AL+hErH4g7eGraHu6wieo1czKT6jI3EQExlu/x7ROj/2iKyNRbwdeEaAVJsjWmTh0GBmWW6lfFn79XlK0rGy@vger.kernel.org
X-Gm-Message-State: AB4q+uGw4Tb07zwuv9cgy9VMYmvGt0Wr6bWxbDckPsf3NMmQTgLLmZlQ
	cvVCnn2w3/0JcWzp7yH4C1eBQTqbKhdzMd3VX7NYPovci0VsXzhuQjkwZRER/xg/gYmQ/KwQHyL
	H65Cjc6iefcZFqHg+41ldEcWVveMOo8KFZwQ9nRzlYg==
X-Gm-Gg: AZFdTZeVYn06rpmcZI56p2wiq74WwatHGE4UUSE/pzSKYIItvW3mSWcxmG93Wg/D2Za
	R4mZR6UMbeGPZnwWBeOONF86eWx6M71zLi9sEvViianzJUQX69MO9kBnZ+POSth1X+a3+Wh7VDk
	ujsnCLnmft3D97vZjQN/49eZy5ITfrvzatdUYQjsHzuKUbgOLQrIn653Tg54RSXCQABfUn3Uc86
	MkDCB97XONHdXzLx/0WMUelVfrW9Gc1colVEG6PqFKR7E5BFIxCmIOHWHeZEfejUmBFgTJUUNQG
	Isg+Te0GlOPymv/Fkdxbv3OTK38r8QfzQJE6dF3SGxD3rJkus6MFCijpXbdjoioBpWtaZozmFXx
	vhyA9KvThXvUbhU7Z8jjG1fXQc86wOQtLOoo0Hj62aJW9E3Meyq2bnitOEI48VH+8T3kIlZ9+ZP
	ejaA4exfgGNV2K39aeKk/sFw/fXMs=
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr7435071a12.38.1796718681360; Tue, 08 Dec 2026
 00:31:21 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com> <20261207134752.1539059-1-amarkuze@redhat.com>
In-Reply-To: <20261207134752.1539059-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 09:31:10 +0100
X-Gm-Features: Aa3M54qGAYIetgp-oXhEFO6zo38xVvFGyHW9ZcH76Nts2c_85mWqs-uAqLptw84
Message-ID: <CAOJNxRJ-zHuCexaxDOw1GMhvkYO26593kRvZFHTZuy2H7w3PeQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] ceph: tell the MDS when a closed file no longer wants
 Fr or Fw
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	=?UTF-8?Q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, you are right on both points.  I reproduced with two noshare
mounts and test-only injection.

1) With the close update delayed and a reopen for write in the
window, the MDS took the reopen first and then the older update:

  wanted pFscr -> pAsxXsxFxwb
  wanted pAsxXsxFxwb -> -

This predates the series: the delayed check after a write-close has
the same window since ceph_check_caps() stopped taking s_mutex.  v2
adds a patch that queues the cap messages of an inode one at a time
and sends the latest 'wanted', so the delayed update now carries
pAsxXsxFxwb and the MDS keeps it.

2) Confirmed too: after the failed allocation the requeued check sent
nothing, and the writer stayed at ~50 ops/s for over 75 s.  This goes
back to the original cap code.  v2 adds a patch that sets
CEPH_I_FLUSH_FORCE and requeues the inode at the front, so the update
reaches the MDS ~5 s later.

v2 also skips caps holding Fc, which removes the one extra cap
message per file v1 sent for cold reads.  Write workloads send the
same number of cap messages as before.

Thanks,
Xiubo

On Mon, 7 Dec 2026 at 14:48, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> The wanted-only update is prepared under i_ceph_lock but sent after the
> lock is dropped. A reopen can send new write wants and respond to a revoke
> before the older close update is queued. If the issue sequence has not
> changed, the MDS can then replace the new wants with the old reduction,
> so a write can wait for caps until a later update or the renewal retry.
> Please ensure an older update cannot override newer demand, including
> across revoke responses.
>
> Also, if allocating the close update fails, __prep_cap() has already
> changed mds_wanted. The requeued check can then skip the update, leaving
> the reader's old wants on the MDS and the other writer without buffered
> caps. Please keep the update retryable after allocation failure without
> losing newer wanted caps or prematurely acknowledging a revoke.
