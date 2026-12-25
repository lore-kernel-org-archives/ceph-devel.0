Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173754;
	b=qLYj6L5XJKHDq+AqXmQEMKWIgZOKkPPCTHjJMS9UN1rEJD+He6gNmjdI5pU9coVNi8i7
	 K8c/5V9KViYkyatVOzkkuL6RwekXuQ5oIlvBM0s5Jj0rSS375WT9QaEuvcExoHPwUQl+q
	 d2YObBJjrziSBdtjNPDycpEc96D8yj3cKN+uGFhBolin3DudBR3rL1Ixy9g+IWXQVQsGY
	 /5JMUO+/vHu5o7Bg+niKuj5F9+nZCcCGLJjf+S8wTCzgzfv0rdO1xK9YFH57EN7vug9g9
	 0lE/xGnYvNJBSfQB8NlSJiokD+wI0e4+72vyV1WJXOHiZF2ugfMfyrQo1absrrL29cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
	b=HPvsjUwFyYjD0EdXLDhW1Ziy33Wcafm0ChgH/JoYSqjYbDJPyM7lc4u99ys8NXY5OzWt
	 g6CP79CRAsImZQxZDgPv26sa6bH8BA63utV4daTl1q4pAcNbk2FqfTbE5Z2u4N3vhvetZ
	 zT23cZDyx/0g15n7KUVUhoSMR9iVicfAg3RA2onoUjhVQxkezp/DSNUTWUZTbV+/y0UMI
	 VnDjRWEcFQoFWjItFXs7Vtq7I4pd5cQVYdWVAoM1dr6EhUacu7VpyAt20MgYHio+wsadt
	 nPk0EN4P5P5CRLH3xznxQwnBuS5RisWLcbNy6SQITyBbMMsGx7ydsaNquukaj5yrYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OiyjEMFQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E42A606A338
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 04:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E42A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OiyjEMFQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so30154145e9.1
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 20:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798173752; x=1798778552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
        b=OiyjEMFQxqpl0v8r6FQeuNZBvk3794FmzTFPLBxAxibmAYtyvtiPoapuRTnMk5IRmn
         TtIEIuM/3djGdLQuAYmWulMCRcugG1J15Z4t04FcztLEY4bymAwsFgUjsC6EKGmXgvQ2
         3dAirAo+3TdAsl3EVTIazaVmyTnFqPv0utDOZU/GqpCHnRFQW5egILvwbJpk/shW8Btl
         3hkhVfF4vqSmgoxOS58qvyTCKhXtP+lVbdl28ZMzHFAYRJOaC4jVjcuD1/rnOFbzKaia
         XcFjR3gZsHWg+dUln8W1YVXi9oyh1n6ZqTWqrRK94QZxypvjGRE42VfkDfDVbFyh3Pc1
         fzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173752; x=1798778552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
        b=Q1VsgexLf8lCFWDr2+tIk0dp5NN0QzH097xNqSPCTtdhG52NaKSNjldCjB2ylgLV3T
         KKKeW7ctTyqdb9xB9Ez3A+T6mKtIsoQM34DRJawikPFmBjYQL4EBEEwvOY60X+Ibf7wx
         NU6wcea2l+DUXgnLs2n8O1vvarLD6ZGUpMPrBvsDKiQ1o+lDQTPHAbbhd9JInTgNIgoh
         MibNVPXeZrNfHxeyQ65oFAgvpzHGE/1G8KIItoyfihAUk9nUXRwkUrTcE1ORMTKBOi0w
         +lPibrSJRCaDQ/M29jcEfFpO7JFktlIy2teUtwtc9itO1UlRyLq28bY8Qw0oIJctmUt4
         nwVw==
X-Forwarded-Encrypted: i=1; AL+hErHj1m6e5uLJywdzMoAuPGsmgFjNaMtxkRfa3JTh0nPWXJmNEkKpsWEm7AShWjnrp5DZ9qdc8BjdQLZJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEpNYlXB23C20nf3KhvR7dkc0zVvTMijtiuJBDIRnNnIY5XBkr9
	UE0hmqcS6lC3LHBY465pluUufSiJpBgNZgOHnDFx7OIWiTBvha86ukPaxUN4RrIv8ps=
