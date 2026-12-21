Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859196;
	b=KFVSMI23xQUqhTwWFjrEwd6CEaxmcrROWWNJ7IqcxD2rD+VKfP5U3zuifcT69cOw3ce/
	 xPfIcpGoFlTxG4FSUhVQ/+e4+H08xUdL4EK4fVeipXLNTkXmobvHTCvkiIQqhkJU8Bqp0
	 8ZqgX+CR39fyER2gqGwajQ+cCLchQ9DaUaYuUIO6UVjE54QSSmEspBL9VGUj2LkJSQnDP
	 LtH6ccNr5lbq08PVBRIHJ6RIXlep0MelKcGBiYsb59srLWfQPCpafskPiwIPgEVeiXGEe
	 4+vp+pBzmQukr9cuVt8+6gmgIrxXW4PU1bb8b3IUWMsoiUnbtlgdLIU/+SlfjjHN0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N4E7RL/bDisP/ATujHpvYmIQJxehfBwtXgbV4IGT3R0=;
	b=TgD8g+xoqjaxSO2gR5xmYOf5GciQTg26p3pH8+YQHu+APrEFrxkNDCRfDJreD+14b1oa
	 RaPXoFjwLNr7mtqjq02rKQpTRRgcddqgAtliclpYkOEfoMw+edS9DMgNhgFkbRWVfWz+Y
	 0dRwQFhZtY4/SO2GurTX1+BhQdLS+s+O2wvfyxVSl8Btiy5ceNruaxrhIZssL0hexwjiF
	 AQOc7qXpXcRJyFt7h8DcQyTYG5QIzKKxN2ZtGjF8eFvreQQ5Z67IAmhZ5lUzWCqsM0BOv
	 kO+Bcn0fxve/aSOJF0zJi29vK3ygWl+vOnt535J+IZWTLb3H0fbwPpl39rTeeU5lwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GULWQfPg;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85551606A333
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85551606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GULWQfPg
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so29934065e9.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859194; x=1798463994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4E7RL/bDisP/ATujHpvYmIQJxehfBwtXgbV4IGT3R0=;
        b=GULWQfPgqGcfa01q6iAIizU0G/8rXFqXgPjr2Gl/1AbVoKjZZ18P7aOOZFfWnNMxBh
         2h1p9ulD67r/9ihqsTjlzdBA1pyNRrl1KqIXG4PPgH4pOPrapRF6dLvTXDLH+Fh3lo/s
         ht0fyD9MUpoAkkiVNgwxmR1TjAlB2MS2vT+ntacA6rFyCEF9lJPQ2HIu7s5S0czR/t2l
         NgqnBGOJlJfsZvsdzyB1I9RUYX+TQn3C0wDNLcaBYxp5vzTpGJxOWgo4XsclORQDWEKz
         EHv+CiRH1XV7mvSNupYVwPS1MFAAFxEiXiT4BspefubYuddVWHFipOtskqPyg7aGhwcp
         aFKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859194; x=1798463994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4E7RL/bDisP/ATujHpvYmIQJxehfBwtXgbV4IGT3R0=;
        b=Op3/kivXlWh9uR1sK+RQBT3PCY/3oUNGpLtFfQ+zdhd+fC5J8SV8i5ZyqIP73ActMU
         WmEqU9r3IRkSTHInLPa0Ilrl0AC10BqsrY6K/ukHxrvXaP/a6vWwfYvlF+BxudPQXyC4
         z8pvSvajEAMRJE3uO/6UrKr5a7ZGyneoAsHyQ+neTkUxcGMmRLiMEqZhysUK3t2GlkVu
         09Bxgko6x9dDx82WpUgMYkoJGRnhGFU2Tkz7CE0gjWtFsAk67hW8+4I9UsODOpkrbi76
         CWM3mVNuBwAq7okUg8vtPeHkiKiA5YaKCohoZpksB0EL+UNGS0eSsmuCNza2anCLhqFY
         VcaQ==
X-Forwarded-Encrypted: i=1; AL+hErHRgSzMcatvcLpau+tdNYpr4K/Lpwt6yjIr5bBT8zL4pe43sBxhB8wX6nxirPMCyLn7J0LpvRiP4yRx@vger.kernel.org
X-Gm-Message-State: AB4q+uFsUMQFZuoOqFwKZyeRUeAea+Z5U60zxNYO7hJjEqQU3a0PC5Ap
	/yIvjFrPm4BslW+j39haKruhh+uow3LHqcFU/0Zq10kCBHRZ6d+kc0Ow40rw3wX4rE0=
