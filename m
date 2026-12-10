Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931241;
	b=szhRy8MnDIbo8E24pX/OOrughMXwPpaQs/6ERflhQq1zaoD70AqSUuxgu27Xa9voi6TP
	 9J4u3dK/uqpqR+JiME1bhnjsa/Cc1LxniAeCe0gzPuG0x2ESi+O4P5nIeJ8Eje739Heb7
	 CwQQelUvIA4aCjxf4wiV2mQP/RMmt2xYDNJ6lQASLbNunTX/WBN54Pu0zIaYX27lqVAT+
	 s7mBDe/+UsigkD3tVMVkUfQf/x4CISdxG3BzU7Xq31lP0xKVpDQkkv9DOWYvYVJ4se5QD
	 dAIbGSC7nmbUbKa6SmEtCFVfOWLqp3RSAIGx7P239XmOoYm1bs+ImqkMnTVMCRqyYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931241;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
	b=X7/5i8vLsg5Ic8s1B77KoHLYqZyM0XQrtI1Co3iB5hUFHuf5shq7MJ7qO5Ahq71iBkop
	 fqpShhU+6qkhfn51b5zRhn7v4ol+E+fMxU3iYdnlQezZUhiRhcyt4qrYF2mWWjvGeewtH
	 5xsKkyP4JlIutpQmGv8nL16hen9hyhlttYiS3B8YOqU8owt9rkOqjieeFWF/SuVkpCnQf
	 24+twbs86jrcSA0BzEAO4KOB9DEdSDPj6aDAY4zp1pUg0AeGfyA6iHKN/V/8ngf+nPt3C
	 K1KmtI1QvbAQwZ7vwhWlS5e9U9KhPch+nv8MS7tDmblZ95Z4uaXW2DeH1JbbuSr1/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CT55fXFe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YKNxkNTt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21691606A334
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 19:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21691606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CT55fXFe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YKNxkNTt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796931241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
	b=CT55fXFext2QxoRWoI7+R61IrGuBc8+blIp3OekhF0R6XhJG6JOQ5wcUbvG5MXkFDGDryn
	pXsBWwX9bRreD/0i2akI6nfFjp0DBEBMR0OswB0db42lfA/1BXIE/ZEblx7WcM7LZAawMF
	ZX4sAsPL++tONaZEdCOxMx2wzSNjVEk=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-4rmfHUn8MtWsb_G_x_BkGw-1; Thu, 10 Dec 2026 19:33:58 +0000
X-MC-Unique: 4rmfHUn8MtWsb_G_x_BkGw-1
X-Mimecast-MFC-AGG-ID: 4rmfHUn8MtWsb_G_x_BkGw_1796931238
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so31786785a.2
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 11:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796931238; x=1797536038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
        b=YKNxkNTtV+5Un5imX0qbtvGKO6YB/VmofppyeIGdi8fIP93Trv07YFGJOaBowFxuYf
         A7RJ+Za9cmHvnNeghXuiM3RARUttGyPLaqFmQKuuFOq1OIBmslxPwAAIeVcKYnNXIPXv
         d3+T3rSGchmBpDM5ZG1MWLNdWeQpoHEqR81QR5uTUx6CrGt5y/t5DI88NwGbnww8E/tb
         +nZJ3oqnHJFbKA029UtN93M7nprWc78OHlf0JJX92UdWg+8KCUC9bSXq6u8DY6yUJIPn
         u/OREKibMd0P9akjBB06Kp1u51kmb1jRyfo2Hw8pRwuRHx2Xe5qnvAipd/Odl3Dsb+BR
         BAKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931238; x=1797536038;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ER7m991u7ux6UDE0ZCqKDOXhZPNb5KuWo/wBG8kdKAY=;
        b=kj9iiTb8lY9b+jy+Yj0SR4gFnV1oE0jAdK0FK6tgfozVtC6B8mNnAxvHcNxodg4V2A
         3bYoSZqvC7JSjF8irvFbbtuurSlKXYrvoL7NOukvANTavg9lVgS9YNvlKyWv9VQ4JgIq
         VLPtiL97zxOMtvHfMAkGz1hqVNc1oyU4U3FhrLm5/tM4LIO+umjAgjyMWHM+rgGF1x1i
         hQN3IUdGVoQYkswVFovt5hHuMKvr1pPMz+W5JzL0PThK0DBe3u/96E06DC2QoNEXYTxC
         1yufffiNlhy4KONgRbdJiDbcen9JqHPC9+n7bVaGMJZ8Z3knxxepWrlVfdZ03VFuH625
         3wVA==
