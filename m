Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342425;
	b=BVCeSzGfPcWWPRU5G7NJEZH1t3ujzMJX/Au8Ad19dFpe18IberuZFjpThGwXWeEanm5O
	 t+B9BBjYFx/+QS4Yfd71SS6jEaWHtChJkx7IlbeAuQwbugkxRqgA+W9DHhLc8sj8Aaked
	 ldOwmqnTF0tCHsXzJmxaiNML2CsAFy3LHp0pTN9/sizSPuVjc8DgZn5sz5BGjPUYtMSAA
	 4nKtcfAg+7ruvABW2ep4jk4tWhrIFAFEcvOqhon5oOeGGoLR80WFcAAWWEn1hyLuj+3VU
	 1Hn7xB7G2Xrf9T7OINzy3F720TsV3A62ha4H61zu7OmRd654k5L0aE8v1DEeZMR+6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342425;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
	b=3/F7xUDq2QqKhXfJdiFQ5/hpEE5WYkkaqXuEVtQzIyUQ+iINFWdJIzl5GpPJrLSaLSH2
	 htmrHsZhpd0QdyK2WGczqqy3j9F9hTbHdAacfmL2vyi0qXBW5uDXE2AO7POAPL9KtXTbN
	 /ZIjLnKNydDmXNvjN11ma17UZQFhl4UtFbQNYUr05OZ5zTng9W2Bprq09QjBCLbKssOzt
	 kdd3Q7pba7AoXyOqN1qeORUURrKoynuk5tx99GL0rgWOb4WLlpgQWwIudgHS+MBy7Enrf
	 z6ueoL/2jnRa7uj5Y8c2VONHyPSh1mBh4Si6EVAyPP7CuxCe5kErnxxo1zOB3BPPUTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="dJ9Yb/ua";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ALbL5bGu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CA4606A322
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dJ9Yb/ua;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ALbL5bGu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342423;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
	b=dJ9Yb/uag4L0taKE8ZEPFsCr0Oc70qWyF18q3I3YdfddMFEJlzcuvZr5AGvOIcNk/4MsJk
	WF8PJRV8TXVGpWeixXGSnAbLa0A3Z69r+PIvi8AoZKg9dlcKQiimZ8iv2qrI0vAm0/QHh+
	EsumowaehyafM/dn5gR7YyUPIh7td5Y=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-498-BoTWWOFKMK-WaeMJ3FBbtQ-1; Tue, 15 Dec 2026 13:47:01 +0000
X-MC-Unique: BoTWWOFKMK-WaeMJ3FBbtQ-1
X-Mimecast-MFC-AGG-ID: BoTWWOFKMK-WaeMJ3FBbtQ_1797342420
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554260764aso75390866b.2
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342420; x=1797947220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
        b=ALbL5bGuVcVu5lox67Y7EM0ytfxvnfKSs6NtXf94VAZz1WP73VZ1hEea2fRK8VILOF
         vwIxYB8gyXvrdkjsx1BQX1Jdkm1hqXckXI0fGDySMr9BbGWNSZfnDUGlBwhftgNw8ZUt
         yXO6fd4RZdDJXU1aEW9cQgX8hiB3gVLWFTEHEKr9wyjcK1ITJnqQxyH2+GN5Z3s/x3x+
         UMjQESmn0hTjP5IhZQjfH0X+B4EULs1fuWHVJKPbUOHVGswJhs9y+tiUeMjblNBaYjds
         N89CzNkO9hG77pADCjp+BoBs5cHCvGT4qYeonNggfLKa7snZo00E6HDgdaHwdJqhbpTk
         tfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342420; x=1797947220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
        b=WQWQvwLNNn/2XqZbEKylM5kv+ceDdkeFLzaBn0+GH8Fws24ci7/7kLD9NdEEOYWmCH
         KjyDhmDMI9bcVXQjKfzFeDikHMd1MIqaY4gb/Dqr9pnAq/LgA/EGYnxBlOEaZXkpHUlY
         mT/2nThw3GZc7w8CpNBcLDex8cfH10x1pL1c74KHmK54IizgQ0/uZGYFlEsFkM5XH89m
         butcNUCvlx3sP7fzupNXpdLZTaddDu19PtMaK0WQFZf5d1TfkaeYpnsU3gKharRVyqre
         HfoYic/9r0LVhbumC/dmO9wZaspkSKsG+gc51P/n9UV3nLSTZujYc/yj2GTSPeJrClEr
         Dz8g==
X-Forwarded-Encrypted: i=1; AL+hErFw4u42xEJqjJVLl2TjlX8cL8R5K4awA8v2SqOja+TnytmujG/f7vCLESanomcLdpp2h607VArmDXaz@vger.kernel.org
X-Gm-Message-State: AB4q+uEaI1t+CYNSMOBsT5UBS9oKH8RNPdBTQ1XlheE+hadURC7wjqLd
	hhd7xEnMymvLjJI/3z0n2nmp8dmvMjY+3sDCegROFJbUAlRs3T1xESoAEJ5/tK5AhiZJtkSW1wV
	i5H4OtvfUslIcR+zEKQjX8drYgnzMsohrKHGbuMqWO6Ma6/Q5qOGB5PwAkaOY1vI=
X-Gm-Gg: AZFdTZcLlhc6vX23X/62SIP6oDPBZ8VZAHP6Guapu/pWWUd6Zxs4g/GfOoDXFDjTns7
	VdhMuGPyrXV7ilvRumGaeieu1RSPJiPV+DQBj9FuTqBjXnR6yNKbJhCD8s19ZZcCnoLjdgHsSW9
	/0KhvXd9Ko4DDlVBqfjTTJ43DswFQKvo7fQiTHIPwJ2AJcfK+dvthc9dYyVzSJkbmdDBeaVFWTd
	yQEwvUbRT8KRVqOe8tt5Xpa7HNGWa3NTTnKKTCKhyij4ssuqr2FbWnBqHgvwQGZF5DrF5nJ/jdd
	lD5vfz5O6I1r6a4EVmCfUr7Zl4JvOGwSeutXbJLDBRE4+LxdHxtVHmgNdBP+pb2yNCsyRBKMlBP
	2UuAsCyiQrZ909JatwC42PZx9EPN8xHqxq32l2mV+6An2VvAMplAOZG+gmdTlDz/9OloP29meE9
	wupbUX2/DMMyl6OBSqwVTTB4ypRTzZCDbbByEErblN8IdxFYmCPsZhNioNFimNgsGId0wWGMUnd
	9mtbAjIvHLBNG138ZwjAvfP/n4CmfKNVAWRa9T8OL7kp9yzinP7
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr685854066b.28.1797342420037;
        Tue, 15 Dec 2026 05:47:00 -0800 (PST)
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr685851366b.28.1797342419590;
        Tue, 15 Dec 2026 05:46:59 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892c4csm63126266b.60.2026.12.15.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:46:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Milind Changire <mchangir@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] libceph: fail a sparse read whose receive buffer is too small
Date: Tue, 15 Dec 2026 13:46:58 +0000
Message-Id: <20261215134658.3659214-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212-libceph-sparse-read-len-v1-1-cf65de98051a@clyso.com>
References: <20261212-libceph-sparse-read-len-v1-1-cf65de98051a@clyso.com>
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

Checking each op separately makes sense. For example, ceph_sync_write()
can preload both ends of an encrypted write in one request. Each sparse
read has its own block-sized buffer, so both pass the check.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
