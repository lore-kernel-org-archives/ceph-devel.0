Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224432;
	b=ySyASAanGw8JGyBUD8yciNDhxKfm1eQSEundMW8vJnjd+zTl3/ji6YbX0bFryJkTHnOq
	 zNyInxvMlqvNLiV2q84EI6cQcHMyaN/Z7QmXX+sRRUyuzatdHEvWMybLH2pflJ9bD6+AL
	 uCWoULKmsJvJVCdnAWbI6FGhPgYU35ah4UUmCZFC6sTVZgLu4Fe3IXULR9dn6CcejGXm2
	 h4a43Yzk7k8itc2YHVW0jLNQm4xRrV9g/jSf+pSxuK+Z1lgWPvmVFFZRsCZzvwo8Z7sPv
	 InDP1GM6wIXfHha3EQBQ7i0ey+MfMqvBMt9K9+1sHP46i67F+kzEIPjXwq1G+vDW7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224432;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
	b=yf6Ox6PHTtVUx3BmRRcF3yt4d6bqD5K/2f+8DiiiGAt00EEDKO4raDZUDDRiWcoBOjKV
	 xy4OO5hjESq25mtSLzkWZoNmuQ/PEgcPCidNJdSW4rYlLUJ/odqP+QTb2KXKmVmwmmWb+
	 DM1cek6pj5n9Tcm52D2n3xTaqliDdLSQRt8SM45peujDIEFO+9fwU/hPaF2dC6lnhnD7e
	 HY40g1imnOGj1U+kMeSMmow2jccLrkTRtEykPsLylwoMRf1G3mn36I/A48OByWHfpxjAY
	 EbxmMSzl3CdSM+FdDEXT2jA2N9jWKDEwZCliYJuBvNDyr5WdLoWH2g7vbrt2wpCkHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dEHRVnp3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iPkAgMXP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883B4606A322
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 15:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dEHRVnp3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iPkAgMXP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796224431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
	b=dEHRVnp3bCSp2gA4rFrNR7qzqJVQRhR3UyLXIZBWt7N3adsk3o29SaTr/M2ZaKk8w9N+8a
	s5a/KlD0Xf3w8mDCpmoMCZnZj277XIKXsgabJPtoNc+VCVfxZsjW+Ric8gjCdfuXGpxcy1
	wXbHtGvdIyWAJZORIhvvRynV8dcOVcs=
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-149-OzPNdqSFNm-axhYR9u1vuQ-1; Wed, 2 Dec 2026 15:13:48 +0000
X-MC-Unique: OzPNdqSFNm-axhYR9u1vuQ-1
X-Mimecast-MFC-AGG-ID: OzPNdqSFNm-axhYR9u1vuQ_1796224428
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2dffa1186so2537669137.1
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 07:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796224427; x=1796829227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
        b=iPkAgMXPPCz3d6YmZluRxZm/3xW8mXlVeC5jZHF10JBO1qnWW1a82tuOBh9HFyWPJi
         NaSWlDHhT9jen0FXch+++7B0EPQ8n8LAlChsUn8rm8zaEvMDUaNXgDI8I725mvpOCkGJ
         T2yeRyGD5VqU1Gxyr5ECb65mlakEztOsKf6tuBjinGhvWKMOZ3fmhgO3FmAcde1hUQLH
         ZFVVk9O3db3HCj20/utK45qilUDc/eMck5BlcRHry9E0VjDOH0hsPDh3DLKCgbt+QZhf
         bIf9mQVvWz3S0uB9YrAxlZkegy2cmvcUWsGWQyzqUZ0vsUw9FNDpa1mi3QAY9dHXuAFm
         w2Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224427; x=1796829227;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1wJHpaWuhaFR2t7eB1sBgOkEpN4hzwcGDBK/kqHwS/0=;
        b=eSWwzzeJGwo4PRBA0ASCq6OdYc0fJNox1iNcvMEovHXJCR01ni01ffdFgF7xkTW9aM
         obf4/675Gf76ql8s3gLs7G9IU5h8q1p6Zp7+wakusv7lGFs2gKJg2UYDwLXml0dQECsI
         yFH5s7q6BN5Vuu48L+Xh5eDfWn9p3XsJj23kj3qBSsnG1yKt+/0ENZmlVTRA6K1ahrDt
         HKGt6dSxv18gm2yLSlFdatFh4m7mPLvwomtL3zKBpnLg1CElNnr2HWSCgdMj5M+PYw0Y
         cpyLEiq6sNnod7+vk8wBhD6HRIw/I7APOLJkSeahjs32YIaPCgbugiErGO++Ab+V6sBc
         c8uA==
X-Forwarded-Encrypted: i=1; AL+hErFLqkhHaaULgfumcN8OppshLHZYHp68P+uLIZWcHxNTDF/cxy5H7gtLgUik5IWwTMwE4X6c7xm9OKTn@vger.kernel.org
X-Gm-Message-State: APuU4Z/x8aufKe8iyHCsA7cQOGyr8gNYqipZNPNPSA5p1BSBEPnZ3YlQ
	Af486IYor0bK+F8pqPeYiRoi3WT8jhuRDq5EkXS6iROmbRRl04pBErlPDLGF3r2yl3eCG2YCbM5
	RaF5QoaXWKKfwzH9ITqjpMm2ypzSVnTbb9C0+ESQyOoBhpeQ3QFVmaqax9Q+MgbI=
