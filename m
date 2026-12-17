Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526811;
	b=ce13K2Dj5RFl+GkdmrUEb3gARz3oZSMYuZtTB+yWaqYZVjLgT0F8NOBjsjhNotODdFUb
	 MevIqL2Ll/CrWJv9CM87W+oZOtHdUJUnPfZsV5eDckwn7NeBuLWiDhff+012F+gdiRmqr
	 cE8Xv/5dD2SQOHEFYV53E5UJdsOu7iDxg3xwiCwYVzGkgMegvYvlc4IUGXrCV1f9awSJL
	 A9HntyZ6YUOl4/UOiSnaGpucMSBnpv8PkCl6UP5KP9rDofttPwy+pVEeegtygaUSTHH3b
	 8yECYuJxzt2i7gyjjvjRM9AZ+TmS0FgVUiKO8mLSqati7zpmHkduZUNqGLrxwmbtjKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
	b=gnb0siK32v44TB0NYIkEMPUpmCMbOwfDG6P3KhDBGTL0CjqS5OTui9D5zbhrvg1GAtLV
	 IiJbn3smbVrd9LdLozmMqGVYKZDTj+9qG/LckUiXg5OCQZND1Ej7DmhC2FkjbGXvmhy+r
	 WftCYyNbk8odJOuXCog9USe+SVXYDTLq6JmQ0+lEW2RGkAWi7jrU8IaXpj9o1eH9+x9Tx
	 9wFeJ/3lJKlEwaXzePAq9ZgEpStEgB+3O2Dv0y7tb6t7tqXaxV3PVmvBBwEfk5qS6IVi1
	 ogOhrG/1Urh18hmiDtnfepCM1b4656BXlMUhOs6WDM1CluIQeuTc3gc2JyJe/fxTHGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DmJgbM7R;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FF460A260E
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FF460A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DmJgbM7R
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso768923f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526809; x=1798131609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=DmJgbM7ROFIvYqKX4cu+J+z3O4aGlLyiFJcEiY25YYXs8FeNJkp2zC2E7SeQpZLESc
         gBusQAj1wxcCJtPTWbD5rJYp5MywopwKj8qqMQX6cVAIO/k8ux5f9AUIfvaiNeCs39Yp
         28c3Yc/CKm+kExxonIOsy1p/Yo268s1X2vn2AKOxW1PqzTvDgDUAhzACXTmodBGKxIsh
         p96NEHGtwXRyz1GctvDLQa9xp5GZ4r2n+tXGSDQPd0hi/PjNi8KSdl5EfhQcOzrYP4va
         UOyLRdIqlqKhroLkF6AyowgUNLU6ZDGhOpUjiX5HNz6e8e+Rn39GYoGVB8Md6pIggRgF
         P9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526809; x=1798131609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=03Rhmpxki9W92b0AUTxbNnfOr7B5BREGCd2Qvg40K5oCgSH+OToNBesljdeRUxXXLP
         Cm84nAuvB9nStiqb97L8BTSCqPu4+1cxawP10DlPdu8UZ8oQdfs6qK5G86BEAcHem58K
         pQzjWfjQfKySYt6vDETU02AaBkbqVMHABPcDZlXNlDS09w+30/UsXP6hzt7iBQzd3I2F
         ifRVU7vksQPKAgOjou8yNWj70/SLOV+W9T/L3kxmopEENvr9XLu5yBf3NCc+sdXV5vPo
         xu2uVyobKO42KSjd2aXpVw8Cqy2WMzNAqzfk8CxrLtY/5TDFIyVain3u+hoz4+6lhY3H
         20Hw==
X-Forwarded-Encrypted: i=1; AL+hErElrIav2kmgnQE2pob61jDMnsTlgW2Sr21tF4o/LTsWKwyuDWQq5x4uC/8jr2wh9RqMAKRU+1VaKy9k@vger.kernel.org
X-Gm-Message-State: AB4q+uEL2+hASNLCJVS4XXOP24nc9fo+MRR9OSjj4XU7b4LOWrdo9FEE
	adEAla5ERO299A0OI/FA//1e8iPN0WkeHobP6PqxqnraFRTdP4qVQ3lQDwe0RdH9OHI=
X-Gm-Gg: AZFdTZcB8R1e8PY+gynL2mpU01AvZGF3TRnQUf/vCNhzN60KX0kcRybrcIlmz00lHQe
	/Zsew4BD5J780CQRuzOy5cjVzEclfSXIUjz1oyeaS6qjU3CdftgWls1qBKqIz7DtMXbQqlNyS0o
	u2jinQjyfg8ilcoo8LKmeLKWG4PJSuJnMV5Hu7499CV2MBOvfCCtmXCcLHdMYRcr+48GYgHrT3B
	9k343KIgp0G/fjnX05H6ePvfNbk2x9esnHGGcsfNKCttShSExt6y1IeOvt/y4JCrUUjJ9Hw7DXp
	Uja6DK7YcNVu7a+oGSxO7cv5H9YR8DlXrfJq2AGvDXo8eGHTxwGEsDswotEarPC8CiwO2Lli2dS
	hElJ+NOllv8yDKJpgRjVwAH2OWV1tDOCWz+kWCvWVUFnN9xzG1Y15cbleyPoZlybQxYtHBUZMFF
	IlWK+3QD6fSz1fG7yM8XTXBVwA85uBTZjbxYkRKVo9wEgnjpjsWewXM6xCdTKvhmAVL3tmgXXEq
	xxJiMGdZyKA9ySWW71cpa6l49FNv9vTCg7zeQXEJ1RKBjs6SfIEtrIh8Zs+7ooBX+LnMDeAGwZS
	KqckP5Dj3uW+2BEwpYYXOC7xNc8J2o+WkZXa/gHZCElDbQhQ0FKR5ztJpvlBGE6LAtAktyHcmuv
	bu7wg9diJEg+z3df85WeFpJ0AL1YD0a4TJgb53GFfFo47PKlXxL2R+I2lLDUH8tkngSyCc933
X-Received: by 2002:a05:6000:4552:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ec1af38045mr3709879f8f.8.1797526808830;
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 06/43] ceph: fail new inodes with iget_failed() if filling them fails
Date: Thu, 17 Dec 2026 17:59:18 +0100
Message-ID: <20261217165956.2732454-7-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..058f53e24967 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

