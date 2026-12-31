Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683299;
	b=HINDjTBfEI/6BoJ53Y3hnTY1YgLG90uODCkXecWODhcL/OHOdI+e9c/2vqrvSTr/QZVg
	 dHwnSXSPkaq68he7yMqtzwTYi/QF8cqGqE2jPWWwzfeVDsoRuY3CyC63LT+5pyFfz1G3E
	 9j4mGzAzR8BAAfuA1uge7PT2lkDF2PLG6usITAWA2pEyhpDPNKO1kCyyZT1C4VBLHX0mK
	 tiYZYm8liFvOUXWacqR9MeVAKSy3XBls3AnVzDlebJXhjB4EV+gJNUzxMDN+j2LGj8ws7
	 afgQYm3FSzN5ILl/1xN7QcETlXzosKVECnZ7kqb+F+CSLLXdVnYxwZn0p9AQf4Ygzsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683299;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zYGtmm17muG2dj0jWgRZM3kGDnaqdY+jTuD/oinGmLE=;
	b=2eg8X8NRc80hR+VU8IyYPkF+qUN6NxInTo+QZEODim62ORHa1mXsvY3XMAxVrOem7uBd
	 4IjgX5iLts6ivTfvUbRVXvy8XI5fLFWZjAzIno/O8aSnGvuClZtyOwHIAFzTVpFSaOGGy
	 0twADoC/A65MOFh8Ub+cVvMIp2n1jKNQjNZuaaunnKupjq1Ml79wy7zoEI71Cvg5Ketb6
	 0TIJpQmzVN/tRITPUjPfGzctV/K59KtHM96G0lLjxa4oyBAIci3InZjDqYdMBYGM2PMm2
	 SULC3oo6mzw3YIHlwGrcefO50gR9qxtzwm3mQ/+Ea17NCAh/xYaxWMgwEJrDm0BvJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q3fD2hEk;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3E2606A6A0
	for <ceph-devel@vger.kernel.org>; Thu, 31 Dec 2026 02:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3E2606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q3fD2hEk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zY
	Gtmm17muG2dj0jWgRZM3kGDnaqdY+jTuD/oinGmLE=; b=Q3fD2hEkwpfrCHmQx8
	+mNbuChWamkWEEIrquQQf13lm4Y3AeDjXQJfzZ8w9xSGulVqcObmKWQsqWy/si7j
	zzMlLx66W2H7Xf49vwDcPYKB/uUrN8/TLSI0nteIjuSMEIRfbw76Ahsykov8fMX+
	GTsMyAzXJ7r05TZlGorGjg6u0=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCn7xRzujVr2o1KOA--.10445S2;
	Thu, 31 Dec 2026 10:14:12 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: idryomov@gmail.com
Cc: amarkuze@redhat.com,
	xiubo.li@clyso.com,
	slava@dubeyko.com,
	ceph-devel@vger.kernel.org
Subject: [PATCH] ceph: validate MDS dirfrag replica data
Date: Thu, 31 Dec 2026 02:14:11 +0000
Message-Id: <20261231021411.1002198-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgCn7xRzujVr2o1KOA--.10445S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr48Zw13KF4fAw1xur4rKrg_yoW8Kr48pF
	4q9Fy5t3ykJFnrur17XaykXFnagrWfJFWjyFyfCr9a9F1YqF45JF10gryYqr1xKrs3ZF18
	GF1qgF45ZF4kA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UXVy3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RTzAms1unRsFAAA38

parse_reply_info_dir() advances over an MDS-supplied replica array using an
unchecked count multiplication. On 32-bit clients, the byte count can wrap
and make a truncated record appear valid. The parser also accepts replica
ranks whose wire values become negative as int. __choose_mds() can pass one
to ceph_mdsmap_get_state(), which BUG_ONs
for negative values.

Use size_mul() and ceph_decode_need() to validate the complete array before
advancing the cursor, and reject negative ranks among the entries retained
by the client.

Fixes: b37fe1f923fb ("ceph: support versioned reply")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: An i386 QEMU probe passed a normal record, an overflowing ndist, and
a record with dist[0] == U32_MAX through the production parser. The baseline
accepted the malformed rank and then hit the BUG_ON in
ceph_mdsmap_get_state(); the patched parser returned -EIO. The overflowing
count was also accepted by the baseline parser and rejected by the patch.

Reproduction material: https://gist.github.com/shaos26/03e38544030953eec372572dd1bfe1a2

 fs/ceph/mds_client.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4543615aace87..765483701b42a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -353,6 +353,10 @@ static int parse_reply_info_dir(void **p, void *end,
 				struct ceph_mds_reply_dirfrag **dirfrag,
 				u64 features)
 {
+	size_t dist_len;
+	u32 ndist;
+	unsigned int i;
+
 	if (features == (u64)-1) {
 		u8 struct_v, struct_compat;
 		u32 struct_len;
@@ -369,9 +373,15 @@ static int parse_reply_info_dir(void **p, void *end,
 
 	ceph_decode_need(p, end, sizeof(**dirfrag), bad);
 	*dirfrag = *p;
-	*p += sizeof(**dirfrag) + sizeof(u32) * le32_to_cpu((*dirfrag)->ndist);
-	if (unlikely(*p > end))
-		goto bad;
+	ndist = le32_to_cpu((*dirfrag)->ndist);
+	*p += sizeof(**dirfrag);
+	dist_len = size_mul(sizeof((*dirfrag)->dist[0]), ndist);
+	ceph_decode_need(p, end, dist_len, bad);
+	for (i = 0; i < min_t(u32, ndist, CEPH_MAX_DIRFRAG_REP); i++) {
+		if ((s32)le32_to_cpu((*dirfrag)->dist[i]) < 0)
+			goto bad;
+	}
+	*p += dist_len;
 	if (features == (u64)-1)
 		*p = end;
 	return 0;
-- 
2.34.1

