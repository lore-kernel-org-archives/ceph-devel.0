Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843221;
	b=f1vBVgcS2tkgDp4CawCO0at1fwbCYA6GEqodC6FUvu/eSJ+lDJ+FeBrt+YHXPUdNldt+
	 /pehn3eNejQMeaTp72ErUIqQ7hCeK3IlsfZ0j3vlrFWK1dQjbe+tPeKbMWwLfUHrIwMu6
	 q5nil0LqJEuyxX5SkasYgqe0IgnfqefCkK1W8lTXnOzMIIEaOOXUC70nkp6RwmQMD2kdh
	 UZEN2kyvbG6aVuIf7EAToYzlbddOwAAcqs3xrZUZhz7EfSAVAjhXrm79VCePxr/ICmtqU
	 6Dwr2K9wNDYFHtu/GYOyoHqObqdlFoagzIIbMAH/e+xAHWhYv4vvu0A/XCh0rAqSgNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q062UZ+KV4CGJpx4bJP/n5uYCrVbGCgt5oCtFSY9kW0=;
	b=NqasYlp6V5QwaqzNnicqUZQLyeOsrJxQQPtibLhTusIyaUrwY7dgCSJu4RdpaQSaliJS
	 SKQ5SECNRgaNVru4izNEVAECmz26gBRojJtBx1eibm1DNv4zB8xTDeqXuiT/LpEijCITp
	 a068PozHf93A7QhvST2C9j0fQmXZAob+SykTqFrm9SOTk43qanVrTyKVfAQ5pJ3Wf4pFQ
	 Jznugfo7QjGagAtc28TLFqmqzT444g8ITFfnRhynis+3/x39ySFq9O/ejsvQTPDBKX6aA
	 ii86BO6slQ48wzCC2DTn57baCsfB5wyPZ1HvJVZGdJVh5+1vEuIwp3Hw5u1z6WSMVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MmM5TXE4;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F93606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 08:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MmM5TXE4
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso39455845e9.3
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 00:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797843219; x=1798448019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q062UZ+KV4CGJpx4bJP/n5uYCrVbGCgt5oCtFSY9kW0=;
        b=MmM5TXE4oEK1fwbIRVKdybUShrn/P6RP1HL9faT/xPyT6wcY8jXDEefE3PJtTSbX5A
         DkVDUs5c9gZApF4DFE5L79zlXHVJ1RjTeaet/iiWYVyLnkbdLcvlWKYsrPuAZ+BXypIu
         VdOuozWyqg/OQx4g1pQWzkLwTdaEnIafaWwaMoTJ+jVODahbUgxMPcd8N3vEP6BG6vBx
         wNNX1CM+ho33owzRnnxPpIhqap3YcKJZsakrQ8+kydaVrRMqPB7apli2KGar1Ku7FC9U
         4vu4Vx7pWsBsUQFWaBiU08s0GWam7Rxwr3Sia6l472m+ssoy0yx1dqZL2MfUJ5XklnCj
         EN2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843219; x=1798448019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q062UZ+KV4CGJpx4bJP/n5uYCrVbGCgt5oCtFSY9kW0=;
        b=cya10uA3NyZPfhuZpQMCVyKm6Tzw0z49YTLR4lVpwCvOpfQiWXc3oWg5J7bnJj6U8d
         +T1hfAdsVncobehaBRzMWb3SrwRUaTuMX9icx3UDRMc44laU0qooUrx8LhFAdwo3Yc9W
         WXjdfCFzpFs2aFK54VznP6mn3G786B1ercvTyGrN1ZXf5j0NFwf9C6YxyZJF67Y82Jd1
         WtYUOD+9mmSh2sdSDqNil6VAn3eC6jgKSe+c0jEj4d36W12PTbVFF9Q2W5IBYrlr0qNj
         O5SuAttQDlJPWVNGr0xqYjFYguUFlu/MDQyKaHLxhKyufH3r+H2475QCxX03LFEhrn5N
         gAjQ==
X-Forwarded-Encrypted: i=1; AL+hErFw12yiC4zIuQAQ2GZY818guQ7QpgBP90uPa5ix7ks5pFqj/ILckn781loN4q8CIx6h3hGBGFtAjN+e@vger.kernel.org
X-Gm-Message-State: AB4q+uGB0J9EAfm1DHEgnbKDRWemqjyVCc40iapGt+efRM3pIv3HMZIG
	hZ5sdsYV5dgXeU9UJB11YUPDn6yNmsu6JFWcSws4zFL7ISnNGJ96z/g4t4v5I5JMhCg=
