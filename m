Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266525;
	b=YHWnwpl8hjea0lWjgw07t43cK2msYp5TUCdJLtejTEce4QpZznKbZ3a0KsckazDDyt1x
	 T9ERvlFznBaBGmCVMNiqGVRyUaRAYyEffQETh7fz4/J8hBKI3y65ygSmcushbyywsGBMZ
	 V9lqHHk3GY2kdcN2U8/+b7bntzur44UQDwSx8ApKQo0cS6yRH/XRc4hiUOVat1zBKKoKb
	 EKXQiYSZHPpLiBa7yWYoLnK1AB96u+pkUK34+M1zqWzo4fVMdB/9OL6Eu0tnYdcojswVK
	 kuzQO81/HTkwfSSBWJavwVb7WOjQ5By+vmFTIqi7w46gakJ9t2jTYDUGKp8phqPJv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=6nehGtwjQNfKGJXBy/xUUwMakGio3w8Ny3QuQ87yS70=;
	b=nwWW5tKSbi6f/r/yowsD609WVv9kkO4rxLQz1reapD6tQCa29rXDZVyU19s/ybWHr6Yg
	 cJR8Owa9RUX0oybGJ4ubNjGqXzflkyDv+twKfbm6RZcLKMGKq2IRSsNzl2aMpCr4RC8rG
	 6R9Jxpdwusu2UBCS5xHHyYmP1lwEvZpYFm8+geAHMKmKLs9zJoyTh5AbZfxuveHzeYJmY
	 Sl+1pSTBiYOPT7wrnjZ+uvVMzXTDZqdxXXfZARuP1eqcfdYvdM8M98dZqKyyNz1jZEhVH
	 Du2yM5JJWO9flWU6hYeIzenIHARxYlHsWtytkxHxjzxDbcoZyP4inBg4Wqonz+d54oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=D6liy6fD;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8A4606A327
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=D6liy6fD
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB6HA3231496
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=6nehGtwjQNfKGJXBy/xUUwMakGio3w8Ny3QuQ
	87yS70=; b=D6liy6fDxSmlgdaIY5fc+9aiwNnbw2fncDyFEZOqFmpWgXTUldNkQ
	9a9zgNrZfx6LiUTvc6fKY2W3Hwqw7FTOW236bLH+aFqu1Vsw3veCGfqi1H4QVtR1
	s9UYjnAP+8e47tXxfklTf0zn2P4l+tME8bJlDR8LYffklK8APUkOCe/sDCoSohVc
	8tlPQlhPj4JiBHtn5nPtKRorXnTf4iAKdzM/SmAA5PoKRXKIY5MzmjYp/4VbR7Lp
	Mh9F04Nlszgr17KTC3MWWPMKBbsUzGavzIiEXaSAsK7Far80ctPLIVMrO0MZFgjy
	zmEJFAMh+p/kMVQP5gHrJrCkjUH6An7dA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrqnpmwh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:03 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:42:02 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 6B4883287D6DE; Mon, 14 Dec 2026 08:42:01 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>,
        Alex
 Markuze <amarkuze@redhat.com>
CC: Viacheslav Dubeyko <slava@dubeyko.com>, <ceph-devel@vger.kernel.org>
Subject: [PATCH v2 0/1] libceph: validate AES padding and challenge length
Date: Mon, 14 Dec 2026 08:41:56 -0800
Message-ID: <20261214163724.27862305a7f0.0@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261212142147.08125f55bbd2@meta.com>
References:
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX7VihC+BfAY83
 5wyjzbecvsa0GwXGJcDqOlLBcwDJC59U0CTrrSmZ321Yubm18ud+5fj7vi0RlXjLhLmLT6Gucsg
 HZ05tf6y/QBsFb3idrQSemtoLxZ/0fg=
X-Authority-Analysis: v=2.4 cv=NedzRGD4 c=1 sm=1 tr=0 ts=6b201c5b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=MIygq8_RQacDko8_h2EA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXzwOk2UC3Bte/
 tcbht3JK4tMbHoi+sKjfrYYYZXugWaQ5AwVyHS3Wg8R06F3eP0trdbF1tssFBo4vuUFA9ckjcib
 Hl9aODYiyPwC8K/oRFNBa7BFi4F3mFrQvjTJHGu0Gd0QDMQ79Sz4TPWGb+Y8tfMZqZdxQXsN0L2
 qf/JjDzkMOYZ4LbPAJc2HAM1c2E+u3gTwjZDwcNBhnyrFS1NofPp/s9cJmArYrB/RxVu5rKH0Dl
 2T0djJy+6Mvcc4Z6UFtRL0OR5J1QhTbkxFIPE9pDuKoLeSc/lJXff8VyUUs6P/hO3NGGjJ+Tmc8
 7u23WKpQUwMm+hT4e7/d+fDzrl0JO8WUFELAQnpDYPSIZCOT7INw02uP5VuES1X1DwgqHi6+gI0
 vVsvSvyL35tlBWtvem6YX8VgIgilCZjZ+OWhWkgO+9Ow2cQbtMll2wjeL8n0e0y/ZFkDLA0vynS
 8wn6JM3JP2Bl6ZxYQag==
X-Proofpoint-GUID: 1TmcBtLCxvOOZf1aAP7sJVqvR6BqfODU
X-Proofpoint-ORIG-GUID: 1TmcBtLCxvOOZf1aAP7sJVqvR6BqfODU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

Legacy AES decryption in libceph accepts any ciphertext whose last
plaintext byte is an in-range padding length, and the authorizer
challenge decoder accepts trailing bytes. Together they are a padding
oracle on the service session key for a peer that can replace the
challenge. The patch validates every padding byte and rejects trailing
challenge data.

Changes since v1:
 - changelog rewritten to say which check closes which attack, after
   Xiubo Li showed that each check alone still leaks a byte
 - a comment above the exact-length check in decrypt_authorizer_challenge=
()
   saying why it must not be relaxed to struct_v =3D=3D 1
 - Reviewed-by and Tested-by from Xiubo Li
 - no code change

v1: https://lore.kernel.org/ceph-devel/20261212142147.08125f55bbd2@meta.c=
om/

James Burton (1):
  libceph: validate AES padding and challenge length

 net/ceph/auth_x.c | 10 ++++++++++
 net/ceph/crypto.c |  9 +++++----
 2 files changed, 15 insertions(+), 4 deletions(-)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.53.1-Meta


