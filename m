Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245420;
	b=H8dWritlQ+PtYqynrrlWtmixNw97FLEIo9WZ4qyY1bQ4cM1dhRHSCuY3K9YEDJah3NFx
	 DJmgIsr+bPaWbUpcNRmIjOzA4OmJ9vPQPnhBfx2R/sa7XQj4T3qboIsV4La5fyvKgptB7
	 9iJ48SGvUy6yVG+n+S5cUeeB9kji9YOHMU0V5TFB6kLaXEUA6t8b/LlmRB2qkRqG6DZv6
	 qp7j3gDUAxRbMjw7Bz6VnDRsIhX2oqkxVOjy5FA/HiP/JGDA1XSzEFMCVCiHYL30NYGKC
	 hJs71s/ySj9FxnqoXInMQEItXa3ZtDgayrGz2TiNtG5/yIxeQTIb9GisxQi9WOdmDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245420;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hKLpMCVA6QTSP8l88P8UnPvZInzXb9eccT7RGC57sTs=;
	b=vAuN6WvAxcV5TOjpMiKEtGPpP4il0a6G9ltlcAlpfYCFp3Xh0xMB3oz2giDB9SHoPAGk
	 iNa3vO3C8yfiVuzW/N0v8JVFJFLuLmKiDT6MNIaoDO9iDdyGlQl3rJWJJ7gDBeHxTvQYq
	 qq8Tt+MdtcN7VmkSQ1xxiHqyd0G9uPufB5O/Y8j50yRWY9xnDxDVQIuFepc5OvGyvnSGk
	 3lpGUzuur0xD/9DcuV0LC/lb6oq4yrsR/MGfGc8z0hPOXkaTe4eE8ayFT4Pjvo1NHH7i5
	 6XwHLsSdLnmGQtOsuA7qcwMpI56VBXbgR0vRqBqkxDJ8Q4NuQ/yHDjgSb6w4suCZe2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yEWpsbN4;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA119606A681;
	Mon, 14 Dec 2026 10:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA119606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yEWpsbN4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797245417; x=1797504617;
	bh=hKLpMCVA6QTSP8l88P8UnPvZInzXb9eccT7RGC57sTs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=yEWpsbN48mCrG8wXB6+xfWl/f0hudJ5jcL/tspCA/h4YjgU1316zUW7MBc4Xwkkv0
	 U6G6JnYvBK7YupDYnV3sBkZGjCHaFHfVubd1osW8LJYeu6H1oWPemYcsQlBONOQl0L
	 7QL0T0Z6USIhi8qPdNgRuquLk2MChoctF04yIWWIj+QwhcK1DZkW3jCky+aHulpBOy
	 GZT3+AGhsyLM1kN0jSAcBfvNM4KD23Jaq564Nd7kvlJtMJZgCIaKQXFmMgkFEM7oZJ
	 GmDfzLX6KsVsxHhX2rPs4n1RcWV5tAwB0SqOuGIEvJrEs+QaBfOiQf/37I35o6Xuhw
	 cLYrDHtyfZOnA==
Date: Mon, 14 Dec 2026 10:50:13 +0000
To: Xiubo Li <xiubo.li@clyso.com>
From: James Sawyer <jamessawyer@protonmail.com>
Cc: james@jamessawyer.co.uk, Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>, Michael Bommarito <michael.bommarito@gmail.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before skipping them
Message-ID: <ir0NI-x5dZUyipSZc65m6P-z-5lzsF1NUTOdElxq1pI1xsW0yEnnJdm8Qomo_MqekOAxO7LkjyeVxts8aJeITriQlle6_ifvD46Cc76AHU0=@protonmail.com>
In-Reply-To: <CAOJNxRKUXXnb0a1r7QWscP82G8r7pEnQr9QofqE-gOcnUf6MPA@mail.gmail.com>
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk> <CAOJNxRKUXXnb0a1r7QWscP82G8r7pEnQr9QofqE-gOcnUf6MPA@mail.gmail.com>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 66a9495f3ce42eae22288b3544d9b7458507d7e8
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

Thanks a lot for testing all of those.

On the WARN: you're right, that sentence describes v7.0. If v3 is the
one taken I'll drop it, or the maintainer can strike it when applying.

