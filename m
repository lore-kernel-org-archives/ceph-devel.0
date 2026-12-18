Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610597;
	b=5VIUWC9+g/YAlFvriJ3ZEVJsZaSdPzrRMIuAwCZNZlKTKemdT2k6R0TCyX65v5vRBFTn
	 40pH3jfyPTDa5VB+OV08qZv4q10wdXVP3Yq041GnvPkgETresDr7O9SwZJ7ZeD1JssGkz
	 YCejux9BzWRJST9LIsyxPae0dxJoU7gQBtVYgVbC40qXcfniS1lD18jfleJaXoRQUI/6H
	 zGXcYjyEfx5rfP7cl+7DIjdczoqL5DQc6zpPLaaWy+iGu7b1FM5He/TBLbVQ9a0yWzT4x
	 Z8IvulhrYG5HmOuWjqppV5CzLSCc2PMBVxmxjBfBPs6a5VGEzsldSDo8cmCH36wNzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610597;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
	b=UNJP2dEDxRUBVktqnwPiLy8agbxK2dyGCjG2zYydsJCeM8Q9MHvTlYMkHsciyIXC0fvJ
	 PN24ZMTiYeI578LaJczPfWvgMrrgp0DIldUZdVgn638AdVGOwRlw0JZc5llAJs4QEjiQG
	 HLFFgleoSGPYXJg08bAmA2EzgRIhDu52mLjhsiZqYREdvb3jL9CsMTn8wihTEQb3zw18e
	 pleRdvImOoSJ0KLzTekaSMOvuDzVmjriC+7vMQBHi+3UKMbrgUMn0XgQjPJr1wuYI5s/f
	 sGsJ2mO8tt7Fv26evzzFF8kTjWibagA1xGyRGroHYXgKHrzsjyDDlklymtkxfAJEeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="L/po/9wg";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbORX+4S;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C032606A681
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C032606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L/po/9wg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbORX+4S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
	b=L/po/9wgq749sIN4brC54V0WmdFAf59GGc6zRM/+7dWAcUbmLqPuXDKytuwFHQvVQj76Oc
	pgWyMp++xUoHIM12iEZn+Ig+wdrOc3omDJoj3cGiDeLUay7Yx9O8aTg/BEy6fWqiX48nxx
	3/3iokkXEAUhW/J5CfQk+ojBPFrYQ/w=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-623-Lk-0QsB9PZmVNWe2lXXSFQ-1; Fri, 18 Dec 2026 16:16:33 +0000
X-MC-Unique: Lk-0QsB9PZmVNWe2lXXSFQ-1
X-Mimecast-MFC-AGG-ID: Lk-0QsB9PZmVNWe2lXXSFQ_1797610592
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6c368d49ae8so2052056a12.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610592; x=1798215392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
        b=fbORX+4S897wkk1Fkns9lup2aFGQNX/n7rBDmKF0GvdfBcEvxtDYcrZEMWtPWEH8x9
         /dSg6Dg2Nqr6snT7UUdyAz7lYKql2y3ygzQfII9vo/beWpOIyYMqROhRzPUoH/3Hr8fs
         LS5l1V3adU9p+ACbOYk4EMeAvfgWBbr/jFYRPqJfe9WRoxFv58mGle4bR4+OsSDJ61y0
         QRyz+GTSiQWpf92TyzIGTHEKa/4IFaasWY8MoXTVlBhKlFS2NmWSkChJPw4eD5KVKkRi
         EHO0WPif8LTYAWstXjkjn7FU6fKx/rsNGWnRsPg+v4Ghkg209WbJYiYIkOYobAg/Q0OV
         BCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610592; x=1798215392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPTCPfi5dA9yGY4cjgS695WmxOE0SPRgSWnrd60gjKs=;
        b=NydIE/JHXFAo6WMto6MbUeCRu2Ysv+mYJ6fty0r8+XsAjS1vjtabUxFHRB9oXDKHB7
         srUuL++vOsSidDSECMuE/i+ZQyXaTTyEYM4eOwNGkXDx00CdCCNilR0esnktLo2LKYaN
         J6C4B2znYiTTloo0aVfoI8kHJojF0C8T0V4ytzSwK6A2OiNDJutsUghW9hZgAKgmXtOZ
         9yLOa8hsoatAJ6H1buP46YlXxHluXYz+jCpxpfteXk0o8RVjEuxq9UOomf6cZoBcEfj1
         M8+vQoH0cC7xLXJrAHITtdbGUnk4+tqxCZ6RKKSFC9zNrJUK/JO5WujpdBMj/iPCbwoe
         lYNA==
