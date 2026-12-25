Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170368;
	b=vu1ZnvpvVo7Dnm8eLlR8g5WfarI/ign9w1r/6/aH2SPQHDFoK5uyeNwGA5sS4ts36y2S
	 Z2hLqJVjJYmVvXffP3dhd/UFuVLnqu1nvzAOGzjyhL4GbI7Ys+6I+nyeiJ6eUIEYq4Ada
	 Lkwo/s7zdJfHjzzxOjl/RPOa9MjvDPDJAUAyyEJPbqIHBfEsoXdeXDH4KxpSp9jg0cgDX
	 ksgV4S/c06V0lpVo94T12pNDFlb2yKTaI8bstLB57aT4hFZbdPgo9PJqsgyenrGSnrTVb
	 eGCuc4+pYFCd1vZfmcAvDq9PEFAdHH30BqU2FgOTJsCRtIwwL2qnk274keoUno4A2qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xAQjVZ3ZzJ3CcADi7dLsIN4UGryMa48rr+dEX1NIAdU=;
	b=FyRJeORAq6JJ7dxCUXAMp3YHJigWx3hTZ/EZu+jpEXtJNS2ZAt4hxZg5qlbjg1yJ270t
	 CSVulvpoo6vx3WwMHPoW/P9rnwEF43zIo8ebNDANZ6M2DuuwGnQcCeufqDFsi+fKXhMIG
	 IjJzIHLGhA1HsBN5QczxLLDL2xWasaSLQVpW3p/ElE43EmuoUXn65EgXAI9EHHtJI9Cmx
	 LYg6pc7vlssfmnwDx9ITJLNPxQI7ql2Fdpc+N9eriAsqvnxHMxFefOsT1IyPmVzzqdhSx
	 j/JZcCqBhZkWSEN6q6gP2xz1DavE1+fRsCRxWdsMQTZiDNAWX2g+26u4lHgx5vTDltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=K2tH1mo+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF92606A322
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 03:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF92606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=K2tH1mo+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso23956635e9.3
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 19:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798170366; x=1798775166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAQjVZ3ZzJ3CcADi7dLsIN4UGryMa48rr+dEX1NIAdU=;
        b=K2tH1mo+j9LLr44nBVOnPvF3dbc0SImYVglCF/9bkIcsQ98vDOaYxbMumrkKTkWXi3
         vB1XfD7cRxLiynqllveUaH97GKUOIZ79YxJpdopfebsnTmbWxUOAO9arZzksVvxXIPPF
         DJ1wXoiQNnyaYCAO1hnHh8oN4h5Dw/75ea4lAjuOw3Ul1JgMd2J12+tjJm+4Qf9boLFB
         8SDXPSswHnxDYBmXt4ltgwrUc7Ez358OgAkWOWNPDSbT7ceH9IdOcJgnVtNKKj3IWzDU
         C1t3eRZcoWdlrgWjj1mlZT4e2mU7CXFtPw0Vn/KvhZUeYW2Z6Y8ayIAUr77TqFABUmlw
         Z74Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170366; x=1798775166;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xAQjVZ3ZzJ3CcADi7dLsIN4UGryMa48rr+dEX1NIAdU=;
        b=Q8wYdEJdAJleogmRYqlqtEZI/pHO/k+up3GDLD44f5ca9sx/nULpSzjazobShTVsy6
         YhZ9ovbq2CdodtGNrXW51mmktTM5VFuX3GVwGOeGgVlCoDH4+SKLkMU7EbDVpjELZsKw
         ib2cMlv/WpMyzTi98THFUjwC8HCL2Lb8kiG+CiMZQfNaYcn32VVy0bFTSYWCLyNBXe1j
         3wu2CfOYvjMJ6ltd2dwn2qQb8mhwO/FMeKFmF6rI7LEMBb0DGQROUsgKloHiKgbvRRwW
         O/VJX6zXcfHceU9kn7LsxDdnaM+IfWzPUa82Sz5bjBkH85VDuRy+5+wquEp9GRVazh1/
         kAsw==
X-Forwarded-Encrypted: i=1; AL+hErH/HsALM/9No42yRMID6wxBZ8SW2tOYp/qWnDA99lj0UBa/6Sg5rsbsnoEBiDONRrw0ePadoOLZj+EG@vger.kernel.org
X-Gm-Message-State: AB4q+uF7jf9fZcRW9WDNp9IKe1XCBxJdS1LXEj0DxGUPxMqeZ68WRZLG
	basoSDhlsQyw4C+1jMXiuIiSnSPYmjxRJYrdU53gi2wj5QVClR99717bXscHmaAat1E=
