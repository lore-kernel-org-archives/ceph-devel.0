Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856239;
	b=BaY3CQFKisCuqqz2n6b6xSkPaj5dP91nqkKXNl+re8dDUPVEc4qF1jkHyI748CqowHqO
	 Xn9k98MGpJbAoA1JiuOfZfcTuFUhYGHdO26XV+IuBKI1isjgNqXZjv4myR4jIN4+wdx5z
	 A42r4TTOD/n9CB34u04X7T7Iu1uRIKDmjJBkK3csR0rxWx4Scsvfrv7sYYSiUY7l8pAsy
	 PjIU4hqAAzJ+qsO6TYefQuq42KLRwBpfHvAFoSEzGqJ6wfcDRJXzzCGmu6ZnQVAgbnovH
	 Cm7oDb8Ybs4oczYFnBFUprXly0cBiCPOkNBidROkyibF29IxrsY14J8qE9OHLqXEkNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
	b=MCvViictc7UiwTVG39aOaSFbzPIJCneyBy/lgy268FSwvoAPtQzlZ0CZdO2Ha5qNN7/q
	 nuss+jQJo2NCW+bt2uzJKbCG1Zn5BYtcVhXiiJKO24k5y9bGrbqPTULpnQOcninGXttfN
	 mpsnLpbnNG/EaqzEf2CllJpPdSAAboR8WQZgX7Z1Oa+rCH9wIMenaOVG9/ezmUoeMSJbT
	 fseOQp0ntgHq/iSXGwiOB71R4/sdnKJfHs0Dt8VYQVOfQCLddgk98GNn8CkRcpAlHDlTM
	 imIXK15RjW9brYQzLRwWyLXpVSaULkXdw5qapLd+tCEqBg55j1J6C32FW0l4lLHPapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=p2ZWXkm4;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88497606A683
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 02:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88497606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=p2ZWXkm4
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso68685175e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 18:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798856237; x=1799461037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
        b=p2ZWXkm4ltUWmYmGCMCEDi/WmIp6OqJR3dnxHWSURHY9olHyuoND/hPo+jz2WTtrW0
         hAzHvr9pDou+0bhyZSFs7w5FX4cyReMeZCoT4gSugMzd16si+ebjIh/Q3FJamR/eY+7R
         V3tjWb0KVlwIOI/DMmN02tWTzXUW25KDhSydx1yp4W+lBwB8NMC5Ic1SUN1Nc6AazrPU
         pKJ4QPj/4LqnzfVY0dBUdKaYb53glS8edJdegp9j7C/OZ3NVnjuKp37qQW1TRCguvJ3t
         WQbSDIzrImYG/leTEPqO0915VJgHlQ6pcf5OBRuzUlMUF0SkzPD1dR42/mKHu42dUwOX
         3QOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856237; x=1799461037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
        b=T91W39r/Fsx/834GvrbwWQpFpk0lAnxrcnTvPQ44yT9Z4FjQ9a9gblZ9SlqMp+ZvOe
         KOGlIevYT1q0tt0eJVxzrf4WzDrz000sXeKjWDSaVgE0Epl7WNeIPiVXCunqARnNxOdc
         jQzzjZ0lZkun7cpCCy3GSe1fMUnaSwt98TFldjU2R63vfT/nwpzQa6KTDP2Xcu54iMUB
         wP5TiGnz1zYePqrFi9iCDE5K35PK3c2HdyzdLbacqR4HPw3UNoUrhGHZkLRzaJTGq9pu
         zsQiZ/eBh4SWWBLO2GoT03fs2uluRvbg2pQMYi98x0FaSj4AN86RkzhYfpDBwYBdpZy8
         mg2w==
