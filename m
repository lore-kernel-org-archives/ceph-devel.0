Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841365;
	b=R9TWuLDqELnpOPSWTFhTqQQYW/F9TpvbBg965GELR/wMPIrq3GPwD8s3df/Ak/zTjCtO
	 U0cItxqZHq0ZkJWAkhsji0G5bLchmbLtx9pkPmrwhdgzIxj39O4YjTJU8MQ0REfijkZyf
	 6V20PiLp1HpSzShmc1WbsY1aI4IKDUW3WvKisCUg9sx9/ZpGA7Ye8UwRYBgtYVND+B9R9
	 ua97DQA83Ho1Eu5zHzauiJTSNV15SG03jHc6+AtnBaYewhLaKN+kHR/EbHPHjVat0qNEf
	 Rqn3f3f/uEPlMKEydJHUtPHoTOddyPiqvggL6dZDVvOjlIJ0+GgXjS9wns8OibzyYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841365;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
	b=UVnRs9a0SaMNxgCQIeh8iprfAfks2bCl+Xnh2VEaFNu9exeD2wzpZhSIdLn0lgRlHnPF
	 +mL+kVIqG454UsywzyTthnBQVgcLUCV94szETCPyZbyomZrDyqGEthNNJ3n2zfHxVUy6r
	 xnb5UsKHyRiQP/e+ici81cPLGQaBei/GcF2YlnzvQJI6LmRJF9RCBUtNSLcM7/EzDAQrZ
	 /QF0gs4EapQ6L6IezeUBaDynZSbvCYth+37c48mqjerD6QfbUOb23rYhD5bkRrQ4Uubtr
	 mKZ9eOn5ZNYg1+CXr1AQdeQkitfRpluyWNF+uw/Uww8xlPr1qTCh7m8GEzGbjoq/8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xj0PXIAT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VByKVTg1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E1E606A330
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 18:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E1E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xj0PXIAT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VByKVTg1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796841364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
	b=Xj0PXIATK6Xru5DqoJq0dAq8OeJ4WuJFydSg2PIBMhMGL2PEO4rZDOXQNDjYxOJuAVf42m
	FPG81P0zjUWSD5XoOywCqzxpglQVfjWrDOTQpnpr3F+fTfpdDk7TkpUMqnu/xHYW2jwoz1
	yV5fa4qgzlbAK7jkiLqX0OweUJxDhOU=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-d5pl6ZgSPVWXEX2sb7iuEQ-1; Wed, 9 Dec 2026 18:36:01 +0000
X-MC-Unique: d5pl6ZgSPVWXEX2sb7iuEQ-1
X-Mimecast-MFC-AGG-ID: d5pl6ZgSPVWXEX2sb7iuEQ_1796841361
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so218111085a.1
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 10:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796841361; x=1797446161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
        b=VByKVTg1jIj67OhI4gqOhjabQuMYoUzI5EU0YQue6J6Lhp+2YUHu8vsUkP1V81bHdI
         GQCED2ChZ8OoJIzDsTmf7dh+NMzUh34jNHY7cGNipoLCfKUG1iIz4laU/fazE4pq+Gnm
         XCBBRCLHMMYea+37iqQQHuzSDir/SM/6HbV/ADXBpdobWgc5EaupWXqfTEhRICNxZRHH
         N0uJzZHyD9cKQr5E5X6BVjCEgxDaMIMA0+PpHc7dOYMDB2TIYKgTMwmzjvgqPSDjJSbP
         B0HHrfDGp6NJXxNoLHeOuTsdZYpbmhE4cZV3uG0uS6ZYyjZsOHuBJghoDGIK4PR7Ekea
         DP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841361; x=1797446161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
        b=cA5xhnNrwgIobQlqi/4/KCiWXPMQybmzii8+JJFTpgWcEE0Gt2e5YeVEk7Z97eCbcW
         DUcOkgcZ4d2DGDDEu5NbwtJpdvtpRYfGJieusPc1ogMbSdz6Cm8a6+d/hq0IhXvpR8aw
         gWtIvkrbvUnL59nzXCFF8+7VvYI8eBOS3JVRBB7Gg5GZMlLcWn2J6D23t6wczFML7q5K
         e8bwE8o75JsR2dx7j9rnB666ZTQD+vUH9fqdCjw37+3gzUlEe2+/nMoqeIWNh/J8dmnx
         r5aQKIreRAvc1WbnfeHs+d5ytBr25rj2r6E0Jz4sLw4uprC5xzSRpfxEL+2AnTjsVj7L
         8k8w==
