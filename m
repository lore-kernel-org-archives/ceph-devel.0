Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972732;
	b=E39HRKCt2yg3SguPBNw+mp+b6JMFz275EgLVCegq3Z1uCXFC74fcLiVvp+j1kFRibSB6
	 o9kM0YGnpWOydxwquuPGGTs6MLc4qJtDt96YcL70nL86+kBp8gfk6u0veIfqLTFETdQb0
	 hDFSFICLijXpD+s1+sOMjV9/TPO755yU5j/83cDRvqMYFOZsc13Qk2UktCjcRaBCRojYs
	 LUgBkUMhOI2T+oGmp/NFFPBgZmhJOoCIloizgEKGW4oX/R+BFdKuYUHyxUjS3LhJdF4ca
	 naEGdQzfpFCKQABfuAzZNmiBUcz+VKPGEBtTeM8/DfxKlQNTAW3g1g/xMgum2BgE/8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
	b=mg636cLmYKH+ok5EMDCIfEjkMxIAmrItCvrST7HD0OPShIZz24ayRScQrGRypZG+2whJ
	 Nj7Ey6BXicHBecPuWPuuPJbXPRDKMjDRvZ5pkcFKHn134CT/Gf9WaATv0ekJcxLjisNqT
	 QXJ81lAu7izkwbbNvnab0ltLiFWxZiMPyPqWnTuaEwohXslfvdEyBsgQyVy40A4j4nBR0
	 cwNftm4nwZBv78YB87CM/pTItnut0dvp+zQzBJqXQ3BmlDJYnLRoHNzmLYSJ10ndo0zWh
	 8rE56tUDT7YlZAEteaMzcmhCsNN/AIfnrI8FbKU7JlvUhdJGGTrSKRS0Zp68nbUKv4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=X9GvkX09;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF1060A261E
	for <ceph-devel@vger.kernel.org>; Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF1060A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=X9GvkX09
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso646761a12.3
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 23:05:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796972730; cv=none;
        d=google.com; s=arc-20260327;
        b=Eq4vpQwBK1OWkVhInMK0LiOpfhpnJOjvNSASdgQo4vFS8ghORtrvaUDs0Z+a07p0L9
         za/aVZHLNxbRqp8IvU8ObqXrfCY3yTwNwsW5Ytw2E8TaFUi9Oiu7sS1FaF38CoKrLhp1
         oyQ9fFerPTpf8+pWiYiN+7Uxi5nPTFQb9m7xQBXFr8Xmr9AA1Yckpq8L2HZprzefk3kt
         pg8+RlxXuASSEVg9CLCtJ+bewTJzTu/ghluSwTuC+x1TkYmlA2pnLgT+3uPreTKHJJDt
         PGux8uz8NqcvDOVAzhWwZPnvmzpUtQ9UAQlMVeztZSzvx3Zk/C60A1NAtRZLTVLnG0AU
         e/6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
        fh=A4h6iXEqMwfmUNLtxzZEJMji65GdNpuiOM6QOh7nJvI=;
        b=G6joReDjGzymYMGW5EQFCEPkzhiQCXzmO6NGBlTNAJyAfRgJPfaj75HNaDGOVPgz8P
         vDor4ykAXzTFTKwpkYeus/SZNgei1sDkJHXpKBOSs5gVtZg3R0uUm3nqNa5zW5eWfNNx
         VDmfkGNa+NYFLasEkev6EU87LQZc1qlCOIVFlnDNm2UuAmtD8oyq8aIxXXd2hH1hdVog
         99Yl+BH2c0s5rL60n+ZWBJN5hlGF8HgRovuU7dPlY3plCZF4ZgIlW81XIH+XBs95bXD9
         WFFhdpC218plv/uYKevSQcsqTAV27Y2JKFlPRF46xMOLWAxzDhbD0K+4pQbThMeOT17w
         hiAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796972730; x=1797577530; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
        b=X9GvkX09kpUmw9nX8WJ3HqDQoLdMwNuKTgjMi/iDueMKE5t8hZXWrXVsdYq2U0MG1z
         PngAR4/ER7KAg/TgTLhcsXjE+8R5MRb+udhOQR3alJKrV4910HqTPF/DhoWVHrHNn7CY
         w1sVfIZ1QuQXDby5kMSfBs1bvhRKa5fY8EQT7i1mCAEIdWVQNlKvs9SBhbAHfqKVzGPK
         VQ3UWEpNA4IMTB4I9iyRUkVtRymg6ow+tJ42n5c6frRXbfGNFr/cxsIfV6+93PWqfOCs
         8ZAEMgAEcRmL7z2npvzC+O2b9IzqBJEUSPV84YLNfTLglHLGFMcKXQKxTqhMtkc3DnRd
         ucfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972730; x=1797577530;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
        b=b2/utelVZHfZqmzP5U7tRW+/76F/9uTJtG2BW4708AmR5IGyT1gxOINLOk3Ttrl/UE
         hHLjguYy2okgfEEK7jzGlZo/RfYu5po41ucuKc7Rnm5DA227WMpanOMuhL+r8cZxQ4tZ
         rrsEKuC1+QpH4fz/UyCI5F0DCbdyWVCUlLKLmL3THxcVMrHk5uyDxPxG8d5SRaj95Hoa
         TtVuGuhaoyD3jKwVZf4jy6ziAXO5dPmm7jUADQ8bN2uYK8O1TZDlpbuWx+F7WgAP1ug8
         SqmOd5QOnWBZCXy2nCW1tfPsqCNtDKFYaZWXVYRPitpe6MUFxsg8+3/FvtJz5HT1+BBm
         eRVA==
