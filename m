Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808695;
	b=iFBAEKVsb4zVS8HlEz4pyLhexotmRPxsUym83+9fhS0X4nnkOlCdEPXaO/hfkaqCvhvN
	 tUJww408bqqHZOgysxLIiy+lZlmOxiG/LWCyY/LgxRt+6DIIRWWjuDKK0DpmvPiyia19P
	 iggxia+6Ca5H2lkHNdA4WSxtTN1r9tU1vhi6sE5gnnUWUONNpL2LlqYOvXS9ZbcoBG3n3
	 YJop2r+mR9tmA8nU1F6F69Y15x1CMJZPzENEweZ1ESFCeusHUzTIoEgvbCylnTn0BuzhI
	 iX+AWB8883YnfJmHswHAwXmquuGA7/UeOWJuUAIGFlXCo5Qwz+z50yZkvSveeJP+SqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808695;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
	b=PKs15GKr+TPLNQlufjDZyCol0Bc2fUA00qMJMoFXiF2HeL31h0us1h12MllBwfJzJzlw
	 Pk18yd8ASWwRAycIWkwXOnao/NnnRpFFAkz5p9O8RSJYai4OjNtjSQzx2bkhWVDArt+cm
	 ErR0AHR1J328lZ1X+NG3YiyJgbqh04UXwdIjHDFFJrw2HF0uPjnGSTC1MFCavRP2sH9Y8
	 Ivd31QMIEjeBy3iU33ykEEV7PzAlrWCAnXP8KrejMYfUQQZZGhwjn3bvLhkjzyldaV37N
	 Mt3bRsPfbQqfjvF3aa9/CcFttXxLNQSbuLKKoSzDy/9uJ1v1/3FpoY/sI6KLw6UDFkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NXBQHtVy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G2vstRAH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CD4606A31D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 09:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NXBQHtVy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G2vstRAH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808695;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
	b=NXBQHtVyO33Oz72n5ge/y9I7oK9pIb9QSXt9MwdDbs8HvZZDhYR9fsac7yTHj2Zv7se5Qn
	YZKuVAY+xj9YxXtI7gCOJmLXUfdX1LHdgFj9ILVTR4UwBgQCd1hYo4vrdq40vWfyQH1CV4
	OboN0MyZNF2SsZqA2cOkFW6evmsfGsI=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-uA_IyCgpPB-BWU9CtVaWUw-1; Wed, 9 Dec 2026 09:31:32 +0000
X-MC-Unique: uA_IyCgpPB-BWU9CtVaWUw-1
X-Mimecast-MFC-AGG-ID: uA_IyCgpPB-BWU9CtVaWUw_1796808692
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639e1so139703985a.2
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 01:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808692; x=1797413492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
        b=G2vstRAHPMEQ89zMNA5mF50vMWe0OPfio/0xlyuwhmLFMkubS/Ye5XfYxL7Id5wHkH
         PunUSOxeQr19w7zovLwrCl1m4iWsoC8ak4ArIVOkErmRgUZhlWNhoBHgUe8C80aAK7Pt
         EoCXBK91WUdv9fpXq6MDmg4VnCzZlqEY3eaiu1+mM7hv6Mc90pJspdhmF902f7vQ7KQR
         VbUZFg5fQdmPk9VzfZk7adaTsjlQvsYlQsrilHH0VHNdneEf6R2tn6Lvt0nJ6hEddxae
         ZjuNnaU3RGEtY+awh+v+S0u8dB3Rf08sBemE8WzvH9/V0xG6PM1GF49/n9f97acLdC+J
         Yarg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808692; x=1797413492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
        b=l2qH3IBe8K8WQeX+pGLW3nn/qb0sCbI3WuZCc80bHv+oulrKQSaM2ypGSYfh/fBIv2
         tVmAo8O2gOs2vd4RYzEDoR99ySCIvdwO3eK6ZFlCYrR2A9Z15BMUiV1CgleliidFMiDK
         6jx7Uabd2/f8TWP1nZ38SbgFWmd9JuH/s/eWJghOLNj1sMS+QKlqPAI4IgjpuJEIq/rq
         2GJb0+i/sco0ifAFPpgcrv2iV20dmLMGhhizISLCJaAo9wuCJ1PKhhOQhY85+5qrBgOX
         uI+jURjnss7K4cORbBZyXWNBr9txDSogIZe6ePVFQ95kSHSu47qjJXhfz4Lv37usRHvH
         2Dsw==
