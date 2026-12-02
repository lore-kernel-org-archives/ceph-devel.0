Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796216073;
	b=270RY2cVQUc8FqZI4PUFsw+VXO2ifupMGRiZK8X/JvXZfxYELq16+IxUYUYoYG9rYhtE
	 f+9hauNuusqIjrdqgg8zOlmBxUZB9ls/C+15oPs2Ysf+tplJ/wgFN3gIzxclbu7mMQuM4
	 SCrbBFQi4xHK4JIM7Q0UxQE5Cs8Y/MgDJqQaid9KpCURGvS8iOZcFj0uZ9qiYadG5Ji6t
	 oTB9o04e5i/PKpkPYBN99PqeoKRXUR5ORoO3KhBGEJqB3XtmI31DuteAhrqIKK+HUutiZ
	 SibNQa8HA+COMjOYveP/nWH2TcegeUWFGqf6+k0T/3v986a9GtbXpuXpuJ3RKX00Lgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
	b=TFJdCuHp0u7P37nl1ARbHYaROuSmS910dvZSrdC4xmj7fFUZBvVT/5vkkQZDGVjaLIOW
	 RRhyXPRKCEwUGJq/kVvfHad+8j71QphJBk7dVLhE8U3ByKVoJO2BNcG/ahzkFrvMhehOf
	 0vEb1NhO9JrL4kDN9jxH3FME+D6YLAVbK41ONTkCCIrOwOenM0r3lJORAD+cLmYsBsRcS
	 UP7COoBbOL8uR7oCAy2Ks4W1HBKXbhXQSlpUdRClammvuIan5ll7iaBrZ+xIsMBGN7tk1
	 IoW/scpaphJo9bhsm/bv4059pOt0tQp79rbMcMLd8K8F5NfytwYT+6hSBDqMMR9JkwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FYQLU9XL;
	arc=fail smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65530606A32D
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 12:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65530606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FYQLU9XL
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2213559466b.3
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 04:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216070; cv=none;
        d=google.com; s=arc-20260327;
        b=piLfSVIG3R62aODI651wHPFDmtWWx0Lv9J2w/UpfdOmXF2zGqBVgV6maypNb/KGatX
         /c+VzBEz2YIYdbyhFS6AyIg+hjla9+7ymZgAjBjD49BJMVHBSUZ48t+v97SzxJonOXVN
         l0Wgj4OczKJ9jh08jC4/cJr622UPLcZo7dgHiLcyf+6ekxm0+a4MTuhNVb8lUnmHkSlU
         zn2xY8ZuEBKKqHlDL2wdZpzbhpHlre8LPnHc2/1fHN+vH9qb3p3R3FFRDNeNNqUPgcs8
         FBifdSsUpoQB/YauSnJIeJObPb4Q6GoZL/H0al3MWZ7gJds65EzEva71HgwlNJN7uQGZ
         d8LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
        fh=aw19wp/1lsbuI9oGxlG5U8gPBkN05E28D9TdGWbo+nM=;
        b=GED2TyCLmK/aRlX3v6X2fqppMZ8GFqyqqm+JZCEQjgBy6eNGdLichltXQpZKWMxyNu
         NE+s2XiUlGkvxR+Z9KwzTIrvPARtFsnIOP1CRtHArdlV1BRy0su94R5UBE92zEEavTY2
         oFnyzPFyKyL/vZfPg07RxxGHT1dkYAWiNoPqebubWZtVNzfsY+W1Y+DKJH2VWT/ScVtp
         AfhDUpMSs+pAFs4XBW2Z+XNoaMeHFwjS/qk9vqmmXU8QPg6mnLmIGK6g+Jbk7qH8KqL2
         J+JMe04ajkTaVICQorHyyTU6i/bIut0v1wg4GbGMidHlclDTn+RAFfGYM+hD+wJE1XnX
         q3gA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796216070; x=1796820870; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
        b=FYQLU9XLXmu5fx7g4GlYTmp9SeXgOwzJlmJ01W/UfS4KgqGhH+vRy275wIpg8blXnz
         8ypJGBfIwZfV24q/Sm+Fge65w+0QG7WLkvlIYQc86v4jibqFHTrvN01giXSXDFMf66nW
         UHt090W2QO1ZFQBrZBUpxaABHOBwE/FvCFUCtutsnQx54J8rU8X3j2cEkwxDB421dL2B
         jtM7GIwJwtRmUqtAItB3z+mEa+vAxfoETTpNkFo25R27D34kcBHSvq11mnAPI/T4ULO1
         T/nf+gNGLhNtWNwY1bWpDiYC2zgbbSCk+s+fSBNIkUHJ1LetXmJS+TfrGOfTlf2WGpTr
         CtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216070; x=1796820870;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2pedkmjzf1fel/TK22i7rf3qCZVfd2GFfWR3BBAof2M=;
        b=uUxUw5ZZC0SSX3vaYm00ZSg+/hyV79cQ9YuDc2ZIc3r4PkrNi8jpwqnGcEOSBQRMHv
         8r4ScSphhQ8SGwKKbSaowQYezXIBp8zb80l9mbzBuKEHjE2tM0Di8s6JfFCSvbD98B0G
         ULey42LpNjILn6qkC/sRTzFWg7VK62fL1rmsnC2qKBPGdzTd26+8HnjSNMqf54jRDNXN
         zRh42Cq/d8WZRzDLJ9J9pNk9Mi4snvMEAnBSgDx+3UuXXHhT6N4iqz3u7yhF6UoXZQ+F
         Y5KwpM4asw7hUlG67DnVKEs6jbymSMMoLKXagiJPx2K0/FC3tlHuQdCX/I4CaYZxVqpB
         o3nA==
