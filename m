Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596743;
	b=DVRTSTCCZ5wy+lfSuy4XXHrPpR/BzAx/iqFe8H3RyvQ4QQzPeNQJGlS+YRqoSOp4pmO7
	 R5RJ0LlyMrgV6eZh3mcFva4kDULyhSHXXTbeOdEi5YK6vT34soSDK80Q5xbrP3wfIkUeI
	 BPw5CZbeyH9RRAHH7NALidcy7oCwhnW+xyN1PyeoPCbPVvdEy7FCn7fh9NuWpIz4lkziE
	 ZlhsYqC1YN9Y5rQF47GYbylNi+p4mC61v/+LaWo9bnjmkY6p3lTi/95sYNvmJYwEw4aqz
	 QJK1s48FMu984pPpRbmK7F/URWfHXy6Ma3J1E+2Je/QmBAdGtCTj7EqHqjwNLioXgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=uQc6NV+/4Fg/ZagCMrpjcq9+9/ECAGJ/h3oLUNMcZRAA1DQ/Fvsr/B3OyA/QV4vfKLd4
	 tBH3ZweNw6YeMWRlPyv6s2Ig5RiVkV3QOII8r1SCQ2CWFhtU5hub8GpsjX7QV5wbFM+Ih
	 8cJWfszqnlNrflGNaQ8qMLIgIIwOfN1Aki9rZ+rr4+4fGydfUWLvj9nd5tPj7qNy3Fxbj
	 PBnAG204RCz24S0zW7gr7Lsdi6kPB29ua2ME66dRuETjgvXQoISaZwHrLlJO42D/7i3ka
	 pYaq+1OukbIrXGhh4LxBPpuccrlyE9Cgow84M8X3dBU1YJ4IqaOpGgrP1Snr+K4JPyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ik0gnr36;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DBB60A3834
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DBB60A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ik0gnr36
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14940245e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596741; x=1798201541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=ik0gnr36liu8dtunaI1w+gFR9Zgf+kpuyMoD/mAfTKUJu4aL2xBQerowLM4XP6RwOF
         6zrfbSV98FTD9cwtAZxYdxEWv//iCPfJbBtjo4tcSus+EVvs/sTJxEmlioS1rgXhvoPf
         7eKPLI9TlnKfUvhOjEsxQ238sJywQTlH+XAs3+phGRM1A0yPNZRnT6y2ncIuZ00Z9dwj
         l+OwVFeJZRdKDrQ9/C2D2GeUyB+wLvDTz+onHU78xAbSrimcsftsdSFkfTgJi2Db/uKm
         A3n8WvOOWUeC3Xr2Pu+x8wix2Tl0yqXYlpKIUb0ZSakpsOw4F4C48QUfx3FGIr7CC2GM
         KefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596741; x=1798201541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=sBXQNjsaJwDm0Z1QcGvEFM58WS4+krMYKrtwAuol25tXC0AGZQCElfhKATyGXTIs7W
         0kXtJfIavNk0ww+oZgif2uqEdouvwCEfEQJIuIYzhAGY2kmbgqhk5/nnvw4jn4qw71ZY
         NmDPc8B0E7Noo82lpbgJg5C8oD/ILhzenQKwR2C134NvNtKRu/txOnBlk6faHPpfXBGj
         ZWuVxDVYqBgsYHvpMzJT6zkQaMsMD34AdhB1qqEbyFtiPWlJtnMfytjjucP3eBSQTLP/
         Tl3QRNhr4njP/O2Rdvscb22KBzHCERwE8HHca3q2yINten1qz/AN1Wquuj3szRaMIiYh
         KJOw==
X-Forwarded-Encrypted: i=1; AL+hErHZw6v+6KHUj7DGnjBtxizjnnQqUzq0z5FP7tvBqqFzszdE6ba5d3YdBRgzIwI6ekneeAUL+65vwYV9@vger.kernel.org
X-Gm-Message-State: AB4q+uFPEF1SKNFvMXs5tEn6tlCo2BWOclaCUJferbNjljyP+KFC4pq+
	ciw7jevehFRmz3MxIKJliuSZiOOCDPsNmJ//SWbPrNhzyG1GrdJMnLmPD+u5d5/6V54=
X-Gm-Gg: AZFdTZebtCqdp8APxRudQiHGFP3APfyB9ixOtM1SgTgrAcLW1NzD8+KcnByfLWkximw
	CNEedLEFb1IZJRFL4+9oN+CGwJ3ApwIBZTFOoIkrxOcmOY6sj2L8z0O2fkrrPwUxcpJYz8LzZpa
	zJteK92++Cp5ovjWjXHlu10gsONiAp3FA9wrMh60E5PlVI9Gb4avXhMd4YVvY+S8I7VhbcDZNSh
	MoepFCkV+yWGXygGGtowfMeKwr5RkYzFZChCY43SW7IdEO7wLlM1kk8Q5zkJ0j45Hx8oPtElpPU
	0/Vr355GI8sJJZzhZmins1dDFbKSluQp8PllaS3F/uzPE1a8mO9sDQudOR3CDacKW8JWmg+V+K+
	JixcUWyP7mH9cEfc2OEsEabl8waqTAHlIK34PfnFCAbs/CexTBmJ2GtmiZ0B+EFeZxURUFc7cS/
	2MA306rcgz1mi/rOg8SYT8eiFYHJ49KbGobWl9INa9w5PbCXnqBMI7MAbFCS2aV+MCSZUEhu7Ul
	Ix2MGWJjarHPuZ9K0px03QPP6plkyziTi6hgI/sxT2/7iwqS0HegII7zM7S9UtM/Nm7CJmdzWkf
	lu0uKEKwuN0cl1bNDbhMhveuZBqBmeY+ARgDyXA1f873qa7v2n3KDoU3D2mkTNmRxxyG2ov0UMq
	yp1UulIxl8tmRma++/NvdZBz8wjdFhRA4HOXMrG7UdC7Rs5l8qVs=
X-Received: by 2002:a05:600d:3:b0:4bd:8d8c:26c4 with SMTP id 5b1f17b1804b1-4bd9e0efda8mr70425845e9.6.1797596741407;
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 11/51] ceph: add ceph_find_inode_nowait()
Date: Fri, 18 Dec 2026 13:24:45 +0100
Message-ID: <20261218122526.3429257-12-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

