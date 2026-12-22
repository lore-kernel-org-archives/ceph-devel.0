Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955802;
	b=5thy0iifEClUo8rXJBbw3tvAojHur0IeIK2U/ZDFSCP+/IZQf1sBGCW6NIOqNUWCCL9b
	 +UqNDiI8ch3ylEjc/fv8D7x9c8C3ip9+sI9RuAkadTqPPTW6IWrSjJoyrJF5tfembbhFK
	 OIHQmw8h8UNrOuCPKA+PAtlD8lePmxgGYeo2ufOGJEoLcZvjMTEK0kYdKOUbWL8uVOt+z
	 ZxBooUzRA01ZyLYsUiQDLmj4eCI2zHIo9BTHoxPip5gPyUx5zUIZqNQIRvdKd83ab2JGo
	 hImC6y5ohUJrGj6Wc4WCqQiKcCIHqAnJZNRBxwhYNPUG2ZlCSlubSnCq+bkejePOy6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955802;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IpL6dtZC2p3KU/F0CUH8yknU5oCuBCSNA2euivTBGys=;
	b=B7eRLiKjDMJnUyH/Fae91ykUmDPa5+NiYTo4jQEHS5CMRE1u/pePQXMRCzzltFHlxgTN
	 d8UMkEX+DHXwpesPzCByPY66T2GTo2KCFpjhcZJVo6mwb1O8YHvFSrkpwJaBeyIW40TIb
	 jekHoF8lcB/TmF9Aj54RL6pv5oBJXzJ6DmjhANTbflXoeW95tluz59WtLXHc+Letqc6aG
	 1+gIkFl3cL58KmbqsIbwttOqBo9+SKW4n4l1gW4zf8uJcnuwCtGksJ56XBeXSnF5s8Rxz
	 3DJla16Ex1FYu+W6TlV0vKUQSSTYyfQ+AjhK69jKC+iTDlUvydH0o/F13R1evN+owog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpXvQDDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28401606A69A;
	Tue, 22 Dec 2026 16:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpXvQDDX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955802;
	b=G7TVNZEPXlwa36OCH81BkjHEsPY2q6E11vGXT6Unh0dMH+1gnD3OSgUEJFGBwDXcDemJ
	 wUDnWkJA7puvND8aK6ImGnF2UzoFW2cqkEQEhP2fRrYRhH3Z0hjJopgH9kjNjb3s7hGrW
	 u24DJdZX0gKSSZ96VjkA1YT5ml+lPT22ys/95lK1gJBSXcixP4VF4yFzPJN0anz5dIaRj
	 zs6JA2gcF4lQxsiUDaP538DrF2AQj/0Y8fApGOkNntbxEz1S8CDZLiSdsUl0MRbMrYcSl
	 /Ysa94LIyrVe+qT/Zr0kkLXaiq3mwnwFQEKVZCmuIOu/DFNon5ZGFxlP7OPMKTHzdkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955802;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IpL6dtZC2p3KU/F0CUH8yknU5oCuBCSNA2euivTBGys=;
	b=Ox4J1tkkURUROGJbl58qsZNvFjUtIFHsfsT0bChk+oyMjqFWTrlaV2qQF5tNBL8Xgh2h
	 QTYZLNg6Deb6rg1JOcvrLeH/X+bqkNWbzgZpiq9dQH3GYPbe2DzzQZ0xOjDdXL7KQA7k8
	 m8FKmJrQJT4u/5VTbXtubPTdMc4H8scMZQ4UZNzihJLC5tOHHry1M3XvM+yLyRCBl93mj
	 3DSVuC6MD0WPE5M7PpKE7EqNKg5fbCL5alHwH8S0l7T+TR/h1SiQThrwplf+OgdpWz6rf
	 ESSr52SifPZ+g80mswenKCzbDyQAZyVk7kbTHE8+5KtluuGx2hBq7PB04KSyL4WKSlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92AFA1F01810;
	Tue, 22 Dec 2026 16:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955801;
	bh=IpL6dtZC2p3KU/F0CUH8yknU5oCuBCSNA2euivTBGys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RpXvQDDXcyzYjIxlRjxzpWFKCO8nYqYXSPXK9diRkT2pbtN358n3xi9DbJ+0hGNig
	 71CYRlRQpM4zSckDTtT7Kgt9ky2cksyiCJp6roeVmiM/06pPCA9mGwKBMC0o+Ryzcy
	 /MTbtDL/itNGhaA78UOjpH6tDZFP0VKcwU8C8JcQksTE4da2NG2QPOXufzoeGMlIPf
	 1/9BcdS56RB6sTTrngbR5Mp+olhrgXhBECV9NMmF5G1E14bQG22EWX2pseYVtsrrfn
	 h3grZMNu5rDsiY2OMUAznuJMOLWsqou/ILsyXtwjkNUQYp/g1KTzqKo+cMK1WdgqLE
	 MWrCJAhi2sjuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF124568D3;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:26 +0000
Subject: [PATCH v3 25/30] libceph: count a migration target's full flags in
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-25-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=2673;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=h9pwGjxazXqZO9b4iMQADtqK5ly6Ly7UBXafmit4EBc=;
 b=ZcRszPLKZqZ4Hpm/Ahyb9oJDSYtn7UgcIiQSjtpttWjrstTSn3yXXuAaEH+74cuqGm3dVIFWo
 cIpRXGjuyXmBpDr3NvEU0zy2Hqo2srk0QCpX0EfHhS4wxrjfmC316xh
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
index 4cd5799e18dd..53745f7aa9f4 100644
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


