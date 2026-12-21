Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851462;
	b=L4Acc9+wXBa0aXwUljTGYxvVCfekV6IYZThg5H6k2AqZmpxX2DE9ZJBEHDa7gMxwVdja
	 TBAyo28NQJrcqt7xbxFVCz/Oh/yoUTAYE4QymzlQJUEGQgWfR83+kETuXOOa0E2H666CM
	 grwaVhs7HHxHyA0+/Uy3A+vc/AaQ1KerBEXb+mSnrebb2ImcveIsR28YfrMQ8HYV330vC
	 1h6qOEzhZ0tGxaa6gFrUAJx5Gpv4Vmm1IDdqOq/rvd1FgoH+zw5HxGmAbbHgjptf8rpvt
	 S3tUj9t1jzunhnD0XLBtS1D05mhqXFPI5ZBFHijiYocXgLu9qcnOpMJXBWRNi5vrnWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
	b=LZ2AZA4mTrkf/VO4czPXAzwIgekcgHHQrWBtvYWO8t8hu993auhCcHr3lXDgVeb7Ibk7
	 93jFCkxVaEZjThfqwWBpFfwafff6+UvYaVf1+Z90mEs6phViW5Kj+JaQoV0aPM2RXG1mw
	 vo9m/+lSgc6RB+GWxIW1/mnuQYJXXqhJGtJH7Hp+nqGsHqBivDLEkxWjAoM7PzOo0QZP3
	 OlZN1HFK0u1qumHkTHcIEpzuMUXq1EujA9me67UtF3qWNvix6tL7IWJYRGt8sUJRYO1xQ
	 2toTGsC7BgOAJ5ZNeQL+9WLzVif4kRTDR4gqGI0fG9ukA+GQoz/d4oUcTOespiNlM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oZkhLjLA;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFF6606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 11:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAFF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oZkhLjLA
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5678b92ac1so598233066b.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 03:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797851460; x=1798456260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
        b=oZkhLjLAHvGkCX4if0L1C2oDwqE5J+jMCf7UBgEv0gtm04MiyRck3zXCsfElA3b61I
         oBUmopjqnejdKcQioNcTzEKc5QVN2simUaUZ3MR3WfghKKlmgidunP8YyDYYu3L+sLGP
         018wv+mY93H7Ag/Jk4JpyBSqGUYpsvMkRwvntEIm92I//rC4IFlwBEY+oEk0l05NTssq
         VjMYurEfJFU9NfKMDLShaLABKJkJwE27X66SNMPlMzxTK7vVWIiaIHlLhXqQYCDsdal3
         buhlQXdGYAeR7r9JK1HEq9dbxRP7aymIDuKkpyCyl5w76CcSAcSdDWnXoOOVRRAUn9Xg
         nUaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851460; x=1798456260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
        b=Ln/cwQsFPsaSE/uIGAuH4EZVlcRJSiLPuDOCno7RlsHpYEDDqQqbiQVQw43Ft1TaPc
         YmtCKir2xMgtP5hbiGnsg9jsq8yhFEE3fgRFcVc++fkbQATHKOvANrcijiF6yD/29QJP
         XjvyphiShI0jZdq11znG1Pnx4E0cE+yUM2uRCqI45g+SdtOgSRGygxFcPexrsRmHieiO
         1HbPOlonAOVPXxp9fFoBfq5KCpl/0yQNuEIFMEeCcKtpFzV8y6MQ1SWadxG9y/AMXWDX
         QQeg5KyffNtt1sp8jG1vePbNtjLv7iib1y/eGuRl9K3Z47JE4X+HfD704PRisAvV3vQq
         Dpkg==
X-Forwarded-Encrypted: i=1; AL+hErHswswqowNRYFcLdnmNnzVPcaiQOYoJwPqxgK1+Qm3uZIc00tYGGzA9IVm3IS6s0P95jnm65/dV2iGy@vger.kernel.org
X-Gm-Message-State: AB4q+uEbuU6uR/4ND/USdUrx6M/393ME/OQUjLy3OAIdmYMecIMYhet5
	zA/0lUjsVOjqiB+chzh587BTR0NqftRii17JC0HxiqRyT1PcLPIiRpItJETDqYq47Mc=
