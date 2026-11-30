Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796005559;
	b=AfD5TRM1N41mh1mY4VOTwBYoZdk87zElKvR2gcjqoAUxy6CT1wu7QL26mZKnUCkaFZbn
	 3Su5tLS8YQ/uh075tWnVV3C2bDI8qvk56PVEKq1z9sEUVO7b5NZ06IsR2KekX/4saKQWz
	 3rHCP0rGMvm+zF0jMkbuN5pi4Lm56+1/vkGcFf8u/7FfA+Yi6lSCjXQySV0/GomduKGiB
	 Q0OBNoumk20W4xKtBDAnRO/bioEKaI0PHRhB2qm7pqtm7ECksJkzMMlQChWIy6g/E/RDo
	 j8eDrUcxThlJsYUPgv/3pclKjAGdwgDGvMyEIIRRIHkAvBoUO5qCGFTF59HblDK8Ojw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
	b=w2KIqotGgXnUbeqDQWi/bVsOLX9U0fQfiAqYxFSwKcPnx5ZXIimw7RZ+FnahP6BtWHs/
	 yabmzu55UN+CLampjZ5z9fSCRUNXZt8m4ti9Q+8YIbCnz0i9XAWf2CCz3akTofS1PBpjJ
	 U3h59TP8794IxHVHKiJAC6UHy5GiT30w0PJpFFMS62KI/6Hiy9ukcqInbvsOufHdo0Hki
	 yDf/MsnOrwKHRhvv989+yX6eOz6k6vKUwCzzHdUmluoBjdnxP9ata/oU9LMzLsbdCRFjP
	 x7PfbrZZ8Ao3BMsb4CUGbL4TtPmuu/kadcL7CbJRDN4dc3j6XRcBEgEQlz50coW65Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mqahIGbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457A1606A31C
	for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 02:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457A1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mqahIGbz
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50e26763a4so686682466b.1
        for <ceph-devel@vger.kernel.org>; Sun, 29 Nov 2026 18:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796005556; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3AyPO2aBlx3IU3v1U8ojnZjPyuwucvvrswNpvAf8357bfQsNAKXwvytrXThE/ryHY
         Lr4+Np2wNuhdH2vpqBkjpTkpIsElFJPK/CnvHx9J1JFBuNPGmNsr7Xn1CiD1VvcMCci8
         FS9BuSbKelZwSH5r9I4D3ZM9GX48Wo3ilKqmNjGkTXJX+MsTtUgKDbqal1VAB89Jw5xI
         jL/OIMvxYdlwqHwXTbvPZQ8gNCTldmdJKjxv6MBM9qXql9Veh3xepWH/hNRJouRSMUXg
         LilOm/tJtFvOZpyioRp6GeSn2BnZmUEX5FGulR9TtELeAFSqV1oy7l5hBI4fQOYPBExI
         Ss+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        fh=YFM/rr0xhiUgBiZTYnozyukpdqe04+gRr2XfWz2H9B0=;
        b=LTpbhJaA3c5VmMeFeAcL8LA0ACQwoHqOJY4oIf6QO+NRHCtdRsfgfO4Wp+ZAbGWx8f
         0vsBzcb7Ra4zkeXPmyy5IB54+tvaK63Q8jiqgaOpw9D1pfzVyG7AJWxD5qtaEy4DOYsT
         avyPQJ9PNkNde/mKqGvg8EyyCS6cxnQ5rZMO2JgBFezq9nnoWV9Vo/WOVIzsoFKZfu0Z
         UDWJN7pW90GAABZo8retULt5zyu2mD80CjaTK2jEcsAGX6ERpwQbC6kzlv7+TKs55b0b
         F5MyLRztCijrMaERLvy5RT7BdO/EdCEKYfSxiGxcN/CZBPuhQZ24J1USeZwo/OJxH5KH
         VXVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796005556; x=1796610356; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        b=mqahIGbzA/bSxoy1VCismpMHxELxWDsWcx4+LC4WBxXr+qAqq9iBgqYn53hUVxsV+E
         i0pJyqyBnfHcxYiMpzOtOIXC5oryLnPXzs5cl1xdmTdfFkRq4Q17vwB/0K5zitPAe1ij
         cksSZBoRmZ2ejs1FaCrhxj1/fXVPUF68ZZWVuV1dMv/kMf7WzdGYaxSjbrnUCa/+tDnC
         C26r6M/HL7xLzLngzfWfHZLh3tNX8ZEz/hWBMMOvwB4GwXVuSEjchBPqHGG46g+Kmnbi
         eWNZUrfkq3ulFsU3oiTC7DI1mdyT0pMeWnwuWzpp3XGrQr7S7N8FDn4wqAJ7RJhZWxeg
         gjXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005556; x=1796610356;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        b=neFGhJJ0RUIRaB/8U7cLYUQETRihuW68T8Wxh039Sv+tYvSvrCFJ2dRnKoMD/+x8Mt
         cbx4KhvlgQ/ysopJVPg8VSlkpykmL8Y/DHqAZN19tjHLY32fJ82rt8VI4lh3ihb2DLvD
         ke0ozGGBFOcxBtV9ddt1oH+gAuainD6rMLJHH4OGFF7cvSStYxyb7Xb5BMirZpQwMNbe
         52zQ+81jJA8DUNzjW8AyXIEgIt1BOAzDnXW+n19PeEnP4wV7c54nIqhHkye/MQuHhz6N
         Uz5Wy4RLrs0saJBRZWHgH/xlYNBSHgqEKxeDJ1ViAdvBb7jA/SX9Zu3hKJF5HQ+dOPXe
         +EVA==
