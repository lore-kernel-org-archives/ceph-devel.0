Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559334;
	b=3orhFPISdO19LpXjoQvZ4HH6Y1or87MuLhMZlUeqYT4Z1J2jtAV2h6Oh6d3pA0lZ6XZF
	 cXTZ5sWdPrWol2wpJVui9TKdBI3jP6sDSOZ+zVLozeYzldfpJ3WN3fIQ6wurh+/kwzPYS
	 ErDZ5VX/cBx+HwgeKB84q8bVb0yMSi7MaeV89UWyJP8yj+DDS0f31JcpWtZUFBs3Oh846
	 OLRLMT3+HJ1OehU4mFqodLKR1XecUAvAEUMvDPJxhq+8jLYGlWKQPpjyzpi6ZkgJ1ipAz
	 29aTtyQqH6HLtZQiOg8Ze4WWO5KfhgwKDeeAK9i8xdzAd/qx7KKoHlMqYWyibstITVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
	b=aNm76VVu4fIJ8QfsAU39q/xa+i3QPUctQGgG+SsCQksHvxBSFq5mu+9cXQ1iGl71ch1J
	 XDWWbu89wqE4ydqm12LLeY/OJUC/d1KmznRtNjXegFLP8jhklhkv/dR03a1MgWQavpQgc
	 vB04A0t/U0AFdxUYMZ5rCQG2v07oA2teLijzyId6ck6OTq4Ite/7hegYwJZhy8j3m9a15
	 SX7Vco6kk801B/C2mn+txomsJ5dCrDdNN3erOTJ5zRSwQD7GPb9kLSw/oNvAXf6DJtDLh
	 zCgJmIuo0QITzy9Vje0uP1XUl9qUbh+3IcPCnMqAkHOAcnQFiPKQvluC0fW+B5W5QbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OU5BKAfb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B6E606A6AC
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 02:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B6E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OU5BKAfb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so9823095e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 18:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559332; x=1798164132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
        b=OU5BKAfbODYFu8TTVi4i4pQ/gyuOOVaP4euMSpDU8a0sRKQ0LeFHYaW94hy/VuHiN2
         f5HurHKVzd2atfAUFreXXii/zqR2ccFVzBfX/ZQeD+24il0MMPxSrPc9KLJZEff9082V
         65UzjKB6zWZAPaLtNiWV7lxnsnPC3lRtlacFr4a0ph6kW9WKV9iESFLm2q90axmKL4kM
         T6T1lyXqczu4RCeLrGsJbVSQDQICrfOwLQQMCqpYqkPfy+aPfsFtpNBmGIG+NC9roPN+
         2mDz4PQM7MD0lCyYpjpwC0CV0KHpKnWcy23LcvJk88L6J1jgpztIKjFOjrZNpOQW6Dg6
         oxig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559332; x=1798164132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
        b=Jmmw8/ltzpE8a/5LO2cvpLUCCyY4pa3ygWCgC8KUPUw9J9i8bD3ZnH5R3aC3YiAZyt
         kC5EvOv5ibg5ZSzhGU9wfLLCB2KdZj2SkcqCWjj9IZDyHreuzBmd1HuNN4bN2PDgNN8f
         yQzGlsMTjS/QVohZPGV3zmEHjmAmEUi1AM/JZIar04NYaMIC1ESqqDlSCnwI5fmL69Ha
         ZaQLxO4ydlcVyImnTI6ZOHRs1MV8cblJBCG3XH4VAq+yYgHWZBthuuPOtdwByO0qZNna
         i428rl2LxSFwn6ZR9VYarAfohlXh8Z06pSTrHiqG4yiRmFWpY0x+KGxcjPetC8ojI4C5
         QehA==
X-Forwarded-Encrypted: i=1; AL+hErHoxc6bpnOsIG6WVJxkNdBQwbqovRb3DOuywj8xEEsIBqpZz0kLV77Mh08WvlPgs57O/0IVXotRPFD7@vger.kernel.org
X-Gm-Message-State: AB4q+uH05yfPQDAv8/x3KWjPi/hhCntPXeZqjdOM1nQbAXnbK9u97Hi3
	KQFPH62tFpgFCRtzr8K7zDGqIESKvKkPmo1dTJisHtdJRwaxmF8TMaPawNbQ3tnD95k=
