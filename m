Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225184;
	b=lUjlTAucr08hDN59DBCBuLYIXUeL+07VmjNojkQK7XrFoRHh94mESo1x3FmyehyJO1yH
	 oAMnk/i/BWtYyVXrwsI1ciNTgTYMSIj8U0sJfP5apZoyzf77RxLz7V63BQx2ikWHXmb0u
	 bHu1WkXGCYJbjVMOJ4LphCLrJF5Ra04Nh8xgxeMQZnvyKt6BgzcfGb56UeVR3uKZFOrDT
	 MV1f/JUq2FvD2OmVeffwX/rfLwiw0poN46wr9CWyEjfEo/9LU2xt/F1MOK6idSkK5FhDr
	 5+Z76rqQPLRh0AvVxF6o9Q2PI+YUXZrOsvMvDM9qREaBs6z3i4uANoqt0eeQ2SAj7bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
	b=mgW1N2Rrt++bU6nTHEqilT7DycEKwQ6rZbQ2/c85pi0z6vI3bIzKLfa07sKhhPz6r2VJ
	 i/vgc6KsU7SeTbHlbBj+HFK2hbYiZrzQhlYR4s69Ov5S2m8h9/BZLng34E1g6Mm6DYc02
	 hY3m4gpGbS7znqys4VubFfThEddyyD+r2upKcfNv/kkpX0PIyEWzWmXTjYLkXJTeJ6KdM
	 2BKK+J7XjmARqUf62njfvHJDxp7F43Ku5mkzdvQAHDUZBzzKluduRmw9GEwnry1p+KsS4
	 c4CEwdF9zy331mNc2KSqDCR7Ddjn1YTwU+A7CR3P8QXrZ1BVwOqLdpithWsy3vnEG0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYKnU6al;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6FD606A327
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 05:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE6FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYKnU6al
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c530a7692bcso390999366b.2
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:13:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225181; cv=none;
        d=google.com; s=arc-20260327;
        b=EE7fUdY/To9dm30VtQkrTU9diCEYQkjPJSzxQ0mP1vUYQWR+dcpDxW8iWnlSnayQov
         WvJtjIDxAC09Y+Cy7r1EWPcLZ/PE69On+5T6hJ3he9xrFCOo+uFCuM0ADFU/oYup4Tee
         OaxpgBANrEQR2IElQPkt+PLnF9jZKDxK59zGf6c7muD+Yn2VCyrbN6KAjn/kV9pFrSzj
         YAnHQnOV/yzHNi5AtjcSt6FWRbcghBde5o2eODad0BWTEfQEUapM9Ml7yG7sJ7O5v2TU
         jspYlA6GV8SavpQ5VDZKNTmnxLTFT81rje5U2moGcWdBPgCeZGoWPNIufTBgK5p0nHkU
         h1EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        fh=4Yjs9N9C1umYraU/saEC4DFHkE5K7QKSwCuu56h9/wQ=;
        b=bWx3UCSFVUo/zVjfSrKXieo3Hoa6/qE2ul3CigSylhDk+p8afS5euygsk7fnS3oH2u
         ZnNihXJAw86XlsOEQ+vs4WQCjEEnyCwGwK6zMX3JDKbo6YvaVrY+iMetTtqbERG6Ce3k
         iiDpqi6JFb0AgQBaonmrqCTe1jFx0Hi4UtNesxoMmhoHsKIKbBB/OM9kNKqk9QGZi2cd
         dJ4Es6xwtkTgYKJAL/3bgc9db3HKvTQ8gOKSKJrCTzsOzyStV4VV5TIuYMtPpBdoHnDK
         6fpknvwGVrfy1C7mI48sF1N+jgKQbbsfChnaJLvuj+Mjr5B6KPsVEu4W8GJIYJsF+bd9
         URMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797225181; x=1797829981; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        b=qYKnU6alnArBjQRRds7gxYZhn6tVeO8I0AtsEDNJnYpAb0P4jh5IdZeap+RPUttutY
         gvBcdjf67totVMP5JzB0zWc6Oz8IXaODafWfiLllEyLmyS45F9cAXuWvVW62YSdf56wh
         4sg9+yFcJSkCyt13Q4SsV1BmG1Fk8Gh0BftaCZww1Ao6lB+tmF2tOtpT3hfyBVkMtgnp
         mhbHpICY3akjCZKGKRdd6c+zwvb+uhQ+7RHiu83EluaF/rp7S7TaIQPjeCiRsEqw24L3
         /joeHfxiH/7JPmhlndxcJIq/579mDR9xL/FlZ3uNLSySjGZFbItsOs4KJbag8YyEWZ3g
         cYlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225181; x=1797829981;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        b=ep1/5+haGc8E9vg/XA6Gda0mT/E5+Ea+Kg5G6tvx8I4HJLB/m8nkZS/CYjSt4WlXZ9
         JA1CFs+a1amgqmx33S2ZhJ9GPbOrBnesb3lpPhzw08+q8OGSPcS6ARCqUTj/02JiEM7G
         zsuhL3AyPjkPv9N3U1vMTdXvIGNYIH9gW3tjkl6fSLcy2TLqTNgXKFwJR5aCLvWbmCcV
         fXjFgpGK1Ic1xOexT+QkDYFCsit5iBngCu27VEB9bNKceSUyrTysS2XwA0pSLjWxJLYa
         tLVTAjC2nd3TXGuNiou5dZVLhHtG4wtwepR98ZHGQfsn5cowYf3wDwaEGN70lVrFEm01
         zxAA==
