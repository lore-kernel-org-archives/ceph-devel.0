Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117302;
	b=UNufxMh6HyG+WqeOp+w9RlNjjtAM101P9bw68KfRjRN6g7g908nGwQJ9sedgxC79VPgD
	 8dQ+14P4kqEg9plAmRetJ0GhuDb9isx3+xdOlewHZzGA5aqAHhfq2iXYvMijKUqwpTIKH
	 62ja1O2omnOFacg4cTqdbSUCIovEACfUKh6NgqteM1bo96KXKBQ4kODQGA2R/ky4sbLBm
	 ge7YcnDEr1PTuUiwdOjt6mDurFkwtagn0s3CqyWO33ohGteag/FAHlRmsEc7i4aSNFVMi
	 r4Viz5uj8ZAmIvtg7ZEBOV0wzx2m2RtoCPN+ZpU2gjFEUmGeioMpfv5zmDCj2YY/07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
	b=vEcyFuOXrbhDwCOEyhwmRP+pSCoKj655WuhfiQCcA7FskFPkdW0Ked0BznSM8VZgLkmL
	 S3Rdh1fw0sURaV16hRC2i7NmHehOg2nRsl6zBSaiv9gAoQGCfOlTEa4AVRy2yHsAYH5zw
	 G1T1f1JK+lrOyBGGiQaDak/8X47dH3xEhvfBHo5OK/LlcZxJxnm+9t11FDBuIjr4t6Fa0
	 JLlNyiJ88wEsqOohSxfXsUiF37PyM61hQIT3eC02WTnn1+bjDKe4NrVBxo0GZQILk9f+n
	 czNKbowIwvjbKLiDeRULRlpd8mSPtIUZns0WrLBtSC/dfIoN5BZoB/iX2z69ifc1V+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Nr7jlE0p;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA965606A324
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA965606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Nr7jlE0p
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso27027535e9.3
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117300; x=1798722100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
        b=Nr7jlE0pWWnBUPxDP8MVuBINlkXE2Oi/e2rHtv4Asfhja5uWOBT07WJjJNOkOIYcPZ
         5zJv3wPVkr6G5g90sBK8sarCiqRn9WxWhPvLMUKC10Yt8dzfSInmByob5ejsvz8r8QqW
         8rhdDly13qr6K0ldzv8v6zgj0zv57bATS+lVejTYSzs8dZmg7x5VWIhtd2ZBaawqawUz
         8rEA6pshLCGJNhBCa5R1D9s6+Zcbxvca4rdyVC/tEGFZQEBH8hTynMCUp00P/NGwOP2G
         45KA14Ra+CbTlVpz/cEtH1HO3hWf3W7Dovqz89xhbkXfA23T9JjuOdoWXm1KyUZA0lHB
         JTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117300; x=1798722100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
        b=dgMuUABf/zkMqtk+7QL24JnOsYMe20iRiKSxIIAofWklS9VGWbpU0GfB8iLe7fVJFg
         +070QmOZ31XGGEvN+T0wIXsKcvoElHI4esU7tUEjpGVPhtBCb8voGuDP5Ixn041TfcO+
         HsHpsgta9bvqxT6aehYN3PuxlQlyK+txemxnD/ndgpqBg0P1TI+HWszHOa/HkwFwwqjI
         V8+Fu4bWOADBIMdYcMjCYidcl30H13+8eGx4d9XaJckZST+TZ47EJPULF9tcVJnmIq+D
         0+OUgwN32C2rngb7plPvGurUuqGFjb82gUAI3hURsymkoH2eEMZwON8zYkBH70CzfrDg
         KYfw==
X-Forwarded-Encrypted: i=1; AL+hErFArcTBSB/so27A57rvwdZxjivoieukP+QbZ/cvCfBsJgiynh9PHz1rx/fKU1SKnqja5ElzAlmS9Ivf@vger.kernel.org
X-Gm-Message-State: AB4q+uExxIqAmkQtqiBZjky24IYp+imOOZkBFMF7OMXFIFnZLrc5PJDw
	nGPlTnJVhhRatasS8ifOuYKR/fNa9jcijiz4XOQdskjDSoJjW+EhVNRoBYLvNtjohQs=
X-Gm-Gg: AZFdTZdjvgVzsvyjnwy69gxxkVVlYSZ/YKFqDC9mOsZIPl/knRHyNyHR0jlTXoB8Unk
	PD/5feVih2ycriW6PxmeHk2GGytwKD2xHULGv4pM7jQYOGIBx6wzMXe7AWTMS6Hc4umjNCAaknb
	0Jwsylq+9zK9ROAorI0b0LeSHGbgM1QoPPcQhPiDHMr0oSxVG4ZrghVkuCTgJ7kVlkC//6iAxGr
	a8/fIuJhTPBlVCBqAoGEIqMm5W+UpRCjqR7tEW6Ri7UKPupWd/8yvfy2QqYtufdf+mimE5ZUzpz
	4e1AswXWVdXhqiAatiWRZprPihOktFX9tPvzceDRY5gFFNnYGGkHCVhIYAtaA90ifGaoWLHd8vS
	R5BAFSvW6w/JJx/DJjWTNFs1zm3uNN+QCjCtBx1FV86WcJtkr3ueajcYwGyTjgWaF3rn1wpVAUq
	kObF+/8y1OJG3ZD1dwyMiKfDCRtoM+TAswz6eIoe7kwqpmc3MZ7BUL+YIGbKO6+cHOgYyyrDn8V
	L0USMt9fHyyvg3KZjjWmWOT+2PcVjHgW5qUfGqhh32wMR9x6fx4mmp/t8VnN5V1dw3spsHCWc40
	IbwtPUFjOhAc/vs9NBherK1LsuY0AH4O5tNNFpogUNa2Y0Guo5N0Vtv12hq9c0QVhFRWzVM/OHr
	VhaWyxQj/a6DHmqDXJ+Odrq3uMbkdJNptYWiBJYvi1xSNBQll0SnYzv7TCeJJhtAFN/ejnyKzNt
	6nHknbo6o=
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id 5b1f17b1804b1-4bdcf8f1f22mr152742425e9.34.1798117299854;
        Thu, 24 Dec 2026 05:01:39 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm113116865ad.46.2026.12.24.05.01.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:01:38 -0800 (PST)
Message-ID: <081d0808-9f2f-4495-be77-77b691e75ad7@clyso.com>
Date: Thu, 24 Dec 2026 14:01:31 +0100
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
Subject: Re: [PATCH 3/3] ceph: clamp the MDS result in ceph_async_create_cb()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-4-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-4-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> ceph_async_create_cb() passes the server-controlled head->result to
> mapping_set_error() without a range check; values outside the errno
> range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
> like ceph_mdsc_wait_request() does.
> 
> Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>   fs/ceph/file.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/file.c b/fs/ceph/file.c
> index b3e6da844762..5aa7ea0e693c 100644
> --- a/fs/ceph/file.c
> +++ b/fs/ceph/file.c
> @@ -622,8 +622,7 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
>   	struct dentry *dentry = req->r_dentry;
>   	struct inode *dinode = d_inode(dentry);
>   	struct inode *tinode = req->r_target_inode;
> -	int result = req->r_err ? req->r_err :
> -			le32_to_cpu(req->r_reply_info.head->result);
> +	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
>   
>   	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
>   

Tested the same way with the async create reply: the WARNs are gone and
fdatasync() of the parent returns EIO.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
