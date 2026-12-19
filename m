Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672140;
	b=NBLDGmbg995ITvV2r2ei6qaG93WXLGCAhU87otCy8jGMviFbI0EFs7Fd69WBKlWiwxln
	 Sw9Lq5b96ABqghpLbcu7fO0lwcRuhox97B0Xm6E1nH3k7dInIb5Ene1LXa6QyWnFejiQg
	 oL2GXmajGbtp87A8kKDtRJe/ELiwOosFZOtqnjmhNtYEbS8RFLBwsUEMORCYKLZ3Yl6VE
	 EtHaE+dl/w3thgZ4vdVTNkg3qpWx2tn0AiRuMc3tJm8NI3Ak5T4T+9Lu+Y8L6vzSClFGD
	 3eKVPR0fx4NwgV1S2fLWmUETnuR4IkUhGbbhgdewKtnD3ON9cW6aFS3LAc3VX75SDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
	b=fBfGLUKKrWlJrmAGO7EhGbg682sRTsvtuNF6bAwo1yLlOjvl7v+w5x5rsyirNnzTlYNa
	 GowQ0qJSjq7aOQZJPdBxBXaTc8fi7vLuICYm023T7cOAZXad97f/nlwFyBhpLaVRkyCqA
	 BF3aBuGM4GTCghRweTYzjfwJWlhiXSHxzH7FV2T8Iu28hltORtQC9Ov/qe4V2uRqeEd8s
	 FwOA6qicnnl7C2LhwpMAe1Y3lRiovpNvDDQpxqDGm7Wc+pPYMsvyEmykDid0E6RqpbCru
	 /qOJ5lSeyhLKdvT2cBsizkjTmBjK0cKMoGZfKsco89rAX05sWaNPJu1Sy7AP8jtcgIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O0Hr2GyQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30C1606A337
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30C1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O0Hr2GyQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so25052205e9.1
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 01:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797672138; x=1798276938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
        b=O0Hr2GyQEpHhKRPPve2ddQfCYaBntftPonTLKeJz0klbvDXtPlPtoGbGA0MuV7mkoG
         ASZncNXJjPnSMM44fwILUUK+fzZhaCsFyzzSRXzskRI8NqS2lJoDHrQXxcQrvDNu+gW9
         CkJx5bAnGDQ2esv1VTK+yUne56HmbORFCj3PsK1w50wbOXfQ91ssFO4EaQ8i04ZK0xjK
         zBdUpwJ7xMLrRMxbQws0gs9JK7jNOubDy4jbIKW8jolSKoCIMpzuKlAjuynUyG7PcifG
         79ty0q2wuMXT1xm8/lhP7ieJag3SgaTvLnq6AtQbNCbWI2jEdJA0cGTg0kDl6wMI4kRp
         ifuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672138; x=1798276938;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
        b=rIXQfNStkHfKcumEGEXtE7mQxvks6EV1fMXChMo4HxhZXZ4ywqiwm2wxZ/KiH//lah
         t/hmweqdRcCdDwzqSYjVSHbcNK0AuV6V/l8lhlSDlUQvHcqJ7vqhWooiP4aU9PZ2RW8Z
         i1A9xQXv3VW2YJvAI0/R6qwjUou68TvpuR0fEg43R3xBld30sh6wFEJSW+H7VrUhZmeO
         n+XWS2hxFNm3EfVpTvcFTZoanLiXWQzSijf+EC9YbBJq55kUbO1Z9x7KedyfftA2ZnsI
         KZBE3HQ2ZkGEeIUQGnBXhhakYX0WbV81aoP7aIfT3F+L7bL/h993ygATS5sA7F7KleaV
         +AkA==
X-Forwarded-Encrypted: i=1; AL+hErFbxZa0Np88ju88mtxDCtv2L1mUv4w6t7E0nLx3xkIsU2tATNbX9mVnPVEKyWCnrjygnuBSFHrDkRm6@vger.kernel.org
X-Gm-Message-State: AB4q+uGqmNZivJoNfDTqDIwgAFX9Ow9AZS7Bdcd8aCLWhtEYFcxENbX6
	w94rq1R87TbbyuKynb5utaHIhOrpz7GhlMfMegvUTeGOZVrgJ3wDBFwBaCaYAEM/F44=
