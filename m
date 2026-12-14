Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224433;
	b=fVPrNjmc99GNcmSxPyK7uTHk7XODijsexp1g8N8Eoj56sjKtdqM4n62u4o/E3d0xujGT
	 qoiCk3b7XoWR6zozk8GnM8ig3iuU8+vySiVxYrJbQJyo52i4G7NYlOEv/sbCM2Fx/xnbM
	 MmZXu4gjYKMvQpmO2mV/b9QHOCc+X+ieMwaBTW4/w3Xz0r8LoxQhPGUY20iYDIXtF0oht
	 V9yDO9ZxVPrnW/mYifl5cEfLjnxrF/8IUA7DjcEQxurKu9hM2Eu4qRZqp9hUFPyLrt+Uj
	 I+v1tCtoXinbrKAyBeDSmsre0SWMRAo3tJ785lnNcqHA6EKlGUI8jdOLsPeVPXW8JkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ROwAVt+GH/FIubx+B3nAw01zmo46S4bJDx5CSIf3YTA=;
	b=L3S7YDizNxijreZR+3R1mQSSX7QNGkCGcyuasEQEEKGbFVjbDwfQCcn+ya93FjXkZ1zy
	 UFeeg7fQa6TpqlGcWKqbOPDT+QpCiyv0rmP6GyuZf85uOH4Nj3ZsBkBXMWzd4Ost4+TtP
	 /722ySkkToltLb6PcczzvfQMlgAcZHDebFNrFV0PlKJmnuLnDWsOZDnNt3BLYq6BPrqbD
	 WdxUtLdWTq4gWzMv44+rgxI/XPNqfhOPwIEU6lUi5ZhRStuOKonloITLGUOaK1Fzmk4U4
	 ZhOM2ZUM3kzmYVjVL6NFHvU6WBJsEZHyChPLiu7/miOQNRjUi7S95jtrJPqEFHOe6kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lN2AZ6bj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F907606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 05:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F907606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lN2AZ6bj
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so480289566b.3
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:00:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797224430; cv=none;
        d=google.com; s=arc-20260327;
        b=lFLUfueGeN/qBSxpzI0tuCNkWKmqo+6ljYwQAjnEUAphcYRI6jk7h1PCHc8JpoTKh+
         j39yWgGEoQwpggOpaLGFJAwoJp9Gsmhzbow37eFsTtjCPAos+jLx3vwL4nR+KR+5rT1l
         EMNFCwkikLpBxns0zQe9D4YpBGERXcziNEQ/YsM4Y/5qP19XG27SOqTeR3SoOy1aW5EC
         L+hx8ddE4hUA2OkDm0s1pyW/qc2Ho3Du7l+DBgmPmBphwZmjsG3UbmJ2gGOWE/IDeSXn
         15Vtt5yAWIufoVDnIDo0mufgE+hP68pC+wktfm1FjKPZ8pWfaHYewmawsYEjYMJwxFrh
         2q0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ROwAVt+GH/FIubx+B3nAw01zmo46S4bJDx5CSIf3YTA=;
        fh=eaUWQAVeUzSh447fxTcE4owHFi+tOH3YHlzbWV9wVT0=;
        b=CG7RnyYavuaSLYCggcQfqfQiL1mS8PXkfKyYW3FvylD+COQtAWC1j0MLfwCG04JGes
         mWHQw3XExXlqhmOKqcjHYt3nxmHQmXqbdLUg0mJPjoyc1ujyP63Yg0CrvvgCaMzA6DU7
         PDpBCxiwmVYAkAQ0NwS1sCq9Emovo3ldij4r9YKvxYDhJSGNc4OuyIRchyrS4K8W6p/n
         czF3n6T96HgiyWuKc7clWvtXF6cyElaetTt7ZwpWij1U6tImaYs4ZCqElhyiqZHsSQkc
         0AMouoQyiEOewJ/6lk8v0Q6HgD4sm+6dwRk0YAJsB7xcQ7t0XVqyxv5FM5EG4lK73bd5
         X6cQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797224430; x=1797829230; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROwAVt+GH/FIubx+B3nAw01zmo46S4bJDx5CSIf3YTA=;
        b=lN2AZ6bj+y/qjsX0IMuWdsOX6RswdKxXqvSdzXx5diFhPHGW82DC116wlg/ye3v50s
         ZcLz+ebxDmlhtIlABY3kzYUEZK0nw4hH56CR9xPfAbcY5mOqn17UqUp+YD3/w+iyxewq
         AspTJXJ+y10ynHUm8qGX7kc5f3+eHmtdcDn1Ixr+EnoRpdZXdcloahh1ffbpbtKICoCj
         dkaBDhYC+ypheYqv+l3yoI5naBkXS3ain1h8NX/HSZerbsIk4hTTys3W1bEq7MJl54Yu
         hi9M4HvdgABbPXpvk8OwCPeCyDeN2QSLvPNYkWwyClrqfBCUQM7Zmaa4oThhyNRMiLu8
         IVtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797224430; x=1797829230;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ROwAVt+GH/FIubx+B3nAw01zmo46S4bJDx5CSIf3YTA=;
        b=AFoW39yZPm2Z2OmFToXriylCwIPug09fsdNAPWjp2yHM38RDowNLlYjF+4bYbjgadH
         LwagAyC2HIksawWkNQx0QkK76XMws+O83C7bPTU02GSJjMoyKm14MiDP289F/6QAVd3l
         QePHcoVHX5DKcKDko6ogH4gkNQ6xRcQOYE9cIP43LWhNJ8dYNhAB9277HvNf3fWqPe38
         Xu4ypfnXt0AoQJZnmk3lAKLfksNdSvy3BnCBJae/FDX+k21mawijOcT5VAjMoRtuUuE4
         LmoFCtRlE4JA0ObgBEST//xJQQdXkIu0al/M4mkyvssk5NY0JfEm+POLdbDRfql66JpR
         lIgA==