X-Forwarded-Encrypted: i=1; AL+hErFl83xiH99ScdyADJf/NEZHiBOJ5rabycgom/0El4QO97MTl2HbtamKs15tSCj+aqoyCVgjBHEX+wbR@vger.kernel.org
X-Gm-Message-State: AB4q+uFm54WQ5Wwz+3gxvCeuSMJEnrWWRtALmWLhbguqCZpyLaQ5hIij
	hJrFjamp/nt4ajLK4eiKxjj/lanb67hoSyTfjmZGfP25aBKbfYpxHP90FQQ+xcoL6vbxD8xoyLI
	e5BkSSHdFitBTE7gOctrsF5hYHqmt/e2+iKtkj99/WA==
X-Gm-Gg: AZFdTZeQgfer5JBzLgYDiuaTjdHEEH/THZoxeWGFqXqsKuip0Mr8GXCfPxKJVpAihjD
	cLVXWyz7pkYnERPLgJE7EDD1/UvKz6DwvdFoIKOJlrVrXOM0ZbwZ0t5J2/TKKKvzi8iMXarG35C
	l3YtRT5QMlR6SX3jdGZY7gS1iORBfuC3PtcHmmk4tufekf7ZuDJH8RLjB/GcvgQSjKcyc73790o
	BM9Db7uGNZ7QSZEkKqg334iNONzkrfr2wrjMIQg4uPn1LaXOaaeJXBzpG4iq4y/6aqK7+03dDJf
	pjJ1z+3f5qCfJ91tOfjUm/sfpt5rNKwGelM+5LQgOSOfb2kuMYcuZbZnHuRe4FQkCZb7vO8TgpG
	AUkklPO2SU9BiMkOKkVXDqrN2ghm7/lYuOG4tNvtxN4yvPud+8BRzBk8kAMkZYxdfPQSymRfl3f
	a1/xOg3N/60u5S6bzG8Ihc3pyUwmc=
X-Received: by 2002:a17:907:3d4b:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c55f3841e98mr352456866b.5.1797225181257; Sun, 13 Dec 2026
 21:13:01 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
In-Reply-To: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 06:12:49 +0100
X-Gm-Features: Aa3M54obGLgv9Ff8Xj2xeKe82zO6HFpBzD2K3qJvhDHA3mhLdN6MWBWhvP7mQCo
Message-ID: <CAOJNxRKUXXnb0a1r7QWscP82G8r7pEnQr9QofqE-gOcnUf6MPA@mail.gmail.com>
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before
 skipping them
To: james@jamessawyer.co.uk
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

On Thu, Dec 10, 2026 at 12:02:12PM +0000, James Sawyer wrote:
> A count with the top bit set is negative, so the size_t multiply moves
> p backwards, up to 16 GiB below the message. ceph_decode_need() cannot
> catch that: ceph_has_room() checks "end >= *p && n <= end - *p", which
> holds for any p below end. ceph_update_snap_trace() then reads realm
> info through the wild pointer.
>
> Opposite-signed counts can also cancel out, leaving p back inside the
> message. The sizeof(*ri) check then passes, and the split loop reads
> split_inos[0..num_split_inos-1] past the end of the front buffer.

I could reproduce all of these on the unpatched kernel:

  UPDATE, num_split_inos = 0xfffffff0:
    BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
  SPLIT, num_split_inos = 16, num_split_realms = 0xfffffff0:
    BUG: KASAN: slab-out-of-bounds in ceph_handle_snap.cold+0xbda/0x110f [ceph]
  UPDATE, num_split_inos = 0x80000000:
    BUG: unable to handle page fault for address: ffff887d016b4844
    RIP: 0010:ceph_update_snap_trace+0x24a/0x12a0 [ceph]
  SPLIT, num_split_inos = 0x80000000:
    BUG: unable to handle page fault for address: ffff887d044b9444
    ceph_handle_snap.cold+0xd09/0x110f [ceph]

and an UPDATE with num_split_inos = 0xffffffff, num_split_realms = 1
was accepted silently (p ends up where it started).

With v3 there is no KASAN report, oops or WARNING in any of them.
Every UPDATE case (0xfffffff0, 0x80000000, 1000, 0xffffffff/1,
num_split_realms = 0x10000000) gets

  ceph: [...]: error -5
  ceph: [...]: ceph_update_snap_trace (3)...:0 was blocklisted, do
remount to continue after corrupted snaptrace is fixed
  ceph: [...]: corrupt snap message from mds0

as an UPDATE with num_split_inos = 1000 already gets without the patch,
and every SPLIT case (16/0xfffffff0, 0xffffffff, 1000, 0x80000000) is
rejected with only "corrupt snap message from mds0", the same as a SPLIT
with num_split_inos = 1000 without the patch.  Normal snapshots (nested
realm, SPLIT with split_inos and split_realms while files are open,
UPDATE, DESTROY) still work, with the right data in the snapshots.

> The non-split message, and one with num_split_inos = 1000 in an
> 88-byte message, now get the same handling as a corrupt trace without
> this patch: "error -5", "was blocklisted, do remount to continue"
> and the WARN in ceph_update_snap_trace().

Nit: on the ceph-client testing branch there is no WARN any more;
commit ac2fad61bbbf ("ceph: fix denial of service issue in
ceph_update_snap_trace()") removed it.  Neither the unpatched nor the
patched kernel prints a WARNING there for these messages.  Maybe drop
that part, or say it is the WARN on v7.0.

Also, Max Kellermann posted "[PATCH 1/2] ceph: validate the split lists
in ceph_handle_snap()" for the same bug a few hours later:

  https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/

The two do not apply on top of each other.  They also differ for a
non-split message: with Max's patch an UPDATE with bad counts is only
rejected ("corrupt snap message from mds0"), while v3 keeps the fencing
and session close that Alex asked for on v2.  So one of them has to be
picked.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
