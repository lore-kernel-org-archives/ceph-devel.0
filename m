Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085970;
	b=Bqk8h2Fm+JtvUn9pw4wz/JjIs+gjWXXAxXiN+5WDTCXmJo/eAWbH3/QzHzI1wIxyCNcq
	 ZAQ39u/NXDsS81BbSlJEUeCPLoTqMckqHX49YTy2ZHU6tilhXWbgtuY/1oCenWvDHneRp
	 oYonvqvu8szNmFQfj5CVCThCZextamRudDUa+eVVIL+ZFVX0VJ/j5fWaO88d80DSaav8o
	 KcWuBWJqLncOxPQIGt8kv8WaJI/LZb6Vkz6EtNLq8kQAtE7BMW43HKvjd9yt6nKI7R+GQ
	 TJmoLQybz/+y7z9uqxRvDuiFqjSXONC/yTxcNP+Bh+UJMBEteZEoXS9NhJBmfG8xggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=Su2Hi9AtpNSkQJZs5tSuVpZUVpzMAxkhEOCn7cbV3r4=;
	b=TOmLjvCwGCAB/K/3P0JWEktmuay3QWlHlbzPnAFDn0n0mjwBhQUMo0Dt7IuNfYVmNZPk
	 QaVQC8sZWj7nQsVNq4moSNmhww4iXRnRJCgHcMJROignwMDfYbGSgQm48Cv2ZGqhbKDX4
	 FCVms25C4QZgqtmAo0bA6CtWfc1FAAhXu0k4MWLhGUEJAKezSWLShtbeHhMF5jMv6vCZS
	 KhdrfuDNmpblAeKeYB8Zf92N31RTt13d2YlYTAGiefIGx/GLbfs0R541pwDNsxJjjnt9d
	 o2JZ/MNrHtjtLvxQ+0WZALhANst6cpLS+1YJ4x/efq1YDqg2OIeCnkHhVDS22Sj3PKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Xgv7qb0R;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCD8606A31A
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 14:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Xgv7qb0R
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCBuCJK1889906
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 06:32:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=Su2Hi9Atp
	NSkQJZs5tSuVpZUVpzMAxkhEOCn7cbV3r4=; b=Xgv7qb0R7YTlbOpXrY9u6mxOo
	fteHRsCwy8ZWydn2ThBHH/Bs2m0w5Im+5WGkT2Fgra0CexdB59bPvANyFAPjhijI
	0xyBZy6BLXTLVnepNzUEyHPTQJi9QifVnibKPhQExn7ze587wrjYTEJIZ4398phi
	QDhH0isscziQoBDLt4uBlYb4b+TZnSY/O62uhKGYE7dikuZlHJqgYyh3t3wLxRAQ
	IJHxKClsidYs0z0DWGdmxojzUYu1DG66BqL/yOqtZhG5qvFQcEVRNtf4g+ZBhIhC
	2WeAV1wbwjttDJs+2tg/F3WygkXe7Mi+T4wnWYYv/lKJS8yFAqBaEqRoRprJw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jgygk9gpb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 06:32:48 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sat, 12 Dec 2026 14:32:35 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id C5C3C31F9CE26; Sat, 12 Dec 2026 06:32:31 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <idryomov@gmail.com>, <amarkuze@redhat.com>, <xiubo.li@clyso.com>
CC: <ceph-devel@vger.kernel.org>
Subject: [PATCH 0/1] libceph: validate AES padding and challenge length
Date: Sat, 12 Dec 2026 06:32:26 -0800
Message-ID: <20261212142147.08125f55bbd2@meta.com>
X-Mailer: git-send-email 2.53.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1NyBTYWx0ZWRfXyVdxWUH8eVOk
 /qmZvBuExmzHYSXsTxKr+vjtjnKJng84dnJc/z6ODT1+n1w4O4izuQfbH4P1f1FvSjtxt/HdYFW
 D/i5X7UsU9p8OS0gc53CkwuetSKH5gA=
