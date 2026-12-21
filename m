Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841197;
	b=5ruBkLFnX/DmO7609PMxyLZ3oTmcsWdFTMIlFf+N5L0cm+FFYKBtA0B10zLeMB2liXGC
	 UjAl+03YSg2MerMnfh+FWIN5vqTGdAkxrQtRvo4e6t2xly4isHZQ+gHPfv2qZ1ZDVrD5w
	 2s9sk9QP6uDeosDLpAhT8/Ca+rFk1HddfClMc/2XnTNDwLyVa9dvfNJhJiSTkUvPUk2Rj
	 7VP5xDygw2sj6fUkleri/XSDCJeHE7bwcCyoO9EzOn8U2k/nqq8raEeHPNUccTqxaSHGg
	 /Hfb1Mbpd7vT9USY918g8b1p+EdvgS5aKJQlh3/hgmrcKWlvx4HaU1s0K6o0hxENMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4nS4X790RWw8WSaaMVG7h5ZHd7mlC07f12Uy3l/7sEE=;
	b=F4H/OA88ynBHpRUeIFQTwVx45UE3PSNtbuXtUQIY9wdUgQKC/LQtxw3sC0bTBeO4lTwX
	 fodN4CGXWiDe2n/DWWZEOP9ma3uAe7jR3V9yxeRCFKVKH1E5LF37nfZ7pQRVj/477b0zi
	 IGXh5ZjZqtjZZblMmnWsYpd1rQ5LJ2qAVxYn3s1gSEwnooyP4DmxP6jw2ycy9M9yijBzR
	 tCoqbnD7/YWrRfozshSUrx0Cc2BLQsl09XollWhYwcRk2NoSjBDX6Ruj0jy8kldTXHvDi
	 T3BD1NaJ5kTK7j5YEowgR4nwohU4aYinKz05IiTtP7C7sqVaFx0oNLs17q0vEmdIeOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WKkYgOa4;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AC1606A334
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 08:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AC1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WKkYgOa4
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so6964565e9.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 00:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797841195; x=1798445995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4nS4X790RWw8WSaaMVG7h5ZHd7mlC07f12Uy3l/7sEE=;
        b=WKkYgOa4li6RBuIE2pwVGvS9l78liRkSEly13GjFp5cCxkcrHszqhQfpA9PSFLMEWT
         HGFEtd84lM/f00KYwnMUm9xRqghkgj7ftiqtUzLwgRwVJgVc7SsmTiMRaLWyIZ6BbqIq
         xj5iggNbds49ZHM2gBbK6A98pAPwfSTgmPvIqbKN93J61hrPVfPzLJPoOjBIq/mKICq4
         lKvB+LBN3n7t5+8ugDTYsoepiVRbAc3zz0oA86wIbpCjSzYzryGdTdYv5Oq3dSUSRv+A
         ZWz+L2xkzVM1IVRpRw4xy7dKwl4jAWJVrq+jbcwzOiKzwDpYeXxGkDbztOslNhPpGhw2
         rRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841195; x=1798445995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nS4X790RWw8WSaaMVG7h5ZHd7mlC07f12Uy3l/7sEE=;
        b=AGYkO7DNOUASUGA6ofsU8Ieh1TkX4vZZLhloVo+y9BZvfLa6RfT+Gh7edLW3Voox6v
         tNH04N7CquA3dKnOd0c1rY2KhbVCvYIpvKsPdTXYnCZUjXKg9rEOCPopsT1WINKAdcAU
         TeVTMkdgoHcaZ4Bw5DLjdi5kQmNA32AgStgocLJe18kHev10n+DSR0i5FYj3BQ9szJ6r
         W8agiwUzZcoqjbZRYsmAxMat3Nzuq2AI8uignkZx6JyX1PrARltPhsaIcOexxffQB+Fe
         28t/qWPbbBqgXqqqla+x/cdR7NSKsZ6XfS7UL6bJVzZiv/TSct0T4Nv6tWA5146qLLJm
         LncA==
X-Forwarded-Encrypted: i=1; AL+hErHzB7Zf8otr0IrzPJ+QIw79VrzNBvFw093658e/3rU0yHE5aLJjVwOBlIj9yRwtmxmWPdFiKm3VvtM+@vger.kernel.org
X-Gm-Message-State: AB4q+uH+i/ozbAeWAXK39zRLyOeFmp02WHRqhhznciJ4Mn380I9ZOqeV
	8+lRE5bHZnR3d+Xu68wf9M6E3ZC0RRvfDF779htXooSucJTTpI8rfpEV/hh+x1hLdnw=
