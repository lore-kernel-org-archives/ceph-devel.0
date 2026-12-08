Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796774307;
	b=f47yGPoLAO1TYBYu3ynWMpfAEEd6CcnZfKA+UYMudlvPlFolcvaeU7a41OnRSv/1k6kt
	 8MZL44A2GsaNOgStb6HVcZzkYhuA9CKVZUeqHSxmQ8vATmFsDiikqDPXBKqXp5SCGhlCJ
	 2yBqtI8WBbMV+o+jk8dhzf7ZXoa5U/qS4hhgODM/aBEI7XbPk146TdHjZLPUpRC4aZUoy
	 USvNQG05mU+/Nqt5AyvoABJHflu1fdqgR/48Wmd2snxa1baJg8gtICcRqip66CzDM/DXV
	 G323zMormEIZSQuITKy3lmaEFPPyFABtsCze9yxgAq5Bqsg7v1Sirg7+XIHyKOoufhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
	b=FnataPq7yIVANxCtq11p2caOBd2EM7xB1ASdoPPmkPtXVq18YvX7LO5zxd+K4wCjNWbC
	 f2zHLB+BIrlIdr+bx/v4oq809SjimQOE/dHZ04zVtZl0stqbMJn9JwbJRb+tRSfaqp7Xl
	 ELBqieTeyOdraRDfyHr6dD+IMc7tdOVpG8ZZGgcC7v83+49UMIOb7b8roMEqS7RKRQjDi
	 eTSabdZe4027dxhzZelwmKd1mK12pbFXW06c/nLGtZ8c/YQ84Cxy6Einpik/QnTHBsSsx
	 axC5DjPa3C4kOkw1b+wE0V76caYLSL8Y1IXUl9tEt4nIm0jzd+GmCAWy5l9BOpZJGAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="nBC96Nm/";
	arc=fail smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10DC606A334
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10DC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nBC96Nm/
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so206482a12.0
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 15:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774305; cv=none;
        d=google.com; s=arc-20260327;
        b=TqbSWz2ISLs0YC2CdMwcHoyApKKZrtkavJwW9kO56HoOEJeG+IZzp8ujEx4yjNHPN9
         03sTaRGMusr5TWp9ypVHT96vi0h1l6KZQWIqRKVdwGMZzl864PKiFR31BQ12ig4u4tyV
         9Al+f5G6ue2xPpC4lMLeIv6g7NF2yBGq33DY3rHq2vJTgWMaCkPgJ2ZtfwRgRV2M4qM+
         ykJBWUYZTYrC2EzlUkXx+LEenYK37cx+PchU0/xqCcDle1lrPLomz0QOuSGbz5GseTPY
         ti5V4DTlyFrwyIJSXDpaVXr8izvDCE4k6U44XtIcuvRzTR5+pccTwDm8wXGrtL6rPdX+
         5yuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        fh=B4NujLao4ykjD65pnAcz4lYLnrCiY1cnF5NfgK2IxNo=;
        b=S6OT3pRHVhRO3HFiEylu7U2DLY8vjRMjSIANZxEottmw8MC81UUg99efmYDMf7qIoM
         +bcSSq307rvn9/WK4uK0y5KtSGASq2hs0EejUcz0nHPAOcXd/PaUZcIeBP0jrZ8KpXzM
         ZVLUZgK/WotxFuahh1sWqdLlwbF+Zpq2USoxS+7U+k/Z/Kxmz505t8W104VegD21kSH3
         aW0YPaqnz5MjI0YOdwuXeulSmB1lxA5684vTJrerrqo+yYedCdKU8NGYgUcaTUp3TR5E
         UOFZ+fTP87pajLW76eUaODqRduQlm6xlMZU+WwmRsbX6qlfn115tfm6gix4V0VtZsQAO
         7eMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796774305; x=1797379105; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        b=nBC96Nm/CV0WaqOCijV77Gqf3ClzQ1ciOOByyj2qQwWK8aHuUrk0i9924BI1JOphGC
         QhrYzZgpkWKv6FodgLZfd8ahWqp7PGa+8atrTmvMz+UqJa9X65F8aPuvNjQSPJQoyv+q
         ZyL8jpoQ85xPbgm9pjPagkUJ9Tkllqw5K/GxS1K9xnSkDNDZ2hcoaumg7fL4v6vWykRK
         9hIo1HgUAvkAjPLAMx+A6YU698kri1VVCZCld/5AwJFGZ7gkQMm0ufe42PssgxE1F0R6
         CRO9i+WpDwdJ8qy+XOPC+1qMvDCVGG4brJTMb84pBA0e5LFIi1uAOVuIGXn+lfut96VB
         DOVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774305; x=1797379105;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        b=noW4Qtbm+oRrLO9KAmILYPTTOzoHN2t4T5mArBaDJppMphVRtUB20RdyOBVDSYKS9Q
         7d2Mp57/mnNFC/DnbYto9tPc2RJJ3FtQDDf/TJyt7SHcgKJ8tA9zMlYUr3bTVGX7w6sF
         xzUkZOvgsTHYcIdRIkm8FibEIU+bdA+ZbVREKDuTimoa1pP3uLqBQx+bQvTQZgQWdwrd
         niNoyCY5jj6ydUN1G8dMBZ+WT3lCU/bYJQd984xbA1i3wPJbgrco3janiyazLGqD5dZD
         t2GMkKBq7Suwy3FLWk9wuAXFpk4MoEF553ba0kxpsy4MGMjdXmTQlc9sFRSSALVfeBu5
         4dyQ==
