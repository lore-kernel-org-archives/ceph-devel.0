Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840504;
	b=lG14pxAQGT2HxlaIa2phIKRUZQ4ydkOQc/hBXOnrqMuyfymVsH5rU1sno9lVyCwA0HiU
	 GgNJU4b+fD7J0QxcvDBMBsN9VXyRL1pmjDubRF0JUc2hHFX5sAaky9czZYxbWzDw3X1qi
	 DF8aF5rfrdYxycLcRoFTTua+7v0Wj/7xi3P+Zz6lxI9b23yP17ZNe/PrfwJdatILh8PLZ
	 89MTuuX0fEw8XklSjoynjR9nG4LOXkKJcKNaHvUiHhXzBH2VwK0guyKi6Q2wz8BFnU8k4
	 X5C+UB94Ma6YFQ+1e2rvj7e5YWbCKB+RwCGgoPtddz/uIWDin1ajTGf6LDpG637VqpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
	b=TlxZ2mVoi/n7GArO8tZIY4w0e1pFDCNK20KrHzspskupV4Dq9KEouIn9hyyAh02LRvTk
	 HxIdato1kqwF9k0Oj/3yr/FV3YrXbUpQeOzc1bJjljKLu58BVw790GFsaOjSXTzfhwHz6
	 kmgDL1ZBGiVb2Ts70btek8c8S+ymnRqISm+mT5DBXSapeu18QzUTZbPvZqqtnXK5CVRca
	 Ml/ryjo4IO4HtULqe5vHcJizRAVV03Qra2neL0gj5VNxf4wV5pvZg8w7NwBXpCCKGeqM/
	 SwIyZ56nNV7/YqyQN4V64wPJ6QDxbOa9R9c1EGdxukDD3mFdXexh8k/Tfx1c5FIt+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MBxJ0rra;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51503606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 08:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51503606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MBxJ0rra
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5552e47aa3so549369166b.3
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 00:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797840502; x=1798445302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
        b=MBxJ0rrag3nPJF3FNJ1AVICdAc40aBidBPCPiTYCjW9RfNUU1bWV+VlB10+VxZnxLF
         bIjD7FvWZiwrPiFYlp+wvJ9OIc7qdJp/YAXhId5zjbclPVFa6HS7k+RRcRxOGDQKew/l
         A8rLGEheaFZzsVsphd4mpTc5jq29kTZESOPZH+Ckhh564+/H0MmJuypBg9f1nr2rqLWT
         f8rEIiMPA6xFfm+e4f3i0ZBz1x6oHZLDHbr7DVaAjd2RTHTWyScI6rzpJirgolQkFALg
         E6RVU4lmY6HwfRLis1hjRyL/jDYVg9rTIbPtfjrm/u//Y6DWdfekZ9H3NNPWrrb7mOS3
         +LPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840502; x=1798445302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
        b=aNh1p9oT5BrJN0ImDUwr6+NOYRgJFUVLXJncb95KwgnWlvGcns4xlDu6rJFxbWUpup
         QgAkoyVcDPK9vQWm6JtSdLp5CvBttS6K128584w4zE3XTG5J7PIImTpYerkm98Ac/RiD
         qdnDDGBl1+fpOyxDfUAlTMKoDuyhmC4O4pgmCxQUpBVhCVmSyDKWfNvb1dRa8ZkDcv3U
         tE2WsgFlCSDamfUdwbe+kb6VrAI5dsVN3Re62GAI2oeEAP7+pTbINmD4OMIus82mo9Pw
         sy/B7dUch166HeaJxYc5JbUPUvKYBlRg56oXfteviwQ/KlNMQU0kt+6/tzKkYnZjO9VG
         PvyQ==
X-Forwarded-Encrypted: i=1; AL+hErEqDj7Q2pIou2QCxYpBvdKhA5anMjVoZpanyjOzzVBY0uHwvNOv7MlLJvXpPpT6aWE2d9YnJPQiAQjl@vger.kernel.org
X-Gm-Message-State: AB4q+uGTOzHPTybc/ZhP9gXkuH3kMC85/rhJ8hOKUdGzcdmMoGbZ1h2D
	nEUlg5EHe0Vy7E5AeHGD+uolOMfHwrKOcC2SC0hOy/Y4tiBBfVXqYhO8CKVkby/1V4u0tfxnwoa
	QXp+Aezg=
X-Gm-Gg: AZFdTZcoIB5ih/FROilPgq2e5yn8ACjZCF2mDIdvlF7/MLN7/cWJcmxz7Rq52EeDZSz
	1Ysmcx0xcPgYK9eS3ez747oU4KzFQLEuGmAno4cgx4cACbEOtCNLkAAVqYBiM1LUX4t4flmNuLh
	wACGKX5FQr+sIzGGCh/+60pQFGW/C3VSXMp9N06wCFcNfeJPrQTH5iEkPVVRkrMZo8eLL6ad5ZN
	6BB707UJeonTq8TmSIMxiKTO1C0zvMA5UVCttGn1h2tN0RFIIegvDQ4+z/cfDI6WGDQHcf9W89o
	PEji13Ra/JsVO9dtCKoepHp6RXhuNgN9qg6zBcdhY0fSHbYGBjMbNOX5Dm8UdGXovnXLV6jLno6
	4saFonKRQrWQTmKUTWHlxCqSAbG/8JqZTe+RBAnB6OOWqA9VV/q0K40M/f290PU6LYG29DNNDkp
	URFBy46JtZHInjRunMf0qo/lYBc8gMeQj5vmxrrKXWVblMVhMol5gAxd82YC0STPP+vL4YuXAy+
	UKUhDVHtZ9P8TKHyY3nBLeIdTIo8CUUYtcxqKm2kbrHoul5rWqs5WqdD94DxNBWKTcaIxsDR+gO
	SYCx8p5n2TPVrXyRe3TB4Lf7n+uf/kMvqlZUWlECxGzXQmZ/Y/GHBf3Plxr0IxmJzTGnPrL4Sib
	GSjDBJTJPo6cVrtBAIz5QN1CaQPZiLB+qHbY1Yk6XMEt4Xa6JrJMFbc/n+MrAH40NEXAfv8awqj
	CO+QnvRCE8
