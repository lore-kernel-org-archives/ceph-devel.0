Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810386;
	b=QpDndPXvzJLCTnZ3W4/nhwoQ+D/nxoO+t7TTS+dH15LA4ORm2NORLTjhKyKqzoig5kSa
	 WKj8NSpAxJ7QCbXtJMfW0fyOG1/SiPiSjXxy4AtqrQMMwT/H/XPXoJdpK3vzcNL+T5wOl
	 Wywz97PrgLsbPWGXiTczDSNzbOE7pXToJE1UL+P8MqGkKKiM5rb61ZxzeGfgjqgtzDs1F
	 xViiqdTHqA5ffNT6zbaWgsNRGrGi/HpiOYsppVh/vrAFhk90XfZV1V5xia/aNzVsA/EP4
	 xCz8vKkVvxHjIOfX89IEG2ThqrdGVYHlDGR6AcTNjrl7LVpxGWsWSyYMxcKF0ZLN0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810386;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
	b=NkFkyXm+CHw0bHsl+wP3cIuPmrd9kmu+VM7BeET9SEh2uy+jzxcxL/XRceWQELQxW6ME
	 fxDhDIyLbF+C+LZELAo6buHXUqPh1YbD9w8l3DbG/akkARE9yIW17n2E/YWf2RMnU1Uc0
	 UYQWbdDi2T107lDKD1IYIdGEjI8JlWsH9ul89VxqJhPpVOMAO2/HO6B9cJuY8LZkIWU9/
	 /bBVlEyqY+88ZH0zu5lvny8WtHsmkVki8r6xxXGxKGFpwyI91FgPN21Pt9AeYba3X5IG5
	 LdcwO5qjJFlz1IDeEl6eXE0rdOCRDDXJG1514vL00JZeUv6pArX3StpXlLW2rIdPhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Xbt/OsJP";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t860Ob+1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E093606A330
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 09:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E093606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xbt/OsJP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t860Ob+1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796810385;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
	b=Xbt/OsJPWgC6VDqg9l9GoGF24k3RTnsvzcbEyKwFj3mNJ6xIwA8wKopT1VfKsOfNtNgZ87
	uJ+yJJzWYvfSD0zYv2uForOjH7vwdGRfNlbrkOX0OpSMVAZxfcgGgzZECOPCwGIWU6m4mr
	aNWxnZr2dzvNQlHqLITYhK2fhNH+iAQ=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-562-t_1IVH_OMXe33U8e4wvuOg-1; Wed, 9 Dec 2026 09:59:43 +0000
X-MC-Unique: t_1IVH_OMXe33U8e4wvuOg-1
X-Mimecast-MFC-AGG-ID: t_1IVH_OMXe33U8e4wvuOg_1796810382
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5276e8e301so68925466b.3
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 01:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796810382; x=1797415182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
        b=t860Ob+1NWzQVy67LV9PqLVrr8ImlKQRKma5gSAVZwIrBcJb/dRFew3HaGv/J9Q+zP
         /UGFc+120VPmHsibDVqKN6mqwPJ4vOp2Bvy50CBD9j1dM+Ke/WzMAhdmcbCtGmUI5uM5
         3rWlRDf2L5SWPaglrIF4HuyHtNR5vXA0oY0Epi6mqfXtSZDJJfSJkek/EST4LGQ0mbkC
         fkXpFVZumm8b/CZosbCPkVhhlAFTz9VePKkOFAEpUJAqyjxsi5yo01QNe0hFrJ+PNoiZ
         jPxvzXFM9aGPOU8/hUH33IYqTMwhcQwfcPjto1CwTclVT/hT98XzEO2587rXf/IlzBmX
         z09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810382; x=1797415182;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
        b=Kzw1qZ5F18AoRKft75/PvXvUPCaaJpvnSGxwy1ndWXVY+s/tJtVTbLOscUe+N2bYdL
         xCFD38jexybBOv1IUf23YF5q4vle7zRfLJ4ae9FbRHC7giXEBBKASnnA9yzutSOSpnyk
         WXVCZTfcoia1K8e39HvyGd7DtDsd/jRe5HZcP5hyn4k4DkH7W5DkX5638TCvxSez8mWR
         wfozoSCUxMues6NPO3DZaQBpgRL89FXJdpe2FCAuNb+3tS8D4ddh5r3+RVKZcz6vNdfv
         kluyub7oCYwJy5IoEPb0i9iKZkdGbtgfEe2wEqjSj6lqRdnJQV1JF06Hw4liCp/s3+VP
         ZhVQ==