On the overlap with Max's patch: I'm happy with whichever Alex and Ilya
prefer, and can rebase on top of Max's or drop mine. One thing in
fairness to Max's version: the close_sessions remark you made on it
applies to v3 too. A SPLIT with bad counts in v3 also goes to "bad"
without close_sessions, the same as the existing sizeof(*ri) check
right after it. If v3 is kept I can set close_sessions on both of
those SPLIT failures in a v4.

Thanks,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Monday, 14 December 2026 at 5:13 AM, Xiubo Li <xiubo.li@clyso.com> wrote=
:

> Hi James,
>=20
> On Thu, Dec 10, 2026 at 12:02:12PM +0000, James Sawyer wrote:
> > A count with the top bit set is negative, so the size_t multiply moves
> > p backwards, up to 16 GiB below the message. ceph_decode_need() cannot
> > catch that: ceph_has_room() checks "end >=3D *p && n <=3D end - *p", wh=
ich
> > holds for any p below end. ceph_update_snap_trace() then reads realm
> > info through the wild pointer.
> >
> > Opposite-signed counts can also cancel out, leaving p back inside the
> > message. The sizeof(*ri) check then passes, and the split loop reads
> > split_inos[0..num_split_inos-1] past the end of the front buffer.
>=20
> I could reproduce all of these on the unpatched kernel:
>=20
>   UPDATE, num_split_inos =3D 0xfffffff0:
>     BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0=
 [ceph]
>   SPLIT, num_split_inos =3D 16, num_split_realms =3D 0xfffffff0:
>     BUG: KASAN: slab-out-of-bounds in ceph_handle_snap.cold+0xbda/0x110f =
[ceph]
>   UPDATE, num_split_inos =3D 0x80000000:
>     BUG: unable to handle page fault for address: ffff887d016b4844
>     RIP: 0010:ceph_update_snap_trace+0x24a/0x12a0 [ceph]
>   SPLIT, num_split_inos =3D 0x80000000:
>     BUG: unable to handle page fault for address: ffff887d044b9444
>     ceph_handle_snap.cold+0xd09/0x110f [ceph]
>=20
> and an UPDATE with num_split_inos =3D 0xffffffff, num_split_realms =3D 1
> was accepted silently (p ends up where it started).
>=20
> With v3 there is no KASAN report, oops or WARNING in any of them.
> Every UPDATE case (0xfffffff0, 0x80000000, 1000, 0xffffffff/1,
> num_split_realms =3D 0x10000000) gets
>=20
>   ceph: [...]: error -5
>   ceph: [...]: ceph_update_snap_trace (3)...:0 was blocklisted, do
> remount to continue after corrupted snaptrace is fixed
>   ceph: [...]: corrupt snap message from mds0
>=20
> as an UPDATE with num_split_inos =3D 1000 already gets without the patch,
> and every SPLIT case (16/0xfffffff0, 0xffffffff, 1000, 0x80000000) is
> rejected with only "corrupt snap message from mds0", the same as a SPLIT
> with num_split_inos =3D 1000 without the patch.  Normal snapshots (nested
> realm, SPLIT with split_inos and split_realms while files are open,
> UPDATE, DESTROY) still work, with the right data in the snapshots.
>=20
> > The non-split message, and one with num_split_inos =3D 1000 in an
> > 88-byte message, now get the same handling as a corrupt trace without
> > this patch: "error -5", "was blocklisted, do remount to continue"
> > and the WARN in ceph_update_snap_trace().
>=20
> Nit: on the ceph-client testing branch there is no WARN any more;
> commit ac2fad61bbbf ("ceph: fix denial of service issue in
> ceph_update_snap_trace()") removed it.  Neither the unpatched nor the
> patched kernel prints a WARNING there for these messages.  Maybe drop
> that part, or say it is the WARN on v7.0.
>=20
> Also, Max Kellermann posted "[PATCH 1/2] ceph: validate the split lists
> in ceph_handle_snap()" for the same bug a few hours later:
>=20
>   https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellerm=
ann@ionos.com/
>=20
> The two do not apply on top of each other.  They also differ for a
> non-split message: with Max's patch an UPDATE with bad counts is only
> rejected ("corrupt snap message from mds0"), while v3 keeps the fencing
> and session close that Alex asked for on v2.  So one of them has to be
> picked.
>=20
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
>=20
> Thanks,
> - Xiubo
> 
