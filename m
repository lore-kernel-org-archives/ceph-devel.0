Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971977;
	b=GI+XMcXfgoADYXIoNqi9ykwzWfi9LeOt4218PZKGVF/kHoMinAr6cwD6bnZM04Hr4UyK
	 xUVG9gzCG25ca+SseDzxsYpxREPdL8T9sGtjE8GL36MZvMrBf76DMTU37RS3BXLs7M2gG
	 g3ibJAQw8i6/MW7DlQ0co9PCCnScLYs0pmQwT2KUTNzWotO4HFs6OLUk6ZQ1d1BxXy6QE
	 pBrN8eyD0+odknF7s1ppM8+CKeWAgdJ1pqQhzTJt58TM0iHVgYQF2DMH/7Y35QWCIGSXi
	 EXbu7CKy+myU3bIjY4Bo5qTZHmFo3V1EOUvR9WLZe3Sw52mLTw9j6gLQabShbT3PY4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
	b=u8CFa37+lrwy9Z3RAkHt0bhcMmwe7a4OvhKFLhAzauxsc3Fg6zO/hZ7BSCbzKYewz07P
	 etLgUgYplSB7T1Kkbir0InRvZIYeyUPY1e4zIP9/57jQA29AOPpEYom6OyRjXT/++Evj1
	 IPYvDtr1MrMa7tzQH5B2f2GWyKgBIBmBtRZfQN6e46KXe5OTO0DuH1EgB56yuuSaygp3L
	 symLV4KxBhv2pWWaXurQSHrPd3JqPO7Ri4FCKCzGmwhwS2hYFq20KhGYzVuFS6k8yA+cs
	 dLIzwRAZDpIX9hjncefh0BSddQ/bmd3WKr2PiM2wFfPKaUeAiB11B2Ywz01MXlqgPiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YtWrPFJc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36219606A329
	for <ceph-devel@vger.kernel.org>; Fri, 11 Dec 2026 06:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36219606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YtWrPFJc
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso671035a12.1
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 22:52:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796971974; cv=none;
        d=google.com; s=arc-20260327;
        b=nKFRe5EE0MPMe/GRX/JdECLZvPQDD+K+izwTkUyCe6byxbXzo7kgpxpmXzblT6zkOy
         enPhbAZNs8i4XEfn1PDDd499rPrZAEAOMleSbJBaLi+BEBijsk70IVDXNSTqJ/+XaxHa
         LBeO62zZyhVXAoS32QsjPHA3Z7z6n8w+QdLpgAs0pWfMjbAoFU/KBF7UfMZRiVU3T5AL
         QBMeZ2TMRM/JW+1TcjWw3McUrkPBG7JylDeUw9zQqTdEMbRMkByF/eNMjbsdTjQUUocr
         drLxN9SbPB9DgUgzk9cBP2pvyz34sMvQSUPx9M9KO2ZJWuAqY9O6q0pprHd/Z8EGCum+
         SV4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
        fh=JbfqsO7oepYhVwOuC8zjMX8Q7YRS9qRC/RaNTnsmkQ0=;
        b=T1Al3kyz+PPzz78KAxkqXGeMRcFXsCN7jPikfhcK7ZwUhmhhH+GaWrJxhwZ0XFUDne
         9WphnOI43c/fYepYZJxKanoC4xwevoq27eq4LerIRUW0uQwp8gNuZ9LsXmeUoT3CofbZ
         SDWuDYVdOYnUyK5c9Dw2WnwXzoA2S7PZwRn1jAoIAX6cJ/DWu8JWGim++fdpZkND9Izu
         MtTM/pPZrAG8WnhC/L6/Ai1fyOr9ZiDzfHc/88MSfsLpg4LrfFDZswkEgXv7D5nkNQGP
         9YY+8dUWx74sxZNvbwt7niHIpFOiEFiwkcgJXW7dtS7e3qGDXUoTJsod0FAS3Ie3TQQr
         ZsPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796971974; x=1797576774; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
        b=YtWrPFJcYmxhWorgyUmGAvxV346fu5fA+/22MJebudpFPJevrRAfT39r0EopSfLdg/
         LI4eMNpT/2Gpl2yN6P9OQJt83ohhMzGIRjGJa1DXjXrf+Qt20cNmjo50TfhrkMDh/cRD
         8nIIMvkrV2yi2DLPKgFMEQVhBBG89w8iirRQFXeK7rdnoYBs/Oas8c7uf0teLxBLwir0
         XuO4rOQVpYMboj+upEDmMfTBRbgeGZRq3QTucm/molaUEa2J18iYSQwRvMLJ10QejNg8
         Z+dmMuvEnkcz6+caBynAifZiPL9lt7Kc/XoDXUdvJ4evy78Bt/Ii/piJ7aoCEKnnb6t4
         l3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971974; x=1797576774;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Fwrc5bR4RAwtiGYxjMXJr0pyBZlhw6QNKj75LNMp0g=;
        b=jzGAyPnYH+48a1bUb0zslaxzPPM6rWduddu06NFY4xzguahsif5qnCktnNe5yAtpWN
         hId1+K5DdatBSiFHQzitOn0kEaurWAKGz9w3dVhP1/jYh1RUD//N7XmJVvGpptNdnXV7
         S2fhAG3EiWd+m8z061kLlOWnyKURaSsaJ89OES+uh7nJcr1hxzAmY0FIkYjvdcTYkXzg
         5STISj5b1BZl88Rmlrhy6a2KvFW8sv6jIo6FoKkGlnUjcGMu4t/OpPrhe7zWEDs6MOqy
         aTucoG2i/XtYOADTd1PwyafblSKL5Fsj4TfZEDeN0IBLVDs8/n8CeUdLxXYgircHczKG
         hOmQ==
