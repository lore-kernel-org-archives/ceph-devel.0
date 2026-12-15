Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304506;
	b=SRVSq8Ppa003TGr0USeOsA7KFJO7bCYGRJ3idU9Q/ySPOhkbtxAEETaEyJ2D4uqr1qof
	 gN93f9Y/ljfuxd9mPPqFroZ2j0x90+2X88X5YxGSdPtSAFlVLeeMs7MmZWewIVDyzlYou
	 nmglrtuK9nZyebn5Ejd3rCLD5029+8XIqKMsMtQAgnYCuyEOt8oc0mDLOM6oCuqI2l+cw
	 Mdn3H3inLNlx7nIQOenVpW7f5Q2RdyG3xBo3NbZHF6NW7zU/nJdbiw0ky0nrRJ75sNx0j
	 GKkqHiSQqRxIIfhUVUTy0Nt7mwOgmGznfEJGThZy2okttgzAD98T2kSPXG7CB/ZS2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rr/WpCGgEFtYjaAd+T4WvUmie4NiDKo4RWRcUM/q2eY=;
	b=04xDm6YWtmG/twrr4tFYvo/PujnB0KXHZJIe7jpLMIMImbihT4PAH0Yo7dwKao4OXHB5
	 wBNP2iaX1JggB8DRb+J3H/AZFkZrE2KJBbR51zNLipeYbfb6hhitVNEaZx80KQ1oK9FTE
	 VJI65osnCmi4RLEEwfisOJpZTFhdayN2N2BnIzjHwT5iXc1qzhlzS/uc3WMzFkB3UUwnf
	 KML0nb7InaJ8Qvw+pp9Ti1Rg2KwFVZhEN6FVrAonh09TEfBT+5UJbpmJPwB740SBTs5W7
	 E+d3elxUyJUWF1NvibHhPsMFVmJL9Oky4jjj1yR+wHkCVaXXoA0QK/gk8tny3d8aB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ftdCUlYS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33CC606A322
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 03:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ftdCUlYS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so2783915e9.1
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 19:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797304504; x=1797909304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rr/WpCGgEFtYjaAd+T4WvUmie4NiDKo4RWRcUM/q2eY=;
        b=ftdCUlYS/Jlgf2L7BpBX472aVycLjJ4qpVEVC9GaQ2NVN+PfUCJtvUUH6c49HRNhE9
         irsQffzELJpdTKhVX+qaPXqvqaUh8oUC/t4XuqOWb6qurCkso9vhnO6dp1Q09cKNM5o4
         vbaoUtBHbDyO8P0A6XiNu+SQmNYktEc/NLmjWpR78HU0/iUFFHhU4jDqwkgFxGLSsKvo
         QOHKirtwU1va81ir7Gpiy/ckTj5ndThIFqmkIE4mUJIiXcRnp+/tlLefqcvtrjUzdZnP
         wD6yEjD7nAy3GNUS/i/W88iZdGW6X/tQ3ZVLTjpIoBlQiW2s08xqTSG3iBse2imLYfTU
         wF9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304504; x=1797909304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rr/WpCGgEFtYjaAd+T4WvUmie4NiDKo4RWRcUM/q2eY=;
        b=E4RV+8Shk3IHuZgZGk/npQ9Goiqb5GGQB5mYWMOXofn9pk2P8JuTV9pDaA6eJYg7CJ
         wycIrh+zS/TkAgGJmvRxoH+pKvgdoxcWUxo1+JZFAxoVjveAGy3gtFowetaFuKmq82Qd
         uPvkTcXP/xrpy2aSrxv9CMEfbm/Q8pXsHKlrZ0ws/GwpTmC4Y3F0QXb0jLVq7GiYmu8g
         Z41bJmueIvtJ2b9G6Dk+ntEzxMa8PPNuefgIW3Jd4Xi7K9BB/8Vwzm9MaG+mLpnJ0jT8
         a6xHxegz8nDVOrn6/Yp1o3FqvN6ZfkgTt2WM0hb4TPc9ZDywrO4ZpZLIMsqtKkbxEFfT
         ZpWA==
X-Forwarded-Encrypted: i=1; AL+hErE7BAYYVDULtGe0la2Wm+RlgypeO6ZmRisVtU+h8VhhcVzXf7UjLL7/AhfBO1s99gnOxpZfEqaphelp@vger.kernel.org
X-Gm-Message-State: APuU4Z+70XBOktXvcwoZgBK3DQPYl9f8v1GTchWhCZUXCovU7pBAUuYu
	973hjtHOEby5IooFwo4cuY1m/avV2z4G+fy8HnAmUyUJbM/hoUkTOYu077mfS1djPH4=
