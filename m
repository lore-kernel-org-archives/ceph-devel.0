Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261052;
	b=4ZL3e2HfHl3Abhm4gvnMGSQEETFjsvCcO015QoT9a9gcZpYT3mr+rbZXTT/Xqp3TSJXf
	 tbFnIqcea2T2G3FHT5qWzuEgTducmeLxIJXTcOAgygyTdWBnFrKuDXWhJi4PAyaNtpPIE
	 4YSV5/3Oa3KhAbUrYGGTDGEHvEJ3+A5BYxtZ3yc9YBO3aZpV/3PEOVMRpVe9vBAfXFPwz
	 qQhHmJ89Gn4sTq9Wo8KP66uXxNUnIVHCWCffrwqO9vPyOM5dsU5qiocvMwpSR9ogBWJ5p
	 NWG03TNiIFfA4VjC9oA30rE2PFjNuz/mrnVciOHKwH3Hmo4SDVvQgvN1VobXwinqZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261052;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uvb+hOm9suJZ9w2rWuqIuAL7tlicnsv+omKg/EqAEsQ=;
	b=EkR4wOJ/AK5sFHarGBpqIIaPnIMI6cguEeMm/lTRcjV6tJGYG4mJ1sPp0kj0iYgP4LtH
	 X0LgxMNSaVeSIhNHb7jaadY1zpRkIobL+Ld1RElJG9DmOfOwro1GYQyggfyf2TYQSrM13
	 KPpULujhHJf2Gkgyy3EybrY9FCkMNDF04u5Ra/pjVslb5VpRC+NOisZSr2sZtxh6gJvZI
	 np/3VKZQ7FekI3cNuEZ3dydogAmlVq1hk+xujVw1I1dxLg6w4oEIXh+nxc1W9KruABlH3
	 +RrqQgCTiK6wk/sF5ZB4pxpuwJyw8ZeHChrIS8z2AMOW51tv8H/hj7ENsSx73yCKslg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="J9/p247J";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h3FA4MWW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6A5606A32E
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 15:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6A5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J9/p247J;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h3FA4MWW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uvb+hOm9suJZ9w2rWuqIuAL7tlicnsv+omKg/EqAEsQ=;
	b=J9/p247J5Hzi64GBL6Qf67FI2a5DWnbb2Ne2aevx+h/KPBL34LfumQ6M1f9G4suetOdM5S
	AATvf61KcPw4CNCizV1hoHRSI3/WWpofANOrhUBBuvdV7BWTrOsDrzlVHWC3/CfBird84j
	ojMLlbwMqJoCeyw2v0iDFtvmeWVif/0=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70--nmKDJAGMs2YoYSU3Xzdww-1; Mon, 14 Dec 2026 15:10:48 +0000
X-MC-Unique: -nmKDJAGMs2YoYSU3Xzdww-1
X-Mimecast-MFC-AGG-ID: -nmKDJAGMs2YoYSU3Xzdww_1797261048
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso67145666d6.0
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261048; x=1797865848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uvb+hOm9suJZ9w2rWuqIuAL7tlicnsv+omKg/EqAEsQ=;
        b=h3FA4MWWItg5mqcad8vQ9GK/WW6EVi4zTNPF9nyPI+1sHtsjZZUIcA62fcM6V+cJPx
         UxiQNqO+X/fiEhZoE0OfCUPqnm0noX5LxiuwPwCZtq2A7Ah0aSJEluB+0h85qCQFVVZx
         N4zec6e7FCxGovJffmeXUQDZV6UNg2iKwyErycqeIxSY0ZMw0T7BT1ogh7DBF0wG3YDg
         Vy67P/xu+gyWmThPllX3qSpjSeIuUExgQZYIu/h8ENYcdc4SbLTbAvbkT1mK/P0WqYEq
         ITTYoEdHjYDXDMY3h+i147n3WH+dYhq/2rFj6HehgKGBUvIsatkc8LQFbkMuG8/qKFRW
         qMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261048; x=1797865848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uvb+hOm9suJZ9w2rWuqIuAL7tlicnsv+omKg/EqAEsQ=;
        b=flI3mxVPcjGJabi/lmeo6pDl6maruq+WxYiVfy4tJ0manZyi+5ZRzWn6OkX70DTE6E
         0z88sWVH4VhPjZR04S96N2Zdwu3ydCDpYLR1PkVlA9Hl6qh83vBy4U5uRKlERs0tMHvi
         tIzyVXyUSbcVFdg/t23aF9vKgb2byoHtOldjEmGmhpgR8bWnGYvsbFA79vAkDYU/CGDE
         swzIKrgcJ2MSI1hOGBrxkTOPctN02BOG1et58mU+tQgBsPrBUp5dQmJOWRNeeKBZ+E55
         epS8W/y21jrZ62E6DInIXCf57p3hJ1wYMR2UZ6rT8aWjk1MstdN8+AXuaOSGUFW+XxrW
         LxvQ==
