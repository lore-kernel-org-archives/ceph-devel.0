Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897408;
	b=XPPceq3UumdI90zHemdNOeKbYdZIlOt51ih1jIyfcQyEkcQCNvPXhB/yF/4cIiJ6QHs0
	 MQWo0LDp84WhfsOXkt8q9W8AcZEwt2qmVYBk32jP7pupD3QRQ+tU8eqd9EpUoDY8Ucwre
	 lMKhpmhFblsjtr7y7YxMdQKH2tAh3ArSaP0LMEVfJVU3b5vHjYq2zRbKHyHb9NcavyDKL
	 jwUA0b/EHmpttKBQMoidgSzn5f2Y4j3gBeERS8mr0XhYH+N5UX9zqK1fslLTlA6U1Ysnj
	 9CzYAwwNaFiSNjQMuuWGyKd+8dHcpCOd3x8P8bJ98AcRyVMaoh9+Hu5lpCG1zUQXGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897408;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YysNIuX2cXGsEZH3STsZOfrGJBubNNFroORSaZf/0/8=;
	b=xvbA+BhkpvkcEFFjs2xasjSl1cJ1TYHce/ZuDTWbaIfC5GrPQn3GUm2UlPwjRcBjA6RR
	 MIQo23DFwDDzGCYglH0NT1fLRoOFQmBYRVF54A+5GcGvt4Nvj1SSX3R0vI9hhOI3dzR1c
	 GG8XfEUiNzpscZDpfo/ptIgt3lawR43zEOhGgSefKrUHkLkvAzB+2r3eO4/l0uF4epuK1
	 qCdCE3DyTD7tyofr9HMnHqmMx0JFYMdgar55KgMaDErj8goUP+A+rsjVqybAGLzB81O9W
	 GRlAqtIV25BhacWnPTWaI168fn8KNZHekX567LE+rbkKYH/uYOCxlDK2EETxODXLZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ea8tR3cT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ry2fqNUe;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801B4606A69A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 10:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801B4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ea8tR3cT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ry2fqNUe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796897407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YysNIuX2cXGsEZH3STsZOfrGJBubNNFroORSaZf/0/8=;
	b=Ea8tR3cTjT7s09PFlXaeoWERj9q5xlsT1o8X8OS3z1hTGIg3YZl5ri5c8CAsuotcyOY71y
	mMx1advl+MuCJweqE7a4SjgEFugmdm30RtS7SIwWnpnSjUTigeX0Ur41PHJnpLYANyi8kF
	2DVZnJChM6yZ1TfUSIiu90xwoYQGbz8=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-353-utc_A0t-Ml-y0Vwdv6pY9w-1; Thu, 10 Dec 2026 10:10:02 +0000
X-MC-Unique: utc_A0t-Ml-y0Vwdv6pY9w-1
X-Mimecast-MFC-AGG-ID: utc_A0t-Ml-y0Vwdv6pY9w_1796897402
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd972129so37132186d6.3
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 02:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796897402; x=1797502202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YysNIuX2cXGsEZH3STsZOfrGJBubNNFroORSaZf/0/8=;
        b=ry2fqNUeH9diALepOsyeUiLvpntbvD9LgmV2cFAqIsNVh/L+QvPBGDmpOhwd7wh/Ex
         uwRcgl79FAxLMJlenHKE/K65TsbXwWRIl38bnGC9oRNB17QfYweX1MAjIWB8yfi8jd40
         uJDwHLtBJq3rIyafrWmk3DHK1qgLt7WRf0bz4rW+CBK7Db7OqJzgTaMhjW1MdxeMwh1J
         9cCvhwTm9blUgWPv+nCNPKA555T8Nnv7aj933pS3MwhbmjQ6lAYTFohGaHLMHKUjlHUT
         VAe671vBha3u+sszgplOiqfo9z0Xrii09sQdDgsiILH67ALAmxyLVJZCvUK5OZxaDb5W
         mR7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897402; x=1797502202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YysNIuX2cXGsEZH3STsZOfrGJBubNNFroORSaZf/0/8=;
        b=mzR5XM/qcHbaDznKMts0Z/cWyr7hGwZaoiuFxPYozK6hZJMQ4rB0G3ASSQp1VXPtJ4
         ttRhuqrZnk8nEqP/wxJUaAqb/tvEE5CIBiBmGdEH3aybp+0aYUYNtPpfgjUWGS4GMiek
         MPffhoszUCc5QGZh9sWE38h39L9ujkxafKE9FvbenRUlOAgDbeYee5+mXLsRfkAMZJyZ
         8o3GnOfFVwCbMv3NgPGtH/FdxzyRti7F5mNgX0JOpanZ9OwmkMoH64akCql8W0rUZ8cy
         TN3lTAukGj1jn7PloMnaaa/XYPMiqzHrIzmP0LGqChrHc4xMp11Dpd0ksQc3R4VtyHJi
         AeCQ==
