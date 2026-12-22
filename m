Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935950;
	b=ntz+18w2JhoeVM0qLCX9BYvvX34SxDbM3kehuxky6cN5CNDOUETsvMLAMwqtmDKqOIxY
	 r/v9D6cwNhpaVzIyoteMIoa45EVdGSjFX9Sb+61CXOD7dtxX1JRzUJdNJcpvvX1nm3Sfk
	 N45qoNftJ9fQrmKVeD1RxJwWi+XieWS0E/+BazduRm1ixwopAE8yItqB117Tjd/iSYlIN
	 yV9lPArrF3WsAsR/eZP+tD/Lbj1eD643YGcW14i4ahXopZrhMC0GbknC6plBVvmAk5qKx
	 sUJDAzRhBpCx9zhK9SJ3h+bff1ogKmCP1PWjrM9ofq7v70NmTPt9UjTnMPoDp9XbZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
	b=TmYcXa5oK6juiIMTyUk+SIEGLJR84vvsMsa7or0WTUSK9kPDf/yKLhiPxVroS9c2SxJ9
	 m/w4YsclQKwS0rY0y68xixMnptouqrHq8tIS/BSpmeTxWrM8HJQsj8rHGDm2DIMZ3Ucf0
	 tDfu2tihDOj97aCKVHa8Ke9M7mKkqtoWnsiwovcmsJi6lqSBGSNnv7SxwlfpGHUMC4eMq
	 cwcEuY2x1+iFbPG4kKLQWmrI2YPOfY1hYRJWh87kLFHts6hoqvkJBP1f+ygDyoSXAOw6u
	 KRrKsmDWC9to2LnHOHXm4wiJXoBRBeGC0fWBkGwfy7/Dcn45E5zr1yaJr6vtBzVOjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mmZU5xJC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8C2606A333
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 10:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mmZU5xJC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5727345e9.3
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797935949; x=1798540749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
        b=mmZU5xJCMbTjQgLIpe2AbZEXOgnzR5MSLG8t5Yf119/9al3AXyoW7nHRrBA/Irqa4c
         Ilc4bVkAV9Mm6COstqO5h26kuIqZZuG1DxVMjhsQhT0AbUY0oN2TE2zu73NREU6pwnQ1
         5MtWhUoFMsIfLU+WgJ+4BttDbAbzF44GqAOYoxNVNs2UpzRPO3jZTlBdr+EraMWvJmBw
         68MUVNVgusceiBjpglJEsRUymctPShIEajIdwytek+vK5BO6HJq8E/WbGxTsmJlheAZK
         F4bz9xKJ4s/aCoQr+thCc+l1ht7GDrUhnXa/w02kLq2ELx7LbyMnn5eSxNlEi8qpJ03A
         8bXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935949; x=1798540749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
        b=SCl/gssYQCs/6ylCjfppCZdmDAiiUHMkbPd0wpqj11N+JkahLBdISBnIiUPx1lBxvy
         ujNHxTP8XAQv0I1hBi/aYCeiFahgwGT0dI1+ZI8J1a/srR34BpuqqwL0WQENwdyplFbe
         wVdtOEr1PtFG5tIzrpKQNP4+WFECMZEFYr8HO3WPBrSyG3OzaiWM18BpEtS7cDEKiAOY
         RQeZ+K1y8jkEfZiUBRZdipPgDs3bPQvcRUGxDzgE0cV4/KKevIiavsyvNQq/P0qq5zN6
         x2WuzgccfQcFqY+sgJOFdPX0Rl1+gftmRKkdExhPMM2oN8TfzIO3V10oqLDrTBgm7/+X
         gpvw==
X-Forwarded-Encrypted: i=1; AL+hErGUa1QrKrJDWhVDUC40C4CVZfHVfjx3iuDwMynqc4BHyYYpu9xz9CfzoeQb6zCLTyXPJp6T/BmKhKAi@vger.kernel.org
X-Gm-Message-State: AB4q+uHphwGpsJnXLT14w4kTbkbiZYjGY5THM+gNlVVHIiLeTBSV7Fbn
	Nl1sDNaEsuzncF/mpGdunapNdE6L7l1tUQg6rv6zub48ropSNU6yds/kgfZgImp3X/M=
