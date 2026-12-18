Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596744;
	b=JH6mstOuDc9EBW8llstSRusZM8H2n8CRVjPKYw9Crq6INfYqTT68qxpIEnoQXUa4lkMf
	 bRu28foFOAJoquAUEJnNdfwjMMFmAGZ9lhNST06keF2ZzQhQnRrw8+mzitB2zjNiurJx/
	 sNmHoVA3IXzl+mvaHV/zuY+kxIYjNiYjlIMBCuNPlXeZUZ47RAIGluNbydCyJhcOsBCXZ
	 RSB0EV/jOt2w23+Le3WToo0VXXG65akHFo7XmRts0aL38yigJpmzTiFQQgPzIIrFLpNRK
	 NdQzAAdGxBDNgv8dWZJTRZKKw29Znz3ckewEXY7Qecyh0imIelybUM6HNBtmRfxjO6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
	b=386HWYNF/dfHQwlk6C7YIoaPdkLKG/qqMhwWGl5/bqmXiPMpObGrFuIDiDzspToCJ9i0
	 CzeNsdV8/fVPxsRBnL6/KbiruGsDNQQiy+EZYPBeqC7hS9ggUpRWvWN1yyOc5XEizs7xZ
	 TJwvEH9srJ9wPdXYAJ22uaT5fP5OnAWEaTTMPKobJlWn4RDHSiwpNQWXsP54EzBLKeY0K
	 NvHN0LWS5EY4rF6/RRhZkkvbaDYRP0LM9240H5Me0/DTO9SzSeZI27h7v5EJwYkY7OX6Q
	 8lYUsZmkPvHimGn4AKhiiVAdZnkdc+V1klMO1+xBlNYeU0mJFLmllE1R5szVw95mEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DzjnSca2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC00060A5BC5
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC00060A5BC5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DzjnSca2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so18773705e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596742; x=1798201542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=DzjnSca2+D8VYSP9mNU9LLCxUL86wcWfdCC42yt5GNudFHwSCuuvY0u1USa/AMkspA
         zaYu2dYQGMRkSxYkDlEs7IGs9h6RCxLU7WtghYgUWjoafNuB5ySXFOjZ0FbwnNxeH59N
         2ybl+PP+JG9hVlnoZTD5R/vaM0pgn+C6OoGzwxMuzCd3EbgXNk8GfUjE00o53OBI6c9J
         ndsDTp8SnuCp3suEW/6qC6ZRK6/adaF8zov8FB8ShWOOSm5haTjgGr1KcY9vhFj0qFzf
         sNQG1+dKw5o0FB78w5X1tCkb8huHOxmr2iA0xMlztFqBefhOTtt5QZAW3bDHX0eekyvf
         k18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596742; x=1798201542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=jjVn/CA2bb53spnPs7osctRUorGjWF1AAfX9dyosvaQd8AUKUka9IiBFbG68Ru49wn
         Nf89E29tNe70j/jCyTRsAduIxIXjkoyssiidgdq/+URRmjiD6R0BwsOoTL2DVpbCe/V7
         UCZx09XybMD3MpTjELaNQchcUQaEfYNZVzjfRc77fqiPm9u7BnMU8sqr0f9gdyTS2Agr
         6AxS4TGV/YQdvDspvgUdVbLdparxfqkMVEyhnTMeXFrL2crTQoKxi774GMrUUMQshgSN
         7MHys0ao552fdH/pMQ/EizvwVmrK+A654vhcZzHKia7ityPNdYPIokVpqutUWdPTBxiw
         xaCw==
X-Forwarded-Encrypted: i=1; AL+hErEMXHtL2+FrQ49TWd+6CyWRxKfvm9pa65T853BlEqE1I7BCUAcx3bmf27A5AQb2EWCv8igQ8hB0MCFs@vger.kernel.org
X-Gm-Message-State: AB4q+uErDu7+6hmsuk+6MApXD4NP0l/dwCvq1Q0xK+KpI/D9BgVCGbN3
	e6Y49RcOe3g99vj3Mk9GjNaYHV1z+mmgI4+uu7OjW91Ziof4Tob5ZvVxsIYrLhVEEJk=
X-Gm-Gg: AZFdTZcSba0CdspFQEFarrE15rIJLIU1e707WoWX3F3El/adb9B8g4GmP+FpsyL2rVC
	Xuyx2gTvgwtpiDBY+IoQ29RWS2qAbItAOdrGeXV9t9/D5Z7PTeZF22LIxzGWYbAYX7VGyzsbM1X
	6/SXjGMrwCHV5g01MfwOk1wmFJW6iTdUrWvlAs5Up4RqMLoYT6lzwPfU/joAfXPpW5mE+BHPS9m
	5BXRNIdsYvjyPeJemaRPQraBiMsUogvzRrIU19H+rM1r0wM+klaCFIx7CeGU2AjdvZojO/OOowx
	xoFN0VpUnHOFcUpqZKgsGk+KDRvj5ZYVuxkHE/NiGwYlFvt/eOQzmfZc+cZHHNeaGGG5CXeMwhD
	nJEWfR8AFn3um5AQ914W5IkAFsisxiFUlbIn4Bh0jZP608R7lIH03OuqJFEArsGBxM4XOInrJ1s
	Jf9J9IdVflWqim2V6cKcQR7OsLHs/n1DMZSXL+jcJdYmi78nlV5IhDP3N36IYCTwvFr9SvQ5HHs
	x9gUDZsZqE8sldey9Bxm2UpAa6ORbjDM3mzB4kVvpfDz6CrhKp0S7ihuPOSnTM1Z+oncxbey2+P
	l+R+UCTxbTzaP5Y0D4umEsD+TdcrD+PEN578/qKgbYHQkzWhZqCnu3zACiUFfQNwZDhew0LhrBC
	rs5Kstt2SEAAsGpi1/yUQe24flQn5eNLjHkgeItyPHadx7nxesuE=
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr81097545e9.2.1797596742110;
        Fri, 18 Dec 2026 04:25:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.41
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
Subject: [PATCH v5 12/51] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Fri, 18 Dec 2026 13:24:46 +0100
Message-ID: <20261218122526.3429257-13-max.kellermann@ionos.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  If another worker is instantiating that inode,
ceph_get_inode() waits for I_NEW, but that worker may need snap_rwsem
for writing to finish, e.g. to apply the snap trace of its reply.
This becomes more likely now that create_request_message() leaves a
stale r_parent alone if the dentry was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the parent was renamed meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..b50a99f30c15 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
-- 
2.53.0