X-Forwarded-Encrypted: i=1; AL+hErF6VE/gB/2XhK8/VfjFPnZZRlV7jpKAjhLVD57XF5jV5bHSAp1MkC9u5PjnDDWTSKNWzWOJG4l/KIy3@vger.kernel.org
X-Gm-Message-State: AB4q+uFH8Y4yPDefneEd7a7QLkSDm3u2/XrdmJFIeJkOwF5IStS09juQ
	Oj6X6Mz6Zv2mdI8TE+7E9sebUdruShZeocYo4awiHSmbj8l2ZHxVin/sgUSPddcmvwEluvNm/vv
	8mEW/Qz81V2/rPvmExGc3yyX4G6HCgtqP42wW63XmTg==
X-Gm-Gg: AZFdTZclP3eZFf01qvvq58tWRR0SyOBbAthegeytrJ6DQeCpogdhfGQdPAztfJGrdmN
	BmRgB+kWHRLX50Kwf0/uiaqI6yjW38t3Y/UdoBFqDCH44O2K1vlMsuc8W0wbadyqfcde0SyxXig
	IzS1MZmeXDKcPSHL5vq7WSEJVxjCnpmHf/BJh+9GTB/hunHgx3gC3LnqPGIW65it949tQeuq5mw
	pWou+YryXph/9cJaY53+HToR6QSxYI+YK70uMijts+8+Fgo+IpjrpZ4PT4Cc3vLU0MQdfyDWGvS
	XqU4gAsjQ56+bJVomY5Uw51gL/ztEjCA9d9dPhlVjjCizGpVcgflePyzFYQLu70mvAud2irb+84
	R52AQVCnxfpuQXgFbQjVt0ZMiBl0jtJnuReWhqJGznSEhK199YXReKBx7j7qU0eEwRz1VYA3CQa
	GbHilrUgyBc4MAOb/8fCVPPZVxkFc=
X-Received: by 2002:a05:6402:1f14:b0:6c0:8c15:2fba with SMTP id
 4fb4d7f45d1cf-6c16bc13cdfmr942822a12.24.1796971974281; Thu, 10 Dec 2026
 22:52:54 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-ceph-append-excl-v3-0-68fdbef33f32@clyso.com> <20261209135122.2663178-1-amarkuze@redhat.com>
In-Reply-To: <20261209135122.2663178-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 07:52:42 +0100
X-Gm-Features: Aa3M54ph2RZqx9jCCsmfVpy9ayB4HrQy47WtzMiixt2q7EFFQNVhIYxE5w4dza4
Message-ID: <CAOJNxRLhFz+7KV9r=4iD8BTTmaHAOgP7eh00-E7Nesoqwcd1EQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ceph: serialize O_APPEND writes across clients
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Anthony D'Atri" <anthony.datri@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, you are right.  Reproduced on a vstart cluster (two kernel
mounts, KASAN + lockdep) and fixed in v4.

> Please order embedded releases that acknowledge Fw behind the matching
> size-bearing flush on the same MDS connection. If that ordering isn't
> established, leave Fw unacknowledged in the request.

With a test hook holding back a flush that carries dirty Fw, an unlink
of a hard link of the file from the same client sent a release with
pAsxXsxFcb, and the MDS finished its excl->xsyn gather on size 4096,
2 ms before the flush with size 8192 arrived.

v4 leaves the caps unacknowledged, for every cap an unsent message
gives up, not only Fw (Fx has no dirty bit, and was acked early the
same way): ceph_encode_inode_release() keeps reporting them until that
message is sent.  With the same hook the release now carries
pAsxLsXsxFsxcrwb and the gather finishes after the flush, on size 8192.
A release that arrives late is masked by the caps the MDS has issued,
so reporting too much is harmless.

Concurrent O_DIRECT appenders on two mounts lost no record with v4.

Thanks,
Xiubo

On Wed, 9 Dec 2026 at 14:51, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> The ticket in patch 2 orders __send_cap(), but not releases embedded in
> MDS requests. ceph_encode_inode_release() copies the whole implemented
> mask even when the request drops an unrelated cap. If __prep_cap() has
> cleared Fw and the size-bearing flush hasn't been queued yet, the
> embedded release can reach the MDS first. The MDS can then grant the
> next writer Fx with the old EOF, and that append can overwrite the
> previous one.
>
> Please order embedded releases that acknowledge Fw behind the matching
> size-bearing flush on the same MDS connection. If that ordering isn't
> established, leave Fw unacknowledged in the request.
>
> Thanks,
> Alex
