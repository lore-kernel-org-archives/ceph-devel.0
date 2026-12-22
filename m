Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=EdE1XOHDKzEqAX+4lVeWjyovezApSZIOVGm6pRsCRW8leCN++iVik17Vw85tzKfy2ivL
	 UqMvIJB1r7HEUhoPZvUNv5/rvmgQmG4VA6iVMby6AJ9rrjXs2VrPWxKkO1S3u6uBRLSEl
	 lDwpvXr6FFXbkIGbTEZrNHeOTvpipeEHaww+WekZ+WnF9VDIaaz6wr+/LRAnVQU769I9s
	 WlOgNebWMffsVg47VEDr32f+tMx+17JLMDa/SB5MUEjLBvpGVawFhTCMwuG98J5uDEjA2
	 Zi9g1hw8HFw54ZgcTjM7WwtW8Bt2jSQWYGEBcq61U+S8DGh3eBi/Mwwmlc7TY7gJuTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MTnfAiA5tmNuQnF4fYiSBLF0hykjc5dUGLIAvwLz8hA=;
	b=K8qdE5G/nNdzESmO00ekw/RY582qwWETvLogU7f+XC27nY5HV7YqWpCho2hQPTO2qBQp
	 r3dhTl4COlvi2WY6tKu9Le4Bd2xlQVo2SZOg8XTwU3BQIOsbaqmNVj8uv7Z0V2CEcgqSy
	 /YQuVX0RjV4Jyf2SH0CHzndVFcAUL+53fcHDsY4MAJXO6d/mtTHSzbAX2CxbPB18JoL6m
	 VT1H+wyQqC2qTnZki6o9lQko7cOX/4UgPRZk+AzkFY/fmDd9929k0x0E4LhwqSvWaDzhS
	 c1MZZ+WUq0ZbTGXD/JxGw5+K7XY3B13K+DX83vfk945J1vQPRMi/Bz4iIHZYpuZ41+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyVrRyXc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B146160A382A;
	Tue, 22 Dec 2026 16:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyVrRyXc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955794;
	b=xWttY1soJiro9CY+nLbHg8eXSIQzkxsgya2A1T8eYiaxlVtHc4w5NJGrgx6stPjGm1N2
	 9YcCMQiMURgjIcgwxP/oAtA9nIOl5JkPguNS4SlkC1JJ08PxEywKsfUqAVe3USkmr77Ba
	 8GY53J4Lou0VYKgmwrQittYc3cJZnPZe1VbhYDAvHWAU7Zs1wcQbHFcUwy1PnrxFrcLVI
	 cBahvR3+aoB7ON6mXasxYdQfLUSBqIO4bAmw/7kpKVrhIhDIFRKe+Uh+1QxLWjHHFJYPX
	 ULtbiqZcIEbCL8IKcTG1f1Meu/G0+vtd0En2yUTM6mOYFlxE46h+End2scljHFCW2PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MTnfAiA5tmNuQnF4fYiSBLF0hykjc5dUGLIAvwLz8hA=;
	b=G1d+lORPVd0RsSdXeGfnZgtfT+Mm+cmaKR6hu/fqSfZKdDx/+kwWiBT19sA67GkcMAb+
	 kqFymbGTwFODxD/gdWwzM88NeAtoE3hHhcgjXr94RNAF7x6S/oM7ZAMrKqCfK3fvr9HZH
	 1KecGGFrPYczVW+K4oQp19CQFDdHQomehL4UBd1vZ1WtbrtE6gx5MeZWEyjbkBHy16ur0
	 GyboYvgcGyaXTC5xfHg5rkl+B4MHmt8pQPKu5R3oh6fe6Lu7k7+BmRw48w9g8GTqSAeXT
	 tr9LJHIT4kVtqbsMDyFv3FLvw2bvxNyPuJLmJK2UbCLLjKEjH1iKtA0cnJ1lGgJa1Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 724A51F01544;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955794;
	bh=MTnfAiA5tmNuQnF4fYiSBLF0hykjc5dUGLIAvwLz8hA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hyVrRyXc2iqnWrNZ9phfvz9CzTat4f7pZsw/lBRt/b29v3XlVhTA/M/CsU7yTxrLw
	 oFSFJ0SyaSNltWooRdqKJZ3+Oi1CHMkImLrllMKuNXT+8deDKBht+8ztGgTQKuJiLg
	 r504iF/x45KPTj7PYVgyvrNSjRJYecG7VWeQrLLePCH/mcVVMnl8Bu2Gq82EHr7AWT
	 a7HAXyA7j/0Eaawo2Oz8Pi0WePpXx8nTAUlN0yQU7ai0mxuqDS/jr3wka56FlHISAd
	 a5rGeAx20yenJWY9puK6/12EjhQOQ/P2Exv1fXp0sqLqj+2smmK32MYpoNfa3w2IDe
	 s6uotCISRnB5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3460C568AB;
	Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:15 +0000
Subject: [PATCH v3 14/30] libceph: show pool migrations in debugfs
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-14-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=1393;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=imtfKxFqfF6FS6UyqZwBG6fGjGlT40iwGGqE2tqVtFQ=;
 b=C35Yh8Gf3PSeH/Brr0uaBfv0zzIpLBrBP/8oNLFkuKs+mqB2M5t04udYVTz/idAMz6q6GXblZ
 Q9QlRAS40KvDCqXUXjBCBC679OFg0TSYUEotvhMtPgWO7UJFr+9jTsU
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

List the pools that take part in a migration in the osdmap file, with
their source, target and root, the lowest PG that has migrated and the
PGs migrating now.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/debugfs.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/ceph/debugfs.c b/net/ceph/debugfs.c
index 20674e5d2711..9eabaef888ea 100644
--- a/net/ceph/debugfs.c
+++ b/net/ceph/debugfs.c
@@ -83,6 +83,17 @@ static int osdmap_show(struct seq_file *s, void *p)
 			   pi->pg_num, pi->pg_num_mask, pi->flags,
 			   pi->last_force_request_resend, pi->read_tier,
 			   pi->write_tier);
+		if (pi->migration_src < 0 && pi->migration_target < 0 &&
+		    pi->migration_root < 0)
+			continue;
+
+		seq_printf(s, "pool_migration %lld src %lld target %lld root %lld lowest_migrated_pg %x migrating_pgs [",
+			   pi->id, pi->migration_src, pi->migration_target,
+			   pi->migration_root, pi->lowest_migrated_pg);
+		for (i = 0; i < pi->num_migrating_pgs; i++)
+			seq_printf(s, "%s%x", (i == 0 ? "" : ","),
+				   pi->migrating_pgs[i]);
+		seq_puts(s, "]\n");
 	}
 	for (i = 0; i < map->max_osd; i++) {
 		struct ceph_entity_addr *addr = &map->osd_addr[i];

-- 
Git-155)