X-Gm-Gg: AZFdTZeLHoQl/ljgt3VYF1er4fKjdvcttWG6JEh5jVtN2bdRN1oaRxhNJ5puYlHGukO
	NNHlbvErLrftZLWCU489HIxmqvs19hJ6p7hsUvsSXOJIllm7iDb8RVcFhIygM5RJ3Er2pZzjQzv
	P3Xjr3wirX3rJMEd+GQRp42yOeyzNz9Eo5I1ywPNNTeYwF3H7IZ2sjIknQhBwBkAD6MTgbMORJ4
	REqSgfF8rzj2BkvBtNdgbFgF/0kADSogu+FLrRYHVScz+YAdVfCgaNfIoTpTyNUR+dsJcya2ly2
	w15eBA9kJV7JdN2cH8+zV0wnRx4qC1GMVaDdxq/MvvkvNVtrfA3CkIb5CMZrnKYFE+sWYS/YYTg
	hayPkDksSGSIiJgUdoLexU1kwsNsXjq1ay24s11vbVhU432v7ugKobRs5pFjTzRbEWM8kHTP805
	6OA12IE7kULaDqWCe9qDQX0XsoUnKFqG9Izp7RuEb2vu7T25SvjZ12WK8TWXOdr19LxIlApDn7f
	VAbb2jAz3KUSlHUV27S7WJrhoYDnXt0bb4xjgqwK4hiTJc/a7o/4dl2cWGLeSmlKT+HVLZRzrgq
	xD1ddi8aV142OAv47bU43GLrc2iBECG5es6S9rr2Q4ao87kcrlaudSM3f3VImZ/c9rbSkB99wdV
	FDvz2A4IuxlgYQ2KGkcciO2u/nWOK7oAbZZvvlQ49guws9yhqZazkZ0BVDlkv7PJmJDp78n0SeV
	au8Ge69YE=
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd9e0b0e2dmr60719995e9.9.1797559332088;
        Thu, 17 Dec 2026 18:02:12 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28d98sm83603645ad.19.2026.12.17.18.02.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:02:11 -0800 (PST)
Message-ID: <47161558-3330-43fd-ba43-a41c57db507c@clyso.com>
Date: Fri, 18 Dec 2026 03:02:07 +0100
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
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks for the series.  I rebased it onto the current ceph-client
testing branch (52117d176e39) and tested it against a vstart cluster
built from ceph main (0689d850668, which has the pool migration
series): 6 OSDs, EC 2+1 and 4+2 pools with ec_optimizations and
split_reads, a replicated pool, CephFS and krbd, on a KASAN kernel.
One problem, in 21/25 (split sparse reads all fail on current
testing, with a fix), and two rebase conflicts, in 12/25 and 20/25: I
replied to those patches.  What I tested, all on the series plus the
change suggested in my reply to 21/25:

- Data checks on CephFS (EC 2+1, EC 4+2, replicated; buffered,
   O_DIRECT, 4K reads; read_from_replica=balance): no bad data; direct
   and split reads both taken (442 direct, 432 split in one run).
- krbd image with an EC 2+1 data pool (read_from_replica=balance):
   fio crc32c verify and O_DIRECT reads of 4K to 4M; 20482 direct and
   3641 split reads, the image reads the same with 1M O_DIRECT and 4K
   buffered reads.
- krbd on an EC 2+1 pool: 64K O_DIRECT readers against full-stripe
   writers for 30s, 3251 reads, no torn read; split reads that saw a
   version mismatch went to the primary.
- Killing readers (SIGKILL) while their split sub-reads wait on a
   stopped OSD: the cancel path of the split ran 20 times (one
   sub-read cancelled, one already completed each time), the split was
   released, no hung task, no KASAN report.
- osd_request_timeout with a stopped OSD: reads fail with ETIMEDOUT,
   later reads are fine.  umount -f while split sub-reads wait on a
   stopped OSD: the readers get errors, no KASAN report.
- OSDs killed and restarted under readers: 21011 split reads, 915
   sub-reads got EAGAIN and their reads went to the primary, no bad
   data.
- 9/25: with one OSD down (noout) the 2+1 pool gets primary-first
   pg_temps ([NONE,x,y] with the primary not on shard 0).  Writes and
   reads of objects in those PGs work with the series; with
   is_primaryfirst_pg_temp() made to return false, a write to such a PG
   stays stuck until the OSD comes back (more than 10 minutes here).
- Pool migration of a replicated rbd pool to an EC 2+1 pool with
   ec_optimizations, with a krbd image mapped (read_from_replica=balance)
   and a writer (write + read back) and a reader running through the
   migration: 423 writes, 82609 reads, no bad data; 24 migration
   redirects, each resent; the watch moved to the new pool, a resize
   after the migration reached the mapping, and the whole image matches
   the expected content afterwards.  A client without the series is
   refused by the monitors while require_min_compat_client is vampire.
- A client without the series (testing as is) still works against a
   cluster with the stretch_zones osdmap flag and EC pools with
   ec_optimizations and split_reads: the same CephFS and krbd data
   checks pass.
- rmmod of rbd/ceph/libceph after the runs: no KASAN report, no
   "objects remaining" from the libceph slab caches.

Thanks,
Xiubo
