Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266527;
	b=vH8jwykw/76CKSU+QxECAExsruW7tC2YHEw/DJ4C46PAZORuelwqWpCVL/kHvyvrzhnv
	 d4CorIMjNiddZIteD63W/Xv7DVf8mltnainU4ItUwJjbP8Irwwvrkh/awbzA15Gpq5pNw
	 CBuXyv8wOWGRExuOby+k65RkYWLZIJG2ef3IEB3brTzsSiNqtwWl58yKlZ+xcBwpCFw4z
	 7W6NGlk5lQjbqFJCI7LRrPxdPmYKeaF0tSD2UXDA1VazrZSAYptNecv2Pg9zXqwnqlY+t
	 0V04ftU8DvQfn2Ow5ETWkvMqFLSTfyI0K5oXQV+G3TEJrFSpVJXwBTOiNFn4QyK7kgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=2pcK/NCNBsSIe26FlFXlMjcwm5AcrfMe37H+UfAT4F4=;
	b=td25pJzMNAspJvzn+YmrOSdZhGU5jFN6AgjEoC7+0d3hvvN3r+H87Cq/AOkYYcXH/3Zp
	 r2fEXEbb9uekrEQZ2aWrSTMQ/999Kap5jQ4SrcrhGfkafrMbky4PIwqun1BpShHGRw8WZ
	 Zj1ES4Nlica95uVacCgAK1VzTFaSNlyn/05nMMwS5kG218Wv51u6axb0KlS7tOp656KNH
	 /Gqwnbat2G+iiD9e7DEL88wOk0p1EyzVJfk/wmNCmXHU/aMP0DJeNyEttvfrTBtc0SIRI
	 tB7B/zpgfXlKK6BWcKeEhY5+tAAEVlJLLzR6fyhgfCJP5JN+4wEuuW1cwENaHgB67Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i015cSbl;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5BA606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i015cSbl
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9mc91287456
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=2pcK/NCNBsSIe26FlFXlMjcwm5AcrfMe37H+U
	fAT4F4=; b=i015cSbl6ES0eGaP3TAkUprobX84lctp/NL9nzjIjU6hVU8D6mGa8
	oNV4ROAnkmXVXXO8ojpnspiNJJYKxZenBrISxvVuu5L14ueAkwtSL6xkMnwV9wmI
	Z3avKxUNnWRT09gR/dwTh0EeWeLlnMB+4uMz2NlG+wRMijjey8aLRtmtYL1iLRPC
	nVf23y19krXS8Mz1NHuxPrGTHaIXafYvLqLG2T5dCiQgwJu8bg00A1dteKL09yF3
	BX7p9xFuza2m1S+3cWKrMI8/f/PYrpXouR0IgB/d7AIhb/fZkrsrgjWy5uXyjPWR
	/nAb82RPMhH/W3E/PfcPU8/upJmlvblpg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh6ekhnwd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:06 -0800 (PST)
Received: from twshared108295.02.prn6.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:42:04 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 315643287D774; Mon, 14 Dec 2026 08:42:03 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>,
        Alex
 Markuze <amarkuze@redhat.com>
CC: Viacheslav Dubeyko <slava@dubeyko.com>, <ceph-devel@vger.kernel.org>
Subject: [PATCH v2 1/1] libceph: validate AES padding and challenge length
Date: Mon, 14 Dec 2026 08:41:57 -0800
Message-ID: <20261214164201.3047766-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261214163724.27862305a7f0.0@meta.com>
References: <20261214163724.27862305a7f0.0@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX+aDz4UtFCzBd
 DwdNF/Hef0n4B0EYAc+/hKaCsrI+8L/6IW51Vi/sGDutopgmbO+HFr6br/+h6vZD9BOj+GhX1J1
 EuMIEUoGwA8QhnFYG6MJYEFzPfQRga4=
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b201c5e cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=m4ctf-qRAAAA:8
 a=KBpiGsAMig77MG0t5c8A:9 a=gKebqoRLp9LExxC7YDUY:22 a=j2jfHXP1PwAwKcBWPe_Y:22
