Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342088;
	b=jBoX+XHFEhwnbumuFOkI3xh5yMpluxpOY1E/hwODtC5GvRtJOMrF3pUdZPu0fWpUq2Zk
	 uKvHnw+ui0Ry9/Q1re4Yr4WDzT8Q+ErBWgP9DbaxfEOWLl3HRl3Bzh228XuBjUEZ8Cjze
	 mkjqOMKYqc267tuQ3clpbTc0MDCBPgj3lmMIXWDq4sDACVzPtNwJ36Pwz7j9AUqFFJoEM
	 XuIX2Y/vMgjUDhrCbEX7EJnwuoDR1X0UE/gJ3j7kgEB9eQ5rNlhiHl9TYYpQrwbTkAtaz
	 o+CnZy76J8hpO650THdYfOwYAm5e1gixe9H0M/U9XiiI4pLDKWNND0Fi5TUncN0ns1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342088;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
	b=Fwp7U5QCz7TXwcNk2t5DDaNifkUY0VmE9cK+8yacpNczD29ppn04ENBhehDnrR4DDK3K
	 GSpLqqhF9vTxqE7eR3AkfeHtW2l80UBYMHNNlGuAiN3bESQkOrHU/FKD6x7laGRCYngxn
	 XDq9d0+pEPYLiH49MtLgMfMhvB6Hpz0TWbCKrTVarsiSN9R19KPmdU97tobTEH3CrPW8a
	 0RT+s+9BIw5Kutt/GGK0AW+zmEhDKDTWQRwdQ1fHEVGntV4s1Qd3y1NvROnY4nMthbPJA
	 oh0WcrAiwXGQi31GM20Pe0u+f/zvZB18ty7VOeMVURsUOU78jgJUoL8M5ld6sEd2+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZJoONfJW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qT9tAY5x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332DB606A32F
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZJoONfJW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qT9tAY5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342087;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
	b=ZJoONfJWyvz6gtMEjCHBP+vF2aSjDh55dZKmpYs51B3+w2XNREPXjeGo2wUtpMKBQXGSIu
	C21AmkAQNS+HGiJSNdSQZsiI/OqJaKwIYgPzeEacIYrketDBiK32kWCLMTFzNGalpmMYa3
	oanGdQOfbozFpFvI1YuO9Ozvhc5zXdM=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-3Y6bfp3NMJ69msB0cI5kLw-1; Tue, 15 Dec 2026 13:41:25 +0000
X-MC-Unique: 3Y6bfp3NMJ69msB0cI5kLw-1
X-Mimecast-MFC-AGG-ID: 3Y6bfp3NMJ69msB0cI5kLw_1797342084
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c505f26e9e1so60250366b.0
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342084; x=1797946884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
        b=qT9tAY5xm6Bhf8R4WNUEDI8+Ro87mGR8wzevXjH+V6W+NClvPCubDdFYHLC0bxDxRH
         1FxIwnV5dYaZWOI4aBckkL7i+DVJPQ7KLxcOexzxOXT9yP6+fMdm+n+OJHfvZKNGg3Tg
         PM4UBhSXSyNQX2uws4whdeP8g6YMUwbPafeQLlfz7c+prla6ACiJ1Dn/d+8CNuyRKhFu
         dDDOnNvvCkRhHIXRmITdZruKpQimidntD1ZWabjgq25WPo9W380i54H2c+9HxfxIMs/K
         aYONfYFD9n6Jxy1T6J/WVhnFgmoPn05ck9zovXmEkZJQyo+8Kv4oRHgJ3YQ65fevMT/y
         qVJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342084; x=1797946884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u+T5vzDckh19CVLS5rxjWSiemq0ToBi7/F0FRq0LiI8=;
        b=azw2poLjcyWawlMTF3y+qURWc5FjUxpg2f9X7bGho9J3q9JuBlyIr62Yia92wCaaJn
         L9IF9wPJ/P0IEuOeV87FiamyAa3ODg74aldTxgAuNcf5ZZ/Gx2f4ra1ELiMUWgFIzZpL
         hDQ+pb2CojiSno4dvbXB4kGG+7y4SwiwySO6+dwx9esejp0kZHqhZyXigvISy0s97Sq7
         MDW15FoPckSVEoVPO7PoLGbGk4TST0KL6vQCi4AAydIyWfvQEJOgUEOwDcfgF5D1chYU
         M4twrN6TbQmW5/HwipDj788ZlaOmSA0WXhB0dT1ikpFNsMMRROHllfdbAkUKL4wPmqfL
         E0cw==
