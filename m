Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796359521;
	b=D2vwZ+XGYyNJsZ0ybH81VviRbJE9JzbC0UuBroqW67jekNkZYMc99zJJ0oOeKoeb1W2Q
	 9A+oyVj5VoMh6lJikHPA29DPrCsyXUMPz49iMA3xcbdgC5jvn2fKc/cpbvspZd2qiwnvi
	 IRkZH3DcM2k8X+5Vj/4/uVIt9rmeqUQZYzMQ/EN+gQF4Qpkq/j/7UxU8+p2nhV8mjXcul
	 zmwppBjGSSWfTbiJpoMrVM6ox0CL3mbozcQ/gMDtN/441q6UGulPfPnTj5VUmMW3hUnCX
	 TZufKEpHF5LMK3tNSLvaoIdEr0ktplOcBpzPIi/T2XygNYdF9OS69EBO6pilCbItOEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/icDBsEjyGcrX4ZHKoCw4lhF+gI68iIWxq9Iz15kFKs=;
	b=Ojfcq9Mh5qx/032z65cPsajrE2l90LtSR5MJOvLDO8yAMTs/tc5exNJcU6HhEfkgDnFN
	 daBIHTjHvn1ryhkP+3t948FxPq6Joc8jt7MpYJ81C5VqmUwJXSbjo3sJjpFfOb37rKIjP
	 7Tslj48gskENNbmQ5SoQLUwpQuUf3PSOiIfyWHejiRSntXhgVKT6FEBM96ubmN3XZd5Pr
	 riI/3DDP+Jo3/E+wTHe6P/nfO+veT+D81cqcMpt7FM/UHQkLyDv/JUdpC3iXLLiSu+rhm
	 3m2d1/ZPVbeThwW5ypMXyJuQ3QMfZO3JjhnNiTazzTupflu/+TEdyLUqhA4smGKRMGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B4qLwMY5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6221C606A322
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 04:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6221C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B4qLwMY5
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c515369b627so86367766b.1
        for <ceph-devel@vger.kernel.org>; Thu, 03 Dec 2026 20:45:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796359519; cv=none;
        d=google.com; s=arc-20260327;
        b=EZme+CVoVjZnqteRDK7l0HHpMGnluVL8MkF0JDqc3cQKgHlqcVFRgVWe6aoue6a2GB
         wUjjPdOMfwREXuYMz8so8dHcB/TiL7gGiUwhkmV4Ojzp5Qp7ZJ3aY3zjU5tznRapIXWI
         wecg+VdyKYAKZZHN7nGSzeTGphGlF+oLoIn3z2k9rXwFlNDl1pHjx/Xa4K0e24hc++O7
         XxRr+PCeNh0yh4ryVyH1cBQSS/qQak7XJqkfnI/npwgtArPW8JD9tyQMkAdo7K/Nxe9f
         vH8eHaQmMSsfX9QZm75SkSpUdZGM37kC22XSJZ4SGW3NFRGtL3tk6omDiwMLdlSlVo+7
         SjCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/icDBsEjyGcrX4ZHKoCw4lhF+gI68iIWxq9Iz15kFKs=;
        fh=nox65qcdVomuQ+U9QEvaAlwMmfBhUo2zcIYIaf1hRVY=;
        b=JztDO1rzRD7fJ8VsY7tPVGx8Sisw9jPm5ziEIFLnnElDNt0rnTqJRTJf3xBNxnO62n
         bVOhHD/mZEFzxdyxiseV2WEoCoBGmK5+5xWR+1PUmuq8ITGLgkiExZyNU/hhGphKwYGV
         h5f7w23DgQt3pmpMiDJEJZlZ23uuLILnLw6NDx2GPUH6lpLTc4MDf7EO+61aGWMVJOiN
         m1cF1QYbKmOiJKixYlEJo9whga0OMbl/IF3ghW9S2BmTvLFJ4rMrqMYoz2g+qvirVGLJ
         J5Fk901yiM+c/k92ulnzhEQsKXPl7ZAQn8T95RCBzdEoYlvsWBAD7zA+vOtiqW8Ii6vN
         Z1nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796359519; x=1796964319; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/icDBsEjyGcrX4ZHKoCw4lhF+gI68iIWxq9Iz15kFKs=;
        b=B4qLwMY5biuv15o5mLJvACgIPXA/iEL0NAGOnJvN6aXEr/9ocq/iHL+bLlkivZJATx
         igF1R1ywR9/6xlIki/RAW00QSmFcKnvRDol+z/XR6aObr46Ixbvg+R3zJnZOcwVLoRq3
         SmAzgNBT7zpxoikpo65drLrJIU/xG95rX2jREEoXFE2CFIRYTsXtXlw5/LO2GLvQt0QD
         +jiyvj3uXO4A+Fc7yEXJGbYYSF7m0epclGfxJhz/zfr+AEDkpxaD0fnHOqif0YSdLnKw
         ifk1qOumwiNd3gT0xTWxa9+BkIP4F7jZmbbzeSVBP+10a0oTDniHfGPi6Q9ZBRNssYcP
         Y38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359519; x=1796964319;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/icDBsEjyGcrX4ZHKoCw4lhF+gI68iIWxq9Iz15kFKs=;
        b=xOpPk6Kq41dvLYMeAQp15ZjWvnNR/XI/OIjjSfw2fjrhxytk2ukC6oRhRyjqxccGwU
         bH8y9R4GGCkMzF8wxvBBZzvroQijGuy9G1SMzOU2MoHnKg1NiaVDy7Nfhq9VYREng/n+
         ugTvBzQYiPZDpsk331GoxbTH290fan8UDoq9RMr9JM+K5tDgkxqjeuXTbF3KmQ+gh6ED
         pDDdKlrU039tzE8GAGWCVyEBK6gMTvMj01RzP48xEiPSiWhi20HoQxBRavP3R5Qo6SaE
         OlotdWhJMsZaKDHSYoTfU9Cz2a+JR6ZlwAgPjFIs7XynJVEqU72rtXZP/fNm2dd2KYLT
         nC2A==