X-Forwarded-Encrypted: i=1; AL+hErG0m61GZxHeRFQ/Rv6NRxfMAgbF6DzdotYdGlAE7CB9ER4fYEEqXb6tRNb9ApvpV8zkR6Jswk/HwIZY@vger.kernel.org
X-Gm-Message-State: AB4q+uEI3n558hBeQmZXl4/Y3utvLOfRK5CL4oznxCKYCe/tphTmpLXR
	UI9dTnudESpks3P9/+jg91E+0PtsVHg6Fbf05aKc+yGfxsVULoDSbbbtZT+mPCLqZtppaBtWSZI
	+3lhtLw0MR82i3KSrabGoSn6OMfTiRe11yXY04biJjg==
X-Gm-Gg: AZFdTZfR3wi19TWIpCLQTFp3FZ+zuCwhe2PznrUHbimjOUMWH6scfyPyaZpNdm+3fre
	UzCecBJEiD6VCqdTzfqYy6uCVwxWsSP74TX2oZBdYngNzhxvLoSL5o72RHsCcxMHb231zKCOyMW
	Pwi3IUQ1wuO5Ubg+PTS2qKDrE/XuzLnPHCyxQ4S7JWxAowMAoQeT8k2dYl4+GiZlB/NkJxGvr4+
	O2vfq9a6mZ+ttYVWxdtukDoSZHxJ64fQGjr9ivSFEz+WgdyJ+zghIFlXr3H8uw163Nf5RwfOak0
	WOyls5IBWveOE389Cx/Jcv0tOVNL7O/xTh1wGLIKuwx7E9CZ4f5AY/VbO61fu1jCefCihmbPsd3
	Qun6Cqcq7ryQYvAK2I+A5WpHs//N0jci8kxVoZzPeA8dqzWFvV961xDGFQO+5w4NxIfeJXWWBio
	ZoLqeO81WXf/do8/imt5mDt1uUuNM=
X-Received: by 2002:a05:6402:5518:b0:6b7:8591:4824 with SMTP id
 4fb4d7f45d1cf-6be65ff5e04mr425002a12.37.1796774305083; Tue, 08 Dec 2026
 15:58:25 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
 <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
 <20261208083615.2325217-1-zhuyiming@kuaishou.com> <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
In-Reply-To: <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:58:14 +0100
X-Gm-Features: Aa3M54rSFQdrl7IioLqxH_50Viof9Pl1vY8-ku27XE_Ywq20QpN3Ts_z9qF2Wd8
Message-ID: <CAOJNxRLo6xAtZB=p9GWiew298-dAnJr6+uQjk6UntwLd29PK4Q@mail.gmail.com>
Subject: Re: [PATCH 5/8] libceph: don't receive a reply that was revoked as it
 was handed over
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: zhuyiming <zhuyiming@kuaishou.com>, 
	"ademaria@cloudflare.com" <ademaria@cloudflare.com>, Alex Markuze <amarkuze@redhat.com>, 
	"carges@cloudflare.com" <carges@cloudflare.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, "idryomov@gmail.com" <idryomov@gmail.com>, 
	"jlayton@kernel.org" <jlayton@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "mchangir@redhat.com" <mchangir@redhat.com>, 
	"slava@dubeyko.com" <slava@dubeyko.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> Let get_reply() hand the reply over with ceph_msg_hand_over(), and have
> a revoke before the connection takes it up withdraw it.

Reproduced with your delay (1 ms between alloc_msg() and mutex_lock()
in ceph_con_in_msg_alloc()), ms_mode=crc, no sparseread, 512 KiB
O_DIRECT reads, a reader killed every 30 ms: the base hit a KASAN
slab-use-after-free in __ceph_msg_data_cursor_init(), a
wild-memory-access in _copy_to_iter(), a GPF and a panic within ~95 s.
With the series: none in 58553 (crc) and 54851 (legacy) reads.

But keeping the handover state on struct ceph_msg is racy when the
request is resent to another OSD inside that window, as zhuyiming
pointed out.  I reproduced it with the whole series applied (KASAN
slab-use-after-free in ceph_msg_data_next() on osd0's connection after
the request had been resent to osd1 and completed there).  Keeping the
state on the connection fixes it.

So I'll hold my tags on this one until v2.

Thanks,
- Xiubo
