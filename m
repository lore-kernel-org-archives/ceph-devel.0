Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798119029;
	b=F5tIFZDjLf5zkaQlJISilGbUfVSuOyacf5ZiogQnzETAzy/OPe5x63c31cbns8bNGlnB
	 CUmAahdXU99nLdH/rUDHRrF9hUBhp2KqrS6BnpJNntSZ+m3yruMLMoucZZSKIJ7B7eSCU
	 53h0gphKrtnuxGh7m6u8Bz9hE0qYmdAHBb5bmcGrFex6VJKFWslwvVkp1CED7qRIftFHR
	 bR1OqPQuyi6vqSRzMgTnjNrdzEPjuH03KNTSfA75JOQAdJhkRmOD0/NbSFDGGDIZsd+M6
	 dnrRFZ/EhI3FYqQ0bEEBUXdATxpqPOB/Cfok07S5UXqg9p7LK6IN6RAqdozYYI5L8Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rLETk+rpHwSeCgoHEmgGUwoCcPA0zCCXfdspi7xcrU8=;
	b=j8uQIT8SW2MW5KIxpCnv9d/hNW40scYXKu75x/1K5UcSuV3qZkKqhenbB+kCOsZ3KhMu
	 uFRbI/r+gxHAnep6kQ8NPcw5xWqZymxC03glWmv9JmMNS0fzVRyA8E1WXV/zyhwKnLt14
	 fR5aqd1+5DwbfyIDGFYC/xHuftPD02yHinSs/bfmFz/LYHR5IM/JSTMWrEph2veLWck0a
	 X8dRu+ULfr3xGCApNWaLRT5fS9iUQ2Tx92d9eu8/95Gp7xrG1mmx6bLFdYeJvnhPZaoZJ
	 Lj9b8XIgIkG7aI4baK6u2Amd2zaFbUyyBUB5kYeKyDeVWwNdGY5RI5iloyIqefk+KmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SICHnixL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6EA606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SICHnixL
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a36a4e133eso1262391241.2
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:30:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798119028; cv=none;
        d=google.com; s=arc-20260327;
        b=FxZNUPsgxyMDGJ4HJiNaK2PODsL0m3Xlzg1TX+guP2Gfypi4wDV/4fdOXSKgMTO6u1
         o/4DlFBtOWfBOzkshiXgc46DDfnbZAib9MtCXVR9aYUqQ3r53vuQ8fI7oZi6U9OTDD91
         wr00UlqH9ZNgEsaV3/u+HoNL7xcV1kpMRAmVyGnteqaKZQz8gd3FIO+9ziFTqz6gKd1f
         +J+lAhkL/DnGPWbB7s5KrgCF+/Kd8WO6lsmaExxrtzqhXFnp2yKk1M2bTNawjwv6PR9C
         dvf7PRLxGHK+aoixuwO2CNJ60XOXrtSc/0BDOyUdOo2mumiRDZHHfyFV57fHaliuPk1R
         T+IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rLETk+rpHwSeCgoHEmgGUwoCcPA0zCCXfdspi7xcrU8=;
        fh=InTIOrcPIKQ09N7H3k23J8S/+q+ZwG5MJatI3SwcxOY=;
        b=Z3zxzT0YnkuLVa04JVR3tgHJZwU9/mtHpdWhgsPAyYb2CN6cMdgaSY1vKEINwX6OZf
         NYFM4bcEVJZg838JxdIop4MahQq2bFZyge6l43xBEo6NPX5lNLbnKVPt2w07sX4FmDRF
         le4SEk6xtowQtZoHppK1PC8y8cCprlihEDYaR5NPiBJCensnuUuqBKIK5TW+WFailKqe
         xdJEscBwTbhjossNdG46m3kb7CwZ1az7maevzbJbo7rbdHITiv6omj9svQARjjeNvqTR
         UDaippfAxcb/X5xs5Dq+dieHg7JGGZN9Qi/RT9fr5UpBH9BuJ/MpV6CTTkxtTocBrXrg
         bSdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119028; x=1798723828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rLETk+rpHwSeCgoHEmgGUwoCcPA0zCCXfdspi7xcrU8=;
        b=SICHnixLOxwarARN/JRflYPhRNd/O0R/LJ3DBmv/wxdvDQb+oeSpHFe1Vt423sQEIA
         qBxh8NiTyFnsXTqw4ZTiUQOjdrtUgs/0b2tE6Cd0SscOZX5iqlZ9HUsnxMe2zmXuzMlQ
         4/1dNRWRrMcFxz1dOeg0f6gWhha8gqElWaaT02HB/rVIlBa7rmolTV0GpJJgXraGhUtC
         nDwqV5LTthJaN8fcyowKZHdRJ1qu5zq31M5K8OnCWl6/ivTpzyHeds19MlBJBDo7CBHG
         4adH8ekbXxy568w2flG5QgxICjBcipVcDFOu4KF6XqzOj5+Mh/NoBsYXe5jLi6GgBta5
         NCQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119028; x=1798723828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rLETk+rpHwSeCgoHEmgGUwoCcPA0zCCXfdspi7xcrU8=;
        b=a5AR4/anynqg29Fkhq4I/R3BIVJu8junTgPZzjYKvcNiPPWVHIKzaFry4QOxS913DM
         tkFvpFykKdJGwe6PMziGr3C69kxMENRcEy1+CG7wM+XqLtYpkvRxDdq9eE3V0IxHL7Ba
         SJcYNPyyLDOsY8wNtg55ujQ0oDog1RPLCl2eBOV5KiqUylgzIQEjdoOPfT3abp9eMoGZ
         5nhCcIlI5ibzxeRkI8s/bFSOgPwsD5P350b6qoWQWkETnxZhUle2BMzHliIxsDJz99x5
         w8i3tSdLMdcdNA5TvaSP9h2tL0FMT1uOHnQ6BfDH7fNY1pEd/4DWNC6iN0nHgP0FPliT
         /YOg==