X-Forwarded-Encrypted: i=1; AL+hErFLzbsewc7VIQeyf6wJjFjfx9fmXt9Vu86fOWVd9YTmOkD/VCZA1uLmks03997aG4H+m/WZK4b5QPVq@vger.kernel.org
X-Gm-Message-State: AB4q+uEhG/s4Iilc4IujumzuPnWfTXo7gF35VGjfPTILnL1nUJu4A5nc
	g7KyLd18OFjmPBBJgxYH5o4CHlgkwyMyJYNbT1BQiSFP4hpFPUEKfz+UIELSbIYCyG08B48huI6
	5saPLEBRZFQC8x7t7LzqDrH0e9dQXp+8fd+j1IhNVuCeTxQKDb1leN9jiKfMsn7E=
X-Gm-Gg: AZFdTZdlhpvd2N6897wXSZwABfPjf8Ht4ATxi02S7MA8eE7FNSPvZq3Z/IiuQl9IvtK
	VgIBUj0rpn8ythNVP6INYF0ZSqrdxYTB0J0kgQ5/44V/6/AtM0Q0n1W8nepu7pWSh0S7JDi1RMi
	imoVJsGkk+ZsK4wa1Mw2dcdQEJjWOg6r1iaFquXiIRou/Q7ZA48752vIB2qgM67pn2SYBE43xwn
	TVHakIVHkwYXP1hp0sAjV8VI0aBGlXDvzDBzbsyl1lLXz1TdW7xnQXE5eVsbQENDyIocsKouVRL
	Y8tUeMu1r48CbrlzOQk48lCeKhCDnl7P2dQLiioUV2IXhLxX5pvk406VqRyS8nueRZOv6k5vrMR
	1NYXN+4GfTER8Qh3nA89lGLANHZzv1Jjv66qUYQwTdD/0R77OQ7QV8lzaHNMWvEFNq8sqNDddjY
	UyNowcJEGNX1dTx7DOO6cVYp3esDY=
X-Received: by 2002:a05:6402:274c:b0:6b7:f9e0:a5bd with SMTP id
 4fb4d7f45d1cf-6c16d551ed4mr994556a12.23.1796972730154; Thu, 10 Dec 2026
 23:05:30 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com> <20261209202317.2821065-1-amarkuze@redhat.com>
