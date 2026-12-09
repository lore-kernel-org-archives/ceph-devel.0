Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816709;
	b=kDte1TdShn15nJjzSPAVksdV8qgP5HDvah/DGcDc795NoNCYHIa2nXeOlrhaIdxbn7Bw
	 MkhK9ELIY5VD9/uyUvNqZ7tNTG1ktx4K8S2t1gMHGIUF5pADenPu/R5f2IpqI5X352yH/
	 nLDzigOsYu8EF6qs5fl3i2dokGMmYr1jg0Knj3JV9vnJdyIwVN6DxbcPwUoPVlaIhQ8hi
	 WO3uwpwONgwX5Lmdv5Q0wB83EfI1KtIuScl9EkU1zBXwDbLVHv5aqJC/vTHWY440skC01
	 FiHG40+NGaLC+egKXQbYnF0rv9a6tZNMSlrZkYkEHaA/ImX4HkmyxSuo7V0bhDHEYKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816709;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/UTgmjAODIiCSJBjZaiHnzg6XnxLAd0b27vVa3qMLnA=;
	b=qxu/SaxAYA0uxV7KF27lmJPJcEAS7/GPfrpKOUkRA9XpG0GHcCAxBRG8ITxR+1cSG+oq
	 L2mKhsiimKSMRcMVZnlnkSSixZjgf2ZkH6yKTv3hozsTdIqo89qd5ElhRXpxNXE3S0TCZ
	 p7JOS5nQ7HXmiVkqKKZgN2HHDiRAZNPgvKw9f9sJ++6qtsORJgz5Gb4TK3HcdcJGvJkLr
	 NNUM2psDR9LsL/Jpq3TWkwR7y/Gp6CT5pjVNGRU0rejz4nrppkkJLut+7NI0lZVOOxytf
	 LUB9KFwHn8dOz+e0TwXhwp3we/6TCS+7MV97s89V3+5e2+DcirvD+IxJ4TRx5a1/q3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iO6AmLfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92B9606A33A;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iO6AmLfd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816709;
	b=iG+BfNYtgJjQliqaZle+wOGLWmjw1v5ojQqiP5/833oN8VaRDtxlIJ+kqH1rzTod/YlG
	 jKj13RURrPbkwdJ2Mt1/8pVccWqmWj5CKhb8QcICsCOhacofPocDwF7GDFgs5Y65VZL5P
	 izJJXgf+RCpLm2Oww2pZZBQY0Pwd+FzUdW9ajaCwPZb7rX0LOreK8lQyELcgQvFZX4Uca
	 qSvOr7pX2Mw9NU7ioLo5VmenoFy5qQtrqxiNCQCa8UPF3jqqQx220SOlhj2WWYK6jrKmY
	 XjeWw/z8CULmaALnIKR4N5eoqZvK+/JfaPN4SOHOkdQDzVfyKigDYE2nIzuEYz6T24Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816709;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/UTgmjAODIiCSJBjZaiHnzg6XnxLAd0b27vVa3qMLnA=;
	b=uYjZO8QY0ScYVAmE7spS9gCWXNSkSUME633eid4pIp9wb92sUS5Av6MA2VaDLiB7875I
	 EyOkdEf/rzU8fRNvFnWDdvb32cy0V/5zLe1QgzAhh1TFiH4cVRe2+27NnAeI2+qodN3et
	 anHvEJnAZcwqIO/1lXMrP9OUnRLBvkTuW8pFk7N6E2dmqchkYcBSJLFhi8KJ+QHuDr3Vh
	 VNjevGb9cli2lhPHeCJlrsZKDnabG4vnWNAhew2Sc18CnzrfNAvdRscYjBZUqRxrLMRcV
	 0CBpitZIQELQLU0f/obr9yrHEql0ysIQ7iDYBwxkehi6JZPi8nb4n4NaAPMnrtJhXlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A43261F00A04;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816709;
	bh=/UTgmjAODIiCSJBjZaiHnzg6XnxLAd0b27vVa3qMLnA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iO6AmLfdiihbSmQXL1isijssMng078ioaDpXjsSSLCa4B+fV0p24dtwBtW2s6KBd6
	 YTt/wnKnWT9QKfYefDoNVP48BTHNzzJUJ08sPSt8QwW22mQQup6XR5H/aSFoC8WQxd
	 frSBzTLrAa4yQbhDNWYF2xYkzy2BoZ/xK6IQCud2ojq66LE4+BFSlJupYwPvC490bp
	 YyYHrITaKM7QD39t5lMlEZ4MYp3NZahWyQskwMHIyW/DLjNjbrp0EHzF0xFACde/Xq
	 H5fetpYeTChMB98A4/3BO4wQ8BRt9c1LPha3vUOefX9c9d4q/4liY7uZuYADGmEqLB
	 mFmBbyeesGF0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 302E1518B9;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:41 +0000
Subject: [PATCH v2 2/8] libceph: count each piece of a sparse read extent
 once on msgr2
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-2-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=2269;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=WQtXLL+LmrBjn14CFLTp1ftnxb9SYM708s8TrVYIoKI=;
 b=o42aqZo5CUtOCAqAMvjTcQ9ki7Y3mmWOyn6mb2yh8RnOr7BzP96afeqOg1NB3TT29PDGWOFv0
 tvaMvPtybUGBgM+tg2cddSmbmO0OJehdigqbjxdRBvxBq/8zqOgLVDj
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
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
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


