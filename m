Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085970;
	b=zLoqzJoGsxVV49IpySxRmj1CIxfwDgSTDaK+eMEn2AKTxQZQvOgHiF79yFKsmjD+8A4Q
	 pHZBvNp20WhQkX4uYO8OocdaptOgX7svTGaLrG3mz53rCZf3EggCWgmIYTivC7rLYZGH6
	 OK0LGb/9ZeGeuyxghdK/p70bubXBAIDNCrrstm+/T1Y2cvQG6H/FYaVQz0MQuBQhOGpIP
	 2YHi4UGCnjyFO56Fv8HkbqLkPqG3zkgnb449t/Dx0Vf5Th3yRGIwbTYdbpw8+b05KYFN1
	 yC8Js+iVuF+t3te229JlEShstOScmVdef2jcyw/Us5ENLtaPf3C7sMKYf+xfrMLJyuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=sZxNk4mgeKxB5N53sSabbDfHD4IX/knBkFBbwDs25F8=;
	b=Ddryu+D5jtwm2SlaIDfVSm36LLQJhI0tKgQ+e4afWNI1a5cqFnrLpIvrDBmzbjfdZnGk
	 52LfKMqW1F/qxMuL81oFvaChb//2yEMVPNuEsRmazIkktOo4QmFQhB1pyG17Z30spOvIE
	 Cp731Y+E7KIcCUcIa7twLbQ8rMbVvHQEj4s+j+SMzEFSL50dDn6u9+byz0Wm4HP11qaYQ
	 NCoTux4QuTFoRSFx/wG+sns3+CrZhzB/nrbBUUk+onGEcIg71elvrr/T+gNQRLFKZXOf4
	 2+TqVcqqX4n7Fe2R+54btRW1cB2SZeLRMjI/jbb3668q+i8ID22H0Yn34Y+FFG03ikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TatBIdSH;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85E4606A325
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 14:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85E4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TatBIdSH
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCBuCJM1889906
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 06:32:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=sZxNk4mgeKxB5N53sSabbDfHD4IX/knBkFBbw
	Ds25F8=; b=TatBIdSHanO/ydFLYyggUERiO5JrCMRy6L545ERGmPpyJXju26TwN
	cCxBXdPTnMcQJNWHmkPS1ucqmzVhp0L1tUa8x/j75NIkT1TY5XloSNJRfIMUOmt3
	OiZrH0MEEK0n2aPpkpjWbNOwCRV7mBgqWNI+hYjcO2aecEgrQJKEMmKvsRq8ge0T
	XSO6nWlTJEdHTKHFBeC2F60ddnhYKLpdSVP2ryBB2yAwO4Rcs4WoZvD+yzWbXQxo
	eSTua1BDob5+S4v7NVfjjGpEbiqyXrGdWzfwSM6VchSk8AwU7qOs4EWx8URlrDdA
	dpmYPbSIsza5lUSGKLPGVdGDxNUt/HS0Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jgygk9gpb-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Sat, 12 Dec 2026 06:32:49 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sat, 12 Dec 2026 14:32:36 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 7D2CF31F9CE8F; Sat, 12 Dec 2026 06:32:33 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <idryomov@gmail.com>, <amarkuze@redhat.com>, <xiubo.li@clyso.com>
CC: <ceph-devel@vger.kernel.org>
Subject: [PATCH 1/1] libceph: validate AES padding and challenge length
Date: Sat, 12 Dec 2026 06:32:27 -0800
Message-ID: <20261212143231.2876056-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261212142147.08125f55bbd2@meta.com>
References: <20261212142147.08125f55bbd2@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1NyBTYWx0ZWRfX4ozMr8kH1rA5
 QMPswQ9CNyZ+uW7x9H01AgAerq+ssBgjQg1OUUDJX1HVq0BjWf2dG4HmUI8UgVgT0fYKiNe+QE+
 yPLKDrQW9I3p20DOU8ZWde+t0GH+ExU=
