Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541758;
	b=ctqeQnlqWxVEtUyUrt6SSNdph9jlkLpslpWLHMypnafQt2y2ikFsNGviLaddk/6kWG12
	 9CYB4eLZOUBNazUcqPu06uFsBF3dglInCLi/veIyBTGfCHAa7EvjhmBl3iN1+EA69TpOd
	 +kc5kouocDzUJchaf5M9Gqa1cAgvqWfQTS+mZ/luGmIfa2OY9PfE1c1VnJlQG33wyKTlU
	 nZ0SePPA+Xyyux+2YQz7kDGxDT1DlCa798Hg53oHf3gt01wB9yfJ/GnLxAD++Ow43BJyi
	 jn5pJKpyzHWtch1bJr7nqRePAoIU2SzNfCKH1tLT1pbGhvbzK3gGcAShyqonnp5otQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
	b=nwQ4Jiu7q1BWGP+qfNud9xs4H1vskXyaKRgUB7HQNiPYW5mch6h9DH9RlO/+TpHK6v/d
	 gAvSE1/LVhZBt7mW6ecZsGeyGBeu6xbSWwhB1XJTk/mr0Yaz2boliU8dtHtHcDsRiRJX1
	 DQmA+jrryK+C/ihjUFlnIGjRUpQXR6CQ7Rf1e4uRpGmQeDPi1z4LbC7roNd2F6n1q+ccS
	 PR/2UnHC4mvDjcaPvioX/ZI7WQ66TgJThiVqW9k2maItIpKONCWgax2v8eTGsDMrV9LdA
	 lQhUmlbb/vFDUnmh623s5x4Bx0pfdY387LOFVXcseGr8epS24mEvtAun/E62Aqpf4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="CicMe3d/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA33606A330
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA33606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CicMe3d/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso43325375e9.0
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 02:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798541755; x=1799146555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
        b=CicMe3d/vck9srC65mvdtZ4EW5jenBW3V8Sbb3bt71maoIx+XKO45tgpcNog3l2MOW
         3UOmGuhrkO53KX5QAWYDqMYhWj5IZ2KL7zxWuUOMgeC8xAXHSDOjIPvlFznhn5XvyKKM
         jmqxsSJ9v82kCzPv3z0SkuJ/JIxjbmo2iQkUJBWRrPY/JEIRy4thN/+cZgWkqUyNYZbe
         mUZr/cQPXZEqlQK9UBhWX9FSZ0c8A2wCue7ZoRXv4hLrIlvOEklQWRHblk1T7ckWX/3V
         D0DcdGo9MrT5TGM0K3Wff0mTyMD4rWdt+HA+I3RUXGRmqvTvSmgpq850h+sy72mnJosy
         S2lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541755; x=1799146555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
        b=uX/TStBKoygd3srhXcSm9IRzX9EUl1lqK1XvjFi8xiw5gCCd/VqLKvid+1xKIA0Bab
         NILYToegpuT8illCvpMSIbHKBRyeFVcVtkzJ5x/NJv+brtBbNjvoZNjv2P9OQm0b7pwr
         h/o31xSqjnPOEZqC0T8tJ/Q5KIIyUWjNjI1uEkSx31LX4TXiuC8uTdEdayvArA2xZ9Jn
         xSWMbt7TE8pV4mnc0e94rDKStQjzpke/hbUtnA9Hn+ggnSKD01Ab8L5PYTcTZ/OMwf7K
         JrL/mMUZq7sMnfCK6nVITgG4fRrO/rbNTLa0potUUshV0esaaIKyTlZkdk/wL538P1CJ
         S8Rg==
X-Forwarded-Encrypted: i=1; AL+hErEokPbUAG8BjrmHL0tlvIC0S2PauWUqnOpFc543e4GJ4B6fTOlSIGAEEYZX3S8LC3tXIEwpDNhSr/4L@vger.kernel.org
X-Gm-Message-State: AB4q+uEVPYNk3cdzS20HvpVBVJwthxZrBhYCIOdE7qhm4FoEacoxN/U4
	/YJpgQptHA9NApg8x2IaN3YjzViUvYOCbDA6qZZIKB8PXSA2K2hVK0XNZI2FcowN3ic=
