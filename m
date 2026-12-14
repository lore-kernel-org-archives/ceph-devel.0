Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265850;
	b=Nv0EUddN+dvuLrZEQT88b9EotwnApK2sMlxmycbfIQfY8VUa+rAmxpNWN4TgGBG624/x
	 OgIzHsTr7I+7u86nJkVzcD6DeBnCAKOuCeBdVPjECSZs0KeBzmgtK9aXj5XX1WUtIgHSp
	 nWxOTMq1YAqHKs377KgtpgCbKIiGg7Lqotu0RwzQbKky7M1jb9XY/Rsqh3FnRf34oxXeU
	 a7KNjOi8ItszB9s57fgUKRkOZAGSdfeofRuxalpMvDA/aKyOa37YtGDRYnnEKNrvgNRHp
	 JoGvtj7lZXdZx8QICxMwfjLtrN4EubeMtQEi+ioc9tKRcuZcE65s0sHWPsLYkC3vZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Content-Type:Date:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=DDimCqt9yfnf4BqHj1zmmiF8F2op9CXZLx2vKdwhZ6I=;
	b=v3jnFIxEIl17PEtPh5Oxe2wMWwRyh1SJNu3lcLrFYemRBcry/2NIYAPf+Dn8+JWKKsWi
	 s/Xf3zxiuP72m+HbV8z6rjRRUZt3ckXTcx4iisIkmfRYlE9uhT0q1cKEmdH63o/KeMiZE
	 wsfK4yU39p8PQUFsunZevGZW93IiUykrMg3aePaw6wRCgM/Z7sm1vm57djzcRqydZu95Z
	 zFPXNmix8YxDsh/qu4I0D0+6xSBjEHaCs524CRB20GF9QYumoY4KD9acgcEg180Z1ZESL
	 K/pzWmfp/Bnzb+/5gkIlrtFMFiTBjwrhpT96E4JdQ7CjxplHBc1XiJRo3laNV7kTH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LkY+sLSf;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385D1606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 16:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LkY+sLSf
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAlQB4105350
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:30:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=DDimCqt9yfn
	f4BqHj1zmmiF8F2op9CXZLx2vKdwhZ6I=; b=LkY+sLSfv8S8n2dINuZDrx0UCTz
	VImsZIeVozkQ1gPJarw/WUuFjLRtR5gG63pT3zKhQ48ODhIw45jW646ognxK5UFO
	r7wRZaig7a/OGGTT2ExqBUE9itdigRAZX1LWbSizbI53GIq3YFEeg3V8cVlk6X27
	NvzsEFNiQ2/5RQj9WuIC7Wgy0Zzn4iemWWN3wp58pSlzrwUZW/vRgOERG7urrxxX
	gE3RBmX2LpdUpUHKru5dQkz2OHwJd41ZAXFP3JxxtnPd442KAecd2PEd8qVjPdgq
	CsPjA/zLrUby5FXkuH6ZbgLz0nX4J0s5jT+6grmYPaD36vadUP7t8oy1dWg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4yassnd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:30:49 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:30:33 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 3C30D32873F7F; Mon, 14 Dec 2026 08:30:32 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Xiubo Li <xiubo.li@clyso.com>
CC: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        <ceph-devel@vger.kernel.org>
Subject: Re: [PATCH 1/1] libceph: validate AES padding and challenge length
In-Reply-To: <CAOJNxR+sJ_uxABWrq1MD_GBS6E-VsHWCNUTLBJOfxpPRHVUweQ@mail.gmail.com>
References: <20261212142147.08125f55bbd2@meta.com> <20261212143231.2876056-1-jamesburton@meta.com> <CAOJNxR+sJ_uxABWrq1MD_GBS6E-VsHWCNUTLBJOfxpPRHVUweQ@mail.gmail.com>
Message-ID: <20261214162609.a0314269ce41@meta.com>
Content-Type: text/plain; charset="utf-8"
Date: Mon, 14 Dec 2026 08:30:32 -0800
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXzakOurvF0de+
 MF+5gBIFhOPTljU9Z1SByqor84N2O34Pw7iZeDlQ4ZwtNum50iCKKgbksyrZGwSgHWd803sYlon
 iTyDYvklidKpG1n/q0g+zSn2v6g9Rbk=
X-Proofpoint-ORIG-GUID: 3kmhJR4XNKgiWwIZjxXr3hpkeoVNqfqr
X-Authority-Analysis: v=2.4 cv=AIX9oxsx c=1 sm=1 tr=0 ts=6b2019b9 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22 a=ghS3f4WyzVuewY3w32gA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 3kmhJR4XNKgiWwIZjxXr3hpkeoVNqfqr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX388elmdnVfy2
 xIUzCeVDT7o0QPQ3hHk/5ZXJ6p2i1AyVq7L48YSlA/4VcP1fJEfSBhURoebD8qcG9+y+Fg0vpgK
 aic/qPDM+H33mRW6SVJohO5Kt3SOufvZZsLI3wPQLnVqTGpuhfVPuXm2dknqstLGgxdSt3roPUp
 z+vEUgZIAeCgTvKfRxzSTsFPNfD6AQKfi73DIN9NRT7ctZLecpo9P+Q9Ktv4AE2pyLvFMwojAxy
 lbNk1z49xCTk9KZ1L0ZTpyMBtx6PPN5EDuluzZj50CU8q5TpNE+ugi/BtBIlaRseAQtuHIjpyV1
 TFDmmuvlFGgxKxJWLu2Q4EgEuJxjG69YpeLyUsYoSy9zQki6NXaOOmpBupUfvuGk5UDHxVqnSlj
 R90mdBkZnw/cy9sNLkeqO67KkCWa5OjOyszLFSNxOqQs752dFRxwCM2jOFTCcq6rMM5LyQfuWKz
 e6LCCBdDgA8vvsG2rXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

Hi Xiubo,

Thank you for testing this so thoroughly, and for the two ablations. The
C0' || X route with the first block of another ciphertext is a sharper
demonstration of why the length check is needed than the one I had.

I will send v2 with the changelog split the way you describe, a comment
above the dp != dend check saying it must stay exact and why, and your
Reviewed-by and Tested-by. No code change.

Thanks,
James

