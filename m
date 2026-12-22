Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955788;
	b=vSPhXqzOxeEditB3qHBnjnmFyXOAi4zNWp5/EyFyF1CU5uBysoeLvotmE0uSpo5PTFHI
	 1CQuE0LFdJWGIFEnPc95nKgKfPqklahx4OXZDv/nB4a1thqzCULPSJmI6MWqXWm/i+Ksf
	 VlqHpmiTnawqijpPjoGz8U/aPMQKRDDBTrErEoAqO52SMesyquk7pi6A/fnYvTLiseRXN
	 Dx3f2dLF8rMAuOqgzZkVU9DTXla+ohLN6gFyJt5UT6NU13mjGGke+WdOr0w+V2NQNk1TZ
	 3VB2/vktcIwVs1C8o2HXxTDCLk8J46GmR5TbgydV0JSsSUZrFG0Gwh0siTc0CL4o7ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955788;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zy7mYGDRRWAWa/auTGjdL6mheT9dzdy8bs0Bn7yhuLU=;
	b=192UUSUvSIAmyrjP/O/lPa7hq4lx49yvd/5gJn84MZK42DvHdRvLuiU/3edmzO9Sctne
	 zyilKOJL8BlZ0DSl24GbyrH5NxK1Po2diRY3Mu7dImXyT4qBOyuUId/IIG9fwKqYDnBxB
	 qGsQaOIOPKrXyoBU95fjO0F0HrCKuVsdGg9OC2TGBop0wny124sh0DIwQZqIAs6ZWP2jB
	 Ffu6e7d1wSheNzYaLpc3GimTMRx/3nbcgRrRsZBqA71ev8SzN2owPU9zTAM/kBE/6I3IO
	 W+f4iWRBHfB3DWb2zFexK7meP2z88idBd+l+KzRY+HJjd42ZSkgODxvB3v1QYY0jx9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT8UEacs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE6F606A33A;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT8UEacs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955788;
	b=kp+juDYKzKtYhd7zQ7CaFZFSMsPeg0221kUmzC1lAngErl6TODlkc5lqRy4hM5vJUSlz
	 O3nsYc4q6BlqFWVYz8BwiHSPZczmkDlqgDVNg9QsTX4bBp0PXGt3D5ygduP0WL93sJYCQ
	 UcUc2DAEYuGJRg8yf5ikS2aTfUpAJPa/7kMwWrNhubSTM8DQpnAlEvg9/BPdd0M5MLRdK
	 5bh7sWEqrGdUhNzXVa1njiHOK+w+b6AIzuJtNjg7W4glp8KbaxTxILmq+Cp77evbfHERN
	 qpJje5xr4z8tPULwl2lYqiBfZtJl4YgVc+scU8PSGAgjDxXCeoToix2v0LNQeep2ajw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zy7mYGDRRWAWa/auTGjdL6mheT9dzdy8bs0Bn7yhuLU=;
	b=nfdZK0XwIqVZOlPkLqi25A4NukHT6uR57Fbf8L5i0fQNPxYUCvfU+UZorbmv7fgNUAbG
	 yrSaSFcHr6t0LEslVTH9g8ra7x90UZa/to2PDHB2ZEf3vu7rbPsijXtKEWyi4GpZoEK3q
	 VohVmINwA4BQMjNsUxvFhyB+Who/8uM+BDn66H0CD+GDm1x5DKXlIBDg/UIkTsehw8axq
	 fNgCt+0Z2QhG7PAWNHE+ki9PX8BTqHUsMu0vXHQgsia13BOgcu1ayRG+lreEjWuBVHD5a
	 Ha4K2ECg0ZW8AFiooJjS+eJJLFT0eOdwcoq1YOH6TLvzVmX4pxIwd3LFwQzbb+aj7Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F7F01F000DC;
	Tue, 22 Dec 2026 16:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955787;
	bh=Zy7mYGDRRWAWa/auTGjdL6mheT9dzdy8bs0Bn7yhuLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NT8UEacs4kV/9lnBk+N7NI9O1kvq6F/eHCDZh+RZSWVdHJL49jICq9M6sPMV6hAwp
	 VsKSEKsu8UBTpza+1SX2uPwh23BXtfKY2dp8ERTnnZj7sXRo5XmnbeMqFkkYQXvBUX
	 6HIQnISiPFcTtphSQvGYLk3OosSiDopT6ZpvgfYRTnhWjhmmvBw+J5w++Iib6zC2vr
	 hmyObqnO11p5pujads1LLxtxmlUpYLKi1rCSkMUYRJVq8McCt7oop+0NtPCrOI7gIM
	 i16lcDbdTToZs89I2lWnjLnrzOg0htyzgbbVycqxVOlIisT4Q6cJ1sf11gxvE34MdY
	 KBaqsNiD8hV5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F41425687A;
	Tue, 22 Dec 2026 16:09:46 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:02 +0000
Subject: [PATCH v3 01/30] libceph: check for a new interval for a read sent
 to a replica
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-1-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=1474;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=H9duC0Qs5uvZ/+6P5rASTkaH2C+QIv/jqvL5GcdmP/0=;
 b=PSZjMh8opvUsHUqFktuc1Viy80QjAqhE0H5Ozn1sCv2p8Aomrcj3dA5U85rNpV+F/R6OBJmhu
 chbGjKdmbSgD2YYI/M/yLPyCGf680J8Ljn7DVLFK0ha6EseeUmwrxh3
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD drops a read that it got as a replica in an earlier interval, and
the client has to send it again.  calc_target() looked for a new
interval only for linger requests; any other request was resent when its
acting set changed.  A read in flight to a replica when, say, the pool's
min_size changed under the same acting set was never resent, and waited
for a reply that would not come.

Check for a new interval for every request that was sent to a replica.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 3de4da9f2aef..e52b5966179b 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1678,7 +1678,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	if (any_change &&
+	/* an OSD drops a read that it got as a replica in an earlier interval */
+	if ((any_change || t->used_replica) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,

-- 
Git-155)