X-Forwarded-Encrypted: i=1; AL+hErFADUQ6Pz2FnVjo4mc2sO5ttftB7tjh/PWSAZlDePDBbxhQSSlFguJTNF01u+LfK4jnmpHn9ulyM84P@vger.kernel.org
X-Gm-Message-State: APuU4Z+K/+U/6nBq69/tHbjwOhf/bXldum4Q14SZARsj7jPal7xCge1s
	9SJf2mOedWfDYBKB3KRtE8wQrXvtmLqU+/ppfdU848D20OcnCErgriX4CNNjEoXteDpiokDeSER
	vAil6VbMWSRUtoe698Pt4mHXyO8aeIEz1smagwhQcsE5CQwAsNDtMx2KjZTvkl7w=
X-Gm-Gg: AZFdTZffD/aDbYuNFzwg9B1GneSWMPRgp5yGhiqz1LptX4AExWQy/N31bE4oQueMB8W
	0RtTFaugHXqadTgqiLLFcSlO1BMnSO6s6i1+8Ac/K+/kXC8Ydx3LU5EdBYr4K3SbKm1axE+ifrU
	7cazM+MTEc4Z3t6e7TUaVtTnaMjdDGJtSJJeBCKuu5V208o0Z0sI4El5v/dku8ev9Vcbll4e+Do
	lLfDUalAQj3DRzU/2uGs1awW/RTI+KQqDWHINDHOD1fp1dvqqKcnPLwesWg4pEu0tr9sVXcfmh9
	hjWk3fSK3KHTqzlwIIn5Tl7ofUGQTJHt1p5DEjvoNOlxle/WjM68hW31Nir0Xrw5+Cnktn1kQjf
	w2TbcZrIewwlutBNzxp4IC6N0VGxxRvmhAyW8GaVt7fnYrTumpOrOGfmt0cjZ9eRzMvi8HcKYCc
	1xotf5VHQqW3JSkkRfd4/pmioEYdj2gdOcQ3IGmN4AEqKfj63KTcHmyTisWoecMW0d2clQ5kS+R
	mVW6bEW3CmCifg9HZKvUws46JsDM3e7YFZfj/uPO1YclJP4gZne
X-Received: by 2002:a17:907:3f9a:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c55965d4862mr187417566b.15.1796810381906;
        Wed, 09 Dec 2026 01:59:41 -0800 (PST)
X-Received: by 2002:a17:907:3f9a:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c55965d4862mr187416966b.15.1796810381529;
        Wed, 09 Dec 2026 01:59:41 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98597sm63063066b.80.2026.12.09.01.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:59:41 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Yiming Zhu <zhuyiming@kuaishou.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: unlink req->r_wait on unregister, unsafe reply, and forward
Date: Wed,  9 Dec 2026 09:59:39 +0000
Message-Id: <20261209095939.2587951-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204082317.3384176-1-zhuyiming@kuaishou.com>
References: <20261204082317.3384176-1-zhuyiming@kuaishou.com>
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

Hi Yiming,

Please split the r_wait cleanup from the new GOT_UNSAFE guard so the
wait-list fix can be reviewed for stable on its own.

The guard in handle_forward() ignores every forward after an unsafe
reply without checking which attempt it refers to. On reconnect the
client can still replay that request while waiting for a safe reply.
Please put the guard in a separate patch and document the MDS ordering
guarantee that makes it safe to ignore forwards during replay.

Thanks,
Alex