X-Forwarded-Encrypted: i=1; AL+hErGA7CUU3Pcpu74gF1KT+c+ZBmgOa2g0JR4+15ZfoblWBVx1F3BnZlTpfbSeY8TQ00yHfIYBkq63vO6h@vger.kernel.org
X-Gm-Message-State: AB4q+uGgLFC7Qj8o8RI8Uhv9psYGGN8fiFBiZIzFlPcAPK66LWNA/zOe
	o6yar4mVeoFtfBw7w7WFRKBiMbpidvO/TWHJradfH0n88TV8M1t5zrHcr7k1q3Gzkk8=
X-Gm-Gg: AZFdTZe26dFJvn1QPblhAe3ahZYFmMbFUNta/BOf2YwvHfeL6rk7KQL55+2QMm22joN
	cvsyFwMQSj/qjxpq5hBD2N6I7xuTHEkInLDtAKMxZYU0RAiOvghT3cgdHxVuXC5wads9zfSIqBI
	zjWmZB7CEJxIVPByaarffMV36sV40fL6KnyXfH4hXEskYzGlQlJU3g20vvfzZ+M99CeJqSa+8bN
	/uCXX7rNcdpfKCYBJQ89u4rG0pds2hCOA/hKlPCEhchNQUswI5/C25ZWGQDewobb/Zp57Y2E22b
	v6zlpwCEYyOCnH4tfROXxR4fDOQ1vgkNrZ5yAhaj/zihjUMxM6fz1WRtlSsO34F4Ha9f4qwfpe/
	SF5cO1flwgde112l2+OYtSJRSzfLDL+O/r+F+PgTiGK51vs7oY0UjJ+RKhW27rLYDdqTPRGsFqv
	vDMR4yfXeZ5n5Mcbtc7k+7Igrvn5JGBTij6TU5eEkCi09WzmXCZtZrPLmbSvBv8tm3Yqnt5GoHP
	UAqDYDNKKL7xToe8Dt22y4W5apEPPaFYX+pGxJjmMrCeXjTJrg4sNK1CcY7cEg79GIkumUaBA9n
	Nexe8h9X7me/c+K7I4fgvnq3fu5PCQFCWz57mr5HkS9MMFrus8f9IM34gWZvVWeykPwYbA/ljxk
	1LCGF1w==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr450929785e9.33.1798856236804;
        Fri, 01 Jan 2027 18:17:16 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm686104695e9.1.2027.01.01.18.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 18:17:16 -0800 (PST)
Message-ID: <72626e63-5bcc-4a94-a053-cc8126091e48@clyso.com>
Date: Sat, 2 Jan 2027 03:17:08 +0100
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
Subject: Re: [PATCH v4 01/30] libceph: check for a new interval for a read
 sent to a replica
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
 <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alex,

On 1/1/27 7:19 PM, Alex Ainscow via B4 Relay wrote:
> From: Alex Ainscow <aainscow@uk.ibm.com>
> 
> An OSD drops a read that it got as a replica in an earlier interval, and
> the client has to send it again.  calc_target() looked for a new
> interval only for linger requests; any other request was resent when its
> acting set changed.  A read in flight to a replica when, say, the pool's
> min_size changed under the same acting set was never resent, and waited
> for a reply that would not come.
> 
> Check for a new interval for every request that was sent to a replica.
> 
> Found and fixed with the help of Claude Code, an AI coding assistant.
> 
> Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
> Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
> ---
>   net/ceph/osd_client.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 0170e5a08df3..fd587dbb6c0a 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -1692,7 +1692,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
>   	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
>   
>   	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
> -	if (any_change &&
> +	/* an OSD drops a read that it got as a replica in an earlier interval */
> +	if ((any_change || t->used_replica) &&
>   	    ceph_is_new_interval(&t->acting,
>   				 &acting,
>   				 &t->up,
> 

I just noticed that your patches 1/30 and 3/30 overlap with the ones in my 
series: 
https://lore.kernel.org/ceph-devel/20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com/T/#t.

Even though mine were submitted earlier, I plan to drop them from my series. I 
think the remaining three patches in my series could also benefit your 
changes—could you please double check and help review them?

Thanks!
- Xiubo