X-Forwarded-Encrypted: i=1; AL+hErHT+DJGkbg9DTUWLV/ma+RBi9x/r0x0yOOiuOAPTz17FZRHxjxDt/GRt2P7yglp9Td3wuWAgmQ4U646@vger.kernel.org
X-Gm-Message-State: AB4q+uF3hPpmk3f7IvjmO5RqmPItj3yWqUuaj6lBj2M9BoL43HySU9kT
	5lrFnnsZLB5KIyiMf+3GiVD1E71zUQwx2iFqD+lsyyj4EKUeKUr8tS6QT0EKW7oIUco7B1zdHTY
	eRLMleOm2N1A05d8zcBcU55txb3qjlr/BMyc3qUyYag==
X-Gm-Gg: AZFdTZf19AjqGRa+LiV4dCw+2P3KW2zqZmpUi8DRKrTz15RaZsWFjdcmq+9Jv5Oc91Y
	WXJcXv4XEuQwqTK/Tb8W99B5gScBvaPzx5Iiuycpte76xWePSn/oLFmcNr/QbsxYghfSsHdbsTw
	R1zV/o27RTKEI/8l1g7nEbl4XbEh7rVumwetL/EUxWSo592klmQ8ceXRTJaqlVLFiUqILZ7efYn
	aIjW4P07CGw2E1viQH8DPHUC8H7sBsIJiCvtIoerS2TrakAROHX1Fg6OKwkpWLqcSFGwbXMhEsN
	xC5TqjGmogQ7BCi6PnY7cO1MrFUmIlEzTH7WhkceQlc/Glw2UUKeQvhMAp6LuZEBshyH7NWW21E
	lEkhntZpHiSQ/lgVLRo62n0bT49PNqSPjZ2sk+iPkzmHG+aH22MsluIW74kIpxDrs3hq8CnddvD
	lk8Ak9Ne8q5FMO/9LgC06v86VFsoA=
X-Received: by 2002:a17:906:a48b:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c55ede28a14mr323619666b.46.1797224429766; Sun, 13 Dec 2026
 21:00:29 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev> <ZmUd1bBqmhYiydYho70LEkg8hdNnuPHx77vN@alepacheco.dev>
In-Reply-To: <ZmUd1bBqmhYiydYho70LEkg8hdNnuPHx77vN@alepacheco.dev>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 06:00:18 +0100
X-Gm-Features: Aa3M54ouVGOqARu9YEU3ZLKHWiZ1ovuV_XAcJGHD7CD9SBl1QiAJMAqMAt_iq9Y
Message-ID: <CAOJNxRLtWAg0h=QMKzpi5=A06XpXDWmBZOH3pGssRg78-RoyzA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] libceph: renew initial OSD map subscription on
 rejected map
