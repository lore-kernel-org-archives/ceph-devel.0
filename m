Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906900;
	b=qo01UtntTqfhtd7HyqwRic4V5xtFLw/ymqOLdLfxUToZbt9X0XqnKx6jTSxEvsdTNksD
	 Els1U292itd5wGKKD9gS/W1XBgj+TSYgMgNX3hrdVMuLbb/aV3uj2iiDbjrjtXS9IibtO
	 4YxV+FVySFWJIEgVpkPc+xYi/Uuvq+r08hgZaYVDc4ALfQZeIxAleXFEHPNOKp9W493Kk
	 OGXQYqx6vHebRV9nkJ/ZY2a43R25VY8R8ACsqbxKvQ9canZL2LidxkiQf7AmWGm9cZFo0
	 ygnQ+Cdn8T3djC8VRh0Kaw0UJM1cOxtD3xgo0Mp59S+ISiizV3bPi/O8RaUMzTk2WwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906900;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=fYyQT5i10nPkEyursKo0jZTwGf6KdQtlkaww47NQM8aXPBcIFYK0A7zUUElNk+aAjgzj
	 STFsPYu0VrTIjrIfkJ4SSFLyRbS4YK+q4QsbHyKadE2wMHEiQzcyLNedy99hB3JGWRroV
	 SU2qjZ4v0cgEgxht0pEEU8UwkmyN2q8IbD82JuwE9LjpSbsgered8WMnX+w1FqEjGJuEb
	 Od3j67ncnEuHh9CUqJG2ApR+Ez8fDPS3JLpYGdgNOSUminU78bplsQrLG/uIQRVPDxi+A
	 B6snAioqnnXwrHRYD/QDxqnIgskNXJbu+HJLCku9Lc4/Ir98+SOPy8SQw1ltghGcc3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z0hZbaVb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JmFNQ5N5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFD5606A327
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 12:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFD5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z0hZbaVb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JmFNQ5N5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=Z0hZbaVbAGi39E+9y5y+qatuO43L6et1eMfk9cdwpkY45CB1RndzEC/M3icHXqWwxDHPKE
	YImqtvc+D1lgNH5eygb5wTxG/TCwsQCLk/Lp/y5MWyozyGXEU+H47pV+iQPTioz3BVjX9r
	vuVc7a5bgCpYxApSOYce51os7gEGNA0=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-21-XeEKsognP1K46T7GqdtjPw-1; Thu, 10 Dec 2026 12:48:17 +0000
X-MC-Unique: XeEKsognP1K46T7GqdtjPw-1
X-Mimecast-MFC-AGG-ID: XeEKsognP1K46T7GqdtjPw_1796906897
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a92c98adcso184200685a.1
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796906897; x=1797511697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=JmFNQ5N5582q/0QE34bKdRmalsBshkN11Q93CyltIVQ/HWvsmJnku8o+XuadueNHE+
         lEk5e1ohdB+/AHnI7ltajkIRtd3S1vyEZN/pxCyqhi4+9ZNoFCS4BUQD1XAIE5C5vJZC
         o8gjsG5Xc5owQ4ac24kXj0Z+ADVb0uHg6seId2osGm7YAzTWfIUgh7ZDEJzhOqpM6Bzx
         GaOsrQtYh8paRxb+Z+1llsWViiQlS6B9FPpdSGU3JqIVyRYJqxzvwpZpUWa+DS80sE+K
         6PcRzbedr2KIt/7oPDx9yINJlTv4BEECNscS5069vzW7lOMnn6KzH/2Te6eQ7V6Yq4J8
         vaYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906897; x=1797511697;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=nFqxmH4lKzE94mE77OSWzjWZJXRbhSSOJ30doYeT7BmKUFqkJ5Aiwqn07Cw26ZSaTj
         QvpF2P1FVkxaLfwTtcctjhlqsVT2txjzXebRySFVmK00aC2aYV/3zQb9IEQXUxFyM7Gc
         Gnnar38dG95kZ3t1g1LdohKvYtt03e0SliylXvfc2fubY1WI/gk9IIsnXQyaR1SowzAo
         oYKKv/TVvYl+tqYbn33xu9640FLq5EUsQib3hoZrgMNdamRgNHqrX+rLrtWI+fwc8Hrt
         lrTlnE3BJcoQj73rq6nJ7eHANcY6Tc4SePDYa4E+Wi9g7MbwhKJzGjNfSg00so+3pdK4
         pDzg==
X-Forwarded-Encrypted: i=1; AL+hErF9+cBbiNbO08xaQZcsp8+DyWzGCexCvj+XCgXCn3S02kVOTPKtnDf4La2YoAilhj6rThczEQGOK+KU@vger.kernel.org
X-Gm-Message-State: APuU4Z9jbINuDsyC075ZHdvnU3ErPa6vGFD6L1hnpwd4VhWj6R3CJPmA
	1sjwPTclcaeyBBnZ1zSeA9BWYlnT6PYht9XbG7HBQ2VgXkXIeqZVqvJdCKAEChwO65LM3zKnTBy
	l/KB2hJ8nk/CYreMO8dpl3LaZUanfNiagapILQADAQ9qMmJ/+3ZU0Dj5vdJJe6DQ=
X-Gm-Gg: AZFdTZeeYSzxLhdMqRdxuJMHkOBfLrpiEkQY+1osV/52P3tb19/Cx4abqkRHT/h8+RJ
	I+13cYlLxIIKDnY5XVJ6ugZHsB9RYS5PfRqhWss3SbmZZTVmHCBSzVeJb/rH/RHKx7bPLizh7li
	b9yhuj4wC1BuJ+0gJJo8HNFEsFUunevquVe/LnWQNMa12wkqhmtJNV0eTMRZNQriXHGvQRYGFW6
	sgwNOqX0rOJKc3CQ2PadnqkASEsrsl6rpuQsx/Qrt27v0OIAz79MtbxVwdseIFQFovjed5i+C0r
	2oeGi4te6CSukt1BYpHI0BgqKpFbRRNj8KrDGHbFmegxGC7gN5BJhUa4ueV9spLiwp20mmgaLvi
	n1cFn/+/OLqdAivM9eJyOq5C2//wyZ9jEVZPnEz1cHasb4PtUBSZrTKBXo0Rn8FOYG3RCuEDNAw
	bRmGFlpmFx1mAN12rxKqXWV+44Xpe0nY/0jtiMVdJa8iE85JZxRl6yqWEtBVKRy3+NbMntDrzsg
	MxcBuHOZwRs7slz9Jfduye9jR5J6qFFpNNeSUvoFIXnzaoglGgl
X-Received: by 2002:a05:620a:17aa:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94ad2e00f6cmr372104585a.24.1796906897145;
        Thu, 10 Dec 2026 04:48:17 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94ad2e00f6cmr372099285a.24.1796906896279;
        Thu, 10 Dec 2026 04:48:16 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebecesm430320185a.13.2026.12.10.04.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:48:15 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: validate xattr blob presence in cap messages
Date: Thu, 10 Dec 2026 12:48:13 +0000
Message-Id: <20261210124813.3095801-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210044940.20-1-shxzhaosr@163.com>
References: <20261210044940.20-1-shxzhaosr@163.com>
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

Acked-by: Alex Markuze <amarkuze@redhat.com>
