Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888281;
	b=wdlZFObWLkYtSBdtmrw5DZF5VezL9/PyiA0PmfZ1PTNH7lZ9m1mE98+e1jrnMg48Vz4s
	 fOWChZ8lfv0LN4rZyhADWpw2ts8xEkGa0D3YJLMyxoyDVZIimzXEklSphxtmscm4im5/f
	 tQTbIw5IeMwwlWYSrXCtQq4apBVOYIp5wla3aTAls05lAVWbBiSccTaq+Hvz6Bf373jcj
	 PN7huVQSiMNvlHqdtANi1I+gZ3gh/FlTOLQyOQNfLVetecU9bjm4X1EyHTHRn/UQ5ziim
	 LhGARKe9yYWMR3Jatf6Aaln4Vx/LtOva4OmLCAO+czdOCbyMx5vkwS/2AQwU3tBedqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
	b=MVEa/ZsnXfDXuwgYC+wwLn+VrWvjJEUNwcZLFLgmtt1m4G2aCZNwou5/kBMK0zll4mSc
	 sTzTM8Ijqa0dmpMbHr7r3efgVuMzG1F24df7gbKe8fZRHjSwuUUWsWA67Ubk6zwPqvl8l
	 6uOfuhq52iKkNdKwTPTXPU4zxwvN10Wf4U/9qz+brj/3wA9eWWCbl8tJQn+kGLjRZEhXd
	 IpM+BwPnoKe3rDq3LYgW0z46T339i3z6KafAgjWoA5F0y1a8iFQ1Y1pFxIEVB8qFPYTvN
	 TY4+KfMHUZGIKvvazd0Hfc07DDrdeY8M7VcI0gHAmWwYIRS2oQj1bOOdfr1gATsVnqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=LxCurPNR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7284A606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7284A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=LxCurPNR
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52748f6330so52966366b.1
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 23:37:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796888273; cv=none;
        d=google.com; s=arc-20260327;
        b=KHjjogWG+th1hM4sFLzrHQ7eZFdTN1VuhzWwslvU+C37ZQ5qzOZDy03D08sDHGyFHa
         816pSEM41sru9ONGQQE53jPKJ90cSLecmz8M1c/9LAZKKuFNi8zyYoLw6pY1Ggji4lWn
         S+po7k2+CGnASambEfI1RrWxXqaq6601gE1yIyrrOtf42rXEhcP3jI3FDPzVFDWff8HX
         Kr3fSEQxBu52LBstKtJVbWdkZpw8AoNsr5Ipx2Am8X7YKTbvA5+sjdL150vL1Q1cvn1P
         syLHKvBsSEhWjwB9WYU0rOMFudvRBEBJEyuDDnqLdNmOj9KSr0JafHMOSemXoE/tKdFh
         clrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
        fh=Zyz8qNBLTYdW8cb+JLHcezdZthnp5xicouI5qGdmzF0=;
        b=OuGAsZF5rcRcHNDNM92feTr0RbI9cRJ7/rqkGJYx7WyLbLbQEOLnIx3LHnoaF9ZBdL
         IYFPb6IMh8FDR6VRfSLDoesBzdzRn8BRfOeG77VKJQXI0t6UxGvFlJekq+BkjMLtW5gG
         ACuOiB5mWXsjs/W2+Z1iyeB6ud3uTLdzcQ43FGL6IInpKhkH1rJW4H+pzvnT0XjgeCG3
         9esD3HiNUjw5Vabmq8+RGWmrU8X4er9nrhQaoKjLFsA44UXs98Q24drtSUgFfnm0ckK2
         kO4ePdSXkIEwNHaaXOeBGhnSh5rFAZJOnBbT8mEZa1I8/EeWuCf7goZYNVmblo/6KEJJ
         2c0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796888273; x=1797493073; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
        b=LxCurPNRoCcNb8FQ1yoea6arZubLvojkpInf976XASiYO/RB3xT4lsKb13QJfbpXcJ
         YSSQ/zJNhxta+4IloPd15tMdzDbf9aCsRHGQ1XaQHsZlvyUfxp9jeGv2dzk/FfkQP86Q
         t1WmKuwsezE2j7DBNFUszY/+8iSIxWwQ5Hok/PqRhPF5sHFJxn6yTX9Qps5luEY5zp6J
         UaGm7YgNI/SzXHeDEb9OTpBj8fBk7V2evlViYw85f1HRD94vaoWKNVRdnpk7/HGBc0v8
         SFfR3DwvZxdpySlrKE4JD1Nmg+5uYDVC/CW42VByQzII1PT9FsBG4H5qVr/eJVRhI6mo
         QLAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888273; x=1797493073;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
        b=V8QpmhTYkpInb/6Xgd29WvRQ1ls8asE4kYNhYtlp+iXL6OrAjBR43SnRsXfi9tn3TV
         QzBqgZkfeVHGY8zp31Z9mfpGl8L4ApTEz3eNtPGuotN1Y6sZ4ZqASe88XV7AKx6G6+TZ
         tHbqcvFGKoAOM70E1/X3NbDMadDEXSTldT9+ip8POJ7g1Rfn714yOI+immzE4Mb09mMa
         4al2uoXibwHZPLc8mpuytIP5m7SSkN1nNK0vbKeQlh43ppPsupfOrBlrUEL08EoeZek8
         s3NHJ90ekKV5oKcmH34dSgkcfo9qgvom8TJ+/ROEVLDRjtZmkPoIwRzNM3ZzU9GfsieF
         9CCw==
