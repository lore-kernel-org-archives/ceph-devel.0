Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382438;
	b=OVM1vbxIQ9ma0ofc4K5lvx1Dlpbmm+f/P/20tENOUuSoERk/aBp1xEDI9ACHT8eAm/M2
	 1qDwQ+UNHwPyfk+9crYEbRTh/v3/2CmGxFctI5QC5Hfdbcqs2ruZuXxo70YFOElmR25BZ
	 Q4WvisqZH6RhtRzH1bx3GTJs2GoCcE2t3y+YUGd1nm79aHGHJOMeAOed5Tt9VIZW0+qKG
	 /m8BGAiMQJdtWsi2xecJkLdCL3xU7kZ3xoy+UAvnm5dRmXnA5S21786diKQqUMVShWTa+
	 v0rzolp/z550PotQYXRiQ5xRUEi+2FIwT+EqNQMdH/cUNv2VU6ylL885/ehF+7NKA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382438;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8EhyEShyQ9rM9UEMX/uTHsaiTJTeBu356Ozg7LDJwQQ=;
	b=QyklMPtlaT6FekfiyWy70xjzK1fUDTdrmTP03GIeOFTspGq8lRi48f+FWvrJOJKKgM9D
	 A/wknZhcux4u0yJAFpDo6j4GphkII9K7cXf6FBujNKULNtaANoOPJXqMtI0u6muveZ7gh
	 vxRZl//J69BQ/DcLQui8a/VEVHoGnF+xajDwPFZuXu4AmEj5kzuywlZRgJeDqznQsKE4L
	 NH61+WRkrgCHaFPEa59J90Us66vH5I2kowZAQcvEw1PjogoxEQw+DNacC29ygiG70I3ia
	 Sw1Mh5kSV0KvguIoym57hwH1mNQJWmDhnCL6HavwgqioRk1XiNkDWcKuU0S6xrxpPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTInt2B;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EDB606A333;
	Fri,  4 Dec 2026 11:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EDB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTInt2B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796382435; x=1796641635;
	bh=8EhyEShyQ9rM9UEMX/uTHsaiTJTeBu356Ozg7LDJwQQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fqTInt2BHJ5PIPRN6GURthxG6vRjtwEcijOvLOVg7LKdHWb8J4JNTGWEI2TWkOR1Y
	 3+AE//ORQ/24SlNiG7SH1s9917hDR39yJRjL67Kpk2Bt7JFVmlLyzTfeDrekQX+t4A
	 X6OtBVfPvKAhjBnOTqHG0GxpOjMXk1Bh6woerjV/hZ9UTJO9PqlJ49gtD/STot+36Z
	 eUCG4yYDWne7HmsgQbRLZGI4BdNIug5QTI+Xe1GZoqVuKMdrvu+cuVZm8fE7sc5eb4
	 vjD3JDw3M/nNFsA/ZXw6hsCGLdKVKMIoXBlEHkKLK4E9L/vMwys1Hwrv8oHewGzBa6
	 gJt73S0wp+a0g==
Date: Fri, 04 Dec 2026 11:07:13 +0000
To: Xiubo Li <xiubo.li@clyso.com>
From: James Sawyer <jamessawyer@protonmail.com>
Cc: james@jamessawyer.co.uk, Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] libceph: reject secure mode without a session key
Message-ID: <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
In-Reply-To: <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com>
References: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk> <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 828492f28a6f8b2cb517f37a45f99b2c97d88c61
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Xiubo,

Thanks for testing it, and for telling me.

I did not know about Georgi's report. Please drop my patch in favour of his=
 series; I will not send a v2.

James

On Friday, 4 December 2026 at 12:55 AM, Xiubo Li <xiubo.li@clyso.com> wrote=
:

