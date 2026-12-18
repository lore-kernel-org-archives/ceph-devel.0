Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623208;
	b=MFMxOC8jfzYvaE9jWG+xvUPy+/ciDey4npWpRL/IkXZ6JISyigtBQiHpLEVMx6VAK00z
	 iPWNlQ6SjuhHTCCJTJ3cDYVl5f3ZdzJVKlkq3D3EvMJsdFc+I2Uf6Ov50I8I+IvrzOhGS
	 ilhjVE2ivI7pYWWAINaU8TvLQyPLarnetTOINdRJajtIAnLIxJTle2fkg1kBHGz7mosVe
	 7NulGikTXbwudPxmOJunwxC4oGuEgu09XPadk6MwE7bKsskutCQpucSepbVPcYnDHDsmD
	 rYb5u4Cs0vKJjB4o5V2EkkHkwZ9/lzmNQiJ6ClQhMSqagxEJnsTNlV7OGb2sgteqYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
	b=njB+xF6oMYPzovPLBsmGVgGdtXjvvaQS7kNhvv2XtipTck8t7x40H3/FWVayl/uG2Q2e
	 Fb0nFwXC0yFIZP0OSO9WEua4Qa/OLqfOEARJVv58rhq5Ebb27voeaBL6Apo9O7I2A2dex
	 TFuAF/ekHbGpM4/5MC3CLxme/pEVEa+X68cFZcEJAt/ZgSEaq8fN6r2gJmZsGYSgRmU5B
	 p8EZ4r8ZN9GRzG+JBSxP+0O/m02IqvdAN902BB+3iCMMpv9QmE9koqcOhDb/lVQC37Elu
	 WC/W5HJynWcLqIQn68k2yIelHnL8fqlSbW41M7RChIIdGcVye38gTlsceGBYL7oNsjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="UMWh/lJf";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGOVevhB;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6644F606A32F
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 19:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6644F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UMWh/lJf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGOVevhB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797623207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
	b=UMWh/lJfLOW74DHoIwGqcPZTrY5ya1lOIL4/DmOlLx27zO7KGbxMwgEQGikoiOLHw8tEDy
	joXa9An9ZTkiW2T2S0OXR4F476mPWmfH3eVl+B5quEQd4RZPDu/2KZJavaX2uqLoCb9ldV
	QNj43Q2FZoDv4BbEBf70Obq2Oc8n23I=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-61-nhFrC-ZINRmMJDo1ztMluQ-1; Fri, 18 Dec 2026 19:46:45 +0000
X-MC-Unique: nhFrC-ZINRmMJDo1ztMluQ-1
X-Mimecast-MFC-AGG-ID: nhFrC-ZINRmMJDo1ztMluQ_1797623205
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d44e2cebso31628746d6.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797623205; x=1798228005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
        b=fGOVevhBNF7RQsN2/VcxDgTiwtwV9HRxzAr1W8mNIZA/U7aW1vK3EWfvCsVfDUN8Je
         1VQP6fJsZcNLWBZF9Azek/RnXT2znnh+a9Q2/b6gsaEp0KFWlBFoMPCaYDpKROZ9N4Im
         gygsKTw/fpor/0c5qjsgwg/pREQhjip1UggG1Io9z/oEeRYcNG84oA00hnKhs4RXHQ1Q
         2UKa0lnihJDpiE8KIbjjnpLa0pTL9IqCXIDA3moIEHJ8XVa1d7CVdeZc1v8vJQDDKUkP
         nM07JUD5Pjb4OyZhrixCzR4eOd9mS9nlwMg9UNq11ADg3kq8Kkh7L+F6NXvOmoBFDuyf
         FmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623205; x=1798228005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
        b=SYnFqBduRc57dD8V9P+GAt0iUOby56fCYhjQ0qfN/UtfvwLYcwGVNhY0lfHj4hEsZi
         0t37A6q1PuzLRhSXFZSPulJpCDVKOPDdbixrGwqyNnKVEcl7kO9Beq/c31KSlf1OUoSv
         LQoSAUoGF1QEi4qFciPWdjBds0ql0NQjrgG4n6KKk883cwnGeevukRSC947m20kDKwzm
         v1OIs+ifCIqdgAzaJMQtSieDFmTX4LHov5NCPHOXV5BGwTiMdvfyD7D3BHYiQQcehuQ3
         0ON0ZE2oVgAjU5cBD19JCNRz0yUYw5ggmTv6amsm86aiXAuWcQydG+auId53JP82i2HB
         bXig==
X-Forwarded-Encrypted: i=1; AL+hErFtHOwlZN9470kDE4blnBRbJearjLR1u+a+DSXkanU4Wz7nPVcYl2zdQ91a0VvMbrd4OhRDBx2eX8gE@vger.kernel.org
X-Gm-Message-State: AB4q+uG93djeQJ8UkxeZENNUBBfkhuvP9fWBasG3jijEIui8NG+NJ3js
	F90s1sLvbMXiUnDRWOBhsYWan9G4EODna1iKa1BiW82PhaTp1IhWNvSplcPN1wnUNtDtgu3gXK5
	++nq6W2XkLt97RaW4SdOc0jx6wo+1QUiT7hjf/LaEV4BbJbleFP03+xL6yOF7rPs=
X-Gm-Gg: AZFdTZcPffngTf5zZJ0aC3Z4laDI5+wWb6GeJeoMn7L0cnnmPef98Kcc9EPl84UNWR3
	dDK5Ux7Cg91crpsn/65P3vGAPADvSbWK+34/rDm8JDRgUn1DMnTkNefSi+l/tSYi9E8/4uy1+Im
	TSc0qsz8HLpz4yIew5qtuxpQhQcU9qaX4VWS/NMF60ddM17KZou5EOwi/u44YgTfL9fvdr9bKQh
	F2GR52suHdq+Pbo99o01cN9FKoxSylVMQX5pWtq8UF4bb3sXierYbBpFX2Ii7bCg/RN1O3/3SWC
	JgXGaqai8Slze/FXJMiQrixbpClfflIW8KQpNHvjQe/VZVcYDC4XR7fBUOL9mujas9nWQwpcjG3
	HjWR4gmewEqS3vKu4cu7utFVo2Pe5dzNrV5gZy+KUnsPVQlHmU1k3fBmruwlAlMYdD8zPwaDerh
	/N17b9BrlDrwEljknPxhiFGrRTl4zepLQHEPNyPStXSjsWHoo6Djt9WQDW5pYL9CEJEorcoV/yr
	KAmQF8o0hO9Gdd7sBOLZs68yhCpcrG9Oiwc9zo5CLN9yxGOr2X0jttE16Xb1aY=
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr887591085a.50.1797623204657;
        Fri, 18 Dec 2026 11:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr887587685a.50.1797623204065;
        Fri, 18 Dec 2026 11:46:44 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244087e2afsm62282886d6.19.2026.12.18.11.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:46:43 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Fri, 18 Dec 2026 19:46:41 +0000
Message-Id: <20261218194641.4056932-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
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

The -ENOSPC change also disables the next map-driven retry.
send_mds_reconnect() clears NEED_RECONNECT before encoding, and
fail_restore sets was_needed to false on -ENOSPC. That leaves the
session in RESTARTING, but check_new_map() now tests NEED_RECONNECT
instead. If the rank goes active at the same address, we won't retry
even if the payload now fits. Requests can stay on s_waiting.

Please keep NEED_RECONNECT set after that failure and suppress the
periodic retry separately, so a rank state change can still trigger
the reconnect.

Thanks,
Alex
