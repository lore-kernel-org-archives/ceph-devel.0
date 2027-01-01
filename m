Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827600;
	b=ey3TDnZyWtEMceQrDZ0mykz9R5brSBRCYH+lGWWwM6Vx4NuzUVa1BzHkqbQ0LBT6ZACT
	 9sI/qeyW+3SQs2Vec9z7wM+bBXeWLxbW40l/kEaBAVBkxZib+Rdi/9Z4JuHFOUwY6BDev
	 6jzQQ04avvzne3STyn8gvGB02Y2B7UbPOqMfU+QtxPJdwJfmxVa4QtlqispEwJOkOua9L
	 n5sVvIU9ZWGSh089xI6xPsX0u0dLezDXG/U5WX2WNMSBmalJybYo5Azymenpxk1S41cwy
	 ogLpFoPCv2Nxe8Tj7kwC3P5SN3kjzZtS71IeVmJflERQWlLLiYKyoFHbDvnvUP7abqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827600;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8xY5pTWhsbwACBmQuyveGVwwQnlaf5hi7cOKcoX9KpA=;
	b=WxZgJsAPjBTcQbzaZhFwQuqjtrCgMKHmmEcK9B3M8z4/1jgq4Y/Rmcz6ux/pZoDhuGrX
	 6gbpKucT/XkcbWPeCd0/ul3b5a2V7gvfmEdqQAe7wk023Q1B5xRRtVBH2d5A1aBAtW1hW
	 rQ7NRcuPQVP/m46KOERLJTASsdpdKFs5aqoi+REUA1G+UAHqBCIRG/mAeUQrfymBEjhvn
	 4QqprNPS4SLNUA/4Cv7lrrmIztXsH/JW+fIhyQopbzna5mmz0xbG1OIkATQZSThUlRwO9
	 G5+kO1MINztHwZxygIPOA5Pw+4ILO1SydTMzgmQYCEBqi2bHKbie/x8P9oxWGZebfYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpvVyBnI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1120360A5BD2;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpvVyBnI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827599;
	b=GYIfFLZJum9p5NlZUX+jwCFEisNJMtKirzYe+MZ7AqvA13WG6R/ZiwrCSoUMm4vrvVl8
	 3tbWm6CMPN7FRNpxXHblo4VEwxytTChFjfLvYBQQW0HFn0p6WPuxAt1xO1ak3ooeB/ueJ
	 MHXrwrQVHeYtixHifbLwLyGo6dv4A1tHQ0S3IZOSmgo7iGgd2lbIGgRTFk3/+J5BZ+5XX
	 lYazJg3/CxaWUnEv3Apg8Z+8JQzF2uh4yQ0FM5pZupg9ufqHTzjqo/judnVOqwHecut9w
	 0yAbpocw/dn++HuIdVi4lj6zUO+zvsHOgm27dXpDwm/FoZIWSC2hXgwTb2BSzCLKvtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827599;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8xY5pTWhsbwACBmQuyveGVwwQnlaf5hi7cOKcoX9KpA=;
	b=qxhqRmpfdHXTlfOK/dxG6Nl1IyAWunU+s6NTmxrUAKQS066zTn3gjCdCYnlSe3+hGNRX
	 CoZS4jlFXZFfGwHZZNW/wfWov+bV1gm3m/0RCHiLwiAmhp6yAq2+bjWQKCbyNq7d6d3Be
	 lVc2r07nn3oOw9147X57wJ1bKupAbSa+J5UNJ1/vIErMQAskgFgw/12Gbd5pHUmZhZ+4d
	 Q/2TeaQudJwDAdD0buEvz+gbRY7o0rFpDPEp30D1kfUK/TetZfb8jsc0C8qFOAHSPDqGF
	 ARRu/E47oos57ehy1eVgh1HvGfMwrvXyRk8CleRS6sbUihD/lrX/SboBwibjUwbFoKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CA571F000EE;
	Fri,  1 Jan 2027 18:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827599;
	bh=8xY5pTWhsbwACBmQuyveGVwwQnlaf5hi7cOKcoX9KpA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mpvVyBnILZRHzm1SIQAKD460K/Hrb7nd1zqzDKoIDDDIIzDliCVb/XxECc2d4y1ns
	 e3RnvExqMKxhEQg7f3kdhXATqeRqnxCmKs2/IHxis/PDNgp34tjN1pRDcQKonWr5G3
	 NvCqghHON8P8PNYjpFsgRZN3SCRlZvvBkehT3TkRf3QShvrdeM4bKjICxxYoCn63ID
	 pQiyf9TXAc164SfUVDjX4IhwhoM31rdkC9DH2c6JRh/MAQ8Wt4c3X7cN+MjdzL50Z5
	 8C34ybUMetT3D+DY/0M7+zQnzjwiJbylT8QfDnM316Ajguzv0EWQ12axb8NOTZSEpa
	 9OBWJHP/706IQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4B6955168;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:52 +0000
