Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059693;
	b=Y3epXxgwMwcwiAFH9pHJryp6YEVtyvwMbX/guQ4NxmnyH0SLAVJB4JW50Oo3bcbLeZuV
	 81EoNmaEbLi6KOZPtUg6qpx7k+hqlYo22B73F9V98X1FUp61/pN5oFcpqwCKs7wYDmBDw
	 ifcpTUhHz6nH0XvYxqkkqP0+pMhZymCnKm1r4KfxXLFwZ8xCEghjNch+qtE4CDj+JErrv
	 Sv/tpSth5Z24513S6BgD6ZMO1KwyQHJ0J4zrZIJG5jXXMtHZWgbsvv1WAZLXU2Cy6mpM5
	 FEZ6LQkzANTISqLEfOZoXKESnmdCniPCfC0RvvLmW1v4YUiH6g+GKSKJK1QFwUUFpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059693;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
	b=UHSNu+7rFfohcGDIz+SuWT3foAcIgRCO277eHm27HfQKveMGyOyexO9hAq7u3gZdNadf
	 jDGo7A9iMnSGaTAxGRCscRnK4ErjcFLwp0tbUb4vz9BnEWVnLeNgnnPr2/BSINFVvducK
	 o/+KLLRcnkPnco/0XOhjFGChA5SDKv7V8W8K/eMRR1ITzfFYNR9mHT/CF3lnCHHDJk6zF
	 lhsoNA6+025LxbZjfdaeGazzud7cOw3KekK8U1GR87LItWqmmwHNifsQT09n0+rTrumA0
	 am1MJdG+3nGgYK8Or65ypoULQoskws7ouAUzAgKBgdRXMfmMzjrZ4YCSUghlH7ug7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzTgCqPI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rJ3kDVeD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1FB606A327
	for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 17:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1FB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzTgCqPI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rJ3kDVeD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796059693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
	b=EzTgCqPIN6dATujrJg+sDoR6Yzbj9w3IH7tWRNecVQfh6ia8abR9NdgLHqfdrN2Wqkqgf6
	gguFwvWIIRbYRzF2y4LgL4SERnXzDYbmxx5JuiaZCTlfp9gAqMiBn15i5dSjjq2wcgIy4/
	C/k4lPXLaG3VKjkNmJSQstHFVkiOTnA=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-90-U_0VMUnYOQ6ERWnJE7gDjw-1; Mon, 30 Nov 2026 17:28:09 +0000
X-MC-Unique: U_0VMUnYOQ6ERWnJE7gDjw-1
X-Mimecast-MFC-AGG-ID: U_0VMUnYOQ6ERWnJE7gDjw_1796059688
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50715e8328so770936866b.0
        for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 09:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796059688; x=1796664488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
        b=rJ3kDVeD4c77M17Vku2oWEMfN6fYcrOncrpnWfOX0nnjKYb9+5/oXPHXxeKszb/FPd
         GuTm8Ix3wVcDE1THEWv6EMixgjchXSovG12w5PrAFpwG7WcwICuHxMdmiu/woxLL7ZxP
         2niyDKCqDX2BOMT3m9QjBRwN7LiGMmL71IMIMBxxu0EkRuMkpQJ8xz6pSwRXW6uEEQ5g
         P5M+HN121fSZEPE9LUKvu52HX5PBQdhEL2IveAzwAftHugk1CmJrMSR2gJcVZg+5k8jJ
         2azhTkWyNuIyevF/a6g94TXRsH6LxN+FMUXPMJfr6tGOLpweCOwJyyYLhc/7xB1zWfBS
         Td8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059688; x=1796664488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xsoiRur7zv5OrUVJlTqA2s+Vfph4ZnuuLJgoPdAYGdw=;
        b=KUEeTgVkYn14DCCTwT1xeHSgYmT8dKEf6yJD8CzAfQBLzL28sVa0uV4JzE3M/HdoQl
         wcZ0f8YdOzeZIlCp1k8X4qq/5qHdX4aT1w/HqoEWO2AtRAVxASNGhNKWbXuSwPm9iFyZ
         1W1GeLTTSPPj6FV5PbSYKRc54RyHEVUEYDWzOlaslpI13tCrc2Mmd3XtaZdD64qc1tAW
         Yw8fJ2j1M1PnIQ0bOrfoI6v+awUsQCXOC+zy3Pzp+ELon1EkCLG/Ajvvw3UcXzIeSPUh
         yZYVBjXYpmdBXNXMgpytlZRzQiScEJtnjmgbk/J6bnzA1D7hEDSMa4ZOn73kX8Vz9143
         KEmw==