X-Forwarded-Encrypted: i=1; AL+hErFcrjXF5oW4df0TPMcdU4U+5MfKOdovmJ/ed8ZWD2/d5a6jGE3KsTM+ryU1Hi+14IRv2N7DaUCC8t8j@vger.kernel.org
X-Gm-Message-State: APuU4Z+CcHicC5lyjQRaEX5os7zyRe6XEVhJmtJNCeV58Pi8f0xOThGP
	/G1tWeC8k7SN6MyS4QtFoZ8kS6+syH1mVatqbR1SbDpXUXWsdz1NpSU0DlMbPTS3LMEpO7z1nhi
	iB4KJDitWZ8nm7jhwP5PSMYV05PMizf8VXsQnGW73XZQLLxnCNVl30PhU6Yux+Ko=
X-Gm-Gg: AZFdTZcEI6aeWV4JXsW7rBZU1NJG0PTpl5g+eGYLRq19QF31KmeVpePywsuIx9P2Ehi
	ibFr3OqXbl1KXLCq7M5F9HjXPj3iH9BKAsK5efUxOY3CMiRbeyzM++7raOnz0fAIpIKjMLLRtha
	ghdJuFBlqgKGe9bm9W06kpcVdZ7tglujxqxH4U8BHDaDvKB3TWc1ys9fFT3PjcLe8OPlBPL8UP7
	p8UyOj4E2Kf8VLjD3WZB23v/uiHZd1drDmA6XABRjwqKvU58xCUvCxtA/t9QWBncYGrVj8Bdr2p
	jLW0FM/UsssIv0kg52yGLtN4HIsvC5LaiqguhZrM7e4ZuVpQcZyDSNEWEPhEaoywMjDGbre4DI3
	w2QVwSXuwN5B14TmiiREI3xbyaoDFsY8S1km5NGHQnXk0kRj4uJ8MIftuqZADGjSp3hZSwxeGEM
	LGxAiS2ffX7KikyM/rsdNKKjDUe2AkfGdaqyu/Q2JYMFPFXPFGdVi0UaAEveFU7F3CgyqT0lxfc
	zMexUARRr8locLWpfc4k4YrRK10njsSr9d1oqGrFzC6oFZCd/o6
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id af79cd13be357-94ac2d4d0d3mr1325840485a.38.1796931236257;
        Thu, 10 Dec 2026 11:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id af79cd13be357-94ac2d4d0d3mr1325835185a.38.1796931235688;
        Thu, 10 Dec 2026 11:33:55 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f0892sm36569185a.35.2026.12.10.11.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:33:55 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/5] libceph: support pg_upmap_primary (the read balancer)
Date: Thu, 10 Dec 2026 19:33:52 +0000
Message-Id: <20261210193352.3126102-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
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

Waiting for the replacement map before reporting a pool missing
addresses my v2 concern.

In patch 3, ceph_wait_for_latest_osdmap() stores the result of
wait_event_interruptible_timeout() in an int. On 64-bit, a successful
unlimited wait can return LONG_MAX, which narrows to -1. RBD can then
skip breaking the old lock even though the blocklist update succeeded.
Please keep the wait result in a long until you've distinguished success
from timeout and error.

Patch 3 guards libceph's abort-on-full path, but ceph_write_iter() still
uses the cluster and pool FULL flags from an invalid map. If the client
skips the incremental that clears FULL, a write can fail with -ENOSPC
after space is available. Please recheck FULL against a valid map before
allowing or rejecting the write.

Patch 1 still misses a stretch-pool interval change: the peering bucket
fields can change without changing the up or acting set or advancing the
force-resend epoch. A replica can discard an outstanding read without
replying, but that map change won't trigger a resend. Please include
those peering changes in the replica-read resend check.

Thanks,
Alex
