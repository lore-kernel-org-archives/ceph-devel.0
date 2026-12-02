Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175677;
	b=QmfITzD/VD5m6wXAr6lm7i78Caw8aux8SCEQMMJUPE7aFaAWi3RxPjC/jhJuPu5xlM26
	 VlyKR7Oneh8o2U09xBVWGdyUacqGEbxBFaAM9vz7P9dqVZUlU3JWElADeTxhLyocV8fqI
	 w464fiEoxz1uzS3DD0V/ohNrzsqp822TexUnA2Rdfq7oNwCPOiBVDgqK2lySQLcTa6xUg
	 uBw42UT4vvU/hJjG/vfAH+zpjGSjRndGAKD+xheI9B7MdPhl81gleQDOYSD2ixNe3jqy/
	 LqkH+By+p5PuzT58SKaGvGSsaD8LPIVjUb/iSuOOoKuYQoaAW0I3YDOWicsv/SJM4EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
	b=LDhH3dj0ZYvKo6/jEghexhvoXysKwCrLtjiYq43zMWbOWIL26pDkkjMV7PM6qHo57XTm
	 7b4F6ryzdh7K/fWavJqPZQPuyMITt3SROpVnsDlkOf+yXuTwTmAL9fuhsOdeldTMLxW3n
	 8pf7Mdo7nPGq0QdldytLEi38k9GRA/qrvVARc3YLylvkqGYk5icJjvFa2Hrcn1SgRroFg
	 mqleXSQwfOOCTSf81ixBnJGL21KJXFo/JSBrN6rWnc8furzduBY7IBG86MC1Vu4mwKdo5
	 R7ojRoo6wnw67805aVNqIVOBUpYZpG6j/1YrvTlawsonC/OA7g9a1hbYzEorl406rzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=LzJdnqC3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC701606A322
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 01:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC701606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=LzJdnqC3
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a1623d0so1601982166b.2
        for <ceph-devel@vger.kernel.org>; Tue, 01 Dec 2026 17:41:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175670; cv=none;
        d=google.com; s=arc-20260327;
        b=KJiSt6rsXq5gB6XNVPyo/er+I0fPhTPOLEtpCay0fqPO17UJcdJWXm5u+OvX4yCRM9
         M1iBlDaSwM69y4mJRA02d/EYLcGEXjlyV73RJ7+owynLqGCVuqmLUlEdiQHOrhNy5jaQ
         8EtWwXfX4JaKuk9LKZN3zR5BB2PDi82L40JznGpAUkQ6vQyLmekI3jS2Q/PK5DejJICz
         k3cTkhW+MakGaUKU4PIV1g9pdHBYWlRIg5l3D/0kb3awHqX8T+qVt/nCNyxjKi7DW4KV
         1GDiqBj/MjaLUq+ffknZdhZ98+9wB//dkIvkdM4qcQ5vkFIaRF7mvJUtxUjpZBOAUS44
         BgEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
        fh=AvQNAnhoRRU+gSxXhoodIquEcg2LVjTnoVQ8bQcYyn8=;
        b=Y0/RK+qKSwhtMyRkBQbIoTqO1KdHCc392eWtKnLr84S8bfwSefQk6h+gUoyFztGMnc
         WA9T/PhcwYPd8plD7Mse7gfrq1ld7pP1pptY2CQRsffdTfzvl+X2oiGQfRohSN1R6KED
         QanSdwzcwO/r+YZXTpNVw5SyX2ELIv3hZPBoGKe55V9cxFvgE6o2W0w09jQL6wNPjbkk
         xwa5AmXqttYMR2JmCBTHlS+FqFA/9Lz3PqjQT81tNzhh+AZHOPFJHiaBz5UQv2tCkPBS
         8+Rwix3gKpx0LSvoqvSLJurX2S3e6zQcKhO1NzThzadJCLvMq7Nd+6w5yHLFU10YsbPK
         0tdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796175670; x=1796780470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
        b=LzJdnqC3IuEic5ksuju1YjydX1qN8XZbAbnPAx2uUJVa9V73b/KT2RTYZn0eCaXNBb
         Fel5xPbbB5YmpgPeu8ppAKR2mX237AUH/88KI3M5g7ZBQsNCcYgMCxGI6X/Ud9HLUxf3
         KE2QjPfRko6Ss+5ED7ivoDtE7xogOARwlWNBKOYVZOsRDhsfrPno7aYHHWZh5TQzhrtK
         PODrJbu2aQvIbBTZtW5TsqbHghLjwTIhXIznxIKVC/m+CoaBfe+Ujt2Mjoba20qW7/ui
         fZ3bcFvZvB1nz/1FlRC/YSm1UE90JRAwsZnf3yhow+G48XaXmRU9Zsumskyzzc6wqvWd
         XBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175670; x=1796780470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
        b=ay7b4vIZnOhR5HcJlWB6RFK1bpWmgKlSalqC6QgGsG7y+ncIRorOAE0Jkx4XmX3d2R
         e2w8eH1zjGE/HQNGg+RTlDBO+fc4oy+VxqR9TWD9jRfEHMzrS2hOuCU4sYOyfcPmzBjG
         LIIQevNqHPl0HYxHxpLNW2bIS7AkOeFBITJMQipx+UbVYHIOdb5w9ROLFlCSoDd67Qp5
         gs2XxN8Nh9s0aQkLdadQNCWO30dsQ/oR//2bb8TN9b4YSlj91ib7N2995lHFDABaSzqn
         Mx3wVEGoCj28g5cX51i+rhEwzZ7IiVo5a9MwtP0jqFWQlbXAw9dY+Lp1vI/uxto9Uo7x
         /sBA==