X-Gm-Gg: AZFdTZdemznhUpvkI/0WwR46AIUQKIg68mhlasFP3lQi3MWGDJMqU+kmMYsWh+iw+t/
	whebbD1T2+5zLKb2xl1wFnR7p4ZQF7fsf7e23oM3m6aYpRpNKZ/0H1Al91Kx6MpeuedW7b9t+We
	Df+SOzW4vSHOpn3x76GkHPmoTTfGofSjvqVfXha+98UBvdWGPCj1rKtDMD9vcStVTK2424ozAus
	/2sNWS9Tu3PIeyg0swYXsXGNDBV4Ltd2LQz+xYnWlz/U3FLYyejumVdqvfTCJWhRm2Zap6XMPzm
	ezWJzZGXiDNovt0bWfUFyeuCorvb5HomuH3r00oyL7QHt/WWsUjoTRgjpeMedRXQu4uYX1FWHdy
	+Z2BwB8Cq7/GylYLxOlbIAbViiFBhHrgDH/CuNjaVqGpM7IMOudSgGbQniQhNQovhcA6RQMzDGM
	9A0qNlEv2Ex9y9USw1hsDK1htox2fkmVvOdOPM8lk8qhoykPjg23zmxk8vgu6288bC6RDEHHocr
	+G6SHlV0nOzj44ZAhnzESmFWGqItqvMdVqm9zLC9PkCaaxbdNgGsNNB7hAuIt2M1AVWnbkbTC8+
	aV+Kp+5KsiNcuqYnsu3Odq0N2Yo64eMhHU+ykMHiSXlrukBXt0n+oaV0Y4dwaeAUO/DDXUyYYkB
	hRi1DIrQ0B660vyElrkfCgTMQFLNdCDWBR+MsO+reTWpgpEcWBpMMd+xTkPGJfghB91cv0O1uSS
	YtLMmQWbU=
X-Received: by 2002:a17:906:8e17:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c599c7693dcmr430935066b.45.1797851460052;
        Mon, 21 Dec 2026 03:11:00 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm5299695b3a.2.2026.12.21.03.10.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:10:59 -0800 (PST)
Message-ID: <3a3b6606-c3c9-4d47-9b28-a970c1f7ff58@clyso.com>
Date: Mon, 21 Dec 2026 12:10:55 +0100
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
Subject: Re: [PATCH 0/4] ceph: fixes for session teardown and request resend
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
 <20261218161629.4034173-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218161629.4034173-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks.  Both points reproduced here (KASAN kernel, two active MDSs plus 
two standbys); v2 addresses them.

 > In 3/4, handle_forward() drops mdsc->mutex before logging
 > req->r_session->s_mds on a session mismatch. A reset can move the
 > request to a new session while the old forward is in dispatch. The
 > request reference doesn't pin that new session against another reset,
 > so the debug print can dereference freed memory. Please move the
 > doutc() before the unlock, as handle_reply() does for a mismatch.

Right, fixed: v2 logs the mismatch before it drops mdsc->mutex.  This
was the only req->r_session dereference the series adds after an
unlock.

 > The closed-session case you mention in 4/4 can still leave the syscall
 > waiting even after the peer responds. If CLOSE aborts a request waiting
 > for a remote xlock, request_start() drops the same-rank retry while the
 > old request is still active. The lock ack then lets the MDS clean up
 > the aborted request without replying to either attempt.
 >
 > Please pair 4/4 with an MDS fix that queues the retry until the
 > detached, aborted request finishes, and document that dependency in
 > the resend patch.

Agreed.  The MDS fix, "mds: run a retried client request once its
aborted attempt is gone", queues the retry on the aborted request's
waiting_for_finish and dispatches it once that request is cleaned up.
The aborted attempt never got all its locks, so the operation cannot
run twice.  I'll post it as a ceph PR; 4/4 now documents the
dependency.  With a cross-rank rename whose peer rank was stopped
during the reset, mv hung without the fix and returned 0 with it.

One case is left, and 4/4 says so: if the session closes after the
peer prepare was sent, request_kill() detaches the request without
aborting it, so it completes without a reply and the retry is dropped.
Queueing the retry would run the request twice there; that needs its
own MDS change.

Other changes in v2, from going over the series again:

- Patch 1 also covers a session torn down while handle_cap_export(),
   check_new_map() or an OPEN waited for s_mutex (KASAN use-after-free
   in __cap_is_valid() and ceph_kick_flushing_caps(), or a CLOSED
   session marked OPEN or RESTARTING again).
- Patch 2 needs a second MDS fix, "mds: don't assert on a retried
   create that opened an existing file": a resent O_CREAT open of an
   existing file hits ceph_assert(created != inodeno_t()).  ceph-fuse
   can hit it today.
- 3/4 sets the cap ttl before it handles the replies it kept from
   before the open.
- 4/4 doesn't pin a resend to a stopping rank that closed the session
   by itself, since it drops a new session open; a reset still keeps
   the hint.
- New patch 5: drop a session message or reply that comes after the
   session was torn down (BUG_ON() in __unregister_session() on a
   CLOSE, or sync(2) stuck on an unsafe reply).
- New patch 6: take the MDS's message count on the first open of a
   session; otherwise the MDS dropped our close ("old push seq 41 <
   126").

Each fix was tested with an injected delay that opens its window,
against a control without the fix.  A 15-minute stress run (fsstress
on two mounts, session resets, MDS failovers and pin flips) completed
every request; without the series it hit "got corrupt reply" and tasks
stuck in D state.

Thanks,
Xiubo
