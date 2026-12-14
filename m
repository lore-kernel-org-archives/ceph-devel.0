Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225299;
	b=b3c/D8N75aQZhyUWXdaDEo7sMWjelFynQWNUFu0KkFzE8uNs5IosDqAM23Jw+6zY6knp
	 1bZjjUCbh+kGGF/AmyyvjBOQT5Gx0/X/JftriYH42hwecY1UjtJ5ggPYMeHfX7FtbVKae
	 EA+HCx2mCdnO5b0Ch39QOyJAICU9yEWTrn0MepvbspSHmOPHN9cgQTWCrkwTdUrW7LS3v
	 ynTygzl0fceV5sYRV1/WZOEylMt6pD6rJwHRxUsRre0mxLA6st+z0keHfTHLqwHdtteaz
	 SI9NNb5SBt/Y7X6BK5NqWaycfb6gkjHsGU54+bfcGLWAkt4pd+fdLohIPV/373tJCYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=as8++M96gwEvKhLVN1HleBhdwf5Comd8lUItLTFOfOM=;
	b=Jxj3VHm4ao+fnzsPbAluDzsuemMqVTrIVXutr8ivr9+6/4V+VotCSwStsg79s/AVnfX4
	 0mX9yapSmkw/uDkKgBnahSNwujr3uya1zpZMZfprDfKm5ovL6hU5eSnPBBhyOjQjXV55S
	 BU+peydgkNNHJxU6S9jnDKk40ADMNONohZcjhCURUtyxqZMKGdFsIJCSHFULCuaHJ+UQj
	 qcZJy536g3v5AzuwovfgwBzdIy0k48cZ6D0sUvAsNWUPtQgwe6tZ+h19Y70jDDiDT6IoR
	 ERw/yUG/U/2wO1xSw2c9CtWY87imdVFd8AdgXQD97A9/XCWiSVd16iIHZCy3qQgVArQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZBDYtlsO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819DA606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 05:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZBDYtlsO
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so4806478a12.1
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:14:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225298; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4iiS0QxRkmD5NQiPyM0X1vryGnlwSviXLqkFv9hridYczOi3Fezc4kuDdqAxG0yFl
         48MDePJQh/qlwbK3FPwzXs9Q/Lunzuje+6FlnwtfOqkS4Rsl5atk16fi20elqYRXG8xR
         Fe5aEG6pxndTKFfAvuDIJ91BqRF5MadUY+Qyf2HDZzs1gGhEC+X7dsW3C/cOGhzdmSRM
         +g9zCexLYFQVcIEmWEQAp6QWknbPSdGcY5RoxzAL8ibSMalfIvzq6kwSvAsDAolpnldm
         Uw/rQtCRqmhB4pyWyaHIx84BC4IHvUX+rnnmW+FSoxsaFf8eEWZawf5ZC6yV115n115c
         GifQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=as8++M96gwEvKhLVN1HleBhdwf5Comd8lUItLTFOfOM=;
        fh=J7rkkOgE9JmXrqg1/BHWm6K2GW1EPifCWT5q54GBH3A=;
        b=DqRMaTykAhB0fArBq+uE0YWXEJAZ4h+4r1O/xbEV7/w/MUiN0guLms9n2iTHlBBNAT
         qZYzkeX25V4htTwtrU4dkBNaU1b3ryrb4eFLGHD6zJ0AyPpE6qZtdQHzMhcSfh9u4bXH
         s9vtNH29hrnApOuPQv32ZAp2LPojqBUnWOufUbKo5/dW0i14GtORNfUy2YU1BSut2HDT
         c+CVZB3ufO4OJqlhXZLndEie40NSFm3VyPdJSMDARbPqtW8RI9KdjAkHdX3HbFyvG+vn
         Q9e+gfUfJWw6cJlMJQHRnrlB0avEdc4MOnNQFFzqFhvizTlhVqKfFCQ7SvnZPGLOv976
         5KhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797225298; x=1797830098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=as8++M96gwEvKhLVN1HleBhdwf5Comd8lUItLTFOfOM=;
        b=ZBDYtlsORSinIp/k5iKiPoQD3cfyqhw66tdnoc7isP3wTRigGCg3QBHhLhFCzNno2z
         +ZpPgoQEiD0CYvQQH7+yp9aPxoqVG/Lv9q1jROx8JQuOMDdQOtyVnZ6a7sC0MBPxaK8L
         uIc5zXKnpv/HSVKx7zeJWHiCwk84hVYnZsdRkHvrDU008KI3qWhHrxY9ore4jtsM8/Li
         03EM+sl9g20gh3MB/VbPHksDZCERi5Tlk9spxyEZe/50Y6QW+VGMGuOkKO4fDhwrHU8M
         Ev7Qsu5theMhtaPgF2Kw0ooif6WlrzNXRH527XuPavPKaafAlh7CP88dz2y9WwbKw5v9
         3Vaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225298; x=1797830098;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=as8++M96gwEvKhLVN1HleBhdwf5Comd8lUItLTFOfOM=;
        b=I6wlYE3dqMSJ0OR2Oa9rGn1VTzqyju4kEXp+N36CH42p6yVNscuB6LyqT4MDxMyajn
         nvo4MO1ByZzt/hO10KXluLe1M9YDbZfVodrsXmQeUAtpYQieEvInv9TSydCnS6VTHMfo
         z4+PkSFcjvKO/sZ5nvkW0Nab7ObjcrsoqA3zuSqttOKfb9ae54lr2rLJ2b3fEY8yaPan
         N/bgFO0FA3lb+21OXmLRO/5bKp4PvBaqW/tCXagOeu2ntuIKfpQXUKXBQOerb7xxH+e5
         Cuu8y1xhsp8f8tjD4GGI9nxAoombI8MJEv4N29kPpjNQSoOUjPq9yb+qBpId1uM15R5M
         +xYA==
