Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796257386;
	b=kIroamd1RsGiQqCqCp3nxkw/Ul444P4aAMtndIglCO2VDF6hgM3HH7wxUK/sz6vxHZiv
	 Wyi3oTOPei4YLxIaSkOPZelXsjgZ/YHlkPcEQhVT3Si4aaId6nzAxYoGnHQeKTrHi5uq+
	 oqThIt24hSpG7JbTvRMGR7grUvQ1jOXdYexO34QkHVH3HdR6YrMDSj77nFif67qZWtGIf
	 f2Q5lly/ub2FDhlS8tCdFhGMS7gY/T56fmSi6KlWCf6+hOCALEBfve3jkW4iLUFg5V+r+
	 5slgnG/L6VAjmZNtU4tzRKLyfEtikGN3vzPna3rl9jX7yb/GYLaaogbqEHQ8gsBGSLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
	b=y+OkD60O7QKCtwxE+FXUJuU9AtP4KjvaPteJUL4ppljk3h3fAdeUAPCABn0eSp9r1YK9
	 /lsfJrLrGaBJl/e0L7/GbdjVtCUr8L0c1/0GpdvrDj7vtCvCqVeWnKBwOR2KDZVQ/wR67
	 BL//fkg3Q7G08MrRUSMgB1pU4IR+mhmJYqZby3u645eGc/gx8ZmSJhkz7Ni0XoVrEWhop
	 IX7LqEJmOgE7BlcipvKsEVvyh4Q6t2bYpoDSnvA4oWo1ghfxzefr3ui7LqXPbiOF0OG/H
	 AnnxLrLNh9G+CYdsYVKbR87HhACOk/KmmBJWPcVHTdtKmVgRQvLkzHCEP60rpNgcm3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mbdu56a2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B981606A33A
	for <ceph-devel@vger.kernel.org>; Thu,  3 Dec 2026 00:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B981606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mbdu56a2
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1488277766b.0
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 16:23:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796257383; cv=none;
        d=google.com; s=arc-20260327;
        b=cf7tscOcep97onTX5lUoFgG+bQz+gvPEVe+v5/75L5qAsO8dgKv7SxPlz+44eOt55f
         1EPnVYvJ3z9FUHKvG1hDiXQbCJGWfFdL0QGqW0TLPonbIIwK8NFnk8gt93tbZTBv5IBv
         6Znyz8iE1wET62NFtZhp48+SrEx7MIQ8rD03bnZQqRr/iw+kny//ouUNRd1rDCvmtqQR
         NTn7X0MfOBV7EANzu44o84LQ18cxF+madlBG5onICPJSoJ2PZ70ZPMv9w6Up4VzucMgk
         Yp5yaOAo1gxZaZcT7WOBSGTBdCfOSp9Q3Ucsi+KV8QMygtF4gvJ49NORn3IS4NAgjRea
         VvbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
        fh=rgEgjlRbcaiD1P/i+U3A3GP66CzsFMN8O8kDTue/2do=;
        b=DPJICn+XDStH+B76AnYf29hbWChcgXwY5tRHdSzCYl8fFhXHB9Q/mlEHjm0T5Lmgzc
         JCIsnIamy7xY9GNpuIcUwRXarzFZPDV9XJ/MN+qSziGi2F4zh1HIeas6Yr53Cp1XEzfo
         LZzCJWFo+ITHhQFjAdgZFOqm+CWYgXwDD1MLdYOzjtgWz9nVli55kyXVEM56dpwMByV2
         /4lSyOgy8zz8y6lGc1s+vqWhbS9c/MBe/9uLy0wMGe9J0G66vTmoGWXzJt+z3PFxfnfj
         8cx5JYmnpE/SffLzYLn89la9iTkEfcgmeQT2mgMCUFDRpsnCgjc0BtY6/gaPFOoyGBUD
         JX+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796257383; x=1796862183; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
        b=mbdu56a2CF24Sak1gzmtHeyH5iVcfgclhgBcmszUKcC5VCoeJA+RThZ6LZobEK6dpX
         p+d+CUWQx1fYUgiNJ6AVpG7m0I7sfi4XjDNkS07RdcpMp8z6Kkb2U57irCW+n8TpYmDo
         cdbhC8IXhrQLQva6aW+U5HW6cbB+7R/1JMlXZnAWinlLNbZxL7ujSDVX07e79iStsPOV
         ARca47m5rZF68Kwy59nNK6AO2AORVoWCwASpMarBjYP1ScHn4dYJOAxAjmQqO2x/ujfc
         HyL2j6/33zsHA9EoFfhG2mt0tikzkE/ie+O+QGgUOttAZLXUvAg07xCAxGyB1NLfaBbh
         omUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257383; x=1796862183;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
        b=yLhPDQrZrdcVRlxUpOilUhpzpybfTCzAAK0AegPbRUYxwDH0UaX8X/Qt0uFuwoLGAa
         iI2HTFhwsttfimOVhlstTR2H55ym84Yj/TlqbwGHsxeRFSKXJJgej0ah5XGU4emJRMhp
         FNYmPCX53ToB28TmG7eTxtZC/hKGooNGUwXDNlOugsLeSC74aoV+nb2S1e7TIC64JAdg
         l3AJOq/QP8BSf9eOvpfelH8MIYNOjBvIIcW3aAHvwl+e3FYPkxIFsfUyXYyFBrPlYSPX
         1Xv1DylemYvEr3Akv6xDKn4NkllvXd0Lza1rGUn6BmWkzNCm9Xu39YFjs5Ig98qMP7Ki
         sW7w==
