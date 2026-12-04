Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382641;
	b=ccLOo/d20gaFK9qeObBFz3X5nOn1RL47xkH+EVaOkufettLLS8Tbj5b/AiqAvxP7Jx0F
	 HcOxg0/u+/GiP4ugYmn2hSkmCVm6+2B3gEPyxGI33UjP5pEk/rmNgrq+DXfYIgaHY8u/F
	 6ghXKJyn1vqrWMtVpT7ZjJQNgSJLEr0Zi/LP2G+qDIXP60dCbgnljdw2iUNtjdQG8GtkI
	 /Qz0TGJxnAf1u+QXnyYnBb62P5MABWSgCV17xt3uTMxrcYVweNvUulTytku8BuQKrW4iC
	 52WkSXUqpw/je/KzuddPNDq5axUcfz6KujZKfpCTZpcl/QiIQGuUrP8Qx9GSl+ltQNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
	b=Su4fI3HcwRJpaATsQCqEyZed9TArReBElMto6VXSDT53/Xqk8G8Inx+kKpT7yesWQME4
	 GDkMs49BjiMBeX6yTgNBZob2IGl1ORtg0l+33EmSCz4KKTYjl0YMdrs7ncm/k3jJ4ZLzt
	 ChU6DYTA5zmV6qGh//kP83pGXde93W+0Pbhg8FaRLE2pm1MreusrFyLz6AoZgmpwl4v1I
	 EMQeAB/ieTgivfC4SUiyHEpNhbmmIlLXc0vFqCXxSQ1a9IqDaiZq5pEcAlpzzHh5eyy/F
	 Z4N6xGHCJejfe5vW9leGRNSAReWRnsxHQqevyh8MDjr/7vXvqOcWSyGJiVcEPyrNg0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IbgNoRRn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0827C606A322
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 11:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0827C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IbgNoRRn
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50aaad19fbso110763366b.0
        for <ceph-devel@vger.kernel.org>; Fri, 04 Dec 2026 03:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382639; cv=none;
        d=google.com; s=arc-20260327;
        b=A1JNad9350+GqVPNjUHFtJFeborNSQwUOU2cwMx9ZVSRr6Uo1mCe5JjNtH0ZjYY2GY
         pS7EXI2xp8x4q7l0L7sK3JtQ/Z3VeplXpwMS5gzKI46LsWiTtfHfiNtm/Y8g8qwlhaGR
         99YN5eaqpz8r+vn+PyakCm8GIlA2g5jS4OLFSY/6sLPmKyOL+QHao2ohTc/Kmhd9JstV
         EjPKdTofqEsDNPDnPoqDKNM6cYhBtd6g456fZao70cpR1y4/ARXWNmT9NsWPHJ7wglHB
         Zny4UCYJXzYsp+0wmAPFTKz/QzfZZwdXnJbnt+HQkJDIcOQKSXNbCoSddpcfDqe4m9xW
         VMfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        fh=8FNdeVIb1k4YVQkBdQA0f110wRrTtPk6CfOSw7MAqDo=;
        b=eUw6jrIbAPDE9iMpZPiGREsVH6mbzQJZRiJAYkfz0CC4hjZfBSZ5qpon+9e90xj5BE
         AjxOQJojIg9QwUdVTC0Quy9X7Ncp5zDD+8gSsGK+DX6DVLpek420CpEXYc0IliVlmQa5
         1lLpKY/35amsctXc4okHgd/VjxEMfL4Q906kGP+CU0oDQH6LCr5edV4ROA2wiwRpqpH6
         nLcsrkE7WjN/Wvg+7xwpxcfFShwXX22PtXUtxBpfpRECskax6VxjzHdpuql8DkT5Z0r6
         IN+Eo2QBNnUWS55aot5mtuyzbSqL2JpfyINbqzL5rqbe7Wus36bTdmStcSmh8+BKd424
         YLOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796382639; x=1796987439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        b=IbgNoRRnSlVt4SAAN/xDjZbvNTRuF4rM3d+LEz5ohykPFQHL4ApiEhczg0qpUYUyYc
         /uWpn8qV/uDpKgq+lrPDrrxvzmQvCGHcjv0i/VpgYlqADCNEaZONqwRogRKCXzCIVn0j
         h0ZPq2yOIZZAavpkzk0wYxYaJ26FISRXj6LoCHQ7YSIPiOc+1k36GONHxCFLGdLhl0DW
         /rVmzC+kfH+bn9534VwqEBOs0e9Z/wtB1DSswTXgKh+bhmb/3TPSHEyW5TAZaUWrENEz
         MnnzhlMVN6n7pNgIwK7yNVK2yT0JzZNi2lMsr4PlBAUWzpYKS/xLKbnoLvG9+XlpK8ry
         SIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382639; x=1796987439;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        b=RXDgyMhn/ib+TzSGC7Ul/edKl+Q6llflSbCiJhlAAZF9xvGvhNtY7XsKooL1Z4XwGE
         DeEgtm8R8Y5eVa0f+vTXWVId4kVovq1VA3PJO1c+CoPPw82b2XvedP4vW2gaHXAirvIq
         Jcq3uISmkKkhavQoJxkLxzi/PCPEGnFVvqYHLl2onJITXYc+HMZXVYw0cRt+UILqtbKp
         qJ90ZnuK12sgBFP6qc0DfzkbGc0b3VEjjKYdqrZviy0rPse7ihyzsR4zp5WNy16zeA00
         2r8jozYdiEiAosC6scrPGuLWxMSd9ucIIcGsb6qLcrWQ7gAptht7ik8UJYU9wfkXttuk
         7bAA==
