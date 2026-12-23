Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029551;
	b=2jUnLPV6u4Xz4B2Vit3U1urkcikCf+j6NrWZdyBzcP09E8IfDQiSyAA8lv7rwxnx6tx7
	 VluOZcN+3nkhM9/kogJ6cZuHX1rUkOkySEWmDJ7Ny/S3Aq8T+Wz0dzSRRLSel6sKAaeGN
	 5dE54u5zc4/1HG+wstuHTMss66QIieZmAUxyIE3KqJ1mk0V7tFRrvC4ZyFsBwClk4tJ+H
	 XXFZiQfQaLhSplxPj0BvQuhuTHOl9METFDNeCgA02pGqHACLGSut26SktGG/MZwhZ8GiR
	 6xEMbFL7rH6aeKacoZIxT4zPxEShG/W6yTFY1JUdtCrBgmxR//hWhbhN+ZqdL/PAfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S+um7kjKRRC6dRA0SEvkUizJ5FkGhrilmjhmg7bd12I=;
	b=fUIMWU1G63Gac+y1bkpQoJQnEY9rK5DWSH1DOY+il/5RgV0CR6000afMbTnIIZUTN14Z
	 EzPEkZC8U3G4LU0YucRkRgVkag1l0PgjO4TaBZuuHhcfGE9IurDyXyQ8RE9aUidxsfLmV
	 eBz6X9zxy41rz0FaR0aizUQD7gawz1QMLSa2wn2c+n5j/zDnZlXJYJNH0AWkjrYQGYdt2
	 gasil/ucw0nIAErpv1g3SoJQjkTV0tJ2Wx/SqHoZy8BzBRYs1+H6SKkYGw5EEYtb2UZwC
	 z0TANOZhHbLf1A1DyZFA7/95hlAh5IkioSBESqEwYbBcFybBoHld6cySOAwRbAGABjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OChvMGa8;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B41560A2624
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 12:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B41560A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OChvMGa8
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f720af013eso12394455ad.2
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 04:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029550; x=1798634350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+um7kjKRRC6dRA0SEvkUizJ5FkGhrilmjhmg7bd12I=;
        b=OChvMGa8Oh4L2gJZNuL13ODqRYiFYxIduuXEBXawRbfuyLy930DxDDQZ2ygdjfjuQi
         uBKQhZ472Y8LUCt2dgf6tdMAl4OpaMKcf1/HXZG59rGZGl/X3CMTMbANYlG7bJcaElnq
         NQtSAHKS6UAGrCn2hMlDIdQkqpfgEMSoVe2RzcBFHuhGax5sNMzlzeXWMyxepsVc+gxb
         Iw+zHOVDY7ljY54/D/ExobBVCFD87UMBr/FscoBQHWbcdZkDqq4ytZNTHozte/IRdUIl
         g9YX4PgyBXEoBtbU6rPY1ywoBN4ZBvWXYybImK6ud01XKorAsMfqPKdX293QUS9Wo3a5
         /J0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029550; x=1798634350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+um7kjKRRC6dRA0SEvkUizJ5FkGhrilmjhmg7bd12I=;
        b=fE9JrWVLhrL0JBS7K5SzWFN4P512kkWo4kynL2KlB2qr9Y3SEvrUAOYHziSFZKsHQN
         pJYFv4tL9u+G7vK36k4ZT9AXwltqTUdMnSF6jOieCAkteLuREr/nUr051P4RAcVDPQmR
         36qpWvlWOqdjuiBsPadB7pnthXG5lfsZyLjBbF4I/wGgWoM8q/tPXFLEoh+2cImA3lwl
         C1kbtipKXMkd5gbbFzZJDVZyFre1uQTWM6YZf3p6UwEqcoTvT5gwvI9vLYcVJMCRsCzm
         P64Q+n9LA/5zGa9Dyz8DtPSMDGus8ms6pFFV6MfMS8lHuXLqV4lQX5BKuSjT2biVc5Hy
         8JeQ==
X-Forwarded-Encrypted: i=1; AL+hErF6gWYqRVS65LfRxoyrMVQXeHlexJnpAqdJQVULaeA+Dyv2WCKaL1d7HReBdV+Hn4dx5g8O53Gz3AKo@vger.kernel.org
X-Gm-Message-State: AB4q+uHka3RQblCao4cPsGFVlAY4OFLM9eXKQgGIIRy0SH9JDmWVxLV8
	ioygS7IYDpElIJU6CkJjD4eJVCWDGT+Ytvvc1i9JtcDTvwdor6hEWRfn
