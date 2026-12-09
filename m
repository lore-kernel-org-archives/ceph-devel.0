Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847805;
	b=h/MQpc5GZaT3t98NlccGRzqD2Adu0nTTjyr5YY+/Uv8QftEb46LjbqDBbP3NxNBPvZ+B
	 Mwbc4xiNmjAy0damvPj5mo6ozq6JoH7RxgDdb51hRGon81J6t4p9/jH4hVFsd6dMIdnCM
	 2E3iNTgm8NK/AWtKdVaR+C4+zoi4wHTtydLGIqPs2B7963a+7Nn7ORnViWAaOCy7jbEYE
	 D/kWhG/yMxQ79jmrcoL3QvwdMV3HNnVuNRDOq7T///5+upVwrgICj0AOGj/yBKjoxaDky
	 VIeTP/3m0CEMll2VAauCj6dMdS9Rk8mxs378D/ZjvHgE/3AqbmRloXrRzi7Cq0RYzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847805;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
	b=aXCMuFD078EjmtN60nkv4MPw1vldEaHsWdAzteVJi2nYCPhqC4kBfTlYcyzuw5Rd8ucv
	 zrQJiv0KteyBFZlbaRSxiIJNivIFbDcU1ePYo8jGJ7xBq+bT0tQe4Ys4JkLp6Gl5xTEDT
	 k1+wxImMRELcyzsrCjOzdTj+ENoB6YmDjCbtY5i7J+NHsR1RaY1NfrdjwDpTeaMghGitB
	 MhfxoD8bEhsHyZt6LrNVktQ1g3PGJkSbmYUPWGrHMaYVFoImXfqhH+H0c3GVtL5XDV6Wd
	 NdVdnj7gRFWDFoNpExn0RAblTd1HOY8wHRNPvdkwJjuV9YBlmFT+qciWbBHhNNqkGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QR6ByG5c;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="tqw/VFE0";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AA6606A338
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 20:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AA6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QR6ByG5c;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tqw/VFE0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796847805;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
	b=QR6ByG5cTqh9qHOqh8rr/BRyLr173tBx5oV1i9Y0uk43UZZCqw/ed1TYAVzI72Wf45wvZO
	ZOpTod8RbSr3eFE4kiAOWzJ6qCOrZsGsftIAOjyeYy0HVi3faXy+5NRCCWcl55Nc4QWB6U
	NcIbsAP0YRZlrozRMSb0ZFAjP56eJZc=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-456-UIYQzlKMMDiYUiBNlq6uwQ-1; Wed, 9 Dec 2026 20:23:22 +0000
X-MC-Unique: UIYQzlKMMDiYUiBNlq6uwQ-1
X-Mimecast-MFC-AGG-ID: UIYQzlKMMDiYUiBNlq6uwQ_1796847801
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923c287b30eso25874186d6.1
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796847801; x=1797452601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
        b=tqw/VFE0pd+uovUGgrfMZPNUAGXYoY5P1ByI4lgTIzUv2ZPwWhYHYXYxJtfXXp6M5U
         E2dmnDHBxst3fU3tSbGK7EbqsJaEMqcPr4/UTGm4/KxDOrqXI2NTOT0KlYAA7fSah2Df
         WkNg5Iy4KIeSFAdu5P4h9cX0unWEUZnt67SAblyDa0IVsneFt4iYi6ne3WX2HcLYrmy4
         PzPrsMHMYNiFI9UHkmm33+YfKODujYTzZWMgN/zlF9Nv+WCNQjwd3x91Z+9N6Oe0c+8i
         Fzg/7VNKSPZaZcLaL+oyqtD669Iehsa/n8sJDyD4xT5pZiw2KyeiO7KLdYfqoIxovl83
         Rg6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847801; x=1797452601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
        b=0Cxd4aJ98HtqmXkni8KJyz788Bev2sk3EOhS2A3+XLmQUtoLBmXvMUSxH2eUS/TiXq
         Xv+QdRNqC1D5faDo9rKvwJ8HM5A4BDrkzzb8yKmxbDIjx4uRwPuqdNUUUJk4zkJQOH8b
         i46UGPavTGVdSyyZGpSsXOKbOcVS+1otdM/qY28hsRkNNMRAhmm+0T76cArohz94VWwx
         P9JPBBQJSZBeJoEf+z6T5g1ys64LT9mQYGmPaYZ82k5vIHEyuJH8SekJmFr2R7UyOKJD
         h15D5MeNaB2XKowO7DzFMnPGQOpGSd2GKxS+e5UUnxWYZVsM+J6egZZto4Pjo8Qz5y/q
         VPBg==