X-Gm-Gg: AZFdTZdDL1b6+OuJ2OFb4SqLolYkuezMEDwKIAlytN0uSORBqouVi8WcgH+Wu2Xa++r
	OJh6BZ0gR0c2nU+HXaTrvaCEUwAQOUHQ4DE5llVdMTrdZE1YJjpZM9fm/DiAvNCoN3Lcwd98J/9
	tM933zcEYBDU/7hLHLmbTBLWpHL88IXdEolZdfDg5lHiviMLUw9ggLmrL/Iv6WUc5uoqUVhNTMU
	qzvZOQrSpM+z2OzRDe6N4gS/wfi/BgEHiaclNqiz6pVvPABri/b6koRItNT0d3GYpiHpLMn0qZS
	KJvoDqCDggqybGLiZC6yD1PC32Yu+U/DorYHEuFV3319pX9fY9n778wAcljQ/rtnMcejQaZcKt6
	gHVMf3Hg3bgRQ72IgPjoaFzKXmXrPvRQbgH+moLhscHUOLyIGPoGyfW9Q2AY/S/W7wx1z3tdNLj
	UpEyAUp8Bx7XjlNj4cXt6HQ2gOCZDKwOohnbtlXEJZUn86Sj8HbUeuy47Vep6mvxnxAeJG6y4kT
	czQOvVdrn1fzYvfRTgr7i6xb27XQ1k3qwib+TNipKUBGWP5Zyg9s5XFSmLP7r/sH1bwAfx+SX7U
	QqD5v5LI/snpB3EM0RNZskOtsD8PfM7+z7zKTuCq/v6iN+0iXOIf64Fzy6kcX1dKgS4AHxONACs
	IWZuJptKJ3o1Oy303M8LiSE3V7H/4EpTxKNeoVQrwyl/wbrUeMZgJFA==
X-Received: by 2002:a7b:cb16:0:b0:4bd:c62f:a9be with SMTP id 5b1f17b1804b1-4bdccf560f6mr170819315e9.9.1798173752031;
        Thu, 24 Dec 2026 20:42:32 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm26672454a91.8.2026.12.24.20.42.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:42:31 -0800 (PST)
Message-ID: <fdc11932-3180-457c-8347-27427bef463a@clyso.com>
Date: Fri, 25 Dec 2026 05:42:25 +0100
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
Subject: Re: [PATCH v4 3/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
 <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v4. I applied it to current testing (44e42d117715) and ran all of
my v3 tests again with a KASAN + lockdep kernel. They still pass. I also
tried some new cases and found the problems below. There is one more in my
reply to patch 2.

 > +	if (full_force)
 > +		rbd_dev_abort(rbd_dev);
 > +
 >  	if (force) {

1) "full-force" can still hang here, in blk_mq_freeze_queue(), because of
other mappings. All devices queue their I/O work on the shared rbd_wq. When
the cluster is gone and a sibling device is trying to take its exclusive
lock, rbd_try_acquire_lock() holds lock_rwsem for write, and every write to
that sibling blocks a worker. Once these use up rbd_wq on a CPU, the queued
requests of the device being removed never run, so they never see
RBD_DEV_FLAG_ABORTING.

I reproduced it with two siblings mapped with queue_depth=1024, 4k random
writes to both from one CPU, and one write to device A from the same CPU.
"<A> full-force" was still stuck after 60s with 1028 blocked workers, and
returned only after I did "full-force" on the siblings too (2 of 2 runs):

   blk_mq_freeze_queue_wait
   do_rbd_remove

With a workqueue per mapped device, shared with its parent images, in place
of rbd_wq, "<A> full-force" returned in 0.2s in the same test.

 > +		and monitor requests for the device, allowing unconditional
 > +		unmapping even when the cluster is permanently inaccessible

2) This is not true for a device whose "rbd map" has not finished. If the
cluster goes away before the partition scan in device_add_disk(), /dev/rbd0
and the sysfs device already exist, but the device is not on rbd_dev_list
yet. "0 full-force" then fails with ENOENT and "rbd map" stays in D state. I
tested this with a delay added before device_add_disk(). I am fine with only
correcting the text for this one.

 > +		unless mapped with "noshare".  Mapping the image again on the
 > +		same host without "noshare" will likewise cause krbd to
 > +		blocklist its own shared client, failing the new map with
 > +		ESHUTDOWN and taking down sibling mappings on that client.

3) What matters is how the images were mapped before "full-force", not how
the image is mapped again. With A removed by "full-force" on a healthy
cluster:

   - no other mapping on the client: mapping A again without "noshare" works,
     because the old client is gone;
   - B on the same client, A mapped again without "noshare": the map fails
     with ESHUTDOWN and writes to B fail with EIO;
   - B on the same client, A mapped again with "noshare": the map works, but
     the old client is blocklisted and writes to B still fail with EIO.

So the text should not suggest that "noshare" on the new map protects the
siblings.

 > +    during teardown now returns -EINPROGRESS instead of -ENOENT.

4) A plain remove gets -EBUSY if the device is still held open at that
point. Also, "<id> forceXYZ" was accepted as "force" before and now fails
with -EINVAL. That is better, but please mention both in the changelog.

Thanks,
Xiubo
