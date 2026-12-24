Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798147726;
	b=w/SpZLR0MyclHTnMFcApYexxPgJcc1lHmz9xeceClwmF2vKp4pG2cnBC2smx+5dkbk3f
	 A1uSvGWGRdRfyh08jBeQ2wcE+Y7j96VhQmbGzU4L8r7iaFZGuEqWU7QdrJcurV3AUys98
	 BPXZD40y1YwvsC5edJpFZnxLvwHmSQs6rYS33Ocha3N5pUq1Or3k5zm7YxIYPrMQMIZjG
	 Vp8bl2MjZ5yJYYc1npb5uQxEOhADEKLbuFyxU1A3DEO1l9oIZvND/uqzzJA6KlIFjVdy7
	 wGe7m1z11RVEhRZTdzOQZjGKFCpyk/H6dt37wuaohhfzzguN6IgfC+EyjolHXkEiruA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
	b=sf6Yac75XEmw8WHarAEPyT7B/dfmr0i04XpAMsN8IfVP04rPFkLAkPPJ37GM0V8hhQSY
	 TXreywkxFw9evkIcw/qfYOpQpH/VcVNdBWDCMafkPxZRLl4KustOJ0hzJ/5bD8I/ANWNp
	 FnfT7S+KRW+dcHN9VqMRVtzA3CT0hCBu7BMLcLWU0RT/8Rj58HuhwQ6RRZoaLM/Mrf8t+
	 yseCQPYO9Lzn/Knk/+EQ8Aj7MinonXMOhXmTlyjcbRQb9FFCsZcGKMRrxyW2KT6DKd+f4
	 6Wsm8fKHA0O1d1W1wT0+n9OIOec0OdKKyMtgacwXCDbWXmBw49hwuHj2M1TyKrACzgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=ExiXRSV7;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=DLBnqSkJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