X-Forwarded-Encrypted: i=1; AL+hErEMsbi++A7rrzsJKGICxydXe1iZP9PC32N7L6Ca8f9mvO7z2Z9wlC/AT52O/stJxdDCu1DWuGtNyFcx@vger.kernel.org
X-Gm-Message-State: APuU4Z+X93GU73AV0nOijevpdaHUSYpIEiAcHEyZ0J/m6hBa/O/TTPg1
	01t3GYPLXVIBX0vGRZoWwmV0a8TI8I5aHHDNkgmDCuTkO7HwhGNTWgJp8rLDRCDX5FgTatM9BEY
	234GdhDAE4/ASAc9Jafacc0HTdpj/q5BxzYNMG6Fx5Q==
X-Gm-Gg: AZFdTZcfDaXtfq5SFQDF6sagQjJRy98sNoCzk5CPAD+omG4yaU9W+e4JHP0NHVJIBds
	8TQzcackyXaajPw08slIflQlafArajaWeAANedV6xUtHfXswHqGyzrTh2xnAnjRbMnH1l64hCHQ
	oIMFOE8X8ImSRFOMfEfRBys7uqrSygaR5zWnyrkP5XDvSfpPM6L+NXXcUDcSC+Ng+7KFqsw3WF6
	9vLmLMIJ93VPCptpUrM3hMikNQvGhwLqT08/JtM0iuQFIOPYos/ZqKVdqfT65RTyvybwSmWIA/c
	ZUAXrwBU8Ssyr1bv7ZPCmSE3Jcdk8tWY9awk+1lWZMzklpBuSHm4dgFceIenPbsChQrvgGh1WkE
	oJsEzBvtj6Kdw1dZavOGqJUkuaM2A2ld/PG1GnRaqrjhv2PYhSYMMoTkaR5/THLcozJLpvGSths
	z9Uv/gCWSoCDVFCPYtsTQpaAVogSs=
X-Received: by 2002:a05:6402:42d6:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6bb3e3f2f7dmr10946830a12.3.1796005556271; Sun, 29 Nov 2026
 18:25:56 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116103502.20414-1-hdthky0@gmail.com>
In-Reply-To: <20261116103502.20414-1-hdthky0@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 30 Nov 2026 04:25:44 +0200
X-Gm-Features: Aa3M54rNff4sG84v2XAhUZYf2J8_A_oIVcRcWwKYBiDfQltfXeLOdeXjPQlIk7g
Message-ID: <CAOJNxRLf0xqppMtGhmnzp+SdZSAV5w7fsTq8EURuuk_H19rjkA@mail.gmail.com>
Subject: Re: [PATCH] libceph: don't reuse a middle buffer that is too small
To: Xingyuan Mo <hdthky0@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, 
	"open list:CEPH COMMON CODE (LIBCEPH)" <ceph-devel@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> index cc7db8c61db37..754d051fe771b 100644
> --- a/net/ceph/messenger.c
> +++ b/net/ceph/messenger.c
> @@ -2098,7 +2098,11 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
>         }
>         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>
> -       if (middle_len && !con->in_msg->middle) {
> +       if (middle_len &&
> +           (!con->in_msg->middle || middle_len > con->in_msg->middle->alloc_len)) {
> +               ceph_buffer_put(con->in_msg->middle);
> +               con->in_msg->middle = NULL;
> +

Hi Xingyuan,

Thanks for the report and the detailed analysis.

The same fix is already queued in the ceph-client testing branch:

  5d2e1e3b4ae8 ("libceph: refresh middle buffers for incoming messages")

It makes exactly the same change to ceph_con_in_msg_alloc() (the
condition is only written as "alloc_len < middle_len"), with the same
Fixes: tag and Cc: stable, so I think this one can be dropped.

For the record, I tested both versions against a fake monitor on a
KASAN kernel (7.4.0-rc2), with libceph built from testing with
5d2e1e3b4ae8 reverted ("base"), base + your patch, and testing as is:

 - msgr1 (ms_mode=legacy), two AUTH_REPLY messages with middle 64 then
   2048 and 8 then 256 bytes: base hits slab-out-of-bounds writes in
   _copy_to_iter() (Write of size 2048 / 256), same as your report;
   clean with either fix.
 - msgr2 (ms_mode=crc), MON_SUBSCRIBE_ACK messages (m_subscribe_ack
   singleton) with middle 64,2048 / 8,256 / 2048,64,4096 / 4096,0,8192:
   base triggers the WARN_ON() at messenger_v2.c:3089 in
   __handle_control() and then the same out-of-bounds write (sizes
   2048/256/4096/8192); with either fix there is no warning, no KASAN
   report and no crc error, including the shrink-then-grow sequences.

So your description of the v2 side is right too.

Thanks,
Xiubo