Subject: [PATCH v4 25/30] libceph: count a migration target's full flags in
 ceph_pg_pool_flags()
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-25-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=2673;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=+z0N/uijqrC3ybBPxuqmfHQKpQ4o2tA5bJfQDX7+IK0=;
 b=ZmSDR8mG6UiALOabcgYGOidsdDjBNSnhVXKkZWLjJAkevHpc7nV1Mf+enrvpb66PqbKBpENTo
 GL/V5U+d52LCyFFFApQkl+6eu5+MOzeFDsfKk1Mf6JQeavXGKzkifI+
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

ceph_write_iter() fails a write with -ENOSPC up front, and makes it
synchronous when near full, by the flags of the pool in the file's
layout.  After a pool migration that pool is the source stub: it keeps
its id but none of the data, and never gets a full flag, which the pool
that holds the data now, the migration target, gets instead.  So while
the target is full a buffered write still goes into the page cache and
fails only at writeback, where on a pool that has not migrated write()
fails.

Every stub of a migration chain names the newest pool as its migration
target.  Add that pool's full flags to the stub's in
ceph_pg_pool_flags(), whose only caller is that check.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osdmap.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index bc0d8d17dc67..54c913fe694b 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -775,6 +775,21 @@ struct ceph_pg_pool_info *ceph_pg_pool_by_id(struct ceph_osdmap *map, u64 id)
 	return lookup_pg_pool(&map->pg_pools, id);
 }
 
+/*
+ * The pool that holds the data of pool @pi now: a pool migration source
+ * stub keeps its id but none of the data, and every stub of a migration
+ * chain names the newest pool as its target.
+ */
+static struct ceph_pg_pool_info *
+migration_tip(struct ceph_osdmap *map, struct ceph_pg_pool_info *pi)
+{
+	struct ceph_pg_pool_info *tpi = NULL;
+
+	if (pi->migration_target >= 0)
+		tpi = lookup_pg_pool(&map->pg_pools, pi->migration_target);
+	return tpi ?: pi;
+}
+
 const char *ceph_pg_pool_name_by_id(struct ceph_osdmap *map, u64 id)
 {
 	struct ceph_pg_pool_info *pi;
@@ -804,12 +819,22 @@ int ceph_pg_poolid_by_name(struct ceph_osdmap *map, const char *name)
 }
 EXPORT_SYMBOL(ceph_pg_poolid_by_name);
 
+/*
+ * The flags of pool @id, with the full flags of the pool that holds its
+ * data if it has migrated: a file layout keeps the id of the pool it was
+ * made for, which is then a stub that never gets full.
+ */
 u64 ceph_pg_pool_flags(struct ceph_osdmap *map, u64 id)
 {
 	struct ceph_pg_pool_info *pi;
 
 	pi = lookup_pg_pool(&map->pg_pools, id);
-	return pi ? pi->flags : 0;
+	if (!pi)
+		return 0;
+
+	return pi->flags | (migration_tip(map, pi)->flags &
+			    (CEPH_POOL_FLAG_FULL | CEPH_POOL_FLAG_FULL_QUOTA |
+			     CEPH_POOL_FLAG_NEARFULL));
 }
 EXPORT_SYMBOL(ceph_pg_pool_flags);
 

-- 
Git-155)