X-Forwarded-Encrypted: i=1; AL+hErFNW/33gSvw8lVI/ugTAMk1mMhoVZ939JheU+ZufV9nH9orOQ+Pjpf0wUKyeywA46D/wPD1d2zqkokh@vger.kernel.org
X-Gm-Message-State: APuU4Z+RGbVSsD1T1XXN9r/ryIdE8NOQKd6uZkNQECy5MfDaN6yXSK0s
	hwNebziiIdbFpyNax+N0mIw8mY62XapnZkdOOnFkr2YzK96H08bua21/a35mSynbvcBjQAr/Yex
	CZN5Lr0X6yzWRRTjSdyVhh/GcHDxeIR+olzV3zzBnHg==
X-Gm-Gg: AZFdTZdWO1DfKOJODVVmRiey9lqrWPPRCsnGUbKDzAlPT8DQjZyncglxXoSt6GxJm5x
	JmfR+A6eio2VTZQ6YnPII7pMVjMjtMXTxb9FgJzAxW90a7lZYnVM41OB/gCXrtQuhRSBMHjsY70
	WKZAU0rxjqEWIxbAWCa/4y+W8c+XiX0JWmOHj13tjjcRyF86wUbe4umNFCsUgwB9fG4oGYz6BSS
	kDaZFWMq8i0hpnZYauVgGmTSE7oYJhhJ1GmzRGI7EcTv3G4oLQLIcjUlDEKcIFhpPdAvipUIlC1
	nDlrs/EzifsWWxS20ylo//yTtTo1UQIcLJNKSSk2Ega7K6YRL96gK+9h+swMBNTl7sDZZMc5FS+
	4Fsz5/RuvuDeQ9rnuDnj4gKpX+fqxRV/ga6gpBBWxlG4vPN4eZTqSmmoRl5QZWjc8aUTY3CdS8h
	OPkbv1HiX8cxVj2zqTasSkEnOFf2A=
X-Received: by 2002:a17:906:8e17:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c518c15902bmr2422533366b.16.1796257383446; Wed, 02 Dec 2026
 16:23:03 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202045041.130195-1-kj2864@nyu.edu>
In-Reply-To: <20261202045041.130195-1-kj2864@nyu.edu>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 3 Dec 2026 02:22:51 +0200
X-Gm-Features: Aa3M54q8eNRHHk-iL0UDs-W2qaA4PITNnL1Nphb02023aHBmCOjFQ9bjlQmdoCM
Message-ID: <CAOJNxRKcWrQ1QjY8qWNn4ZXZF4F+oEX+sqHJaECGo5LuBsDZqA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] ceph: Use unsigned types for snapshot split counts
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"

Hi Kaho,

On Tue, Dec 01, 2026 at 11:50:40PM -0500, Kaho Jiang wrote:
> ceph_handle_snap() stores the unsigned 32-bit split counts from the
> message header in signed integers. Values with the high bit set become
> negative and, on 64-bit systems, cause the subsequent pointer arithmetic
> to move backwards before the message buffer.

I tested this on ceph-client/testing (3f90412e989c) with a KASAN kernel
and a test-only module param that overrides num_split_inos in
ceph_handle_snap() before the decode.

Without this patch, with num_split_inos = 0xfffffff0 on an UPDATE:

  BUG: KASAN: slab-use-after-free in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
   ceph_update_snap_trace
   ceph_handle_snap
   mds_dispatch
   ceph_con_process_message

On a SPLIT the same value makes the client decode the realm info from
memory before the message buffer.  KASAN did not catch that one because
it landed in a live object.

With the patch, both UPDATE and SPLIT are rejected with "corrupt snap
message from mds0" and no KASAN report.