X-Gm-Gg: AZFdTZfEh3NO+j/rMCx8CyqgxLs6Tg4bnkKdRF5XGU+NouyU0I8myqDs1WxFcK4eE4w
	IIohH8tWkZVfQWXocLCfWqa2q9ie07JVw6uKFLQ19tTzvQlk7lUZZ+drFO8IRK8fsa3u8V0+z1J
	rG4wSSWV3kGKk31MmNPjQJi3KqbIuqmIUYdDgUNuY1fDQ5zOiRWiDW0xqG11etYG3S58DhU5rWH
	pOFGFCwTB10+g1QzARLZ6l2lqNNqlzJl36Fqk+cWJDQ4MHI3pjHna4G5nX0fd6752c0QBpb+7Sz
	yWJgUsAGcqRQIRG/NB2xLnoIBbig33hcGn2pFGSZFJdKuuW5UwTL3N370zL5OH0W1aki2vnvUiZ
	BmIbb9Ke8/4Ztec+PPhQu+jJRbyP9YZfX0bi7DA1AnbQB2SH0mbj43nKgu6k1CLMd2GeHufS4YB
	7uqsb6vsaRe4W6K9sFbpAaQrgK2TLQqewA7fV6rtMIwfYORnBNdJ+gn9XHJjHOiwxMrS8vb0EFW
	UNCEBpB/zcrhE9YzT1FVN5akqSdDrzFA2XzPKoDc8exekNuG6UdPwKOxhMr9OgB3RK1sYxHlYaK
	ZSQ8BHNAUGbS2dMlflYwXlz6LU4XdJzvnt3NVJ5zj0SUa5YTH9eKtAKDIFEBEF1WRcNcWmGHM7d
	gkFkGa56hqnAfvHUg14a26olK4mX4e11SdCM87AxwMu1tkH7oXPnRNS3vDFZ818mRhcQDpCmOLW
	hTCi0B
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr349622875e9.25.1798541755644;
        Tue, 29 Dec 2026 02:55:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm14985995ad.71.2026.12.29.02.55.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:55:54 -0800 (PST)
Message-ID: <353fc8fa-0e4c-4e16-a91d-a503ba8d3b7c@clyso.com>
Date: Tue, 29 Dec 2026 11:55:50 +0100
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
Subject: Re: [PATCH] ceph: invalidate fscache on writeback failure
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.  I tested it on top of ceph-client testing
(a4e6d643554f) with KASAN and lockdep.  While the file is open it works in
both places: after a failed write (-ENOSPC from a pool quota, or -ETIMEDOUT
from osd_request_timeout) the local client reads the old data again, the
same as another client.  Without the patch it keeps reading the unwritten
data from the cache.  One case is still open:

On 12/28/26 09:18, Daolong Zhang wrote:
 > @@ -1297,6 +1298,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 >  	if (rc < 0) {
 >  		mapping_set_error(mapping, rc);
 >  		ceph_set_error_write(ci);
 > +		ceph_fscache_invalidate(inode, false);

If the file was closed and the write fails more than 10 seconds later, this
does nothing and the unwritten data still comes back from the cache.

Nothing keeps the cookie in use while the OSD request is in flight: once no
folio is dirty any more, ceph_write_inode() drops the use that was taken when
the folios were dirtied.  10 seconds later fscache commits the object to disk
and the cookie becomes quiescent.  __fscache_invalidate() does not touch the
object in that state, and the next open() finds it valid.

To reproduce, with "-o fsc,osd_request_timeout=15" and a file that already
has a cache object: "ceph osd pause", make sure the client has seen the new
osdmap, overwrite the first 8 pages, close() and let the flusher write them.
/proc/fs/fscache/cookies shows the cookie going from A to - after about 11
seconds, and the write fails after about 20.  Then unpause, open the file
again, drop its page cache with POSIX_FADV_DONTNEED and read it:

   this client     new data in the first 8 pages
   other client    old data

I got this in both runs with your patch.  Taking a use of the cookie around
the invalidation, as ceph_fscache_resize() does, fixed it in both runs:

		ceph_fscache_use_cookie(inode, true);
		ceph_fscache_invalidate(inode, false);
		ceph_fscache_unuse_cookie(inode, true);

I used the same three lines in write_folio_nounlock(), and the cases that
already worked with your patch still pass.  Could you send a v2 with that,
maybe as a small helper in cache.c?

Thanks,
Xiubo