X-Proofpoint-GUID: wC5GkVWrZpqo2YHoNgBaffO6BSQkOm-e
X-Proofpoint-ORIG-GUID: wC5GkVWrZpqo2YHoNgBaffO6BSQkOm-e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXxU9xNwvyNjXX
 +o4CPRPHtZ0qAgtt9zdugLSlp18I4HF8mVRu+g03c5JZacxE3++qXvi/RIEmf2XIeLpmQ3k7FHi
 QHhCW9MWhx0i0yWeFw4Jzx1GDGPWlhY+SGKUklSq9xhqrbYRU1Ahm4Yf3dEY22q8eOiqTMTGF0/
 EONWSksdX3qu/JeYeuStKIlbbqprMfuFvJ62OonemwzvOscCcAa2XarP7yZwiw9qjpjGyUnmW07
 2GZCqeq4hvSe1YMm31FI3gfDlP4m9L+AvFuR7IFl2u55uJwk//frPFlQsCJH05+Z/fm6wICWQpD
 2Jgj7D69HalGIgUDb0pJOxbnje8xxhUYP1qbUgFHGS8sofImFhrPGxWpOKdi1RtY5JmxOeo221+
 wAarYv4++RAEkJBt1qoFnjoIRq3hJjbYr1+IsEY9Rp9Rd3kCr2AUZpCKpbDTowAjcHAZcmGjVjC
 +kT4wpKt4rCmO3aFQyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

Legacy AES decryption accepts a ciphertext when only its last plaintext
byte names an in-range padding length. The authorizer-challenge decoder
also accepts bytes after the expected structure version and 64-bit
challenge.

Together these form a padding oracle on the service session key. A peer
that can replace the challenge learns the final plaintext byte of any
chosen AES block: a 256-value probe against a test cluster produced
sixteen accepted replies and recovered the known byte.

Each check closes a different route, and both are needed:

 - Validating every padding byte closes the classic CBC padding oracle.
   Without it, a forged challenge C0 || R || X with a tuned last block
   is still accepted 1 in 256 times (padding 0x01) and gives the byte
   exactly.

 - Rejecting trailing data closes the second route. Without it, a forged
   challenge C0' || X, with C0' the first block of any other ciphertext
   under the same session key (they all start with the cephx header and
   many are visible across reconnects), is accepted whenever the last
   byte decrypts to 14, and again gives the byte.

The length check is deliberately exact. Current service challenges are
exactly the version byte and the 64-bit challenge. Relaxing the check
to struct_v =3D=3D 1 only would reopen the oracle, because the attacker c=
an
take C0 from a ciphertext whose first payload byte is not 1 and the
1-in-256 acceptance returns. A future CephXAuthorizeChallenge with more
fields needs a decoder change here, not a looser check.

Legacy AES encryption already emits PKCS#7 padding with every byte equal
to its length. Keep -EPERM for bad crypt padding and -EINVAL for the
malformed challenge, matching the surrounding error paths.

Automated assistance identified the issue and helped prepare the patch.
Code review and a test in a QEMU guest verified the result.

Fixes: a45f795c65b4 ("libceph: introduce ceph_crypt() for in-place en/dec=
ryption")
Fixes: 6daca13d2e72 ("libceph: add authorizer challenge")
Cc: stable@vger.kernel.org
Signed-off-by: James Burton <jamesburton@meta.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
---
v2: changelog rewritten to say which check closes which attack (Xiubo Li)=
;
    comment above the exact-length check explaining why it must stay exac=
t;
    Reviewed-by and Tested-by from Xiubo Li added. No code change.

 net/ceph/auth_x.c | 10 ++++++++++
 net/ceph/crypto.c |  9 +++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/ceph/auth_x.c b/net/ceph/auth_x.c
index 50a79e8aa656..14371fa233ba 100644
--- a/net/ceph/auth_x.c
+++ b/net/ceph/auth_x.c
@@ -886,6 +886,16 @@ static int decrypt_authorizer_challenge(struct ceph_=
crypto_key *secret,
=20
 	ceph_decode_skip_8(&dp, dend, e_inval);  /* struct_v */
 	ceph_decode_64_safe(&dp, dend, *server_challenge, e_inval);
+	/*
+	 * Current service challenges are exactly struct_v and the 64-bit
+	 * challenge. Keep this check exact: accepting trailing bytes, or
+	 * relaxing it to struct_v =3D=3D 1 only, reopens a padding oracle on
+	 * the session key, because the first block of any other ciphertext
+	 * can be substituted. A new challenge format needs a decoder change
+	 * here, not a looser check.
+	 */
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
--=20
2.53.1-Meta


