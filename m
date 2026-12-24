Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088897;
	b=zX7FD/YH2YGnkW7hrFgB4YAXJCcUQK0SIvDEuwmzBlIDPJSekb35n9WSfeR/QEbU4AW8
	 kj+vQ3SDkSEYQUm5ykzmjj1ATHVi87ExVvAbCopDTgYO2FzJLBZOp8wTz2oU6t4xnxN51
	 OIR1xXBpXanjvbx/8eTaaiIxxsM1EOTHhZO5lyuVcd2b/cjnBs7/PUt60Tkm07Iy4MxJu
	 5T0s4mRQGlGfLc7Qw5V/MxqpwwTe7rMko9mXngFjomYo2zUZaTX2Vs6cpcJ2Y36SVheEO
	 EwGA8l+G/agoK7yk4ipvYwrFu110O7MsHib87soj0207yQZW4CWkc0qoj/oIMp0cvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HS6Pis6WaFyibHajtPUaUXzkw2lIxRUfxBVqoZH60L8=;
	b=p++OnaKt2Xa/jY4sUQwpGhOR/+FqJcdzjhfwnljL3FwOqt+FlmTbGJ4db/OJQhLlW6tY
	 PeBDyK44ehLnjglsjT4qh7tJhHeyHLsw+YwrSzl/fmW+NvhdgGevfOSBPQdQa8wmK8pP+
	 psBaRqjU50wcYkInU8p9NRZ2CkxoeNiPexA3VzL65EwbHbiZiCbtoGbJXq5QjU5HNgMir
	 wrXZjAsyVFy3kZCFbmTqG4B2WeAdj5oFS9KirAFt6cSZcFPty9+g+n69dp14uza15Nb9J
	 fU/xWc9hXLYwLJLvqbGeJGZW7mXVSKUIOEpClgoktYbN/ZJQD4mYu/o8gCC0tzihGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RSmQlezC;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25758606A31F
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25758606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RSmQlezC
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso3388701a12.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 21:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798088894; x=1798693694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HS6Pis6WaFyibHajtPUaUXzkw2lIxRUfxBVqoZH60L8=;
        b=RSmQlezCJyRvCBJTkyRnPWdGH27SEdyOSMEOSCLiCOYFv15z9GBg7swm1A4fGvRwbj
         QtCxeUQJqR3dJFZAmfUiKqjZBGSS6keNhKHEKU1eiQE6461sdHj+TlejWcwLa5JTDkTX
         JUnzwzkrbJ4/+Z8gBQ7UCMhjrHYECFxPQ2dz9iO1lB0dTNsKxsF6ts6c9S/uBSUbgue2
         J9BpTcnNwS/EeqBToIeaOtqyCKLFmeFAig3+BKPCtaTP1C/lPSaCoTYNUNDwdoGuodIO
         IAGfzyURqrZ4NIXJVsM3IPFzxi+s+QP5erQmHGjD88NHjmX/V9bSPZ4SGbCSjwtExBh3
         I83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798088894; x=1798693694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HS6Pis6WaFyibHajtPUaUXzkw2lIxRUfxBVqoZH60L8=;
        b=daz0cljQRe2w/xLZMgLwtXzrvQfYOiCe4gWY65lfx/nrh57fingWfwZVfhZ7G1KlCe
         kCpE6r/Dcb/SE1M3wsNWzHQYHXL+wsKcuOtXeKOJ0NavdZHrGvpSJ2R52gexjd1/Nn85
         d9FqMeuBvYneHtOpWctituN/8bEMRd0u94ZN40nVAHCGznIUIhUG5wCvm0UuhA9OimLQ
         aR1pvPl2wHO/zswX2oHXtc+ZAtERPR4RsBRyUvKexezlcEVfQEHtgJuB4NNcUFBInzrf
         rce98egiGRkwTlXNbfI8XGijf5PinYjNNSz9TCiVpxvqMwQOQMpOavjOpK57OTEzqROv
         c+Uw==