X-Forwarded-Encrypted: i=1; AL+hErGU4cdu+rfV5Sv4qhlKvvB4njAEp11lg8zR/8haUoXArrPrdwdQt25WJs79uKZbG97+CzzAz9XBKqhr@vger.kernel.org
X-Gm-Message-State: APuU4Z+uqEG6LkA/R1wrXw/JKnRF68MpSe3qH0xjczSXqzxyQlCVBza7
	5kXjBc72IGAsCtjgdh+eYgB9XEDViLMpRNu4oJyjuImL67M61ucoSpzcD749a5jafn8KsJajJOa
	eBMYg9rM1xcNNbew78UGcBhX9JMHYzq/gQMy513kIIPlCCJjkwXDf3MNwZfmSCFw=
X-Gm-Gg: AZFdTZc8w4/+q5qeJqI0s9xopHCFBXpQkEqn/6Ay3t+e3O17cS4sCCuDnT13UJ8rFag
	B9EGaVZiMdDEAZmslDwRSW/ec3bKeKq1Enlw1j3goWNHhRl1TC5LKhyeYCB3grSlL8LOyBFuccN
	ROvK52X5wXCwOhXOB+3IfwD8GlsPzHwn+4Gbv5JDtViNEaLm/xsNORg1YeCE77nue5bK0G5TwXJ
	d2fn0neW4Xh/AawpBEOr8rR2oy4nIdCZ3dMtSu1MR7JZ+IWGeJWdS1edgoUL9EUf+E1j7HyA5tw
	vrdn268NCimf8tDSA+v24ckL8y29DVder3wh0cRlwxOobpkDvdC6ddUWqBurobufH0JScZ3pB7n
	kQqZZBXYSi/eMh/rfX0rqs+/RWLajsu1HeOr9NhY6/6HShYXbWjSGymNuztaaFwFYA+bAzxTG6R
	XyNhpecjdNvqR5zVb+yuxZWNDa8Uoxf9hT+a6L1r3MwnxVDav5f4ih6a/3S3qOxCUGYUNGNpKQ9
	wTKo9dNVg0sL4DdfJouqX3z3c/aVlQ8tMViTxD0j6dSFZRMxglJ
X-Received: by 2002:a17:907:e146:b0:c56:10ea:6db7 with SMTP id a640c23a62f3a-c564b340bd5mr142263066b.15.1797342083992;
        Tue, 15 Dec 2026 05:41:23 -0800 (PST)
X-Received: by 2002:a17:907:e146:b0:c56:10ea:6db7 with SMTP id a640c23a62f3a-c564b340bd5mr142261466b.15.1797342083517;
        Tue, 15 Dec 2026 05:41:23 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm63418666b.7.2026.12.15.05.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:41:23 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/6] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Tue, 15 Dec 2026 13:41:21 +0000
Message-Id: <20261215134121.3657375-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
References: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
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

Patch 4 makes CEPH_FS depend on 64BIT. A 32-bit ARM kernel with
CEPH_FS=m today would lose the module on upgrade and could no longer
mount CephFS with the kernel client.

Please respin the series keeping CephFS available on 32-bit kernels
and preserving the full u64 TID for request lookups and ordered walks.
The existing rbtree supports both. Just dropping the Kconfig dependency
would leave the xarray keyed by a 32-bit unsigned long on those kernels.

Thanks,
Alex
