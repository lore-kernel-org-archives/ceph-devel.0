Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839556;
	b=M/ETZBo+XdcMgnQMAKMYxMwHnOTpAF1BCiHAW2I80P05V0clOINGHUEa0Fq91ds0+j7G
	 Vpu7q15J5HXL8zA83IEO99gxF9Jah0uug+/oLj2SNA/4kkWhenLDjSiN+NgHn98d3r0Ln
	 D0niccxN1ak3HMKFWq1wQMl/B1WRxm7XaFibHeYjVDAD2/P3XAriAcSI5M72leDDhyfvF
	 gJ8gMj5p+Lynz8yDYuck5oMcnVgVX6eoSh1z4Z/EPau7hA0n1SbWOdsHPkC1y5Yu4XUh7
	 vOZ//hVbOQMCbYeI/OliQ2S6fruNaL6LzXsAcg3dehFThkREvMCtG5uL1q9R1KiN6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=M0WkUZufnDAQWGhS6N1N6mPFwECuT8ApUBttCY9gv72W/xHrmwhwR5DtA2gWcAIWtYaj
	 Ny3NYgqAcsD9sh9hkwxyqOz4pZswBM/Moody5h6fle2lH7b37zC/bCyA1tMsIEmKaCnn9
	 YKxF0Xm7CYQEmHjTKp3LOVhqG2N+plxIHsecZgt4kbgFw3PEV/SdKCGv74e1D2UzY2Z8z
	 A+K4Xv6VhAHW+1GOxPWkQafxmLNAWFKNQAq+ju1aPDlFoyRswf7JdCkStGYbpz2XrbzjC
	 joJBiC6sex6P/NHdprr4Re2xeZK4o+qYqNxP4CyIPN8SMo2GLe1Lk04FttTKYKMc6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IFpaEfeL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088B060A2601
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088B060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IFpaEfeL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so417618f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839554; x=1798444354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=IFpaEfeLpBZVxJyD7Ai6w90yD4ZUZP7uje428Dq7LeK5dO0biDRYswaFdvB/VGC4tg
         AjVU9iQBSw6Qd5DlP5H0Vu3CGbNPzHtCBkOEAv3g8y3TrxTRVqTMnjS/Af9In2lXaT4n
         rTutrkbYSUvMLqqgo0Ve8Vta4LtOLbFhaa9TF5HPQXNkrWNl8EsCjRR6UsGCRbyviWgX
         4VrngEU4+ocZwVCgvLaec32ZIVgUaXDPer3CpE8lEJbcn+h+sGfsHuqAjoD4iuaM1FFl
         zMhEOW1oraANETVTlsn6qH+S7DURMbPGyk1sT0rd96eLonuqSsC/MMZCfejpAWhkM9oU
         ITMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839554; x=1798444354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=JHA4W6DesjtD5zZfOgAWZUBqKk6ybVIQ9ExysSLduUuC7GyZPOh+zTPGSJZjLB7Ph5
         PttBEztzj2hRvaSWWv0WtL3H5kavsyTcAwThSq9g6mc5xyvHl3De39GPoVKXxtpaPNsB
         KrUZqyBa8xUkVOdoDuvpxknCY6Cy9NAK8kVd6aJKC7l2IIvXq/ER0PKiICKr3LhbehNC
         Rf0PvH4mBomdJOzlge/P+eLoufTO0nd2nX4H/Gi5bd7g6Mhf554gc6cjIiLHJ1Jz8Se1
         N0DCK8PohBrkrQNASlzdCffFzQHzcMDTdkz8tPHkCVRWpBRcgclr82vsMG1L7SwYmsYs
         FbQA==
X-Forwarded-Encrypted: i=1; AL+hErHj8ghDSRIZ3CBGSCdlfnIIJjriM0zsqjY3YKg+yfm5Y7QxzWqQcyx37L1nK0cnzdJVrQsXEDWf2yXg@vger.kernel.org
X-Gm-Message-State: AB4q+uEU3O7R7ef/AQ6RbIHlrj4uDKuDswX9lVtrgTXG/ua+tCS/8wFL
	3bHywYA7rI6FfmqYRs7uaVe5EgLdj0O3IBVHBVl1cQZCTlqbd814rTGl75fFxI6EGFE=
