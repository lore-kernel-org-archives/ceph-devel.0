Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089981;
	b=uo6zLzAW0p/7E1TmCd1UBHeiqE+dfOyqqwe9yWtCkv2zLWl5NGB3yu+uYU8SkgEwCb8H
	 vw8BV61GkZOybtlUjMGA+xLLLOJLovXqF+hMEWzZgPdbD5XHtteSspcVJPDInP821j+c0
	 vb4CaPsv4YKk75rsVYvOY1TmWFAOFjxe4nZLo/8UAvKkiCIcUxC4o9Mm4OTXs6zOJVSfF
	 C3+m+Qc2FDDQRHihvhC2D1AMAmVJokH7B1oJvYiWAMvmuhfln06vjrxo7aV2QkHM+hucZ
	 K3nqDLSlHO4l06rDydFtKLPm64IIc9BjNTVlfSRMKGCLepTXoWf2v9ikNOnptrhGPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UbGr/Tyj+ymEZQRq3RLcHxGlYp78RiAbydRIHk9k+tI=;
	b=wa+fAIxhcyaCU2f/3MOYABrQyN/JICRIMEadgaSOq7Ei0qV4UHctLbmMsREmy3whE9jD
	 B9x3X1ZLHR0btDU4gldlIzSc0gYrBW/TGBG7V3NIzf5N2kIjZUPNWKlHtBfk5PW/eapY9
	 cs6uQLC9CS6XOD14Ak/CoHhn3K9MFz6XnLBO2qR8QuawcoaCLS5BlHtUIuoiyuxu4tWXV
	 37tHueST91n8w1MJy7hqso7M+vW+KG/8DrXXyFsauMCle/b1XKPy8nmUsMOtJ52bVTWTk
	 c9IfuAPdRd3p3zgFBtUOTBOUSvitUhKpgAH0FNPWjDM7hYjXpvg43o3Yw8LuKCfhwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wy1359MF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB424606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB424606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wy1359MF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so23166295e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 21:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798089979; x=1798694779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbGr/Tyj+ymEZQRq3RLcHxGlYp78RiAbydRIHk9k+tI=;
        b=Wy1359MFC5RfL5AiMtd5U63cGLyvvavxfOBPE0Zva46bFeJfeQTz2sdCGcV7nZjO/q
         CG/q54GSQCFi2ejiGdzRNW8mCRlAZ9xWNJZOSPV/+/x0ZKNYA2Z4N4cXA2OmmMT9kfQe
         5b6amvdbI9UA5M/fxjhgeRW3FKGduqkQXftyXPGstdQbcb2wXroXXyACqV3I2JD3xuQn
         TUBxo/uXaqhCxNLjqZVSgTU0mYu4bFHlKpn7aS7ovNkO60ZFz1a9wYEJ2e8tIFk6qw/O
         yS8BWMhGrzXxGR5uBPIBRF+6g2hJ1qqmw14oHoVWsxTGb08dZcm+ZkQZjiMQI5eRHtFN
         0PNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089979; x=1798694779;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbGr/Tyj+ymEZQRq3RLcHxGlYp78RiAbydRIHk9k+tI=;
        b=vSn/Lf+3+zoiJ8V9Z1ppA5C1jlfpNRDBN6DH9N+O3k4TApg1L6U/S+KFFuHexpAI41
         l13WJKMVzDenUj2UAIPtlx1VfptQPzRUY5nxU9oYEMfTU4L5mqtSH+aTkNugMFP/SQY4
         mEc9PFpyc/2M8Q8yyim6B/rulMroecrSNLzwoxA3Wfso74pUbz+dSQTQeZE3as6wGmwk
         E4vrv8XvNM+NX3zOJ/oNUz4o8vFftmNFP5phMhaOXqGytWntXt7GgKG8Xg+J7AY9pjZ3
         +MrOz6nQrz9BtDZL4kKnbnZN3fE+6QzzT7M2kcqBbuSqZDOjEly4GQqw33rm/0Hv2VB+
         22Tg==
X-Forwarded-Encrypted: i=1; AL+hErGgdB6uaq1k86/cnX3rMOezO7x9wf5IUAYe08v9NPVBGVonFbNMR0+10j7qOVzAmslTc20TTFlp1r4P@vger.kernel.org
X-Gm-Message-State: AB4q+uFq7+HA1Vn/p4XJnOVjn5cozcfuUV5aer2LGcHavoGt/Ol6r8Dl
	qHXQVVBRt8o/dDvavSs7ZcyEK3TPnh8j9XlbCqtKa74nYAKHwEcjxrX6PBqyBx2tMgg=
