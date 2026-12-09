Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823667;
	b=kExvIuVAqh8Py+zxJ1ShGb0QhLkP9n/VFK+hu7Ar+FjlzVpVCgmJfxo/cY/Y3BcLj2iJ
	 DIG+3xnS5sfw8EW8izwtEKS688k7IXXItaQwYgzS1m1Weumc/LYN2EpUCm+szY9J8OZXT
	 zbG74Qc8BfyOyKf9rY0XSm5xp3prEYbD+NCeukHRJImUfVHPcu50srAnSptVIrJUYgXUb
	 N7gJE2CrrP/bk+b5QUoJYHsG2KQNY1wYHyqLMOTg3eAJT65SzSuKLk2iQUzZIYIaOXtzD
	 Th952o1B3yMNHlVuoAAqQEsDZXrJPvKcLbOjxod66kFmKCe5AQoXBXJFvVz+8fNsaEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823667;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDFpL60VxpcXkEc2jTUK4U86FU9ggMj6anQFOTqhi+A=;
	b=Tu0m55WEhHIJFAvED10DySIrvYD+iWsj7F5+78E1ghf83YN2HG2zmZSQLLrkX72x2Nu4
	 8eC2oF80gGeHPwleJ+GYpVp/6An3E9/R4mgRKkH0WvzBiTy4SY8tXQwlGu5nezzrPwvT5
	 o8YJgDCkhvlIg6JwI97m91rfwab1LTS3g85UbYE+zYXoWeGYCnwO83kKJE34iymsOiqgz
	 r7BWdQVbKcafmeYaqNr8zXw0E0ZasTW3W6vImJPV4APDewpzIkBa0FRqhIGnNYu+Mekki
	 eY3UvIIt+kD2bkD9OYp3iX/Fx1Af8Ng+KxwTNBVtHR2/9freU7YxjVntnxuzUo+qcHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiufkNkw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF59360A380D;
	Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiufkNkw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823666;
	b=XDXPXzhNxWW7vqr0cP92ohjGgA6il8YnJd0xfWRV1IPx0lqJQi8sVphTy7xQAVDmAi6O
	 dxu0ntznxP5ReTh+f4ej457dGyH7dL1oYGA78jnJEe/64h9VNdjVsLskFUw5FLCWkFOMd
	 vYfrJ3jlOAo2wqHu+7WDigdO/MLsj4hQ1CE0JggcWWDd2UzGvj/U+Gv7Z276cf6v0scSl
	 5KWqREPpXS44yq84fceHDJJmjEPliBn+hgwhvdKmdtiEVdPk+39SO/mZPRwcV1vYq92/M
	 s5Ng3sMXbOPOC7cUz74nYjN7mLMdkmU09j87bSRMu4Z6+XEaixa3B9eGpkuAINCowJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDFpL60VxpcXkEc2jTUK4U86FU9ggMj6anQFOTqhi+A=;
	b=NYYT0wRrxDOVsz0fUl/E/mINXjFO7qzCdGtTkhE5dTfFzUot+XEvT025DuwcAzyW/t5c
	 0BDOY9yVyIi3tte/kDIE4bO1KDAdlA6iOnrqgDPBgn/1IFP4bzGvKtOfZa+aIrHtxT2o2
	 niRMD3S9EZpuezZF5qGG/5jcfbCLsZhjJyAan2YN2pqVPPdUCg4gbIu++KA27GcBL3EJU
	 IlVLoVb1hf/2m3lIiOjmHQv3jfQFuvhaEg92v4JjE/AOoqrrsCw1KHf4TWi7aMj1m0VlL
	 8NEQa29lc3SW4M00L75EUgeqsj9q4b78K21aLzcWFaZatR7AWLotyxdmfuIUdlezf0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63E491F00A1D;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823666;
	bh=LDFpL60VxpcXkEc2jTUK4U86FU9ggMj6anQFOTqhi+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oiufkNkwJpj9zQba+SOET/K63Sdoh2LvyhERWc/KG+FMbADbOZ8/c5sukbAnyFUX3
	 DEqdwwiyx3KCa2Z36XpV0W/gXqDliOqCOY/0acEJzsFM8CIZQISkYaLr0wfsXV7GNs
	 b81WGLREFifrQnRIopX9RlDKP0eTLbyzu543E3s5u8brq3/OzadOHrK9yIGdOjpex5
	 FrhvSpahak0KigW3cmM+/6h9UKrlhNu7FPsTe9pMl7+idS+JmEAOLXt3OAqAuqtidJ
	 ZfFJBbPZg4Y6a83tk+L82xP/xvu6y49aygWRXreO4qUbdDKh84AVQn8eEYgBfp3uh/
	 KN6TNZO3Hpssg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8AB851999;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:57 +0000
Subject: [PATCH 14/25] libceph: show pool migrations in debugfs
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-14-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=1307;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=7aXQgqoCo7MhqiPcj+AC8CXyvzT8gVA+2y2JunsqXS8=;
 b=79WiT3TqvTV263siXruEvGgh7MY4/MGfeGcWT6LOvrg+xbsBE4wPcoWIJE3M3uxZF2LjSRhi1
 UriybhoO+F5Du2tGBYjszeakIkcXw9pTC3FK+qyvjj4yhqj9vSRvwGA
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