X-Forwarded-Encrypted: i=1; AL+hErHo2tgBRv5SjnGqoBNG29qv7iLXN52DuHlCJSoMxzw8pOZqpDo8MYwbumnQ95sjoJE0p4ko6TPr00GW@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vkxw3EUCWy/adq3zJwbWDGsJ3Ws3kaX3qd5ONh56+FWEsHBvD
	ajUsbTTuNbDdtyBhXZuM3UDllgNYTqLxrL37XSFMFPn1kP8p/Dq+5HXK/FebdFFxQeFb0qdG4Ux
	AmloJJ5jRHur2vhHjfYmMPxiUXTZ4jpHMHJBJYtp9Eg==
X-Gm-Gg: AZFdTZcMah3CaAFQH2LHdXdDRRG/j9RPVEr6lLogsrotdD+WLBEzK8nLfICX6D214QE
	z5dUWvEtpSZxOGr00Ld7FiAPnkKsxS9Jao3ug6VzzEl9hGUkNwcki7gvyTMWQU6HEM6rEZQU6DD
	WQ56J9LFfpZZK08h6eVgSvpRA6TSkSoiOquanOxu1TEVF2dm39yHtFBil74o/nJV8FMT0l8g44s
	IKa7FxeQwllawsJZ9U8QymX9RwcG6n9B/gVJYEEQEmGB73jNfgHhO4tw+xtHYdJyV5v01CcZcYn
	/n3x5tFIeixE9aHn3S1ZF+i+ztshm8RynJjvsdAiwp66vmo0lPbmjee8FD4G0C/KqAFrRYMHviT
	1OiykVXUMKwaewFESBmADn1hJ4xnYVDW0fDLHNxn0NWF3Ic0/RgDHZd8rRDLNlxpyHuVFhqC1fp
	U3JGXg2BgXAXvIdYEOn0A3VqH95/Y=
X-Received: by 2002:a17:906:bccf:b0:c4d:2888:f373 with SMTP id
 a640c23a62f3a-c513aac3edfmr2518483566b.41.1796216070377; Wed, 02 Dec 2026
 04:54:30 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ceph-append-excl-v2-0-e8707d123d77@clyso.com> <20261130165433.97991-1-amarkuze@redhat.com>
