Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028908;
	b=iLmR5WQrDLywOnyeXA+5gySUvXBskNWPWQXxyTIwxr23ZsDna/TnvUSTlrs0JR5XsjK7
	 OR+1lksCaqn7SRT+XND30VA3qJ8VCZQnkpRTCfcDAm8dsx8ExWZ0B4YJG59jTYHK1F2CK
	 QpOErD7MMKpcOHmGExh29BXgY0B+9cWDxgXit7Nb8uffiXOR1HiRgRVcLXIcQ4eFY8v4D
	 TgEvuYGMvynWrsXYvkGaOllMwAoE5XRCEXLRDoXtgN7xVjMLvl6RSQjbaroqRs9dNXD6P
	 cwkMerXKjy6ltHqG/9aTiJ8HiMGS/uZiMsYDvnF5Izgm23ifj9GarX9yyupjT6OgtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
	b=1ZcZN4pEAA1wP/VmqudY3l3BeGb1nFicQJnVc7swTHlfroLxC3ZVmOI86TXWURcrlL8M
	 j52x5x+c5ZeIwwcPFCyHB3KyVWNy7PGuzRUw946Da7CcOKoyQTkZvnIxoCMnzFSi0G80a
	 01cghCtJin4zfFXzmGzzIY2Ucy3FM/H1iOEKj1PDXxvzk+3VKgUUrJxS3xz17FsevT4Ts
	 fQTkgjGVFrmkSw1tiZHzewtlEZgT3yBNZBuprWd14yvA88l4y0Z/fzQa3D74GCB2UzwLY
	 AvECHt9SxTcXedVwhbIJyFOOaASQwucC+MbXtAB3uElMYf0AftF8tIFiNKNmrOZVAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FRsxOLma;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E12606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FRsxOLma
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so13425085e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 04:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028906; x=1798633706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
        b=FRsxOLmaE2rscKAlbS/t3kuxX6lEjZS1hrZ2umEvwXHKuu0LPu2x2n8UCDhdiAR6Cx
         XF55fRsMkOeKAMhdqvv6Mo9RNTjkho2OAI04MuPOP9jmz6daZm23Ojlql222qwgaYLRS
         5XND2UGjwD7wyH+Oqvo9tZkdYv89fOzJYjUJNFqG3M/A+QZWXXxERlW1aba857SOU5rk
         InPJF+67x4SMCL9zDH9Xtzl4KU43z9rKskQfw+/gxmhq/FWLzRjZW29PeBg2Rk6//CUd
         r3hgA4azt07uoigpbywqK6v2E9SK9+kluCsKFXFKvRtgs8Sj2r90BwGxFiNtAtvuKDdN
         Gcgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028906; x=1798633706;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWyH/wbB44hZBLvocFRRb8YMLPw4S3D42mj8f+Vos10=;
        b=MQ0BWsEZFWt2x61Iohu6p0CLTCznnt5easFBoCJRGy9Xf71OBKQecT3+5+FtxwKeaE
         6VIgDv+ux5aeODpQ5mmUWqiXkuqndJHwy17BNjFrvJ9RAKVaTV9LNvB/8Td+S3JdzN+J
         K3OPoxVsNBcsJpT1H8Uw2bJuDBMO9rrqg91kQN//qs06nVmv7P1w5p0FvS6r9kqMCGry
         pCi2AX/Aom1ej3m+VL0sFvTXm34CJzPn1M3ZmCNdumvFGZbFwlGD1RrZOGeQelXqba0z
         PXonZ/R+2UbOERYCfEkrlnfuDQMw9rcZn60RS+W95TgGVLmAeQeSvNC3VceUojngmH//
         TPGg==
X-Forwarded-Encrypted: i=1; AL+hErGirwKUgXB0LOFygp4OxngabFMGhpnFRIAYQ4AfMRg9EmDIbCJLzJ+z38UP9L8NO8PEPZ+fN8fCubUu@vger.kernel.org
X-Gm-Message-State: AB4q+uHOvtJZGHPgtFhxTORDg6mypA+JdSeNUfhxQB07NkfjGiZNoPyi
	OoAiTtr++hEykihhpq6taVjj9SfGwV7hSksjR2W09azrX8/+QJMVt6JpLCiZGFhOzvw=
X-Gm-Gg: AZFdTZdhSIuEVT0SS9HnJSAZm4oH7Jsxxzxtde97+AsfwWCl78fsmeNPCa4HibxLrE9
	cB+s0CBMDRredQMFfsqWYDksgKKlg5Wv/d2SZqI51IijQCPWEqXflf5PbAMRSgeyr8yppv+MKdi
	Znji3U808lvMANb8kyxExzR7infYTY91Nu1GKCdblK5yVLau7vRzo9zNIZk78xcunEcDhd/kwOq
	h+FUwNUcUxgmCHka0QhYbPBdisqyNpL9/vq09tdtkK2iB7muQOQCzvs/aTfoNEYnq6p5JZ9HGjG
	AMOGfAhUlxOZlRRx5X0d4T4qvtclEtaHqNKKT2lK355+j6tBVZ2rJEQENXZsptWSqd02V5iYBH6
	QLXyMq0zE7BcDvvIcySmQY4j9ls/E8k12rT/IAiozAvJKhdu3WdJxDZy+xTIoAqC3bahT9v8kil
	AqJ+tGmnFX+l6HzrJrgYYhGBHYLaQ8Jdx82G++4fbD6d8mSVI7aw/osZ26sTCB4TRLfw5txktP7
	HX5M9UksFZjxJbXTlSEVaIMVDJ6DUZ1UejT9tUA27fQV4Jix35Pwn4bE2c7KoKEu3xlALR1AbBV
	dXJvGjoLwZo+LnUiSQKGnwvFOSqlieFLnAMiCFKm7G1jAS2yr7/msBUFKM52SlC1sUg/39/Qqyc
	IM/V335uxUk/hfT8mqIQMYx3ep/qVDFED5gT9PgI4yLVEEu6JVP6STyvIhphj25JbtMCbqfl6xh
	+/N/ZCleM=
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr108185095e9.6.1798028906237;
        Wed, 23 Dec 2026 04:28:26 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm22511864a91.6.2026.12.23.04.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:28:25 -0800 (PST)
Message-ID: <04d97fa1-af3e-4be3-9f1a-b5b1cc07cf96@clyso.com>
Date: Wed, 23 Dec 2026 13:28:21 +0100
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
Subject: Re: [PATCH v3 1/3] libceph: cancel linger on ceph_osdc_unwatch()
 allocation failure
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901130.6B29CB49.002.4jtcFk2M9tz23p7@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901130.6B29CB49.002.4jtcFk2M9tz23p7@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 1:58 AM, Daolong Zhang wrote:
> If ceph_osdc_alloc_request() or ceph_osdc_alloc_messages() fails in
> ceph_osdc_unwatch(), the function returns early without calling
> linger_cancel() or linger_put().  The sole caller,
> __rbd_unregister_watch(), clears rbd_dev->watch_handle unconditionally,
> leaving the linger request registered and leaking the caller's
> reference.  If another mapping keeps the ceph_client alive, a queued or
> incoming watch notification can still invoke rbd_watch_cb() after
> rbd_device has been freed.
> 
> Cancel the linger locally and drop the caller's reference on both
> allocation failure paths, while keeping the existing cancellation before
> wait_request_timeout() so a timeout does not drop the reference twice.
> 
> Fixes: 922dab613417 ("libceph, rbd: ceph_osd_linger_request, watch/notify v2")
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
Hi Daolong,

This looks good to me. The test results are in my reply to patch 3.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

