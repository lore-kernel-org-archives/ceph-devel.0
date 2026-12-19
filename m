Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672054;
	b=QtSBuKAlrre6RC7XcXBFL2RgeiC2rJy206dvLLIpl0haDijiFSaTcak/HMpOi07Y6K/5
	 9bpCE8CYUo1K3oFwJvenWI5aq1/3KtGsmLlzWq11WM4JqJo7nHqCQGajSpnuWBqySjVao
	 Hu9oGugsUT1szehh/dc7bN85xpmTJAKBCrNxgoH6wlLbOXIW3AX5JX62JN5ZTNHZVLq5N
	 rx7C95Sduby82XcPbokSnuUZ7N3kpAfliSIDlniGcPXmGIxcCTr34yNqXxT0NK/2sLR19
	 x3Mia9u6Mo30s14do4izkNb4YIpUlS4Qol4jiXQhp1IAHtfC3lUP2yqLkRQHLEZJUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
	b=kDUHYort+2E9s8syLd+IkrXuyHVKEV8m+2Epg7hJJsb0QSc09K/nqRaAQiUqmBoljde4
	 liHtK/Bw+XHuWM0XGnLvAlzwAg1ltBCcVjvH7MKGsM4VTwJxhrlgy2k5o8OOMJldWqdCf
	 eXTklu94Pqe43c7fo/9PrSlMWbAHnJpTKREFbKiGVwFphSM1CH4XVgp7KAJApASvRHeg2
	 tdPqg7BRDlU7DW5mlozjfKmrsD4GlWALHLoONwyGm7/VfgUa/eD000/1tNn67+HsB8/mJ
	 XcK29nCAeCIl1wGMDOiZfjA5SPxY1HACJpqwH2NCNfdvLHouHeUTvSlvjL+oyzHvQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oKLIsDPC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E08606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oKLIsDPC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef23c94113so86959f8f.1
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 01:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797672052; x=1798276852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
        b=oKLIsDPCUzaRIOsPet4X12RElJaTdhxX5+3yu2MGfa2wSOAc4yxHSXRV9a/XoiDJ8i
         T1FSidNnuiZU8LFSH9ghCY3ev58Xcq8NRTiPidlj5MVVQMAn3mfMNbHu1BIZvWlLqcZ8
         hvup1lLyQ9r74+zfvgDT88JCpZrI+enyDzKubxL6xaw2AI335UpGhRIRBIzUcoYXs8Bf
         5PoE9/Y6VozHQ4EgZEGz6dODhJY/qAuG9t5pV4j80XWVzHvPMqQAHJjyuFIYoxbXqwlC
         LJ20A1Vv/n/WhU01lZ760vDtg+i3n3WjZtIPUR6yAP52WnsWvdrLGV9HtqRbMobh6bun
         KCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672052; x=1798276852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
        b=OgZDACq07SDAmlxFM9yfeEsoBpCEMl9IYiXODVDPv+7CEKmzrclCs9Vgon2EKCxZdE
         VLVf12PW7MooN0RfqjAtuuXEagw0Vy6+MrIsWLvW3Bw+LeLb/yU8kO797342sIguhGov
         jkVVr3tS1qdMTIVuVuAVpO5NHsmJS6PdZgID/zVCLKFQPNi2179mRmeWX08zph9BPcDD
         QtbmMnRbnw7VYef4j4mm3350ldo97oC6wg3BZ2pO06pCrjs4XvQJOfMeUqwd+gQMHU2g
         ndeKOJqoaVw1x0N27+V1iOJXV8v1hoEcDSeuxDi2zn/rM/YqYvI5daj+ReAaMANmJp0C
         YFBw==
