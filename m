Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896998;
	b=dfuOO8ldtQip3xXc1cKo+tAZSAHPYJQbJNCjhaLPt4aKH/mys6lgGCVN2N583sH8EZWA
	 KdHE2Zjzb7QO2zrxyRlYjQEiTDAncY93+IMTjN/ecpcj4PtCpttKtoOG8IT1KDw/MWH8L
	 Nm/C1EQe16+DRfrRec2n1FRfsbbqa1dH+64uGkK8em+7n3tJciqXztnaGaUHXMv9OzKfP
	 to3AUvFJHh1Wld9QdGDSpJ7pxxpO3WnvmVBiq8eca+8f+1rGCxG0Xy25czOz3y0Vq2gzx
	 YbkFRlb+MMJEr3aYk2REtPeafLNbOr7JPiqhEIzrdzpYgn6a1IxwB4UorEKvLWNZemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
	b=P3W2FcB4UIYJoq8cKidXHI1ZS5dz04+wq4b4nihnUXbkFpnINiUGJjYsmoN1xy4x04Rz
	 nT517c5XzqSEDZFiDH0WGvXFS3r44oRzAfPkIbV7qcRW8hfYnkiStiDOG9MXdVrqyoob8
	 WZlhF6TJe5P9CCqNHQmTyqWnl1/+7H+gVBuLORT61xxz+hf7xpUfQVEwiJ2KIuUc4enYL
	 gTGWb0C+5Tb4INHk+VZda7Q6JSH8dNSvH57VryiFfDlEV7fuJO1OEHB4ZnkDu5JoQTvey
	 B+pmP3MhT90Vpxmr+HvAtD66qRxwdFWX18T1uWrN3LvBjP6E1oktBnQxdyUSJ1QKacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VmvP8T0O;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jtsX0YZx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019B6606C24E
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 10:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019B6606C24E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VmvP8T0O;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jtsX0YZx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896983;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
	b=VmvP8T0O2Z3pqlgHfGlDc7z50Umc263G2nGDcrw2svfdj8/PMcaITG0NzU+7mzA3FzI3Ta
	jjjHC5ip0OQcl4PEMpQ9p1Hudcznhi1AxxGAIrF7ohnIvaC3f4UEWChjmgkM/FlK92LrVZ
	BTak2R707yO11Vwb2uFYWIe/ya4b1BA=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-22-f0J0EYOoMc-lU42nAT2Ycw-1; Thu, 10 Dec 2026 10:02:59 +0000
X-MC-Unique: f0J0EYOoMc-lU42nAT2Ycw-1
X-Mimecast-MFC-AGG-ID: f0J0EYOoMc-lU42nAT2Ycw_1796896978
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a1f5e47so342130485a.1
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 02:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796896978; x=1797501778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
        b=jtsX0YZxnRFv5ca8bq11uZWbCpU5T/UQ37FS9uruKJPIWnEA1bnrhOBILyZ1smFKn2
         QBYiYKP8K1Roc9LjpcRhmQjMt8zJnoE3pNuwiRd6M2PgT1A6T+jMsmFGgHiGwHssPhiC
         ONJ8fHK6shkcpyYWik2Anr5F1A/1vfTbOytHmFV107OLYjSnEj4TGI17IS4roDCxkPfL
         Y4jHo7JM2ygx8JTa7crSKl90UtAxRi5xdHFidHKltOVB42MKZhsdt/VEb9f9FfeyWas3
         pSTCOALqjvErS1cIAFebxQbctwpvoS6hlSwyHrVagzuDU4TNHB42zn4vTSXwGgxQng/s
         Fz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896978; x=1797501778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
        b=BmQAqlShAUY5duIxFNqiPSDsAlZgbnfclsYiGm8hEZl9wm+/BlvEAINSL9C4cQ42wH
         8Xy+zQTtoMeLQ8vzuQN3HkykdxlfKospjh8R9iRwPPWkDo3AZIq5+XrFMAcvy5zNaLXn
         sfvDNw6+q1SH530ZAbxIm8VXO4Rw6EAGuOtVVhNVHkbaNkKMZ2YWYme9irhN/wSB1zer
         oEWEl7uOLD5YLny6IiIhhI9FVL4S0aokfCIwxiUBlpzm63upfImSrAcV6Jw8LWTOHRM0
         eWPhtzA0eEjYx0XulsmHX32/0jm4m64tdH8vJGsjvRT3oQGW7TpFdlYTJdiPCDbbQEWU
         6eVA==
