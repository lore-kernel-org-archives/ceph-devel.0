Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665692;
	b=Wc0/4IwCc9wxP1mufN5VjDl1+9sESXXbF1m1yGU1OXFerLkXmS4/qdD4I+3e4xGoFteY
	 iRxOJlq2fK4/KYef55jnrt+0Mlr6SyUrV4xCjwe2HnrqXzYvpva+wwTnvhg8Zsfve6p2A
	 i2Vad/lR+m4s3Egrg9KPCjTU6jyDK585BlFLcHj49/QRlR8X03/cd3hUEXAzYXji6Issm
	 sqPT4o9flQ5AqT+wMhE9qbmU4ceEtsxtNhFXKuwFSH9hFZqZfQy1EMXGxnZJ1GK59MAoi
	 voU8JoMrPI+FPllBQeYbhOwAIGTFZ4NIoc6rR/jQ9pRxopEgIiRI1/YnsFcsMTOezPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TmMWS/J4o/73A7sRhSQlYjAfi7kXMjwoHIPoaL6lXks=;
	b=C2D5zrpTedfsa/3orNuAhUCl6yOudR+p4g0EjRIvmXToxnc+Ota1/cXZPMsUIZqmv4PG
	 q+fzds3aKyXkRYZrc/ke6qv1u9w+QJv4/FkwjbxdG3UkqyDppZudbZdzR4KlvtUBL5mqa
	 7apJxDhpWjrEmCxgUJ8XMGv80t7Rr9+OrcPHPON66ZCHpnsynRhquuptfJu6S9Hp/DJVd
	 OfdyX8lEBYuDSRc/wBd/o+ak5At9DprddbY0oeU7iEV66JRU3Q109fCUHMxH3wnGjv+JX
	 /vFXXKQfvBOpwprH+fjoXyrjOjYOBKSKC96Gzu3RMD9RwVAlDV7fsDV7BHQzocdmx4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FAzpX0zq;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BC8606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 07:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=FAzpX0zq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c521de65d01so450007266b.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 23:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797665690; x=1798270490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmMWS/J4o/73A7sRhSQlYjAfi7kXMjwoHIPoaL6lXks=;
        b=FAzpX0zqnT7H07flEN8dLjgHmTYnGuliHCv6DvM4y5JBizVpyu0WORJy5nAWON6Y//
         eST8ZlhfYFr1Y8NGKHuN6st8dUEn/RQ7bE4lFubgdb1ONtSqyVMXpHvvEHUHUJabjUC+
         b8eAK7wPZAyJBUiXxkAIM7bhNE9L0JcAJ3xWtVkeSBBT6/eV5gsfIlGijO7OyCqUrCUl
         QRvts8IHzxmEWXtAuVyMkJGLCyJKV18oHNZj1oLuV5hDS5PGQgmXZ7WYE4+hJCY1F4R6
         BKMrkKxp5heGHbU14RSB06UpsSOyzE0Dk71RFRnqKZYElwcKRh1Of23JzJLcNppPOtfO
         hkhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665690; x=1798270490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmMWS/J4o/73A7sRhSQlYjAfi7kXMjwoHIPoaL6lXks=;
        b=tp8cDPF9YR2LKqomM1ElNPScba+k857dSIvyG2EA4kjcEPtDVBSFYSCbp4ZEfcEaRa
         +dpKF3tupJIkQ29RK99NENC7FssxTR8vJWPM0YZ0A1ZKyX2Ky0ju2sagWUXunX2rbKPH
         aQF80pFjrvmaZFFwO4SDLBTLIk4BD8avvRQFjE28gIj0h90osWefkvLHV58/cFDg1UJZ
         otC/TwwzFhNDk5uCNNnw6MSaRuhKQUudoAkfucDZtCwkGe2775Trb9G8gB97BkDmMs0P
         VpIyKG/jHoUIHsMAwxdLL8T8sO9F4xgDaOMjgcB/Wr2P1H6Bf2AUzroHIPY8TPS+WMuc
         rEuA==
X-Forwarded-Encrypted: i=1; AL+hErH0Og2Fo9Xzeqq9PiWTeqUFfuwEEY/Y6jPKSC7gcP7msf7Ttvuf5qz+nvQEVIr9Tz7DYOefevVklN3k@vger.kernel.org
X-Gm-Message-State: AB4q+uEcKeerJlnzZzcdYXhHd+Rld6rJno+I3YSyjy/1zvI9QR/GG7MC
	8OKEzObTeV1saaLMTjjf29tbQK3YMoDdeBdonfb8xHQsT+fgD6VmYKZJXdRUVcU+2YLaRzEItSo
	6MVaKi/XYkA==
