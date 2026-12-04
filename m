Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351866;
	b=DuXrWPMPBNdYN7kI0FgYfvonxg5XAgr6sMqv8NffyhKkx0Fcb5p+J99dipFG9xMHoXEL
	 WI0SJwHDEAivA6oUrW1QLyMpdfubeR2Bd2/lL01z4m1D8IZXyhjfAdzcCZ0Ps291Jrenl
	 CbztRZUtHN7ASwhi/XTL+1c/ayr7yV3gKvWk6fhqOAFtYAOR93vEOzsh320aqqPvFNpFk
	 Y8bpszCDxMZRfCCw6F30jwolk2e4qvIIta/vZ+qagdvHC7I1dhOVA69YxMqcikhsdqg+O
	 oM6gMn21BMlUY7aLi8wfEjwy52ocADtt2OA/1m8zdacrUxAbdpD5yG91r2GCxyK8saA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351866;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdJc8HxwCE840QhRPSqpM1rXMRWSeJpeVCKgEt1za7M=;
	b=lfME6xFOVEGE13cd6JC6YaBRlGsDzD6nrTtsCsCcdLNcj6VEiZGEDfGAQ/1wjaLINwyz
	 RaoN+ua2wGfG0wRPzDLwxQ1IDm5Qxjgi01knwU969sjE7uvbopl7FsF33cgIVLY/E4DvW
	 boMm+pmzeBS+37wytHCHIDj9rCnimKgwmlNFr27zvVltQzINTlPwUxVrptFZIP48QoaSp
	 jHBPi3UZv5P4HFdsgo/seMFo8gP70aGqPNESr2pjljJj6ap0z4BjEJqArLyjK/QzRiAHA
	 y/S9bueXntOYAEtqZLq/sGs2aMsahzwoRGuWEI8Eml98OdAkOVugDbl3WkTWo5zmK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6UmOgDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A76606A687
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 02:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6UmOgDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1AC1F00936
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 02:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351866;
	bh=zdJc8HxwCE840QhRPSqpM1rXMRWSeJpeVCKgEt1za7M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=G6UmOgDGOTgmvq1/LaUMddLSCtlDnoHjar/P1mIe7+66mRg/uAFV7FlyMMh3HIBbv
	 yps85YCdZiRzmlYj8a1DKnHayGeU+pnlzx79IdJvNzSo7Xk1Jm8Rqxidh8uQs1wKQa
	 HNisdMbmzZ4s+NvtQKywcCNASBX4vBKC5l5jzGZZbmzHFw0wy0B26MhhVc2SOiewft
	 1YL0iQvuRs4mvnsYwi2K3yX90kxDhQC89KPRJVXa6E1JTMRl6Tl2rQAA5zUY2Wr0r+
	 cQr6L/UL9hN1K1fROLIlS/LBtY0iAGfmr848rjobwsIL9r+mu8D8mkAplltPZIIbf/
	 77Ygku50DYN9A==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3affe51d18aso3989581fa.2
        for <ceph-devel@vger.kernel.org>; Thu, 03 Dec 2026 18:37:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIoGdrJ8u+EsSfNG8z36gLGCBJFLMiyenoNyjr8RtidtIBN3I9QSXLBYEdfSPrVsh7UtT2YRAq6lm/@vger.kernel.org
X-Gm-Message-State: APuU4Z8oJgwBYk/Vo2in5g/sfzT9sQPAp2zv4vyhWd00cxkz02NN7vyH
	KkPHb9Whh1gFhujFfX2mwzx6dYj5p79Zc2a4du0TzMd6GJXExvFwvvToMqFQQt9Ae4HzR2Gk0Cs
	JwT+EOprlYvn6EJ15JqyHqqMF4Graodo=
X-Received: by 2002:a05:6512:b90:b0:5c1:5715:bd00 with SMTP id
 2adb3069b0e04-5c38619da6bmr111205e87.18.1796351864724; Thu, 03 Dec 2026
 18:37:44 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203031823.1474870-1-dlzhangak@isoftstone.com> <1796267904.6B10DF80.000.4jg0FX4g0sz30hc6@fangwg01>