X-Gm-Gg: AZFdTZfZ4CsJJBQ7kthYwxuo0oEdmw9nwKs5Mf0FSPD74CyYDoYu6GjzXZHlldi0ram
	6hwPCG45A160z5k8Cso+01tVasHn6ixU0Z36uTtDAdUsPm32e+GG88/sZ1b4gjMpGDW6uPJ/Ucd
	1p5b3Rpy1c8MGGgDJXjP8No1SH58aa2yqap6WrKYSs91a9RsnbB8fT39imdK8pjkWZZDsvHVP+6
	1bWKeRd4faxDvo7DrBwtRg9Y3xBzJmGtJ2ujDNKpx8SS7na+kzNEUzmidgmiTAQ0HSGCQF2qA+J
	CSpEKDQZ58yFb8ViMmzO3UXyZLnGUOK6tlsF+8xd+KJcrThHS/VbjSlWaSraQrOEJhzuh3/QtoS
	Cs9cKWpJ1Aq1zu+Xas+w206VqcwFKDXr9sReHb1+SI88Kc1kiDNvqHftnHKlQvs/TyBxAuqzGj0
	nxpE1eiqpynsFnk2RDnp6/IJnvXIMXfNEN5gYcxXDTH34DBGYCMmE7kl3GaiHIQPpsDSoPDdukj
	wTGuxwFDhEhGcNR3fIPQ9QasvgppAiPI06eIMb8yhy9ITru6MaKoNC/03HNDiEcWeVJVBY4q+9d
	P3+8vYYj3pZhcrZO6DPPEv+pxEhNmhC4stN5ko4TimY679J9g6LEEjYRxgi9zTTs46E9NgV0Etl
	RP4mys/qtYTs5N1OP+VqCFnscdrhg1mOIeHYainvGl1ForUyQkg==
X-Received: by 2002:adf:ed87:0:b0:4ef:21d8:f24c with SMTP id ffacd0b85a97d-4ef21d8f42bmr8253840f8f.32.1797839554421;
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 12/64] ceph: add ceph_find_inode_nowait()
Date: Mon, 21 Dec 2026 08:51:17 +0100
Message-ID: <20261221075220.308494-13-max.kellermann@ionos.com>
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

Add a lookup of a cached inode that never waits.  It skips an inode
that is still I_NEW, and unlike ilookup5_nowait(), it neither returns
an inode whose instantiation failed meanwhile nor waits for an inode
that is being freed.

The next patches use it where waiting for I_NEW can deadlock.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 +++++++++++++++++++++++++++++++++
 fs/ceph/super.h |  2 ++
 2 files changed, 35 insertions(+)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6b3df6645155..b5ada477f1e8 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -180,6 +180,39 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 	ceph_fscrypt_as_ctx_to_req(req, as_ctx);
 }
 
+/*
+ * Matches only an instantiated inode, and takes a reference on it
+ */
+static int ceph_inode_match_nowait(struct inode *inode, u64 ino,
+				   void *data)
+{
+	if (!ceph_ino_compare(inode, data))
+		return 0;
+	spin_lock(&inode->i_lock);
+	if (inode_state_read(inode) &
+	    (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE)) {
+		spin_unlock(&inode->i_lock);
+		return -1;
+	}
+	__iget(inode);
+	spin_unlock(&inode->i_lock);
+	return 1;
+}
+
+/*
+ * Like ceph_find_inode(), but never waits: returns NULL if the inode is
+ * not instantiated yet or is being freed.
+ */
+struct inode *ceph_find_inode_nowait(struct super_block *sb,
+				     struct ceph_vino vino)
+{
+	if (ceph_vino_is_reserved(vino))
+		return NULL;
+
+	return find_inode_nowait(sb, (unsigned long)vino.ino,
+				 ceph_inode_match_nowait, &vino);
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..ae38cb22f29f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1202,6 +1202,8 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 extern struct inode *ceph_get_inode(struct super_block *sb,
 				    struct ceph_vino vino,
 				    struct inode *newino);
+extern struct inode *ceph_find_inode_nowait(struct super_block *sb,
+					    struct ceph_vino vino);
 extern struct inode *ceph_get_snapdir(struct inode *parent);
 extern int ceph_fill_file_size(struct inode *inode, int issued,
 			       u32 truncate_seq, u64 truncate_size, u64 size);
-- 
2.53.0

