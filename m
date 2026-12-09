Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808975;
	b=qzraijD9H7GD4XVOJZ66b1ByZD59/c5zvssnKYXgD0vYFllpkJ/3W/5f8DTOMgu08GtX
	 PFZgy+VYif0LCHfJspRYDxnmyK1TAYuPGlKYDG8EZAvHkcLwrLajQC/iW2dvYFRLzLOP6
	 dexnVqdudl2bz6vzqr10sBjvq/tMHwfg1zFC5goDMkAV/YVc38eSB8jUKNSxScpwX4ecj
	 guXXCmdpk/oR7PK/FBv4XL9zoYxKQbHNWuU9oMGHErIW7GOqTjQMe4PjScZaz9rNPodPe
	 OvvVErPfecLxMCi2/wDWGKXdOjjsWjWXKFUJe0e3cYuQXlZlF1WDHQZAQ8LpFMXA7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808975;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NHmDI5MehwodMib/nTleO7nETwq+swhEvZ7QvtEQZ8A=;
	b=xkoRVlSdDgeewQRyKF00CJO5iAHFP3PDGmENiGaP+myQ4pIjO+1y3i16QA+ccft3V9yH
	 IUqi5/7CmkDLTLEGKCZ69P4XJfodVYRCZSjfyKIjMpaD9ukSb5gxtb7lRi+/aYh7TuZu8
	 wRJJpOdKccFh4B+xO4rPCQFIo8IxHB0v9v8ipJmPKSWpjpOQV7i//fLm02ZC86FRISEsd
	 JF5knZU1kUNLVKy8tEQEwV1LPf85YmxLLtT9cq2tYeRbAKt2eVLsokNeTwmRgAP31+ejV
	 0bgpXX0BXBCvvx/A00oZBb02WRN+i/seGImXnjPKVMLlxJJKnFeI5gNbu9VMRqul+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X0X2wlpd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e6aMhOpb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782E6606A32F
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 09:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X0X2wlpd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e6aMhOpb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NHmDI5MehwodMib/nTleO7nETwq+swhEvZ7QvtEQZ8A=;
	b=X0X2wlpd02ENdenvOIgBiM2jF4ndKf1C+8y7LUbJV4zR6Fa+jRCQm8kYdUCTyqNTNaiCM3
	7OHCCyECpAKurcPUty9lrKokTloSqDrOPHZTCrO7UncyMxfEPRLXDV25SNKHIlWduJcX2J
	Y99Up6TvdsyD6SGHgvOYGM5MO4AwM7E=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-191-ZcOXImPHOUSTzLz8ddNKFg-1; Wed, 9 Dec 2026 09:36:11 +0000
X-MC-Unique: ZcOXImPHOUSTzLz8ddNKFg-1
X-Mimecast-MFC-AGG-ID: ZcOXImPHOUSTzLz8ddNKFg_1796808971
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dafa1ce6so18984516d6.1
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 01:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808971; x=1797413771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHmDI5MehwodMib/nTleO7nETwq+swhEvZ7QvtEQZ8A=;
        b=e6aMhOpbEnVDzuoeRSErCBV0rXc/molBJBXLGUjn/k4yu0AVZk5LOd9BgJncqokIFm
         AgAKVIqhfk2aDoihV5bBKfdyxWcD76QkFYKotza0V7VYL4mHWRahgXpl8FVPAUjPpvcF
         qEXoCPq5eIFdraVEvwm6ClQbxV7qwUX5Gue3i/knv91T/gMVPItk9aHRkdJj/o9iY9Lo
         ZT03imjTwXtNbj/CkAobrRcDMkoNmScleEYysNIlhLlkjxINRWorMJVZzsYeJ88sJxVH
         gZrVEmAjD/djp+um+Thte20+mOF/b616YkBmsFv9+94mni2BxFPTNeUiqqjtU7QmNuNW
         Q+NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808971; x=1797413771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHmDI5MehwodMib/nTleO7nETwq+swhEvZ7QvtEQZ8A=;
        b=VfOSluNVSByhHizI1JBbfoTJYEG28D5/djw7cHb2xqKFxMMaJi7qOkUYvAhpryae0p
         4cbUuVnNEW26ioY3ywSVV0thqjxIIaivY6B1H0ZsBuiD8aVZsJWroZlHd1aXJwwpsUyw
         0BJrUnJBHlnYjL4FG3tDr7pv0MPBwQ4/2SQbnIAyCAEzwDLQ6zAXg18EXVG/H6ICyphb
         5nhEkgsAjdxMZ0+9XCbCp1zYDhe6qnmSMdfaiGQKM/LKEIq2oG8Qdbk1eqaYzGl8V4xW
         P1Q2/uMU6XQ6mX36fnqSAp5qupX7rUetoW1xkIWYBilc+EqmPh+08fY60WWmaBvirsWi
         x+2g==