> Hi James,
>=20
> Thanks for your great work.
>=20
> I tested this on top of ceph-client testing in a KASAN
> VM with a fake msgr2 monitor.  The unpatched client oopses in
> gcm_crypt() as described; with the patch, crc, secure and prefer-crc
> clients all fail with "con_mode 2 without a session key", with no WARN
> or KASAN report.  rbd I/O against a real cluster, with cephx in every
> ms_mode and with auth none, behaves the same as before.
>=20
> While an equivalent fix was already reported to security@kernel.org by
> Georgi Steffenhagen earlier, as part of a larger series that is still bei=
ng
> handled there.  That series also covers the case your notes leave out,
> a con_mode the client did not offer.
>=20
> Thanks,
> Xiubo
>=20
>=20
> On Thu, 3 Dec 2026 at 22:11, James Sawyer via B4 Relay
> <devnull+james.jamessawyer.co.uk@kernel.org> wrote:
> >
> > From: James Sawyer <james@jamessawyer.co.uk>
> >
> > process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
> > passes it to setup_crypto(). With auth_none there is no session key and
> > no connection secret, and setup_crypto() only warns if the peer chose
> > secure mode anyway:
> >
> >         if (!session_key_len) {
> >                 WARN_ON(con->v2.con_mode !=3D CEPH_CON_MODE_CRC);
> >                 WARN_ON(con_secret_len);
> >                 return 0;  /* auth_none */
> >         }
> >
> > The connection then carries on in secure mode with no AEAD transform.
> > The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done(=
)
> > prepares straight away, dereferences the NULL gcm_req:
> >
> >         WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x29=
0 [libceph]
> >         BUG: kernel NULL pointer dereference, address: 0000000000000030
> >         Oops: 0002 [#1] SMP PTI
> >         RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
> >          prepare_head_secure_small+0x8b/0xd0 [libceph]
> >          __prepare_control+0xdb/0x1a0 [libceph]
> >          process_auth_done+0x2d5/0x3d0 [libceph]
> >
> > This was reproduced on 7.0 with a monitor that answers a keyless client
> > (name=3Dadmin, no secret) with AUTH_DONE and con_mode =3D SECURE. The c=
lient
> > crashes whether it asked for ms_mode=3Dsecure or ms_mode=3Dcrc, because
> > nothing checks the mode the peer picked against the ones the client
> > offered. A client with a cephx key is not affected: it offers only ceph=
x
> > and refuses to be steered to another protocol.
> >
> > Make the condition the WARN_ONs describe an error, so that the
> > connection fails instead.
> >
> > This is a different path from the one closed by the fix for
> > CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
> > error). With auth_none the handler succeeds, so that fix does not apply=
,
> > and the crash above was reproduced on a kernel that already has it.
> >
> > The problem was found, reproduced and fixed with the help of an AI
> > coding assistant (Claude). The reproducer, a fake msgr2 monitor in
> > Python, and the before/after tests ran on the author's lab machines:
> > stock 7.0.0-43 oopses, and with this patch the connection is refused wi=
th
> > "con_mode 2 without a session key". Built with W=3D1 on 7.4-rc1 with no
> > warnings; checkpatch clean.
> >
> > Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc an=
d secure modes)")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> > ---
> > A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
> > with con_mode =3D SECURE, and setup_crypto() only warns and carries on
> > with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
> > on 7.0 with a fake monitor, for both ms_mode=3Dcrc and ms_mode=3Dsecure
> > clients. Clients with a cephx key are not affected.
> >
> > Notes for reviewers:
> > - This is not the path fixed for CVE-2026-22992; that fix is present
> >   in the kernel that crashed.
> > - With the patch, the client re-handshakes about 400 times a second
> >   while hunting after the rejection. Stock libceph does the same for it=
s
> >   existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
> >   handshakes over the same window), so the lack of backoff predates thi=
s
> >   change.
> > - The client could also reject a con_mode it did not offer. That is
> >   left out here.
> > ---
> >  net/ceph/messenger_v2.c | 12 ++++++++++--
> >  1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
> > index b323b61e7023..85132360a2c4 100644
> > --- a/net/ceph/messenger_v2.c
> > +++ b/net/ceph/messenger_v2.c
> > @@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *co=
n,
> >         }
> >
> >         if (!session_key_len) {
> > -               WARN_ON(con->v2.con_mode !=3D CEPH_CON_MODE_CRC);
> > -               WARN_ON(con_secret_len);
> > +               /*
> > +                * auth_none yields no session key and no connection se=
cret,
> > +                * so there is nothing to set up secure mode with.  The=
 peer
> > +                * picks con_mode, so reject anything but crc mode here=
.
> > +                */
> > +               if (con->v2.con_mode !=3D CEPH_CON_MODE_CRC || con_secr=
et_len) {
> > +                       pr_err("con_mode %d without a session key\n",
> > +                              con->v2.con_mode);
> > +                       return -EINVAL;
> > +               }
> >                 return 0;  /* auth_none */
> >         }
> >
> >
> > ---
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48
> >
> > Best regards,
> > --
> > James Sawyer <james@jamessawyer.co.uk>
> >
> >
> 
