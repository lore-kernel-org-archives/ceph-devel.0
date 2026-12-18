Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615772;
	b=siyTiXkF/OWuZDUBm+y0+fID6VTWsBoSoxr1Gor5txzlrjRG8GaB7tPfMM3lBc6/aHEp
	 kvajjnKGWzxYTvjS05lcsv33OnrRBIq8JPc+/GgFfhn8aiWhFDu36zCPG4wYlMZ+pwtTz
	 Cd2iJS8dGj7ua9akOGBGoSReBp7OiA8wATMuqZADJta5vFvguX1Q6Y1gz2acvfEQD76f0
	 GQ26ApeF6jF0SfQhAmwne00NC8KmecYIVsIdFdw9DlQKeyKPZSYXrWXLIZRj54gq99Mfh
	 AlZJv8iP2AsWlXsnKrGIqCmJBC7l+Psefcow0WrtxrafKsEQsN4ui54/pecPERRWmbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615772;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=fswyk+2hDctZLI8HprTPhDFveJnfIaoxBp2d8Ijg03zuH0gIdvKZMYv6nb6vsVwO0lqd
	 5sv/Coi0WBzmwFV4cUk4v4Kh3RHzLcLbtB/8Aqgu4DY0SbOhgHxEWflOUCHil7nxvVTck
	 4HDLbnw2+UM4uVfbW9WXhmgbTB8vidP+WboK2hi7JP8hBAswpWgqtanvVxpUlgCd+bpqp
	 XtEsAEFV/QQw+yjXd88i+zQxFIEEx6XrgXc440tL0QOLxdgE+Ea4DHcJiyVrsXZoegwv8
	 JRN+cWA3wsfc9R1nciamrFMU1I1MW4gzqQhCkHXtjvylJfMIg9krR0K3RuDQocCEbiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="NFoxwhF/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m8jCwe6m;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DE0606A339
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DE0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NFoxwhF/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m8jCwe6m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797615770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=NFoxwhF/WXeySUb1adrebn6Nkfwik+ea3pr01/3DYVg3eeyqYsQ9p28ql4ZXfeVBhE4Tkv
	1mpMS4xBdYD5viiy3toQV2zA+971OmyxVkeO/6RQ97bWX0+RNHrmGLH+XAsw9mm8H2Dx48
	enB/gaEkt/v32VQtHp/wnB7ti4aS0Es=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-228-3s85k5-QNYG5VL5drxq7NQ-1; Fri, 18 Dec 2026 17:42:48 +0000
X-MC-Unique: 3s85k5-QNYG5VL5drxq7NQ-1
X-Mimecast-MFC-AGG-ID: 3s85k5-QNYG5VL5drxq7NQ_1797615767
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c56be92aaabso92157666b.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797615767; x=1798220567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=m8jCwe6mSNBQ648y1FPG19hOebVV4IECcX0vhMxx98aQCMSRbtJ4vuuBcgD47TZ2rD
         5ZqZpkLezRYYWXA0AWKyQXEnTLnjxnRowjBuZlBXT6XMXAIWjySHX3MWEHjodxjWHU1o
         OqKbB8HBpWHiTipeWoP3ytMN+uuqCEBaySgw4fs0nvJeY73Xs4a0BKQCOUgC9lpf3sMo
         7NCRCBtm0pQ4Er+MRn2+Q3CgTRZrvEBbOOOb3aZa9lwNUbZ3o5S33aYbMCegFvO/I6d2
         mClW9z50CLkc3mMAQXKsK2PEbGQ3/1zkYT2O9/O+Lim4G/2uZ+r3HDHszHO9hYEaHT4X
         ZZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615767; x=1798220567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=lGWnTOnY8y6csNgkOrHgtIkL5QaP/gQYEZ1xM4TmQvZFEyXRiKBgiZjs5KcEMjiIpD
         zl75UBDLYW0UxnvDsmMZ26bxlduy+a+x8QbBZdAdzpw5C0cNWon6AmnB6ahg4OurTe02
         NIMAkTdELK+h6CMxGT9tMDp1e2LACWw7SaBGwaQokjp9kPhdVOjPXgkXCCMH3QYcO2e5
         XjwdWqXPYjIQxUnSp1gPyr6OFJJKQpJAPD47R5sZuKT7tR7Bm5Mx00TvCKooevsQA2oa
         KvUhMHDhWLz1HJoVo01VkhBmYEuqoqKFgMf/7zwp01Btnmlp1oKjGOtyjTA4TjEA75wG
         6oig==
X-Forwarded-Encrypted: i=1; AL+hErGI2JgSbqUM3hnI2Cn9CLay/0FHuAZTp/0s1gnmsl5akZhVt8cOoX0Yu5Br4VwuOgUmSuCdhqiKHQNY@vger.kernel.org
X-Gm-Message-State: AB4q+uEzx605p78HSAJajc6D+++26x6Sry0jfSn0vUaX0OtclCX7dZ6c
	E67bN3nq0WM/SYkpBbim0OwlNrA5aie8RBEY7AWwFSdxtCaHLxaUhWJxDLHYfE8pAWpo40hSb7q
	bqACvfGhzBCx6v3fPYk5gZLMxILDXZEgDQUylqN4oaCPWycvKcQ1JW5ULKEcaQ8I=
X-Gm-Gg: AZFdTZdoYFA7fBq9RDcccqMLEQiIwzT+3Xn/ODn7FReTL3WGfbxz1bOxHu2Sw/qub7G
	TtYCXhj180r3FfDEl8x2uG8VYJmxmDBIS7MYxjIf3XHD/yYwUixrkJ2AeztY5OM192JorcNLP17
	zJ4A0BA372zx3XUNEDj3mt7gfd3XND1xLUipTuySVG/ab6zW3MD5F/U0bI1TYidTsTXxwGM8j0Z
	Vp5F/wZZ00d/xl470VgVvPQpy/j6Uy//bUE/ZU8OrcWxmc5i6m0xTtwD4ERQeg2fHK1+0HtdY6r
	xTZ021onSVHpTqzpFN9Q7l14wsIaYBV4j05OzEfRExDFVBdGtaD32e3HEJ+CEiOTFVXC9lDq79o
	ynIhJGyMrC4K+NZworfW/ePJHoArZAZbSNdIBDl4h31ZRmdIEemFpNxyBb5AIHvVVBls7dFk7+N
	LGRZjpzX2d63gQ24axAW2Gd5AE0Ac0QCaLtxzvxZOZ5Qx6u0bPksOdRrj4KIbq2Opq50Q6eawz7
	UjjkHDOIseuUDPmJ1bF91KXEonZQ6QgLye5efqI+T68nkzvBunaVoCNM9QZfQo=
X-Received: by 2002:a17:907:d27:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c56a3782577mr465340166b.35.1797615767326;
        Fri, 18 Dec 2026 09:42:47 -0800 (PST)
X-Received: by 2002:a17:907:d27:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c56a3782577mr465338966b.35.1797615766968;
        Fri, 18 Dec 2026 09:42:46 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm149257666b.58.2026.12.18.09.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:42:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	netfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: continue a retried netfs read from where it stopped
Date: Fri, 18 Dec 2026 17:42:44 +0000
Message-Id: <20261218174244.4044342-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-ceph-netfs-retry-transferred-v1-1-d254a4a71bbc@clyso.com>
References: <20261214-ceph-netfs-retry-transferred-v1-1-d254a4a71bbc@clyso.com>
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

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