X-Gm-Gg: AZFdTZeOwpiefUFosWJUP4QJs0Z3g1UQLk+NBddmtfpgy8WkgTBO/vcZ/cGS7kao9nG
	8gP5cfUO36UMCZj+GO4/puoCFvOEVSNBHqXItkJ7tb8h9aPEzE3mTr5tdiTBUG8cSP1XlVhG/OU
	WH+9sO2dgVkc2HwLvLBKueAJwsU+3Q4uS8vksJFIGHrcesKLiL0kRm/mxuLMnyg5gEmB6Fq/tgb
	bMmDxVaTn/g10NcaiGzJyxeDQpsOY7ufxRRpI5f5zjq4KMSg3ei4KfElet7EWrUMFgzPrAofq9O
	GLOiixfN6e+u60AuUbrYbYMPm/DxiT38PD1zFD3AM75KnYOoplqEC6NXipiXKBXQZkWRoErlT5b
	q750qISi2ZSYVXqv2NuTFVsepPZZi6j+1g68w+f8mOEVNcvvT3el95BZiOlm0IscqyeNjfuV8OH
	cgQ9A+mmh5BSyAP0t7i3khC6410W1F3kVtQGUvwGaWDiJJA0z0MSbvOI9q9hV1XxCMmtUjZKRcn
	c6R/3gEQQjQ6tnPE+dFjFFBBYTwMhJXI8Tug4xU0EoHxHwTbkpc
X-Received: by 2002:a67:e115:0:b0:7ce:6474:7216 with SMTP id ada2fe7eead31-7d7443257cbmr20213928137.36.1796224427494;
        Wed, 02 Dec 2026 07:13:47 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7ce:6474:7216 with SMTP id ada2fe7eead31-7d7443257cbmr20213866137.36.1796224426856;
        Wed, 02 Dec 2026 07:13:46 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0a454sm350519526d6.35.2026.12.02.07.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:13:46 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+408fcc361565713f@bugs.sh
Subject: Re: [PATCH v5 2/2] ceph: defer the blocklist and fence off the MDS worker
Date: Wed,  2 Dec 2026 15:13:43 +0000
Message-Id: <20261202151343.640309-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202045041.130195-2-kj2864@nyu.edu>
References: <20261202045041.130195-1-kj2864@nyu.edu> <20261202045041.130195-2-kj2864@nyu.edu>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Kaho,

Thanks for splitting the bounds fix and moving the fence work off the MDS
worker. The deferred path still needs to keep the client fenced while it
handles the error and the blocklist operation.

On kernels where i_state is a struct inode_state_flags, the new I_NEW test
does not compile; inode_state_read_once() is the accessor used in this
tree. On a snap-trace failure, discard_new_inode() consumes the target
reference but leaves r_target_inode pointing to it. It also wakes waiters
while the incomplete inode is still hashed. iget_failed() marks the inode
bad, unhashes it before waking waiters, and puts it; it is a candidate for
a target still being initialized. The request's reference needs to be
detached safely, with the create, async-create and unsafe-request paths
retaining the references they need.

A direct writer can pass the shutdown check and wait for snap_rwsem while
the snap update fails. In try_get_cap_refs(), rechecking the fence after
taking snap_rwsem and before taking the cached context would stop that
waiter, provided mount and recovery cannot clear the fence. That check
alone does not cover writers that already have a context or queued I/O.
For a wider local gate, ceph_osdc_abort_requests() fails ordinary OSD
submissions after its abort latch is installed. Its placement in the
failure paths needs a lock-order check, and a writer can still enqueue
while the abort is waiting for the OSD-client lock. A wider gate needs
an ordering shared with submission and resend paths. The abort cannot
retract a write that has already reached an OSD.

One direction for mount and recovery is to keep the corruption state
sticky for the lifetime of the client, separate from whether fence work
is queued or running. A matching mount or an already-started clean
recovery must not make the corrupted client usable again. Coordinate
recovery with the worker so a nonce reset cannot make it blocklist a
replacement identity.

The monitor wait needs a bound on the version request as well as the map
wait: ceph_wait_for_latest_osdmap() calls ceph_monc_get_version() before
waiting for the map, and this call uses a zero map timeout.
wait_generic_request_timeout() may be useful for a bounded version-request
variant, with cancellation and late replies handled. Separating local MDS
request wakeups from the remote wait would let local cleanup progress;
sent and unsafe requests still need their completion and ownership rules.
Moving the whole ceph_mdsc_force_umount() earlier also requests session
closes and does not retract writes already sent to OSDs. A denied or timed-out
blocklist is not confirmation that the OSDs exclude those writes.

For testing, fail snap-trace allocation after allocating a new target
inode, with a concurrent I_NEW waiter, and check the inode's lifetime and
what the waiter receives. Pause a direct writer at snap_rwsem while failing
a snap-array allocation and check that it cannot submit the old context.
With a client allowed to blocklist, let the command succeed and then
withhold the version reply to check request and unmount progress.

Thanks,
Alex
