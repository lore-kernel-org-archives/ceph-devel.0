Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117864;
	b=XA+phVgR9tudAUeROQeIjpez38rMCZgadEdUZabaPH8/C462fqKYx4dtcJSo1s4/S6C3
	 xSCXinrAgcF8F1FEE6vEXb0hYm0ZmdOHbmUiz0Llg27cdMxD7Vi95tQSvOcYHrpqCPFMG
	 Yj+1TBD86SX5uEFYp5QOcmsA+s6kGs+1iteHzbCxIX2ca1qf9Lwz5ucpDHailTZHy7hCG
	 abSfjHzn4/SadcGIMSd3TiaKIPRDD+nvbx5pw13cUL2TKOBtg40K9IMNpFI5XiJUdos20
	 +Qc8u38NYANMN+aJLwo47T7HJuRqr7eRGIMe0hXlMmlHYtzgGyVM7nv87a1JauE+fRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
	b=1F6uwMRmIHoOD8XZCGOt3/mCOeIrPHMY4E8q51looa9mSCg6DhQlAR+xWb+3j80JQXK+
	 iefy3bEZI7qMCig77vFEuyKBEYrV801mhgUZEF7a7tlf6N83V2EigO7o8fN3RRZbJSk9J
	 5gEVzSmYQscRyakezmGuATG+vyaKayH3Wk9BPQWyk+OFuscxg7jcnx4zu/XbuekqLqaGJ
	 lblGb7zCm4HRCPz4KTAlsRnaS/hMsDEMOok7TdTxokUdTdT1nEdKgAJwtgIH7kajxxKWv
	 wZ4kamW8Lw1OfU+klnuJWdEJ+7ztkLe/Gfy6m5h3kWvk9jwvJQrn+JiZETUBh+EchUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wr+dwuh4;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39562606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39562606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wr+dwuh4
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552e47aa3so388212466b.3
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117862; x=1798722662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
        b=Wr+dwuh44ZXW1iyrbx4nA5jd4pHFY5AiAyyi4pg7mgfYwj31a2Ea9XOapSbtzAMdAP
         oWU8sAgeNhl+3PzONaOX9UvnkCZGNfZbr5hBc7b8nOdK+GLH05pUEbJOqjHDVQnyJsH/
         7u5NniRfYoLCVy1Z+HwrerM+au/HpUNz/RthQMvVUv1yF0SQKLygE72g900tLaKRy22h
         /yt+TZAnLadqzZzjDnmAQz+0W9M9gI3sbHmclgnmk8mdIU8zGZjvqT4cEhLbGCJLW54O
         7bOdl9QXU7WC4kN9W2t86Vzx9QZj6w+NZ8NQHdUkc4nUHcX23isBL1+90fcIsQp86T2N
         mlQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117862; x=1798722662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
        b=F5PIw9W2L1eY4KnkbXecWoMQ86AnFplirXixqNQyNPk7Jw5+6zdlt72r8wu7YqWTtp
         c0b9ngDP+BufrrAfO29X2jvQpn8Ets89EbepH1UMCRI6ftfJtlr6WFS2sEuSqppJFOIU
         B8nPI8bLIfg8/u0Qko6m+ILBk6qfWotZjWbJiJ1gWPrmuvuIBQRkoUjmmZE6dWYci/Yq
         jZSq86MauHCp1YbvyS8PbMTMt+S99tXKE7s0lq8kHqvy4ai23sqdlfYfDXc8TahwraCQ
         walzGZwGGc+bUI5L2Rg/7YrZIoS/Bc9Vy/aij7Olv/5QVtdcjmAr3UrV6K5JV3/V/S5w
         mTLA==
X-Forwarded-Encrypted: i=1; AL+hErFliok18BHZsK3Bpd6Ny9hhF5PBFSun5N2sQHwDm1YSHGFEdYh2M0R3c2pJMFIyevECG+I8gGaTJ4Sr@vger.kernel.org
X-Gm-Message-State: AB4q+uHHXNjcxufr3agz8ByXStqVDOxLYXLAAT2CiFwUTJKchB3/K4gz
	hyLEXKoiabuRtymmlvoDzdbbbvGQG2txOjVqEFiuuEP/V0FcU3c9mVO5AYMYO84qak5u4wSMXMy
	aOLMWvvc=