X-Proofpoint-ORIG-GUID: FQzOxidYfEt_lbeYIWVt3GKLfMhiRdBz
X-Proofpoint-GUID: FQzOxidYfEt_lbeYIWVt3GKLfMhiRdBz
X-Authority-Analysis: v=2.4 cv=I5bw19gg c=1 sm=1 tr=0 ts=6b1d5b11 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=hLd231icgxhy2FOW8dcA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1NyBTYWx0ZWRfXySzmVcrZo1MC
 nEvbicpZ60PX3og+c+o8O9U4ky9gnh8ovSkV8D26g1EpLB80jKUdB88rdTMVcbx0o2lSUHOoBal
 sMuPIlnFAcr8j8T0U7cOVi2eTdRMt4YBMo8olmtEMr4IuN2RXBRMXtU88eQM47M24ni9w8GDp0p
 W6r8ta7CyMMjlNYt0JLQBhEKbIsGT5SJAtrYZb5E1lAg3+zC7BhF53qKC0t2BFp8FE/WRPUq+/c
 hzJNcLJ/4rTBBtYeOZQsikR4iY2N8aqtfo3KHQj1u1P4SyYB2UnnnY/axM9cXd3BLER8NIL1EWE
 3NoP8Av2ote7XqO04v9GOs5ngKIIDVIXOKrAUIdwuDqH7QmXPu849xnmfrun0x+ZYEgcpTMlz6F
 PZmtLBrE6P3kXSHGK4kF9/XnIyh+yj/57iJEf3475rt5KoGN/CQN9wnYt7wmEr+3FBZZv/XyOrM
 hMK2AGyAfqEbkH5XBKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01

Legacy AES decryption accepts a ciphertext when only its last plaintext
byte names an in-range padding length. The authorizer-challenge decoder
also accepts bytes after the expected structure version and 64-bit
challenge.

A peer that can replace the challenge can learn the final plaintext byte
of any chosen AES block under the service session key. A 256-value test
produced sixteen replies and recovered the known byte in a test cluster.

Validate every AES padding byte and reject trailing authorizer-challenge
data. Legacy AES encryption already emits PKCS#7 padding with every byte
equal to its length, and current Ceph service authorizer challenges
contain exactly the version and challenge fields. Keep -EPERM for bad
crypt padding and -EINVAL for the malformed challenge, matching the
surrounding error paths.

Automated assistance identified the issue and helped prepare the patch.
Code review and a test in a QEMU guest verified the result.

Fixes: a45f795c65b4 ("libceph: introduce ceph_crypt() for in-place en/dec=
ryption")
Fixes: 6daca13d2e72 ("libceph: add authorizer challenge")
Cc: stable@vger.kernel.org
Signed-off-by: James Burton <jamesburton@meta.com>
---
 net/ceph/auth_x.c | 2 ++
 net/ceph/crypto.c | 9 +++++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/ceph/auth_x.c b/net/ceph/auth_x.c
index 50a79e8aa656..c692036d0da5 100644
--- a/net/ceph/auth_x.c
+++ b/net/ceph/auth_x.c
@@ -886,6 +886,8 @@ static int decrypt_authorizer_challenge(struct ceph_c=
rypto_key *secret,
=20
 	ceph_decode_skip_8(&dp, dend, e_inval);  /* struct_v */
 	ceph_decode_64_safe(&dp, dend, *server_challenge, e_inval);
+	if (dp !=3D dend)
+		goto e_inval;
 	dout("%s server_challenge %llu\n", __func__, *server_challenge);
 	return 0;
=20
diff --git a/net/ceph/crypto.c b/net/ceph/crypto.c
index de7496791c91..4e6fab36dfeb 100644
--- a/net/ceph/crypto.c
+++ b/net/ceph/crypto.c
@@ -6,6 +6,7 @@
 #include <linux/scatterlist.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 #include <crypto/aes.h>
 #include <crypto/krb5.h>
 #include <crypto/skcipher.h>
@@ -309,15 +310,15 @@ static int ceph_aes_crypt(const struct ceph_crypto_=
key *key, bool encrypt,
 		*pout_len =3D crypt_len;
 	} else {
 		pad_byte =3D *(char *)(buf + in_len - 1);
-		if (pad_byte > 0 && pad_byte <=3D AES_BLOCK_SIZE &&
-		    in_len >=3D pad_byte) {
-			*pout_len =3D in_len - pad_byte;
-		} else {
+		if (pad_byte <=3D 0 || pad_byte > AES_BLOCK_SIZE ||
+		    in_len < pad_byte ||
+		    memchr_inv(buf + in_len - pad_byte, pad_byte, pad_byte)) {
 			pr_err("%s got bad padding %d on in_len %d\n",
 			       __func__, pad_byte, in_len);
 			ret =3D -EPERM;
 			goto out_sgt;
 		}
+		*pout_len =3D in_len - pad_byte;
 	}
=20
 out_sgt:

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.53.1-Meta