X-Gm-Gg: AZFdTZfxZ7AY2Aww8fTn4B2/dwynwQiEVk8WkO329Sj18FYKeGYT9bKTbyQmd5BzrBe
	fi9BQQdjKPrhi4fNGrlglJhhv5A5JcafQpVxmaSo3ME7JtvdyyMXDb+u9HFZf2BrdPftsxwRyHQ
	xHg54ETiwj2oJ7nqIl1ZRXAwODyoEX2tCSIBl7zbWQWPAKJZv1+r4xZD7JzV4lRJFfO3gF0+EFo
	SrU6e/6BRi6m8pZfvqdli9MHkmZQ+xEzB5Q9iCshY9ubBxH9+BPfO7b/vPImcb1x8w04AHNbAUU
	CJmqerU9joNbU4uqKWxvtHIN2yR/jeHKqJqT2VMAm7QGjh1WfcuYy7iJyMPjLWxXkBAMKigw6BI
	laHfLAgRfjoFU3MhMIO0Qbe6srdbll/D0teXeodf/ZwSQ2soO8JhjISZg7I+uzna8FwPlHFc+eI
	5CQmis8s+FbK3kCizop7w1YpqHG5ok/qSTiXI2j9y1XnvAEcqmP1C4t5vkjUM+UxLvzGLJV3pym
	DkufEUAfqt8rY3mP52gzDS+yeszccMe64Sk3AcFFKj1iW7uYx01iVI7wF4NUZoKfKWDRhfpFB2E
	LDfbvlpJuYL4O3kIh5x5JNes8ihFVHmu8vMjrlOc6LoApPL3mzvgyOfRdpZkenm+s7iyEf6saIp
	HiCUuLckN5iKY2nlU6IJfVlp3Ha39GVglbx4EEb3iG9G4kYfAZxjIWCVThijdgjZqJEkYod/zoL
	cHhkXl3ShJJXst/q3EIziWUY5kHT+r
X-Received: by 2002:a05:600c:4e02:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdb256b6b3mr100010955e9.9.1797843218628;
        Mon, 21 Dec 2026 00:53:38 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm6131787a91.1.2026.12.21.00.53.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:53:37 -0800 (PST)
Message-ID: <224b7112-d73a-4952-8ee9-ad4aa9ef686c@clyso.com>
Date: Mon, 21 Dec 2026 09:53:31 +0100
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
Subject: Re: [PATCH 1/2] ceph: restart cap flush walk after relocking in
 __kick_flushing_caps()
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261219134027.3862820-1-zong.carry@gmail.com>
 <20261219134027.3862820-2-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219134027.3862820-2-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

On Sat, Dec 19, 2026 at 09:40:26PM +0800, Zong Cao wrote:
 > -		cf = next;
 > +		cf = list_first_entry(&ci->i_cap_flush_list,
 > +				      struct ceph_cap_flush, i_list);

This is right.  My "ceph: send a cap message again after failing to
allocate one" (v4 of "ceph: tell the MDS when a closed file no longer
wants Fr or Fw") makes the same change, dropping @next and starting
again from the head, where it came along with the cap message retry.
Whichever goes in first, the other will need a rebase.

A changelog nit:

 > Three
 > callers of __kick_flushing_caps() (ceph_check_caps(), try_flush_caps(),
 > and ceph_flush_snaps()) do not hold session->s_mutex, so a FLUSH_ACK

There is a fourth: ceph_async_create_cb() -> wake_async_create_waiters()
-> ceph_kick_flushing_inode_caps(), run from complete_request() with
neither mdsc->mutex nor s_mutex held.

The walk one level up, not touched by this patch, has the same kind of
problem.  ceph_early_kick_flushing_caps() runs from send_mds_reconnect()
with only the session's s_mutex held:

	list_for_each_entry(ci, &session->s_cap_flushing, i_flushing_item) {
		...
		if (!(cap && cap->session == session)) {
			pr_err_client(cl, "%p %llx.%llx auth cap %p not mds%d ???\n",
			...
			continue;
		}

but s_cap_flushing is changed under mdsc->cap_dirty_lock: a cap IMPORT
from another MDS moves the inode to that session's list, and a flush
ack from there takes it off with list_del_init().  I hit this by
killing rank 0 mid-export (mds_kill_export_at=11), so that mds.1
completed the ambiguous import and sent the IMPORT while the client
reconnected to the new rank 0; a test hook ("kfm:") held the IMPORT
until the early walk reached the inode.  The walk then spun on the
self-linked inode, holding s_mutex:

   kfm: change_auth_cap_ses ino 100000001f7 -> mds1 s_cap_flushing 
ffff88813252ca48
   kfm: kick_inode ino 100000001f7 -> mds1 s_cap_flushing ffff88813252ca48
   kfm: early walk woke
   ceph: ... 100000001f7.fffffffffffffffe auth cap 00000000a84ce40b not 
mds0 ???
   (repeated over a million times)

ceph_kick_flushing_caps() runs under mdsc->mutex, which mds_dispatch()
takes for every MDS message, so I could not trigger it there.  Walking
a list spliced off under cap_dirty_lock fixed the test; I will send
that as a separate patch.

I did not reproduce the @next UAF itself; with this patch a KASAN
regression run (4 writers, 40 snapshots, fsx 3000 ops) is clean.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