X-Gm-Gg: AZFdTZfr5ZLhBsL7Kk26R680nd84dVvbPA2p+g0fwX+we6JDjvi54OaM0sPH/018unJ
	onNmMqZWxQyWpYe6U1TB6nIRZin3+MyeuMn2AmqSedflW26P5wIrAyfPx6DNIBuDQZgUvzx3iPS
	uxA3aYdNQAdEkI/RfMkxlM33yNPdM2hXKDh9Ndgv7tiMrH6mtnyKU2W39hkqVKAHeCZ28DzTXlB
	QMsOUtEXmkYBOT593xtB8E2syFLYsAHpEskSzAZwLOQOBKXW/v5P64+ncgMusBbgav4r8y1zI4Z
	Ygv1RpmKQ/zAjMyzYrKpwey35CJVYGP4HBZyELMZa+MEatFW1B7QrqjWQevtUy11GTmuBlOWYVk
	rIVXmeKp6UtENnXtUwMThr8wS9bdWkIZMO/BATjJ/4QbN8iS+bk2bQREo4iM5oyBktmUatgd8iz
	Iy9k96g6/blo73z/UWSKQKsCyhSbE8HNJDFfgpu4neoJIDVplqfeej/uyCz+a2dk+x3bdplt1JA
	2x+vHtGx5pQgk8OFHk2WPgZG8VpRqgSjyd3grh9P67CgjsXVcuUFMKAgZay5X75GZRqdrH3hkFq
	znAU7AKbwZ1rG4hMVrzp+a4qNy3QsawdUEI/Ae+i6WHvqAAznbGE5mmIixxAE5axw4SlbBkUv/U
	/DbqAepK6y18Vq++QtErfcrtdl6LU9/rW17OgY9P1epBnSzfTTe3pt8jYoiwmiKNuBQ3W3h6VhB
	WMqn2M4m4=
X-Received: by 2002:a05:600c:3e1b:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdb9c9092dmr62514045e9.33.1797841195328;
        Mon, 21 Dec 2026 00:19:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm12339730a91.8.2026.12.21.00.19.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:19:54 -0800 (PST)
Message-ID: <cfc37227-4df8-49fc-bcdf-fda155092ad7@clyso.com>
Date: Mon, 21 Dec 2026 09:19:50 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] ceph: tell the MDS when a closed file no longer
 wants Fr or Fw
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 patrick.begou@univ-grenoble-alpes.fr
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
 <20261218194029.4056142-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218194029.4056142-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

On Fri, 18 Dec 2026 19:40:29 +0000, Alex Markuze wrote:
 > In patch 2, __kick_flushing_caps() clears CEPH_I_KICK_FLUSH and drops
 > i_ceph_lock before __send_cap() allocates the retry message. The send
 > bit only serializes senders that have already allocated a message.
 >
 > Suppose an xattr flush T1 fails allocation. While its retry is still
 > allocating, a local chmod followed by fsync() can send T2 with only
 > AUTH_EXCL dirty. The MDS can ack T2 without ever seeing the xattr.
 > handle_cap_flush_ack() removes both entries, so fsync() can succeed.
 > If T1's retry allocation then fails, the next kick has no T1 to resend.

You are right, and the window is wider than the kick.  I reproduced it
with an injected delay or failure of the allocation of the Xx flush,
and chmod + fsync() in the window (3 runs each):

                         base        v3          fixed
   allocation slow       fsync early fsync early ok
   first send fails      xattr lost  xattr lost  ok
   kick resend fails     -           xattr lost  ok

"fsync early": both fsync() calls returned before the MDS had the
xattr.  "xattr lost": the MDS never got it.  The first two rows are
there without the series too: the flush tid is taken under i_ceph_lock,
but the message is queued after the lock is dropped, so a newer flush
can always pass an older one whose message is slower to allocate.
There is a third window as well: a flush queued behind a lost one (the
"send nothing newer" branches of patch 2) can be passed by a newer
flush during the kick that resends the lost one.

 > Please block newer auth-cap messages from passing a prepared flush
 > before dropping i_ceph_lock, both on the initial send and during a
 > kick. Keep them queued behind it on allocation failure until the older
 > flush has been queued to the connection.

v4 does that:

- __prep_cap() hands out a ticket under i_ceph_lock, and __send_cap()
   queues the messages of an inode in ticket order, after the message
   before it is queued or has failed.  This replaces the send bit of
   patch 1, and the 'wanted' refresh at send time is no longer needed
   (it could also send the 0 that a revoke stores in mds_wanted).

- A cap flush is marked unsent until its message is queued, including
   a flush queued behind a lost one.  A message for the auth cap that
   would pass an unsent flush listed when it was prepared is held back
   as if its allocation had failed: the kick sends the flushes in order,
   and a cap check after the kick sends the update.  The kick stops at a
   flush it could not send.

- A kicked flush that someone waits for carries CEPH_CLIENT_CAPS_SYNC,
   as the first send did, so fsync() does not wait for the MDS log tick.

- The same holds for the flushes the MDS may not have after a
   reconnect or a cap import: they are marked unsent then, and a cap
   check, flush or snap flush no longer kicks them while the session is
   restarting or reconnecting (fsync() kicked them then before).  Nor
   does a cap check then queue a flush behind them unless asked to
   flush: every write() in the reconnect window queued one of its own.
   With the reconnect reply held for 20 s, 8 s of 1-byte writes queued
   about 126,000 flushes and fsync() had not returned after 15 minutes;
   now it returns once the reply is handled.

- Snap flushes behind an unsent flush get their tid at once, so a sync
   waits for them, and a FLUSHSNAP that fails to allocate is sent again
   by the kick (a sync waited for it forever before).  While such a
   FLUSHSNAP is not queued yet, cap messages carry
   CEPH_CLIENT_CAPS_PENDING_CAPSNAP, or the MDS would take an update
   releasing Fw as the end of the snap flushes and drop the FLUSHSNAP.

- New patch 5 does the same for the cap releases embedded in MDS
   requests, which set 'wanted' at the MDS but were not ordered with the
   cap messages: if a cap message went or goes the other way around the
   request, the cap's current state is sent again after it.

With that, all three cases above pass, and the other injection tests
of the series show no regression.

Thanks,
Xiubo
