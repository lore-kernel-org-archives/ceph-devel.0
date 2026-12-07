Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684584;
	b=GovCj/rX/sPcYAcNHhuu2SgJ2z9iLaZCSgxFA9hCL1uh0eq7DPALfPp0ZQHFzLOivbgu
	 hkjKPeHSpOZdDKwSrXqd4vi+rOZTdBUMhoIgYsboQIhNR92gakDUFMK5Kn/DacDiJdII+
	 DK8ojT7lQg0EE2xjcT5bYkqLCRaQgrUVguxzM60/cC7pBuLmHoWyvpvkFANG0xqeIaGIQ
	 +c+Ps1YOgPftFMwrw+HJIRZvRlBJpjh06+dwOFsVzB3C3zOQNTxhqSPHseqqWFCwA/eXh
	 WgkBlbHv2r3iyPwZkXuKjhfQSkFYOHiVgRLAJRLHcBUP4hlInFW0g/e+I+8ny3eINWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QOhHZdmV4nFGXmYkk0ITWWe1gzK3UaDO2MrslhZCdMY=;
	b=UlMQyS9p4jQXYYRRoODPn6yux7ewZlyOGB7gaKW/yJGTbi/u5+MmUzb+C9kcdDw+Nsza
	 MDNzrQjAkF39/13+6gK7m+3qYU6gPr5kvkZfsk50QQMfCKw1FEqadwqThmEt7jd3G2S3c
	 Iz8F8WRFIm6kW7GPcAiK5S5qbrwzkqMPgadX/QSCm9UcsqMK629WSO6O2Co2Mc2KuDc3O
	 AR8LvBF/OhujEKxZGQ8U80qXuHai66QOqPHzbrax1MqkYbBwcFhZe8IzBSWo5r8WbSDeW
	 WfEAfVcHQLKqNIodC2yEfvIhawBUor4YkmVFOZxuPcrHyIGr8si4BNImhhDLwQb+/4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfqBGMjJ;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E01606A330;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfqBGMjJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684584;
	b=DGpuR77eb7fj3PX2tUZnp48etZt8g8F6o7IJHFtNEveMLoqyzp9rGd82sBR3GzZWkB+3
	 MZgUcjH8HFmdj+CYFXYN0Ve5nDst55c1CmzqrohFXtbpGbkRrod5zs/RdXpOZrqrycSHt
	 0lFiMe8rnKhymiBZKT/4TSVBJWL9sFT6T+xxUrSeS1/ksfozmjxXXPFJ5gcyki9dhYJi5
	 RNDMG1QEj9L1Y5oPw7wapF49ve4MuSwZn97bqiuy3nAaL9AeUrpnQZPAKMyPuCcK7nsYB
	 ANBzBQfyUHI9P2HETEjpvvbJUhCRGuEhj7GYIJ+/M8DAE+zp7rCDeYvOZ8BwSa7uWJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QOhHZdmV4nFGXmYkk0ITWWe1gzK3UaDO2MrslhZCdMY=;
	b=NbzleS6GfUOiWtwUqbRgrC13wvGmAeqiWRmv4Nv9dmrqMtj2woxytPxQf1fxzijh4RF7
	 UXss4TIBp5/BkeQVEWcQHYJvqHDL/tR0DaMSRg6aVYx2x4FUUhfQgRRyUEkZOas5Q5bEL
	 Wyf+NCIfp6AS4RzWKHzoSQmDXlCdid0wLby1RryWtD9FhwJzPQLoO2Z3ksb9PCvzZ1tQh
	 KgbK+L8oJZqlcmOFDXhnLhlxquro04jJ6IxaDZHtHEND6fHRTE0puzJ1pw47BtZJ9RtpB
	 0+ochttSafViE1wPlROpM7vks+8SPHNrDZMyhJcWtdDDNcQvgVoLQMNBmrbNWY5ARhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ABBDB1F00A04;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684584;
	bh=QOhHZdmV4nFGXmYkk0ITWWe1gzK3UaDO2MrslhZCdMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SfqBGMjJcznP5Xwxf/De9Rr9/rXVsI2tBMkdk39+9okjg0wrcN7sBvEwV2613P2FV
	 yGxgfzdAfEvVJPevf0sa0fqOcO/zZgbwtDkxg4JNczITfnCX6jKyrEkrM7NDRMDi4e
	 ETEBW44NHNFcsat1XiORLZ3m9+L7xrQwTzMu4yYg94zZ7/pEp29LatQCKNmpHCnNuh
	 ySg7J82R8nBIg00SHycPfI+7w/o+8lC8rBa3KBhjDnWHYrBEW6Hvxmjy/HewRNB+0C
	 5OMpUAgj9jX4oa7vKzwFWeWTAyFbEr/gl1gVauDTTuA1yH920RpMIVRL8uP2ElmReZ
	 mPBnhiWtn1BMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C2ED50F83;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:52 +0000
Subject: [PATCH 2/8] libceph: count each piece of a sparse read extent once
 on msgr2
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=2225;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=VNwreRX2Wcw7B4LzLk5YoNh8WZLZP1IPlNwSE5GXxFQ=;
 b=RapTkHccw3bHkozNcv9Z4Ros05oiut08+46DqnLM+KFSKLbcjo9/lMtVvdg4e6N68cyFUR067
 gquuBfm3DirDNlautsW9mKl9TplaisG6iDSZ3KRvlberQ48a1tF60Ea
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

prepare_sparse_read_cont() receives an extent into the message's data a
piece at a time, a page at most, but takes the whole extent off
data_len_remain when it sets up the first piece, and each later piece
again.  Only a revoke reads data_len_remain: it skips the piece being
received, data_len_remain and the epilogue.  A reply revoked during an
extent of several pages is skipped by too little: the next frame is
looked for in the data, or, further into the extent, by a negative count
that iov_iter_discard() takes as huge, and the connection
discards all that the OSD sends from then on, keepalive acks included,
until it is reset.

Take off only the piece that is set up, as is done for the pieces after
the first.  And don't warn about a revoke while a sparse read's extent
count, extents or data length are being received into a kvec: the count
is right there as well.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: ec3bc567eac1 ("libceph: new sparse_read op, support sparse reads on msgr2 crc codepath")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/messenger_v2.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index bbfd89dfee34..3e57db6e3e69 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -2088,7 +2088,8 @@ static int prepare_sparse_read_cont(struct ceph_connection *con)
 		bv.bv_offset = 0;
 	}
 	set_in_bvec(con, &bv);
-	con->v2.data_len_remain -= ret;
+	/* the first piece of the extent: the others follow above */
+	con->v2.data_len_remain -= bv.bv_len;
 	return ret;
 }
 
@@ -3915,7 +3916,9 @@ static void revoke_at_prepare_sparse_data(struct ceph_connection *con)
 	lockdep_assert_held(&con->mutex);
 	WARN_ON(con_secure(con));
 	WARN_ON(!data_len(con->in_msg));
-	WARN_ON(!iov_iter_is_bvec(&con->v2.in_iter));
+	/* a kvec while a sparse op's extents and lengths come */
+	WARN_ON(!iov_iter_is_bvec(&con->v2.in_iter) &&
+		!iov_iter_is_kvec(&con->v2.in_iter));
 	resid = iov_iter_count(&con->v2.in_iter);
 	dout("%s con %p resid %d\n", __func__, con, resid);
 

-- 
Git-155)


