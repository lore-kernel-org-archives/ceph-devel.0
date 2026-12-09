Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842778;
	b=PVnNgpEYDe0GRFKebHw+0KGyehG6+Rda3cqP3vHwrftQqf+EcWop3b5mnDZ1UGtcKpSq
	 irIyKMERdhHXZOjKRr8xklJAvHif/lwXJJfx0YxXqLBHcAxGhVdI4tSSvgRrH+PT9rdIc
	 1Sd3LCfFrhtsxkRNoq9nx6glY0O2T4DfFbwNyvnQbBI0xZ+t2nt9pnyyu2Tp0sSf0r8Z1
	 rjsYB43cgw7WL/TKkNYbfb30yqnVQTijm9D/Unmf/M+PbaGeI84cAKJAdx96HLoSjOTkf
	 8RoNdIO3lXKXpp2Vsp090bY7C/Y917qSAH98WwHhFgr3lcif3LCWKogrq3NJym9VpAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
	b=ovtDMTln+1AAQ9PSMhZi2PrhwB8aFjYcPT/mvyytFG43XhCLhHS2pTZeH4jcPt8Tjli9
	 NoZxl6WldU2oZKh06BRosjwIc2pggcm1c1+pGoetht72Tudp/rLRptHzQOtAVQ0LlA1h9
	 xNWx5DNgIw0WjYLs86vIy8/nOuQBfw7a6HguGaa4ylBwJMriXc9ybJZkq91qfivQuWM7O
	 5jiojVhDD0AZr/qPmbSqrsP53Yk8XrZl/K0VA4i2AOZgzBx8PJE0Wt9/xPQQMLmOZ7ycI
	 uYjqH4HemaVDixrRZS6Y4AnySvvI6ZVdWnAJkn2G6baCeCIbA3BMCgk+UQhrKMKMsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fHjnbPhq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VQvs6GXX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E511606A323
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 18:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E511606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fHjnbPhq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VQvs6GXX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796842778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
	b=fHjnbPhqTtj4uSlfMkQazzhLZxdaART/DyBWB60KUPx1kNeKDKX7FeCeUQKsTeGpxxJAGE
	MmLbS5HBmhOpwcyncqN1Mal4Zm3v/rKKhZUTEx5dpNwW1khb7Oept5gwAPoGjuLQ/MjXgu
	N915IJYLFGt4HrXlMSWksfo/ruqCUZw=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-vB9UcRWpN1iaaSV4lJFD-g-1; Wed, 9 Dec 2026 18:59:35 +0000
X-MC-Unique: vB9UcRWpN1iaaSV4lJFD-g-1
X-Mimecast-MFC-AGG-ID: vB9UcRWpN1iaaSV4lJFD-g_1796842774
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso20640221cf.0
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 10:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796842774; x=1797447574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
        b=VQvs6GXXyFg/6lIEGnGq5x/xD8q2ob+q/9Gw4qv+wsxqjYk4ySs6i6eaHM+ub7I3l9
         962izoQPAYBZYu4OSdWcfxV/pTpoxPHpPk4BE4Eks8EWmAnO1rw+iZBZnQbWqTjA4GB+
         EkSKLJx400whqxFmLGbjQnKGC7d3nNjTYWw8kw7/GMX1bCQLsr6nh9ja4HMUQSeGm4XM
         aOQiwuao+rSpURRUhDsa3BKjuiUK6MOSjdSiVhO3+NV5jWIIcRCivNomC4JIXd15ZLLt
         LAHd1uDjCkmOH5UgMKD/lo/dzDlNsJFl21NEXOMgePlhtPWwC3sCIule2zlqN/Q+hndP
         PTLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842774; x=1797447574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6rBWr+00nS7KFoWDAXpyoAdVX4vCWre78NIChaPrWs=;
        b=d7dHHrkRNxV+dozrJ7eD2hB6OLCJ0y364wDP1sJqxWt5Kczm2zv0d7Keh5IvxZ9l/q
         qxRriyQ+ZC3B1fK8lBGMl8cyuoTimuNXm+tiwHkvGi5MhE0MVVmHDTKQjMpvYjcZBvix
         t7uoH75Vg3sRGyzkRM1oQ37gFuN2lFYaeC57vQS8hdjrbGf/s2ZmY7n6jA4m3raO6Rc+
         sF9rKiKLriFwya1lAr3NW1+YFtHixY75hoaeF1vnUR6b1veCPK5zQZvikUpwNDqTt41F
         Ggr+KM/+4K89XkPh4zYCK5SJcixH+qHITh9Px1ansDKktKj+f5avkbSUlE54flwbdTGP
         GSjg==