X-Forwarded-Encrypted: i=1; AL+hErEIhWrlvNQNWHL//np5eYVs0dWtmGI78Jkz4xV6y1L24A4IM8AmTNMhlgbZqL0V/fsdQ4o3JyNmv6hH@vger.kernel.org
X-Gm-Message-State: AB4q+uECt4BE9qcRaZa6A0/V/cNJO0IZZgbTBGIvwyCAbKFTC9UivKcA
	rBiKq1ZQ8GdF0H3n3JYOFgZZb37/N3Zk0jd+QJdWSDZzMIiJEfSkd9rzno/baaaTBKCp5X7XcLo
	3ss/Ak/lMlzwLREcFTjYPwzf+xcFCTjQkxZVFjsqanQ==
X-Gm-Gg: AZFdTZf5a8+y47q0DMcnvVz4X5/RKJYrJcqVZKQ2TNMcwVy810EpWlLWlfG2k/LDuUn
	xLxnDxCuHn00qGjueUTXfuGcGnvTFfd9g60iHvwLHCCXvMcJPHFeGvN6v0S/09+g+RgqqNsNlhg
	1u6OS6ShgWQeLwi8ZppotF/OJc2QGc96jXSPw4Pqi2/eW8knxhuHb/ZinF0SKg6LMthpH2l9to7
	hgFXL3gF2juBeZdTCHQ3lnct5LE88jwjDTUP8eDFU40UgPmu+TX7Jeg9fTYDwCtgCWPeay6Mhso
	r/SHxMLYJ+B/Mam8J0Nb/8R/ns4NdtkWIk4mCSVm0ll0eLdhgtWGCDj3C3zTrLJLr2YRbqosw0G
	/FDOwad0NChuvJyYVquHWFA4iLKzGLsaRAzV3qq7kpbQGVt45jEOjZqNa2jKyUgFwTyrWaq5Ufr
	yL65JLWCjL97y9MVEM48q5Y0q/Q/E=
X-Received: by 2002:a05:6402:1d52:b0:6c3:ad9d:f3b9 with SMTP id
 4fb4d7f45d1cf-6c3ad9df562mr1984803a12.11.1797225297940; Sun, 13 Dec 2026
 21:14:57 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com> <CAOJNxR+VgZCzPBTqaVmVM0meSaihrJe4Hires_3fU5u+kqfaMA@mail.gmail.com>
In-Reply-To: <CAOJNxR+VgZCzPBTqaVmVM0meSaihrJe4Hires_3fU5u+kqfaMA@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 06:14:46 +0100
X-Gm-Features: Aa3M54qUpEknQJi3r-nWqCOYWxGKKReB26lLcZj9Fg-I9D-Ja0qFl9i77JLD9S8
Message-ID: <CAOJNxRKA6irkktSqZp0jAAOapUs4__rZkbUa5u1+=HYiU=2p+A@mail.gmail.com>
Subject: Re: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max, Alex,

I just notice that this one should be fixing exactly the same issue
with https://lore.kernel.org/ceph-devel/20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk/T/#u.

Thanks
- Xiubo

