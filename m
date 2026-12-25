Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=118.184.176.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171620;
	b=g3r7oLrnP2aZuUqIsh+c7WZHzsWhKb8YnEQA8+X/Nojfxy3nYzyvSxE+caBvBjG9cc03
	 0xB8oRq8nZaXviiSXRIbJrsKqRkbAwSKkncROg/Ailk0aArScqV0n+BHw44a/+KC4MfF2
	 YRdYwCyfgkURKMFPzAE/6BxW5W6DAtnEHyXMY8RAuBKk4YMJuUV6hVQud6kEpQkL5Cq1z
	 /rbV4xQ56e9plBbAZHFbDqWXmQJRr6qd1CogNmDGeHnheXO2q5onzuxftur/8dM4I0FHV
	 zua62vrbinug/V9CRqLpiJ4mOEKuie5KNCTV8AVNKQXhd6vHUo75QF4pH6PEJ0bUZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date:Message-ID;
	bh=8wGE2TPAfDsiE+m8koqGGZw1LcGaGnL5i7BHqIlT/DQ=;
	b=unn75bmDG3zD1Qq7L/TVOn6Dp+1KLH7u0Yo6pdPLCekDHy/F8nEzC3+GsZagSTFDfwUz
	 3BsVzmyMiQAUHNho2VAq9MOK9E8vlm30tE/Phmmt9OPZBNA+kHquGng/vmnsumC6bA9fh
	 pCCpOOmGvvT4riX/uP2Uw9qt6LLSUchfDqdA5i6EjD26YNPmdPnYrdkC+jD8boTTqQbhM
	 joUHPD3p5NkI0aGs5byWXfPRf0Bbl51UmsJPE3BLX1u0O/7ymXjNyXQoIkDGkKae5cTyd
	 0UCBL3k3XjZx45owjAsXT4hH+3CBrFkEuAHIr++qdedHb7AxvVckyzZBzPadlQqxK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pubyun.com;
	spf=pass smtp.mailfrom=pubyun.com;
	dkim=pass header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=GiYfVqRv;
	arc=none smtp.remote-ip=118.184.176.20
Received: from mta.pubyun.com (mta.pubyun.com [118.184.176.20])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E0AA606A31A;
	Fri, 25 Dec 2026 04:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pubyun.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pubyun.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=GiYfVqRv
Received: from mta1.pubyun.com (localhost [127.0.0.1])
	by mta.pubyun.com (Proxmox) with ESMTP id 3BF61217A979;
	Fri, 25 Dec 2026 12:06:49 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pubyun.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:from:from:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=mta; bh=8wGE2TPAfDsiE+m8koqGG
	Zw1LcGaGnL5i7BHqIlT/DQ=; b=GiYfVqRvJnclZEVEzsaKFKgpapciyv/zuvhev
	6MbYsAF3ol/KJgXzjST/UL0MtFDpZozI8lODGWviGWH9R8A4Ux/+5cx0Bc5MIb0X
	FonRV29L9HO2oXp6SZ5lZD6CwGQm8aE4SCd42YIxwWyHJSnI0YLNoBSk9rGJN8+U
	JvGdjTFS4TRzK2HJb8CWtp4F3fDII+qLci18lY+gnDLzMWQz0+UQ6EEHHeLYpLVk
	ISY11zuZyUBA0YOmqZBvmHpBaY0pm0dURym2hEkMwZyLJWm4xFaMvA0rPwV9CY+T
	jXoRTh38hefzR2F5anNqUgDcwF5hAGF6bTHSLRO+Ev6BqnG0A==
Received: from pubyun.com (service.pubyun.com [118.184.176.3])
	by mta.pubyun.com (Proxmox) with ESMTP id 0B236217A490;
	Fri, 25 Dec 2026 12:06:49 +0800 (CST)
From: Peng Yong <ppyy@pubyun.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ceph: refresh stale truncate_seq during writeback
 after concurrent truncate
In-Reply-To: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
References: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 12:06:48 +0800
Message-ID:
 <179817160896.1193671.10684204694554951488.ceph-v2-review@pubyun.com>

Hi Daolong,

Thanks for the quick turnaround. The v2 changes look good to me.

In particular, returning -EAGAIN before folio_clear_dirty_for_io()
leaves the current folio dirty and in the batch. The caller can then
submit the already locked folios with the old truncate_seq and revisit
the current folio with a fresh truncate state. This also avoids taking
i_ceph_lock on every folio in the common case.

I checked the backport to upstream Linux v7.0. The helper there is
called ceph_check_page_before_write(), and the surrounding folio
reference handling differs. With only the patch context adjusted,
the CephFS code built and linked into fs/ceph/ceph.o on x86-64 with
CONFIG_CEPH_FS=m. I haven't run this exact v2 on a live Ceph cluster.

Given the risk of silent data loss, could you add a Fixes tag for the
introducing commit and Cc stable@vger.kernel.org once you've confirmed
the affected versions?

Thanks,
Peng Yong

