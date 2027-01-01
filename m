Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827595;
	b=pcHLc2dswAZg4cKmtfCIBSrnrlvWRR9g+K3evqTznM6o+XsP2Z0Z6xXApa7fkq71gmGV
	 llcvzPdkbbJBjtfxZtVy06FivGr4KdzpAuuupuFICsU0ldg84TKu0OHdSLVcT3FyEPPNr
	 bVSom74C4C1B+LGW0QOooIXVYGKERz4aycM0MIRIYrkLGP0FB+ECyfBczmxp2wM8Cep6X
	 437t2f8QsHHxS4aRANY67C0cgKxMliK8NFW5mLNxu14rgy3960H95dQdLtU6FOCggJnam
	 KJZeqPBwY1fekhiUpOSXU2Lat1vbhte2C/clPSKuyQHhnReffG8XjwuX8nW+0kUDf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827595;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9dNGnGSsMwdk4GyJnAZgmkj/MD8eSLJqOMxAihQEPaw=;
	b=DQ4h9WvT1e/h+3JW9yhyuuXoeMxO3crMPuXYK8oifevOpG5qDYaSdyspD1dOhI+9nuHE
	 beJ+gjD+KPe6LuqHoX8UNdqmLzi2Na3NxNOSvgG9qNb+xtyHSwRGhmrtfPHwGHfuoYEIP
	 rBzW41197fK7JZKqw5PLwc2W9ij1g8dupB2pKFdyqRWkcJ5dtlWVD5EV21reh/NB3qRrS
	 nBwV4ZjOablm/tnT23EZ4PlKted+tghA6kVOuJ/UNxB/ewqIDx62pm47o3x5G0rL34HRw
	 AbnZTk+wDU+wjD7X0k0+yqvbVnwNgW9ckLkNJxSKLYJvleNEPXxn0Kg7nA3+tfWjOUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKLwRgpX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040BB60A261B;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKLwRgpX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827594;
	b=pPhSgge+gtl/Q2bATZCLoEHZM+vtEXk9flx6He7hqNr7ore3s6gOaQcA3JnKw/rWHpL/
	 an9xXMHG4Qqt0U1kuoDu5XrXIynrSCCG1dv3nAWPaEODWSKzMQ18Q9guonJh6o0ZqrOP4
	 W5kv6FkMwLPaC9lIcU3IwcmOYWtWQnKACNPNn7U/qGHHqj7NE4hSNKwh34ZYlqZhy80wG
	 al6Z0nx8Q3zwYdV/A6rcYEb9afr7qu4AxX2T4L8aLBHSevtNoc3cIrG+O52r19j0mzQOE
	 6J6gW3MxBdVu8leBle7rtQHvpOtsBnjQf7LvjkLBNw5fI2WbeAieDSuYSgdZbeTd5zQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9dNGnGSsMwdk4GyJnAZgmkj/MD8eSLJqOMxAihQEPaw=;
	b=HFnPdnERY1pbYT4ZS/HdAf/zw9d/+5wa8SHAmi9aBkQWOUVR6+S76ktCjPVS/MQtRmZ1
	 Iw62HkgzugdMXjxDEt05IzXIz1df8D8zUUTMt4K3Lj8aP++Gp18kW8siEroKNniolHnx4
	 eNQc2ehdnBfpY520EjlSE9aSYkcSlKxmZ9Tv6ECI3dyzSz+5ZJcox3WyP4jqwtcZvxD6j
	 Tp5C/j2wpN+GrqLdn/GABNlVN6DmaO6YCYfY0tuHNbhGXfI/b5A3hYS4gPFcUZugFCiDI
	 lQOgaGkFulCaNeJoF/VxS0fSU4cKivOWgXiQCth6He+i+5bcKkw2ah3SMsO/Yf2y5iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45B501F000EC;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827594;
	bh=9dNGnGSsMwdk4GyJnAZgmkj/MD8eSLJqOMxAihQEPaw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OKLwRgpXXJdoMqqBA2uW7iSvvSBBlubbNfmxdCVw7P+XKXchSwngkY/4Foszmyglj
	 OTHmoH79D1BRNL+NeZ9SJja2GkNDN1QynzxsCfGGUzE6ZkHbM3cyeW0Q96doNO5dx1
	 NHogAbtr9mnJilPyPwQ9mhs/Dnju97bojPLoQv0JyLuMK+gU9Oc6O+tI63QZZjfO33
	 ICg+xtGMsmd+U87n/rMni2tb6LCg6WaWekva7Sas9NkDv+9wRnvCs981GukiqKPSTL
	 tUwSi0uDvoLMT57R0NUoCQhTzERIy5pLjk2vauq9ASYYbF2Yrcik46Q7k4ZaZD7NoC
	 oGQ9J4C+LdaNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF07A55138;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:37 +0000
