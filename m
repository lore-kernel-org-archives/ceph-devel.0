Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827597;
	b=dQGgMG/ckwDkKazlZzFOL7IPDZXrNHMzIcr1UYRCjn16wWr7IGgqyScMT9+co2Ii6U9u
	 WRrmE7EgVs7faQVzdDm0ignBcUkYcA2hU7tIjruOPGn0Ss8PH/KIOE4abAWcaD/Jk9b34
	 5+ZIyhXSCeUB5IehZYnntRXSuGnjXZi4mV51QFjWiyUhq07eK0aJZRT3bbb3lU3YHDis/
	 jHAFrHWc5ss5l+++ConNaI68HHtrpY1GHMFDTuoSpGf4ze33KvXX8cqDLx/Wp8EcIL7kl
	 fFDYjf4ydyanNx2uN5PO3z5i1cA4dsrk/SYShN5u+tvAv3nJTi05Yw9KYzwEHTbbZ7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KQnygXUozS666/J5uEsAoU/04zonZE4XmG7oz6b+M5I=;
	b=mjlgo562HGamSVPW2AjjI0pzQZ6tnCvfw8Q2BZ+Wje4qQ/MZ+0kUx+pknX+N64zCEA2I
	 ewsRWm7rVAkA6syAE7q3v0f3qDq+3DswBzrXlHnqGDid/BZavfaP+8RTfOlWvMSqo9MEU
	 +KgicqGuNLr0vxOtwEv+SslzHFb2sXBIm27xjBLvQcVmTYEzOlAJTmxErMf3u/j+K3HvN
	 cs7VGFMTkmOzqKAQyzDDbwqe6KVeZCbHlA7gz2RAL0PaCsxoucvsn6uwVyF8OgkIoVDdx
	 vRPQmCRWyA/9U67HjC6nzk0Hv7sV0kzbArLnkyxlK5LfRLIzouoIJY4GwOlIfVwQzVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2pdP4JQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B901760A3808;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2pdP4JQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827597;
	b=IuQmCDe92hlGHlCENbxqCu9niKQU1S7Kij9x+a/TdCRxLXHBQNHeFabj+dDMlKVXOvjk
	 1LSon6RICbOpls1c+XFSA1eC9ne7G/aoyN3KvCBTTvzibF7nAX61yFzMvX7uVTk6uB45s
	 do59sUrMXgmzBb0/KsJi+cAt0CXfF0lKiDu4PKSarbFODFJMly2KFYcLgRCyr2JrekD+P
	 MFXdJuTUSuclqPr/LzzyezY+e1iUJ/GPHJDLBUiywmuCvTTQqkpvlpbAkqBECtjI0NZBy
	 nP3i1nlJ1rMRaGaRGUonk85Xp1Y1ETfPmD8d4W7CiNfmli1bLDF5oDjBuoEK1BBdOSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827597;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KQnygXUozS666/J5uEsAoU/04zonZE4XmG7oz6b+M5I=;
	b=xcRO1/AsbgKAymfvTNNRB5qj304BEEQaD4Yom8to51gVMpRIqkzZiljd3YYhWHk9RKu3
	 f3dejl3rTmUXEkZTKEKbmC4+GmhM3uUQhHerXqnrj7U83OnxnKvTwqKW7cAjfT/KOjWlQ
	 J4VSvZoOL2JMyVmT/czAcJn1SU3yTst9b7uOk/dKJ/YYd3ATRAo7nl6O27E/KZGi2/N3G
	 EjwbzRvTGMICw0KvH+OK3qVEoCGur3U2V63dbDoNPpG86SuTl5Mso/J7WuNLhy7NjZUtz
	 1vDofSyvnaU0ySWT5j2c8uKgn9OtsA8Od2umeaAANHpFlczRn4wE7962GZabl7TTNmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 625781F000E1;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827597;
	bh=KQnygXUozS666/J5uEsAoU/04zonZE4XmG7oz6b+M5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O2pdP4JQCkbhsYT0V0JTXX3wj1C7p9ZQbPLbFrInFIlOK+kVcM2OWuUkp+IjQ7d6t
	 xiUBHYeptginzjeP7+3hHG5x+MvSqo/Ez8o+oGO++WdQpv3UdNNUpvksKAzaxy++/v
	 yLWBheJzzs/TnytuhtyspILVObg6/BB45yrqji7/1SkxihzAXXkzCh3V+cdQ2sjypz
	 +RlXAbBYXV8avWm6Q8a7Gf39tjkuoIsBSXWTn0Iv+ltdF9O8O1HBIHxhfOrBAzMJ3u
	 Sze5T92SnF6irhikbkIv++BiQRlNXGC3NvKjcBRggFvz/wbSk6zcRH+lnZp4HeKGjX
	 SAlkKRg7dH1JA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB24C55144;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:41 +0000
Subject: [PATCH v4 14/30] libceph: show pool migrations in debugfs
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-14-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=1393;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=7XCiGqlxDpwxp1j1/f5/hOX/UMs6pxwrEjazUgrRY/Q=;
 b=4RUGNw0e5XzNDB/h7lxXOJUgygue19ZSQW+uXpZUZEjH80B3KI78UYvfTmbE5qm5lhwni8m0N
 qsjhh8LQxwvA6NOFQNF+OC/Eu+z7Cm/pKFjgktZmp77MCWVH87Kzug0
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
index f0aa4631cf6e..cd0c72ab59df 100644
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