In-Reply-To: <20261130165433.97991-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 2 Dec 2026 14:54:18 +0200
X-Gm-Features: Aa3M54ptQUG7o0yD3ttP6T3wTGNlQ3aV3bzVj50b2BIZ99vd04fEG0o1G2OkZ5Y
Message-ID: <CAOJNxRJ7naTmG7v+2ZKtNzR_Vwzbf13o-C_U4hdx_7s_jg7ahQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ceph: serialize O_APPEND writes across clients
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Anthony D'Atri" <anthony.datri@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the careful review.  I could reproduce all three on a vstart
cluster with the MDS side, two kernel mounts (KASAN + lockdep), and
they are fixed in v3:

> In patch 1, if allocation of a size-bearing cap flush fails,
> __send_cap() advances the ticket without queuing the update. A later
> cap release can then reach the MDS before the size update, so the
> next appender can get the old EOF. Please keep the release behind the
> size update on allocation failure too.

Right.  With a test hook that fails the allocation of every third
flush message, v2 lost 4 records after 5 dropped flushes.  v3 allocates
a message that flushes dirty caps with __GFP_NOFAIL, so the flush can
no longer be dropped and the later messages stay behind it (the same
hook then only delays the allocation by 20 ms: 136 delayed flushes, no
record lost).

> In patch 2, if the MDS revokes Fx before the waiting appender takes
> its references, try_flush_caps() and flush replay can acknowledge the
> revoke even though ceph_check_caps() would preserve the reserved turn.
> The appender then has to request another turn. Please make both flush
> paths honor the reservation while still allowing the appender to yield.

Right.  It needs dirty caps while the turn is reserved, which an mmap
writer on the same client gives (page_mkwrite does not take the inode
lock that the waiting O_APPEND write holds); with an fsync loop next to
it v2 lost the turn on the flush path in every run.  v3 adds the
reserved turn caps to "used" in __prep_cap(), so every caller,
ceph_check_caps(), try_flush_caps() and __kick_flushing_caps(), keeps
them; __ceph_append_turn_caps() returns nothing once the write gave the
turn up, so it can still yield.

> Requiring Fx can also make the appender wait when Fw is already
> available. If EOF advances during that wait, the write can exceed
> RLIMIT_FSIZE because the VFS check used the old offset. The old EOF
> adjustment had the same omission. Please enforce the VFS write limits
> against the final append position and count before submitting the write.

Right.  With a 4 MiB RLIMIT_FSIZE and the other client appending 1 MiB
chunks across it, v2 let 3 of 582 writes end about 1 MiB past the
limit.  v3 calls generic_write_check_limits() for the adjusted
position and count (SIGXFSZ and -EFBIG, or a shorter write), so none
did in 596.

The mmap test also turned up an older problem, which v3 fixes in a new
first patch: ceph_filemap_fault() faults pages in also with Fr only,
and ceph_init_request() lets its read-around through because it has an
rw context, so the neighbouring folios end up in the page cache without
Fc.  No Fc revoke ever drops them, and once the client gets Fc and Fb
again a buffered write writes such a stale folio back over the other
client's data.  With the turns of this series that happens on every
turn change (62-88 of 1200 records zeroed with an mmap writer, v2 as
well), and none with MADV_RANDOM on the mapping, nor in 3 runs with
well), and none with MADV_RANDOM on the mapping, nor in 3 runs with
v3.

Thanks,
Xiubo

On Mon, 30 Nov 2026 at 17:54, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Thanks for adding the fallback when the auth MDS doesn't support
> APPEND_EXCL.
>
> In patch 1, if allocation of a size-bearing cap flush fails,
> __send_cap() advances the ticket without queuing the update. A later
> cap release can then reach the MDS before the size update, so the
> next appender can get the old EOF. Please keep the release behind the
> size update on allocation failure too.
>
> In patch 2, if the MDS revokes Fx before the waiting appender takes
> its references, try_flush_caps() and flush replay can acknowledge the
> revoke even though ceph_check_caps() would preserve the reserved turn.
> The appender then has to request another turn. Please make both flush
> paths honor the reservation while still allowing the appender to yield.
>
> Requiring Fx can also make the appender wait when Fw is already
> available. If EOF advances during that wait, the write can exceed
> RLIMIT_FSIZE because the VFS check used the old offset. The old EOF
> adjustment had the same omission. Please enforce the VFS write limits
> against the final append position and count before submitting the write.
>
> Thanks,
> Alex
