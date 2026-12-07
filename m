Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653207;
	b=kIbKN7Qih9NhcMJOBo2UGYk4hl3zJc3Ikb4OS13lRuQRNr36wM3AJ61N/GsUN6v7qxJ6
	 xHrLelkAM1S/xkAX/lNXqBlqUVXSz85YJrx6pXyjjBNIg4+tOpCz/OF1nQl9He49r6Hpi
	 uP22vNp5GJhvjQ4bd2VNWKCcF9OMQE/PsY8gbW/JUrPhqhsmh060Rnbw6lsTstZejvzMv
	 EMzolCrya7dIlHnTplElCcqQ6ozNReAW/BCB5ctyUPt0iYHMEwiz/ph4zJbq8qNo21Xxp
	 y3B1E6VnyaFgKVkttvWqac+nUlzE8dPSzMmDbmGsyKqCNboUsvDbFcF5uE1MIp8fGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653207;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
	b=lNGCSpYYKe4IGV8E+sA0ek2i+LKb0hme+RKKrzdhYtSpmEwVCHlh/9yfOOAK4KuwxPVP
	 q/gJ5/ypCOmxzSmrs8Ixr9KkT9P3EBt6ja57FHR7K+PPqVG4Q5iQTsPnfWNaowEMxK2f6
	 yCZgl8HKFW9JgU4ctiD+Kfz00nXTX80Bc3JoxA+OBk/Wm3SqOMQzl7NR+dkeh+kddincK
	 +v4VzJJE3quU9ue6yJ12zbDw2uBAmwRVerHG0mdMER1vgN7wzWD5D0uiGKg/o9hG/nWjG
	 aUJM/n+J1gCtBn8VPSZxi4dACDdh1Hw5FTIo5MZWp6C8sBgpu78p9KYjsNlyXXMJ1Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AVlGyWLe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhSe71op;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD7C606A321
	for <ceph-devel@vger.kernel.org>; Mon,  7 Dec 2026 14:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AVlGyWLe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhSe71op
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796653207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
	b=AVlGyWLe9TmNRkT3q3n8ShxZCghZ5m7vhPayTNIbaryWHA/QI4AxIOoNpF0ESaGu5mCcZR
	dE4aMeE+d3ZhoChapW27kmtDfA0mVYnwWGp6463E8qqFzVmL4RpyRWIxmVdkGqeEhnahO4
	Egcljj19IKN7EQPr9Qf9+qpWlKCWnh0=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-684-6r2HidD4MrK-RyX9QXu0hA-1; Mon, 7 Dec 2026 14:20:02 +0000
X-MC-Unique: 6r2HidD4MrK-RyX9QXu0hA-1
X-Mimecast-MFC-AGG-ID: 6r2HidD4MrK-RyX9QXu0hA_1796653202
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5274877dc9so152256866b.1
        for <ceph-devel@vger.kernel.org>; Mon, 07 Dec 2026 06:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796653201; x=1797258001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
        b=FhSe71opVIjQvf6VBbU3LNjlnJ5vN4Pe47va9G6tHjbFfJCw2E8FuFpB2LZaGbjLdX
         H2o21bPKj68FTyVJgsymF7ClxZ8oLWbe0bQDKyQuq3HVbzrfc87M8Oxfw4IRrAkOjwBF
         IfNRWvIpSLD8fJ6nEgx3f7L0VjlLdO7EyqmcDmd1loIBfpSP9HN1si3zFkETjAooKD6o
         JSBPfPQV9Qk2syD5Cm7M3q43Zzr/thyMEVVuNOdhbNTgj5b/KnCsLHziTIVEKFTqlAEM
         3ayeg4GO/gFGgtC0TuqsyS55zlKrSnl2oEFipaqakS9it2ShM8SOBAHjh7eDthHwpvWD
         1FQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653201; x=1797258001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
        b=h/GFO73/noBLHaZyItzFq5AmEiIudoOAM2mcEjolpnts+2aNOZlqCb3gtna7dI1N/3
         LdFm+Q/epDiH5Zeo+B1hH91f3FVUQyYMS58MBPy0JVdLrQqg7X/TXnB8vXcK7nEk5rAi
         bh7s7xx3GMFpaFIU7A+YonW+VQz5CsgU/dgJk0Zk10IkTp3RbqldcfpOPsIxw+ND5RXE
         ype5BeJ1wLErnqFDNUy8KOX4P1E0Jdqj9oixZoZ4SX/M6Ypvit//R8feJJVnj7tDmUcg
         48T/aOpF8af1cf+MBEr+N70f4YmCQrD511yKT0zSRFQyRjLExm2NzZ/Rw9vBl759Wdcq
         pXbw==