X-Forwarded-Encrypted: i=1; AL+hErFSgiy1dbfAeAom4VtN6nuj06LAQIlpAygcHqkdXQD6wpNLEMLgp140MFTc1jyriUSs0Hi1a5lbFD10@vger.kernel.org
X-Gm-Message-State: APuU4Z8+QiLT//5ZiCvlCoU7EYhEtC2c9QJBL0W4w0R092+U7uShMdK9
	hBS4MRJ62GI91Toz3LrS7Gs8zk0lBENPIUJ5gprSD5Zedqw2DKwuiy1JbWIv1YfC8pDjzYOrSzu
	GwuNa9PZ8Lo3GhaRMdcwiciWHP/EhzhMh9c+yS//TzA==
X-Gm-Gg: AZFdTZd0kQ0qDh4fqTvqLCa421WUH7LInT/A0UhhLdye7RKsMg3RY4FNTzII4kmrhvh
	88zcywHdPdP74sWwPJDthL5TtsTSqSYUZs3984PI3AFXjIFad13xcPGlILJziDUSvV/iYPk7tx2
	gICjo9NnUxUSLskmQGA6ukHivjDgSVj0hXrWxrd7+Tn9TLWLF0sXvVKaT6j+tbZorZkF/+aj827
	IIDwOtwbhxielL6m1LyNDbGthO9cVx2uzkJh+F7YQxRTt8VT7lGaMQpJSlD/5aWBygX9kwaldFP
	dR4mptCOC+b26sBw+6dY283n/xcczKY10eaoTe99jl4DIzqTMcg8pIIF30fK5pzxMbPA05LSghd
	qb3fm9rJO/cgpWILsqmbECUrF1ova73oOU7KA9OqLUJiDvmmdz9kWyBchHDkHgr3h1Yp28Mh1/g
	iCbkz5tNoBdWL5EatRNzWiWOPu1O0=
X-Received: by 2002:a17:906:57d0:b0:c40:d920:746f with SMTP id
 a640c23a62f3a-c513aadedddmr2606605266b.46.1796175670130; Tue, 01 Dec 2026
 17:41:10 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ceph-mdsc-mutex-optimization-v8-0-5bb2299ef4ee@clyso.com>
 <20261130172806.129767-1-amarkuze@redhat.com>
In-Reply-To: <20261130172806.129767-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 2 Dec 2026 03:40:58 +0200
X-Gm-Features: Aa3M54pN2TcDnfBqxbWr1TqKsYDdqFduLSdp1zvcOrQMMeAu2_OmaXxAC7FgWks
Message-ID: <CAOJNxRLRie8YQkxoyL0tGW6d8EEmv0WkNDyn7KfGBiUXD4jn+w@mail.gmail.com>
Subject: Re: [PATCH v8 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, all three are real; I reproduced each one with fault injection
on a KASAN + lockdep kernel. I will fix it with V9.

BRs
Xiubo

On Mon, 30 Nov 2026 at 18:28, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Thanks for fixing the replay wakeup and the async-create submitter
> self-wait from v7. There are still three issues to address:
>
> Patch 4 drops mdsc->mutex before create_request_message() reads
> mdsc->mdsmap->m_epoch. A map update can free that map during the read.
> The ceph_monc_got_map() call also reads the epoch after unlocking.
> Please capture the epoch under the mutex for both paths.
>
> In patch 5, a delayed forward handler can redispatch after the original
> sender has handled RESEND, even after a safe reply has unregistered the
> request but before GOT_RESULT is set. A delayed kick can also send a
> request that has since been put back on a session wait list, leaving its
> wait node linked. Please give each resend one dispatch owner, reject
> stale work at handoff, and unlink the wait node before sending.
>
> Once request encoding runs outside the mutex, it can pick up the zero
> that __unregister_request() stores in oldest_tid before publishing the
> next TID. An MDS that interprets zero as trim-all can then discard
> completion records the client still needs for retries. Please compute
> the replacement before publishing oldest_tid, so removal doesn't
> expose zero when another tracked request remains.
>
> Thanks,
> Alex