X-Proofpoint-ORIG-GUID: jlZM5s2UzGdJrfZ04EGpME4EzvPCaX-h
X-Proofpoint-GUID: jlZM5s2UzGdJrfZ04EGpME4EzvPCaX-h
X-Authority-Analysis: v=2.4 cv=I5bw19gg c=1 sm=1 tr=0 ts=6b1d5b10 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=gVKb_MPOsybuavWtwi4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1NyBTYWx0ZWRfX/VoUMPba58L7
 agusHoJJKU9KTT9f99nHPxATpfm/KG40MfPnDTKhQVRWK7Pwt2IznW1K8mkPLBlLfWqHkksvet0
 U9oj048+UcEuMcgl0oXIyKDivR5oqBGOYmu2HbcW9M6DvaLHXhxq1JGhynJaO4VVEXLojkh9GA8
 4B2AsYvOPDBsleYFgfeIofg7Xj67agNupZ3H9A7rBpo/J6KYK2ivbq+EbwqG96xC+yAnHITHMpi
 yttHjcsMvFN9UVrdrJy4y4/3HDLLecv8iyzvCIIXsERnNaN2QbnBoxTyYV+ufVTPQjBsU9tW+eB
 /1qQqDJ3RqVC6yKGNRwS2V1lU+VFqBj/yKkQr1zXmkZ9MUgug9VovXrWz8g2vXKESxYa3VcZVAm
 yVACq4KzQd/RViBbzcS0oOiZNJfAe2xhva5P0vubL2g+Zp2r3coK8Hc3z72rTaF23XShQ/drgw6
 SLEY2WA74e/J54XBMpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01

One small fix in net/ceph, found by code review against the current tree
and verified in a QEMU guest against a Ceph 19.2.7 test cluster
(reproducer sent to the maintainers separately, not to the list). The
patch follows as a reply.

For comparison, Ceph's userspace CryptoAESKeyHandler::decrypt() takes
the other route: it never fails on padding (it clamps the final byte to
at most 16 and strips), with a comment naming the padding-oracle risk.
This patch validates the padding fully and rejects instead, which the
kernel's own legacy AES encryption always satisfies; either shape
removes the split, and I am happy to switch to the userspace behaviour
if that is preferred.

LIBCEPH AUTHORIZER CHALLENGE EXPOSES A CBC PADDING ORACLE
Affected version: c7e6e95444f8ce006354c276220cbcf1948d086a. The complete =
path
is present since 6daca13d2e72; its partial padding check is present since
a45f795c65b4. It was first observed on distribution kernel
6.12.0-289.el10, which is supporting evidence only.

Description: An on-path peer that can replace a Ceph service's
authorizer challenge, or a hostile service, can learn the final
plaintext byte of any chosen AES block under the service session key.
Sixteen of 256 challenge values receive an encrypted reply, and failed
attempts preserve the same ticket and session key. Code review and a
test in a QEMU guest recovered the known byte from a captured challenge.

Conditions: cephx with AES tickets, which is the default; messenger v1
or CRC-mode messenger v2; and an on-path peer or hostile service able to
replace the service authorizer challenge. The ticket survives failed
attempts.

Suspected location: net/ceph/crypto.c ceph_aes_crypt() and
net/ceph/auth_x.c decrypt_authorizer_challenge().

Reproducer status: available, sent separately to maintainers.

Proposed fix: tested on the affected mainline commit. Validate every
legacy AES padding byte and require the challenge decoder to consume
exactly its version and 64-bit challenge. Direct and proxy pass-through
controls, a normal challenge, and five reconnect cycles passed; the
crafted run changed from 16 replies to zero.

Mitigation: secure-mode messenger v2 is not affected. AES256KRB5 tickets
are not affected.

Stable note: the two Fixes lines in the patch drive applicable stable
series.