X-Gm-Gg: AZFdTZdOqZ6uL8gIMCkXnobdJdEjp+b4kKUsLUmlUoPEx8xg3pD/IEiJFS2CpcpEuMu
	lUpzCJDlSP7vZBRST893S7XWqAdNrcwpmc15wfp52GaQTPDllzOAjYnk8PDlUUWYvyix9uhLjuy
	Ye35gS1P3XUlerdwS5nYK3v15Fkw7+usNG4UEOro98pk8hB6VAO7Zl+ggvdXyV6usdmqp61PBv7
	ta/gIcKjanBQItMFz3IplPvKyWur3dA6aDcY5NtxI+paB0Kr/c1KCDgUaVS9dBQiq8syvB2cMqQ
	j77ocSxtqnZU9gdbcyYVgX5Y1lsZtSsXmxVOqNX6H220MEkDrpdXnRbTKMaDxrHFJYAqVufsjey
	m9l8LAYz86G6UzUQXKCBxP094Uxa1ifmnHEfsTdU/OE8Qi9FTa45qd8zxE6NvXSwpcK9uO8znym
	gFZ8Pwzm3VzoAO8jjGdOoIIT54kATM6S/WjIPyLEjW0avqWw+pZxXzhghLsMBh+D14hP6XDan3R
	oNdKWgVtSRFBkH0K9lqG6iEJkqHu80OX3OCrg0qJ3Xb5DR7JAVMHlw64HvMWXr4vFCVf/uCI5x1
	0bYWl/GSnDOF5BzF9g859WYgUP4eu+bevh99uOHIXb7ONGvtyrj2s1Vu71/xZprvH+uMDgJpPFA
	laheMaI8UGxing5uH/SdKf6oCeeXNCb0Rks8ueZ9pr58wgejJnwxQRT0xW1RkNMYbmSoTKraOKY
	Utf+qJzzNn4/1zqkRZmCRDG1GCyqg8
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr27142115e9.34.1797935948900;
        Tue, 22 Dec 2026 02:39:08 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm58691965ad.70.2026.12.22.02.39.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:39:08 -0800 (PST)
Message-ID: <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
Date: Tue, 22 Dec 2026 11:39:04 +0100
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
Subject: Re: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap
 can't be exported
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-36-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-36-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 08:51:40AM +0100, Max Kellermann wrote:
 > -	if (target < 0) {
 > -		ceph_remove_cap(mdsc, cap, ci, false);
 > -		goto out_unlock;
 > -	}
 > +	if (target < 0)
 > +		goto lost;
[...]
 > +lost:
 > +	/* nothing can flush its dirty state any more */
 > +	if (__ceph_cap_strands_dirty(ci, cap)) {
 > +		mapping_set_error(inode->i_mapping, -EIO);
 > +		iputs = __ceph_inode_shutdown(inode, &invalidate);

This loses data that the base kernel keeps.  The dirty state is not
always lost here: the client session is still fine, and a later cap from
the MDS becomes the new auth cap, through which the dirty data is
written back.

I tested an EXPORT of a file with dirty data while the file is open for
writing.  Test hooks removed the peer from the EXPORT, or set it to a
rank that doesn't exist, and dropped the IMPORT from the real target:

- Base: ceph_remove_cap() warns, but fstat() shows the right size,
   further write(), fsync() and reopening the file work, and another
   client sees all the data.
- v6: the dirty data is dropped, and fstat(), write(), pread() and
   reopening the file fail with ESTALE, also after it was closed.  The
   other client only sees the old content.

It also happens with an unmodified EXPORT from the MDS.  I raised
max_mds from 3 to 4 and moved the directory of the dirty file to the
new rank, while a test hook made the client miss the new MDS maps.
register_session() then fails with -EINVAL, because the rank is beyond
the client's possible_max_rank:

- v6: the dirty data is lost as above, in 3 of 3 runs.
- Base: if the client gets the new map and then opens a session with
   the new rank, e.g. to create another file in that directory, the
   dirty data is written back and the file stays usable (2 of 2 runs).
   If it doesn't, the client is evicted and blocklisted about a minute
   later, and umount hits the "Busy inodes" BUG in
   generic_shutdown_super() (2 of 2 runs); the data that was dirty at
   the EXPORT still reached the other client.

So the base needs a fix here, but not one that drops the data.  I tried
handling -EINVAL like -ENOMEM: that saves the data if opening the
session works again within the five tries, but not if the map arrives
later than that.

v6 loses the data in the same way when allocating the target session
fails for all five tries and the IMPORT arrives about 4 s later; the
base keeps it there, too.  When only the first two tries fail, the
retry works and no data is lost.

Could the dirty state stay on the inode in these cases, without the
WARN_ON, so that a later cap can still flush it?

Thanks
- Xiubo