X-Forwarded-Encrypted: i=1; AL+hErE14vaOm+Mo1Rvzxl0ACPE0/+OSH9j8zpTVVqKHIi/nFe1g2jAtRNq+YaF32+aW55EfnIs19XxUsqpb@vger.kernel.org
X-Gm-Message-State: APuU4Z/W3kIGdIJp1hboJScnSO/6ZclB7Eos7AYc4/gjKWScdibZ0eVI
	i5sJHHsRfPUVB/fyXsB3ZLwGESrdl/PFLynW6+o9wVHryLQv3A4RUeRE2ufh3JdLr2t5kdnnAEc
	YHfEY+GTIDCVftOHnFBvVZxeEzAObognh4MckjLXZ/+7f2cUrZ/BPsx8YYNW/Iis=
X-Gm-Gg: AZFdTZfDvOMXxB8XF3kH02YR/+5Y1EzoymDWWHrUQm2CTeDiHwOQnFsMkqbLAbrUiKT
	nIvhiOjwPTHPRg5oh++kPmkAXTkuRU6hW0wt3bRGMOqTro8eWUBM/2ICU06rQlnnl9rv2g+9l+q
	B+keaJRYUW/nN4gfll5aiiX+bw5oDdkGGrsxM4z3o2GdaPudp2+40sZ7GlQYuZmYisbBQ0yvRYj
	7e1Pv3hGaRZOmbaPdJbpNrh6J8znXkdrPCnEAd4R+5jEkg4CzVQRAqqdJJWNlu+n6jcI6L1vtFV
	59tNtBAEvimjfY7/tt2TKld1E60YWLJWshiOjzQF4+XT5ZKWY1hYrKvkbJpWl5T0jaojjmwKofw
	8T8CpvyXdBqAAjOn4HM2fFSDoakR8AO4zqOM8eDVfss45UQdI7jAP5M5Iu0ubco+rOYCEGWmT83
	RTo9fVngdvjFb7VXKzb/K17rQbh4k5DxLQMotgTjF9xmB4YQrnGsfwcR10yhFzKy4Yn1zFHsvJr
	y4409Jh/HcR7fcBR3atKa0peiZ/8qJiYRD7EVN3yannIqXFIy2D
X-Received: by 2002:a05:622a:90b:b0:533:2c5b:d668 with SMTP id d75a77b69052e-55e7da3aa11mr46639111cf.30.1796842774445;
        Wed, 09 Dec 2026 10:59:34 -0800 (PST)
X-Received: by 2002:a05:622a:90b:b0:533:2c5b:d668 with SMTP id d75a77b69052e-55e7da3aa11mr46638771cf.30.1796842773863;
        Wed, 09 Dec 2026 10:59:33 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3170c0fsm24576566d6.31.2026.12.09.10.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:59:33 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ceph: don't let a mapped write overwrite other clients' writes
Date: Wed,  9 Dec 2026 18:59:28 +0000
Message-Id: <20261209185928.2804456-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
References: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Xiubo,

In patch 2, fdatasync() can return success with a tagged folio still
dirty. If the merge batch stops at a busy folio, ceph_writepages_start()
can release the remaining folios without revisiting them. An allocation
failure has a similar effect: ceph_folio_write_done() redirties the
folio, but ceph_merge_batch_flush() drops -ENOMEM. Please retry skipped
folios for WB_SYNC_ALL and propagate allocation failures from both the
batch and single-folio paths so writeback can retry or report an error.

Please also set dr->base to NULL when ceph_folio_note_write() sets up a
new lazy-I/O dirty range. That range has no saved folio, but writeback
and cleanup both read the field.

Without the cache or lazy-I/O cap, writing the changed bytes doesn't
make the rest of the cached folio current. The merge path drops the
clean folio; write_folio_nounlock() leaves it in the mapping. The
single-folio fallback needs the same invalidation. When a write fault
flushes an older snap context, refetch the folio before using it as the
base for the next mapped write.

Thanks,
Alex