Received: from mx0b-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79119606A32A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79119606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=ExiXRSV7;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=DLBnqSkJ
Received: from pps.filterd (m0142701.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOEjKAV2391772
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 16:28:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=T
	beDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=; b=ExiXRSV7MrIrZOo7W
	T2TDahOWAC7H9WDxO7ZVwhPiJ20ZnaIcShVxZRH5v7JoHE0ZlwqKiuOcFMHS4Iim
	BuIu9nGytk7zHhn32DDegqoeDmwjzXAT+cUo6N0aI5hfvoKViNlcl4p288i22Mke
	IqRlQD/NeRlGUrSa+i53k47pkgDmXI7vilvXoEJ157TNS0n3OTe1mHCCGPfVD7oH
	p+rGNNa+c7F+6yVA0jWUQdYjMWBVavrPo8LNjwvEAuJMqLyNMIohgGyF2GdNO+wa
	LqH7WflRsbZ5hTjk7UFUF/9Tx5tdTeHjk4F6C+rg8CEliv0GKp2EtUBZGyCPbxys
	FSpow==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4js5edm67m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 16:28:43 -0500 (EST)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so2508974eec.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798147723; cv=none;
        d=google.com; s=arc-20260327;
        b=lWcEAqSgwNFIUyLZjEMduDKqz1BBZR9liP6YH3hhLRyat20Vs5caF6xSwim0xSWkUZ
         vGCpTI1seyxOHKrUCvJ5zrGV/jDsmawldHWb+DldjLUH/UYriLX01AvlLxnolzn+WWlA
         SE8WKyyWCljG38GtI1Gd8leoahwU9Ld62Y8DF4qW4SPckqUMQka1kqsRug1SrGObv1C0
         yf0UewswpMLEwAT1dmKntUIUt9FDZyz6C+zEqijlgA2JzsANeVT7SR4rSsTxJonx45R/
         c3qKe1aPSgZ/l1eZa5CTWrqKQnMrAPXVaiXEbL+jnQkPXVG/Ry1cHZdsh5g8USguYbhv
         p1CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
        fh=sp8TcWocD5tTwiMN0+dBUhWc37QGtIxY2XXdhB0SXqo=;
        b=ETvqXsDU6RKG6Yr/S/mCkiPy86lu+1YHimCdvgMEhJpHX+LadZmXyE87J+r7Y7t5Ph
         bBtE50RyBOInHO+nbHGzjYwkGe2H9ANkjdSRL5Me8aZaw1jo6BMTw26Z7bQxm1vL/kIp
         zjq0NDFjsTkm+8WONzk+Hf0GFkzlvyDzX6S4hcsul+B/aur7qoNxoMUCpNvTmclVXgRS
         w/eUbHuJc2xd4xmrEsn/p3/1HwKoTf906nORb72CxgrVGJoF6kaTn75C/+aELdvi6KZB
         Dg3Vn42MUnqPHyWkzg1o7U+g95vrOcRBJ3F2X8mVSxaYDtZyjgWV9ASXncstlXgBkkz+
         Q6MQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1798147723; x=1798752523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
        b=DLBnqSkJXO9WcqGmnVvTV4Uv2XreU9Fu2OEzx6jbo5zwMyd5X2hdXz/qSfBKABDyCF
         RnYhYZ0QlYM0MO+Dj+mvkxiHmw97vV8k+C3VLO2Arv1VJjqgVtegT0AA9qM4DaA3Qzqc
         m8azw/79UStBQmCtn8CbL1werzft7EekCvZb9PGH/ouiISbNIC0pN3XZyu4i1iMUAzKM
         Z5d0Iyr8CyngQQtjm4uxlhAYXrXwggaGdec5Tu25TDeBRn6szfYY14l4oUB/mvbu/V4k
         /wMxFwRNvU3dbVhaTSP4GZYuleY9tC2OUyN4lVKMpBFqfCQLD+ggP4DyVVzdBMrhdXzU
         pB9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147723; x=1798752523;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
        b=Zio4SjV4HOEJQnRoAE2zbgetFwueaAQPTR3yzXMW/Lp+seWRZ2N0237WCrPO3Jlv0u
         ID5snu6Bh5HM+AaPOJ9uBSbsiH/jo3OLKooDhmLs4NmFbPGFDbZ8ZVGGjS62xgkYP6ee
         1hI/Eq3nuZzQ2sVb/zuPRVjcnGq9k1hI+zlRxbz5PBGabsZFdgx4b3W+s67G/4mQYXBM
         WL++q8bgyMDvhN42mEPoEFOJUggorW+Y/jEjSU9C2EMsbZVvYYULJLPWjkiJAUO5bgr4
         gvW1UWUgmKcgM+GKTVqyvL5mJcTtr9VnLmMMOixejZk91h472ckMtwlzjJIXYAZ+UQRN
         enHQ==
X-Forwarded-Encrypted: i=1; AL+hErGulRGIGrR8RyJfOp2RO22treLY4ugGculOof77o0iAsqqy1v711hi+yG49ZpLKkOPtcO8kfHPm/ESZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFtrCu7YpwditSjELmZhq70riEsej22UR04h/P7uGgjADjNm3zr
	H8L0uNCj5qhEPyZQgkUhIaB++I1OqE4kz8Q6UJx9hYMGWVyHxNEL5F/DkV4+OA+nvTsCcG5rRv0
	YPZyMKXinTZ368NsGRxBXiPq22Qf4zAQRDObeHntcDj1w0rZUd2QM7lSaJJNqycEFGuG83vtKRo
	pq/kaxfiuToZbymyEp9lGBOqxOUzz3OD5Lar8=
X-Gm-Gg: AZFdTZc8JLzzCOKCkx2eFwSNZs06LDjrMw9aQ2+WTw4jX6uASAlmGJzoKYlnl5JGTGY
	Y7Imjckbo05v3cAg2YxhGZSa0mdp5aWlOXDUMYjCb2ic8pPtz4Tm2/dHNQUJMJ9UJHd1G0Kygg5
	tm5NRpiI4jCtWbgYDCiRad4pOVd5j5KgNF47iNBYio/J+B+VMrH8vVpWbPLNknhepVyM8y
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id 5a478bee46e88-38b145b4d1bmr15099074eec.0.1798147722743;
        Thu, 24 Dec 2026 13:28:42 -0800 (PST)
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id
 5a478bee46e88-38b145b4d1bmr15099036eec.0.1798147722185; Thu, 24 Dec 2026
 13:28:42 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202045041.130195-1-kj2864@nyu.edu> <CAOJNxRKcWrQ1QjY8qWNn4ZXZF4F+oEX+sqHJaECGo5LuBsDZqA@mail.gmail.com>
In-Reply-To: <CAOJNxRKcWrQ1QjY8qWNn4ZXZF4F+oEX+sqHJaECGo5LuBsDZqA@mail.gmail.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Thu, 24 Dec 2026 16:28:31 -0500
X-Gm-Features: Aa3M54rUwYVg4tpp1cCVqZWM6N2NxIhWLOXfwam4sS2rplsc4SpzZi5ZlxSrQCQ
Message-ID: <CAPqbLS3q7T4t-Pr9CR45+i7aSpqkQYYVWGyYZMZgho9rAQuzZg@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] ceph: Use unsigned types for snapshot split counts
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA4NSBTYWx0ZWRfX/ish3bo4VWUh
 8vfW4C3ILytQ59qb9DSjHqXuuXFbLBKb0+ITNDN1Im4LNwcXpNfPdVdBxusYMZ2rsyqWSQE+qdI
 l/9gwiJjSbdX6ols/0x0KWtpfAibtqe5+FjvcixPePjUVTJzj9Hm2PCfiuUEyPND7iXwPTBsr5L
 a0CALQo+4fnXCJ00nSnPXsbIwo9dvp7VGYbFy3r7Wt4wuY8yWVDOBQGxS5x6sYtWjzFUCBtWwz1
 i6ZRwqYPwMgkhbVsKCEBL/Oiphtt5VM7iLaJntswGKNuH5M5MDwudfcxPSsr0bllpWAfWJhTPAp
 SirEUMOyK6PCWaqL5SPc6j6uVZNAT+2BWTEZhbkw1DXe3HtzVs2t29RzEksWwmjQ4sqDfl6XYQl
 CNJktSFZBrqfVoInvguiempwHe9ShkOyv5tGZirrjV6PfNbgUUk7j8jR0N4xO4kA4a2GGiL8CdD
 NP09n+pSYBzQVKu46oA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA4NSBTYWx0ZWRfXzAvLujpl8Kyw
 J5DKfoJF/Bz9vwTcV3PjTuDYCJJvOuWsM4ITIs614ZHMjPlNt2PiB5e8FOCl4Bpa6bHIVnXRtZS
 887352trelJ/ngeYd6HB2652uQV54So=
