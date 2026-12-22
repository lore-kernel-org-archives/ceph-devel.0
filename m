Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905721;
	b=ueijnmPT29hrey1HVYnBDQ3g7GwUjkt84JpJkD81Ov7+RKJA/DrfQNGGHDC+ZBT7yY3G
	 C9hIKOBaavHIdUKwxmk/+iBj3ouHwTaPjr30aIsXg438x0/onSGtw2GzoQVZmTeQ/lE2I
	 jmuW4PG2lkdpqTqfZAjEGbuBzoRK8wWjeDbQ7cEz810Ag3O79y1keva42i8ZUNu5wHN5m
	 eXtjfRhsOUoZAYYwlNhjMOVSaHfnAuLDfNGsCk3aPrOqkEIt8PNSEMUuKb9vklZghVtjv
	 FgVZF7w//oRNenq3LbTGxlsrRoRbo4pO9U8zvvT6UcJo2zC0KChapGDX3r9A6oX8s8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BrAM4eVlldYOaXri5YDnE8w7SxwnKY6pl7noytlhMWs=;
	b=l9YpejO0TgYTxTclgL3tIIjMG/ucGgTW0Jw5jkOpS2qdhHS6HglaexZLsONGyK2AHvJJ
	 DVOGyJtqN7FJYm/xvTShZZ3XMFhOmnTmvWsMbKN+sJhlNqhwlsLS4gf9we/axlafcbKHC
	 AIC1EVBxoML0nae483wscBh9AyS0EwMuFPwiNoyzy3Qf4uWiRF4qAfiSE3wwZfyn0/eDV
	 +XF9AtTEOOK7TGDpSsJDricgeJShp8iw5a4BwsbZzJ801rsnB7mW5s6Q+sbnBfsgaC0DT
	 9CMIXph25kjJF47GGvxztIW0jdK46cSa73eHHWDlMHeD3nmK1/+GYWgiFkU4uGN2zJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Cwot7g57;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B470606A31A
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B470606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Cwot7g57
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so2039895e9.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 18:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797905719; x=1798510519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrAM4eVlldYOaXri5YDnE8w7SxwnKY6pl7noytlhMWs=;
        b=Cwot7g57Rxcd8V+k0GiJrzSimJo49kQuJzOuOGvI08b9mHJaN1dGVTuXRYyvjyj+e3
         KsTnQw9Nb0zGHwkERSDpu5EVr0eIk9cfnP40yEb6/nUZrnNfv5Bbw5nJ8b6oCvxjqQoy
         r7vSuhf2xFSe/5yM2/0WBBMQ/XWyisz3GBzTyfX5afWli8APgu/H7hpayiqG4q0gLdj9
         xQZY7c5VIAL2og1NyHPVtR6xaw/yoG7fBALAH2etyub4K7oGWMykBwNMN6IdVfnvmCTD
         16CFgqLcK5fNs13loB4zD2/5BDc8nbY9kBjw4oEoKZZ24pvSV/VytG/zdXSFvw0hozF9
         y9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905719; x=1798510519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrAM4eVlldYOaXri5YDnE8w7SxwnKY6pl7noytlhMWs=;
        b=aSyfy2eEBLdH6o6haqPghvcwDJ6vYDgx683//7glUjvwRj6lWB40QOVZVNtOUOJmku
         aiw5EkjncfhmQIonVJ5QIDrCvIeRsZGtSDIJwqzWxL4TloCAqRQnYTByvmB2lYCSCK56
         2+4ZqN5PgA+Um45TDYObtqrcHMqm1FUTPMAhVuZneXERPeHoIt3SqvgKLbv+YH/y3Xci
         hjf0jSKSiiRx9DOZzkblxD5mqLWrs8ZyymMyAK8/H6zGx7Z6S65G2XzsUEkn5CuLa6gk
         Swgayb6QE6k8pMUgef+R2Ih6ChVwUbDKpHylBcKAwZ3bs72p41sw6meE/sS4PCWU1MlD
         fR+Q==
X-Forwarded-Encrypted: i=1; AL+hErF0fT9aOc8KpbKpc7eju8cs0ceB0ONcpCxaJPecoHjSzw/wJ5Pxw3yLIB8FaUgbPtImiQq3GCZFYPZ6@vger.kernel.org
X-Gm-Message-State: AB4q+uFtLl8NzMkfThjEfXx8ayAZ1GGxpEuePmeSrLbusP01eiMqcQet
	UnSgJZvrW4mVonCJjCynXyvKIYgHP+s90ZXUIB2X6CwXwjbRRs6SSKmidZhNcWnVUJY=