X-Forwarded-Encrypted: i=1; AL+hErF9+THfPEvmAtPUDJJVeMw/CfAeAc91hqjQVPwKIjQyDkf6KmAELIoeZBrBbvas1BobutXcWTMjvivu@vger.kernel.org
X-Gm-Message-State: APuU4Z9TyHaQj5yY3uT/GSTh/Amx/ETAktEAfN2toqvtTvyg1CeZemTB
	Xrh40HwtOSOxIfU6ITVSPu8j3qgfv7Xf6ejzJIT+SNOShHAndppKOv0ZXCdRZGdBVg+Qaiw+/X8
	6nbCEg6cQ0onK4s/Nm4W5Y1dU6ZLHgMNZN1cQDvL/VzbKvgXJfoNMCoC+HnHijyw=
X-Gm-Gg: AZFdTZeJrzGEys2oZTNp7lLWYeC6Ksq/l/DzvHjVwOiSmDcL9Au4/Mifx/jYjvxiBHe
	kpZcU1sh0b3GSqK5HciFPB4fur8fuGnainndNj9dDK+NS6+PG75q29Lsw+k3OIyA+91GA28vSyL
	zfUq1MAvreR5Z2cbwCntWKEU4ALCH5UXPocPJSeEDcFOtpJi7dQsrFQIPlN6LKHmiSf9gvyberE
	ohCCEeAuCnOL4uXQvJ8Sa3WYAHUP9YKLXofOMjXgC6ajxrTbfNXoPihICyz6R1I/qJxRicp5w6X
	M6xZ55G6XkgN7LJ65Rys2DxapxRqyN0QH81ZqvPL7BbwO9PYe1LmM50iSK5Sz/dipurLEuuMb4y
	73JC60LVVzghYbemiHB+kzR5gLsXe9B9UhHhnd2TfsGZqMBL90tm7u/MuRtx0ckeeulzSYp/Pzg
	LdV7xGJFzknxUDvm8wPhnMvIQhYzIAcgGhranXJd+iEgxiMjeH5gLPuszzYG3hDQIzmrSpcgXse
	CgeT0WlcCG+OoCSMesnXbvTGcd9xdYKM2QXA8FqpeCDPhGCZbVl
X-Received: by 2002:a17:907:9454:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c5261ecbb98mr645889666b.1.1796653201605;
        Mon, 07 Dec 2026 06:20:01 -0800 (PST)
X-Received: by 2002:a17:907:9454:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c5261ecbb98mr645887866b.1.1796653201226;
        Mon, 07 Dec 2026 06:20:01 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2167sm3098801a12.11.2026.12.07.06.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:20:00 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	=?utf-8?q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] libceph: re-target OSD requests on PG merges
Date: Mon,  7 Dec 2026 14:19:57 +0000
Message-Id: <20261207141958.1560962-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com>
References: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com>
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

This can move an in-flight balanced read on a surviving merge target
from the primary to a replica. If the read uses a separate overlay
tier, a subsequent pending merge in that tier changes the PG interval
without changing pg_num. The replica can drop the older request, but
calc_target() checks the resend epoch only on the base pool, so it
doesn't resend for that tier-only transition. If the merge is
cancelled, the read can remain outstanding after the pool settles.

Please also account for the target tier's resend epoch while retaining
the base pool check, so reads are retried across pending-merge
transitions.

Thanks,
Alex