X-Authority-Analysis: v=2.4 cv=M+fYuCws c=1 sm=1 tr=0 ts=6b2d8e8b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=CxnIfPQeirmdGRAfp5MW:22 a=m4ctf-qRAAAA:8
 a=VwQbUJbxAAAA:8 a=mZ7bt-V_mQBxI2l7WcAA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=j2jfHXP1PwAwKcBWPe_Y:22
X-Proofpoint-ORIG-GUID: 4t16wm-N2yeM4-JwcrcwfIw2I2O1AJi4
X-Proofpoint-GUID: 4t16wm-N2yeM4-JwcrcwfIw2I2O1AJi4
X-Orig-IP: 74.125.82.198
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 spamscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240085

Hi Xiubo,
Sorry for the late reply, I was busy with university finals. Thank you
for your feedback, I will tag stable for 2/2 once I finish my v6
proposal.

Thanks,
Ka Ho

On Wed, Dec 2, 2026 at 7:23=E2=80=AFPM Xiubo Li <xiubo.li@clyso.com> wrote:
>
> Hi Kaho,
>
> On Tue, Dec 01, 2026 at 11:50:40PM -0500, Kaho Jiang wrote:
> > ceph_handle_snap() stores the unsigned 32-bit split counts from the
> > message header in signed integers. Values with the high bit set become
> > negative and, on 64-bit systems, cause the subsequent pointer arithmeti=
c
> > to move backwards before the message buffer.
>
> I tested this on ceph-client/testing (3f90412e989c) with a KASAN kernel
> and a test-only module param that overrides num_split_inos in
> ceph_handle_snap() before the decode.
>
> Without this patch, with num_split_inos =3D 0xfffffff0 on an UPDATE:
>
>   BUG: KASAN: slab-use-after-free in ceph_update_snap_trace+0xdf0/0x12a0 =
[ceph]
>    ceph_update_snap_trace
>    ceph_handle_snap
>    mds_dispatch
>    ceph_con_process_message
>
> On a SPLIT the same value makes the client decode the realm info from
> memory before the message buffer.  KASAN did not catch that one because
> it landed in a live object.
>
> With the patch, both UPDATE and SPLIT are rejected with "corrupt snap
> message from mds0" and no KASAN report.
>
> > @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *md=
sc,
> >               split_inos =3D p;
> > +             ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u=
64)), bad);
> >               p +=3D sizeof(u64) * num_split_inos;
> >               split_realms =3D p;
> > +             ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof=
(u64)), bad);
>
> One thing to consider, since this patch is tagged for stable and 2/2 is
> not: "bad" drops the SPLIT and leaves the mount writable.  The inodes
> that should have moved to the new realm stay in the old one and keep
> writing with the old snap context, so the snapshot gets overwritten.
>
> I checked it: hold a file open in a directory, create .snap/s1 with the
> SPLIT dropped by this path, then append to the file and read it back
> from a second mount:
>
>   f2:           x y
>   .snap/s1/f2:  x y      <- should be "x"
>
> With 2/2 applied the client is fenced instead.  The append fails with
> ESTALE, and the snapshot still reads "x".
>
> Other malformed messages already went to "bad", so this patch does not
> make anything worse.  Still, a stable kernel that takes only this patch
> gets the drop.  Could you either fence here as well, or tag 2/2 for
> stable too?
>
> With that addressed:
>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
>
> Thanks,
> Xiubo
>
> On Wed, 2 Dec 2026 at 05:51, Kaho Jiang <kj2864@nyu.edu> wrote:
> >
> > ceph_handle_snap() stores the unsigned 32-bit split counts from the
> > message header in signed integers. Values with the high bit set become
> > negative and, on 64-bit systems, cause the subsequent pointer arithmeti=
c
> > to move backwards before the message buffer.
> >
> > BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace (fs/ceph/snap.=
c:815)
> > Read of size 8 at addr ffff888024f45478 by task kworker/1:3/2220
> > CPU: 1 UID: 0 PID: 2220 Comm: kworker/1:3 Not tainted 7.4.0-rc2-g7475ea=
8b5861 #1 PREEMPT(full)
> > Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1=
996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > Workqueue: ceph-msgr ceph_con_workfn
> > Call Trace:
> >  <TASK>
> >  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> >  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
> >  ceph_update_snap_trace (fs/ceph/snap.c:815)
> >  ceph_handle_snap (fs/ceph/snap.c:1057)
> >  __pfx_ceph_update_snap_trace (./include/linux/list.h:172)
> >  down_write (kernel/locking/rwsem.c:1350 kernel/locking/rwsem.c:1356 ke=
rnel/locking/rwsem.c:1632)
> >  __pfx_down_write (kernel/locking/rwsem.c:602)
> >  ceph_handle_snap (fs/ceph/snap.c:1158)
> >  mds_dispatch (fs/ceph/mds_client.c:7298)
> >  find_held_lock (kernel/locking/lockdep.c:5401)
> >  ceph_con_process_message (net/ceph/messenger.c:1413)
> >  ceph_con_process_message (net/ceph/messenger.c:1424)
> >  ceph_con_in_msg_alloc (net/ceph/messenger.c:2094)
> >  ceph_con_v1_try_read (net/ceph/messenger_v1.c:1434)
> >  ceph_con_workfn (net/ceph/messenger.c:1576)
> >  process_one_work (kernel/workqueue.c:3495)
> >  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
> >  kthread (kernel/kthread.c:436)
> >  ret_from_fork (arch/x86/kernel/process.c:158)
> >  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> >  </TASK>
> > Kernel Offset: disabled
> >
> > Use u32 for both counts and validate both split arrays against the
> > remaining message buffer before advancing the decode pointer. Use
> > size_mul() to detect multiplication overflow on 32-bit systems, and
> > ceph_decode_skip_n() for checked skips in the non-split branch.
> >
> > Fixes: 963b61eb041e ("ceph: snapshot management")
> > Cc: stable@vger.kernel.org
> > Reported-by: co+408fcc361565713f@bugs.sh
> > Assisted-by: LLM
> > Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> > ---
> >  fs/ceph/snap.c | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> > index 54c022d1fd68..3a1b3beaacf5 100644
> > --- a/fs/ceph/snap.c
> > +++ b/fs/ceph/snap.c
> > @@ -1039,7 +1039,7 @@ void ceph_handle_snap(struct ceph_mds_client *mds=
c,
> >         void *p =3D msg->front.iov_base;
> >         void *e =3D p + msg->front.iov_len;
> >         struct ceph_mds_snap_head *h;
> > -       int num_split_inos, num_split_realms;
> > +       u32 num_split_inos, num_split_realms;
> >         __le64 *split_inos =3D NULL, *split_realms =3D NULL;
> >         int i;
> >         int locked_rwsem =3D 0;
> > @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *md=
sc,
> >                  * child.
> >                  */
> >                 split_inos =3D p;
> > +               ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof=
(u64)), bad);
> >                 p +=3D sizeof(u64) * num_split_inos;
> >                 split_realms =3D p;
> > +               ceph_decode_need(&p, e, size_mul(num_split_realms, size=
of(u64)), bad);
> >                 p +=3D sizeof(u64) * num_split_realms;
> >                 ceph_decode_need(&p, e, sizeof(*ri), bad);
> >                 /* we will peek at realm info here, but will _not_
> > @@ -1156,8 +1158,8 @@ void ceph_handle_snap(struct ceph_mds_client *mds=
c,
> >                  * positioned at the start of realm info, as expected b=
y
> >                  * ceph_update_snap_trace().
> >                  */
> > -               p +=3D sizeof(u64) * num_split_inos;
> > -               p +=3D sizeof(u64) * num_split_realms;
> > +               ceph_decode_skip_n(&p, e, size_mul(num_split_inos, size=
of(u64)), bad);
> > +               ceph_decode_skip_n(&p, e, size_mul(num_split_realms, si=
zeof(u64)), bad);
> >         }
> >
> >         /*
> > --
> > 2.43.0
> >