On Fri, 11 Dec 2026 at 09:30, Xiubo Li <xiubo.li@clyso.com> wrote:
>
> Hi Max,
>
> On Thu, Dec 10, 2026 at 02:46:36PM +0100, Max Kellermann wrote:
> > num_split_inos and num_split_realms are decoded into int.  A count
> > with the high bit set moves p backwards, so a corrupt snap message
> > makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> > message buffer.
>
> I could reproduce this.  With an UPDATE whose num_split_inos is
> overridden to 0xfffffff0 the unpatched kernel reports
>
>   BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
>   Read of size 4 at addr ffff8881562513c4 by task kworker/2:0/34
>
> and with this patch the message is rejected for every count I tried
> (0xffffffff, 0xfffffff0, 0x7fffffff, 0x20000000, 1000000 and
> 0xffffffff/1 for inos/realms, for both UPDATE and SPLIT):
>
>   ceph: [...]: corrupt snap message from mds0
>
> Regular snapshots (SPLIT with split_realms, UPDATE, DESTROY) still work.
>
> One remark, not a blocker: a bad count now ends in "bad" with the
> sessions left open, while a bad trace sets close_sessions.  A SPLIT that
> is dropped this way leaves the inodes in the old realm, and in my test a
> write after the snapshot then showed up in the snapshot.  Setting
> close_sessions for the two new failures would be consistent with what
> ceph_update_snap_trace() errors do.
>
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
>
> Thanks
> Xiubo
>
> On Thu, 10 Dec 2026 at 14:46, Max Kellermann <max.kellermann@ionos.com> wrote:
> >
> > num_split_inos and num_split_realms are decoded into int.  A count
> > with the high bit set moves p backwards, so a corrupt snap message
> > makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> > message buffer.
> >
> > Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
> > for every op, before taking snap_rwsem.
> >
> > Fixes: 963b61eb041e ("ceph: snapshot management")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> > ---
> >  fs/ceph/snap.c | 32 +++++++++++++-------------------
> >  1 file changed, 13 insertions(+), 19 deletions(-)
> >
> > diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> > index 895968ab6a1f..479ee2357870 100644
> > --- a/fs/ceph/snap.c
> > +++ b/fs/ceph/snap.c
> > @@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
> >         void *p = msg->front.iov_base;
> >         void *e = p + msg->front.iov_len;
> >         struct ceph_mds_snap_head *h;
> > -       int num_split_inos, num_split_realms;
> > +       u32 num_split_inos, num_split_realms;
> >         __le64 *split_inos = NULL, *split_realms = NULL;
> > -       int i;
> > +       u32 i;
> >         int locked_rwsem = 0;
> >         bool close_sessions = false;
> >
> > @@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
> >         doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
> >               ceph_snap_op_name(op), split, trace_len);
> >
> > +       /*
> > +        * Skip both lists even for non-split messages: the MDS can include
> > +        * split_realms in an UPDATE.
> > +        */
> > +       split_inos = p;
> > +       ceph_decode_skip_n(&p, e,
> > +                          array_size(num_split_inos, sizeof(*split_inos)), bad);
> > +       split_realms = p;
> > +       ceph_decode_skip_n(&p, e,
> > +                          array_size(num_split_realms, sizeof(*split_realms)), bad);
> > +
> >         down_write(&mdsc->snap_rwsem);
> >         locked_rwsem = 1;
> >
> > @@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
> >                  * (with caps) and child realms that belong to the new
> >                  * child.
> >                  */
> > -               split_inos = p;
> > -               p += sizeof(u64) * num_split_inos;
> > -               split_realms = p;
> > -               p += sizeof(u64) * num_split_realms;
> >                 ceph_decode_need(&p, e, sizeof(*ri), bad);
> >                 /* we will peek at realm info here, but will _not_
> >                  * advance p, as the realm update will occur below in
> > @@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
> >                                 continue;
> >                         adjust_snap_realm_parent(mdsc, child, realm->ino);
> >                 }
> > -       } else {
> > -               /*
> > -                * In the non-split case both 'num_split_inos' and
> > -                * 'num_split_realms' should be 0, making this a no-op.
> > -                * However the MDS happens to populate 'split_realms' list
> > -                * in one of the UPDATE op cases by mistake.
> > -                *
> > -                * Skip both lists just in case to ensure that 'p' is
> > -                * positioned at the start of realm info, as expected by
> > -                * ceph_update_snap_trace().
> > -                */
> > -               p += sizeof(u64) * num_split_inos;
> > -               p += sizeof(u64) * num_split_realms;
> >         }
> >
> >         /*
> > --
> > 2.53.0
> >
