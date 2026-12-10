Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875649;
	b=nlkPNYIaXBpMQhgy3o4OVjRuHR+ABbdIy0pgHxTVSSA66p3X7jpD5MbO1Pd898F3bXh7
	 5UabqouRhLVzmaQTGDuRxDWGObmQt9O8GdpayzZ76d2J1iWkxuQaT0QJd/ZCWIgC4qvi+
	 nHIkHurEk0txdrgWJluihr2KZr2S2NRyUwug8ugzPE3djxGn2SJSx2BY2Q6p62nty7W67
	 N9/BQrxglrtKTfQADNeFTJ5sVivpBnH1f8Uf8TmArJCum40a5UlTCdj91r7IuXhqGfnlI
	 wM7gwI8cTSVO2/97xKL3GKC0GQcJHSUQ6W8SU4W5EPCutP2Z5ahmX+ej8ZyiSV6XroA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875649;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bYhfskv3Z1X8AdbvwEaA/OQGdhqH54hac8hYCtJ6mqE=;
	b=XhBVGMnK9iZbByxvpzwvvlo/NrsY4RbFLrQgdIQp9LTuJuJqoxagRiI3V4ryRj0Rxunc
	 C/Q38K4UcUmKgkEzLmJ7qvZEn0z2JZ1TVJ8Gqgmgu1MlqVvT8qbbUZ98MenSNa+MVb5+i
	 vqqn1ozCpx2ZTykU9oeqTaR3jDDrJHo+KGJuxYjXPrbDJTxOiQf3Ij/fPwUU/s7jdjPFj
	 5CUmS7piVnOan/Cu2slc49RLBe3JodZm2+Vka2TihONOGi8EQE3zeB2lqPnXWhkdAJpCv
	 iNrrCiIXvuY83igHASpiGUIjfxnv5AQXCKGSRUbvzqL9syO1nK1v720iGJLlcgmPoBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LMsbpQau;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D319606A31A;
	Thu, 10 Dec 2026 04:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D319606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LMsbpQau
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bY
	hfskv3Z1X8AdbvwEaA/OQGdhqH54hac8hYCtJ6mqE=; b=LMsbpQauQZMKOKfW3o
	emynLuWRTQKmRb12tolUHLBEV/ZF2LHWcw/x5xgvaaL+lKmS9vJagLH+tMj7Z/po
	2BVWdK1k17DaRe9rIYb07dfHrjIXG/36bIqThL9Dxip6QoWBYV3E/6v1gtiQD/uX
	mJ4Smkaa8MeooBr1C14rWtK8Y=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHJ3xVJRprhyXuKw--.16843S2;
	Thu, 10 Dec 2026 12:06:47 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Ilya Dryomov <idryomov@gmail.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] ceph: validate split array counts in snap messages
Date: Thu, 10 Dec 2026 12:06:43 +0800
Message-ID: <20261210040643.20-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PygvCgAHJ3xVJRprhyXuKw--.16843S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJw47GF4DGw1UXr48Ww18uFg_yoW5Cr1xpF
	WDWa4UCFWkGFsI9w12q3W8Kas8C3ykWFy2yry5try7Aan0gw1Sy3W8K345JFy2kr1xC342
	9rn0gF45KF1YyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zibdb5UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7he--WsaJVeDZAAA3f

struct ceph_mds_snap_head carries num_split_inos and num_split_realms
followed by two arrays of __le64.  ceph_handle_snap() reads both counts
into signed ints:

	int num_split_inos, num_split_realms;

	num_split_inos = le32_to_cpu(h->num_split_inos);
	num_split_realms = le32_to_cpu(h->num_split_realms);

and both the SPLIT and the non-SPLIT branch skip the arrays with

	p += sizeof(u64) * num_split_inos;
	p += sizeof(u64) * num_split_realms;

before validating anything.  sizeof(u64) has type size_t, so a count
with the top bit set, e.g. 0x80000000, is converted to
0xffffffff80000000 before the multiplication.  The product is computed
modulo 2^64 and the pointer is adjusted by 2^64 - 2^34, i.e. p moves
back 16 GiB instead of forward.

ceph_has_room() only checks end >= p and n <= end - p, so a pointer
below the message passes: end - p is then a large positive value and
ceph_update_snap_trace() decodes the first snap realm from
front.iov_base + sizeof(*h) - 16 GiB.  Depending on the target address
this faults, or silently decodes unrelated kernel memory as realm
state and perturbs the client's snapshot bookkeeping.

A malicious or compromised MDS can trigger this with a 24-byte
unsolicited CEPH_MSG_CLIENT_SNAP (op = UPDATE or SPLIT; split and
trace_len are irrelevant) against any client that has a session with
it.  The client does not need to do anything.

Validate both arrays with size_mul()/size_add() before advancing p.
Negative counts and the 32-bit size_t multiplication overflow saturate
and are rejected, and valid messages have both arrays inside the
message.  This is the same style as the size_add()/size_mul() fix for
the snapid array counts in ceph_update_snap_trace().

Verified by code inspection and by a standalone program that
reproduces the 0x80000000 -> -16 GiB pointer adjustment; no KASAN
runtime reproduction was performed.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 fs/ceph/snap.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968a..229f1ae 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1054,6 +1054,19 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * The split inode and realm arrays follow the header.  The counts
+	 * above are signed ints, so a crafted value with the top bit set
+	 * would move p backwards when the arrays are skipped and defeat the
+	 * message end checks in ceph_update_snap_trace().  Bound both
+	 * arrays before advancing p; size_mul()/size_add() saturate on
+	 * overflow, which also catches negative values.
+	 */
+	ceph_decode_need(&p, e,
+			 size_add(size_mul(num_split_inos, sizeof(u64)),
+				  size_mul(num_split_realms, sizeof(u64))),
+			 bad);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

