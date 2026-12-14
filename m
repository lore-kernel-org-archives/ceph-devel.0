Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259461;
	b=ktPFvrLeB0PiMDgDn8FyPrhtp8UvBOGKb97+ZO6OT+I1GGzIVN0U0hsy2xHH7Cf7J65U
	 HLJ1KL33Lo/X2A+4BPOvvU6LopdzLhEEhuuiWlut5bK2cQp9FK91itJJk7wYlehE2v0VG
	 yX5EjUXruzcKM4cegsc2p0nmhiWCbX9uHZX5t4Y4Pmy+PXJ5XxRqi4HYjf1Hu2V9vVLSD
	 d94AG9dlb/H2p4V7fRGcPsmxmOw3IqlZ9szBU2CvZ4OaSm/eH1X3L+QOtZZKVgVBV4xm7
	 f2+TuwJT4XYs7BIG0TqP3azlTSsn4VuCbxhPudupghODsU8OwBCjTVEZ9jh9g5OuEug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259461;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yPhBvQwVJfpVLm8oAe7tbImLHTaBDyZX04QKXUUtM0I=;
	b=lgWp6uRWoz8jfNQAA+oX4IKaIUEY/5hxL3QkVmk/nUerzda0pfc14zhy5XGh2Ufjyx7p
	 1noL1W1Qp7//RNukP/CAr6B85so5kJ6hR1LTgpqYI6LHyowo+v5pdgQeC2p6YzuDP+O5v
	 TfHQCCeyiE2ZnLl/afaVhyqzywGTqu/+f4lMKbSNF+nij3kfRush64ckpVXvaLZVu4oiy
	 N76kvA7ZKpS5MO8a95nHQE5Vxalbr6B6xb5avBpN7qnGTY91DXeXp+ACpiEEdUfhiSQZY
	 LvH1kESzgWTuOmy2LhmDq8xQK2kFqksksqsOWaObLR7jw+h4hpOgYyMwXBnuH23nRwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cr5jxZ12;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FfF4Yyry;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BC0606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 14:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cr5jxZ12;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FfF4Yyry
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797259459;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yPhBvQwVJfpVLm8oAe7tbImLHTaBDyZX04QKXUUtM0I=;
	b=Cr5jxZ12DAIT9zk+Rh3ILqm7oh26OOKO9KzrR3vKQ3Las0tAQvk1gDXrS4UBU93m2XwVeU
	bvoSq4medApgwzQClXRRtqwsi8QXXaIBz8dze48cmmqkw8AIdc+417G1Soga2Gmm40eVli
	bCqpPvzg2BzT6OZxSxg+BlqfaHaqoWs=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-LRs2V8PdMWu8deeY7C5r5g-1; Mon, 14 Dec 2026 14:44:16 +0000
X-MC-Unique: LRs2V8PdMWu8deeY7C5r5g-1
X-Mimecast-MFC-AGG-ID: LRs2V8PdMWu8deeY7C5r5g_1797259455
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50c9af44d6so10187966b.1
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 06:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797259455; x=1797864255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yPhBvQwVJfpVLm8oAe7tbImLHTaBDyZX04QKXUUtM0I=;
        b=FfF4YyryC05GouKg5+kl0NccYs2ySsJdegEITWzzs030tRqUnfuiAoQGrwNZ7lIBJu
         S70phqebBgEPXd0Ycw5+mi0qWJ/h6GBvmaCRVT64C7PLMsX2OId2XnqlUcwt9XYKvaCE
         XBinMysZj3zmrG6txJRr/DRRA3j4Xfojv7HQgXTg5xrATG5OB0xrGgpkpqGb0q4p6nNg
         EZXOJN+MJxOZP8LUrnHB1TQ1JhVWuPdg5CJANNmdWBuzehQapWF1Y/zAy66SLpUqBqMs
         kZn7Aoegjwsc6SIl8ysA3hXaa4PrdRfJG/CPe/7LxYwPmr5NP9ovi/CDGxEFGAl9FdAb
         5Pzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259455; x=1797864255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yPhBvQwVJfpVLm8oAe7tbImLHTaBDyZX04QKXUUtM0I=;
        b=r/0i364ek5kHWJIGU/iwH6DJH5SkxgUnJilNTQTo9b124DjJDo8v7euafTmtRtp0Fu
         8OK7z9cw7RtXiFXO2aAxnvs9JkIVZGAomrcSNmx7pBFsFm0okI7j7UZI4t9ctZVSk68g
         gBkdMwj4qoZOTahGoP+lQ3xsm5+1UlYwMXOCOJIKNcBa/axCX8Tv+saQmJMFPGZ1suY9
         PfuzARrvy1x5pcXbjhQqnGfouoJMJuhtfdxooUfdp8dwuo9A8OFCh28dii4WC1wATZ3K
         NVwhdY2mc/avisuOpNhtErAPXSzWlWJhiot0WP8cFOxQCGskQtrJBaZvGQpGspOiF/IS
         OUkQ==