X-Gm-Gg: AZFdTZfRLN9zex6DaDJyqFNCO8k+uP9vvLnV2aADLzHmP3bb+ypACz4mPGJw0dii//Q
	/KM4IJHNcfMzD7q3pprDjjuQgn35GYLL+3917P2pxQbZzUu8cbjitXHesrJ5GZdfGo30rBWdCZj
	KxOKQMUazEc/pTBRMAKCEp6YZAchQNd3SZby3sbTwXbmhtH09JPD7OE1AJ68S7piiPVtc9W2bwR
	TvMV0zhMTS2NxaxZ66lRVqS1cv/ZbBkMw4saofU0mjYks41apGTWtUxSYGApan58tG5ARRFmKpF
	7qaaU0oWE6O+A+TbY/v3QKqIGHM/6s58KKuccYbK4ckxMWQu6RckZxlQfcWiMMNHGd7xBbD09jS
	R+okVrZcrN2KZodAKRQN2s69SZlJ0e3xGtuWcL/yU5ic2XmoyBDy/wBHi8Jem66wO3EuNthYUvd
	agpT/yK63IF7er8139vhhCLETV6Hjpg5oHKsTOvHzQIH6jNmaIJw91TWGtgh31wW8VNam9EaglA
	JVp7im958ACi13nErHGbyqZrXLyiebAQmlBPzoFrcGb/SLXwbB2A//SqzPm2nHqM7oa/8Tyl652
	LyUUmbIcb3TVfwrQilHiy+koeblW82OJmOZswv/HmUY8RK3vj99uYsUQClwg5KVST9oftjwnu4E
	G/462jrKrF89JKp2+9ecRnVxH0WReK02M3RXBm72latyTtLFDErMR8oGUyPD2scDZ9ZJyEcMgaL
	TIdauIj7RlCRSrIQKrOrx8Ow7Ocnc6
X-Received: by 2002:a17:907:3f0a:b0:c56:79cf:1b13 with SMTP id a640c23a62f3a-c59ea801fcfmr585992966b.14.1798117861548;
        Thu, 24 Dec 2026 05:11:01 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm13141531b3a.0.2026.12.24.05.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:11:00 -0800 (PST)
Message-ID: <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Date: Thu, 24 Dec 2026 14:10:53 +0100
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
Subject: Re: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
To: Junwoong Doh <jdoh.kernel@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 7:27 AM, Junwoong Doh wrote:
> queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
> to each inode with igrab(). That reference is kept in lastinode and dropped
> only on the next iteration or after the loop. However, if the capsnap
> allocation fails, the function returns from inside the loop without
> dropping it, so the inode stays pinned and can never be evicted.
> 
> Fix this by adding iput(lastinode) to the early return path taken when the
> capsnap allocation fails.
> 
> Cc: stable@vger.kernel.org
> Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
> Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
> ---
>   fs/ceph/snap.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968ab6a1f..177efb218075 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
>   				pr_err_client(cl,
>   					"ENOMEM allocating ceph_cap_snap on %p\n",
>   					inode);
> +				iput(lastinode);
>   				return;
>   			}
>   		}

Hi Junwoong,

The fix is correct. I tested it with an injected capsnap allocation
failure on a KASAN + lockdep kernel. Without the patch, umount reports
"Busy inodes after unmount" and then hits the BUG in
generic_shutdown_super(). With the patch, umount is clean, including the
case where this iput() drops the last reference.

The same return has a second problem from 1ab36c9dfa01. It skips all
the remaining inodes in the realm, not only the one that failed, so the
snapshot gets their post-snapshot data. I wrote 'A' to six files and
left them dirty, took a snapshot, then overwrote the files with 'B'.
When the first allocation failed, all six files read 'B' in the
snapshot.

Continuing the loop fixes both problems and restores the behaviour
before 1ab36c9dfa01, where only the failed inode is affected (1/6 in
the same test):

			if (!capsnap) {
				pr_err_client(cl,
					"ENOMEM allocating ceph_cap_snap on %p\n",
					inode);
				spin_lock(&realm->inodes_with_caps_lock);
				continue;
			}

Could you fix this at the same time in this patch.


Thanks,
- Xiubo