X-Gm-Gg: AZFdTZd5Fac/R8cPr8tsTjjLfK/7yKa9wN/iPag25Nb8yv15o2mFnC6drneN0G+mV3L
	R1sV7xmkNC/tb09OkeX+kqbGi2zPZGjP1DiWKm/CTSVN2JKwFXKOQxZpyExrJWGsvUGPMzySixE
	VTfddjjwJMa/nkMdFLYhVaMGa/t608u6A+9bj1BkMKXlxzQZknutTs4iCk1rdc/X4iZHtxOxDvj
	1gQ/4xdBUXV3jkYcQZVKPkUu7HxO74rcEmavNoXM8qZXLDatsM+0z8XaMxtnpiEDroga5XPHopf
	gv0/xEkWCAh2eVmL/+cz/L27aObQoWrfUePlkOmZ+4VNJE9XG1fN0GT7vDbhGdklk8mCwQbBFEa
	m8kMJmH4eN/HVKQV1IdUazo8miyQ1iB0B+13SA792q2dL9aFpiVJ18FWV9reqALKbPl7rr1Nf/K
	RujNKbUKxlYO5+HT2X6gJVIxLQsC3uPSk55GgDasozTLCg7HWna6Q9t3YLY7VHuch5NTo4Ya9Qp
	//Wf1a5/IjmGrFhBn1Z6NtZCFYH9I7rNBmVZKLpNk4J8rA47N5yoLxRT0tMSEcSMsnIRjARFlLb
	LbA+4A2YkA/qX3g1t+n86m6iFm29Zg8qTN/sqBzeLsgSSrDdYMdztPnqOI42z3vMknWECp+/9v6
	c9gMbHITx/qmgHVJZqWFe0KEgkCl+QriZtjb90GppJayBvdu1E7SSK3Y2kA2fZb3mB3aukXwZ9w
	EUdVm9
X-Received: by 2002:a17:903:3d0c:b0:2f7:62cc:973e with SMTP id d9443c01a7336-2f772270f37mr45425665ad.73.1798029550400;
        Wed, 23 Dec 2026 04:39:10 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51b5f8sm93081175ad.65.2026.12.23.04.39.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:39:09 -0800 (PST)
Message-ID: <5f992ce2-f769-45f5-a9ad-0ae6d887d3b2@gmail.com>
Date: Wed, 23 Dec 2026 13:39:05 +0100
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
Subject: Re: [PATCH] rbd: don't load object map for a snapshot of a clone
To: Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>
References: <20261221125001.2472480-1-idryomov@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.lee@gmail.com>
In-Reply-To: <20261221125001.2472480-1-idryomov@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Ilya,

I tested this on top of current testing (52117d176e39) with a KASAN +
lockdep kernel and a vstart cluster, base vs patch.

The base returns wrong data after a flatten for "clone@snap" and, with the
middle image of a chain flattened, for rw, ro and @snap mappings of its
child: zeroes once the parent image is removed, parent HEAD data once only
the parent snapshot is removed. With the patch all of these read
correctly, also with the reads running during the flatten and the removal.
A standalone snapshot and a flattened clone's snapshot still use the
object map (no OSD reads for nonexistent objects).

Two points:

 > @@ -6938,15 +6941,15 @@ static int rbd_dev_image_probe(struct 
rbd_device *rbd_dev, int depth)
 > +    if (rbd_is_snap(rbd_dev) && !rbd_dev->parent_overlap &&
 > +        (rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP)) {
 > +        ret = rbd_object_map_load(rbd_dev);
 >          if (ret)
 >              goto err_out_probe;
 >      }

1) This leaks parent_spec if the load fails and the parent overlap is 0.
rbd_dev_setup_parent() sets parent_spec in that case too, but parent_ref
is still 0, so rbd_dev_unprobe() -> rbd_dev_parent_put() only warns about
an underflow and never gets to rbd_dev_unparent(). The base isn't affected
because it loads the object map before parent_spec is set.

To reproduce: resize a clone to 0 and back, take a snapshot, remove the
snapshot's rbd_object_map object and map the snapshot:

   rbd: image zlk14526: clone is standalone (overlap 0)
   rbd: image zlk14526: parent reference underflow

With a counter in rbd_spec_alloc() / rbd_spec_free(), 50 failed maps leave
50 specs behind. The same happens when mapping a child of that snapshot.
Calling rbd_dev_unparent() before the goto fixes both cases here:

         ret = rbd_object_map_load(rbd_dev);
         if (ret) {
             rbd_dev_unparent(rbd_dev);
             goto err_out_probe;
         }

 > However, if the clone gets flattened and the parent snapshot or the
 > entire image is later removed, reads that previously returned and are
 > still supposed to return parent snapshot data start returning zeroes
 > (in case the entire image is removed) or parent image's HEAD data (in
 > case only the snapshot is removed).

2) The HEAD data case is still there for objects that are all zeroes in
the parent snapshot. librbd doesn't copy those up on flatten
(m_copyup_is_zero in CopyupRequest), so the object doesn't exist in the
clone, and a mapping set up before the flatten still goes to the parent on
-ENOENT:

   - write zeroes to object 1 of the parent, snapshot it, clone it,
     snapshot the clone
   - rbd map clone@snap
   - flatten the clone, remove the parent snapshot
   - write to object 1 of the parent

Object 1 of the mapping now returns the new parent data instead of zeroes.
A new mapping and librbd both return zeroes. I see the same for rw and ro
mappings of a child when the middle image of a chain is flattened. It is
not a regression, the base does it too, and it has nothing to do with the
object map: the stale part is the parent link. So it probably needs a
separate fix, but the changelog could say that this case remains.

Thanks

Xiubo

