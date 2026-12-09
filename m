Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796775837;
	b=jW5KE3NMHCJXd5gKEVcaNVthdJqC16vjLFQGnrbBgSSICMQ0TEdSvbwBCOsesYY264rL
	 nX+GWroap77K+XbCJf5icSovaJ8aAr9qqMzl8Ljnuj6Iq0y3IjhAjpHF8Jh3MaVt6Re9z
	 nZKr/SX7HWO8bjYXT92/6zQvtJo4+2s87VOpka+qtM5D69KU2ZkJZqD2lV6fJtpkiuND4
	 zwkvIpslPq4xhHgYXoBpHQA/xktOdO5O/elpUHf1wOvPZn7uKwYsb4uOZeRchEBWX/W1S
	 +HhX9u71n0lYkH6HVVfcdt6x9VN8Is8ZKYBN0Axzqxe5sTbVRlkwc1rnJubBB+2Tpfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
	b=CKEiisT+3UXSgwLC40bRcVPnAKMmhOEDz+Uriaoj9B2v07iBUf90NA5JV6u4XJInRxIw
	 zbl98o+sykBtsxGnsIJM4a4SpIDlarcU8xpeGIyrXiogROvRgdB0u8VulhR7jg6s5eHzl
	 JYAUgrO7HywE46P+U5gk3DVOG97BCeohzEV2yZYB1L+3uVCzivGgUoLvZFddrqEJoSf0N
	 57FzIXOE1OYDjNH2+cHeGke59rooz/+d1vovX4EJeXO2fkpUesU5MfYbLxDZfin0R+M7U
	 T0PEB8K7YdOVjheHRoMzrbg7PfLMvkhbxrc2Vb4eFf8+J/PXo859UJt51eOHxKQ1YnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kIVGyFAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36F1606A330
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36F1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kIVGyFAB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55725f83eeso39091666b.0
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796775835; cv=none;
        d=google.com; s=arc-20260327;
        b=D2kQyDCwMcazjbpWskwzePP8xRK/rJC2/GchBaF5NyzlEWCqD5laCV3o9QLv+1XmRa
         BeqCJCmiFAMfaNZpYfAm9my4Aj8gZgtw5f9E0nQfuDQ0wpiuKba50gnZGx3/KOBykVoq
         9JnI0meagCwzx4DxxNUc/jjirwQBv7Vy/y9p/pc4Qx5GOPB3qBlXQxibRizioshZ3VtW
         4HzhU0gJ1wA5MKk8vohwbFAvHB/psGynMB3D0kN4/oZyHuOC9Pt+4QCQektcjTVdZSYB
         1Nt9zjeUbG65+5AGsqW3hfyKbDyQigRHkHFNDF3zP32jmxgR4BVV3djtFBs8h8JqbrAU
         Z6EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        fh=gp1uBltybOFn0Sus+qmZwITCkYhTJgK17zXufTGzCg8=;
        b=P8Avz2g2choS9XNKg6DpIKROxGnquHBRYpbvA2K7YCQbrs7p81F99Ads7xQsNkqNAA
         bnn5+jvtvKqlHYR80AdB5a2MRio8+UQVRqX6VOP93J8CT59YmLY4AS8f/1vhOt4hPIyT
         XFt9ib3kXBrz3jTb51UTeP+RSreRZT2I/H8EhFXRR4j9lh4Gbkr7Uh84qu3Tf9/PMa5d
         kBA1VFFjDeLSs2B5TruuItYCrMlO+dsBg7myTHgoiRDvQEz9pf5LbWGA/p61HE7yn1sj
         5gV8my4smFP4gfb4BtYOc3WmFFOzoCeGRmLNQFzB5AbMS+5i7e64hat9YcqvFEF2pig7
         GXdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796775835; x=1797380635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        b=kIVGyFABrMqE9Fb6Hm9ZOe/I31yyxICP9igkF4vl7EXZjgJe/QICxWCX8/aL45QShq
         rS6GOnVFKTi79YH71rtxu3gsiELkUUb+4K9DASWfugMQ1rDihzJd8t6YTQONq7AOEACd
         EsR8/Cujf09ilAmwpnYCgusFpc9ILTxkpuZKrJK+VoVREp2X9ZBlOjDimix5BKYtcjhP
         vgdqHbZq3XtplwA8Fv+8LANkEPr65hwg7w3sJumxcS2WJjTsu3KU2R02bCEfSduElKuh
         97nRiWpBfGJFp6sZ3BgiDh5AsbKD+ba+JjEYhipsj5cc3mjoXvzr0gxYf1EmN+xg5iv3
         afVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775835; x=1797380635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        b=ICbfCPbMiefTUeQAwyeP8Gg83Y6/yIiJuYqM5pr06Y+fktz+ClaNad185arzrWaZGY
         mbPwjhDmPFJwxunlpvb/1VwkX6cwQgSgayiXh6IlYOQZ+nLbP9BvbcsAgqoez1X2cYDx
         OfEZRo7SfHW5+SoTNsV2FCOH2JAX/OiB9V+DRD9U0tTVpQGyD09+bJ7/uDands5fPcNc
         YmqPbub8+jY0TQY1QEmVwpas8J2co6Q9RX5yrhUhrRgvgMEussknDwOZMSwl0oqqyz4H
         pItidxDM44genaVeQtk0PjqMJVeZcSKlVP7oAqX5GA+CCR49wSDSU3vkcv6JrGx4SZ48
         K4rA==