X-Forwarded-Encrypted: i=1; AL+hErEFYl3CK6vZQ5mfeznGMQWSUIAZN0AhgawMywCTU5+4SE0OMa5zxjG3SN17q3cmZ0yKVmZf3jikNFva@vger.kernel.org
X-Gm-Message-State: AB4q+uHMX21TU9ZXQjs8weKyRXlpa8kgImIUFf9CcHiOUozvrBVZjyyO
	Fu/LwVgOb2c8WSWqBU/qDruWLgYmUA3q/fHAlJKoIDhFhXibabvMjOM6gIZDjZy2SHJ5MCKoIqL
	+vSQUHBWOex4MmB8NjI5kf4DRpgsP0a/uA5gw70V/MQHY/vN+r73lV9EFD8u34co=
X-Gm-Gg: AZFdTZdpQHarLuK6RwQ1eiRfwE2o3ztCMucGsE/IiZsXE/52G1AXAl6z1p8SbluJ+W4
	tLmz+0230QU/QO0nwpDc3JkBknvdRQR7+/7KP0MkkyXxL2oFJKMTFYYKh9haVE+quOMb1JpXnMB
	Hc5YcIFQgyg9c+14Xnh6kwoaDnAuGDZvs3X78q66AHfjSw0pJX8GI5YMlJZXU7KNEveNztqsZbM
	H3JaDD9oVuVgKbIPWSxNjjLVkEGrO3+JTvcXmcU6cbavz8vIEpsqFjQrSXfhsfAP/PDZ71w4ROi
	m9iNllhw+2X+323wD4re/ifD0731WiuF4w4AGsBNFheNmKxcNCUwSK94rcLWAb0/ulEPpWqc14j
	BVebVBYPnuL4igGjov5/u4hpvvjuHBuZNvwoVqJNu2zMsWQmPO3v5Kp81gtjRToq7gBBehiHas5
	BKZjLZdKog6SMO77jM/4c24nZbIGbFx6VFvQs5j0MkwMyct+BqBNo7rv2I/radEcP/bJU4YiDxo
	VFjy1Lu0/3DHwi+FXYqz7MziuLPA4IfkeVn3pnpvsadshOIksse
X-Received: by 2002:a05:6214:53c7:b0:921:33c7:9c36 with SMTP id 6a1803df08f44-923c36caddamr81033216d6.39.1796897401726;
        Thu, 10 Dec 2026 02:10:01 -0800 (PST)
X-Received: by 2002:a05:6214:53c7:b0:921:33c7:9c36 with SMTP id 6a1803df08f44-923c36caddamr81031936d6.39.1796897398710;
        Thu, 10 Dec 2026 02:09:58 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319c258sm38131266d6.42.2026.12.10.02.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:09:58 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alejandro Pacheco <ale@alepacheco.dev>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] libceph: validate CRUSH tree buckets and renew rejected initial OSDMap
Date: Thu, 10 Dec 2026 10:09:55 +0000
Message-Id: <20261210100955.3007264-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
References: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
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

Hi Alejandro,

Waiting for a newer epoch makes sense when the initial OSDMap itself is
invalid. If decoding fails with -ENOMEM, though, the current map can
still be valid. Before patch 1, reconnecting to the monitor would request
the latest full map again. With the subscription set to the next epoch,
the mount can time out on an unchanged cluster even after memory pressure
clears and the monitor reconnects.

Please leave the initial subscription at epoch 0 on -ENOMEM so a
reconnect can retry the same map. That doesn't require an immediate
retry from the error handler.

Thanks,
Alex
