Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515450;
	b=doX9WnrHgyook1QvaV7P5wk52SauA3Hat8mePF+IKaDaM/iV5K33mxX7aZohAeF0ZNk4
	 w91QQERSBBiE27xSPz5H23Ths5kb/se0MtJGZNAMs3gd8lr/CNAFlJbhsmtJVhXDVY58H
	 DUbF1xGRtkwvxeNrYAKhUJ0GHOGhKtgPR1bhzLfGz1fft0OVs/18iex3bANF7i8UyTY1N
	 WIYh9bvu2YSaOWgmlNhe7uhw0ZELzz2Kw1vVR1Zq7DeAdJmHdNnCx4Ckw8O2MDuYgbXJ6
	 CkRD+uuyP+fOmtt5ygv50QC5qMUEGhPiNQzMEUnfobhYC+sFhRT/X0u3PFOxXq/71NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
	b=4nqpv3bhAa7VG3f8Xh811+Vv4uN09FOF0n1/xyNvU2CMont6AiGCLluKjaJb0CLyGW6P
	 Z5wcgwoARo1hkOitjoO3R2OOuFXz0V1s+L9KIJ9ki9pj9J9+Gnr0DlAu5pfs26l4FluFI
	 XsrhL5b2V8GV3EmRVNDcN4vl4vPa930SzSu63x4rAXtKo1HtX1SqNRtv3/cV8PJC8k9I3
	 Y+eWpZ36IotcYWAqtrKxAQjyPtYsUD0Z/9hFHhQ90LqcfXVIvAXS3msDV1iGwUYRGfr9N
	 ZoBzLs/w1SG38Lvj/fhZywGBeCjKA0Bes44oT+NMyIu9t/iah3Z5uwN4RBrj8k5MJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Us/aBOIQ";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EAF606A330
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 03:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EAF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Us/aBOIQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so2529792f8f.1
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 19:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798515447; x=1799120247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
        b=Us/aBOIQAVo1h6d01/uD4OjtchJDTdFBuAzzkc94GoAQzaZT40L5Tcpjktc0wJ8wMs
         pY7AMaE+5vYmMm2vbFeKUhYvMQX2CMbT/dhvUqJTmfSSrPcnX8CQZyBpuAu/iUr2HuQB
         FIkUh2VxYpjxBeFI2xMideU059jlVdkbRYnLXIH+ZSIXQd+JyoSGYPFeBsbkUw7C1Bbx
         LSh4yaGFshWE79ILmOIzZaeU24dqNtH/6S2WcauKwCq7qESpE51VOfkS16dAPNhAk083
         NAeqZnE1KguJQ5LaSH6rZsgu1O4ExTsTlOqYU6517mNc7KdzEE5STL20MnUFuqFBQrBM
         QNjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515447; x=1799120247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
        b=Z7ak31Syz0Y2+LBCAv8TpZ6ofxhSonVrZlsgSnC9yDVEFljz7lCczplVxSHNpjIJQb
         wuobTqV8CsqUBOv6Vr5K7TIqYfNnlfOEm1kN1/NKtVC6eNoTeJ88/p1EZc/xs+2k0bmY
         KbiMboKbbWPNffj7LJmQOgZpKrXETEQ04efakAfagGD7qm1YMB8lh10Q6N6j0A3f7Xs+
         BxgQ+QRYcEb6sL2Z+WBgHZGGiNqWuLvN9vBby0sHI+yM6lo0UT6MbWsFysDcRjToh+iP
         qPs3f8a9dNKRKAK6ZX6URAy7iBAPH0h3ilC8GA3vA6ZZeefsba37SzuQboVH1xG05t6+
         DGrA==
X-Forwarded-Encrypted: i=1; AL+hErHwpbQd1HHbEHbxsOiN11t8JkzhCjfCSCXrKBw40zc9Ec0QKLgjus/3fOuB4MI1HADMaPYMzpga7jpK@vger.kernel.org
X-Gm-Message-State: AB4q+uFK++YBjV5NipzvnKqFnrRkO8d1NRJmuu96kOLTIXDtZiQSWcRP
	gyix/FrzYoCqJwemKE2e4BLq+mrNygYNUsavX/znPmFAOQZRik8NQG3nuq58KAymFgM=
X-Gm-Gg: AZFdTZeNgYdA1OcOdWtjU2nkb/jsLShQvA+7p/FtLGtwABvCrg/Kz3Oi7ChM6uReUll
	fCwchwMBGVNm0sopbqzrxXOHTvfCPbZ+i+WqevbNwakj6UrLkHTkHrsDFomL0R+0e4jPjdWDB2/
	e5CNberFB0K7D5Z7glHBTy+IgAttyZf1PPccqG78lpPSMh/mX3goE7reywKzYCtbSiGQNyUW6x1
	Eg/zIRgcsDTj/aAKCT5+WQl7PoU31SukNubFeufwD9YAOw41E1I+KCeXH8o64sJSOrkaz1J8BAe
	sfQ0i82y/oXDj93duSqt8cL56zma6ELzVVud2O/Fj2fPDKVf946jBpZ3bJX/v6OJxSKqdjmnxMB
	Vaxvf8ZsMcLqk2az8mED8l7a0LqI1m5QvIB5RMwT0trIYMy71QtAVBWT8YZim4VuSq8upQV0LOZ
	eihVNi1RRsHYf8918BBQc3Y9H+FVyaBRjlJtMEgEb7GO2rhVm8ECrImdS6F0qyBN7yp2cqhF5Y9
	E34P7RbZrWRETeQW1oisePiMKGyJjUYVxm2F4MULv4GV9T2ib7qtm9jDBG2a6ckP9Uen+c89q6d
	xoTKfQuDqgfROS0+TgNuD1dwZjQfFxm3zuuegzjQX5p4pRMbfid8UtU47IjR8zlSGm7sEQreTT5
	QzcsL4ukjcj/MvN7l1MivgCQ8qge6SdWIJFz0kt90mJOouImup5K5JK2reGA2a6lbr5ukhLMEqi
	YHUVKf81tZr3Jx87FAPB8TCT4Hxw==
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bdcf895613mr348944635e9.6.1798515446484;
        Mon, 28 Dec 2026 19:37:26 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm26006473a91.4.2026.12.28.19.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:37:25 -0800 (PST)
Message-ID: <725dfa82-f30b-49b6-8d70-ba368f8d1d8e@clyso.com>
Date: Tue, 29 Dec 2026 04:37:20 +0100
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
Subject: Re: [PATCH v2] ceph: fix early return in queue_realm_cap_snaps() if
 capsnap alloc fails
To: Junwoong Doh <jdoh.kernel@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Dec 25, 2026 at 11:47:06PM +0900, Junwoong Doh wrote:
 > Fix it by retaking the spinlock and continuing the loop instead of
 > returning. The reference is then dropped on the next iteration or after the
 > loop as usual, and only the inode with allocation failure is skipped, as
 > before the commit.

Hi Junwoong,

This version looks good to me.

I tested it on top of the testing branch with a KASAN + lockdep kernel,
making the ceph_cap_snap allocations fail with failslab. The test leaves
six files dirty with 'A', takes a snapshot and then overwrites them
with 'B'.

With one failed allocation at the start of the list, all six files read
'B' in the snapshot without the patch, and umount then hits "Busy inodes
after unmount" and the BUG in generic_shutdown_super(). With the patch
only the inode whose allocation failed is affected and umount is clean.

It is also clean when the allocation fails in the middle of the list,
at its end, or for every inode, when the iput() in or after the loop
drops the last reference, and in a snapshot create/delete stress with
30% of the allocations failing.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