X-Gm-Message-State: AB4q+uEhvF0K1PbXLir8Ax9CupkZtQphwZ3ZjbcdEBlA2UcpjmVs8DP3
	D+IoxWMx9GNkFGVEcbSlDiutjMLq3LK0MlBoRj4go1usxzXhP+J+NYkZyCbHFWB9fysWLEdfjJu
	RVJEjgjQo1k8KyeaEyd6yFzVl80x0SFLh1ti0wtI=
X-Gm-Gg: AZFdTZe4PAhHs2+oaQ9zWVzZvU0PTDtC8ONXfaf7YPJS9FmREikN4XiefH6i0gOQwmN
	cBqut/98mXy1kIGzQMkLNBRS7umgBDS6oqnW2WMEFHD16fprb6Ej4IkjIBL07IX1VbeUL+CPp1r
	ds0b23+59/nEB404ircY/Dy5ck8XWDUsaB/3gybun2QqSxz+d45XfJ7SuofHhMUYGpV3P+7T9r/
	c+hCtVt+pd3VXLVMMybZx4NCvbe7Cq4QL7or7E/G2l2SnjcR6FA7SFeNtDP9urFfoKhuVYrLAtu
	G4eNaQSXFgjDiuWUHnRJM27gpdXdehVN756x/AGstPKhOrxduyLDgbGXYjrbl8VBtRxB5RDFOwa
	7hy36tJGoOqSGQ41sRnJd1Ebm8nzIl62DEEkmPbK46petIgIwCGeUZPLrqoFJqZKROVDEsOW07C
	Lr8Ktgu3OozikYhrw=
X-Received: by 2002:a05:6102:1614:b0:7db:341e:8da0 with SMTP id
 ada2fe7eead31-7ddc0039ee5mr3219236137.22.1798119028293; Thu, 24 Dec 2026
 05:30:28 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221125001.2472480-1-idryomov@gmail.com> <5f992ce2-f769-45f5-a9ad-0ae6d887d3b2@gmail.com>