X-Gm-Gg: AZFdTZeXlm9Rg/+7MNY2b/U9NLKbIMjSPYNbTgmF8sH4fUpsTRJ3wT+9355exqG7wvP
	a4B3eBGkNlcqJSPnNIMnmlQJeHXSBWCAyv3d5NWgRyFEoloeSphctdA+2xyuiG7l139I1OWVxX2
	IsbkfrUM3MOeeaWlXbuHQ1CmP5vjNZbh4PvM86JXeiMb1Wnm1Et20cLQ8Z3Zrm/VIxL3JJKFxaF
	x4IM0fWg+dv0JzvytM95lr5AXBgW89aLrwwvz/qkqeYvBGiVqRSutSc5cUTTqWtlnN/igPzpTnX
	qR/ZzPOmNke8I++3jpImseFORC3c+zKJI1Zyi0VRbItMZlXDI0rEEt79fGBsxPEjHXImUAMD10A
	UvSz0S/z+r4YzqRYA54Px+pNoDDvfq56ghse9lN3Kqne+Y79sMfq0AKJKHad8Rw4v6Z3ufasBgS
	QHQC+EBLL6h8wLG8Hl0I4bg8mEzkYMNoqJWwixT1PjCo25TnXDUjtJUPppTDIZht3hZEZU6LGX5
	pwV7C/PUcJEWNuxTaUWE2+Scp+YIMCMD7ISTPnrGXj+MmQsTLccOFC2g3BSrPOtu7zSd5e3OL9R
	HgNM+cNH5iJvNpatwCiBSZ6d6PaT/oFjc4FfMK0N3iio+K8TQwM5lE47I8e4XC3aYNVf6YsfvFh
	AiVEgCQ2aqBdU5RKb6QEpxWUVkCzoHRC2nD6SYrnOhviKkimWhtx/frFQbjqQKlQVpVGPH+Nedu
	KYslrtEsJuvDYUyNWCdm6w8AgHBViO
X-Received: by 2002:a05:600c:2908:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bdccf5c75fmr121332355e9.11.1798089979077;
        Wed, 23 Dec 2026 21:26:19 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm107826635ad.66.2026.12.23.21.26.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 21:26:18 -0800 (PST)
Message-ID: <d1b6ef29-3b4e-4096-ad98-fd593dc60a7f@clyso.com>
Date: Thu, 24 Dec 2026 06:26:14 +0100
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
Subject: Re: [PATCH] ceph: use actual encoded lock counts in
 reconnect_caps_cb()
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261223001134.1210947-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223001134.1210947-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 08:11, Zong Cao wrote:
 > reconnect_caps_cb() calls ceph_count_locks() to count an inode's fcntl
 > and flock locks, allocates a ceph_filelock array of that size, and then
 > calls ceph_encode_locks_to_buffer() to populate it.
[...]

Hi Zong,

Thanks, this looks right to me.  I applied it on top of ceph-client
testing (52117d176e39) and tested it in a VM (7.4.0-rc2, KASAN) against
a vstart cluster (1 active MDS + 2 standby).  A test-only hook sleeps
between ceph_count_locks() and ceph_encode_locks_to_buffer() for one
inode while an MDS failover is in progress; the lock holder drops locks
in that window, and a second client (noshare mount) then probes the
ranges with F_SETLK / LOCK_NB:

   case                               base                       patched
   10 fcntl -> 1 (unlock [10, EOF))   9 zero records sent,       1 
record sent,
                                      range still EAGAIN after   all 
ranges lockable
                                      the owner unlocked all
   4 fcntl + 1 flock -> 0 fcntl       flock record sent as       0 fcntl 
+ 1 flock
                                      fcntl #0, flock section    sent; 
flock blocks
                                      garbage; whole file stays  until 
released,
                                      locked (fcntl and flock)   then free
   1 fcntl + 2 flock -> 1 flock       extra flock record, flock  1 + 1 sent,
                                      stays EAGAIN after release free 
after release
   1 fcntl split into 2 (growth)      -ENOSPC retry, 2 sent      same
   no change in the window            correct                    correct

With init_on_alloc=0 the trailing records on base carry real heap
contents, including kernel pointers (owner=ff00007fcb0de25f,
owner=957180ffff88811d, ...), so the uninitialised-memory part of the
changelog is confirmed too.  A 5-round failover stress without the hook
(4 holders x 5000 fcntl locks + 1 flock, half dropped during each
failover) ran clean on the patched kernel, with no KASAN reports.  On 
base the bogus records stay on the MDS
as held locks of this client: other clients cannot lock the file until
this client's session goes away.  That might be worth one sentence in
the changelog, since it is the user-visible effect.

A few minor comments below, none of them blocking.

 > @@ -527,6 +534,8 @@ int ceph_encode_locks_to_buffer(struct inode *inode,
 >  		++l;
 >  	}
 >  fail:
 > +	*filled_fcntl = seen_fcntl;
 > +	*filled_flock = seen_flock;
 >  	spin_unlock(&ctx->flc_lock);
 >  	return err;

On -ENOSPC seen_fcntl/seen_flock have already been incremented past the
bound, so the out-parameters are one more than the buffer holds (with a
debug print in the caller: counted fcntl=1, the unlock split it in two,
-ENOSPC returned with filled fcntl=2).  The only caller ignores them on
error and the comment says "on success", so this is harmless; setting
them only when err == 0 would make the helper safer for a future caller.

 > -			flocks = kmalloc_objs(struct ceph_filelock,
 > +			flocks = kzalloc_objs(struct ceph_filelock,
 >  					      num_fcntl_locks + num_flock_locks,
 >  					      GFP_NOFS);

With the counts fixed this is no longer needed for correctness: struct
ceph_filelock is packed and lock_to_ceph_filelock() writes every field.
I rebuilt the patch with kmalloc_objs() and ran the three shrink cases
with init_on_alloc=0: only the filled records were sent and no garbage
reached the MDS.  Keeping kzalloc as defence in depth is fine with me.
Note for the stable backport: kzalloc_objs() only exists since v7.0, so
older trees need kcalloc() (and the file_lock accessors differ there as
well), i.e. this will need hand backports.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