X-Forwarded-Encrypted: i=1; AL+hErEz3YGU7pvW/PNQ5xSEqgcHc8lFAyJwD/AygjNWjaS9oomnj/azfaCrN+YgxXY5Q1e09OJSvRQykZVL@vger.kernel.org
X-Gm-Message-State: APuU4Z+0htBmzdZfyA0unHuYQ68LzAl9jNSzI4WwyqpvlTNGOjcuHYjQ
	3zWsokw4hAsmlIxHdF96RS8LAX/83xC08DVg97qny8MRJXGyi3/N8enPRGF+TlI8J6N/Nw9pbTX
	UjC6o1zPlBIZu6GWvmVuRYHrL6g22o7u2IWFd7z4xagTJJ9vsa/dpQe19gRnJxiY=
X-Gm-Gg: AZFdTZdJmMMcec/uJTNZM7EOl1iOtAcHj0dKDnT/oZcxzQAB8C9Kf1rIPReRuXF9rnE
	ibWqADX4QUfl03mPoZnXVT2dmjOgLt7WkTtlsVxV3ynwJZSihTZ7P//uEgm0YPDycIyR+o/8A0x
	XQr2Z9W1PjT/HoKe8Iq0izssG4BRVJmdY4W4Oka+4EQvlAuiSlTQOL7IOOytTheRDiaeHxOPIsD
	3z9pMazsubde24IfOJScqYVSKfhOW+WC5infj4pczs18f+3nMozsh35+Ax3L33S+r5s7nI8fCgn
	33r4AqMlAKUiqlCMUGzD+x62suETtRVkSjIC8wVcSfhrXUx50m6UkSEXDdU8f9RZRTyMf9m8pJQ
	9LIpiW/jnMjjuGjenQpLfVugvt69t70nZJhZqIrQxPzGqIWREXegqvxEYVVDPs9LiCSKytF1eP0
	Aa0TvXMO6nbYJ/1Iui9YyaxWJ+Zh3PzPG5s1Cqc75IT2NBJEZb0kJDDvjzsGBCzgzknSBGYCxjg
	fQ6fylnG78XqWN3Io9N10cb+6gZigrhM6+Rszj5xYbAC5zJky5q
X-Received: by 2002:a05:620a:6849:b0:93c:a191:88fe with SMTP id af79cd13be357-94ac2ccbe09mr614132985a.8.1796841360847;
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
X-Received: by 2002:a05:620a:6849:b0:93c:a191:88fe with SMTP id af79cd13be357-94ac2ccbe09mr614127985a.8.1796841360297;
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm244415985a.0.2026.12.09.10.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] libceph: support pg_upmap_primary (the read balancer)
Date: Wed,  9 Dec 2026 18:35:57 +0000
Message-Id: <20261209183557.2791871-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com>
References: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com>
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

Thanks for adding the full-map recovery in patch 2. One case I'd like
to discuss is a pending pool check while the client is waiting for the
replacement map. The monitor's version reply tells us the latest OSDMap
epoch, but it doesn't tell us whether that map contains the pool.

I'd expect the client to wait until it has installed the full map
before reporting the pool missing. I'd be interested in how you see
that case fitting into the pause you describe.

Thanks,
Alex