To: Alejandro Pacheco <ale@alepacheco.dev>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026, Alejandro Pacheco wrote:
> ceph_monc_open_session() subscribes to CEPH_SUB_OSDMAP with epoch 0 and
> CEPH_SUBSCRIBE_ONETIME.  Once the monitor replies with the latest full
> OSDMap, it drops that one-shot subscription.

Hi Alejandro,

I tested it on a KASAN kernel (7.4.0-rc2) against a Ceph 20.2.3 vstart cluster
(1 mon, 2 OSDs, 1 MDS), mounting cephfs with mount_timeout=45 as the
client that waits for its first OSDMap.  A test-only module parameter failed the
decode of the first full map with a chosen error, and printed every OSDMap
subscription sent to the monitor.

Without this patch:
- after the first full map is rejected, a newer epoch published 10s
later never
  reaches the client and the mount fails with ETIMEDOUT at 45s.

With this patch:
- -EINVAL on the first full map (epoch e): the client subscribes to
  e+1; when e+1 is published the monitor sends incremental e+1, the
  client renews epoch 0, takes full map e+1 and the mount completes
  (11.3s).  With the second full map failing too, it subscribes to the
  next epoch again and the mount completes after a third epoch (32.4s).
- With no new epoch the mount times out as before, with two
  subscriptions sent in total (no retry loop).
- -ENOMEM on the first full map: no new subscription is sent; a newer
  epoch alone does not get the mount through (it times out, as before
  the patch), and a monitor restart makes the client subscribe to epoch
  0 again and the mount completes.
- -EINVAL and then -ENOMEM on the renewed full map: the subscription
  goes back to epoch 0 and the mount completes after the next monitor
  reconnect.

I also ran it with patch 2/2 against a real cluster map: a tree bucket
with num_nodes 1 in a hierarchy no rule uses, set with "ceph osd setcrushmap".
Patch 2/2 rejects that map (-EINVAL).  With 2/2 alone the mount times out
after the admin sets a corrected CRUSH map; with the whole series it
completes once the corrected epoch is published (11.5s).  With no corrected
map, or with only a monitor restart, the mount times out with and without 1/2
(without 1/2 the reconnect fetches the same map and rejects it again).

No KASAN reports in any run.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