X-Forwarded-Encrypted: i=1; AL+hErEf0q4XUtqI/MXXTmhO+1hjy1mBGwodk5e9rHwMAThma1kAgIaGFYRpWTjRMSf9sMTIfIvtCxlQR1rZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+15T2/ARVvVT7xcmK15ELN4Q3a7ep+CbQBo8XHQ1mQQ30QFfve
	7IQDMlsG4Ap0FV6oGjVemaOTZ4gkFY+PJkpNDC3cy+pRJZm9obJ1fagj8cr8rW73xzMktanvUe2
	XR+emHMGIm1k5ziaSIRK2+6wt4dgTO4OPySmTgBpRLtMn/gGYwjvyp2nRtw==
X-Gm-Gg: AZFdTZdY6wsc97DdWKxKNDbVzdLUTMXJWkroebda223kWXP1rOwTxKrFiBjatEB0Liz
	MtmdDd0k3dw8vdMJHen12HQh0zbLjZjSJCcCrjzkRqo7BjVKDyThMGWaowLrlXSctlxvHhdBiJW
	cmGXHC2J2LkxjC+/m9+sw1QMJY36AKtOZmPKS+2Da5Qq1ZvQfUDG0mUXsW7twkiqxrpP7QtO2uj
	0im4XtppW6jyxU/UJBWykYyifbF1uCwLAKc0S0CYkFU24tlpO6WgL6O4R0vzMGepfZ+MWyA9klj
	jnTO6ZUdltH81XoQkO6sCOCYtRMLrUkoARaO/pFmmrHl+4Fluogln5NtOKZ1Q3RbTRJlAEXesJw
	rXGxGO1CiWWuX1F8oPBHKV87/qmPC/kjMUEoqrhzDRP4nSdGrXRM/FJQ1Rn0/9hek8/ChSD2TOE
	kXoG7gCzQuzLz11MECZNWOa1h4C+A=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c52624b80b2mr114451566b.23.1796382639203; Fri, 04 Dec 2026
 03:10:39 -0800 (PST)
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
 <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com> <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
In-Reply-To: <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 4 Dec 2026 12:10:27 +0100
X-Gm-Features: Aa3M54rTtWsglYQBS606JfC3IEYrVKBdase3gUfC4Ydi2JGBkeSQ0vBWlJMVBVU
Message-ID: <CAOJNxRJshMe6tJOqbiFS9O8nXV+XDakcB-x-vb-3B=pdjpYV5g@mail.gmail.com>
Subject: Re: [PATCH] libceph: reject secure mode without a session key
To: James Sawyer <jamessawyer@protonmail.com>
Cc: james@jamessawyer.co.uk, Ilya Dryomov <idryomov@gmail.com>, 
	Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

No worries. I think you are not in that mail list.

Thanks,
Xiubo