X-Gm-Gg: AZFdTZcvQEPBRqVdYMTnG0QaF4KT9ER5K3htXHFJ1fWcy0t8D9c6IIUYIdIZtO3DbKu
	IYjYhWy38Gy4y5ffQHMZJSUtxl7z8H60wLxI1VZ+zjOgnInzsy6o8I8JJwy1qSyg68yZDCg1cQX
	+ooInieJJu4HDF9tG3DPTBHIs0vuuGRIPatgxnPNT+Sf0ygReKT4AXhEMGiH66Vb7LozRHqVU76
	vJoupUWN4+mdmjJwkFr3PF4B8DimEGvGS6Rf665whi41CH2lY8CrNl0Mv3nC/DjOxfjgrh9LfRt
	HoDcEN/tEdIlFISYFO2c8NVzhnf3LRYpiTgTFnKuUWBMo+UP619QnXu+Mpiqm34wFYxknx9jn8u
	gFoQ1afQ8nvjdsDhA43EyPKdTMy2PUk4Pq4p1y6GVEqdMONG/NoeRuESFea9T5hNcvC+oRIz1lp
	k8KSZxiUcdWYnES1DP2iEfd/OhjHi56T9NmUeNlvgfIgPB+zQMsUz8W3ZrO7wGMoGYOUj7aHm+E
	rcIrMemTk2AWHR+dDM7r7hUpM6V72NOgXBT142IHzDJLPVbeoKWNCsBoNBMsC7jRH8HoT5A+9qi
	UmGGAnTKaSzfB9YhVMn1TDOFroHNTfvNbwE/zhQZLmS8pzH9pQIKc6CKDGsPK5GfCbwv3VRCFvu
	sRf0hKOxVp2ks95hI+fgbU0pVA/3FqppcWEO7EfsAt4cnO0lEwaAiqvkobkkQqg==
X-Received: by 2002:a05:600c:6387:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd84eef79fmr65685185e9.29.1797304503919;
        Mon, 14 Dec 2026 19:15:03 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm711847a91.2.2026.12.14.19.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:15:03 -0800 (PST)
Message-ID: <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
Date: Tue, 15 Dec 2026 04:14:56 +0100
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
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On Mon, Dec 14, 2026 at 09:49:15AM +0530, Aditya Merchant wrote:
 > Not tested: a Ceph cluster, other architectures, a whole allmodconfig
 > build.

Thanks for your patches, I tested it against a cluster.

The series applies cleanly to the ceph-client testing branch
(27102e1331bc). I built that base and the base plus this series as
x86_64 kernels with KASAN, MEM_ALLOC_PROFILING (with _DEBUG) and
KMEMLEAK. I booted each in a VM against a vstart cluster (Ceph 20.2.3,
1 MDS, 2 OSDs) with two kernel CephFS clients. To catch the pagelist
pages while they are live, I stopped the MDS with SIGSTOP so the
request stayed pending, then read /proc/allocinfo:

- synchronous setxattr of a 45000-byte value (a setxattr from the
   other client first took Xx away), which goes through
   ceph_pagelist_addpage():

   base:     49152  12 include/linux/pagemap.h:664 [libceph] 
func:__page_cache_alloc
   patched:  49152  12 net/ceph/pagelist.c:59 [libceph] 
func:ceph_pagelist_addpage

- create in a directory with a default POSIX ACL, which goes through
   ceph_pre_init_acls() -> ceph_pagelist_reserve():

   base:      4096   1 include/linux/pagemap.h:664 [libceph] 
func:__page_cache_alloc
   patched:   4096   1 net/ceph/pagelist.c:110 [libceph] 
func:ceph_pagelist_reserve

The counters were back to 0 at the next check point (a request can
be put a little after its reply) and were 0 after umount. The patched
kernel has no __page_cache_alloc line in /proc/allocinfo at all. I also 
restarted the MDS while the client held
200+ caps, a flock lock and a POSIX lock: the client reconnected, both
locks were still held afterwards, and the data was intact. 300 xattr
set/get round trips of up to 30000 bytes all returned the right
lengths. KASAN, kmemleak and MEM_ALLOC_PROFILING_DEBUG reported nothing
on either kernel.

For rbd I used a vstart cluster of the Fedora 20.2.5 packages (1 MON,
2 OSDs) and mapped a 256M image with exclusive-lock, object-map,
fast-diff and deep-flatten through add_single_major:

- map while both OSDs were stopped with SIGSTOP, so the cls calls of
   the image probe (osd_req_op_cls_init() pagelists) stayed pending:

   base:      4096   1 include/linux/pagemap.h:664 [libceph] 
func:__page_cache_alloc
   patched:   4096   1 net/ceph/pagelist.c:59 [libceph] 
func:ceph_pagelist_addpage

- a write while a userspace librbd client held the exclusive lock and
   was stopped with SIGSTOP: the kernel kept sending RequestLock
   notifies (ceph_osdc_notify() request pagelist), and sampling
   /proc/allocinfo for 15 seconds showed the same one page, at the same
   line as above on each kernel. Once the owner's watch expired, the
   kernel broke the header and object map locks, the write completed and
   the data read back was intact.

On both kernels the map completed after SIGCONT, a 32M direct write
read back intact, and the mapped device picked up an "rbd resize" (to
512M) and an "rbd snap create" done from userspace. rmmod of rbd and
libceph after the unmap printed no "allocated at module unload" line,
and KASAN and kmemleak were clean.

An x86_64 allmodconfig build of the series also completes with no
errors. The series also applies to next-20261214, which has no other
__page_cache_alloc() user, and an x86_64 defconfig build of it (with
CEPH_LIB, CEPH_FS and BLK_DEV_RBD as modules) completes; net/ceph/,
fs/ceph/, rbd.o, mm/filemap.o and mm/readahead.o build without
warnings with W=1.

One optional nit for patch 1: net/ceph/pagelist.c includes
<linux/pagemap.h> only for __page_cache_alloc(); the include came
with the function in 3d14c5d2b6e1 ("ceph: factor out libceph from
Ceph file system"). With this patch nothing in the file needs it
any more, and pagelist.o builds without it with W=1 (x86_64, and
i386 with HIGHMEM). You could drop it in the same patch, but I am fine
either way.

For the series:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