X-Forwarded-Encrypted: i=1; AL+hErH1VHBUf7TTYlSHzoQOJLLJk9IoB2KOf1ueGba7y8ekdztbMnytJV+4T63aSc6rI2ecNFtetw5+RR6E@vger.kernel.org
X-Gm-Message-State: AB4q+uFZI17bKA2Eozktc37HFSKTo4PQIZWusS0qO4tHCweP1GCDedw1
	xT+6QPVvkFlgJ/zz39w/+Jqe4Oetn4/m7u+4wv/EvLEpYcAlbjP9xwNH/vEhpzi/6Fy8uUxM8Dr
	z3s3YmdP0XJN/ny4ZhH6MvnGmuyUNJRm9/k4vInZJ7tZ+ypptoQWzM5BuxuYSXC0=
X-Gm-Gg: AZFdTZda8MCeUAI8nN+DEwh2ppPJYELerRdCGYRXTsGqowuN+ue85M1wGRjr20kh1Kl
	p/32VkbtwoutbuXh2ZzmAoniMP/LBmJPELw/e/GW/6a++VvREhhpvYQ5fD17DoeTCMWht5DK6Q+
	kBR/cw/MaQtl01WUTqioMDIoQrbna8IhTM45X+9l801DxccsisE/hqmcoHpcFILVMdPBJGpgG4d
	zBBkOUg0Nej6HINJJDXVFZgGN6hllXoL0X6r9kBMT8D44egttbH50NtQsmz9ySWpF0SDd9tZXjU
	7QP0bGudrMLQg+g43ilYsUXes5/MOn6057perqjeQh5tOK2MqjepYFnh4GPp6bq/iNMz9hDMd9R
	7J0JFytxWpDhnmsp8PQNV1P8ZuETKGU4hGuGvmrnoV6RH39qX4Y/aWhoNsf+fTiuTnfwZfvpkpC
	ug45kXPwQKEMNQJ5GCIlT4FDnbWvK+ILFHilPCpOjFmImgjHBJcTx3TIzsySD0ivD/5DgK/yLm2
	tbVNZTpg2Rva8DkS9tnKY6dPS9D6dHBHNCt7/v+fcK3c2HPVqSAHQJUmy0KSZ4=
X-Received: by 2002:a05:6402:c46:b0:6bd:37e2:d0f9 with SMTP id 4fb4d7f45d1cf-6ccac9c3339mr1692166a12.1.1797610592512;
        Fri, 18 Dec 2026 08:16:32 -0800 (PST)
X-Received: by 2002:a05:6402:c46:b0:6bd:37e2:d0f9 with SMTP id 4fb4d7f45d1cf-6ccac9c3339mr1692137a12.1.1797610592126;
        Fri, 18 Dec 2026 08:16:32 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb1fc01302sm1911878a12.2.2026.12.18.08.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:16:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ceph: fixes for session teardown and request resend
Date: Fri, 18 Dec 2026 16:16:29 +0000
Message-Id: <20261218161629.4034173-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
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

In 3/4, handle_forward() drops mdsc->mutex before logging
req->r_session->s_mds on a session mismatch. A reset can move the
request to a new session while the old forward is in dispatch. The
request reference doesn't pin that new session against another reset,
so the debug print can dereference freed memory. Please move the
doutc() before the unlock, as handle_reply() does for a mismatch.

The closed-session case you mention in 4/4 can still leave the syscall
waiting even after the peer responds. If CLOSE aborts a request waiting
for a remote xlock, request_start() drops the same-rank retry while the
old request is still active. The lock ack then lets the MDS clean up
the aborted request without replying to either attempt.

Please pair 4/4 with an MDS fix that queues the retry until the
detached, aborted request finishes, and document that dependency in
the resend patch.

Thanks,
Alex
