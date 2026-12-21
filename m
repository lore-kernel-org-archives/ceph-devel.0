Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839570;
	b=nZwCmAV9ZNL5ux8Guyfew073AsLL93cD/TWfSGGhGU/rBEtsD6rk0DQ5PkRrytBLaI6h
	 rFDATVsFuzTJsbTYiu3m43bG/pSywoOlxZ+McVsY2Qi3x9MKnvcSTAkCHmMRgV248qrbD
	 NjW1oJ20424TCbn1tv40S3zT0gccsryd/mcVd5pFATtFEIV5pkEsjjgIVXGP5U+GwsTqH
	 yUk2hFTlW5N9dQWAHE7zK04LVMQPRQQqzt6Tx/FAPaJhiWt1vFI4ONV5YSXt4k7DQzoLK
	 EOCzWGkN1X9QfKeVLtr71o/McVvffSi1Jokp8ajf5axzLTmORO86lu98G+t/7rA23Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
	b=ludw7371ZLaev//+XiGKzh0OMqvzoDHcaBp6KQCGs1pi3rx5+08KJfN86yAjvwMiq36f
	 m6fzwKQGIKmljiWZeTJ1bBR5lYZM9CoC/8b8OcsuUSm3HGJ370hhZTXbfx/X98FpuHSxS
	 RQrNo2U3btx68sHlz7JZRME4y5x547GkeSZo/zoBA05zSK+P9OxWniRN9+7ffmpTjp/hG
	 PXUE8CUJK7lus/N3PipG68CSEiM/vCip4zxeOlhYv1ROC8uLxG5poqrafhIcHTsIZCkE0
	 Hj+3+T9rtRPS5e0ophBZiZWsMOGWrpWR22laHAPXkP63tD/HOuvrmXj1WqFN1LGrGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WW+nltv2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ED7606EB31
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0ED7606EB31
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WW+nltv2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso1353713f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839568; x=1798444368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
        b=WW+nltv27WDBdxoXbenAJ7O+D31RtuQjhfsKIzKXTyAzUuqli0KGFuYgXezYT4AAXK
         +0ZoK+kKsp6CAqqt8j7RTZbtpSeefY7qAAjSGH7HwRAdlKX4UiOmOBGoBeQfGeX0IWIH
         r473pW++P6yfnHZ6tsw7f/cu1t9gSR9a+v6vfj/jeWfn+DcDcm+FAKFm+noPttDEE0zt
         eWV7jFjG6PuSyBcc7ovAIswum9fRatVPv75oXOfJ3Xu6a21cflIgsHp87HVgmTJ+mv6A
         a5IgvLkaIAkwsBAvBLQ4zjdAVI9FiUdqZxaNs/pcO5AE/GsyuPXCNbSzQqKvwNH2ked4
         zkuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839568; x=1798444368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
        b=jYUJTIXx3sIC15C9bAtn3qF5YnI8QRTEcswEpLIKtqY83pAqotOr8SSA6iMTltBgfV
         WRnMOa1qSCp/1KVN1b3/Lp5JpfGiqmQXuQnkkjD25yoYjLpClXuTMcSdMz+BkeQorDrI
         FLUkfdn/OKFC1eiLaVKacIVDQ9N4C56TI9CXu8/bI/w687xCgyli36n0tYpVNZKBfP0t
         4cjy9v2gbV6ikgncUDvhHpQHpI2yHZijQ5gL/DrhrzUtoou5eJGISPkgl/L1iCoaCNIp
         wl0RzRKmzZVcXc+LFx5StOxx4/7MjYc/kLBlMWh91Fezq03F9HTUCd7yYLQNgZCog+yw
         jkfg==
X-Forwarded-Encrypted: i=1; AL+hErFBzimpuIYhx6gRVQrspAGlNOnOAnC0PDl05Ryys0cNQRS3zL3td90Kc9s7BTX9BYULhpxx31yz9D4Y@vger.kernel.org
X-Gm-Message-State: AB4q+uGgGHiXf3SXxBmJ6wca9nAKZJxjytXdqTeXGr73uSeU0Qutwv+o
	DkWvuwRRaNRrmTli+snph2tDbbwegopotzHnKAh8nxqikTWJsVYifpd4Qi5DdlYMagg=