X-Forwarded-Encrypted: i=1; AL+hErGhjXbbcv6e67dh2yEWfFExfgp416lRhi8T9LKeJzHm5bu/j4dWyzVArU+FGNrg00cYQ8sy9EwhTD6K@vger.kernel.org
X-Gm-Message-State: AB4q+uFKeRWv/YzqL++YzN6T8hzPNO1GSn3rj5+EtfoQi84oQudp42TP
	FgZtgl6VufcFzb/klsombP3GFm9Ikccf4nMKj/WMKIyEwr/cx7JXHsLxUe8G9gIP3TY=
X-Gm-Gg: AZFdTZcbHGikXKTCND2PmN4rjjepaI1mvIt+zjnyH6qGZYRBsC8Ehd1Uck9PRUUvdB7
	Me/cMiMTiMAA4WEOFKGrUlZoq66YF9CYu1NUDHt5T0MRUH8C2/uds0LrZLNeUAk2w6iGxxQULoV
	qaTuD+jsMhpY6MxFoHe+3M/buvFOp6h2CKPAVd9gHJKWqjO/XUYvgDi42/y7yhXyKyFgaZx4jkN
	NcLgqfvA9jWph29IXQJgcZTkAuBpFuP3S56f3Gr+iUc3XQz4oBIr30hliuYhGNr3OveLMDc4Kgz
	mrlf4rW3VQ6MVlP7qAbHCiauPEPtkHMkRlFCM27081e/irk+tEt9hD+d/3xodJkaFKKVCPHZjQi
	t7ORTyLydiWCan/n7xp4rMEHUfjy3Rvvi2+6ylILa0V2HTEmunc246WjbtqK275xeUAiwXJzLNr
	VTAiMkH+UEJk6WaPQKX8izq56pQ4BumCQWl9sKZcd2jEpQwu235oNliG4pF2pGCkkoyuEnaONgv
	OlJ+hrWWc5z5BACowJBcdo41ZovlDMw+i789riBsPuLRNmsibRuhNiSkHP7Hqhe/+SaXwIpWJ2J
	rI3VE/t4NCi0cLEv8Ocr09rMLVzk34QaF/q35sgHxL8u2JvO/5h5bdcy264F6q4lP0F1R2+SFtW
	QJDRXjqSdwxGkUkJ0yEV74XfT3W7G/M6YRBFTO3rArJD8x8MiiBGeDyyBOjNb7mgCyB9UljiXOm
	dnvFsj/uo=
X-Received: by 2002:a05:6402:2707:b0:6d2:850c:d96f with SMTP id 4fb4d7f45d1cf-6d2ff4efac1mr3982539a12.11.1798088894021;
        Wed, 23 Dec 2026 21:08:14 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12526005b3a.35.2026.12.23.21.08.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 21:08:13 -0800 (PST)
Message-ID: <d729f10a-9715-42d5-8fd7-ec727a5b23ad@clyso.com>
Date: Thu, 24 Dec 2026 06:08:06 +0100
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
Subject: Re: [PATCH] ceph: validate file layout from MDS replies and cap
 grants
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261223001148.1211325-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223001148.1211325-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

Thanks for the patch.  I tested it on testing (52117d176e39) with forged
layouts injected into handle_cap_grant() and ceph_fill_inode().  The
WARN and the divide errors are gone, with no regressions.  One problem
remains:

 > +		ceph_file_layout_from_legacy(&layout, &grant->layout);
 > +		if (S_ISREG(inode->i_mode) &&
 > +		    (!ceph_file_layout_is_valid(&layout) ||
 > +		     layout.pool_id < 0)) {

(and the same check in both hunks of ceph_fill_inode())

ceph_file_layout_from_legacy() returns pool_id == -1 only when all four
legacy fields are zero, which ceph_file_layout_is_valid() already
rejects.  Every other pool id is a zero-extended u32, so
"layout.pool_id < 0" never matches.  A GRANT with valid striping and
fl_pg_pool = 0xffffffff passes, getfattr ceph.file.layout then hits the
WARN_ON_ONCE(id > INT_MAX) in ceph_pg_pool_name_by_id(), and reads fail
with ENOENT.

	(u64)layout.pool_id > INT_MAX

in all three places works in my tests: that GRANT is ignored, a new
inode gets -EIO, and the other cases behave as with your version.

 > +	if (pool < 0)
 > +		return -EIO;

(ceph_pool_perm_check())

This branch cannot be reached after the checks above; a printk in it
never fired in any of my runs.

Thanks,
Xiubo