On Fri, 4 Dec 2026 at 12:07, James Sawyer <jamessawyer@protonmail.com> wrote:
>
> Hi Xiubo,
>
> Thanks for testing it, and for telling me.
>
> I did not know about Georgi's report. Please drop my patch in favour of his series; I will not send a v2.
>
> James
>
> On Friday, 4 December 2026 at 12:55 AM, Xiubo Li <xiubo.li@clyso.com> wrote:
>
> > Hi James,
> >
> > Thanks for your great work.
> >
> > I tested this on top of ceph-client testing in a KASAN
> > VM with a fake msgr2 monitor.  The unpatched client oopses in
> > gcm_crypt() as described; with the patch, crc, secure and prefer-crc
> > clients all fail with "con_mode 2 without a session key", with no WARN
> > or KASAN report.  rbd I/O against a real cluster, with cephx in every
> > ms_mode and with auth none, behaves the same as before.
> >
> > While an equivalent fix was already reported to security@kernel.org by
> > Georgi Steffenhagen earlier, as part of a larger series that is still being
> > handled there.  That series also covers the case your notes leave out,
> > a con_mode the client did not offer.
> >
> > Thanks,
> > Xiubo
> >
> >
> > On Thu, 3 Dec 2026 at 22:11, James Sawyer via B4 Relay
> > <devnull+james.jamessawyer.co.uk@kernel.org> wrote:
> > >
> > > From: James Sawyer <james@jamessawyer.co.uk>
> > >
> > > process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
> > > passes it to setup_crypto(). With auth_none there is no session key and
> > > no connection secret, and setup_crypto() only warns if the peer chose
> > > secure mode anyway:
> > >
> > >         if (!session_key_len) {
> > >                 WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> > >                 WARN_ON(con_secret_len);
> > >                 return 0;  /* auth_none */
> > >         }
> > >
> > > The connection then carries on in secure mode with no AEAD transform.
> > > The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done()
> > > prepares straight away, dereferences the NULL gcm_req:
> > >
> > >         WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x290 [libceph]
> > >         BUG: kernel NULL pointer dereference, address: 0000000000000030
> > >         Oops: 0002 [#1] SMP PTI
> > >         RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
> > >          prepare_head_secure_small+0x8b/0xd0 [libceph]
> > >          __prepare_control+0xdb/0x1a0 [libceph]
> > >          process_auth_done+0x2d5/0x3d0 [libceph]
> > >
> > > This was reproduced on 7.0 with a monitor that answers a keyless client
> > > (name=admin, no secret) with AUTH_DONE and con_mode = SECURE. The client
> > > crashes whether it asked for ms_mode=secure or ms_mode=crc, because
> > > nothing checks the mode the peer picked against the ones the client
> > > offered. A client with a cephx key is not affected: it offers only cephx
> > > and refuses to be steered to another protocol.
> > >
> > > Make the condition the WARN_ONs describe an error, so that the
> > > connection fails instead.
> > >
> > > This is a different path from the one closed by the fix for
> > > CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
> > > error). With auth_none the handler succeeds, so that fix does not apply,
> > > and the crash above was reproduced on a kernel that already has it.
> > >
> > > The problem was found, reproduced and fixed with the help of an AI
> > > coding assistant (Claude). The reproducer, a fake msgr2 monitor in
> > > Python, and the before/after tests ran on the author's lab machines:
> > > stock 7.0.0-43 oopses, and with this patch the connection is refused with
> > > "con_mode 2 without a session key". Built with W=1 on 7.4-rc1 with no
> > > warnings; checkpatch clean.
> > >
> > > Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> > > ---
> > > A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
> > > with con_mode = SECURE, and setup_crypto() only warns and carries on
> > > with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
> > > on 7.0 with a fake monitor, for both ms_mode=crc and ms_mode=secure
> > > clients. Clients with a cephx key are not affected.
> > >
> > > Notes for reviewers:
> > > - This is not the path fixed for CVE-2026-22992; that fix is present
> > >   in the kernel that crashed.
> > > - With the patch, the client re-handshakes about 400 times a second
> > >   while hunting after the rejection. Stock libceph does the same for its
> > >   existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
> > >   handshakes over the same window), so the lack of backoff predates this
> > >   change.
> > > - The client could also reject a con_mode it did not offer. That is
> > >   left out here.
> > > ---
> > >  net/ceph/messenger_v2.c | 12 ++++++++++--
> > >  1 file changed, 10 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
> > > index b323b61e7023..85132360a2c4 100644
> > > --- a/net/ceph/messenger_v2.c
> > > +++ b/net/ceph/messenger_v2.c
> > > @@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *con,
> > >         }
> > >
> > >         if (!session_key_len) {
> > > -               WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> > > -               WARN_ON(con_secret_len);
> > > +               /*
> > > +                * auth_none yields no session key and no connection secret,
> > > +                * so there is nothing to set up secure mode with.  The peer
> > > +                * picks con_mode, so reject anything but crc mode here.
> > > +                */
> > > +               if (con->v2.con_mode != CEPH_CON_MODE_CRC || con_secret_len) {
> > > +                       pr_err("con_mode %d without a session key\n",
> > > +                              con->v2.con_mode);
> > > +                       return -EINVAL;
> > > +               }
> > >                 return 0;  /* auth_none */
> > >         }
> > >
> > >
> > > ---
> > > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > > change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48
> > >
> > > Best regards,
> > > --
> > > James Sawyer <james@jamessawyer.co.uk>
> > >
> > >
> >
