Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797250930;
	b=LPgRqKD34J/7dqBtAAdfaTW+irCEhOU3tjTkJlhdypJ2vtS6vt9dTSaeKhNU2PXbx4I0
	 cIkENk++PkoGGs3niLXFKg/Bk0YapDA+mNaMM6dvfDKVtncJkiFQvOAHvYZ9Cy+DsVGiw
	 FmSS4H+kgCpZKVmUXBEvKZLc0mO3de1Nryp0fM+ZNq5HEKV8Wm94UsSqRPVCoRVmwl0kN
	 Rt000i+alo7uu5HDVUDgWNtbphd3DmAMEKhrkfeCBHaVcZ8moVJGbh3kz3xQD7bhbDOSb
	 ckfZMrMPu+CZ46PRPX5D0ik/7TsiSmYz194uPJezj6JqmwdOo0VoAZWbdhqlvUB9USQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
	b=WbAePBonDiErLd4CvfuRgzVIt3RM+fgh4Ut+MXSKNszJ1ACtRV9tKLDOpBgbRK45An8W
	 kVq0FqTh6NC3sDPQet3UTNn4KzTSRJoa9BqC/i+D5zCccl/V8izZxXmGSVxA68HGodMwE
	 F49NdTWrJbJpjY707LO029p5rMmdGbyJcouKtnv+eV8WXuQaIkJx9h9OabLgNeixiaTio
	 5j70gV1UjDks7iZLxupNPx2bk2UhXy1OPqhOFdMJPa6Ldr99FMfsI/j0VPyBRcFtbj1P+
	 e/zS3PGVRoAeeGE6Cp4TZ/qTehqvGdwYIwyiaKQcQCTm1YNJHZu72gdczyGojMS5Hdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=bAm7SSM6;
	arc=fail smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63066606A329
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63066606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=bAm7SSM6
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3382172a12.3
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:22:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797250928; cv=none;
        d=google.com; s=arc-20260327;
        b=jrkdwnrO4dLfI9u677yeg439mLhZmb19/fQHP7YSPhVz1o3toCBm8eoSUEipeL+XdC
         oOqSXaTykYiXJrPVz6KVGiuDamuFmadNMNSVp1MDYdQhpKCqLE09+hv0wRfXdZLrX6n0
         WROeam2hsczrcCH5ZkKDFByu7uugJHN6uVL2Ym9M4P4+yNWMRDtw9Nkm/ee+5actnaAP
         s27/1Pk7IfXEoaYTiQYAEl4bnMa8LhtKklKMCHuiYxyU5LW2FSAFp+T9tHH7SmWTxwhV
         gJ9XXTfkYr1gia0YI131YfGmCUEk8GcLptjl72vuhig25/JlTBzrQ9WpS9V+tW7VKwK4
         einQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
        fh=IGazyrWciP0Vtim90sZ54xAzmDrjBoBe8SNjTKvCPm0=;
        b=cKkes5LpH6Ssls+adRBFkybwQoDbFJhB8fdyeuFAOb6fpHUEIpzAOE4AnRvxZBrdVY
         i0kxmpxBvrbqPEd/oKtSOgG2ohptynWvDKIO3eMlMqAgLutm7u0jBNUf+3gcSMRByyEH
         qHdp1SObIcMbdI1M8JJ3v81Xu4j8B6j+Qti1/MHFEStnGtK5XhmXNCMs4p5BNRoFa/d8
         +xNEzR+2JRCmcU5zwSctF2qdMR1+sHyuFwWLFodpCeLfuj2KBDL1CSJpRm7PgecydqnR
         7UoY5xpelGq0cUZSSAzks0Im+I8XuMiO3QZLfwtnJtAz9Ph/fyypaMYwJj/T2MzR0JBc
         sP8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797250928; x=1797855728; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
        b=bAm7SSM6HIYv7kdLAoBm/1zBK5m6Co9f9ISEpjWaPIAKR21M0mQ3WkfddD+4L7LMU6
         wC3bhX05TCJ74PRfdepG5DuujKADUYXEsRq5XjcZCbBF0YydCyNFAP/gLI3oZzoIWCL9
         jLFFys61VqL0KaQgcsAWoMwOzVjJjlPKXOu8IUg09BMtjcX+chaOl57t871+bq2GkGw7
         VYm4sMJCgNj6kwXahpRa7UHxsoTgtT+8iKuU/czHXktlNqQtOQA8c4BLUli9MflIOJP0
         y1xRdRV8UQZG4VCNVzY00v15/x053wIKqt7T4feZC67fQfVVrIlxxK7kUk6F1317C3OX
         oXSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250928; x=1797855728;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
        b=W28P899Wh/xZ15w1DbUI8oNLynZyr9yPecKH0xk77GD+f9p9Ms899yCdxm74tofLuY
         daVJev+P6ouLgoA7143WGlWjxgOgPRBS9sFmsyNc5krYubYwquFc0ihgILZ5WFU06eZd
         GO/nOnlxtWXdsKK0tDXV3ugnI7FViGXRB86f34gjQ4hg/JJYVw8NGmcvcHFtOknUIdpn
         k8Pwha8s9pGICJ6Z0R/wovR542j1MQxTc5ynieR7fF8cMgpbVvyC2phKcUNk1uSwCoIz
         GnZBGtOkFR7XWu7uDMsilv1KsxhVz1oO9NM9lOYv1ROYmCcTkwRrHqovo4L7FFfOSQ78
         1TJw==
