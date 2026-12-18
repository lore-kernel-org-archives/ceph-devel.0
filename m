Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596745;
	b=qHOWOBbxnT5Ap0MiBfMspyJgW7SkMBRMyL2YkOUDguB87Lhj68kRoFtPrfWdSR2f2SU9
	 dOo3Vr0LOwil7saz6wIHDt3p5X26ArK7FMO15RrfCndf9nJaPy+GfdSOwUFuYQ23oEp23
	 LjJ7LFEGPhxhIJ0LedXoAzoDMMt6MuPB9md8mZQvMqDx17InT31n8d6/tEGgcZAIrzr+B
	 3jOrkiniWn0YVC02n/P8PzU7ED8sZkG/V0Y06aGfZilP+1Y13KCBEANmM1kd9mC6NzTwm
	 UShtvK3xx6y6pvzBQL6LtsCTqTVIeUC/p8vMDnEPDXxOlP6zg21Wys7uVAF5KmRKb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=26pe11AzMSlHjkX9l0CK1Rn80SetwH/xZ1v89PADpUU=;
	b=GZe+e6O8TNbb98glNtlf3vQLp1QvPbwisn939RjOwH0Gv8SvgtO4UqvoGrxVeQuiEmAa
	 Fd60E26d7gONx6YPFsRsYLJFcg9hZn+jtWcx02Swq2MIn1EaV8nNSNKijK7ODGHwcjRyt
	 +21PGmyBGHuK8nk0i4PysFvZhEnow3OpDb0TpDavxXeALVamebztkqMCIn/LZuOG2hIBt
	 jqSPn0EDNWOiQziBcqUy/QqYAH0UpdyFSiHYaOlnElsJSi+sSLmgfeM2eZWgtmVT7XCfg
	 zekh2hjFAUnw4eQc5C3+BCubhy20fbLrDlCNgGQobJxEXamV8DwApLRPkx/6OlfJT0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XZJUDOMV;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8516960A260A
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8516960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XZJUDOMV
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1392105f8f.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596744; x=1798201544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26pe11AzMSlHjkX9l0CK1Rn80SetwH/xZ1v89PADpUU=;
        b=XZJUDOMVVEF5thxVv07LnEEllyJ5Z8lck36ylGOfH9umDd7p9PZQ4F4YeQ057DaxVJ
         IMgpexjY5Hpeta6jiqsrRhcOdFb/D/cUEn7AODTi51KRNv8awbidejrzkMuF5NwhmH9N
         CG6uDizzxZvi0OQvKqLLX7N8vkDXnTmoAJlrWiVlQ4Xp/q355/5ScLTqxR1cEI5aTqTO
         ZylNI+mg3ARotDvnSYMn0hfb4tS6dsGX+Vwc5DO5xo4s2U5jYwLqfYNp+jZIOIQt7Fya
         xIdi8K8m2jNg4jsELMr9lfmhtklIAYfHu9S4BqHaPID9g+9rMp9ZLlllW5d3m8N2bLLi
         lzVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596744; x=1798201544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=26pe11AzMSlHjkX9l0CK1Rn80SetwH/xZ1v89PADpUU=;
        b=Y4A7neqkr6x3c1KCRWO0zPZc9Zvr1f7N5ZDet09LGGOy4w+2GlsP3piEdPJFdcJMmD
         xeffJXnCzUPkjanu+7oVtGjY61U600RyYYmOZZYtw2UKhxSrmMStVVwFc05CR8y99RXy
         DhDcwkHNz2TbTeB491IshseR+fwbO0OXIutUtegElK2F+S+rz2OeSzXNPEkIDNcahpfd
         eQnhwGf8FUb1c/NG9FqPIQDsfJwXpK5HfnoSQkl060NeYfbKpDAQWPULnTpfLwNHaDzs
         hvOkoBCzfSWJb0WyPoBhbgJL+I+48/ahDw6uj+Ge5QwUjph3yWeGrDUXT8duuxHIxCSE
         E32Q==
X-Forwarded-Encrypted: i=1; AL+hErEdPLtwigkZCGJHxe73m576C5tXpokXt1zVtMnuYEV+qj80KILGLSHFcSBHHMdadyFiMODlqpcH6nUt@vger.kernel.org
X-Gm-Message-State: AB4q+uFv6Mz+3JEa4/NNJ0BCOQsXjjj+eIk0KO52sUa5HRSVqkyyOYPf
	yko46DMeVYIzr7mhMbNghDVs+7/D84ueR4LVMvXngMKlTlXWxPw7ZVJSTcPTePoeC4thKzdJdAy
	OXOqrlTo=
X-Gm-Gg: AZFdTZft6UmblyFCDKcDzr5DwNWQbAA1jCtM0jeZ96/MRjHUpuJ53j0cv2JOux4Kchl
	GPWOcN10k/mUfrNVxT2CvP40AgTg4xp6XumoDwmhVqTymMhmPYehTeP5JwYz0CW0fLUg1cqD5T2
	pPo2iSAAz1FvwXdNA88+5Oz7VjJztyL7hwNkpGnEJ1CWIbq36xH22wvFB36hyz4z9KQz1mvfnWB
	Diw9LCoGCSyueuuXAFEn3dEsMFKN+6fMDOXr1NV0spNoPZLrdcSM4HmJc4xbl77bV8ib07gJdSf
	GVKq8nMQH6HSdj8a1k/Dr4hUKk+XmInrkSfnrEfNQCvqCrzCO0oL/glNGcVidP9ndF9p1JSrgyE
	4C/aUMztZ//NiuZkWcC4VRT2l1xl2hMBADaiXy4GRhhJAbGm15Y3TglisUxeIjsYsPu2tAuxZET
	27wvinzcJEuPZylpCOz6uomjntDfcC5hRpy0LD2lg7xMdtbu+ea2tuLNmri1MUh+3QFz87e/ZoB
	AsLwXE7UVEKuOyDOkUXlgV2nTy/UhT+BHrHKspw94vcTSafl49yiVqtCsSexdXrx/P8l1cQKaZF
	cBt3nXikkGET7YBFIRQgBmrtRUGYiKAnFfxCJfqOCQrt/magV6NyxUnEC8xJIcYut9WI5AlBq1E
	0vxxNWppgw5VEVILcAcl+Mng98zTMvmWZBoMAWGh8ywM9zRdVhoc=
X-Received: by 2002:a05:600c:8b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bd9e0dc0cdmr88794915e9.32.1797596743877;
        Fri, 18 Dec 2026 04:25:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 14/51] ceph: don't wait for I_NEW inodes in readdir prepopulation
Date: Fri, 18 Dec 2026 13:24:48 +0100
Message-ID: <20261218122526.3429257-15-max.kellermann@ionos.com>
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
deadlock; ceph_readdir_prepopulate() drops its dentry, so it is looked
up again.  If no instantiated inode is found, create one with
iget5_locked(), whose compare function matches nothing, so that it
does not wait for any inode, and refuse the insertion if it came
across a matching inode.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b50a99f30c15..f995d17f1c08 100644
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
@@ -2079,7 +2128,10 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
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
@@ -2286,7 +2338,13 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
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