X-Gm-Gg: AZFdTZfrLe7WKpUO4VY3kGlzVXAJu3rnf+qB7CvEDOGcF6rtKvT+s9nW8Og3W4teuYS
	aC+IEQrHvts1U+Uqajb+kqWRP38F7UNMREwTsOGOW/GKPVU+o0ffQORCb1dEXAgJjtvGZkXWcKV
	Oh53aCGg8Mg3TJq8j+Y/qfZiReWGPqYKXd2ViXyzfUeCV9PWxF9iLoTcvHzoYEnHYSsMUjDHw4a
	sUoBfUZA6PW6a84UVYNLnQCBbxdyvXO6t9qwWAEHZx3DU8hHNGCsUVLAo12yCnOf+UNOH5IDqwv
	E1bIV//bne+zJcbk9NNyrFsrbNNpulV6fFvbhn9X2kxpshJLW0x7Jk83cmm8JQ4kotSk1SXgZ5Z
	tIeii+G3VIxGEXP1xAMv0jdJJxw4y9Ssn+KZL15sFI7HeN2H/l8/s2T7UaDbRJEYrRttlF+UPto
	XoM6oLvUjDRqhm4Qbc+BrZ/qhIT9rFqmf/nihffEJ+dWjoX/oR8DA96Ko8YD1BU39Gqn3gnh/NU
	kRXTTTBBn1TiztJPn2yMaxI1+P48kqEKHPPmr/6V8k8+9vNnQ/VnO62Sex4woC/86WVFIlPon+y
	QO88mqNXZ3D8PUhR0MIFZXnu0jM9NVnUi1Q0LkWBSA+F75GpaV6WzY1+XYmMYmXREs4IPQKrs2U
	n+/X3FMbEcAQ3WrOYnCcnkvViBCx4ykqvaYL7s2zceMVefDmx7WzINLGrLl74SGvWBGfp/DY9om
	bkzW2eDZY=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr9272525e9.33.1797905718797;
        Mon, 21 Dec 2026 18:15:18 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm26133675ad.62.2026.12.21.18.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:15:17 -0800 (PST)
Message-ID: <68fa9cf8-e86d-4014-b890-20cd390e8de9@clyso.com>
Date: Tue, 22 Dec 2026 03:15:13 +0100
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
Subject: Re: [PATCH 0/4] ceph: writeback and page cache fixes
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
 <20261219134045.3863533-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219134045.3863533-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Dec 19, 2026 at 09:40:45PM +0800, Zong Cao wrote:
 > Regarding the "Not fixed here" note on DMA-pinned folios during
 > writeback: the same window (a synchronous O_DIRECT read into a
 > MAP_SHARED CephFS mapping racing with writeback) can also hit
 > BUG_ON(!ci->i_head_snapc) in ceph_dirty_folio() while holding
 > ci->i_ceph_lock.

Hi Zong,

Thanks, I can reproduce it on testing (52117d176e39), with sync and
AIO O_DIRECT reads, and your patch stops the BUG.  It is a different
bug from the ones in my series, so please send it as a patch of its
own rather than folding it in; it applies on testing and on top of
the series.

 > Nothing can write this folio back once the caps are gone, so the
 > data is lost either way; this reports the error instead of crashing.

The caps are not gone here: in all 32 hits the inode still had
pAsxLsXsxFsxcrwb issued, with no dirty or flushing caps.  i_head_snapc
is NULL only because the last reference to it went away at the end of
writeback (or at the cap flush ack).  So the patch drops data the
client holds Fb for: 0 of 16 pages reach the OSD, -EIO.

Since ->dirty_folio can't sleep, it can retake the snap context the
way ceph_take_cap_refs() does, with a trylock, if Fb is issued:

	} else if (ci->i_head_snapc || ceph_dirty_take_head_snapc(mdsc, ci)) {
		snapc = ceph_get_snap_context(ci->i_head_snapc);
		++ci->i_wrbuffer_ref_head;
	} else {
		/* your drop-and-report path */

where ceph_dirty_take_head_snapc() does down_read_trylock(snap_rwsem)
and takes the realm's cached_context.  With it all 16 pages are
written, and a 60s race loop with snapshots taken meanwhile has no
drops (7 with your patch alone).  When the trylock fails, the folio
can still be dirtied from a work instead of dropped.  I have both as
patches on top of yours and will send them after your v2.

Separately, the realm's cached_context is NULL after
build_snap_context() fails to allocate.  On testing that hits the same
BUG_ON() from a buffered or mmap write, and oopses from O_DIRECT
writes, chmod and setxattr as well.  I'll send a fix for that on its
own.

For the changelog:
  - fsync() on testing returns 0 after the drop (fdatasync() and msync()
    do return -EIO); patch 1 of my series fixes that.
  - the folio stays uptodate and clean with the new data, so reads on
    this client see it until it is reclaimed.
  - any pinned write gets here, not only O_DIRECT, so I would not say
    DMA in the comment.

The Fixes: tag and moving the dirty_folios increment look right to me.

Thanks,
Xiubo