> @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>               split_inos = p;
> +             ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
>               p += sizeof(u64) * num_split_inos;
>               split_realms = p;
> +             ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);

One thing to consider, since this patch is tagged for stable and 2/2 is
not: "bad" drops the SPLIT and leaves the mount writable.  The inodes
that should have moved to the new realm stay in the old one and keep
writing with the old snap context, so the snapshot gets overwritten.

I checked it: hold a file open in a directory, create .snap/s1 with the
SPLIT dropped by this path, then append to the file and read it back
from a second mount:

  f2:           x y
  .snap/s1/f2:  x y      <- should be "x"

With 2/2 applied the client is fenced instead.  The append fails with
ESTALE, and the snapshot still reads "x".

Other malformed messages already went to "bad", so this patch does not
make anything worse.  Still, a stable kernel that takes only this patch
gets the drop.  Could you either fence here as well, or tag 2/2 for
stable too?

With that addressed:

Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

On Wed, 2 Dec 2026 at 05:51, Kaho Jiang <kj2864@nyu.edu> wrote:
>
> ceph_handle_snap() stores the unsigned 32-bit split counts from the
> message header in signed integers. Values with the high bit set become
> negative and, on 64-bit systems, cause the subsequent pointer arithmetic
> to move backwards before the message buffer.
>
> BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace (fs/ceph/snap.c:815)
> Read of size 8 at addr ffff888024f45478 by task kworker/1:3/2220
> CPU: 1 UID: 0 PID: 2220 Comm: kworker/1:3 Not tainted 7.4.0-rc2-g7475ea8b5861 #1 PREEMPT(full)
> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Workqueue: ceph-msgr ceph_con_workfn
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  ceph_update_snap_trace (fs/ceph/snap.c:815)
>  ceph_handle_snap (fs/ceph/snap.c:1057)
>  __pfx_ceph_update_snap_trace (./include/linux/list.h:172)
>  down_write (kernel/locking/rwsem.c:1350 kernel/locking/rwsem.c:1356 kernel/locking/rwsem.c:1632)
>  __pfx_down_write (kernel/locking/rwsem.c:602)
>  ceph_handle_snap (fs/ceph/snap.c:1158)
>  mds_dispatch (fs/ceph/mds_client.c:7298)
>  find_held_lock (kernel/locking/lockdep.c:5401)
>  ceph_con_process_message (net/ceph/messenger.c:1413)
>  ceph_con_process_message (net/ceph/messenger.c:1424)
>  ceph_con_in_msg_alloc (net/ceph/messenger.c:2094)
>  ceph_con_v1_try_read (net/ceph/messenger_v1.c:1434)
>  ceph_con_workfn (net/ceph/messenger.c:1576)
>  process_one_work (kernel/workqueue.c:3495)
>  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
>  kthread (kernel/kthread.c:436)
>  ret_from_fork (arch/x86/kernel/process.c:158)
>  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>  </TASK>
> Kernel Offset: disabled
>
> Use u32 for both counts and validate both split arrays against the
> remaining message buffer before advancing the decode pointer. Use
> size_mul() to detect multiplication overflow on 32-bit systems, and
> ceph_decode_skip_n() for checked skips in the non-split branch.
>
> Fixes: 963b61eb041e ("ceph: snapshot management")
> Cc: stable@vger.kernel.org
> Reported-by: co+408fcc361565713f@bugs.sh
> Assisted-by: LLM
> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> ---
>  fs/ceph/snap.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 54c022d1fd68..3a1b3beaacf5 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -1039,7 +1039,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         void *p = msg->front.iov_base;
>         void *e = p + msg->front.iov_len;
>         struct ceph_mds_snap_head *h;
> -       int num_split_inos, num_split_realms;
> +       u32 num_split_inos, num_split_realms;
>         __le64 *split_inos = NULL, *split_realms = NULL;
>         int i;
>         int locked_rwsem = 0;
> @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * child.
>                  */
>                 split_inos = p;
> +               ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
>                 p += sizeof(u64) * num_split_inos;
>                 split_realms = p;
> +               ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
>                 p += sizeof(u64) * num_split_realms;
>                 ceph_decode_need(&p, e, sizeof(*ri), bad);
>                 /* we will peek at realm info here, but will _not_
> @@ -1156,8 +1158,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * positioned at the start of realm info, as expected by
>                  * ceph_update_snap_trace().
>                  */
> -               p += sizeof(u64) * num_split_inos;
> -               p += sizeof(u64) * num_split_realms;
> +               ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
> +               ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
>         }
>
>         /*
> --
> 2.43.0
>