X-Forwarded-Encrypted: i=1; AL+hErGY0AURM3uOdB/CpzSg6Skg16vEJeFRJma46zph0oEQoPAX66GYoAMhD/h0atI0i+wz+NF97YFQINKZ@vger.kernel.org
X-Gm-Message-State: AB4q+uE9ZW7nbxhYX1AlImdhJTJfH3327cniUXSdAcYkFmRbAa8r5C6k
	LFdAtnD4eheC5pGKEnSpleehsklJICqIgD5dkri21bGCWkUlibdIy574og2DMjRf5UszhvVk3j3
	uO68Q8LYkiRjjxQSz4mroLeKe7DfHEt27nrfVjETndx75Lf6R0JFakvKsfZA2BQk=
X-Gm-Gg: AZFdTZcvA/cu4moFF28u5jjEN0MWel434j5QyKwjETtxpjD7mgfgarGueEeuP+ZY0UG
	VPphRuUor9ocFq0HRm93rWBDcZQIAQTlUbKwpVTjlrqu3sLHKo+HJ2gHTFM0gC7K//frImpRdm8
	NixHMjqWlZXnp+Rm20DAsVc307GbqJ/3fu8JBazyQuOi/h7YnuEKL1ai0xj5GXKkgkOzkpQhzGD
	2EckY+MoQJ2MThikibmp7RLfFHCH3X3mKvr9T5j9zSBdVoRmQDhEtm56BQdSngYSQGqm77h2kf3
	I2t1dt+tPtWLRFHhQVGFYpgboj5CgKfzDTNClIK4QWJ2kF46QjtVJPvXmoqYXNQHUPOlTU1rlmC
	Be5/H5pxIjCPv+pshzOPcYEUtsQxGWmowjg67WYrBcRdRYMJTiy41gcT/WQr+ek5u5BiNPY4+RB
	mv2RareWcJP8Hst6/cIqZA94RBKHCCVnFCjeYMKr/a4wNuTbDmfTu0BdKdAOrlCMlcakbRpoywb
	6nXD4kZ7o4p9xpTdeKSjdyuTnth25By1BV+32JJbSajLx7o0oCp
X-Received: by 2002:a05:6214:8512:20b0:924:1777:96eb with SMTP id 6a1803df08f44-924177798dbmr24812166d6.36.1797261047884;
        Mon, 14 Dec 2026 07:10:47 -0800 (PST)
X-Received: by 2002:a05:6214:8512:20b0:924:1777:96eb with SMTP id 6a1803df08f44-924177798dbmr24811636d6.36.1797261047271;
        Mon, 14 Dec 2026 07:10:47 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407b749c8sm37482506d6.15.2026.12.14.07.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:10:46 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH v2] libceph: validate auth protocol before teardown and guard ac->ops
Date: Mon, 14 Dec 2026 15:10:44 +0000
Message-Id: <20261214151044.3511328-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208111455.1702648-1-zong.carry@gmail.com>
References: <20261208111455.1702648-1-zong.carry@gmail.com>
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

Hi Zong,

Checking the protocol before tearing down the handler preserves the
cephx tickets needed to reclaim the global ID.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