X-Forwarded-Encrypted: i=1; AL+hErEowuWH2l7KcPPEdCkRgbLrp67pX/Ij0/Ko4pfvKFEwEwHMloGBQ0lTB87Il4rlta+l8Zwm64JTCeDd@vger.kernel.org
X-Gm-Message-State: AB4q+uHe+N4R5S1iQ0E8qD+3BXwub+oCZWyAyf8rIl8CMIOZBpXG/Fqr
	SyUINUHhTS5pCF6cIGe4MxIQx2sIOiUWtJl/jejs9NdJirP7BwPqgbG62u360oEynGXuNP5fuTv
	0QqcPQtN1q1zFkV6TxvEldvwnaTSFPVLK2jng+WyD/p0VGeCjZnKSApPi2oXXXks=
X-Gm-Gg: AZFdTZfUu1VDWQfxjBZJh41eYdjScEhoV78vPG2H88i6eiK8Ik7ChA6N8+RDc9/GX45
	5pyVEU4iosi7A5+CpkY/LeVzw9LuMS3Ov1zWVoWgknEfRqYohMSCY581OWTuAH2KxPWCZR/8izB
	kQemu8vmyVDimH3H16xj5uX/uDC3fCtPrHaouKDru5x1cbnV7KdSUBG14TIZm+PWG0PpwntwsML
	8YwxXO4cYIrGN7eU2jEycTXaFES57f79oDPQ6C4ztncXIKyFn5iyagu0dJ4sd6R2AFwu2bn/xig
	KvvHfc4ufczN9lnAksarA6y8WtpJbprZ9/1XTGy1NTTWoJdmx8QBs3x9atudFyCIZataC/CcJRU
	gnY2D/NqJW8Od84m8eZ5VjID4+HeYe9jbRvc6JmIFbBSjh9sZFGiNKMHqY3E3qIh2JkJoBsBpmm
	XUSGwzYUfW5KYVzLM9k9ZDe2mSeooGF5GlMu+b3MIOZM1alaH1ruPaIJBtPHo4Frx7nf95bg9t0
	tW4PQHXjY1QC4HoE/KBBzRrNh3ppIJWtrzb8/NmKQ2I6uhWsQFG
X-Received: by 2002:ad4:5c81:0:b0:921:db29:ff0a with SMTP id 6a1803df08f44-923c36eace8mr62221476d6.13.1796847801224;
        Wed, 09 Dec 2026 12:23:21 -0800 (PST)
X-Received: by 2002:ad4:5c81:0:b0:921:db29:ff0a with SMTP id 6a1803df08f44-923c36eace8mr62221006d6.13.1796847800700;
        Wed, 09 Dec 2026 12:23:20 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31a1ba5sm25683866d6.44.2026.12.09.12.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:23:20 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Wed,  9 Dec 2026 20:23:17 +0000
Message-Id: <20261209202317.2821065-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com>
References: <20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com>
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

Keeping s_mutex out of monitor dispatch makes sense. After
check_new_map() closes the old connection, an OPEN reply already in
handle_session() can set the session back to OPEN. The worker then
skips the reconnect because the session is no longer RESTARTING, even
though it has no connection to the new MDS address. Please don't let
that stale OPEN cancel the reconnect. Keep the rank-state check that
defers reconnect during replay.

A newer map can also change the rank state while the worker is building
the reconnect message. check_new_map() sees RECONNECTING and doesn't
queue another reconnect. If encoding then fails, restoring RESTARTING
doesn't revisit that map. Please retry for that map change if the
session still needs to reconnect, rather than waiting for another one.

Please also preserve the locking from Praneeth's cap-wakeup fix [1].
The worker's ACTIVE path drops s_mutex before wake_up_session_caps(),
but its cap iterator requires the caller to hold s_mutex.

Thanks,
Alex

[1] https://lore.kernel.org/r/20261204184500.1685696-1-praneethb2002@gmail.com
