Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341658;
	b=yXdUJ18uqy7iKeIQYBrAwXRi4NWsQ2SLoIuYzsYuZ1X9ZvUKkXoMCEkLkDYHR1By/pg6
	 KYnuqP9zcyJSTMxUVA8H+plHFrJJMGG0WRSL3/jiroSMpDNaAdvasp3xHXiXWdZKtdvAe
	 I5xeuxFhrNUk2jlW+eTewxOory1PCxg6cvfPRH4y+8iJIsGD9siMZnCmrpZFRCddrAtp5
	 99vcRRynfYCDd9DNtSIEeAEjLsmsgvCgkYYQBZQwxb11pUC+NWnP4KocZXi50QXM9cVHm
	 djMQBmL+3LJmqyvmgJi04tCn38NdW9MXIt0/pIGno8qZ73IN9pr54jSaJqBDTeKqYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341658;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
	b=JiS2peWaiOiL7868SQebZIPQrj1xZlCxX7fj4rf+TkfLaOx6f1pJUfv3SADM63WKP6i5
	 V9A0KEyiFgbZdvJKgA8avzNGArSJEUeEtJ4lBRfFJwpHBWdp+HPb+O5C7ZGf7eKLGsPia
	 A4ezdTWr2R8Y9yLinlJpMw4ddevIckbVt5g5t5YDk7JKx2OGr/aObhyqu5f4VxWZMMvUz
	 1yL7VyRImbT+4sQDwCql+UHCNzcm+P6fkW+wzgUzEiTTuDOuUdbQZ/KQLPYOxEL4MMQNq
	 Mq46JeWu40bqsOKazeX3OTgarlxoMFDRpuzFwwGOSntO+3rI4zDNqweg3QR8XLAKVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAa+vn2r;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=blfCNus1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46AE606A31D
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hAa+vn2r;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=blfCNus1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
	b=hAa+vn2rKzqnij2NaCm0d0fnxlB+0vgpCgyyO3Tmusephczj0uGMOfB42pzaeAopcLi/1a
	ovogaPaZtxZ3kaRxRb0EV/msbRSWtXxieKrX1+4Xu/hcsA8+TSt6d72F6hptY1bPx5OBxU
	UGtS8vKjZwhgj8Iam/v43O9rowpJKqg=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-522-2A0FS-PsNSiants3MwwerA-1; Tue, 15 Dec 2026 13:34:14 +0000
X-MC-Unique: 2A0FS-PsNSiants3MwwerA-1
X-Mimecast-MFC-AGG-ID: 2A0FS-PsNSiants3MwwerA_1797341654
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495dd0f07eso177735385a.0
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341654; x=1797946454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
        b=blfCNus1GVgFTVUBZlX8PhUSLJjd4qL8c6zRlQQxMZIBwBGC9zOnenFBRrXhR2Qi3N
         JlEK4g/PqYK2F7Sct/jd1EFi+5AP3cWpv6phiBZnimyM/0o6NgC8RXk4ReJJ586pQWQZ
         DbhuACpC8ftRoF5NKXY3nc1x1FGrLNVwIhzGQoPA63QdVz5xMpY/1asr+5jKV7sGLJ+M
         Y4M+S46pIlffvC4WpuePK01a/z+Z37sd9gwPZw3p/3lfoy+nAGc7Oki9dLVcMD6zpfn+
         2gwNgVhwSVG/v5x2Pfk354yv63z7vJEtwDskrY6Q/w8KiINgHxPQqcAqwWtrWBxylWN2
         Wg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341654; x=1797946454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8k2zgr00R6qFqEsXU5IBPRK3dVvRvbb3jwfqxFer67w=;
        b=dyGPSu0f9TMQy3OEqrgfn6BXwDmqiosE4L4E377SpQG3e7/wEPMRC5u5b9SxKLjKBL
         BVfBhWUHfws3KpnHCJR6dtWD0ZjadkFgybX0dC8gvIFTErTG/CDVUGJardhqregzmSfU
         f3v5kAnhcCuwJE/xkvnh5YjWiMnLf71TAIBf3Kpu0PkKSfQ3UGnpAHYxE7qIu7+5liSh
         5prRMeZdELCt2dlEbdq0ulWn+Z0ghAfLK0lNihkIjkJ1VER3hP886XgIwPnb+Bp6tZr4
         /qhgxQpNVvZoxkb9Zv2LZjC87qcZg/d+w9fuLH2SjxUwpBGdLRcBM7Dh2IttVLJYtqcD
         4FRw==
X-Forwarded-Encrypted: i=1; AL+hErHey1lvGVhL+QOaDRqcLy+vbYfOeiUJRPwPuUJe+SzyRvENzaTKd+oOVdZ0JaobsnBeXEkS+05gHjVr@vger.kernel.org
X-Gm-Message-State: AB4q+uHczkWCjwmHSrHjrPxUiFUTRGWzIyVe25IbBB2/7//5E1mqdZ/8
	q5cNXag2hD5ZSpjRv7NZ7yt1yb5n9NSHgKpOyUFeOhQ65ZtQjn3G3W6T9CjoP2ejI20MavEPo7t
	XVRQIrP4HVhhIA/4T2WxOKhLg/rn/HJzmJMs5Ec0gZWnJXMKDSbUcWVjv0OZPcqY=
X-Gm-Gg: AZFdTZfwzhylgX3MMrTH8KvtyV0LvA1wz0I7P7G2ULfHcErR8EDfyHe+21cN9vXexLu
	xYWRoW+TFiPUS/YPmrZggJ8x3o+LCUFOricJSlFqe2jJK8bCZOtYttAWu4bG92IghmZKe8zTs1J
	djs9yN4F6VhnoMc5QoRJH8RumYE3nU3b6UlpkHMLCAXgHWpH+KtbO84tNeoFW1KVNOasXKGlgyA
	9hXb0SlUmtvYjoYc7mQ4Sd6aM4wr2fm+Y9QjQ8RQETrD9kiOakGK3eun4lkZxUrLO1Tkf31bbpI
	ZHNyXcfLSz9eryd9Gcb0OP8nia0mTahQCslsbyVZhI2wnHaQoJO/c880ytbT0hvTTk4zfrI0IiX
	BFJT7qJVbJiGd7Tp5cQ6vVV34LrMNZ4abbNmPkV0+f586/ISOyENewC7EPNpjD02+2qlJrQ+9FG
	DcqJ6E9iF1+BBPmeyL8+hLVhXU+WijsxV5udW70kw6uE11uT6AWu4k2lD+Yf9Aq3e6dGXkmTZc1
	riLfisxZzaYCJQ9g3HOUCavIx7hh9V4eR4KTWD6Mh9fUdjC5jF4
X-Received: by 2002:a05:620a:4626:b0:939:f49c:1b30 with SMTP id af79cd13be357-94b002d331fmr1827590385a.13.1797341654249;
        Tue, 15 Dec 2026 05:34:14 -0800 (PST)
X-Received: by 2002:a05:620a:4626:b0:939:f49c:1b30 with SMTP id af79cd13be357-94b002d331fmr1827585685a.13.1797341653862;
        Tue, 15 Dec 2026 05:34:13 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2b4d698sm120074585a.0.2026.12.15.05.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:13 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before skipping them
Date: Tue, 15 Dec 2026 13:34:08 +0000
Message-Id: <20261215133408.3654392-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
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

Hi James,

Thanks for addressing my concern from v2. When the lists don't fit in
a non-split message, setting p to e makes ceph_update_snap_trace()
reject the trace, so the client still fences I/O and closes the MDS
sessions.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Alex
