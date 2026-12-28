Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=118.184.176.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424846;
	b=pf4Hbn39xaHrR+mn7SvebPAcavU/zQy0v2yA9sHOTfe4BPoKrAQo+4fMiLAVCadyg3To
	 xf78X8etHwiwj+hg0p1Sc+5xW3MopT2bUu4f0XA77u6DtPjYVnuihk+cGhV7N7qB0E5tG
	 87c3gEVBeHBFs2yObz8sE+tQKlVVNIbDINeh2L6asE58halMhded8acvRpkGmCrmsAu6R
	 UL/spQ4UICurMWSt05ijVhJRqetFbK+heNCPSLdhnxyw3VXlVLFqgxvh4t4oCkVLUSHH0
	 9BtqPeI+CO0L04GREdwRBhUXU9O+ZvDZGPEnp+MLffy+8Y1abuYBn/PnZUjcxvq6Isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yad2YEg5bNBdgrVD6VJH9R4hgFXhoNxi5RdPLZhNMlU=;
	b=vBrOlA/qH4vMvN1pU2D/Bv1UZytyQD4gaIibxYY/CmTeIG47hg6KpR7bEbfOfYXJcEC5
	 QMBbkzH7Gbb5oMyCde3KVh03F4ZoqzLfdL/ddaT9ojTAM3aiw60wD0Tg2aHmXwS2GxZjn
	 rMObeVTPjPy3bH78qBizQJQBpx2n3Fh5DPa4LXF0aJFOZClf2h38y9WP2BWQ0BgM2rnr4
	 DPeHCVHQ6rangUEFJLfKXxoACpRBWtcmbfPoXSxbfivn8CGcQq24FI82RWavkID16z3LD
	 qEtTOVOwCRiKuohNf70Naa2zTckYiG/WoNQqB8kPNXrr2Feo3ysyTee7W6QFn7gAQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pubyun.com;
	spf=pass smtp.mailfrom=pubyun.com;
	dkim=pass header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=gNZ6RbrP;
	arc=none smtp.remote-ip=118.184.176.20
Received: from mta.pubyun.com (mta.pubyun.com [118.184.176.20])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FF2C606A31F;
	Mon, 28 Dec 2026 02:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pubyun.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pubyun.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=gNZ6RbrP
Received: from mta1.pubyun.com (localhost [127.0.0.1])
	by mta.pubyun.com (Proxmox) with ESMTP id 59CC9217A979;
	Mon, 28 Dec 2026 10:27:15 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pubyun.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:from:from:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=mta; bh=yad2YEg5bNBdgrVD6VJH9
	R4hgFXhoNxi5RdPLZhNMlU=; b=gNZ6RbrPSsrTRBi1161TXwIVNE9hPCLWlVyr2
	Vrirsy47dDKWGQi2ES4/NiJd7/91UQsoBfjRhhAwGK7bqN7cPiuAV5L6N+4ZLwCR
	oLbyAaJixczqIOJez9XeDqlczZRO+ExRmetEIJSjJ2x7HlXo5qjEg+xrDTXpnDS1
	+ZUrx7gkYDeHDEjg2G5KTMaUoB+Ey/qWluH9+ti/wZ49L2XBuDYdd3zvV5+b7lX5
	1CFx07rlR03ioynI10XQF3I/Bn//2wjTbQ17MR85VhEhD4OC416afOoRq/Bz091T
	5cu683cHtVBoQyw9ZY7qY3mKBvI5TRzlc4XQFl71jA219cGHg==
Received: from pubyun.com (service.pubyun.com [118.184.176.3])
	by mta.pubyun.com (Proxmox) with ESMTP id 2A631217A490;
	Mon, 28 Dec 2026 10:27:15 +0800 (CST)
From: Peng Yong <ppyy@pubyun.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: invalidate fscache on writeback failure
Date: Mon, 28 Dec 2026 10:27:15 +0800
Message-ID:
 <179842483507.1673063.8016330717238327248.ceph-fscache-inval-rb@pubyun.com>
In-Reply-To: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
References: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Type: text/plain; charset="us-ascii"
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

On Mon, 28 Dec 2026 09:18:33 +0800, Daolong Zhang wrote:
> Both ceph_submit_write() and write_folio_nounlock() copy dirty folios to
> the local fscache via ceph_fscache_write_to_cache() before the OSD write
> request completes.
[...]
> Invalidate the fscache cookie via ceph_fscache_invalidate(inode, false)
> in the error paths of writepages_finish() and write_folio_nounlock().

Hi Daolong,

Looks clean and focused.  I checked the CONFIG_CEPH_FSCACHE=n stub, the
NULL-cookie guard in fscache_invalidate(), the non-sleeping lock context
of __fscache_invalidate() under folio lock, and that -ERESTARTSYS in
write_folio_nounlock() still redirties without invalidating.  Dropping
the .flush change and keeping RAM folios intact in the earlier patch
also makes full sense.

Reviewed-by: Peng Yong <ppyy@pubyun.com>

Best regards,
Peng Yong

