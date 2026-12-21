Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839554;
	b=LlOe/Gtd1dJ5jR03OZ2HeHgEP8U1DTgkryftdEurSKvuLxDkIKcVUsNn9LqooBEcR2kw
	 XwIUXCOiO2fZGdHer3BmukKb1Wtav4bql6EYPDUaiBcrcukXpqjCKk26+yIUaUGpwqxF2
	 /nIgHM41z+wrAtA3Tt5R0jUjy1yb8y+fix4cgASqzQsUPuvIwLmJE9k1WzUmWkaXLSjxU
	 XAu2Fd+UcbWueh0D/73d7KUFVSW0qjtmgy95yP2kmc3b4t83VwkeDErj6+oxV/KL/riqY
	 1/6D2OEbkJEgMCtKdeupUta8Ln0c66h5j5is/xBvezVrhOVfxVFmONyuWxONbNusd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
	b=Gi32yLvPM2xIg5SRxTqpcq/A1KSnjp/sRdnE+ROX2HvjvbQg3kvcYkaxRyHBNMM7JB0t
	 BVZ1Dx6/vFtpCd02iAs78rYQB9Az7h8nhujRAscJPYqEdRijG5sYmCikOqmTHiLv5w4X+
	 DBWc5Mi53AHlJpauIUKSmnbeMoyybhIEjisBZeg70NF2T6WK6ddU08wN50A12pkhyCpYK
	 slpxkndG9Us3Aii2WWb5vgZNzKsOEtN/Lmf33Zl3w25LzOWSKxXH+e4cnS6kmjbXtoucL
	 B3a9TxhCNHfkNT9zLsVcsHywaj+ODNT5++NRl7uIII3tYx4rzWlMmriIEhqVru0f1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MJXcw8R9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C892060A3810
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C892060A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MJXcw8R9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760087f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839552; x=1798444352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
        b=MJXcw8R9rPa/3QI7b8B38ewqZkeMrlPX2wPrhBCF7/9uH1521/duh3jLCDueV57eYW
         lFqj1ODW5Gq87gE8eu0ZKCYEkEqJGJ7N13vXZ1aFT4a0i9oporx/Gcp0Snjkb/1f5wip
         4KkSsOlhoE+UFUr+yTUPH0gop8uZuMyYc/JBqP05PlKuu1ZAg+elkJOAEQY1BqdrN3T0
         vtVsw0qlldiHu7JLYjX8cwaWD6aRTL1OtCkk1IKYTRnLiRNsWvcUGSrUrmyR6bPCwg6b
         EHb8gXILZLSKMBWgWHFQsy+pPAbxkUMJDVuzJoNPa5L0duecRnujn9A/Sz8YkCBquRNd
         Bthw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839552; x=1798444352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
        b=UKpXf5nJs5o42rZMVizApq9AmqkDsOBX9fVtfhbuEW8OzIQJMofBCHC7Oy0jp2QYsK
         KuTvTBVX/E+Q0a+dF+1xKdlamf3zD31WCgQw6ZTgfSioW/I5gqyWuZkaEEv81hIhk7E0
         VPeCwHrFYhDhXqGizI52Y07j50KrGyTYFpD93LRD9qhYZAuznncrhHLeP22oqYrChEY4
         9bAcdTa22dildvmxxOxijUnpGEhIKB8GWlm0wHpNrSNkEY9shpW29vsaA/LyIEBq2os9
         LAuPINk6YDbSKzNEK8Cy1imIGeK62Y2y+brOAL0F29zt5BbbzpoG2hw9/oRp5D3H3xOe
         mRGg==
X-Forwarded-Encrypted: i=1; AL+hErHxNIyF5zR9qcSjaUAWCCt4JGvKNKvm52RvX3Ay5K2CiK3Vk0h2+w0Vizh4ykPR4pmPKFIkXGITwear@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ+KPVNowv7eBVTgPqDvCu/vXqLtfqkgClUtkZ7JYg1Q7fWY6e
	FUY50FPQnkloxC2i1pbzSELrOM3Ly+WdX0ep18y1Ir6Li4w8PT5xWB8F/8VIS8OC1BQ=
X-Gm-Gg: AZFdTZesXLE5+ygKjum7G9/hjotzN4V8gHvRnDeSDvhaIZsHehNWA8Z/GEqKNGJu5OJ
	o4/H1pAcrGIX+9peei+fvECr4rocPdLTh5oDu6LbLEzU2nDOaDxsg/kHgCja9NWOK7W/I0nJHwK
	OnKJdEEaW8mbtGJWUFrPUDv5YWtPfKwyG2ToHgoZRknaWsAHtASoqN1aITKNpUOkm/and+eslTb
	XfVwKHwzoqLDgO5Vfz8quDJ7t9/kll68px8wVtQQPFPHzKuntpIHqlrNySpB2/U/QmMWp6Lss+Z
	ReuhQp6CSVPwYj9A+9Wx9v04rOV1O73ZnG8o+ag9AqBKENHABg1H1gCdxzuTmwrg3NrhK7Tuqpy
	oAD/xAp8byHsfuPKe8/bUnRTxm8g1VyVfnlTO1P5N+mk3dwhcJkF/02EY2CimohaoxcIzWe/xYV
	w+/4V4cDEuR8FFMetkka+N0KoAwhER7FbFG2VN8PntmxvytXKzV/Qroi0GbwHgcafZbDndbuc7q
	xhl/hC0sWBjauSOXg5RMIGDR8qogQpYYvTJb4gGnQR6yPLI19g6TUu2oh9FRJdgUeHEXEPBGJMw
	qnS87SLva4tfw62PPT/501mpaLaA7UcmS67QQ5cTiLwBi6mZRS5OdNcXspkjb96Gj12a7Witn3F
	cD7jkGJ2igvJYyhkm/ZtQOeFhfMB8jwH3pMVKEYfdl+78nKgUZA==
X-Received: by 2002:a5d:5848:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4efeee026f4mr1378936f8f.6.1797839552287;
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 09/64] ceph: fail new inodes with iget_failed() if filling them fails
Date: Mon, 21 Dec 2026 08:51:14 +0100
Message-ID: <20261221075220.308494-10-max.kellermann@ionos.com>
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
index 700e7e26795c..4fc9dd88b288 100644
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