X-Gm-Gg: AZFdTZfKtus1cknS0N80vo/2Ek3JlOEnrU21z0rST1IJAvi4bnorK5OnRVeUyahEm/L
	OBbuY9Tbdxr6g9I5DemD0ho4sHhS4+OySDvV//xDWGMJaXy5cR6LoRm2t3rp93TVm0QjhRHHvdd
	tXb86uWrlYN0isoqac700Q5o3Wv4dbp3cpHTzVAEt86fEoc9hlIyxd87pgM1YijLc6rX0Y3ca5J
	hoFcIcBh0HTz6elGQxaz8DRcz1osXAbcXJDiWxzhFIhwFKtoB25rpn/Gmp63uKzSSyPiPyDc/cw
	VIs8z0rrOdW3gulZAUGYnLKPFzvF+XgseSEKFSREfchbcb2szhpJJ7ikWBSlihsCM23Wd1yRMNs
	3ebeu6sIVvSXMnuzhXfdyhIzca8HpXG3ksbgqqD41wieQ9EkiI6zQl3DpHYMtnvzqS+bdVg8UML
	KEwoSnUe7Rszsc6fB0RqaneHmhKsd6nRBxDhYlPcThh6iqL3Q4lL06t1WkuM1W6TMXB5yeD2kIr
	KFFE+eTTZO3B3zepdZKjmMvrkQY1OfUNY3XpT2iebzA0iB1sJ9dPjIiOJU0M/0+Gdw7GOodNeIX
	4iiBx19h5J4HSWVWdkb0xIH4UDjdg0V8LinrtqiapADvvWMTY8wFblDZbNJ1nikiJljD6LPmK8E
	MS66zeXLYKb0TYLeCO1rE+c40Y5gLGR2WqXdQdNM+UWTUXwCkR5RejaXwBLbmilh7hkoLV5yBJC
	JM+RlIQUs=
X-Received: by 2002:a05:600c:1990:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bdb24f0a13mr18647725e9.2.1797672138153;
        Sat, 19 Dec 2026 01:22:18 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm3156621a91.4.2026.12.19.01.22.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:22:17 -0800 (PST)
Message-ID: <95be7d01-1676-4903-98ea-070a8ecc12f5@clyso.com>
Date: Sat, 19 Dec 2026 10:22:13 +0100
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
Subject: Re: [PATCH v5 18/51] ceph: drop a reply if its session was torn down
 meanwhile
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
 <20261218122526.3429257-19-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-19-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On Fri, Dec 18, 2026 at 01:24:52PM +0100, Max Kellermann wrote:
 > +	mutex_lock(&mdsc->mutex);
 > +	if (__verify_registered_session(mdsc, session) < 0)
 > +		err = -EIO;

An unsafe reply can still leave its request registered forever when it
races with the teardown:

1. mds_dispatch() finds the session registered and calls
    handle_reply(), which has not taken mdsc->mutex yet.
2. ceph_mdsc_close_sessions() unregisters the session and runs
    cleanup_session_requests() (patch 39).  The request is not on
    s_unsafe yet, so it only gets r_attempts = 0.
3. handle_reply() takes mdsc->mutex, sets CEPH_MDS_R_GOT_UNSAFE and
    links the request on the dead session's s_unsafe.
4. kick_requests() skips it because of CEPH_MDS_R_GOT_UNSAFE.
5. The check above fails, and the request stays in request_tree.  No
    safe reply can come any more.

I reproduced it with test hooks.  The unsafe reply of a mkdir from
mds0 was held for 6 s at the top of handle_reply().  Meanwhile a
corrupt SPLIT from mds1 fenced the client, and its teardown of the
mds0 session was held for 15 s between cleanup_session_requests() and
kick_requests().  Afterwards the mkdir stays in debugfs "mdsc" as
"(unsafe)", and umount waits the full mount_timeout with hung task
reports.

Since this branch already holds mdsc->mutex, it can unregister the
request as cleanup_session_requests() would have:

	mutex_lock(&mdsc->mutex);
	if (__verify_registered_session(mdsc, session) < 0) {
		err = -EIO;
		/*
		 * The teardown may have been through the unsafe list before
		 * this reply linked the request: no safe reply will come.
		 */
		if (!RB_EMPTY_NODE(&req->r_node)) {
			if (req->r_unsafe_dir)
				mapping_set_error(req->r_unsafe_dir->i_mapping,
						  -EIO);
			__unregister_request(mdsc, req);
		}
	}

With that, the same test leaves no request behind and umount returns
at once.  The async create, reconnect, failover and corrupt reply tests
pass with it.

Thanks
- Xiubo