In-Reply-To: <1796267904.6B10DF80.000.4jg0FX4g0sz30hc6@fangwg01>
From: Xiubo Li <xiubli@kernel.org>
Date: Fri, 4 Dec 2026 03:37:33 +0100
X-Gmail-Original-Message-ID: <CAOuZWzzGCTsxuAJ9NxKQX-8p9YFbojHVjjtyNE0KOaVoPKRTUQ@mail.gmail.com>
X-Gm-Features: Aa3M54oxnEMKXd_-KmMfVbL3YuwPV-KBUsI3qIkWhit57nM86md9N6VxicddWBA
Message-ID: <CAOuZWzzGCTsxuAJ9NxKQX-8p9YFbojHVjjtyNE0KOaVoPKRTUQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] libceph: zero r_ops slots on request allocation
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daolong

Thanks for the patch.

Reproduced the double free on the base tree (KASAN, init_on_alloc=3D0): an
early ceph_osdc_new_request() failure released a slot still holding a
stale SPARSE_READ op and freed its sparse_ext again.  With this patch the
same test is clean.

This deserves

Fixes: f628d7999727 ("libceph: add sparse read support to OSD client")
Cc: stable@vger.kernel.org

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

BRs
Xiubo

Daolong Zhang <dlzhangak@isoftstone.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=883=
=E6=97=A5=E5=91=A8=E5=9B=9B 04:19=E5=86=99=E9=81=93=EF=BC=9A
>
> ceph_osdc_alloc_request() allocates requests from req_mempool,
> ceph_osd_request_cache, or kmalloc_flex() without zeroing the trailing
> r_ops[] flexible array, relying on callers to initialize every op slot
> via osd_req_op_init().
>
> However, ceph_osdc_release_request() iterates over all r_num_ops slots
> and calls osd_req_op_data_release() on each one. If a multi-op
> ceph_osdc_new_request() fails in calc_layout() or
> __ceph_osdc_alloc_messages() (or a caller drops the request before
> initializing all slots), any uninitialized slot can retain stale
> contents from slab reuse or uninitialized heap memory. In particular, a
> slot reused from a prior sparse read can still hold
> CEPH_OSD_OP_SPARSE_READ and its already-freed extent.sparse_ext pointer,
> leading to a double-free.
>
> Zero req->r_ops in ceph_osdc_alloc_request() right after setting
> req->r_num_ops so every op slot starts with opcode 0 and is safe to
> release on any early error path. Also clear op->extent.sparse_ext after
> freeing it in osd_req_op_data_release().
>
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
> ---
>  net/ceph/osd_client.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 22a793a4bdc8..b01edcb72c5a 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -384,6 +384,7 @@ static void osd_req_op_data_release(struct ceph_osd_r=
equest *osd_req,
>         case CEPH_OSD_OP_WRITE:
>         case CEPH_OSD_OP_WRITEFULL:
>                 kfree(op->extent.sparse_ext);
> +               op->extent.sparse_ext =3D NULL;
>                 ceph_osd_data_release(&op->extent.osd_data);
>                 break;
>         case CEPH_OSD_OP_CALL:
> @@ -531,7 +532,7 @@ EXPORT_SYMBOL(ceph_osdc_put_request);
>
>  static void request_init(struct ceph_osd_request *req)
>  {
> -       /* req only, each op is zeroed in osd_req_op_init() */
> +       /* fixed header only; r_ops is zeroed in ceph_osdc_alloc_request(=
) */
>         memset(req, 0, sizeof(*req));
>
>         kref_init(&req->r_kref);
> @@ -567,6 +568,7 @@ struct ceph_osd_request *ceph_osdc_alloc_request(stru=
ct ceph_osd_client *osdc,
>         req->r_osdc =3D osdc;
>         req->r_mempool =3D use_mempool;
>         req->r_num_ops =3D num_ops;
> +       memset(req->r_ops, 0, flex_array_size(req, r_ops, num_ops));
>         req->r_snapid =3D CEPH_NOSNAP;
>         req->r_snapc =3D ceph_get_snap_context(snapc);
>
> --
> 2.48.1
>
>