X-Forwarded-Encrypted: i=1; AL+hErEFWtHAkbHOHV9t/07LSKLooT5y3baXn3VbfzB+rBh2RBKRk8ix+0LQYebQQdiIsLRzOuL2uxFh2B0P@vger.kernel.org
X-Gm-Message-State: APuU4Z9SygBAdifjnRmxLY9d3fPkLb405BEB7//qiHIdqAQS5Q3MXqa+
	p6ibj6PEv4HQlwyTO7bOp52j9CAiKOvawc9RO6cPt0AqOYUV14qs6Zu1H5Fruujxl3aXuyTNdYg
	5HyhO+OhfY3W65ovolZiZQlyTPHac64nE749DFIOHwvbcX/0PRtusAOsRs906umQ=
X-Gm-Gg: AZFdTZei7zUPx1SXzpjZ7QmLoW63TXFrTbdXnTA1kln4c2ufBc2f8FASPyjNacqFBRn
	V63w/lhYNYJT/T5XUflepKiux3DsRwYRrFbktOAf+7jq72n4loD6FuUrUlNfH15rftL7rc4V40N
	LZNAizLSZ+Rzhdenj2/peKrYVAxbH8rcT7UhZFiUnU4P66oroRF+2sQ8Yx39VkJJqYqUIuT3uqm
	k+FRadaDnWUAUBJd2sv1rKgcAMMBF3W2oakzEEUmI4HpsctJPs8o/uW3Gm5fKZC8DTH3F86tDWj
	E/YyC5fIwQwn7CrAgF7ONI+ytCqysbgAi7p5XgHc8pcSD+WazYlWA3wcRdIW3gW6KEo+j86aD9G
	I3ngnGsxs34yXO5/b6S7UcMx6OOD3S9aHykY7frhZVt6jsjbZyMxj0K4n5vjuc73Ayo0dQRXk/g
	b9LsYEhR+oFKjnQ/t1VFNa0JzzpFHjNBVWTtYlspTgWIlYrpUgxVqTTVJZi0+Lo6XA4qO/xRtH7
	UJTGiH4n6ee9Q3l3I7VfNI9+e/mXS6J2U+WeiLlSqD1Dxdi6EUM
X-Received: by 2002:a05:620a:7082:b0:93f:5717:e7b9 with SMTP id af79cd13be357-94ac2f40243mr978597485a.30.1796896977738;
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
X-Received: by 2002:a05:620a:7082:b0:93f:5717:e7b9 with SMTP id af79cd13be357-94ac2f40243mr978594885a.30.1796896977337;
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm404384885a.0.2026.12.10.02.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ceph: bound the split lists in a snap message before skipping them
Date: Thu, 10 Dec 2026 10:02:54 +0000
Message-Id: <20261210100254.3004877-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-ceph-snap-split-bound-v2-1-af9b14c7ed23@jamessawyer.co.uk>
References: <20261209-ceph-snap-split-bound-v2-1-af9b14c7ed23@jamessawyer.co.uk>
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

Hi James,

The new list check drops a malformed non-SPLIT notification in cases
where ceph_update_snap_trace() used to fence I/O and its caller closed
the MDS sessions. If the client drops the notification without that
recovery, it can keep writing with its old snapshot context.

Please keep the early bounds check, but preserve the I/O fencing and
session recovery for those non-SPLIT failures.

Thanks,
Alex