X-Forwarded-Encrypted: i=1; AL+hErHs13gHtnkSd+Guh+mqtta44RR41T8eVhZCxoKkjkk9AYX6kOcB1fA7oDoLgSJnDF5/QxcxLs2Lo7K8@vger.kernel.org
X-Gm-Message-State: APuU4Z8EORAIOrbJpKcr/c9/ub42NwLVkKdqvtV8tmjiyW+EZcRyv50c
	riOnEJTqOlMs9s8Jx1VoC1jY/P0YYz3899H/5m7NdW5BfUBcO82rNhAf7lSQpoVKNwawfLtcm4g
	1JgwfR6GFHwM1yTQHBtKylMZFbhqNAe7ZJpppv4xjwgUbFtAhjv+QUXak9aOxYXw=
X-Gm-Gg: AZFdTZczliwlAd+yveZfJ9YJvfd7fzJiYVPeYa3+qskC6iPtO4nbdew64wA1RFVKMdM
	SwwE7l7HDtcmvm/QCgYIvKh38PBOACMLvwapEOIcora6SrU4UlbntJCkHD+0r8hx3jeUxUvPh2C
	5OtPaPKrJ3wZJ9FMe7TJnWzt3JRrrtQIgWAwnwx4ACZ30Z61yShx18kbICz42NmxnfEhmVeSqnW
	jsbt+qpjSzXCmXcGlqt0raFcUfvGhhJk5QUocTY0c/lPip+EHmxzaykEfiB3sHfzCTe0xbzua5Y
	BeQP+de7AoQ+zAJQxEgzXwk0qHoptIrGB2HqOHR4k+1vehkXfIRUJBhhOLqnDUsXwlA0HN4Bsmw
	Jv1YaPfZfhl46rNLEA3EM97AntmbBuV3R7YUIaN3e4+DqVULPkIUb2S9HQNk9Gz+/4YbNGs1SvC
	qSy4qyreSeqZBOgM90mUYZFuQbpx7wSKon+qYkMeC+Rm2EQQdmEgBSLiGnr4v1ZBcB0+mFgMegp
	aUKTZSvTu2EahqxVhGA2+rjY8/U95pSLMLCas7H6ry9yglBSf4M
X-Received: by 2002:a17:906:fa16:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c5639eb1dc1mr22062766b.26.1797259455326;
        Mon, 14 Dec 2026 06:44:15 -0800 (PST)
X-Received: by 2002:a17:906:fa16:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c5639eb1dc1mr22061266b.26.1797259454933;
        Mon, 14 Dec 2026 06:44:14 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf6dsm189180366b.72.2026.12.14.06.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:44:14 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] ceph: harden MDS reply and cap handling against malformed frames
Date: Mon, 14 Dec 2026 14:44:12 +0000
Message-Id: <20261214144412.3505396-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208102919.1635404-1-zong.carry@gmail.com>
References: <20261208102919.1635404-1-zong.carry@gmail.com>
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

Hi Zong,

Thanks for addressing Xiubo's comments. The rate-limited warning keeps
the unlocked lookup recovery path intact, and checking the op only for
nonempty extras lets the client handle replay as LOOKUP or GETATTR.

For all four patches:

Acked-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
