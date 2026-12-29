Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505304;
	b=RlV21Ju6QRwU9ggilMQ7xnIcrIeK18APGOFShxicv6dhnXejY5Lx66zXShgagpqh6TIl
	 +9+APU2kovfK9w5GuPOmrOowOhaD9A/HRIxLWHBfJ7MllzYsG4t/1EhFHe+F2v+Z0nCKg
	 dZvQh1C5Xjd9KzPOYt3Zei5LFnQ+4DS4TWzqj+SaRtQ3XCLF0IWdjMa2m7jYLKi1xOw/L
	 hm1NxfnS2vDVMOoRPOLK6QsuPl82EfggVrWnRRNme04hyj62GHkb2a0l6Xmcq874mOo7H
	 HCjvsmPaELQVO4d4GFUgT+w/Y/j/3tfQ3/WAYe8n3pNvMLxHaNLHL9DTqr9a6gApgwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wqFi0ZtSIeZ6fQFaFPvD5YUDON9oSEgsf6DZ63OwZbI=;
	b=HlJ4ZfnU9zkSn+13ats9eZD5Ra2RLiVXyK5hQX7UpN1omlGze14BitQtdNuWfBUEMUJ5
	 41FgdZc4wFppJtYdBkD3aE8zqAnhiYqdEEhcFD8qQUvOznf64tZr4P4mhSk5/bMFSSTSG
	 x1GNsy3Ywm/VnEjW8HVy7T1uRIFOhv8ls2HqtwjrtrDOP4SCD+FZJS1dH19AQLYfAwBmJ
	 /ys9aJTox1gw3sM1yQgZooN27wsF7IhtIZ5HiAZyeEiNYsneDWfbeOO4b0Du99a+At2dk
	 jlJyHHsrKrSUEVIC7b1tBAq1ODwMy+bJizzkUELzxmSpJKqVoiQBxAkVbqZYjndl2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=gmdAB7+W;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCE4606A689
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 00:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCE4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=gmdAB7+W
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso41162485e9.3
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 16:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798505302; x=1799110102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqFi0ZtSIeZ6fQFaFPvD5YUDON9oSEgsf6DZ63OwZbI=;
        b=gmdAB7+W7wCk884FV75+NxfUwOqvUlYgm19UaxcNnxvafWzhopg7FouxNg0IRxtRKO
         qBeP4+1U3qSj4NJTomV7VXIiRz3WIIyBTBTHajUFIuH3ljKDhieZ1HDFrrG6caQHql89
         hM3U9UNdiQi9bBHf/pZc+M2OpgZ2HFeLcwktlQT1YTqRLxZSWS4KFYs7J1n1TtCou2tR
         niL+xEy3MFjTSrO+SbGJpsKMU7XIxE+6e4P+tSgoPnfxRUqZDbMeJRQHWp7kajBmJ2lx
         9gy244nGNuDn6sWXgf9/iyZOz0rK/Vl13qewYWBqQ7NFFUBv0Lqo8ri9ZtuBODJJyq8P
         8OCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505302; x=1799110102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqFi0ZtSIeZ6fQFaFPvD5YUDON9oSEgsf6DZ63OwZbI=;
        b=QF5zlVTXU/lZ52NN/OYYZg/ZEHjVy+Yio0pB/QbDtg2GOSnUWRmjhkjPv2bH3FImOY
         1qynzn4xGoqJVmSu6QoCdEsa+q0vr29hWXACxdBnYLAKHnKER/0lkPwos9+FDN9GUZR7
         vEZn3SPWnSHaPqPk+QZLdpSP/SWi+a5wR+YBwI0KNTD/pd/1r6nMrGbv0R10kE31A3Ag
         hLhGUHybavgjt2iuVGQpJybORt/HY3Qw8kMJWGmkfKsZVXfFqH/k1MuCbnS2H0kDUJLL
         2KEM3joaEL6Fdybmc4skS9Mckff82Th/6eGOfHgV+htxoVsGPPgnTliZC+9Iu+WlnbBT
         Pzvg==
