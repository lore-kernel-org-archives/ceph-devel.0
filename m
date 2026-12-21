Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871086;
	b=WKdUtZzWje5fvNgKfBRzGKvZJzp8ivDA7FyhRdvFTW54yo9ii5SPoo7bMk7Jk5h1cwX1
	 6NEdWOmBj9rFt4rm6jm7haWpLMJHALcx0YvE05kk6/ldq54g2v5x8KR2C45EvXLCImdLu
	 cPM53ylCms9AgmEuB6SawhTcaQnav7UMYLBy4j7Xzdd64xfR0mdnre/iPf7njaWMdRdRr
	 fBYzyAzz0w22862hoOqxBc0Jf0UbKc3Gub1jOaYOhZTOaKK0SpuchnHqxdpdjr+CXWVbC
	 rzV0Aoc1/yErHaKi5ZFQPRhcpzHCucDTQMfNCORBhUAgRoMLrHLIYOrZwD8Moec2ahg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871086;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V9Ld3+rmgZRKlnRRLsxH2YxK3Bsw7ePPrLRpzMJIV+0=;
	b=WVATkuhF9QZom4LdvQl7ujZr0YHCZ2Vp5aa3QjR11pNFjMtUIjRx2vto+1fNjl6KNDyy
	 KW5QAmgruKd0IyH7vdQejiUY014bpossrDc01IFXpYOtfIqe4f+MKhtX1GFm8WaZD3uHh
	 SgpaqE9pK/DnjMe4+9FNTFSEuGtE//CjZcZSMeXBCa3G5dVMA0euAGQMFyweir7gDr/68
	 mZZDJdPg4CxwXbkTS6USVCnNzJipOj4gSV+WdgJU6IguZv7vfJSBYq7v0YTiMypaG6ggc
	 5gchodexI8k8w4P7vJdXN3s8KKHWrx5l6HgRZeqlY4VW6522la14YZsxPgqt6/ErMoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdNuBMvt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5803D606A6A6;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdNuBMvt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871086;
	b=yV2jfFAixSrrbJmuJgAF4zJOPg3UD4H1792Huo08UOgZ+cirkJmvadp+JItXbn9jCsyG
	 2kzbPSz+a9vQ9zYkroxfCsUTigYVNwdG9MYa74qXgiaLWLC2uIoBCrlz0c+TLumZpO++N
	 dXIJbm1x3BxfR8L6oQj3X+v6bvVmSx/qZlpZk96/NRSH8GQ3AcMG6Nz6agsvMpb9+vn6/
	 ZH8lYvU+vsPPCTqChJnCRrQmvt+jxfsKLg88h9XceEWBBj1Hxw1cRPcVPJqFsaCgXWKEa
	 WaiH/C0W0nWgSZQd14vLdT4OLk358PuH7G1nzgFu1Hk3K3mYGWSyKiVYTtdKtdfP7Gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V9Ld3+rmgZRKlnRRLsxH2YxK3Bsw7ePPrLRpzMJIV+0=;
	b=SkcaHcj54WXCNoiitB34de9/xuRRUpgokC3sKudVD95JcaTeli13dy5nVA/oXJC3NkIm
	 s2Di4cTmlw/jjaBL77/Gqcev4+P35px6365OvesJfHbGGx/tgYk25rufZOhG/OaBCpKfE
	 dWLcU09LiXtHSLLQXXhRe6hGdh/Ovv55zDo+sxuszqPGaM4hSdyGb70uvROiKPh7ANini
	 KqBR84FKQhq7rofC8dru23aZS2P8QfJT2TLPSEAEitWRJuqZHhaD8Q7r5LGk75+ry6tM9
	 a6UFBET3OS56yyY6Z9ay5j5FsKI746ypp7dc3YFRy2CEoBj6vT0uJMCcrhmx0KUG2Zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE7931F008B5;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871086;
	bh=V9Ld3+rmgZRKlnRRLsxH2YxK3Bsw7ePPrLRpzMJIV+0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bdNuBMvtbAnHHrpN+SuCdWSX1rT9otF8+kPz77PROaXfjc1HSqacQ+UKW4zvEaksf
	 kV6VkC/IJNBkJG7cChSo9AmSQcEhG0oP8Vfgy/yLQiv4jwcWmhUkA8X/pqgL1fFGaS
	 rGPvOtcc+cqYEdpZBE0z47Lc7QRXtXGCAyh1rXatTH2yuyWZDD2HAgTgY1/111an5M
	 YF8uAWDVfdK7wgN1wIXYzoAFPj0IqntRUFkFelmhLKIYZrHFPGAniSBEIKOK1ePFSr
	 1//h7t4uJJrBFyLDiU4pptAwOfXcnQZqtnPwQHLC+0a7hdLntWfC6PPPAwcD543MFM
	 gDo1XUSOaDbtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5BA4E56369;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:08 +0000
Subject: [PATCH v2 10/30] libceph: treat enabling EC optimizations on a
 pool as a new interval
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-10-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=4620;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=RG/96Z6sAQvXbqcOXAXgSd19tWABVa6mGLVoYcFgnyY=;
 b=yVWl5RGutgpWPrJY8yL+fqNNTHyiTHkNHHgkCQ1Nu8wQBRtBCu05u2rrjBjiF6kSMsq5AZU1P
 VgUvwYs73lWBL1Zc73wErwFCDa1zNSPB2zx9W+5Z/lw2m3HB6oIhj7S
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

OSDs start a new interval for the PGs of a pool when EC optimizations
are enabled on it, see PastIntervals::is_new_interval() in ceph.git.
Resend requests then, as for the other new interval conditions.

Written with the help of Claude Code, an AI coding assistant.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h | 1 +
 include/linux/ceph/osdmap.h     | 2 ++
 net/ceph/osd_client.c           | 6 ++++++
 net/ceph/osdmap.c               | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index ecaffed2db45..7b8d3df2081f 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -222,6 +222,7 @@ struct ceph_osd_request_target {
 	int min_size;
 	bool sort_bitwise;
 	bool recovery_deletes;
+	bool ec_optimizations;
 	struct ceph_peering_crush peering_crush;
 
 	unsigned int flags;                /* CEPH_OSD_FLAG_* */
diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index 20061559b1f0..78800994a383 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -323,6 +323,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 234bde5c667e..953c3c722b49 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -453,6 +453,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->ec_optimizations = src->ec_optimizations;
 	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
@@ -1653,6 +1654,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
+	bool ec_optimizations;
 	enum calc_target_result ct_res;
 
 	t->epoch = osdc->osdmap->epoch;
@@ -1699,6 +1701,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);
 	last_pgid.pool = pgid.pool;
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
+	ec_optimizations = pi->flags & CEPH_POOL_FLAG_EC_OPTIMIZATIONS;
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* an OSD drops a read that it got as a replica in an earlier interval */
@@ -1717,6 +1720,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 t->ec_optimizations,
+				 ec_optimizations,
 				 &t->peering_crush,
 				 &pi->peering_crush,
 				 &last_pgid))
@@ -1752,6 +1757,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->ec_optimizations = ec_optimizations;
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index f625c0e5cfcd..8eb3f2eaa4d5 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2652,6 +2652,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
@@ -2665,6 +2667,7 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       ceph_pg_is_merge_target(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
 	       old_recovery_deletes != new_recovery_deletes ||
+	       old_ec_optimizations != new_ec_optimizations ||
 	       memcmp(old_peering_crush, new_peering_crush,
 		      sizeof(*old_peering_crush));
 }

-- 
Git-155)