X-Forwarded-Encrypted: i=1; AL+hErG9X/S8bi0X5ULGyoX+QXQW6D1iTZRhH8V1CXZ9fXMFiE48olBj3wl9ltYfsitbuJ5UY3iZvsgI/ezz@vger.kernel.org
X-Gm-Message-State: AB4q+uGxnzsxTAniVMAn/yt6Z0Mox37fEHs90vVOPgVMIrHnz9V0SgkP
	lgSljACQYtst4H6zywgG5C+gC+kZ9U0eIm+Z03wBInv8GaSUKwaSxkMYhjSmzol+GkuCUc386BK
	3TKyZlKJn6BBQ1V2S5e4VlMyRNuWqHauIxhfAocLaIA==
X-Gm-Gg: AZFdTZeREbktuUP3sBuyIkqSLt4Ivb/9qd1yLfOncQs6x0bqZ/PouIiu4UmOl83ukqW
	SmtdgXn3u5pPMNkV+3N2fXYOmxseY0WIYmP2bKUwOZPc0cG4K3o3BZ+GBOWbKXPVQzaA6pMoVPf
	09681o5MJ5jyTT+3tWPg9ovbxaQukSqlwkpL+rMoWJdODowttJ1p6RmPCiQ9sqEkPg2lQs9lFEk
	oWWsK9s7krZkSzYIHvflrmxtnIpWJYpHksShbghvBr6kh3KEj0gSyg/sEaGQV6u1S8hUTpBJbMy
	sRhFkv8lg2ntJs7VVrYHh1/6nUVN3s7hM+K75IMiEkqCOgLYI2oi0BNEmVjTQUAKzuwXRPaP8L6
	YeGMrBXGRThvHsZbsVvTpYYcujpcH3bdSKeZM1HGOJEeRCQhM5l+ZA+D2a+LWm5jCwvN6yMT5OZ
	m537lYWEe7JH+oiRZWXfgWQKmMHMI=
X-Received: by 2002:a17:907:3f91:b0:c52:7db:cabb with SMTP id
 a640c23a62f3a-c5595a97985mr422695866b.1.1796888273659; Wed, 09 Dec 2026
 23:37:53 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com> <20261209185928.2804456-1-amarkuze@redhat.com>
In-Reply-To: <20261209185928.2804456-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 10 Dec 2026 08:37:42 +0100
X-Gm-Features: Aa3M54oOEi1XGTDUS6N24xQQ-ad5gKg2erKIFBWYcMSv_TT_uAnuE8NX8v2qBG4
Message-ID: <CAOJNxRL6ScNUgc80305oy2KEhTMOys9YeaSBaWZaQ1dEn5sLUA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ceph: don't let a mapped write overwrite other
 clients' writes
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the careful review.  All four points are right, and I
reproduced each with three kernel mounts (B maps the file, C keeps it
open for writing, so it is in MIX) and fault injection where needed.
v3 fixes them:

1) A busy folio is waited for after the gathered ones are sent, and an
error that redirties folios (-ENOMEM) is returned from  ->writepages,
so a WB_SYNC_ALL writeback retries it.  Before,  fdatasync() returned
0 with pages still not on the OSDs.

2) dr->base is cleared for a lazy I/O range.  With init_on_alloc=0 a
lazy I/O pwrite() + fsync() oopsed on it.

3) The single-folio path drops a folio written back without Fc too.

4) A write fault that writes back an older snap context's folio faults
the current data in again.  I could not reach this path in a test, so
the fix follows the code.

I also fixed a few more:

- zeros of a punched hole or truncate are taken into the copy, so they
no longer go over C's later write;
- a page pinned by O_DIRECT during writeback no longer loses the DMA'd
bytes or goes out whole over C's;
- after a failed request only what is not out yet is resent;
- the copies are charged to the memory cgroup, and -ENOMEM in the
fault is VM_FAULT_OOM;
- kept folios are gathered across batches and objects, as v2's msync()
of a large mapping was about 20 times slower;
- new patch 1: writepages stops again at nr_to_write.

Thanks,
Xiubo

On Wed, 9 Dec 2026 at 19:59, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> In patch 2, fdatasync() can return success with a tagged folio still
> dirty. If the merge batch stops at a busy folio, ceph_writepages_start()
> can release the remaining folios without revisiting them. An allocation
> failure has a similar effect: ceph_folio_write_done() redirties the
> folio, but ceph_merge_batch_flush() drops -ENOMEM. Please retry skipped
> folios for WB_SYNC_ALL and propagate allocation failures from both the
> batch and single-folio paths so writeback can retry or report an error.
>
> Please also set dr->base to NULL when ceph_folio_note_write() sets up a
> new lazy-I/O dirty range. That range has no saved folio, but writeback
> and cleanup both read the field.
>
> Without the cache or lazy-I/O cap, writing the changed bytes doesn't
> make the rest of the cached folio current. The merge path drops the
> clean folio; write_folio_nounlock() leaves it in the mapping. The
> single-folio fallback needs the same invalidation. When a write fault
> flushes an older snap context, refetch the folio before using it as the
> base for the next mapped write.
>
> Thanks,
> Alex