X-Forwarded-Encrypted: i=1; AL+hErFYyc260uuWhfMMJgcQUiA050mdClkWklj9pO8oMQGpuzBAy45W1EaFDHfs+MRf9VtQ6seKRmbi0vR1@vger.kernel.org
X-Gm-Message-State: AB4q+uHkWHtWmxunYr/DxWflAIkoommlQsd7RdRsXqQwIydS+vY6boGW
	YE5abmZJsF7jV6/PpZzBlqB97Yo0uYR16u9H8N8PT8U7HO28SdAAT3XbL0WfsbSNXK06MDPjHzh
	AOIsm8yeZCbZYpm0//cI8aiH5QKluwNV1tEoOA8w52K0HUGGD/Kr/eDj89HAQeXk=
X-Gm-Gg: AZFdTZcAHLjJKfrUQVQuAxdcDc0bsee47vCfS3VGIK9mq3jydpFmKjfZuM1YcOiqDQN
	+iEQE31Id7k1FQUrCHErqJuyKiFs5lr6gyuFzN8j8ZwkbtC+ThVLtddDKuzQPxtmWtrqp1N6qHn
	VoRovmx1Lr4pA+hHBB+eAqdMy9rXAumNBLOsKToEPGTKmtslZIlvusmHKu7vyZoTT/Xge9srxBm
	ZPzfmtuM1y/CmCWICijjUat3yYLokKrJnLYfVL9NbWqhBp7OxDnEM6bz8XyjQ77H59Nn0iFZIgL
	hBwVQ+bzt7Rxtt72LxYyxXTtdH/E02/fxUIfMRN85IdaHwd7EcbmXhIyK+UnxA0+lB9KT4f9y/F
	w1aMEkX38qSPZXzQKsHAvQKFY7erYnpl1aHQqfvp7eAk48B1haEiuOJqJ2KVlkPdZYCNiVclW1J
	+aaN4zFbxUPl13/NHtOJrK5WoZ75Qsz6l6AWpuGaPp6Xvpe3dTso9NnkAHf17s+Omb+PTyYENWH
	rqoLIEHy+k/dE3nDYfKhQzLr0kvN+cRFFiwDUH7GnsbM+ctbkl5
X-Received: by 2002:a05:6214:500f:b0:923:b456:4791 with SMTP id 6a1803df08f44-923c3706b1fmr27051656d6.40.1796808971018;
        Wed, 09 Dec 2026 01:36:11 -0800 (PST)
X-Received: by 2002:a05:6214:500f:b0:923:b456:4791 with SMTP id 6a1803df08f44-923c3706b1fmr27051346d6.40.1796808970452;
        Wed, 09 Dec 2026 01:36:10 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319c258sm13863466d6.42.2026.12.09.01.36.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:36:10 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alejandro Pacheco <ale@alepacheco.dev>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH v2] libceph: validate CRUSH tree bucket node counts
Date: Wed,  9 Dec 2026 09:36:07 +0000
Message-Id: <20261209093607.2583044-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <HOS7shEqZmYFywmmpraekk264lIViqxNtVRZ@alepacheco.dev>
References: <HOS7shEqZmYFywmmpraekk264lIViqxNtVRZ@alepacheco.dev>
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

Hi Alejandro,

The node-count check is the right rejection. A non-empty tree bucket
whose num_nodes is not a power of two, or whose leaf count is smaller
than the item count, must not be walked.

That new failure can still strand a first mount. The initial OSD map
subscription is one-shot. If the monitor sends a full map that this
check rejects, ceph_osdmap_decode() fails and the map handler drops the
message without installing a map and without asking for another one. A
corrected map published on that quiet connection is not delivered, so
the mount can time out after the map has already been fixed. A reconnect
is not guaranteed before that timeout.

Please keep rejecting the bad bucket. When that initial map is rejected,
renew the full OSD map subscription, including while the one-shot
subscription is still marked wanted. A corrected map published before
the mount timeout has to be installed without a new connection.

Thanks,
Alex