X-Forwarded-Encrypted: i=1; AL+hErG/VIN+eJ3mZW7HQST6gOI1Z9FuqcZ75uAm2tVYrSv8Wx2mQln7n/YkYHQxwOH/+CmN/VwwGCWu7Kgg@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ig7KP+LjiyxH6nsYk3M+rW2S/WZDZpL1wd9rX2W5MBkoW64cV
	756Qq5NEy+WH4YeYJW25zE5dMUrMkZJOoQKoaAJg/dwdYWGeiZkRyEk4UwWO34APCE06/Y/dh1R
	Wynbdh8pCM65nPlOZnZa9oIuQgBmqo8vasUizsE//pw==
X-Gm-Gg: AZFdTZeuZ7TwI0BOeXqK82CfQKCeDbJfhP/AFisDZIJjCLcyZ0oKRA5u+jTdgngbYnI
	TCZB+7OxVEC4SBkHKdudiUTd7RfEJDLt5Wb8Z40R8F9Wla4QOf4Q2/lBFb4HJshmzbRVhW/YB4X
	q1MZFHa15mqhx6/jHs+TGxK5SC7yT95V8jpnVGNHqBAnMnh9nqMvBFJ6vawHVlNaL7KtpLg6Qvs
	AXlqs9xxrKDdAqdjGfHGplmZxLnc6FYzOJ1AHPyoIMXGpgqT0ypN6ZYhxaHAolC1pvEKADac0jg
	tfUIII732rs7O3kvqZ8zKd0CY4/SMUReyh0RA+bylXiM96YfVSG88jTPYCr/yVkv+MHVJuKoRUx
	crthOakOfjY1JyE65id2U1OXXlB/wF244SU4+UkaR/dnBq+kS5+npsyZEUmcmWF/AuHFlAEwtyO
	8d3+p6AndTWm6DiqVD4idGi/DRIfk=
X-Received: by 2002:a17:907:3f96:b0:c55:7047:b951 with SMTP id
 a640c23a62f3a-c55960f9ee3mr81253166b.27.1796775835230; Tue, 08 Dec 2026
 16:23:55 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:23:43 +0100
X-Gm-Features: Aa3M54rtk_ZSOEowwtYt__I1ca5_rb8h1vVqM0Q8xQmEP7k7UB3mUrqSMQyu9ho
Message-ID: <CAOJNxRJT-+Mh3z-Fwddi-gzM8iqZ0peZgUOdNCro=g07MbrO8g@mail.gmail.com>
Subject: Re: [PATCH 3/8] libceph: don't carry a sparse read's chunk into the
 next message on msgr1
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> Nothing clears it when the message
> is revoked or the connection faults in the middle of such a piece: the
> next sparse reply on the connection is read into it first, after the
> state has been reset and the extent array it may point into freed (by
> finish_request() or osd_fault(), or by get_reply() once "libceph: reset
> the sparse read state when a reply starts" moves the reset there).

Reproduced, and it is worse than the cover letter says.  With slow
replies on ms_mode=legacy, base + patches 5 and 6 (3 and 4 missing)
gave:

  libceph: ... data len 10080 != extent len 0
  libceph: ... failed to allocate 268435456 extents (+ a WARNING in
           the kmalloc_large path in mm/slub.c)

and 3 KASAN reports across 2 runs that are *writes* into freed memory,
of 5041, 5882 and 5912 bytes:

  BUG: KASAN: slab-use-after-free in _copy_to_iter+0x96a/0x1950
  Write of size 5041 at addr ffff88813e37cc4f by task kworker/4:1/163
  Workqueue: ceph-msgr ceph_con_workfn [libceph]
   _copy_to_iter
   skb_copy_datagram_iter
   tcp_recvmsg_locked
   tcp_recvmsg
   sock_recvmsg
   ceph_tcp_recvmsg [libceph]
   read_partial_message_chunk [libceph]
   read_partial_sparse_msg_data [libceph]
   read_partial_message [libceph]
   ceph_con_workfn [libceph]
  Allocated by:
   __kmalloc_noprof
   osd_sparse_read [libceph]
   read_partial_sparse_msg_data [libceph]
  Freed by:
   kfree
   ceph_init_sparse_read [libceph]
   ceph_con_in_msg_alloc [libceph]
   read_partial_message [libceph]

That is a half-read extent array: the stale in_sr_kvec points into the
sr_extent array that get_reply() -> ceph_init_sparse_read() freed for
the next reply, and the socket data of that reply is copied straight
into the freed slab object.  So the cover letter's "No write into freed
memory was seen" doesn't hold; with a large extent count it is a write
of several KiB of reply data into freed memory.  Could you say so in
the commit message?  It makes the stable case much stronger.

With this patch (base + patches 3, 5 and 6) none of it was seen: 4499
and 4515 reads, no invalid extent map or data length, no failed
allocation, no KASAN.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