X-Gm-Gg: AZFdTZduIMH/5IjrGBSioEhzbO/LYnc3vdOejCwxdWwxGOoDetNWy+LPBaeWhRU7yBp
	SGLeWMakyUG1x3av57GCQ+meqZyINyAg1++GQpPzsLNj70xdC5GupvTmx9Lu9mnlikkKwveU7o6
	dftZF9v7nYRY6iF/wdKz2yfOtl+E0BtV8nyuhWz5v5m4fJ36KQ+ydjk2iRfAoGziZ19N2nrNOgR
	vzLKJ3cDmPsiCpAmxEs5zlNP+0sn92oopS84juntkJadscKAqaB8Vbi1bBEddbfb9JgI6Mlt+wY
	IKHamab+mrfDL3BwAsd/UaOEm9CyMHBJ53qYF8j0wOkTF0HLyEt9fyh2WXmtycA8eKpG1xJwon+
	8odn6jFWRB6W5aHtcwBvdhqMBnvvnUbJ6M59FAdhodWeWVlkGMa2pNgwPILMO765KbjTgfgiCIq
	ExTqsiSAJ4a03nXrLVoeN2alqiSMFrLMvTBKAxZkvFFSHGKPGubFTU/WPhU1OYKSkk/gnIleP0m
	OeP2mYYHTcorFtbpsvTTKcrlkfYI1XQAx5HkcoPdNUatyQrSbfk/D6CbOcKOvK+c2rVy374+abw
	OKxD+cG9P06rx/4zuiSSfpYfUey3oBPnc0Ql3mJcghQW2M9otZJzUyqbHwz2UPh7tQiEK2jCsgV
	6UnoT1AUVRlm9FdCkdjGprwfUSQUQ7QDnkFuGEyIFxHXCKyECPQ==
X-Received: by 2002:a05:6000:2006:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4eee32f1c03mr11281592f8f.15.1797839568506;
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 32/64] ceph: split ceph_inode_shutdown()
Date: Mon, 21 Dec 2026 08:51:37 +0100
Message-ID: <20261221075220.308494-33-max.kellermann@ionos.com>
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

Split the part that marks the inode shut down and purges its caps,
under i_ceph_lock, from the wakeups, the invalidation and the inode
puts afterwards, so that a caller can shut an inode down within its own
i_ceph_lock section.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 ++++++++++++++++++++++++++++-----
 fs/ceph/super.h |  3 +++
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index c3cc84637e8f..ac8094498e3d 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3450,23 +3450,34 @@ int ceph_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	return err;
 }
 
-void ceph_inode_shutdown(struct inode *inode)
+/*
+ * Called under i_ceph_lock: mark the inode shut down and purge its caps.
+ * Returns the number of inode references to put with
+ * ceph_inode_shutdown_finish().
+ */
+int __ceph_inode_shutdown(struct inode *inode, bool *invalidate)
 {
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct rb_node *p;
 	int iputs = 0;
-	bool invalidate = false;
 
-	spin_lock(&ci->i_ceph_lock);
+	lockdep_assert_held(&ci->i_ceph_lock);
+
 	set_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags);
 	p = rb_first(&ci->i_caps);
 	while (p) {
 		struct ceph_cap *cap = rb_entry(p, struct ceph_cap, ci_node);
 
 		p = rb_next(p);
-		iputs += ceph_purge_inode_cap(inode, cap, &invalidate);
+		iputs += ceph_purge_inode_cap(inode, cap, invalidate);
 	}
-	spin_unlock(&ci->i_ceph_lock);
+	return iputs;
+}
+
+void ceph_inode_shutdown_finish(struct inode *inode, int iputs,
+				bool invalidate)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
 
 	/*
 	 * The caps are gone now, so wake up anyone waiting for them -- they
@@ -3481,3 +3492,15 @@ void ceph_inode_shutdown(struct inode *inode)
 	while (iputs--)
 		iput(inode);
 }
+
+void ceph_inode_shutdown(struct inode *inode)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	bool invalidate = false;
+	int iputs;
+
+	spin_lock(&ci->i_ceph_lock);
+	iputs = __ceph_inode_shutdown(inode, &invalidate);
+	spin_unlock(&ci->i_ceph_lock);
+	ceph_inode_shutdown_finish(inode, iputs, invalidate);
+}
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 3fa785e567a4..b62e0d4cdf5f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1276,6 +1276,9 @@ extern int ceph_setattr(const struct mnt_idmap *idmap,
 extern int ceph_getattr(const struct mnt_idmap *idmap,
 			const struct path *path, struct kstat *stat,
 			u32 request_mask, unsigned int flags);
+int __ceph_inode_shutdown(struct inode *inode, bool *invalidate);
+void ceph_inode_shutdown_finish(struct inode *inode, int iputs,
+				bool invalidate);
 void ceph_inode_shutdown(struct inode *inode);
 
 static inline bool ceph_inode_is_shutdown(const struct inode *inode)
-- 
2.53.0

