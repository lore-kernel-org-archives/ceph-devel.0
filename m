Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839552;
	b=dXINJ0juQIRDG+rX0Bi953IoByvQ8BSGsVnmp3uVvEE6x0Ss6btSoH4Cmg2wVkf6HEVY
	 d3ct96Y+97QP/joiZopud4ARnfFQ2kxTW3N4amk5GI93XvQ8grTi5cX7z4v6PevYDf0MT
	 fSbYKy+JLJ+ILBHr85jCr/S2jzTRSE+wPzxQ5avWhiZpI5EVB1bfpFJ02U86Z0yP8wNRN
	 WL1vC+CzafqeDOtbP4MBlMcd7Ith//kahj+BkoR5o4SdIaAb1TzKfTuG3RZiJpBiG6IZO
	 QmiiNfcNG//bwewyfHyWhpuMQY15nCq8rXHz+2GHFeadGna6JnyEiF9FWNFd+rJAe7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
	b=QTlq0hM+Hy0lYLMjyOC8FEsQ6QPeEvF4d8lTkGxePA4rpdeN8Ejs1xy3cY/XTq/yjrjL
	 KLZEwom6wHDx5/jXDbY351XMjXQkC7PpypOOWiY2nhDkr0SkXEkUo/P1s2/cvfNhZkjTb
	 eZqpEy/GdFShM88uQeoCGt2Gxi7PHyC+HzwpYx0++saoZIfIK0NPJ4EI/MgyprZj6IjJ0
	 jRhyMPQO1oVOGavvisYWWSymNUECWagXLO1zid2jDrYBu+Ye0o0lFGjAjXvD6pefXym/q
	 KYGtuG1lhXr7SUc7U/EGmn9amDTdvmuhdjBqfRCrFI5cXWlqPzey9e4kDDKLcTL6PIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="ezehnE/d";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF98160A2615
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF98160A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ezehnE/d
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso452787f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839550; x=1798444350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
        b=ezehnE/dtr3Dh7W1F5qeunp1ZQomEN9JV3PnMgwzpFSqRnqMghY3y5RHOBjqN3CDj2
         P6CQvBnwgLNZFe/3qYBHEJFLqP4QfxAooCbsIDwt9HzXATTuVazNbJcWP5FmiAIG7sjW
         oFBDbZiw8EyVO/xTz5aqLDWb1HclYvNvld6PBnzrSnaafDjcJKBs+NNlZURnaqpCq4Tp
         oKdD7vZXmeVksmJCkYbf5zEjTUbdQrBx2tzyuFVYV26eifn0c+rIeLQuGwVoD70KVkfz
         VRs34wJgR/Gn42ZrMGGyBl1nJO9sw/+srGjcFYafFS//xj6Oqn/4vXJJ1ca8lba9h1w/
         O+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839550; x=1798444350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
        b=jTRrCAGCiSp0eh9AzA4htT3AFVfMvNT0YeWz/RoFBqPB9N6+zJpnkiw9H7s/zaJwP8
         HsBM5CUtEuW1ngF/HWAwB0uJTKER7Zq2qMiWN/9okOJHYk4B9kukOQJan2uX2yv2KYIP
         T3OUWXuAuu4epeSTREVmXcCC622ZAX2XZPOQmUlS6cYeIqLsFbdTUKOJw/zI1NGSU6Ij
         oYCgYGFQIHKSsWZzI5EJaqXHh0Of8Q1kQCrET9/QbT3YSiq/Xpk+KX9BYTeL+rTty34Z
         1SehtaT3hrp4V3NeBrKPy0fjd7yfSX0oaNNV0Br4qfm1GO1FqQBohsFZtAQLCIEc4PW4
         QJSA==
X-Forwarded-Encrypted: i=1; AL+hErEkrgnVQIyZa0V5dgTJ3RjNWeqxFFfRZyTarMDA6aU+g4Lv9A5Sf5wPq9RlFMXPPBka4TXOWlOosNCc@vger.kernel.org
X-Gm-Message-State: AB4q+uHnYOkaeD9m06FDY8Abldb3DvX4yTuTgGCJ+fU6uXxSAh2J8HZH
	mbdTeaDswilwnoOvF9fpNPBxFZDX9hE6N9JqR+WE5tM+vTiXgMXuMJKnAqkC9dpgfJc=