X-Gm-Gg: AZFdTZf4gJLciXWAkyALS4yrtdrLx0Gg96X2xOv4+fDzYIjF0+OPPygbVzZhuBz8LDx
	6OF6GHxVNUVPpWCvl3KkgzDBNEAfH8btzINDOjvW0N+aOMkxxl8QRDSEJC2s8qQJjxqcyLYwkMG
	8szJhR/MigWULW5A6h2JPa25DJ8fnOGzwDyqY5DLra/zL47m41auHzpr4J74jrN+CVRqvWAQBGB
	YjXPG0jo6JlxD3Up84tVA7eqBGe2Ub1T1ctMPssLy8xLdgtN9VnvFUNZGflY01AeiBj9IWyrFz8
	EnZC0kEVkLXzYhCPsJ8l7bOuw50++WZluNaJsNbrVj+pjqWhopdsE337V+h6NIL2rbPKs74uHiD
	BmRXW+wbRGopIE3d1kkreeJJJ02qfiSGdXywuEkekgJXFtTwbIpwZpngY5FIWV5b707Gpi5zrxK
	f+YSQFPPL6UQqjZHaoJCSobv9JWvi1e/51r/c6HhdT7zOMqAprrRmG5yO7SeR6Nuuxak8FB6LqX
	GQees8nz58SVBLbRo+NpMdRiVNAIRx4uPH6Bdh1GYUOInSAK78dpEVtbPCq0UlJY7kQtNqidfUj
	deEZjj8DlTQP6dnM0vV09YEh+p6swZl6W9jehwSPGW509GwF/2rLrqPI7ExNCWe078/ZoFblkQf
	YJUUQJYdiCke30BoJnn0QxSMOolvw3CtwVnXnQFM42vIPj/b6vYmfRTmfachfgsrE3j8ABXMw1C
	YBv3Idw2s=
X-Received: by 2002:a17:907:d26:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c599c70735fmr35655966b.43.1797665690554;
        Fri, 18 Dec 2026 23:34:50 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm648277b3a.43.2026.12.18.23.34.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:34:49 -0800 (PST)
Message-ID: <9bcc0551-9cb3-445f-b009-abe2f700967e@clyso.com>
Date: Sat, 19 Dec 2026 08:34:45 +0100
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
Subject: Re: [PATCH v4 0/5] libceph: support pg_upmap_primary (the read
 balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
 <20261218174637.4045100-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218174637.4045100-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks, that's right, and I could reproduce it.

 > In 3/5, handle_backoff_unblock() can send a new request that
 > __submit_request() paused because the map is invalid. The unblock
 > walks all requests in the range, not just those held by the backoff,
 > and send_request() clears r_t.paused.

With v4, a krbd image mapped with abort_on_full, its pool over quota,
a real PG backoff (osd_backoff_on_peering, the replica of the PG
stopped under nodown, "ceph pg repeer", a direct read plugged by it),
then an incremental failed at another pool and the full maps failing
too, then a 4 KiB overwrite into the existing object of that PG:

   unblock osd1 id 1 tid 220 write paused 1 contained 1 invalid 1
   send_request tid 220 osd1 write paused 1 invalid 1 e108

The write completed and its data was on the OSD (PrimaryLogPG only
stops a write to a full pool when it adds bytes or objects), while the
map was still invalid.

In v5 the resend loop skips a paused request, as kick_osd_requests()
does; the map that unpauses it resends it.  With that, the same write
stays queued at the unblock, the plugged read is still resent there,
and the write gets ENOSPC once the full map is installed; the object
is unchanged.

The loop sent requests paused for other reasons as well, so this also
covers them.  With "ceph osd pause" before the write, or with the
write plugged first and the pause set after it, v4 sent the paused
read and write at the unblock and they completed while the cluster was
paused; now both wait for "ceph osd unpause".

Linger requests are still resent there as before.  A watch ping
copies the paused flag of its watch, which is set while the pool is
full, and every map scan sets it again, but a ping is only ever held
back by PAUSERD.  Skipping paused pings would have left a ping plugged
by a backoff queued on the OSD until the pool was no longer full.

Thanks,
Xiubo
