Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977872;
	b=gNxq6OwSW8yjAmCQH7Lsie4p3j5YDNP3RJknpfZCi5U9XBelGhvKh+Rg0DepzoUydEIg
	 yGRccazq/uzv0mr5l7jaKZLf9JZstqP8H81cbLcI1CUIMRSq/0+nlzTnbkcwm3ScEFeAm
	 ob3uHYBmyuQSfPu+cKjiDZlSj9d/tCPbUFSz0lIXwB1aFinAgn1rYTI9GqxQGnMdWwzxh
	 GFHmTrUz/n/X6wSUbABjaUP8ZELapPjL2r4fx+W5mwXy6sbCePDF3mlyCZYvj+66Sypsa
	 yjy9jpQMcqQbRGNr3Rk5u56A0uUlShYA4zO5YSRGBXe/ewjZkcB1kGuvxiZFEYfC7zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
	b=uGtt40fdEwF1xkuyPLrlypKWCrbFdL6+Nt9eQ/qDvj6dy1FvtayT5fH6aj2Um/QETXg/
	 vVVVF3IlpiJl97Xo95SC5vX2AuEhpHB7jiKaQN87YFoEJCt32ny1CS6XwY8ML4ids/2A/
	 NQ9ACRE95rgADC4Yw/gEUrUWl1t5JJGsNfALEK+L/IaRtwgNlEHstPNrTdRX1psz/QEj5
	 xth6pvs1UMaiWvNPgqj9pgdfZ3xRH2EDVOPKT0+d3KcUkWgAsF2xfPC79yGaWEMPPJyxt
	 C2ppH21iIYSLWhfwCc2+TvICTqW3eLPmUxzk846jCpXpiTx0MPZvpaAxCtyFz7Gb9wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RtCEYI2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9842E606A327
	for <ceph-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9842E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RtCEYI2a
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5578d07096so61953066b.1
        for <ceph-devel@vger.kernel.org>; Fri, 11 Dec 2026 00:31:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796977870; cv=none;
        d=google.com; s=arc-20260327;
        b=S7nDPSnuqn+MAeceQz9Vhf6mUCg8zCU7cwdT22ik9Q/XITnx6O0XUIZ/SD8Xpc4Svn
         2nJCBY0VkPEYFCIturJaga55vgpJBJnLY7OPzG3HhvLrExQ0+jVY3vy/cvBMh/IqhzGQ
         l3KVW8PoLydUpO0C1Ui3zEbfhBl5xWDIWkM4K/LRmHgweaLLCQN2XBy4tDU2gjfeYUbI
         C5xSwuMsvgttcvdn2dTXxiGcvTtM6q54+yg+Sx0ffUEQ5HZH8KZ3VHqVBU3It6ZHozy8
         7vNa8OExS1XAFBF79aTIx1eNuftGADMM9Si6xrWHQuYVrwYMCwVJhdi85yKnBklUbYVt
         tGpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        fh=7D3F7t2Pv6Ect14zYR3XakOeYf1goxoPeutx3jzFLqg=;
        b=dCMep3YPLQ2UGAeK/NyU8tr/xEuN5hcflSM2nTStkNN7Rbz/RP9y/5rVbXB3kPeeIB
         KxYSCKgVpOzlRtJyIO2rT4VZTaHUPEj+jpFmTXF7y8b0gVnxmmXZG1lh/EpdJkiNdNKy
         O40IV7/bEzwcDoLV0JYAzF3s2Hc1PBWs21AGqNS0sx+DzcfLvfdjrLseo46F31pyXML6
         cNThnM1Ll933eawa7x90ezx/dzP+Xl3M5w1lyebShG4XoPvdEEd0hdTs3s3eRufIZFJ6
         GGATzZBHPWDHlbpZraxL/0323qFYRS5XyditXPDf/CVA1vLeVWKBAnbRKiVSaEOn/Qe7
         qshA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796977870; x=1797582670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        b=RtCEYI2at8w9E3yKkKmtR71TtkZBC0vsSMvFdk2EsMvD5c6lFnnFQ4jnm5S/94FfJ0
         GO2B1m9XKFHWfVylpFYDzUNDHp3MvaRtxjT2oqsLjkHkxPxGVIeQBKEk2TRPBENvl2vI
         SjwrsvKd3KaYCOhwHIv8ftHcwJNOw6x4FUgcKWYSV8Eg/wHk0X7FDoOMqVYMjPTLmDfF
         xEffh0yQmXQNYswXqmICdOW1Qw04CBKXlE43WSUNT0ZMZUv2yeVzXLgSVl77cQ90JPsX
         PjSn82ghLlLkDPAmU1NM1VKuMFpdjePIQi0VWimZFKhOzkwQje2XynW61cPvcF2wivjn
         gy7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977870; x=1797582670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        b=dTsAkamOws/FO+EFLPHm9Ld+u4VggoWfMsEPeJYetJBuC5BCMO3kjHmXn435fIYQIU
         a5HLETSXQ1QGE5qy7Q+J4ZG6fCLFdgm9lB/FnTqjUKd1ZQM13+v+W20L+EnHtvNSONVz
         UVhbQx/yQ0z2VuIGCMqBq1uej431zt5zJ5pFfCMa/FOXYilNURJJhyVjmq4a9V4QZ94h
         dc66hZKv/7PkA9GBbgIEzbKynD2nyXoPIPy/2jtgZksjcc05btS/wLlE8HmauB3Oybsb
         bd8q8DT8bheTmNPBzEeVmDJhAtTS89EG7HzjFTlYVygl03cdhEJ2EEt0i/A0xDSnQ/xj
         iMIA==
