Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297435;
	b=vq2R+FDE55ntnV/9K/CVbQuV8i5kloqReH0aK1mEKpNQOCRkQd7LQObqrctqKMcGwJeZ
	 GTbsE1jck2my8JpoU9j+OwRJUVtBHgoFpgm49N9rCIS2bbVTlr41bc7C1G2UzTPtnjhOs
	 pjAd9efb2Mtt2j+XrEkoUqgEGVnLR6qDOpDTSvGgPoD5YT36v4L8n+DBmHPC09ZF4vQth
	 NCyrPidx+52gOCPeZRWMsmWYwZeAagS9wN6liXyeLl5GA0gdEJ3w7EeXJfBhQOa1yCOJM
	 bOQBnI2zb+oAAiVwCg0wIMspcGVyv/rST4MW+qcAJLFTCLpRgE8v1OnxNH/K3/AOJCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
	b=VLvOOfAQB5oDQeoRk+Xjxys4dgRmWyWtOrssv6OvAMqeBJFnZAh/GSqaB/ZYkPjy33pF
	 UAcfmtwZMBX1GeStsfQp/wdoCZ4NC6Mn3orNCUXMhtJ+irKmUXHEZwFCw4zRhHasNejug
	 eo/yL6RLMd1F14YhUkEf2cY3ynT+5adXfvqyNRz5PnvwcRbzGw/Azz6pbSFGPIfzlq2cP
	 +oWqt4/TSyl4K7A9FFZlQSym40GXq0ceFJtl8wFe9qSUEjmoCHR7z0VSYYhnx70/AgvL2
	 YMbxjL4/1lxEe9IxnSHPGgb2zxGVqA9n83MLFZM3IMzSmwh/xIzg9WVSPTlNk5DnH1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=b3q0G6gn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8293E606A31D
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8293E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=b3q0G6gn
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso122405a12.3
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297433; cv=none;
        d=google.com; s=arc-20260327;
        b=KXLXQxRpw5WmG9Stf/2v/USiTFvf+AOHhV5qQv1cv5M5McUdehM8pPbO+Q84ILsbkR
         D38PcP5ha/EM+l2WVGjkmuFnHNoukZyJhwk/UdIT5NrhgV5eqIafhrzv9I1+qxsehA1c
         yznK3fvc/fEtsQTJteWgcn0Sb6PEKcQnFdP+gaVs7PIJFvBt8xdFeLCh/w1PwGoNE3HE
         9mqOdO8PIMF/lkinspPnpsoPLDVjPVGda7GOMQxTn9TnKFHM26gX0eRiEoJFFNLdOtcw
         IFmzvkgGLW9b6o/rbXoguITQ8ZZ6F8rbpAetKgh0JZG54fUYOJjZ40AqjlcdobpInvwm
         MEnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        fh=CTeMIzUjhKSp143+6NAiafAsjqdlfy6F8TrzBdxEpPA=;
        b=VSsAu5F5hr/Y/q7nIwBMrZ3wpr0eHoq3jqn6MinWiBThyQjwx1sz9S/gZCCZfuUqqV
         6QHUjFqv08CeoUDwLPsguIwC6LxuFSQ5R9bWzkqDIRVGTeNpX42kvC6xzC+oYScFUwyA
         Jg7w20MkRsC62+M0o1DQkHay7AHBJRffp3XMcKL4zgX+dmHngudpXOzr9FgK0zl/eZ+Q
         dxwCZsrvlkGJxeOXri+tnV6Y0eZCb3IFKO6X1PVknu8WS6R2KhFEea9RkW3N1KFspwf/
         JlrVCAlhjL/nebG51XZ8UHVvfCvw/xPd/ArhUVK/N7invcU/dPDhtfMSUUNlqv92sDJU
         yI0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797297433; x=1797902233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        b=b3q0G6gnfxGBKdDLS4ky5INGm3eRgjqYjXRzxVxys9R9hv/pIhno5sYWxz5Ej3ZBTF
         nSrU41ctg93QXRIc9Jme11NqfAjvXc3BIDoSs0pmPCAKhEOXVNZpA5R1fW2RS9nmcErQ
         DpnUqhaHjFLobeBZBw0+PPD0/iW9FnXG0sjRRRY3dx0wudGasxmj0rCH9eYnha7mLrMZ
         ISHdLrzhLE2aGnXtfFOd+1zGGCZ3NMzkL2KgIhNeoSG+6iRW4ljpAMKRA16vNxsbwYZ1
         hcUxtVaiOLmxQiGFbzubGh7GnbSqvJ3kqBx8pk1nKcOv1OCz7padKV4HHKGXjR8je19y
         c7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297433; x=1797902233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        b=BrrYvUIBPbZRz7pULVRH5r32QmxCV0Sf9NwuFGfD7ccarL9TNOZaSOzcHXZL6ZDuL/
         jMbmKPaDSsPljGOAP5AVCENEmlw8XRvSyhRskcr0oIythF3mWdfTRfJfZnrUNPeT6ppo
         FJ8XLY+5U7nP41TOnIsuv72IqmJzoFgZU4NAJuYnjIVIW2I2veiHt9nlGdo/5HM1nQnr
         flBGpre/9iQ+CvE4CoyMtKYAfPmSgTdJugCsJkX26DiE0sj9xoxPqMwwRPTOaxKIiedy
         2WfK4wnGZhBCb1TCK/rgOF/rLax6/U1jqbkcl4zlMXmZVdKVFfsb3GBfokUVnQNa52IX
         BUoA==