X-Forwarded-Encrypted: i=1; AL+hErGs9vE4ZIfIsyo7rCOVpLmUGVBALnCNCtoTTv3tsND9xwMKZZX2CuQidS8oE+3Ebve/IPGeVtYx6dtC@vger.kernel.org
X-Gm-Message-State: APuU4Z9UTtvpckbGq1D3W6deIydN8NZs/r12FapWfDfo8XVRv9J695cD
	uChaSZ/YDR5a9WIkZVvGcXlUKYZuDFOkoQsAREoCGRDZWuc1bpVC/GLtI1TQljaOq9ccqKCxvpC
	RsWs8qerV8u2ox2aJvKxcwpMF10BVRowkaw0CfsTBNCl/0VkjGD0xwJdb1ijh2RM=
X-Gm-Gg: AZFdTZd7iLq8Zy9KM0Kr+ZhMavqVvJe2sr6lwJXZufSQ5PUMGyjhSJd9/vgnT2nGLa3
	Hn5fWw7WEEVBbEjIkULIoHBwJ4AZmsii+O6pYFVhJmNydJyFxL71wcSFNJdwor42uBFJZejnSS2
	0tcjF9TNbo+dnZmCdSsXJ67sByoe+Qx/6EY/8IzCiwUnR8xDggbZIYvTq0EHRE+PlOrGWh7y8s+
	oGYRa/yAvx2ALUP0i4kclra/4wmNfLIzC8RlPkoVIMPxrtANvs5ZehVmX2VwJJEZnfsTlsamvSz
	uuyKWA7mfyBf65ONrik9DNxOSFAgMFT3ZpgdWfaubMEYFmIKlAmAXTCQiZX/wcIzLzL+KOBcRZR
	ohHRB+3bsXHZKq+zF204ogDuffk2Q1j16mtPrnjdKLsU7LTd5iCNF3khjsCIztwVI0oTZWFS2fR
	0AsUk7xj+x2jQePor5M0xqxLCWOVpciigJ/jmKlZAts9/rC4GdXXAQ3UHNLsryzp8cOZp+fv4x6
	DJI1ydFGu3oiziv05Y+ir1w3ohwWZy6ffE0bizs/HWb+LVADgg9
X-Received: by 2002:a17:906:f885:b0:c4c:fd37:bb0c with SMTP id a640c23a62f3a-c513aaea94amr1905190466b.29.1796059688024;
        Mon, 30 Nov 2026 09:28:08 -0800 (PST)
X-Received: by 2002:a17:906:f885:b0:c4c:fd37:bb0c with SMTP id a640c23a62f3a-c513aaea94amr1905188866b.29.1796059687564;
        Mon, 30 Nov 2026 09:28:07 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8f70fsm1173941066b.40.2026.11.30.09.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:28:07 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Mon, 30 Nov 2026 17:28:05 +0000
Message-Id: <20261130172806.129767-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126-ceph-mdsc-mutex-optimization-v8-0-5bb2299ef4ee@clyso.com>
References: <20261126-ceph-mdsc-mutex-optimization-v8-0-5bb2299ef4ee@clyso.com>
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

Thanks for fixing the replay wakeup and the async-create submitter
self-wait from v7. There are still three issues to address:

Patch 4 drops mdsc->mutex before create_request_message() reads
mdsc->mdsmap->m_epoch. A map update can free that map during the read.
The ceph_monc_got_map() call also reads the epoch after unlocking.
Please capture the epoch under the mutex for both paths.

In patch 5, a delayed forward handler can redispatch after the original
sender has handled RESEND, even after a safe reply has unregistered the
request but before GOT_RESULT is set. A delayed kick can also send a
request that has since been put back on a session wait list, leaving its
wait node linked. Please give each resend one dispatch owner, reject
stale work at handoff, and unlink the wait node before sending.

Once request encoding runs outside the mutex, it can pick up the zero
that __unregister_request() stores in oldest_tid before publishing the
next TID. An MDS that interprets zero as trim-all can then discard
completion records the client still needs for retries. Please compute
the replacement before publishing oldest_tid, so removal doesn't
expose zero when another tracked request remains.

Thanks,
Alex