In-Reply-To: <5f992ce2-f769-45f5-a9ad-0ae6d887d3b2@gmail.com>
From: Ilya Dryomov <idryomov@gmail.com>
Date: Thu, 24 Dec 2026 14:30:16 +0100
X-Gm-Features: Aa3M54o4onQFdxqmFhkOc-uQva7OrWsdmSvXRdOP3t2RDYo8Qnb0YAdFTV28Grg
Message-ID: <CAOi1vP9+MDQzEBSnfwibM2yEBDkUEA7m-Gpe-+KfL=k0Weo1Jw@mail.gmail.com>
Subject: Re: [PATCH] rbd: don't load object map for a snapshot of a clone
To: Xiubo Li <xiubo.lee@gmail.com>
Cc: ceph-devel@vger.kernel.org, Dongsheng Yang <dongsheng.yang@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 1:39=E2=80=AFPM Xiubo Li <xiubo.lee@gmail.com> wrot=
e:
>
> Hi Ilya,
>
> I tested this on top of current testing (52117d176e39) with a KASAN +
> lockdep kernel and a vstart cluster, base vs patch.
>
> The base returns wrong data after a flatten for "clone@snap" and, with th=
e
> middle image of a chain flattened, for rw, ro and @snap mappings of its
> child: zeroes once the parent image is removed, parent HEAD data once onl=
y
> the parent snapshot is removed. With the patch all of these read
> correctly, also with the reads running during the flatten and the removal=
.
> A standalone snapshot and a flattened clone's snapshot still use the
> object map (no OSD reads for nonexistent objects).
>
> Two points:
>
>  > @@ -6938,15 +6941,15 @@ static int rbd_dev_image_probe(struct
> rbd_device *rbd_dev, int depth)
>  > +    if (rbd_is_snap(rbd_dev) && !rbd_dev->parent_overlap &&
>  > +        (rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP)) {
>  > +        ret =3D rbd_object_map_load(rbd_dev);
>  >          if (ret)
>  >              goto err_out_probe;
>  >      }
>
> 1) This leaks parent_spec if the load fails and the parent overlap is 0.
> rbd_dev_setup_parent() sets parent_spec in that case too, but parent_ref
> is still 0, so rbd_dev_unprobe() -> rbd_dev_parent_put() only warns about
> an underflow and never gets to rbd_dev_unparent(). The base isn't affecte=
d
> because it loads the object map before parent_spec is set.
>
> To reproduce: resize a clone to 0 and back, take a snapshot, remove the
> snapshot's rbd_object_map object and map the snapshot:
>
>    rbd: image zlk14526: clone is standalone (overlap 0)
>    rbd: image zlk14526: parent reference underflow
>
> With a counter in rbd_spec_alloc() / rbd_spec_free(), 50 failed maps leav=
e
> 50 specs behind. The same happens when mapping a child of that snapshot.
> Calling rbd_dev_unparent() before the goto fixes both cases here:
>
>          ret =3D rbd_object_map_load(rbd_dev);
>          if (ret) {
>              rbd_dev_unparent(rbd_dev);
>              goto err_out_probe;
>          }

Hi Xiubo,

Good catch.  I have slightly refactored rbd_dev_probe_parent() in v2 to
make this parent_ref thing more obvious.

>
>  > However, if the clone gets flattened and the parent snapshot or the
>  > entire image is later removed, reads that previously returned and are
>  > still supposed to return parent snapshot data start returning zeroes
>  > (in case the entire image is removed) or parent image's HEAD data (in
>  > case only the snapshot is removed).
>
> 2) The HEAD data case is still there for objects that are all zeroes in
> the parent snapshot. librbd doesn't copy those up on flatten
> (m_copyup_is_zero in CopyupRequest), so the object doesn't exist in the
> clone, and a mapping set up before the flatten still goes to the parent o=
n
> -ENOENT:
>
>    - write zeroes to object 1 of the parent, snapshot it, clone it,
>      snapshot the clone
>    - rbd map clone@snap
>    - flatten the clone, remove the parent snapshot
>    - write to object 1 of the parent
>
> Object 1 of the mapping now returns the new parent data instead of zeroes=
.
> A new mapping and librbd both return zeroes. I see the same for rw and ro
> mappings of a child when the middle image of a chain is flattened. It is
> not a regression, the base does it too, and it has nothing to do with the
> object map: the stale part is the parent link. So it probably needs a
> separate fix, but the changelog could say that this case remains.

Yes, this appears to be a separate bug, but in librbd.  It's also not
specific to flattening -- it can be hit with a snapshot on a standalone
image if a snapshot is removed underneath a truly read-only mapping.
The snapshotted data doesn't need to be zeroes in that case.

The parent link in your reproducer indeed goes stale, but the system is
supposed to work in such a way that it never becomes directly visible to
a user.

I don't think this needs to be mentioned in the changelog here as it's
only tangentially related.  I'll work on it under [1].

[1] https://tracker.ceph.com/issues/85639

Thanks,

                Ilya
