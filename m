Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728165;
	b=msDZaY6lxjOCiJ/r3U9CG+5qsRny7MQDBplWkNiPgSUXXIMqVIGV6AvXsclZ+gOc0H7h
	 1FH28vVRfuzV6yiVFTiAx2LXf1bD+PdfHR4TTD5MX2n3sYD4CrPvnWuH8OuxAqNfAaUkU
	 L+mTGWQEgr2PgiKMa91RwFqwRz65XJmIGCH77do2v3UNRPfxg4n332deb26hlmSNkXK/k
	 SnxAfYrj3dinuPyIr1QqpDmK3DHKrxL2ufsl14S5m5Hj47CU6NX+4s2JMw54ZBkj3ABDi
	 uvdmVGlpZU0DyugSTBlQKQGzOe3Yv1M7A4xK3lQ+HNKpz05WPDeqwqXX8rE/OfTDKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728165;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
	b=c7OQmMA+tST3M3W/fKDbM2Di7TVZpEpi5805GvpyHZmWjVdi3SnmZi1MjjyG0JYh4qlw
	 8cojHPbM6re8Z2dRodWBAhJle1WMi87T0PoriHLsdGc5Q4xRKQnfb888oEJjuGUtVQRSR
	 8qstIvrA7HmxInZF/zut7YG0r0Qghx/L+XQs3Zys8Piks31FDi1KHpps4Eoki93Zk+O2Z
	 SlU4MdpzVqMlhn+m2/g3y+Oa9Ac38eaPHumggQ/3uylNpihu9DQ6QQSLWrjP7cuva2h3Z
	 Zimv2LwRUNRCZvi7EnQ+ENU+BPmBPsltgAOCV2dEbkM23NNyw1IaTWFaXdyTIDUfWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F5qls9ZD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ELR4W1WV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F56C606A335
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 11:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F56C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F5qls9ZD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ELR4W1WV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796728165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
	b=F5qls9ZDOQIbm3DwUlw2+BDnP9TDd4WPAO/NtlSvzRygvlK5u+15JghPdP5ofRiMHR2xxZ
	p/vvXlnl7EOHxiABYpO4/GnP0UtHg01bx8sxZL27fzcir/i2x3UpLsg1sZmn1VAXFRiH9/
	foi7VDA1b9X5DbCEoX8hIbPjMNuC9RI=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-111-jryZZSysMYGQgUCijXxrbg-1; Tue, 8 Dec 2026 11:09:22 +0000
X-MC-Unique: jryZZSysMYGQgUCijXxrbg-1
X-Mimecast-MFC-AGG-ID: jryZZSysMYGQgUCijXxrbg_1796728161
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c557d82fab2so49537966b.1
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 03:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796728161; x=1797332961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
        b=ELR4W1WVeBa5gGE1xrZeH1EBx/WoLMs2oQyHVDUPIt3zeQpMYBn3HXNTlogcg3uvfR
         dFQg5sgB+I7/fXQE4FPYt7eyJaYlPs4cGvOuwWTMBw5uhODfNw+5Qlk/eTEKPfiOVqQO
         qVMBOn3Z8nNU9Tc3wKBA9DqeRXSgbyJJ6Wp4qMi3mx4RGYXjvbl3p8LCcOmctYbHVxNh
         9XyTnkRaKCR/2JPasgBPGl+vGPTe/fILLhTYwX2e7khMgLC/HmgSw6NhusqR1T+jmifx
         JWPGoS0+eZmjWF3yLL4n9xWZXv3c96PWek27rCzCsA/dSWbhbI0pSLguJbeh54yGYEPc
         Z1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728161; x=1797332961;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/JfXtNxYMR3VHujPsAUZidqfEqw3LSjojZk9aYI2E4=;
        b=z9PgrVhNujAZQd3ZWEAI9yW9ZCq/6Vh33siszlSdqjXJCZoOOgOCzUM/iSAvj4bEE4
         AZ5swXMu8ne5izW38/vEJJfaD7DXlFyNT9nuXsHfhAb3fBQ7mMdFANSH02avt89U1dSb
         Y0apS97OAJO3s92smeS7FaG5qoNZrqEop5nJcp4wKIcdJn/n9eUsHHhoaZIWwWEjLK+h
         t/P/yOz0wQvFjOEyb9MZykzSNXxQ9XbyNsMIpx69f4LCtD70Os9fnINC6Xy32JBjW0Tj
         usDfOD82jpTgwbZrB0jrilR87MYRtpWpuPEudP8PMMxnybeSDwD8zRoUdcWgfMKYV9OI
         +dSw==