X-Forwarded-Encrypted: i=1; AL+hErEV33MhsdzuW28FfxF8oPc60Wj+mzxXHUrQup6DbPUYzlFqWwzaQQUnqQ0bNJAgFwd7dBL1Y7Ia1BZM@vger.kernel.org
X-Gm-Message-State: APuU4Z/SWtbEEjEEGyw/Muhe2dmQEtsHtoSLqeoUh4BxsnHVvbuGd9Y6
	r4F33CaHP5hSTK0oVoKljBzW/ET6xiIwQpcupQj3H0mYkGlcw1nhGpVlkXsQIg727xZXJ17BhJ4
	WZGKsNEBHlCVHbwmtQn8HL+eUuosKNSp2X/voGvlxYC4VaX2v7OuE9vAMDoKID8Y=
X-Gm-Gg: AZFdTZe4S3n9RA+OJQszw4fqZBHn8pFmsPtNvTr6YVTWPP+3W+nw8sHex9m0ukd0L+r
	Hv8qNGtl3xWrRmk9uiSeKB8WimlFa8UzT9d3gXcuaDbul3vWMWj1GbW4yLmtylW+33q3APhZz2X
	8YDFET6UNhDaG/FkD/ufjT/rJRoXO0qfyZnvWFAcvaxoGfu1x7Wh0rrFu1iEnCHfP9WHUU5s8kF
	RxrgI7mYZ+JHTpDWPoMKA0itITXGUK8fEBZniY/YjamP+c9WLXGNiVJcMkPwUkxDciJCfha0v7r
	zESh/t+itkOsNWfwUokI+iotdG44Yplrp+PlmxK7t4pmLAN8QLhOzouiL8gE5XS+sXrB1ExX8K+
	kw56muUewJ9OyxgE6MSOHrADEwMLayeLwnpQSokO7YI8Zhhj5AtHYXGDauiBMvXYcY46IWiDJJX
	6qD9wn5ZxHmqpndo0SZC3xIlQVigzPKZ0EqUOutnzXdbzwkJAjCJrD4rl8+fiNHUHMLfG7TY7tm
	S6aTVSbORBJlhy+wwhSs2udbe+Kqny66ag2OxgSb3wtFQTOctIO
X-Received: by 2002:a05:620a:801b:b0:949:8b84:289c with SMTP id af79cd13be357-94ac2f84a54mr343019285a.81.1796808691771;
        Wed, 09 Dec 2026 01:31:31 -0800 (PST)
X-Received: by 2002:a05:620a:801b:b0:949:8b84:289c with SMTP id af79cd13be357-94ac2f84a54mr343016785a.81.1796808691338;
        Wed, 09 Dec 2026 01:31:31 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac447e60dsm134641485a.41.2026.12.09.01.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:31:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ceph: only check the caps of a clean file early after its last close
Date: Wed,  9 Dec 2026 09:31:28 +0000
Message-Id: <20261209093128.2581184-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203-ceph-cap-idle-release-clean-only-v2-1-19cb641fb484@clyso.com>
References: <20261203-ceph-cap-idle-release-clean-only-v2-1-19cb641fb484@clyso.com>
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

From the code, this can still extend the MIX window when data is dirty
at the idle deadline. With two writers in MIX, one can dirty a folio
through a non-lazy MAP_SHARED mapping while holding Fw but no Fb, then
unmap and close. The existing idle check can return its unused Fw before
writeback completes; skipping the check can keep the MDS in MIX until
that writeback completes.

During the extra interval, another client can dirty a mapped folio
without Fb, and a third client can write disjoint bytes to the same
folio and complete an fsync. The mapped client's later whole-folio
writeback can overwrite that completed write. The underlying mmap issue
predates this patch, but skipping the check can extend its exposure.

Please retain the early cap check for dirty files until this additional
exposure is addressed.

Thanks,
Alex