X-Gm-Gg: AZFdTZcN7RP5qMGAGcTb3qd8wxVkL7aOQ0Kty7mib/dyexSoJLZ0XULS6SQzby0JORi
	HoMhVURQyvIEikm4mvzeUtLrkcCP9gX1A1iAKyDZuxCoimaxu04cz/8BmhS8z4OT0U3FG58IrQf
	mnghEmgN3z9VaqIwq3s0u15vptKWkYL0OSG+oSH3Ewfx2KPsZpf0pzCHrZx+GYNwRvBKB3MZn9Q
	wfRwGDdfY0oMkAItb2Zunlw7GbYh97UL0qU/1X3wdql/Mnqvz4GHWwky2idSI7g3/kZr40qMK4y
	M7iwotnQNquaUqahTW5bxuNa2r5gJwCd0gILS5Ggw1zUlHPkt8piBs8GrfPnGCImsDVdGsJrGDH
	m6Q4Pqq+XKGQmIFhObKdo/zbQze46sa7ZNyXMD0GHMrzJNuLkEHYbtFAJtEhS7pv89pGZQahObY
	Vi2pVBalCH+T9Uz2kmtcrBc5UkGxhHrKx4dfpsfgesbnW05rX9XYl32blw3FxJYKyia9fjukpZa
	l1OB1l8U6ZDr+cwMB1+uMg24JZwJr6ALSKiy/tAJhlUXuhhpJKRR/ycO4eQiUR7GicYyQnHB8ZP
	PjNqHY9eSEqCOPkNkXNp4gHn5yCVFCuOAwiwnkudNA0i8IbXrmXw9GfQIxsaeZhxgMXiuRgtgEI
	PLRiqYHh6BjxDPvcPUslUDGQOINVD2l31
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr137674595e9.35.1798170366606;
        Thu, 24 Dec 2026 19:46:06 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm24043760a91.5.2026.12.24.19.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 19:46:05 -0800 (PST)
Message-ID: <259cd843-0aaf-47d1-a727-8f7110ade834@clyso.com>
Date: Fri, 25 Dec 2026 04:46:00 +0100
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
Subject: Re: [PATCH v2] libceph: allocate osd_primary_affinity before updating
 osdmap
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>, idryomov@gmail.com,
 amarkuze@redhat.com
Cc: slava@dubeyko.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221011645.62913-1-davemadmaxxx@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221011645.62913-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi David,


On 12/21/26 2:16 AM, David Maximiliano Hermitte wrote:
> In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
> kvmalloc() for the resized affinity array fails, the function returns
> -ENOMEM after having already freed and replaced map->osd_state,
> map->osd_weight, and map->osd_addr with arrays of size max, without
> updating map->max_osd.
> 
> When called from osdmap_apply_incremental(), this leaves the live
> ceph_osdmap in an inconsistent state where those arrays do not match
> map->max_osd (and are smaller than map->max_osd if max < map->max_osd).
> 
> Allocate the new affinity array up front alongside state, weight, and
> addr before mutating or freeing any fields of map.
> 
> Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> Changes in v2:
> - Add Fixes tag suggested by Xiubo Li.
> - Add Reviewed-by and Tested-by tags from Xiubo Li.
> 
>   fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
>   1 file changed, 27 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index b8d68209f..8ef270fa3 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c


It seems you post a wron patch here. Since this has been well tested and 
reviwed in V1 and no changed needed. So we will apply the V1 instead.


Thanks
- Xiubo

> @@ -150,6 +150,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
>   	}
>   
>   	if (new_node) {
> +		struct hfs_bnode *parent;
> +
>   		/* get index key */
>   		res = hfs_bnode_read_key(new_node, fd->search_key,
>   					 HFS_BNODE_FIRST_REC_OFF,
> @@ -159,19 +161,28 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
>   			return res;
>   		}
>   
> -		hfs_bnode_put(fd->bnode);
>   		if (!new_node->parent) {
>   			hfs_btree_inc_height(tree);
>   			new_node->parent = tree->root;
>   		}
> -		fd->bnode = hfs_bnode_find(tree, new_node->parent);
> +		parent = hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(parent)) {
> +			hfs_bnode_put(new_node);
> +			return PTR_ERR(parent);
> +		}
> +		hfs_bnode_put(fd->bnode);
> +		fd->bnode = parent;
>   
>   		/* create index data entry */
>   		cnid = cpu_to_be32(new_node->this);
>   		entry = &cnid;
>   		entry_len = sizeof(cnid);
>   
> -		__hfs_brec_find(fd->bnode, fd);
> +		res = __hfs_brec_find(fd->bnode, fd);
> +		if (res && res != -ENOENT) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
>   
>   		hfs_bnode_put(new_node);
>   		new_node = NULL;
> @@ -482,9 +493,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
>   			new_node->parent = tree->root;
>   		}
>   		fd->bnode = hfs_bnode_find(tree, new_node->parent);
> +		if (IS_ERR(fd->bnode)) {
> +			res = PTR_ERR(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode = node;
> +			return res;
> +		}
>   		cnid = cpu_to_be32(new_node->this);
>   
> -		__hfs_brec_find(fd->bnode, fd);
> +		res = __hfs_brec_find(fd->bnode, fd);
> +		if (res && res != -ENOENT) {
> +			hfs_bnode_put(fd->bnode);
> +			hfs_bnode_put(new_node);
> +			fd->bnode = node;
> +			return res;
> +		}
>   		hfs_brec_insert(fd, &cnid, sizeof(cnid));
>   		hfs_bnode_put(fd->bnode);
>   		hfs_bnode_put(new_node);