X-Forwarded-Encrypted: i=1; AL+hErGJlNVbG3hQUnrx9IxLNgQ+pGSIyWnq8pmnHEnIZbSsM8oteYmcpGBLyLd1H7m2iaNZO93FLWrf+8qo@vger.kernel.org
X-Gm-Message-State: APuU4Z+JNuioeWBbAvLA4YjG3NbYhIFq0TWXIRBcjuVgXoCQeEPNSraq
	Ul+HId28Q3IbC8xwjG+A3EeDmca3D8zKxBGduRwTqPbQSscwSzsiNR6eGKWY7fv58A/BGpxTmL6
	8tr3oKyt6vl/NLUpELIio3rHPKbLQzO1E3xifFwZEWw==
X-Gm-Gg: AZFdTZd0piiRiJVDWrQqx98Iy20GhPH/beEWPBllaJTO98KUZrW3XphgKe5zRZsPaeS
	LUyewOjL7F8RU5AnONQBaP4/e8BIcG1FEYSMfBKP1EDlkBASfYmEgtG2m/gPf9tBjlh3nXvwzJw
	ScLDo9QG1yeUr4zq2F+t8JH43+cN8UiPmd9Dw8WDyla9kl/E+IW/NDYzF+3vJ2Vc05r3u+aBKwn
	d3a7/0BLJtGXpLuLgq6lL/veR9h6+cZODoF7S59lpOrlMp6vs3UK0nKeD/gwSt7RzvGl0+aijNu
	WrZjfEXRyQZVOiyoX88F6+Y8e9yh8OsSUF1/wMgXNxiRk46mlmul+mu88jysISLHSvCHMekjKgW
	JBOV2QJZfCz1sASTY/Z8qscMw1E/7wdwo/yeeXz3KR6negHF1jOHWzck2EqvUQAbRJ4HAjsenLh
	fcTBnpauDeVw/WH6lPjVFs0AmNxR8=
X-Received: by 2002:a17:907:73c7:b0:c51:e1d8:5748 with SMTP id
 a640c23a62f3a-c5261b3858fmr42049066b.3.1796359518551; Thu, 03 Dec 2026
 20:45:18 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pd0tifl4cmVsJYvhLtXKDQAUwW7f3ntTg3E4@alepacheco.dev>
In-Reply-To: <pd0tifl4cmVsJYvhLtXKDQAUwW7f3ntTg3E4@alepacheco.dev>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 4 Dec 2026 05:45:07 +0100
X-Gm-Features: Aa3M54oJ7Vt8inhql-rNS6-oMuj5J4HwovafnzKKIbJHzmIUVPKmtJZDtePXqB8
Message-ID: <CAOJNxRLKydWxkTfq__EWaZH6jPEYujrswbz3xXFASj+m0cjSBQ@mail.gmail.com>
Subject: Re: [PATCH] libceph: validate CRUSH tree bucket node counts
To: Alejandro Pacheco <ale@alepacheco.dev>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alejandro,

