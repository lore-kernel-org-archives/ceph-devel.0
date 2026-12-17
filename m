Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526813;
	b=1HVb7OrKE67kRji6Rn5TqYGGRa1xborHnwZxlZj9FIvc0yWM4PkqNBowFc76pkgfT2ap
	 MqHskeqolwEZCRvTfCGY7UD/D+8ywnmi5zBgkk6+XQQooUGpOY/C3dle/psOA/qWpx6Ia
	 HxQPc3CvfvncJqs9MshygIgiYnI1rWgVP+uB03h1Tj+CneYwNkwGWDr6WpA3++HPKSLFx
	 4uBJ3PfpVI3T34MdTW7M7KYclI1cMOpVJjOxPcBtFoQeWvT2mZcIBWPtCglkbAUuIzxBX
	 3U8gf4JCyzPmlhTlDkdfi2r25rbqmO712PVFMDjexpoXNDtSW002Jk658QHwKwKL2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=zIoR500iMHNn0y2839ANTBMyaGWPpgtFLscVFIYKwDdMrq21sy+/27dT073ehzcHwCnq
	 BPkvuVABG2ZwysfOxQ6Dxa+n5fBvpBUcIE7MsXEysl1lypaCidX0ypbHr3Y7geurJUgMl
	 Hy1t7c5UFuCnXeWI8FbZg/VpUZcVi+zMZRLdfmZryo+QLKpnnUeIcU2sEsU+DdpgVcu2K
	 Rs8txYWZY5tN49v/CgYhErJ5yFgKffPNF3aB1/gWp9VfKp5whEN+ww6zTI1rcydkzB914
	 GINGSPYZ1ekBp2V+kM9NhIJDsfhowdLVQ+aM64qe9k5+FzOg4KBbodJZbmiLqhJpmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="HnbGDfV/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351EF60A3812
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351EF60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HnbGDfV/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so574207f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=HnbGDfV/u02vKmz4KiMMTneRiuGnrL/yjmGOfUi1OyWKJ+DXef+Ca8wQCjSOSNLFDd
         IAhMsWA3L0aUh9OpgvmeBm2rUSk+BBXVb5W1wrznWU61POn85SiV/Q5vMs852Yrs3GwM
         oDqvXJWAYf6XZNpBmaF/fuMJjWu+Sj/GCKI+Q6vV/UMDa7qNBtC97HaNLsssjt7V3xj5
         YK/I+huQLjOtQsQC/4DgX/0PILPoGHR873s6bLYPaKqJsd9XWwTeUKcyFbRnoxjFZxN7
         zDdwcvryDqysh9RZe6KKaqdtxbxT6BArXl79VvFRVxWNXFjMCueLHLPqHNzD6IykxwRN
         C7kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=gIxMbl1QnwF7nfpXuGvrTf8ckMU1N+5nUxVEBhNOkUTj6a+jg5nKqr5WBOaGw07AkD
         CiVgxgVKCHjo6AOTV6jwFx9c15cVC+MegkjmlLGY6cqYXZzGlB+jZTwhBOOeMS0+3Rm5
         EiJMfC8ZoxwTElj70MubLf37zRxeK70W6kYzPud/bwnX9Y2RjYo9s1cUGJoT3YbEU6Mo
         2U3ykjaZNxVaRlqQxzpuBAqGBKjtEcO3nqcM25iA429MDPiC4mFpvDcNtLGp0jPcOKAc
         WLgHisebQxSSUwv+faKhxO/t0VC9RQweEElL+K/L4N8KU/tlI4jKOhboH8DFVxom2QKG
         mHgg==
X-Forwarded-Encrypted: i=1; AL+hErFcjtqaoMVyfwiDqwSn7wMjhBKBBVh6ecXUiAUvZPdTaeVHjqHnsDmYJxjCLf3vv73h/fDgKdZQoFSQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHlZ+K4Sqop8iEZ9gjj5ZzfZ0XN7KSf9biLH72ZHldYl7NfffAX
	yl1nOcBSz11BUdAsdL/WQOyeVHXV7ZLZeT/k5UauvFqm+3195GyoBk2HfPNoJCjGZPI=
X-Gm-Gg: AZFdTZcyZcf7dJlZr54fRNsOOUwJyc/osSxezkB8K5n3ovUGVfACp0sesp22F4m7N0V
	hGJXDdkWmq5m/tgYIhsQlBmXezRC/cZPhXdTt2n+eGJYVkLYoBeRQvmeqmsk5Z44DSMBXPxtdyD
	yeO0ZZnrmXKpQp1kHnIOZrDweWHYfDVcw5AUSzJf+N/K3pfIi7HkupuSgxm+0k7yodWm+PjEtvv
	upMIm1vocOzj1O/ow8c5nclV7+Ip/g+XkJZ1wYUcjBgx8yzCK4aoz+/T9t/4SmcfFT24rrNxHXZ
	1+QZF02sgQJ+hKnbXRlVyC2JSqL6kzbdAC+AiN6Wn49FiEfqNELfnyozd2BTSHs+AKenMy6uov+
	Jy69liY/BbaY3AV+z3JI2pFPfTglw8GGKyKgxTqw802h5MfXvW7P49WrOB9S0bZucTS3m6RNWMk
	cIii8djzDB9YJGsCS8SCNt7iAJKsirEyY9fGI8rN8HzhauGD0PTfJbXpNEbkx9MLvd8LFyApRUN
	/RFqut924lNd2jJpI2msxB7yxKFDr51u3kqhB5rGhNBQTJXsItsehAsbrxyUl5cuFTzBCnHSfNF
	y8gsk87Qi74pUPv1uAsNMWjDPIniQ/W3DAOXbDkqVDkmo6s86Iq/Krpj5YD1aXnwN0cj/h7B58t
	7+IvKW29FfQzE5pySF8/+6+UyeFbdIJrzSDNt1uSB/qq7CnC81IWbbuanHIdifrPhNVsp+BXX
X-Received: by 2002:a05:6000:268a:b0:48e:bf0:30f with SMTP id ffacd0b85a97d-4ec1e42265emr4496272f8f.34.1797526810965;
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 09/43] ceph: add ceph_find_inode_nowait()
Date: Thu, 17 Dec 2026 17:59:21 +0100
Message-ID: <20261217165956.2732454-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