X-Forwarded-Encrypted: i=1; AL+hErEhyiDq8br0AvX51+NuSPapNn5g0UpVs7uR4mSpmwfQ46LhUWDUtpoNUezq3nWtwr8LobA6ZbiwIia5@vger.kernel.org
X-Gm-Message-State: AB4q+uEBY2blFj3sab/E4GqWys5i3kL24Ad8BA7GRpJrpaX4z7G82ubH
	KukmXyXpVUohzkKkju0XDZi9ajPzNR5YrFhgGONKbvHSjAl88nfXkFxGd94g53bTfZPHSj/eNSs
	rihxH6Q8NED7E8WXMAwUtZabPRaxapOBVULBI5UlUJw==
X-Gm-Gg: AZFdTZc0kItXZHY3WN0zTNZ2SWAf9Qe9I/4c5TwHOZSl80sv38jLPLj4nObHvSxh6B4
	gmw9RK8IpsRppZOAEPo83lbS/OXniGkAXPxamyRl5uzWccU+bPbkRahcItkppFmFggqlbnr70sc
	djzoakFgKIMSFAaqdAPijFedmLSgHUR02uV+a0gYebsRnm5O1qsiJ6PvsGo23twqqJfbqUzxAaS
	4fFcoW2IVh8USYkMy151EDqTa0buq9IejJpXdqqdwV6qHf2GjyhDlynZ2zLmF0dpzFD8rKBTu2K
	LYTZO78VGHtb+ZjPPjsfU1V24m1cWC7qRxheXRF9g3hT2QbLoXDhmefWaciz9ofEqVD14vbubXA
	7MLj4n3wAh7613oagZsl4PuNsWjNBU+J+6wE2vtYytshMiIitewYL2Qam9dR7av7nDArvZIOf3t
	Pq7rCzRTDeFqcQdgqsJS6HroRcJ0M=
X-Received: by 2002:a17:907:2d2a:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c55d6f04a04mr73420166b.16.1796977869754; Fri, 11 Dec 2026
 00:31:09 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com>
In-Reply-To: <20261210134637.2780469-1-max.kellermann@ionos.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 09:30:58 +0100
X-Gm-Features: Aa3M54p7M5KqFDFrXHQbLGvIWgIgV1Sz9V35RlBCGQKe9lWiFUModdK26MB5ynQ
Message-ID: <CAOJNxR+VgZCzPBTqaVmVM0meSaihrJe4Hires_3fU5u+kqfaMA@mail.gmail.com>
Subject: Re: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max,