X-Received: by 2002:a17:907:72c7:b0:c52:5165:9f15 with SMTP id a640c23a62f3a-c599c71f82dmr334263366b.33.1797840501664;
        Mon, 21 Dec 2026 00:08:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm9300467a91.1.2026.12.21.00.08.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:08:20 -0800 (PST)
Message-ID: <ec05d994-83d7-4cd2-8d9f-16d1aef76882@clyso.com>
Date: Mon, 21 Dec 2026 09:08:16 +0100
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
Subject: Re: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
 <20261218194641.4056932-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218194641.4056932-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026 at 07:46:41PM +0000, Alex Markuze wrote:
 > The -ENOSPC change also disables the next map-driven retry.
 > send_mds_reconnect() clears NEED_RECONNECT before encoding, and
 > fail_restore sets was_needed to false on -ENOSPC. That leaves the
 > session in RESTARTING, but check_new_map() now tests NEED_RECONNECT
 > instead. If the rank goes active at the same address, we won't retry
 > even if the payload now fits. Requests can stay on s_waiting.
 >
 > Please keep NEED_RECONNECT set after that failure and suppress the
 > periodic retry separately, so a rank state change can still trigger
 > the reconnect.

Hi Alex,

You are right, thanks.  I reproduced it on a vstart cluster (one
active MDS, two standbys, mds_reconnect_timeout 20) with a test-only
hook that fails the reconnect build once with -ENOSPC after a failover
of rank 0.  With v3 the client did not retry on the up:rejoin map; it
only came back because the MDS evicted it and the reset of the
connection reconnected (denied).  The tree before the series retries
on that map.

v4 keeps NEED_RECONNECT set after a failed build and suppresses the
same-state retries with a separate bit, as you suggest.  With the same
hook it retries on the up:rejoin map, like the tree before the series.

Testing that turned up more, which v4 also changes:

- The periodic retry from delayed_work() wasn't limited to -ENOMEM.
   Every attempt resends the unsafe requests and cap flushes before it
   fails, and the MDS extends up:reconnect while it hears from a client
   (Server::reconnect_tick()).  With an unacked cap flush and a build
   that always fails with -EIO, v3 retried every 5 s (17 attempts in
   75 s) and the MDS stayed in up:reconnect until the hook was turned
   off.  In v4 only -ENOMEM is retried in the same state, and in
   up:reconnect at most three times; any other failure waits for the
   rank to move on, as before.  With -ENOMEM on every build v4 makes 3
   attempts in up:reconnect and the MDS leaves it after 27 s; once the
   rank is past it, the attempts go on until the build works.

- A build that fails the same way again once the rank is past
   up:reconnect (-EIO, -ENOSPC on every build) left the session
   RESTARTING for good, before the series as well: nothing goes out,
   so the CLOSE that ends a denied reconnect never comes, and requests
   for the rank and a umount wait until the rank restarts.  A new patch
   closes the session there, as that CLOSE would.  The -EIO run now
   makes 2 attempts (the tree before the series made 4), the MDS leaves
   up:reconnect after 23.5 s (27 s before the series), and a mkdir after
   it opens a new session and returns at once, where it hung before.
   (It returns ESTALE when the creates just before the failover were
   still unsafe: no reconnect replays them, and the new daemon hands
   their inode numbers out again.  A reconnect the MDS denies does the
   same, also before the series.)

- A reconnect that fails once the rank is already past up:reconnect
   (the client learned of the restart late) was never retried, before
   the series as well.  I made the client drop the mdsmaps until the new
   daemon was up:active and failed that reconnect once with -ENOMEM: the
   session stayed RESTARTING and a mkdir hung.  A new patch lets
   delayed_work() retry it there; the MDS then answers with a CLOSE and
   the mkdir completes.

- A REQUEST_OPEN that can't be built (-ENOMEM) left the session in
   OPENING with nothing on its way, and every later request for the
   rank waited on it (also before the series).  A new patch builds the
   message before it changes the state.

- Two more ways a session waited for good, before the series as well.
   A forced close (recover_session=clean) while a reconnect was owed and
   the new daemon still in up:replay left the session CLOSING, then
   OPENING, on the connection the move had closed; a new patch drops the
   session there.  A reconnect after a peer reset that couldn't be built
   was never retried; a new patch handles it like one after a move.  In
   both a mkdir hung before and returns now.

- Patch 3 of v3 sent a kicked async create again on a new session once
   its session was closed.  The MDS purges and then frees the inode
   numbers a closed session was delegated; when another client got that
   number meanwhile, a tentacle MDS asserted in
   InoTable::project_alloc_id(), and so did the daemon that took over
   the rank; main since df466e8568d creates the inode under another
   number.  v4 fails such a create with -EIO.

A single -ENOMEM in up:reconnect is still retried before the timeout
(the client reconnects; before the series it was evicted), and after
the -ENOSPC a second failover during up:reconnect reconnects to the
new daemon.  All runs are on a KASAN + lockdep kernel, with no KASAN
or lockdep reports.

I will send v4 with these changes.

Thanks,
Xiubo