In-Reply-To: <20261209202317.2821065-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 08:05:18 +0100
X-Gm-Features: Aa3M54qi-V6Kuos7PeI9ZoQPWPU6AVvZqVUT1OYkWaG3VdOsHuVHUoP_2kb5Kc4
Message-ID: <CAOJNxRJYvSzjFY96fiCw=MoYUnU1uHPmXZh5wdvYr0FYKwLreQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 20:23, Alex Markuze wrote:
> Keeping s_mutex out of monitor dispatch makes sense. After
> check_new_map() closes the old connection, an OPEN reply already in
> handle_session() can set the session back to OPEN. The worker then
> skips the reconnect because the session is no longer RESTARTING, even
> though it has no connection to the new MDS address. Please don't let
> that stale OPEN cancel the reconnect. Keep the rank-state check that
> defers reconnect during replay.

Hi Alex,

Thanks, you're right on all three; I reproduced each of them on a
test VM.

v2 no longer uses s_state to decide that a reconnect is owed.
check_new_map() sets a NEED_RECONNECT bit, under mdsc->mutex, when the
address changes; only send_mds_reconnect() clears it.  An OPEN still in
flight from the old connection is ignored while the bit is set, and
messages the closed connection had already received are dropped (new
libceph patch 1/4 lets the dispatcher tell).  send_mds_reconnect()
checks again, for every caller, that the rank is at least up:reconnect,
so a reconnect is still deferred during replay.

With a test-only delay on that OPEN reply, the client was evicted and
the mount was dead (0 writes, ls failed); with v2 it reconnects and
isn't evicted ("sopen2" in the 4/4 commit message).

> A newer map can also change the rank state while the worker is building
> the reconnect message. check_new_map() sees RECONNECTING and doesn't
> queue another reconnect. If encoding then fails, restoring RESTARTING
> doesn't revisit that map. Please retry for that map change if the
> session still needs to reconnect, rather than waiting for another one.

A failed build now sets the bit again and requeues the work if a map
came in meanwhile.  A failure with no later map is also retried, by
delayed_work(), while the rank waits in up:reconnect.  Failing the
build once, with no later map, used to end in two denied reconnects,
an eviction and 1150 failed writes; with v2 the retry reconnects 2.7 s
later and all writes succeed ("rfail0").

> Please also preserve the locking from Praneeth's cap-wakeup fix [1].
> The worker's ACTIVE path drops s_mutex before wake_up_session_caps(),
> but its cap iterator requires the caller to hold s_mutex.

Fixed: the work calls wake_up_session_caps() with s_mutex held, as
check_new_map() does after [1].  All tests ran on a KASAN + lockdep
kernel, with a lockdep_assert_held(&session->s_mutex) added to the cap
iterator for the test: it fires on v1 from ceph_session_recover_work(),
and never on v2.

The deeper review this prompted found more problems that also come
from deferring the work: the stopped rank cleanup, cap export to a
target in up:reconnect, a REJECT racing with a reconnect, and teardown
at umount.  v2 fixes them and splits out two older bugs found on the
way:

  1/4 libceph: let a dispatcher tell whether its connection was closed since
  2/4 ceph: don't read the mdsmap without mdsc->mutex on an MDS peer reset
  3/4 ceph: don't bounce an async request back once it was submitted
  4/4 ceph: don't block the monitor dispatch on s_mutex in check_new_map()

v2 follows.

Thanks,
Xiubo

On Wed, 9 Dec 2026 at 21:23, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Keeping s_mutex out of monitor dispatch makes sense. After
> check_new_map() closes the old connection, an OPEN reply already in
> handle_session() can set the session back to OPEN. The worker then
> skips the reconnect because the session is no longer RESTARTING, even
> though it has no connection to the new MDS address. Please don't let
> that stale OPEN cancel the reconnect. Keep the rank-state check that
> defers reconnect during replay.
>
> A newer map can also change the rank state while the worker is building
> the reconnect message. check_new_map() sees RECONNECTING and doesn't
> queue another reconnect. If encoding then fails, restoring RESTARTING
> doesn't revisit that map. Please retry for that map change if the
> session still needs to reconnect, rather than waiting for another one.
>
> Please also preserve the locking from Praneeth's cap-wakeup fix [1].
> The worker's ACTIVE path drops s_mutex before wake_up_session_caps(),
> but its cap iterator requires the caller to hold s_mutex.
>
> Thanks,
> Alex
>
> [1] https://lore.kernel.org/r/20261204184500.1685696-1-praneethb2002@gmail.com