X-Forwarded-Encrypted: i=1; AL+hErERvfm6vvdBWbK7MM2Sny9TsFyBppBidi/tXPT4L1yF6Z1bZ8dCaA5xHMIfzcU4sMA3sGlr/me9QcOD@vger.kernel.org
X-Gm-Message-State: AB4q+uGKcpRPYNcCxKdtCy9+8XL6sJtyWy2sy6iy61hA6k2tcOzYI3Ng
	MN+OCrJj7T8G/H5fdxjVAZD5wJTFL9OsfEEKc9yQksGnxz2hHmnDK9+3J9Z42s84q2A=
X-Gm-Gg: AZFdTZcmuJFvJzpNeLAzWVT/t0Eyl4jORjQ2ty785zdC3fYsngUzf0Lyri+j1Q9bpYU
	DRn/lHpN3Z06vYwozJq5yW/NnzXn1nF4OJL76hW+YHo0EcsM8SrqdAUAMajp+cYcFVfQHVc46y/
	w7qo21rRwxe/INOCLvFSnINXjKlSfGDbDCQWQqVTa9O2/sqnUBMPrrZYbdu1T9mR38TEgmvquMM
	125z0AV7tg7rfv2a49ZjivM+/SldchiNaxhdxn5vVDwv8fmGBXn6rugSSBcLpNgTa+BuWhdDK2W
	mt+U9bUMay+gJCq6Pqd8arGDejdOoIwBVAS5+nfU/h2dOggpAuX9wiTU4cYYz0+hAvjPDGgtc13
	6+nZtzadN1bg81k0A4JtRqKhtx4n4YZ0qpzqX1aVoOe9qQrE8eOvJOD7fqF1ul5jCgzdmiM9jtn
	2y9K41HXo4S0ru7r0UBcXJNvbRPQjuhXSOK3/nSdbl8JuaxdJE5x7JdiEmOZaOFjeKde+CVW9t/
	iwliG4NjDJZfw0pS/7X/cLOP7N50SiLoXw1FszIKJc4yzXhBNVSWsAlOCsD6ZgKpQ1vDEyVaBn4
	+9cvlAUHxuu8kByC5tEKOdB0dl/2qGEL/Noo33CWPpNBhL/J7Bk9WuxXSVd9D9os5ob44JPZhhM
	euzP2zOUI3nwoNd0dUyaFBSyvRDFnZCVC/PhteHsOBq8aipT8u2z86s7bwHUH11yJKBUQ501U72
	lsEmzaReGaAN//azPzXciyNti8pA==
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr261638685e9.1.1798505301347;
        Mon, 28 Dec 2026 16:48:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm45086106a91.17.2026.12.28.16.48.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 16:48:19 -0800 (PST)
Message-ID: <09f8a898-3ef5-4040-8d04-8d125840bc09@clyso.com>
Date: Tue, 29 Dec 2026 01:48:12 +0100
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
Subject: Re: [PATCH] ceph: fix NULL pointer dereference in param_set_metrics()
To: Yingjie Wang <flashhhhha@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261225142258.3718783-1-flashhhhha@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261225142258.3718783-1-flashhhhha@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Yingjie,

Thanks for the patch.

On Fri, Dec 25, 2026 at 10:22:58PM +0800, Yingjie Wang wrote:
 > Add the client to the list only after ceph_mdsc_init() has succeeded.
 > Taking ceph_fsc_lock there also makes sure that param_set_metrics()
 > sees the initialized delayed work.  No wakeup is lost, because sending
 > metrics needs an MDS session, and opening one schedules the work.

LGTM.

I tested it with the ceph code of the current testing branch
(215765260c84) on a KASAN + lockdep kernel, against a real cluster with
2 active MDSes, so this also covers sending the metrics:

  - 8 threads mounting and unmounting while 4 threads write the parameter:
    the same oops after about 1 second without the patch, no report in two
    60-second runs with it;
  - 0 written before ceph_mdsc_init(), and between ceph_mdsc_init() and the
    list_add_tail(), with a delay added there: the mount succeeds and the
    metrics are sent, also when sending was disabled before;
  - three mounted clients stop and resume sending when the parameter is
    toggled;
  - ceph_mdsc_init() made to fail, failing mounts, and sget_fc() returning
    an existing superblock: the list is right afterwards;
  - fsstress with MDS failovers, evictions and session resets, and the
    mount related xfstests, all while toggling the parameter: no
    regression found.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