On Thu, Dec 10, 2026 at 02:46:36PM +0100, Max Kellermann wrote:
> num_split_inos and num_split_realms are decoded into int.  A count
> with the high bit set moves p backwards, so a corrupt snap message
> makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> message buffer.

I could reproduce this.  With an UPDATE whose num_split_inos is
overridden to 0xfffffff0 the unpatched kernel reports

  BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
  Read of size 4 at addr ffff8881562513c4 by task kworker/2:0/34

and with this patch the message is rejected for every count I tried
(0xffffffff, 0xfffffff0, 0x7fffffff, 0x20000000, 1000000 and
0xffffffff/1 for inos/realms, for both UPDATE and SPLIT):

  ceph: [...]: corrupt snap message from mds0

Regular snapshots (SPLIT with split_realms, UPDATE, DESTROY) still work.

One remark, not a blocker: a bad count now ends in "bad" with the
sessions left open, while a bad trace sets close_sessions.  A SPLIT that
is dropped this way leaves the inodes in the old realm, and in my test a
write after the snapshot then showed up in the snapshot.  Setting
close_sessions for the two new failures would be consistent with what
ceph_update_snap_trace() errors do.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo

On Thu, 10 Dec 2026 at 14:46, Max Kellermann <max.kellermann@ionos.com> wrote:
>
> num_split_inos and num_split_realms are decoded into int.  A count
> with the high bit set moves p backwards, so a corrupt snap message
> makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> message buffer.
>
> Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
> for every op, before taking snap_rwsem.
>
> Fixes: 963b61eb041e ("ceph: snapshot management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>  fs/ceph/snap.c | 32 +++++++++++++-------------------
>  1 file changed, 13 insertions(+), 19 deletions(-)
>
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968ab6a1f..479ee2357870 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         void *p = msg->front.iov_base;
>         void *e = p + msg->front.iov_len;
>         struct ceph_mds_snap_head *h;
> -       int num_split_inos, num_split_realms;
> +       u32 num_split_inos, num_split_realms;
>         __le64 *split_inos = NULL, *split_realms = NULL;
> -       int i;
> +       u32 i;
>         int locked_rwsem = 0;
>         bool close_sessions = false;
>
> @@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
>               ceph_snap_op_name(op), split, trace_len);
>
> +       /*
> +        * Skip both lists even for non-split messages: the MDS can include
> +        * split_realms in an UPDATE.
> +        */
> +       split_inos = p;
> +       ceph_decode_skip_n(&p, e,
> +                          array_size(num_split_inos, sizeof(*split_inos)), bad);
> +       split_realms = p;
> +       ceph_decode_skip_n(&p, e,
> +                          array_size(num_split_realms, sizeof(*split_realms)), bad);
> +
>         down_write(&mdsc->snap_rwsem);
>         locked_rwsem = 1;
>
> @@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * (with caps) and child realms that belong to the new
>                  * child.
>                  */
> -               split_inos = p;
> -               p += sizeof(u64) * num_split_inos;
> -               split_realms = p;
> -               p += sizeof(u64) * num_split_realms;
>                 ceph_decode_need(&p, e, sizeof(*ri), bad);
>                 /* we will peek at realm info here, but will _not_
>                  * advance p, as the realm update will occur below in
> @@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                                 continue;
>                         adjust_snap_realm_parent(mdsc, child, realm->ino);
>                 }
> -       } else {
> -               /*
> -                * In the non-split case both 'num_split_inos' and
> -                * 'num_split_realms' should be 0, making this a no-op.
> -                * However the MDS happens to populate 'split_realms' list
> -                * in one of the UPDATE op cases by mistake.
> -                *
> -                * Skip both lists just in case to ensure that 'p' is
> -                * positioned at the start of realm info, as expected by
> -                * ceph_update_snap_trace().
> -                */
> -               p += sizeof(u64) * num_split_inos;
> -               p += sizeof(u64) * num_split_realms;
>         }
>
>         /*
> --
> 2.53.0
>