X-Forwarded-Encrypted: i=1; AL+hErGj8CAA9GmB4y+PKvBktbxpwVQ/cp94k0B9CTXrQtksNNPk417Y4Jj0XLqED4i3FmqQ0/CbXzYdwgbN@vger.kernel.org
X-Gm-Message-State: AB4q+uFmSyU1C+4zdhQgYrPNjWEYUd7YBZsdoaKtA+H1KD0PIywIEqaR
	iZLtzGw1BU/s6c20ws0Ix/Qau1l1iUxmZlpHg6M2kbHehyWckhamPtKHOV5uy72a0/btRBDnN5S
	Yj+JHE/GteuUg84LX6fww2VPSqzmIWP6VusOWJB6/aA==
X-Gm-Gg: AZFdTZd72QazJW4tdXab0RX2YubWf3ZbFcqrtuTn2MFDYK3c+b2DAQzYSXyqk06QifU
	uHemXDuUPYNqe0CD+hOTPYiNtrmbZM4nTNqjwzonsszRIV0RgbU+h61+qWkHITBdHGWA3ZnAe1C
	Gp2NU0xqFgrF3mnZ1BqraJNxHbXFAkyUWT13F0YxgvkxjAgvCn6iPVu9ywc3Az10LOxnTLQc3NP
	Lg2rRjuQ0IIlON/pynlctIC/GBo1Lay3Q930snrTJE0OfXRJEiWq40fwS4FdSKdj4qnjzSdLo+S
	0QbyS/8KT7uPil5jOiNzoplQmMNVFTc9IHoJQLqk9VWwh+6i1iAQmM5Mg39rL3SgX1q4uP6SxJe
	J2wSL+0Q3Aw+OmqUXkp6mL4vmNDIVBv6q2a03QdnauBNxGmobv/etJLOgPsuteG1LC+kCWc6czh
	wjeteSxLwJFDGn35nYgDI4x9cH6bk=
X-Received: by 2002:a05:6402:1f0a:b0:6b7:a357:3761 with SMTP id
 4fb4d7f45d1cf-6c3c6c5c329mr4491910a12.31.1797297432733; Mon, 14 Dec 2026
 17:17:12 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu> <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
In-Reply-To: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 15 Dec 2026 02:17:01 +0100
X-Gm-Features: Aa3M54q6lwIPKDse-Kfq32t3IpYeQggC5VINSGbBK1FB-ZyOsser-MHQo2UcrcU
Message-ID: <CAOJNxR+ZEFcR0Gv6tdy6b1WiMc5LZKbirnmhK1rh0e=26jG7vw@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: Jerry Jiang <kj2864@nyu.edu>
Cc: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jerry,

Sorry I missed this one. I will work on it today.

Thanks
- Xiubo

On Mon, 14 Dec 2026 at 20:30, Jerry Jiang <kj2864@nyu.edu> wrote:
>
> Hi libceph maintainers,
>
> I wanted to ask if anyone has taken a look at the issue? Please let me
> know if any issues arise from my patch and what I need to fix.
> I also want to apologize to Xiubo, I accidentally left you off in the
> email, my apologies.
>
> Sincerely
> Ka Ho
>
>
> On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wrote=
:
> >
> > ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> > small for the incoming middle length. The receive path copies that
> > many bytes into the buffer, causing a slab out-of-bounds write.
> >
> > BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./in=
clude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/io=
v_iter.h:332 lib/iov_iter.c:197)
> > Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> > CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539=
eecdf4 #1 PREEMPT(full)
> > Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1=
996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > Workqueue: ceph-msgr ceph_con_workfn
> > Call Trace:
> >  <TASK>
> >  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> >  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
> >  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
> >  __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
> >  _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./inclu=
de/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
> >  simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521=
)
> >  __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
> >  skb_copy_datagram_iter (net/core/datagram.c:535)
> >  tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
> >  tcp_recvmsg (net/ipv4/tcp.c:2955)
> >  inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
> >  sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (d=
iscriminator 1))
> >  ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
> >  read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messe=
nger_v1.c:964)
> >  ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v=
1.c:1245 net/ceph/messenger_v1.c:1417)
> >  ceph_con_workfn (net/ceph/messenger.c:1576)
> >  process_one_work (kernel/workqueue.c:3495)
> >  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
> >  kthread (kernel/kthread.c:436)
> >  ret_from_fork (arch/x86/kernel/process.c:158)
> >  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> >  </TASK>
> > Kernel Offset: disabled
> >
> > Release the existing buffer if its capacity is smaller than the
> > incoming middle length, then allocate a new buffer through the
> > existing allocation path.
> >
> > Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> > Cc: stable@vger.kernel.org
> > Reported-by: co+a9f1a2fc804a2921@bugs.sh
> > Assisted-by: LLM
> > Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> > ---
> >  net/ceph/messenger.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> > index 212e7797f9e4..ccb650708663 100644
> > --- a/net/ceph/messenger.c
> > +++ b/net/ceph/messenger.c
> > @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection=
 *con,
> >         }
> >         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
> >
> > +       if (con->in_msg->middle && middle_len > con->in_msg->middle->al=
loc_len) {
> > +               ceph_buffer_put(con->in_msg->middle);
> > +               con->in_msg->middle =3D NULL;
> > +       }
> >         if (middle_len && !con->in_msg->middle) {
> >                 ret =3D ceph_alloc_middle(con, con->in_msg);
> >                 if (ret < 0) {
> > --
> > 2.43.0
> >