Thanks for your patch. Nice catch.

This one doesn't need a crafted map, and I think the changelog should
say so.  On a vstart cluster (tentacle userspace) with a tree root over
three straw2 hosts, where the root's item weight for the third host is
larger than the host's own weight (0.3 vs 0.1, which a compiled map can
have), a plain

  ceph osd crush reweight-all

leaves the root at node_weights [0, .1, .2, .1, .5, .1, .3, 0]: leaf 5
is updated, node 6 (.3) and the root (.5) are not.  With krbd I/O
running on a pool that uses that root, an unpatched libceph on a KASAN
kernel (testing 3f90412e989c) starts reporting right after the
reweight-all, and not before it:

  BUG: KASAN: slab-out-of-bounds in crush_bucket_choose+0x9a0/0x10a0 [libceph]
  Read of size 4 at addr ffff8881183e298c by task kworker/10:2/568
  Workqueue: ceph-msgr ceph_con_workfn [libceph]
  Call Trace:
   crush_bucket_choose+0x9a0/0x10a0 [libceph]
   crush_choose_firstn+0x1cc/0x9f0 [libceph]
   crush_do_rule+0x7d2/0x1250 [libceph]
   ceph_pg_to_up_acting_osds+0x19b/0x26f0 [libceph]
   calc_target+0x5bf/0x1f80 [libceph]
  ...
  The buggy address is located 0 bytes to the right of
   allocated 12-byte region

That was 2775 reports in a 150s run.  The I/O itself still succeeded,
because the value read happened to be >= max_devices.  With your patch
the same run gives no reports and every read verifies.  So the
mapper.c hunk also fixes an out-of-bounds read on maps that a cluster
produces through a normal admin command, not only on hostile ones.
Please mention that, and drop "Not tested against a running Ceph
cluster" if you take these results.

What else I ran, on the same KASAN kernel, with the patch built as an
directly:

Crafted maps (one tree bucket rewritten in the binary crush map):

  num_nodes 0, 1 item     before: Oops, KASAN null-ptr-deref in
                                  [0x10-0x17] in crush_bucket_choose
                          after:  decode fails with -EINVAL
  num_nodes 1, 1 item     before: task spins in crush_bucket_choose
                                  (height(0)) at 100% CPU, unkillable
                          after:  -EINVAL
  num_nodes 6, 1 item     before: KASAN slab-out-of-bounds (items[1])
                          after:  -EINVAL
  num_nodes 255, 3 items  before: KASAN slab-use-after-free read
                          after:  -EINVAL
  3 items in 8 nodes and in 16 nodes, weights leading past the last item
                          before: KASAN slab-out-of-bounds
                          after:  firstn maps to [], indep to
                                  [NONE,NONE], no reports

No change on maps Ceph builds:

- A crush map with tree buckets of 1..16, 31, 32, 33, 63 and 64 items
  and a tree root over them, with firstn and indep rules.  The
  crush_do_rule() output for x = 0..1023 on all 23 rules matches
  crushtool --test --show-mappings, and up/acting of all 4096 PGs
  matches osdmaptool --test-map-pgs-dump-all, before and after the
  patch.

- The same holds for maps taken from a live cluster after the builder's
  grow and shrink paths: "osd crush rm" of a last item (16 -> 8 and
  32 -> 16 nodes) and of a middle item (size unchanged, zero-weight
  hole), and add-bucket/rm under a 4-item tree root (8 -> 16 -> 8
  nodes).  krbd followed all those epochs with the patched module and
  no errors.

- The stale-weight map above maps exactly like crushtool with the patch
  applied (2048 mappings), so returning CRUSH_ITEM_NONE does not make
  the client disagree with the OSDs.

checkpatch --strict and a W=1 build are clean.

FWIW the userspace copy in ceph.git (src/crush/mapper.c and
CrushWrapper::decode_crush_bucket()) has the same holes: crushtool
--test hangs on the num_nodes 0 and 1 maps and reads past h.items on
the weighted ones.  A matching change there would be good too.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo

On Fri, 4 Dec 2026 at 02:31, Alejandro Pacheco <ale@alepacheco.dev> wrote:
>
> crush_decode_tree_bucket() takes num_nodes from the OSDMap without
> checking it against the bucket size, and bucket_tree_choose() trusts it.
> The walk starts at node num_nodes / 2 and returns h.items[n >> 1] for the
> leaf it ends in, so for a non-empty bucket:
>
> - num_nodes 0 leaves node_weights as ZERO_SIZE_PTR, which the walk
>   dereferences;
> - num_nodes 1 starts the walk at node 0, where height() never returns;
> - a num_nodes larger than the items need ends the walk past h.items,
>   e.g. with one item and num_nodes 6, node 3 is both the root and a
>   leaf and h.items[1] is read.
>
> Ceph's builder gives a non-empty tree bucket 1 << calc_depth(size)
> nodes, a power of two with a leaf for every item (num_nodes is a u8, so
> at most 64 items).  Only an empty bucket gets 0 or 1 nodes, and an empty
> bucket is never chosen from.  Reject other node counts for non-empty
> buckets.
>
> The node weights can't be checked the same way: the walk goes right
> whenever the hashed draw is at least the left child's weight, and Ceph's
> own maps don't keep an inner node equal to the sum of its children
> (crush_reweight_tree_bucket() only updates the leaves).  With three
> items in eight nodes, weights that lead right at nodes 4 and 6 end the
> walk in leaf 7 and read h.items[3].  Return CRUSH_ITEM_NONE for a leaf
> past the last item; crush_choose_firstn() and crush_choose_indep()
> already treat an item at or above max_devices as a bad item.
>
> Found and written with an LLM coding assistant.  Tested with KUnit
> tests on UML with KASAN that decode crafted full OSDMaps with
> ceph_osdmap_decode() and map PGs with ceph_pg_to_up_acting_osds(): on
> the unpatched tree the two maps above trigger slab-out-of-bounds reads
> in bucket_tree_choose(), num_nodes 0 crashes and num_nodes 1 hangs;
> with this patch the first three maps are rejected, the weighted one
> maps to no OSD, and every tree bucket shape Ceph's builder makes (1 to
> 64 items) decodes and places PGs exactly as before.  Not tested against
> a running Ceph cluster.
>
> Fixes: f24e9980eb86 ("ceph: OSD client")
> Fixes: 5ecc0a0f8128 ("ceph: CRUSH mapping algorithm")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alejandro Pacheco <ale@alepacheco.dev>
> ---
>  net/ceph/crush/mapper.c | 4 ++++
>  net/ceph/osdmap.c       | 9 +++++++++
>  2 files changed, 13 insertions(+)
>
> diff --git a/net/ceph/crush/mapper.c b/net/ceph/crush/mapper.c
> index 17b041779..790ebe2a4 100644
> --- a/net/ceph/crush/mapper.c
> +++ b/net/ceph/crush/mapper.c
> @@ -219,6 +219,10 @@ static int bucket_tree_choose(const struct crush_bucket_tree *bucket,
>                         n = right(n);
>         }
>
> +       /* node weights may still lead to a leaf past the last item */
> +       if ((n >> 1) >= bucket->h.size)
> +               return CRUSH_ITEM_NONE;
> +
>         return bucket->h.items[n >> 1];
>  }
>
> diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
> index 619e61aeb..fc244ecd6 100644
> --- a/net/ceph/osdmap.c
> +++ b/net/ceph/osdmap.c
> @@ -2,6 +2,7 @@
>
>  #include <linux/ceph/ceph_debug.h>
>
> +#include <linux/log2.h>
>  #include <linux/module.h>
>  #include <linux/slab.h>
>
> @@ -105,6 +106,14 @@ static int crush_decode_tree_bucket(void **p, void *end,
>         int j;
>         dout("crush_decode_tree_bucket %p to %p\n", *p, end);
>         ceph_decode_8_safe(p, end, b->num_nodes, bad);
> +       /*
> +        * Items are the odd leaves of a complete binary tree rooted at
> +        * node num_nodes / 2, so a non-empty bucket needs a power of two
> +        * number of nodes with a leaf for each item.
> +        */
> +       if (b->h.size && (!is_power_of_2(b->num_nodes) ||
> +                         b->num_nodes / 2 < b->h.size))
> +               goto bad;
>         b->node_weights = kcalloc(b->num_nodes, sizeof(u32), GFP_NOFS);
>         if (b->node_weights == NULL)
>                 return -ENOMEM;
> --
> 2.53.0
>
>