X-Forwarded-Encrypted: i=1; AL+hErHP0TNoAtuz2a3/aJWhMBMEA0GxpM+xBbuz6Fny/+YyIYa1rhqCkOY+k1bE3f83/hPvQwJNblZGBWuz@vger.kernel.org
X-Gm-Message-State: APuU4Z+EzvPPB2BCl9Ou9tfvYPtgp11GWzbP29zZ+HiuYsWz3HvB6Hc1
	iPr0AKPPpsiatHsQ6oFw2SxbftTFB8sF0ACR8vrBaQKqVM9GSsxS73FlSm9K9XJC3sSPUIOA/VA
	PRgLTgFSmOG8L9Rl3sv150TdYQ53dtevWcqPaM4EJMxC/6uEX7DpiEVJXIDf0sVc=
X-Gm-Gg: AZFdTZfu86llnI/dLSmsx/CzOsF46JTCMSMySfgWha5rbnv66SV0RJzTEHVTgyNpdGk
	36POUbu0Jj0woH0Jpzps+KkcfYJkQhTsVzJ6ZZnByoBZyaqL+QNIBbYtnQB+Y9x90cOzePcKtxJ
	VSyQXgcAkkE7lMaUEGMT9iXVxxoJ8D3R31KhnkrMVa5mwcEK7rUVY8ii7WGke8pIDLBuP2Je5Xx
	QwKlNYVqKqawbKGA51vo2zkunSIjRjcFtWeMRO7YBw9+EiqA7SZoh2laSR/kaURcF0R7xt/eUC0
	ArQT5dHB46cckiZUb7xrfsn8eaSRhXCMHV7weHO8qgCM1X0HemPpTx3Xm5bWzjbxaRbBFpglKWp
	LsjrEIZFoK4Zr2De5IH7yDYwZu6aCs8TbyMCBHS5JyP1Ops22wobMWFSsc/AdlzZiNZaEPRKcor
	twNGjOX7vmt4aScdokcnAm00RwdtOhwbuJ4A+Vqk6QRi/jo5CyAoVEpfHgGzX9FF6IM3a9mBjg7
	9jUOBLBhjYbIbx0JugUpGCenoRkaVfju4+3eQXApm4I92Pzp3XM
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c55770c5d8bmr100591066b.33.1796728160863;
        Tue, 08 Dec 2026 03:09:20 -0800 (PST)
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c55770c5d8bmr100590066b.33.1796728160549;
        Tue, 08 Dec 2026 03:09:20 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm439371966b.87.2026.12.08.03.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:09:19 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Tue,  8 Dec 2026 11:09:16 +0000
Message-Id: <20261208110916.1851139-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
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

Hi Xiubo,

Thanks for v9 and for addressing the earlier feedback. Reducing the time
under mdsc->mutex looks worthwhile. I think the difficult part is keeping
the ordering guarantees when request construction is no longer serialized
with the actual send.

One possible direction is to keep path walking and most encoding outside
the mutex, then use mdsc->mutex for the final request and route checks,
stamping oldest_tid and enqueueing the message. For blocking locks, encoding
the mutable wait state and enqueueing would need to be ordered with the
interrupt. That would address the client-side window where an already-encoded
blocking resend is queued after its interrupt; we would still need to account
for a lock that was already granted. Message construction can consume cap and
lease releases, so an attempt that fails revalidation can't simply be
discarded.

For syncfs, it may help to track the outstanding request by TID across a
forward instead of skipping it while r_session is NULL. An async create may
already have returned in that window. The sync path would need to follow the
eventual destination, flush after the send is queued, and wait for a safe
reply and its result, or a reported failure. Unregister alone isn't enough:
a safe reply can carry a negative result, and errors can also arise during
reconnect.

There's also an existing MDS-side ordering wrinkle. In the dmClock
implementation I looked at, disabling mds_dmclock_enable with requests queued
can let a later request run before an earlier one. This predates v9, but means
client enqueue order alone doesn't settle cancellation or oldest_tid trimming:
an older zero can trim a newer write's completion record while its safe reply
is still outstanding. A conservative nonzero TID floor when the tracked set is
empty might be worth examining, with TID allocation, wrap and session reuse
in mind; it could also retain completion records longer.

The cap and replay lifetime pieces look more direct: copying cap->mseq under
i_ceph_lock would close the lookup/purge race, and replay exclusion needs to
be in place when message preparation first runs without mdsc->mutex, whether
by moving it earlier or combining patches 4 and 5.

These are ideas rather than a complete solution, especially around recovery
and server-side ordering. I'd be glad to work through the tradeoffs together.

Thanks,
Alex