X-Gm-Gg: AZFdTZdtreRiLVVC/rv3rV7QdhiENwUfcbE+l5GfA/mK7jAHjJs5fLZDSk/6yp6XES0
	mM32+clecn2rkhBnevuGSW13ZKO8O3++a4xO7D5zA9u+trv6uo8TwxTTjKfvxw+I8nyqOVwtWSA
	H4CA4+kFRJZMhPBxplsBxug0iLUdZLhyAEBAleMwvLeYX4KWd2lUQxOjyD65Jys7ibh6ujx7v01
	TrNnTr3HXuu7UdVi5WRdAHOUqvP4ttf5fZabmJKmKi4N9dxmbk7MwgaiZEkcqn4qxvS37Bv1IGw
	n7gnjEi5xW9qk2PpeMHrRirLJXbWogL7GVKamDehe6A36DTKBQNen4t9cRR2509KX4FCmQXCE2E
	0+mHyXBfhJ1MxPe4MlNa2bJeX1QuVrVpibNomJiwolwlVBUJVllvFWLgDV99YW6JZtZNNrGNcLk
	v+TDr7hAeEeFAemdbLoI8AKfXCcF7+ijLbfyb0D+oWuGlgMHl56OYVJ7eqs+wJVbwwqthc/NbZm
	BQ9ehZcbdAiIwhZZ74rZc7WAJ2ygM1VIAgjmYTWK2SJfam/80MPMwpmDXJW3kQdIcOC5/kUYFa3
	ChgFPixfdSKH3wDMEVTz9PT8AW6OFCMFha2Hvj6cx0SvJDzAx2O/uILKnVxaFIwgJiPyiW25yfV
	Vl3aYkeToKTe1FjsxJCH2ADvOuTxYzriNB/+0ola9qHjXCQGvdEs=
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr91908575e9.12.1797859193935;
        Mon, 21 Dec 2026 05:19:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm203804935e9.9.2026.12.21.05.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2 1/4] netfs: pass the kiocb to netfs_write_begin()
Date: Mon, 21 Dec 2026 14:19:47 +0100
Message-ID: <20261221131950.787808-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

netfs_write_begin() gets its folio with __filemap_get_folio() and
FGP_WRITEBEGIN, so it loses the IOCB_DONTCACHE flag of the write, and
an RWF_DONTCACHE write never marks the folio for dropbehind.

Pass the kiocb to netfs_write_begin() and get the folio with
write_begin_get_folio(), which turns IOCB_DONTCACHE into FGP_DONTCACHE.
It also passes the length of the write as a folio order hint, which
changes nothing for mappings without large folios.  Ceph is the only
user of netfs_write_begin().

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/addr.c           | 2 +-
 fs/netfs/buffered_read.c | 6 +++---
 include/linux/netfs.h    | 7 ++++---
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..6eb1b88c4138 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -2501,7 +2501,7 @@ static int ceph_write_begin(const struct kiocb *iocb,
 			r = ceph_write_begin_noread(file, mapping, pos, len,
 						    foliop, &dr);
 		if (!r)
-			r = netfs_write_begin(&ci->netfs, file,
+			r = netfs_write_begin(iocb, &ci->netfs, file,
 					      inode->i_mapping, pos, len,
 					      foliop, NULL);
 		if (r < 0) {
diff --git a/fs/netfs/buffered_read.c b/fs/netfs/buffered_read.c
index 69e68ef0652a..3eb7e41e4ef1 100644
--- a/fs/netfs/buffered_read.c
+++ b/fs/netfs/buffered_read.c
@@ -736,6 +736,7 @@ static bool netfs_skip_folio_read(struct folio *folio, uoff_t pos, size_t len,
 
 /**
  * netfs_write_begin - Helper to prepare for writing [DEPRECATED]
+ * @iocb: The kiocb describing the write request
  * @ctx: The netfs context
  * @file: The file to read from
  * @mapping: The mapping to read from
@@ -767,7 +768,7 @@ static bool netfs_skip_folio_read(struct folio *folio, uoff_t pos, size_t len,
  * Note that this should be considered deprecated and netfs_perform_write()
  * used instead.
  */
-int netfs_write_begin(struct netfs_inode *ctx,
+int netfs_write_begin(const struct kiocb *iocb, struct netfs_inode *ctx,
 		      struct file *file, struct address_space *mapping,
 		      uoff_t pos, unsigned int len, struct folio **_folio,
 		      void **_fsdata)
@@ -778,8 +779,7 @@ int netfs_write_begin(struct netfs_inode *ctx,
 	int ret;
 
 retry:
-	folio = __filemap_get_folio(mapping, index, FGP_WRITEBEGIN,
-				    mapping_gfp_mask(mapping));
+	folio = write_begin_get_folio(iocb, mapping, index, len);
 	if (IS_ERR(folio))
 		return PTR_ERR(folio);
 
diff --git a/include/linux/netfs.h b/include/linux/netfs.h
index e5961450f3f1..c92f61d475f1 100644
--- a/include/linux/netfs.h
+++ b/include/linux/netfs.h
@@ -435,9 +435,10 @@ int netfs_writeback_single(struct address_space *mapping,
 struct readahead_control;
 void netfs_readahead(struct readahead_control *);
 int netfs_read_folio(struct file *, struct folio *);
-int netfs_write_begin(struct netfs_inode *, struct file *,
-		      struct address_space *, uoff_t pos, unsigned int len,
-		      struct folio **, void **fsdata);
+int netfs_write_begin(const struct kiocb *iocb, struct netfs_inode *ctx,
+		      struct file *file, struct address_space *mapping,
+		      uoff_t pos, unsigned int len, struct folio **foliop,
+		      void **fsdata);
 int netfs_writepages(struct address_space *mapping,
 		     struct writeback_control *wbc);
 bool netfs_dirty_folio(struct address_space *mapping, struct folio *folio);
-- 
2.53.0