Subject: [PATCH v4 10/30] libceph: treat enabling EC optimizations on a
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-10-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=4664;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=n7s0htHzBlxHFOvc1oIoB2MtNFIBFbTZM6CoCkmT3oU=;
 b=Pggemz3ISK31WBF6LX3hKU8Db+ICric8mxEgwEDacGhXWw5BaoqAOpvGXB8PpuprIXoQodJfs
 LLLdG6JlsLMDGOYWJPZgUkhHmJT7s49/6p4mo2UCKXAVzg1ELaZZdcr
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h | 1 +
 include/linux/ceph/osdmap.h     | 2 ++
 net/ceph/osd_client.c           | 6 ++++++
 net/ceph/osdmap.c               | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 6c09c6efac77..f70989c6886d 100644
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
index 163f52242f69..accc30ef84ae 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -454,6 +454,7 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->min_size = src->min_size;
 	dest->sort_bitwise = src->sort_bitwise;
 	dest->recovery_deletes = src->recovery_deletes;
+	dest->ec_optimizations = src->ec_optimizations;
 	dest->peering_crush = src->peering_crush; /* struct */
 
 	dest->flags = src->flags;
@@ -1667,6 +1668,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	bool sort_bitwise = ceph_osdmap_flag(osdc, CEPH_OSDMAP_SORTBITWISE);
 	bool recovery_deletes = ceph_osdmap_flag(osdc,
 						 CEPH_OSDMAP_RECOVERY_DELETES);
+	bool ec_optimizations;
 	enum calc_target_result ct_res;
 
 	t->epoch = osdc->osdmap->epoch;
@@ -1713,6 +1715,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);
 	last_pgid.pool = pgid.pool;
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
+	ec_optimizations = pi->flags & CEPH_POOL_FLAG_EC_OPTIMIZATIONS;
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* an OSD drops a read that it got as a replica in an earlier interval */
@@ -1731,6 +1734,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 				 sort_bitwise,
 				 t->recovery_deletes,
 				 recovery_deletes,
+				 t->ec_optimizations,
+				 ec_optimizations,
 				 &t->peering_crush,
 				 &pi->peering_crush,
 				 &last_pgid))
@@ -1766,6 +1771,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->pg_num_mask = pi->pg_num_mask;
 		t->sort_bitwise = sort_bitwise;
 		t->recovery_deletes = recovery_deletes;
+		t->ec_optimizations = ec_optimizations;
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		if ((t->flags & (CEPH_OSD_FLAG_BALANCE_READS |
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 05fb221f7144..05c633a6fbb7 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -2651,6 +2651,8 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 			  bool new_sort_bitwise,
 			  bool old_recovery_deletes,
 			  bool new_recovery_deletes,
+			  bool old_ec_optimizations,
+			  bool new_ec_optimizations,
 			  const struct ceph_peering_crush *old_peering_crush,
 			  const struct ceph_peering_crush *new_peering_crush,
 			  const struct ceph_pg *pgid)
@@ -2664,6 +2666,7 @@ bool ceph_is_new_interval(const struct ceph_osds *old_acting,
 	       ceph_pg_is_merge_target(pgid, old_pg_num, new_pg_num) ||
 	       old_sort_bitwise != new_sort_bitwise ||
 	       old_recovery_deletes != new_recovery_deletes ||
+	       old_ec_optimizations != new_ec_optimizations ||
 	       memcmp(old_peering_crush, new_peering_crush,
 		      sizeof(*old_peering_crush));
 }

-- 
Git-155)


