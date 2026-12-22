Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955799;
	b=tNI3dZYIxP/lO0scqLNQhwKsEfYGkEVzafx9CUbaC3dmPGGadMsuI5qPvUnr+ejPunJZ
	 zLoOZ6CYpJhfvRSZblNLeI8+uLnoERq0Ct22/5OUnevwkrIrVrvkvmZ/0iams+uFy80a2
	 Q9+afsWd+Q03NT0iq/zX3rgG2i6qeLelNEB7rF5TOaOupKrW0H4nti8vNBUIfW8+Hq2lv
	 v/lz+mSh5gM2+pTEEq/uydir+6ETpJMmlUG4GrzuqS7LOOop7o3sXKSN24yf7Pb6UnKZ4
	 40wJKEhgVQD1oPVD7179WkLtFCnYRHa8+wzNmlHR677EBjX0MKhGAkoGTcPlyEB6a7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955799;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FCSiEkvixu3NfidBBJe9WWwHyF1QxCSGXsVSCpxBfI=;
	b=tk42nA/NUBTGVdXGXcjQxBrQJIykl+tEXnDXTXLHujIAU01ZXeKxHOiJslY6leMZPOyZ
	 ZHmIu6k5eIcWZteVke8SQ+/ZtroD9Uxxxvn22S7z9xlLr5ICAjbFrejtjja+1aRajAJhG
	 JowEzTWDD+YNJFA7qW5DG3DU4jXj43K7H1O4Z7YaSZPZN0COfTulYPf7rQJ6zuamWFcpd
	 AE2Jn+GapNqVSUJVTjDEHttIJKb/5mDDYVKOcMtp1pEQQLX3mL/SDZg3Oq0aDuERN0hms
	 wtHdGT0mONE3ovQWlpOmlc/e8kIlmP0FTtNAB32RxcejJDaIJtt24f2Es3Fl5kgbR9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/DuGr/b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EC860A380A;
	Tue, 22 Dec 2026 16:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/DuGr/b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955799;
	b=NTQTeATa0R8C9HNxOxab7vYZxq1qbel2afF5v0fmQODyml1FqXLG8unhbsFeXtY5CPE+
	 CgAkDHHeSNp6j13/jEsrgwTqueQSaX6kktNzU+1FgQFbSwSVQK2naOr0T6wZpedF00VW6
	 aqxsjmVAyit4l+RzpBY7MJ/E3MiwKjRA9+Z9ebj5JyDODKOK+xWcjyYE09hTLxxcfa2lH
	 SChBItKijEXd92KspWXZ0SDLr2ZnUunUgl87J8FjMqToZcgr4T4XS5FVVKXe/4C+Q8uEq
	 dLj/Ms5AHhdtpUnQ8Uhk0uyhkVSB4PVi2hnCS80GhPpKeLu73R/Ltqy29Z8ibtfrt0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FCSiEkvixu3NfidBBJe9WWwHyF1QxCSGXsVSCpxBfI=;
	b=dRb+cg8Y2BNt0Ix2jltevTHB8p9ZSjGtfoQzpu+5X/fZHx/xs42YJyo1BA5ZDlfP9Oai
	 EEwh4H7jcR0uu2HTN5VFYKgy15TXyiCal3jvI28ppsqqV4HdFYsaKDmQB6pUzUtQ2feyG
	 /89Gf4rKbseXDwNme7FADKXm1zvJEIwTmMqNPWDSldauMYtWR3hwDYpUBj5x22xNSFzoM
	 a/pOyW6d15qtFLdtfMgqNLDrX0R6Fx5qZebVONofZ/fmz7XC3RU98rww0OBe9HEzOAWgi
	 Czt778jpc6gL8iQ++pYdHKnJG+ixsEEckZi0PvNEsCL6bga/ksb4w2k4zI5/z3//+Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 083C61F01545;
	Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955799;
	bh=8FCSiEkvixu3NfidBBJe9WWwHyF1QxCSGXsVSCpxBfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W/DuGr/bb9YePvFXXsrFNBPgylyOQoz4syn3n4ba78DqE+sFbeMX9mCeVFUeh1gRC
	 NZor3n0ujbyVTBuFmb62bMZJrMKlR1hLEegkW9vcFCpucR3N5yAtFbitV5ShUhf0lW
	 Meg7N760mluQkuNbUC7GKoWEeZzsAvgF4DeS3TTQuNZ+9z74ARU1gNbvzd6wzohqIb
	 VV0z0HD+M4CvOKlBfX38GGrsnz16VRKWhxE0nYEKvtWr9oe5L65KU3/3UHehQMOGZ7
	 LzIgGcNmzuarA/Dq4WmSUD9BRjSQJkwoe81UIZSu5dDOCFKf5huGcx2U3+jjM7q2C8
	 bPgcRSAcUPdyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29E9A568BA;
	Tue, 22 Dec 2026 16:09:51 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:19 +0000
Subject: [PATCH v3 18/30] ceph: read from the primary when the object
 version is needed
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-18-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=1928;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=sEfuyru5Lby5HK4QIYBUVpTrSEYUFdL/awtExB5WEV8=;
 b=7yRmKHSrWoD9gPPxSK4a4NkNxJBjHFNqSYECmFmKE/2bObiEXBCtwxZ4RgliaaM/LUCCLiRer
 UoJ923lecPQAO2eFvf/OfydagYU8l4QnsbJXP1w0yP3Wy39xNL+xgSF
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The fscrypt read-modify-write in ceph_sync_write() and the fscrypt
truncate (through __ceph_sync_read() with last_objver) take the object
version from the reply to a read and assert it on the write that
follows.  With EC direct reads, added later in this series, such a
read can be served by a shard other than the primary or split across
several shards, and the version in the reply is then not the object's.

Clear the replica read flags on these reads, so that they always go to
the primary.  That takes them off the replicas of a replicated pool as
well, where the version would have been right: they are two reads in a
truncate or a partial-block write of an encrypted file.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 fs/ceph/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..f36bc8589c12 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1137,6 +1137,11 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 			break;
 		}
 
+		/* only the primary can be trusted with the object version */
+		if (last_objver)
+			req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+					  CEPH_OSD_FLAG_LOCALIZE_READS);
+
 		/* adjust len downward if the request truncated the len */
 		if (off + len > read_off + read_len)
 			len = read_off + read_len - off;
@@ -1889,6 +1894,10 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
 				break;
 			}
 
+			/* assert_ver must come from the primary */
+			req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
+					  CEPH_OSD_FLAG_LOCALIZE_READS);
+
 			/* Something is misaligned! */
 			if (read_len != CEPH_FSCRYPT_BLOCK_SIZE) {
 				ceph_osdc_put_request(req);

-- 
Git-155)


