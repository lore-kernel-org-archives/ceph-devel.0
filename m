Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248252;
	b=XEtv2W1vrNmrmo+wwVs6hdF6xVL/IX3+VDTVWmcrPCybIoOif05xWwwaDLmcNKNgih4U
	 F9mwk8xrrQJqfV7/fISWeO8lI2g9PJE6S98OlDmLuEYuabytJl2HpBlYzAmvokY09wOcO
	 dhDDXaMFT0dUNWqaxOxhX4ayyJ3IxE3tmHDPokEDDRiUT5+SsaEfhWTOYqsX8JTZJ8Rv2
	 8tS3CMO5Msv/01EfdndoUk1Wyy8KXqU0qmoSHGhd1ICNf7R+r0+INejIB4mCVNCWkvuTS
	 GdWH8UXMD9w7M0UelsNsnfdoEH3XoY350y8qgU1R+bMYDsyZDapTjgmC2714b/9vLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
	b=ZPftsUwQYI36cjbPGfZ5t8MpOW74q/ORK9ap1iPOub2oHR45UeM4rgUy9S7Gf6yO/Z13
	 e72J6y9RznQKkMgKiG+bibMDO9C4lbE/WbBEaARmr9rfXfecfo1YfiFvF3lS2k66sZk7G
	 4n6s14idD8RykS8NKfGqQuSxteEWlf8xdKdJ9UQXKwhYa0UIPJbbOo6TNgWoTQgf49NXy
	 cEjlJ8KPJgn+G0QmgXFR9u3exwSY1VxHfvou71K6Fl9lYKF1CKQzfQCtDcWHmXnRLu+tj
	 uo+itLlnUcSFazZfsmYKcO/8VJVYxNOWSVrQmUCggkIdkX+cD1hiBg1vjQAKLO0DZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD73E606A321
	for <ceph-devel@vger.kernel.org>; Sat, 26 Dec 2026 01:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD73E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so26301825e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 17:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248250; x=1798853050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=B3+uMcX74hheWZEyB98bt5kygiRTvQ/j3x1Zk6oRU5ElZo1HIgiRAvFh3f5xSRT811
         MZVgU8blBHGjaM+XL6lmOHDO4kVmCbIKMuNqAv+47bwaNeTFXJa8m4TbGUqrNcOwoBCV
         KPAdI26Jcv1ftOYMXvZVXhE//YN//aSdymeOcWd+hyMqxejWhQEPv+NeXPU6qS7W7bql
         lvjL/rLI5f3L5vB8IatcQl2FWmMwTw9z3AfUGW/dIO/6OLYa9UKNfC3LaFhezyJDuK2Q
         MP0sc0IjXugbPVVTLoYuVkEUQwBGtvyUHuIg84OmGhUVSdukqAhkykALuJ/Pkxpr2k5Z
         5JPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248250; x=1798853050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=NH7jOSqU6ryLIguiYdR6TVSiCQCX+o5Ax5UYaq250eoutJzXj8g7TLSCoyAz8ZILFH
         V8ZeQUt/FnXfV6qEGSkU/P5l41xIETQMf4FZnsJfRF68XTdt2/tpVP0qyVUsf/ook7ly
         EQBElQlKujLxcZdMtbOlv98YBO+nOXVHG32Icu276jsOBzI2lx75M0SoNBSZZ7JAJSFr
         gjWXO+Ju/lHgeGL8a9D/VUcCXx2jDomv0hRMLZwAvK7PJGxvJHh84v4bLgwi+10QW0i+
         ULI2ZQR2nDBcluw9J8a1ZrYbPC3qMwC6S792tl49knNBU5Zfsa3aLiyaIeulhOqtBrTZ
         +xHQ==
X-Forwarded-Encrypted: i=1; AL+hErHfzzHP7nSOZReSTjmftm3T+je34izcHNQaMofVXyzOoCaCNkmayY+bxE1U3yIeWC+xlnqKayHoGkNP@vger.kernel.org
X-Gm-Message-State: AB4q+uF9QA2h8Vrwn3ttgvEG3zVhekKsfFb6z0D6tgz03ZhTwFJTxJlg
	OG4aTSQ3q6N+X7tlxkA1xtkF2Q+Pa82GILBOYLK60YGfwNnmyzsNvuo6lz+cjx13T8s=
X-Gm-Gg: AZFdTZeDtKiqMaHJhG+dAek94nCtn4JZfxUUJTG/g7fdHTQhEl6gHdGUkhiLOeveOoQ
	yFwcg13ftk1dHzD0D6xfo5ILIqxohQIdqoP2rsmHshclIzByCffvhyboG6ZCi3kq8QwVpTsTpKf
	XyTmwZihGF95VvtNlOrsQiKPGtqfNt0ucrUPxnMPw+B52TblXFZJw9we+a7sX1VPh8muVlG5VOB
	5rp7m4ERuTKQCgGgsOJ1C9TWudO8VOmh5/Omwu8bvZP+USmYmGlXIrQ9QFoJwaBejo3h26h5IOH
	iShJi4XSmeFqxf+QyafIliY3/nT/KDQky81JKzzCDYBbhcOShKNZRLE7nU3eiX3wYS4fLua3CIt
	ou+zfqqu2QASiD9uleADed83NDQxUBpOTIzBmZ7/hKrJlJAeuyJODZNtwY+a+5rgjTr5KyWasWo
	DyCn0lumNAcuGh6D9pth4e7TMK0UFwGi0+4yXCW4RJuZbcBlJbutOT834IIZkU/ioCKaC558T4b
	WPzW7WJDsVZTo3DW7yzvC78D9awJzOPnl6ciOzNoVxkM6DHzBdA/Nr8+jcGiaBITQIciTeUCU4s
	EjD2umQ+8YlMjYeDq5EoRqtqE6x2aZd8ZlkMKKpQXIuAV9Ndy6sQnT7YJh1gVPioctWFQpT22eS
	WYnSBgmaLSs3e2tHS9Pa75aOWWoZqAV9v6M7V3lhcuZMPV7V1+I/E84y9H3LvI2q2zafq3g8UGC
	d1CB+mTqbFLX1UQLf3/ztDKF4DYw==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr198171125e9.5.1798248249995;
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17714248a91.1.2026.12.25.17.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Message-ID: <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Date: Sat, 26 Dec 2026 02:24:02 +0100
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
Subject: Re: [PATCH 06/11] cachefiles: record on disk that the backing file
 got a hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for your feedback so quickly.

On 12/25/26 3:10 PM, Markus Elfring wrote:
> …
>> +++ b/fs/cachefiles/xattr.c
> …
>> @@ -264,14 +265,20 @@ void cachefiles_prepare_to_write(struct fscache_cookie *cookie)
> …
>>   	_enter("c=%08x", object->cookie->debug_id);
>>   
>> +	/* Don't let cachefiles_note_hole() replace the marker. */
>> +	nofs_flags = memalloc_nofs_save();
>> +	mutex_lock(&object->size_lock);
>>   	if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
> …
>>   	}
>> +	mutex_unlock(&object->size_lock);
>> +	memalloc_nofs_restore(nofs_flags);
>> +}
> …
> 
> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
> 

I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
exit, so there is no unlock path that a guard would save, and the
memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
scoped_guard() anywhere today, and the other four users of size_lock
take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
shouldn't be the place to start a different style.

What do you think ?

Thanks,
Xiubo



> Regards,
> Markus