X-Forwarded-Encrypted: i=1; AL+hErEUL4ckGWdA2W1n/fcA0aVmpfd19H7lKfGcJFTYIjHNv+07Cg0tA25xCYF2SykQBCO0Tas2wREmuNP8@vger.kernel.org
X-Gm-Message-State: AB4q+uHl7XinIqcE437irdzQ1H/cEIzvZBtnQhBKHnD993NY7BdFp6ZI
	r+TX3wd8ddz+wmtZz4aQf3Afh4jm5jI341imrjc65ZOQxSqq+qiBPLjZ1iPwf/6WVQo=
X-Gm-Gg: AZFdTZdO9sbWoBXP7hu/HnEtDVuKSB56E7wx5xcq1G6sZJGClLi33gmdfux9XqcBfrL
	3NzlmUMcLP0re+5Hd3pHkCNuV4uTDoANeTRusOgTK7IA+LjZIxOwZXwGDNLd4BNDoWe4iTJzreB
	TIGgTDqln1oPMwmNoUcergEExWbC1Vo4I0oaeGwvbtXmG44UnXY+IOq0loJyJq/YqhOLwLNFf0f
	03wFfwuyD2l1u3kE/OZWYT/N65J2nGW7vzpHd48nBUBJh1ciPWAWtvIyW967IvY+5xZCs5yU1Sa
	nlxs5Tp3w/kkZwhPPO7lEvakmrHXVmEALcYjeRWmCJv/SJX0ljFpEKf73z8tcteB+iIGjjiwl3Y
	rDjwuEVz57zMIeuMoNfxkqHX1yRSuIt6x96jPnkDt1qun7LfkVMJTgHbHps60lAMgJ8+TAsIZNQ
	PeXNWBT1ZPj9UdIsOKMH7PifqveSxqoTr7orgutFhkdWw/sSeA461V10AiEkBEgqEWHBU55kb5y
	f4hrf+OTpmTYxW35M9mq3TECIVJlklqEzHhm+trpghAjxv5kLIY3d/N4p3aWg+1M41GibqBJKx6
	xjDB3WfyxjtqlAFsub2WAUfiGXdHZeGK3F2VOSakcKheR+XDjZaHjgzelqD+PSU95G7jjPkCLad
	Mi96uJtr8cjJaeWU3y/h1HJldE1dZtzxUZ0yCO5IcWzW3chQHoOb9YKMPuJePBS+R8nIozZ3Fgx
	blvukAt9w=
X-Received: by 2002:a05:600c:46ca:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdade629femr56984395e9.14.1797672051766;
        Sat, 19 Dec 2026 01:20:51 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f456sm7977775ad.49.2026.12.19.01.20.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:20:49 -0800 (PST)
Message-ID: <574535ad-27db-4c25-8b5e-dc5bdfbe75b7@clyso.com>
Date: Sat, 19 Dec 2026 10:20:46 +0100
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
Subject: Re: [PATCH v5 07/51] ceph: don't take over an existing inode for an
 async create
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
 <20261218122526.3429257-8-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-8-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi  Max,


On Fri, Dec 18, 2026 at 01:24:41PM +0100, Max Kellermann wrote:
 > @@ -929,7 +929,14 @@ int ceph_atomic_open(struct inode *dir, struct 
dentry *dentry,
 >  				new_inode = NULL;
 >  				goto out_req;
 >  			}
 > -			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
 > +			/* the number is in use? */
 > +			if (WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW))) {

The number comes from the MDS, so an MDS can trigger this WARN on
purpose, and with panic_on_warn that brings the client down.  I handed
an async create the number of a cached file with a test hook: the
create fails with EIO and the old file is left alone, but the WARNING
fires.  A pr_warn_ratelimited_client() naming the number would fit
better, as for the other bad delegations in ceph_parse_deleg_inos():

	/* the number is in use? */
	if (!(inode_state_read_once(new_inode) & I_NEW)) {
		pr_warn_ratelimited_client(cl,
			"delegated inode 0x%llx is in use\n",
			req->r_deleg_ino);
		iput(new_inode);
		...

The rest of the patch works as described.  On the base, the same test
takes the cached inode over: reading the old file returns the data
written to the new one.

Thanks
Xiubo
