Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610695;
	b=tNm3lJS15FB4fvhZQgAPcUXcB+EMSV5XEb31N9PUcFU7roe/RDBI/GMTqxA5ayqWb5sy
	 wtp57wLxZGT2Et3zwoMe5Va5Ys5EDx3VUMeBt5gqTPbJ0/9n0xSS3PonHk3CecPlQ+Nzc
	 z4G7EK/vNLuzBjd3fldfOvdXGqyEhpAQKIh0WsjCPFLR0n6OABXi89I7/pYPcYE1Uo2K4
	 BJCKdBmg0Dm3QXpntVk1uCJ2Qz3fXoXam3k4/dePBykjtlLxLCIY16bHiiU4B4ZrIz3Cu
	 7RBoSO2SmCsO4HCTg1l/ePfw5dGGKS76JfremoFGEaNGZl3I7UNo3ATSUmxSEZUX36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610695;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
	b=KUzxKtus1kMoaCwlIV2b/wzZ1n/Pcizp2apD3CbPMz55S96sAh1jhRnQmFvhQM3bqcEk
	 8fqC0APHs0oitExW8L+Y/w2BUaUDXEbtonjSW0iGzsvv3iMFJ10giF1yjThmLc7hss+/k
	 4YLww+ZfNFVuHexKvnBEGhcKj30OcCyq5u4fZR6J9IudDbGyUJbwY7fOTbTbsQ0hk6P7K
	 UR3HJuMnFnwa33BdzuKO9GP2Cucq+FzGtACLpM+22WNxwwUw1mjVoRDR9BbwMGOGgrP/q
	 BzHapV+OCWf0Z1aKNYCZZ3zZwU9oP0V2/tRMQ/21QHJ+Gmu4QljM61KdzxljkoEBqmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiaPCRDk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SJhF5lUM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1F6606A32E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiaPCRDk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SJhF5lUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
	b=BiaPCRDkzYNe7GrQJIza2W4GmIazsqGSTnU/zOXXbnWQ26+HszIg6eq+UW+kfhxDunt1fp
	WptcVAMkj0cP8AapGJBrKgC6w13vreMjkhg+48QwuJhehnyKiYiOmguys3iNxNLKrDxQLJ
	Aq8MHcUdDJtjuaQsNHmik8+EKgy8+Jc=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-329-uMVCSi3FM5Os_NJvmPS1fQ-1; Fri, 18 Dec 2026 16:18:12 +0000
X-MC-Unique: uMVCSi3FM5Os_NJvmPS1fQ-1
X-Mimecast-MFC-AGG-ID: uMVCSi3FM5Os_NJvmPS1fQ_1797610692
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so619374885a.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610692; x=1798215492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
        b=SJhF5lUMS3PNDoF0ZV1gRe6YlNxD4hPPxzgm39sn9/7pNBG6IGPEuUSiPy1UZOUQIo
         vUY9B4y0GD1Ajv/j5o4labjP8rCvqGUGcz5ITslRiHsO5Cgpxd6udLVZd8MZCgcMm7hz
         hfyrQJG9J2FxQJi2czMio7EG7RFjp0PDwfvcJDxx8PSCDKxxG3PDeAobojoA2k3s9GW0
         O3i1cPaU2MalvJnLLo8vykhfFbqygrfUdf1TLmH+qbPXY3o55FEF4244jUIQUmoYC1km
         DaL+h3HGCF/15oI2XA2/x9pe06qeGzF4YAM6nhltzvGKhJbybMkNOK9XuIMAqNiG0J9g
         BpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610692; x=1798215492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2al61eKT42EWdlyR4qIjwmYJ6OyWqI8hbIBH4jG+gA=;
        b=M8waNEZMX5SCos5+97Fvmw9CKBJikB4do+zO/ElTSiDq0Pgn+Yk81mzSwDwmnQxCuO
         XqRGO8HYSGL7UBk2OPczK4zCHfljnZ6Qnl5JYkpsKNJqZ8/bDUxSrJyanjkoQz/8yxDs
         4SsPw+NrgMvvLPYqtVkcm6lDW9YNWCxz1z6Sl+o22n8H1Z83igwTdLPtpxV2yM5F5UV+
         vOK4DcQLiqBjW9zbl5VL+GpGs11fkIl1cFmWZtrMtRxjw8dgOjEv/QptobtFgLFbcFoj
         MprUrX9+nFKGCgPclS8loPqNnOFwGIyR3C0L+D0dJMOyyA9gNZ7nwLz8MOblwl+U+/C0
         SUAw==
X-Forwarded-Encrypted: i=1; AL+hErFXScP1uCURppgwyP3GFXgKRg5LuZG2hJsEoDZR7JnWkksDbyCyqyY6cBo+EC8atlL91OR53MCYIi++@vger.kernel.org
X-Gm-Message-State: AB4q+uHWFdqdqfKLtbyg6vx/PZFmmCfWZJ7YUrdgr9RcGDpmCFk7uy+h
	JJX3zedA/Q5K5G8E+uLSG2WeaT2YAHcdXMzSx6XGjSR15EC1LOblYUU6EoOXdmg77IY5irvyhVs
	VqWIJCB6+5mXuIJ5MXhc/N4H64uieVQX+UzgSixbqTQzlBfWJTG+KxhSfj3p3/84=
X-Gm-Gg: AZFdTZdbYJcvODnRBMXwpqjQ2JG1ohSbsHFD5l/QZJwxGKXzVOlVcPPxRWl0zH4eyOp
	Z515AyKeiFcZhn4Bfin8MRQUZVZAXg58QdmZaGb/FiU1jjmwCCKTtLBPJ5Q4BApMV1l1UoTEUYB
	0y1KwKoKukz0zQoaGFVP2TikCRQoyivv9Q+LRVIRI/5MEF94z5PIwsnbWfjA100402SaKzczSdo
	XcbdUk3YF3jjHA1Tqdovx4VTiNkIrWW2q0F735g4LNq8EWa0W0enpN4wU9xRq4+8mDkcsXDSs/r
	V3v4FYPFghj0m9IzYJKclBDlmP6+QS2yWEp1t6uRgn2mJ0L8QzQp825V0XKOeqv9myudU+f3kVU
	tzgolV7jLGCl0n0uoov3SJV1+tUp8pK1Nk+fd6USueu20WJd8j0H83GSDz0SgCEKISoe/xiUZMz
	XE4Uz4I9Ygp9uT4UlGCH0+9lmoByhOGEsVRZbOIgl9bw0BOC4xU4Ja6oWTF6UQy2Ayo1yGFrpLp
	DERmsuFkkmA+kHueyHIsaDRPvP1ORy0dzdQ/eBBqRBiArUsEwxyc0DILWp3j/Q=
X-Received: by 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id af79cd13be357-94f11ff6d5dmr823057685a.29.1797610691540;
        Fri, 18 Dec 2026 08:18:11 -0800 (PST)
X-Received: by 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id af79cd13be357-94f11ff6d5dmr823048885a.29.1797610690699;
        Fri, 18 Dec 2026 08:18:10 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm74056576d6.11.2026.12.18.08.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:18:10 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] ceph: fix reconnecting snapshot file handles
Date: Fri, 18 Dec 2026 16:18:07 +0000
Message-Id: <20261218161807.4035867-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
References: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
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

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
