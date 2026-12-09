Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823666;
	b=T5+sU9XJLcwsRc9EVa/DTdoQ2/xuIPs+HjByFm45AfGVsSrvZPL7SZmsJp+rR8GdTLDS
	 loFqCtTDfQ3bT+eB5SU1Us+Hso1jikY6uz+r1GH8NZH97nsdPHI90ublIAOCKGwjH5MeQ
	 0j8frb/i/qgPN61vgOX02b2somzfeVOOgpakOAe0HpjmB7dZi/XAH1YnnUfiovrhyH48E
	 WftAuksrb3HM+PiO1i/FTwBPvxjOcM4H4tTHE9rbh1wiLzyAcrZXqhtGMnJkAI/kbcg9L
	 SBdenJiFVT0luz3tf/oVI68IW/06Z4EgHotbWLf975oqzFuTlx3gS22M+m0+bOPjIqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823666;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A2fWaCn6BydRbkS5cNjfHb3MYwOzcvWkkoxOK2hTkyY=;
	b=mpRV3qMWVL1f8ckbeGBUvdtHTb90yNZeG6e2W6tWag6oxio/WiMPBGy2R6LW3rPjP7B3
	 TzRFpNhTeBVR9Q4ORnUmmnH+yNPtoDeKo+3A/zanVqzSFaJYZkVDk167irEN7Tzdx0A/j
	 0QZs3jHK7YSYTXOKMOrwB36su/WcYOyTrpxiYz4bYoNXRBM9Djecbs0IB9p7uwcn/3G60
	 dmdK97uHklCYsNkcCDeHb2eez4Z6JmMyA0zyeDggtRxMQ5uyP3vecCM3ll7oprxQNNuyi
	 vsCzQbmAyrOvAdBy2fqCb+XeIV88K49VUftuLVEWDmnXuiTB3mnfkM+frEPHYm24ZXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMw6wnR7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4523660A2631;
	Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMw6wnR7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823666;
	b=MsMo7WgxtnRv9+Zw13dC/fiXRCod0xaJo0uQkrPQBSHXTc+keIvVVcicf/HTIAJnO6Tq
	 +LZuBNRZlyM2GR5sWaRYEKi6ITgBuVfD9fMWbL0wUqwgKTggJQhlW2RbLEqcnnm4CSSXi
	 Dt2At+Fa/SwJj93B9BmIPlPXiuNRH3CaLESz/UT+AQhMMV809QNT9V8uyiAzM+lnR/WNI
	 loHNMF/Z4lOgufCc7j0Pdf60B+5K0A7GxNtWjJG0oTZ7bHKpqoO+RdFEh48Snu6jLY5aV
	 UvkFULNDpI9Uzic+ZV1qHmqWpGfzKSvHjsdGOUqh2a8MiYKwSbcVRo4oPgl6+Aw9UgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A2fWaCn6BydRbkS5cNjfHb3MYwOzcvWkkoxOK2hTkyY=;
	b=i6RQuSdus4VKcmAxZ+D6a5fRsE4pxV0rmbip6UHk1qZhnMQaO/jCky6gNLA5BiyqfIgk
	 4HkOcxayMxGJSgh6fmHfkQV1yGs9y+8JVIBR+/7CZg2RSrCzTZq1awBCyH2p/5W57/6A8
	 /klgEHFPiK8HBgcUdPitsmOz3cDZm7QxJ1zkYg3oegoHK1x6fKIEQYQq9XfJKp4+hG+AH
	 K8lCAnYTFgdhI72l2FmR92TI0fBNtP1ZJhZR7NmoiShi3dnf10rqxTYP73o2tfnce2q1D
	 tGW/qT7v3UjovAIDr+kFPkcC+0UyaNujKZ17AmUq/hMRBgjTpmOsgPDEqjwz1RlYPYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47CA71F00A07;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823666;
	bh=A2fWaCn6BydRbkS5cNjfHb3MYwOzcvWkkoxOK2hTkyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mMw6wnR7R1qJQpAYjWKiZZHVLYn5Vy3BAFGbjIsRrs5PODrrU3ro/lAZYNkmMo3cV
	 sUVeEQeAVfuFLS/BC5Bs+BLS4t55iAif/+qX4z0VYg1k4eNk53Y5gePBKrTWtJdS3i
	 bxvtgUAKigfn3iHsThzk1+EKbBd9Q9s8Ueei3KaWxpvtOgpvOk91CwiEScamKReKtL
	 49fQIk+nyZURqKLAB+gBsvM9SjeVt9+y7MAtlQj1MPOTYk90NFTyU1Lg/5yUQ+XfT6
	 /m9nJitSTqrctQcqmogTxmA6hxKfND8XF30mndPKYm2RVjRltTMfN1yRhubxHgWh7w
	 jBy5aKbOJw/EA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5BC75197E;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:01 +0000
Subject: [PATCH 18/25] ceph: read from the primary when the object version
 is needed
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-18-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=1842;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=4IXHFixBuby4aSUkRmd+jkd/5ioD/TEp0jPv6NGVaHU=;
 b=8r7kpD57DrY8S1ahc8Lzqxx0Aw2p1fc/7IvQutP1+CUw3yz2VL0PJIz/DfyaH+ZM+R9JEJkUg
 uvK9ihTjqtKDQCa1XJIwzJgnJN100ecMUbUVetmXLQZEqYjrKYSClBp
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 fs/ceph/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6d56a9b2447e..79dfe500b2be 100644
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
@@ -1879,6 +1884,10 @@ ceph_sync_write(struct kiocb *iocb, struct iov_iter *from, loff_t pos,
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


