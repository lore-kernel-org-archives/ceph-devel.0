Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839560;
	b=BXpmZk0jIxBBKkrUDg1rQAtx8MEjxmPBGlUlPhrBamPgP7AtN0Bcqdl9PBEja8TILEYR
	 cSuIUYfvFmyDKBByLi+2bKqCmHhVhismfAWax9iZhFKDa3f1ArX3i8VR4kMrtE3XS3GQ8
	 RLsJXSc4JxSEhbpNBcHW1RdABM56O+PXDHbmK45m/Sx1XHG2IDNlSxLchv6milH2DmT45
	 8eKbveru6oLFOdq7IuvelQkgGVIr1uoCpMExx78BI8cnitOCP+Uk3UjlnD0kjIOENZDqv
	 26zasbR+Bh3CckJjd6NJPQr1RnWAofJpr5JZt+Uis7CfWo4kbXrBdhNq/Fbg08Rcsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
	b=yQ9XbLiPTF27d1X4Xf+sb/bNXQiBL8EB8HkkBDZ7a36k88pvMB+vvreUza5Th3BjNZcV
	 fRmgU6AlA8PQNxy0+ob+oGJn99YARpB1vS7rIP5Sxkrt3yYmS9EBI6VRkDQ+UWq9wcr48
	 8cDkFnoGkTPrXAvj0G3sSKtfpk3TpA+lXa1Z34/gO1QV/gZlf59k80U68KQRqGqs5ITbn
	 lSh+ujoTkWJTvJ8Gncz8VSXjLSE3fNO4ZalmAM8N47OCwGW4v0Il4OETgEPI0xZXCdpNc
	 4L2s1B2FdVoKgByFVrtfpXkD2ZbcnlswywnnR3RJTW1chYkrB6Ha+FF518cr86WlV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WqTbyZan;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D821606AA71
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D821606AA71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WqTbyZan
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693198f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839558; x=1798444358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
        b=WqTbyZanCvOCm6KAJov5rl2gmVpZNp4T3CUVlDx6xcl5vuekGct022TEm4+GwcxIXA
         IuI/IoYLaqKijCaShoIQ3CVG13kFPytJaSoRPv0vOlf5AwFN+DSe9SqEVWZfNdsYWhkA
         n2OAVEdsrR+PQwc4y/Y0wn6eit7Sy+vIqFkHQ1X4LH6aEKwdqu1DO10XtNyJ3Y/zxASP
         cuagfbQKvcBFdexm/EPcz/fDUqZ9Qq+gXlxjzC7RPGWfu/W62S7tUe/+EEPPdSP5LpQ8
         9mkrV1dNYqIRmBVtWDTD3z5Gx0WidmR9gAN/mLAJpBFDkhcvs2IGDxC5s60nn6zOeHcY
         900w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839558; x=1798444358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
        b=sTMtE/nDqgq30bzaGD/Z9VU1q+rqYw3KWv+rICMeFstfS7Rtx2i6mwo29tgbyqNHp/
         4998PcX7mncDeUVV/IWhQXUacdh/xdR+6f6pANBsIQwdsLf5TRmZqFXBC0KTDGv0MXub
         R/bYMwH4Ve0J/zXPgQ8Ildj365AufyQBrYYE6Iq4vR3h3RmoVnMwQDH/iq6ltq+3nqX0
         PioOUZW4IDBbnG0C+GEfQ2Lh5ko0zmmMZ0rT8gqiPkRuHfGEedC+EUsgFPwwuJWgVc6U
         R22D7kw7ganbFL5g17Lr75n9/XoB0QJ3wLQ8ejxGrALy4lSTi5qo6zlyG4MTMXG3MRoI
         d7Xg==
X-Forwarded-Encrypted: i=1; AL+hErFEFX81LzXrD27DIn1psmDh01mhvztloTOI9ePTKudOf7xrUgjAE/oWZ0USt98Vi/gRXiOVkcXv5VX/@vger.kernel.org
X-Gm-Message-State: AB4q+uFaxeuhedzOR/h4ShiAcoAwV5oyLKK+iRC69SX0JcseXgA6ehlC
	7mLQFeS5m1DQF4lS4e9+aO9rIv7kD855WT6CJnojiqMwsk1EgSjKhZsb3TH55462ELk=
X-Gm-Gg: AZFdTZcQ1Qar18aCoDQ+lE+yeo5z8TKjeuyjpVKAcfcCP010gH7IeceqiDexHvP42PW
	5GFBjizXAv8lsj8uyshClIR8iSBS+BN8JzV3KFKFrU3A0uBs440qShCfUj0I+soYe4s3UVUySj0
	lkynXKbhFCiylqwWxckBFUE4Ndf+9orKzd3nbuAfLXI5mNnYJSzZAUeEI18yeGxk6arxAmverUT
	h5lCTd7Ibxtr1XWm1CIC349r+AxgzeWm9XEihkND7tO+YXhT+hmHCDGPQU+RjcsJn5ZMyp1QIT6
	t6vro+5fWozO/pwwWvHQ+iYHM2LVvDZ+sMwFTDcg7VYeegF5upam9YIv1FhtpQfkOpr8YFsbSFU
	nqJcw/tIFhnkGyHptI0gXdeazh/C5ZGo4tANoFbl0m3ZnMrzyUd/BiXPxNMFsMuYVoBhb9/5xBe
	R7mmoiylCuoero4XZJkUFnukLBPmEYR0tZvXNP0MevhPmy0N7mxwntkoLjr0dBaYA+a5xMios9Q
	djE6WL5oZzoTPeu1/GSzB2iLXZDgGyDfCi3lTgDPKca6nEB0A8vW+0G2QcXXVfdmQ0AMLrsLecQ
	96Pni13HznEmsMzWv+IGM7xWYul6fL4NNu6e3BKO59RKeShqbyz/alKMRcMmdcV3KHoXfAqBhv7
	Rf5Vs7JiE3vY1DLNTIHwcVTsd0rvjcX/MFAMd11FLAQVL/SFUzw==