On Thu, 10 Dec 2026 at 11:27, Alejandro Pacheco <ale@alepacheco.dev> wrote:
>
> ceph_monc_open_session() subscribes to CEPH_SUB_OSDMAP with epoch 0 and
> CEPH_SUBSCRIBE_ONETIME.  Once the monitor replies with the latest full
> OSDMap, it drops that one-shot subscription.  If ceph_osdmap_decode()
> rejects the initial full map, ceph_osdc_handle_map() jumps to bad:
> without installing a map and without renewing the subscription, while
> monc->subs[CEPH_SUB_OSDMAP] remains marked wanted.  On a stateful-sub
> monitor a corrected map published later on the same connection is never
> delivered, so the first mount can time out even after the map is fixed.
>
> Re-requesting epoch 0 immediately on decode failure would spin in a tight
> loop with the monitor resending the same bad full map until the cluster
> publishes a new epoch.  Instead, when an initial full map (epoch > 0,
> with no OSDMap installed yet) fails to decode with a non--ENOMEM error,
> subscribe one-shot to epoch + 1 so the monitor holds the subscription
> quietly until a newer epoch is published.
>
> If decoding fails with -ENOMEM, the current map may still be valid, so
> leave the initial subscription at epoch 0 without an immediate retry
> from the error handler; a monitor reconnect can then retry the same
> full map once memory pressure clears instead of waiting for a newer
> epoch on an unchanged cluster.
>
> When a newer epoch does arrive after subscribing to epoch + 1, the
> monitor's check_osdmap_sub() sends an incremental map for sub->next >= 1,
> which ceph_osdc_handle_map() cannot apply without a base map.  If no
> OSDMap is installed at done:, do not call ceph_monc_got_map(..., 0)
> (which would clear want); if incremental maps were seen, renew the full
> OSDMap subscription (epoch 0, one-shot) unconditionally -- including
> while the one-shot subscription is already marked wanted -- so the
> monitor replies with the corrected full map on the same connection.
>
> Written with an LLM coding assistant.  Tested with KUnit on UML with
> KASAN by feeding ceph_osdc_handle_map() a rejected initial full OSDMap,
> an incremental update for the next epoch, and a corrected full OSDMap
> over the same mon_client connection, as well as an initial full OSDMap
> that fails with -ENOMEM followed by a monitor reconnect retrying the
> same epoch.
>
> Fixes: f24e9980eb86 ("ceph: OSD client")
> Cc: stable@vger.kernel.org
> Suggested-by: Alex Markuze <amarkuze@redhat.com>
> Signed-off-by: Alejandro Pacheco <ale@alepacheco.dev>
> ---
> Changes in v4:
> - Leave the initial OSDMap subscription at epoch 0 on -ENOMEM without an
>   immediate retry from the error handler so a monitor reconnect retries
>   the same map, per Alex Markuze's review.
> - Rebased on ceph-client testing (27102e1331bc).
> - Link to v3: https://lore.kernel.org/ceph-devel/aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev/
>
>  net/ceph/osd_client.c | 45 +++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 43 insertions(+), 2 deletions(-)
>
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index ad1f4e2bf..e540adb8a 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -4215,13 +4215,15 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
>         void *const end = p + msg->front.iov_len;
>         u32 nr_maps, maplen;
>         u32 epoch;
> +       u32 failed_full_epoch = 0;
>         struct ceph_fsid fsid;
>         struct rb_root need_resend = RB_ROOT;
>         LIST_HEAD(need_resend_linger);
>         bool handled_incremental = false;
> +       bool saw_incremental = false;
>         bool was_pauserd, was_pausewr;
>         bool pauserd, pausewr;
> -       int err;
> +       int err = 0;
>
>         dout("%s have %u\n", __func__, osdc->osdmap->epoch);
>         down_write(&osdc->lock);
> @@ -4257,6 +4259,8 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
>                 } else {
>                         dout("ignoring incremental map %u len %d\n",
>                              epoch, maplen);
> +                       if (epoch)
> +                               saw_incremental = true;
>                 }
>                 p += maplen;
>                 nr_maps--;
> @@ -4283,14 +4287,32 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
>                         dout("taking full map %u len %d\n", epoch, maplen);
>                         err = handle_one_map(osdc, p, p + maplen, false,
>                                              &need_resend, &need_resend_linger);
> -                       if (err)
> +                       if (err) {
> +                               failed_full_epoch = epoch;
>                                 goto bad;
> +                       }
>                 }
>                 p += maplen;
>                 nr_maps--;
>         }
>
>  done:
> +       if (!osdc->osdmap->epoch) {
> +               /*
> +                * No initial map is installed yet: do not clear the one-shot
> +                * subscription via ceph_monc_got_map().  If the monitor sent
> +                * incremental maps we cannot apply without a base map, renew
> +                * the full OSDMap subscription even if it is still wanted.
> +                */
> +               if (saw_incremental) {
> +                       ceph_monc_want_map(&osdc->client->monc, CEPH_SUB_OSDMAP,
> +                                          0, false);
> +                       ceph_monc_renew_subs(&osdc->client->monc);
> +               }
> +               up_write(&osdc->lock);
> +               return;
> +       }
> +
>         /*
>          * subscribe to subsequent osdmap updates if full to ensure
>          * we find out when we are no longer full and stop returning
> @@ -4316,6 +4338,25 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
>  bad:
>         pr_err("osdc handle_map corrupt msg\n");
>         ceph_msg_dump(msg);
> +       /*
> +        * The initial OSDMap subscription is one-shot.  On -ENOMEM the
> +        * current map may still be valid, so leave the subscription at
> +        * epoch 0 for a monitor reconnect to retry it without an
> +        * immediate retry here.  On other decode errors, subscribe to
> +        * the next epoch so the monitor notifies us once a corrected
> +        * map is published instead of leaving the first mount stranded.
> +        */
> +       if (!osdc->osdmap->epoch && failed_full_epoch) {
> +               if (err == -ENOMEM) {
> +                       ceph_monc_want_map(&osdc->client->monc,
> +                                          CEPH_SUB_OSDMAP, 0, false);
> +               } else if (failed_full_epoch < U32_MAX &&
> +                          ceph_monc_want_map(&osdc->client->monc,
> +                                             CEPH_SUB_OSDMAP,
> +                                             failed_full_epoch + 1, false)) {
> +                       ceph_monc_renew_subs(&osdc->client->monc);
> +               }
> +       }
>         kick_requests(osdc, &need_resend, &need_resend_linger);
>         up_write(&osdc->lock);
>  }
> --
> 2.53.0
>
>