X-Forwarded-Encrypted: i=1; AL+hErEbEDlX5PUoqnYxyLiN4/jMbbaiQ3rsl60Xw5st1/3ro+cSCSK4c+y9YP7Wtb3LsJVlTVckGvbJt5n7@vger.kernel.org
X-Gm-Message-State: AB4q+uFogp1pV+JrNB7+5mXHeoTl6bnoHZlZ1oEZyoZnfPr2qYz6tD35
	NLXKVjdp6aqAkgDSkzc99WtUdTDNF9zc7880MN6nWdAhcLLpRZUEUS7S3ecMm0J96LHDXD0yoTE
	jyw28qdd60DP7SNImYLjWgdSq2uI+m+evRsoTHLgfBw==
X-Gm-Gg: AZFdTZcm/cI1pr7XjXpzqKbLKOGJNp71ORtDOj+lDlaDtgfBLgadXSb5COwQ902zZyA
	bKSVq+6YTKI2T3H3QUlgbNXgVcMEEqIaRxpjQDl23P54NWkWFCSxVTB8kQdRNt5AdzbLXeuQAUB
	Eo1ZMdU9YP0Xt5i9EkKiHHW8qzQomEmrEQ/eq8spXeYLX8IyYzV+o9CdoCqmk50G9llEADsXruq
	COJuIF7Vgga1ZfkADJI4RNnS0m61ZJnIZxlmJguaYn8iGulj7/Gk/cjvWWtejDqucD4OTXIQ6eR
	ig0LiGLdgNWhEVXt4bhOcb9LONw7syOxjAbLs0bM2gATH910eiKMZ9Bj4x/LB2cx/8+hPC/tzBj
	bjQH3zXbkP6mzy8+cs6AyPAtaB3Fzd1HsGb/D8b+2c1qDHxXLlfD7hCtap62xO1H0VaifuRsD7O
	4HjSYYxGed3uKyWz/axKvCO0S1nyptPleQWh6U+pYYv+nSvgOZ
X-Received: by 2002:a05:6402:c44:b0:6b1:d2ee:392f with SMTP id
 4fb4d7f45d1cf-6c3c6787c8dmr3020507a12.25.1797250927467; Mon, 14 Dec 2026
 04:22:07 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com> <20261210193352.3126102-1-amarkuze@redhat.com>
In-Reply-To: <20261210193352.3126102-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 13:21:55 +0100
X-Gm-Features: Aa3M54r1Nwf6Uks4ffKTSHQOrUg3l7lF6Aed-sHpNsf9LUc3odflCMJQak8XBpM
Message-ID: <CAOJNxRJbX0daRrBU3ijU7AQNFfhdc8qK5Ae4x4tEvihzDdoTpw@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] libceph: support pg_upmap_primary (the read balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, all three are right.  I reproduced each of them with v3 and
fixed them for v4.

> In patch 3, ceph_wait_for_latest_osdmap() stores the result of
> wait_event_interruptible_timeout() in an int. On 64-bit, a successful
> unlimited wait can return LONG_MAX, which narrows to -1. RBD can then
> skip breaking the old lock even though the blocklist update succeeded.

Yes.  With v3, mapping an image whose exclusive lock is held by a
killed librbd client:

  rbd: rbd0: breaking header lock owned by client4210
  rbd: rbd0: failed to blocklist client4210: -1
  rbd: rbd0: failed to acquire lock: -1

and the map fails with EPERM, with the client on the blocklist.  The
wait is now in a helper, ceph_osdc_wait_map_valid(), which keeps the
result in a long and returns 0, -ETIMEDOUT or the signal error.  With
it the lock is broken and the write goes through.

> Patch 3 guards libceph's abort-on-full path, but ceph_write_iter() still
> uses the cluster and pool FULL flags from an invalid map. If the client
> skips the incremental that clears FULL, a write can fail with -ENOSPC
> after space is available.

Reproduced: data pool full by quota, an incremental fails at another
pool, the quota is lifted while the map is invalid, and write(2) gets
ENOSPC at once.

In v4 ceph_write_iter() does not fail a write on the flags of an
invalid map.  If they say full, it waits for the full map with the
same helper, before taking the inode lock and for up to mount_timeout;
if no full map came by then it goes on without the check rather than
fail the write, as the OSD requests of that write are held back until
the map is valid anyway.  ceph_osdc_abort_requests() ends the wait,
so a forced umount does not wait for it.  In the test above the write
completes once the full map is installed (20 s there), goes on after
5.5 s with mount_timeout=5, is interruptible by a signal, and gets EIO
2 s into the wait on "umount -f".  A write to a pool that is really
full still gets ENOSPC, and a write while the invalid map does not say
full goes on at once.

While at it, ceph_wait_for_latest_osdmap() now waits for the full map
only for what is left of its timeout, rather than for the whole
timeout again after the monitor wait.

> Patch 1 still misses a stretch-pool interval change: the peering bucket
> fields can change without changing the up or acting set or advancing the
> force-resend epoch.

Reproduced with "ceph osd pool stretch set" changing only
peering_crush_bucket_target (1 -> 2): no PG changed its up or acting
set, last_force_op_resend stayed 0, and 43 of 64 balanced reads that
were sent before the client had the new map never completed.

libceph did not decode these fields at all.  v4 decodes
peering_crush_bucket_count, _target, _barrier and
peering_crush_mandatory_member from pg_pool_t (v30, and the optional
tuple of v31+) and compares them in ceph_is_new_interval().  With that
all 64 reads complete, a pool change that starts no interval
(set-quota) resends none of them, and unsetting and setting the
stretch values resends the ones that went to a replica (49 and 41 of
64).

I also compared the rest of PastIntervals::is_new_interval() with the
kernel's check.  What is left out is pg_num_pending, for which the
monitor bumps last_force_op_resend_prenautilus, the epoch libceph
checks, and allow_ec_optimizations, which is for erasure coded pools.

I've sent v4 with these.

Thanks,
Xiubo