X-Received: by 2002:a05:6000:2305:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4eee3f6ee8emr9798739f8f.54.1797839557824;
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 17/64] ceph: don't wait for I_NEW inodes in readdir prepopulation
Date: Mon, 21 Dec 2026 08:51:22 +0100
Message-ID: <20261221075220.308494-18-max.kellermann@ionos.com>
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

Since commit bca9fc14c70f ("ceph: when filling trace, call
ceph_get_inode outside of mutexes"), handle_reply() instantiates the
target inode before taking s_mutex and snap_rwsem, and keeps it I_NEW
until ceph_fill_trace().  On the way, handle_reply() may take
snap_rwsem for writing to update the snap trace.

ceph_readdir_prepopulate() and readdir_prepopulate_inodes_only() run
in handle_reply() with snap_rwsem held for reading, and get the inode
of each entry with ceph_get_inode(), which waits for I_NEW.  If an
entry is the target inode of a reply from another MDS, both workers
deadlock, and other MDS workers that need snap_rwsem then block.

Get the entry inodes without waiting, and skip an entry whose inode
is being instantiated or freed elsewhere, as for the security xattr
deadlock; ceph_readdir_prepopulate() drops its dentry so that it is
looked up again.  A new inode is inserted with iget5_locked() and a
compare function that matches nothing, so that it never waits; the
insertion is refused if a matching inode exists.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6c0cf7e57fd1..9992d144a814 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -220,6 +220,55 @@ struct inode *ceph_find_inode_nowait(struct super_block *sb,
 				 ceph_inode_match_nowait, &vino);
 }
 
+struct ceph_ino_nowait {
+	struct ceph_vino vino;
+	bool found;
+};
+
+/* Matches nothing, so that nothing waits, but notes a matching inode */
+static int ceph_ino_compare_none(struct inode *inode, void *data)
+{
+	struct ceph_ino_nowait *m = data;
+
+	if (ceph_ino_compare(inode, &m->vino))
+		m->found = true;
+	return 0;
+}
+
+/* Refuses to insert a second inode */
+static int ceph_set_ino_nowait(struct inode *inode, void *data)
+{
+	struct ceph_ino_nowait *m = data;
+
+	if (m->found)
+		return -EEXIST;
+	return ceph_set_ino_cb(inode, &m->vino);
+}
+
+/*
+ * Like ceph_get_inode() without a new inode, but returns NULL instead of
+ * waiting for an inode that is being instantiated or freed.
+ */
+static struct inode *ceph_get_inode_nowait(struct super_block *sb,
+					   struct ceph_vino vino)
+{
+	struct ceph_ino_nowait m = { .vino = vino };
+	struct inode *inode;
+
+	if (ceph_vino_is_reserved(vino))
+		return ERR_PTR(-EREMOTEIO);
+
+	inode = ceph_find_inode_nowait(sb, vino);
+	if (inode)
+		return inode;
+
+	inode = iget5_locked(sb, (unsigned long)vino.ino,
+			     ceph_ino_compare_none, ceph_set_ino_nowait, &m);
+	if (!inode)
+		return m.found ? NULL : ERR_PTR(-ENOMEM);
+	return inode;
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
@@ -2072,7 +2121,10 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 		vino.ino = le64_to_cpu(rde->inode.in->ino);
 		vino.snap = le64_to_cpu(rde->inode.in->snapid);
 
-		in = ceph_get_inode(req->r_dentry->d_sb, vino, NULL);
+		in = ceph_get_inode_nowait(req->r_dentry->d_sb, vino);
+		/* being instantiated or freed elsewhere */
+		if (!in)
+			continue;
 		if (IS_ERR(in)) {
 			err = PTR_ERR(in);
 			doutc(cl, "badness got %d\n", err);
@@ -2279,7 +2331,13 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 		if (d_really_is_positive(dn)) {
 			in = d_inode(dn);
 		} else {
-			in = ceph_get_inode(parent->d_sb, tvino, NULL);
+			in = ceph_get_inode_nowait(parent->d_sb, tvino);
+			if (!in) {
+				/* being instantiated or freed elsewhere */
+				d_drop(dn);
+				skipped++;
+				goto next_item;
+			}
 			if (IS_ERR(in)) {
 				doutc(cl, "new_inode badness\n");
 				d_lookup_done(dn);
-- 
2.53.0