X-Gm-Gg: AZFdTZed84vJ5yfKNQuRwu7ttHmAM5mVl7FH6P8sfRTXC1IbuwASaNOHbxNwSDwxUvL
	T3PThnp8vMM+so36Xvk3PGcpIVE5YY68zfTWchX3jbwW7sGlBNetOdTjZOVodXOaCBqYEhPg7Dw
	Y3BbeeYN+PN/NdenR/gXfoYmO4ANVqHUC5UjEdVasujFldk2pG3MGFjuR7qdt1o1lakeIHn9ebB
	NiKnEtt061OypB1KguyEmoTYRgSizEEzplNDO9lYFNNhbadrS/cUMMWytIDeJeqX4moyUgZbjZP
	7JZVeq+GIkO+9oqPkh/1jvj4bcYLZ8mWDia4QrOzxPg+voYzjTepwk9vKXLhQtT9x56JGd32zYz
	ewCuPoa7/NPlbxmsCRHs/Brhihm+qO1J8U9/1RyM0EPksCpA0xyvN/HwoSRzqV0yhsvjyCflDRa
	Db/WRf4MAUvm4BDBvajAcfkU1J/TJ5+xjBT4BUMu8jaExFroZLgzNZQi9Hv+CbIhTZ7q386xkyM
	Dfbql0GxkOJ+Mx8lXRI9UPNeLau24/HKOX+2pdHMh1PbyP/ODZZ7NSajxGCMke7WhKNnG91AN+Y
	A+D8U9wUAueXaraTLvpR/HxlrgWqL2FXS0Yut3GpGoM5ada6SwkBWc6sUPD/9xTiGdNvmAg+fVK
	V+V0VmEWYUcjyhymWqmBaqng8t2nlihXFstg/gxYTBlmnPoN98jtPf4jJCyHhP0hPusiaZJo=
X-Received: by 2002:a05:6000:2508:b0:4ee:e587:88b4 with SMTP id ffacd0b85a97d-4eee58788f0mr9928360f8f.26.1797839550066;
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 06/64] ceph: drop the pins of a request only if it took them
Date: Mon, 21 Dec 2026 08:51:11 +0100
Message-ID: <20261221075220.308494-7-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ceph_mdsc_submit_request() takes CEPH_CAP_PIN references to r_inode,
r_parent and r_old_dentry_dir, but ceph_mdsc_release_request() drops
them even if the request was never submitted, as when ceph_atomic_open(),
ceph_symlink() or __ceph_setattr() fail before the submission.  That
leaves i_pin_ref of these inodes off by one.

Remember that the request took the references, and drop them only
then.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 16 ++++++++++++----
 fs/ceph/mds_client.h |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 0ec37d065be4..883aa807c08e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1234,6 +1234,8 @@ void ceph_mdsc_release_request(struct kref *kref)
 	struct ceph_mds_request *req = container_of(kref,
 						    struct ceph_mds_request,
 						    r_kref);
+	bool pinned = test_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
+
 	ceph_mdsc_release_dir_caps_async(req);
 	destroy_reply_info(&req->r_reply_info);
 	if (req->r_request)
@@ -1241,11 +1243,15 @@ void ceph_mdsc_release_request(struct kref *kref)
 	if (req->r_reply)
 		ceph_msg_put(req->r_reply);
 	if (req->r_inode) {
-		ceph_put_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_inode),
+					  CEPH_CAP_PIN);
 		iput(req->r_inode);
 	}
 	if (req->r_parent) {
-		ceph_put_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_parent),
+					  CEPH_CAP_PIN);
 		iput(req->r_parent);
 	}
 	iput(req->r_target_inode);
@@ -1261,8 +1267,9 @@ void ceph_mdsc_release_request(struct kref *kref)
 		 * changed between the dir mutex being dropped and
 		 * this request being freed.
 		 */
-		ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
-				  CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
+					  CEPH_CAP_PIN);
 		iput(req->r_old_dentry_dir);
 	}
 	kfree(req->r_path1);
@@ -4002,6 +4009,7 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	}
 
 	/* take CAP_PIN refs for r_inode, r_parent, r_old_dentry */
+	set_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
 	if (req->r_inode)
 		ceph_get_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
 	if (req->r_parent) {
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..030238d3e62e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

