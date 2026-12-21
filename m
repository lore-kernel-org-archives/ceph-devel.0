Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871087;
	b=dAdrC/zqzwIhyRbLtedthcF8k/zuj3Gq4m+tBFXpC2Z6RyY0u0rvx/EvVbYVsoy0EEfz
	 jqmVylfHHp2kteQrnDjXs+fPlgmhoIMiSG69uUtVGrDYt4TeBxJ7gswFStzlYcoKL1Aui
	 Xh9cKflVBgRI9A6GDqNAmAA9yKx5G+evI8/5NLNtWpyuDLtd2JevHDMjXxStuEKWdXJtx
	 bWX+6e0sx8VcGRKtGR/FAlnmT7jfiE9iJw4lHahZhkZr82CgWWXQgGbVWJURvB7tg0MpS
	 XIeWyNVQkmmNJKNhOmdbdkdwzvBdQTpFsWJVm7Q0AAbQuC/zi5ydvzhz5YqpIfocqiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871087;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCSd4sGs1p4eGlSlISPI8RgvkLx2nGFqVJ40/rtbSqA=;
	b=jQPkiDe9mah54ZdaSZ6KuzeyNyOyUelE/BDBu1hz/lko74euRo1gklKKuIxcHCCY47UG
	 0s3pIlu1fwxx+YegouBRrDYUfN/B0eGauXb4riBd+w24B4ROx7DJdnKmTrgRR7nh8decT
	 CQD/XhS6p70lerLZADRb2S4tRNtk/Rgug8ifnSIBQCL6WnubKGIckyyjNdbi1pJ+4ssWk
	 zIRIHER4y0BGkSqtih/jaDiGsrLhtPgfntJUD6r9fiPi/6LlRX/h2XWMIr3q/NlyV4TM5
	 MVIKTLJZlNlpqaMd3el0QEziaN9ZPC1gQRD9cPsBd9Cwp06VK1rEVXrMwMEbH278Ulg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjg3Vq65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB3E60A380C;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjg3Vq65
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871086;
	b=mJVl5h0emoHqJuiAYk/w2paNeR7x3i8aM6dfx+vX+GJjnIC3YrDH68zcXyBRRTuj6e1p
	 C+dPdwst3YuTHFBLPqRxMN36J5ee6vFyLcKZn6aWLQwlZN8KEf6LEZK2TlCFsaC7zi6gp
	 zVzScUrBMMsbJdsF5j3mLb8dtqkue+pyKvQETlOuYNX3Z3PkGhf9NMBKf4qdNZS56mWOl
	 5tmrRiZyuFubQNUguNHQ8ii29GC8oVk6Wn3T+tF47Rzh7p3WozCns+vVvLxx7D3347L5x
	 KJpLWxHqQB3fqCEupGJuUl5qtHza6ellSRxWwZB6K++3I/XEj+aTeto47xBqwmDH3pA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCSd4sGs1p4eGlSlISPI8RgvkLx2nGFqVJ40/rtbSqA=;
	b=l81uMOP0tk44Ti8x794HrAzaPCemhb3SroWTfMv1a7RFeK4UWfYoC75GEaZEV9q70TM5
	 fDRHu5+cpjoIK9lALEcSx1RfdykwtijZZz1RNuqqeHOJvE+rZwdevmWwKqjLYINIYMwmq
	 IkWLAYEw705mSCUfpc64SADT47B5QAkJpuw4/cNf3twnPE97qI11BnCXEW/fL8JH9CDSB
	 53f1J/c+lT6PF1Q9kntDkVZYhyKy5cLd7MP6vgSFXAQ1KCr2iLNkN9nCNbGVJYZkZT+fK
	 9b/xB2RXbYn8sapOHxJtp8+LYvvsEbB/+E5LyrWJDiTH1V6G2ZkLwpnT5J//GPJ6Nkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF17D1F000DC;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871086;
	bh=pCSd4sGs1p4eGlSlISPI8RgvkLx2nGFqVJ40/rtbSqA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mjg3Vq65faQYFShvRVyF8XmSpuWkxrPMdz/IcA2oWTuY1UN4/ZdDUCWIn+XIrt/Ce
	 VmDJKW2Ma920ADmr4Y7NCzEzLUwLGwkAxF1gfAWwuJ6mW1QBAAVUJ6UMMT98n6NjjV
	 Qqt9bDXNnYmJ1wwmQLVHuEbO08kIvl350L6iQO//jxybLA9weFSMzsnw2sO6k4AIpP
	 m8hPRsFj/Q2AFqTnbuDwf27P/nt/YuNX70E8mIbtVEX4Fn7VUDWjDzsy/c2TLYDl4u
	 8le/9xkDQqGWYX09pr1TXEnpDem8TenOTVAx+wgLtyi2IzqRbuPV2RxJkA3E0xYVvF
	 gTUsQ4NV6RH7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C70156376;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:12 +0000
Subject: [PATCH v2 14/30] libceph: show pool migrations in debugfs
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-14-4de0cb4bf3e1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871077; l=1349;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=FdjuLwV0WeUgbEQbzc7w8awfT0JDM2JPDlhCbcKQe54=;
 b=+BgyTsr6zAXHbx1BdHzpsxp0SaNrO+Zg/X/3UbbYpePSogiqdRVF1SwOb7mdG765JrD79E8Ik
 n+J5QkvsuvECEWuPtV5hDx1YwoCU5oW1sU2xfLpWM7c4rNrVTPUJnjY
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


