Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910416;
	b=FCgRmdh8vIWYZ6rj9dBIbB1pvPLr5Rf5PBHKftAlnMVt61lg+XR6vjwD4H712cP0C8lh
	 ZpfORQUZoC5ykJrOnZ5v5bdALC/cw7BNjD2LnoqM84No1lH8wbVdTEYX/iu1Hn+Uewfcv
	 3iqg5z087VJHLegHIt8E93iKfFcP+MGs6YhAFayU5ZH8sgkACADWZSmgF77GJ0CMU2noY
	 LeLA7o92HiGdTUY1lHzBPTWG4c+z4ZM23vtRcyGI0ekG18oq1UQeSeiEU7q9ImudLOEhS
	 HYOVAu0nIw7l1YHFLT+u0TE/bAslmRA0/Uz6ks0+UTfuGyDB+gyoz5Zv2W+ha2WOAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGdXFICWPzOOVJ9wGR451xWlnBdubdjNZSruIg+/fME=;
	b=airvq4ByZPYCTDodQ4KguX7u+mkGyMsl1fUh+browmBBJFIXpN3uVH7Bz4OORXJYRCpp
	 ne/D2rFgbwmldsjVAxsk3ux2S6mfHlpxX7cGXeP3XZTTcgF2EbtwnUKkmy2dAx4gMNYoV
	 0Hs4WVolU5ko3634WRZz2sn1BFOyYiX7r59Q6ACtBRaq2ZaN/LFvGbwFX4PA+tR2LRKQ1
	 12bRN8J8nWi0L3FFiTybqxM6yROAPQLEJxcM4q007DUgRJ/5d1+fruz9YViZ0yA3NiGcd
	 8xKt+j/usVLOQCWiKW9Yvxyquu4HjHIz3my1+Q2BnUyCmX0jmPfz+4bjFczRKsqN8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MidkNE+V;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6ED7606A686
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6ED7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MidkNE+V
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so1767906f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1796910414; x=1797515214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGdXFICWPzOOVJ9wGR451xWlnBdubdjNZSruIg+/fME=;
        b=MidkNE+VKcZbSEu+v16K1YkXKiF6fDl3JoFlE+Hva9GuvGfeLL8kBSXtI3HmKcI0w4
         krZnxMJLe7/tQ5WCSiAD3LQb1JvJWq3TIhxh3Q4RVmKBWvFOWq60Uwa091QoDj0NDzpX
         oziUzcLTNkqdCyqEDjR3lg0jUB2X33nBuPkv53eic1yf4sxF1q+GHSbcqTi06PX1Eu3g
         NNhCVDkAhC72XDZCIMtNOtt6/DYBlBEecSc2UJCVJymbYCfpcOxezU2nUS+m5t0vMoFt
         H/JRtE2Regzj8aduYIGFoKj/R9t3VnDwpqqNdZRwSjSf5U8eK6pZSEq6+9G1Bh+Qej74
         aPKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910414; x=1797515214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGdXFICWPzOOVJ9wGR451xWlnBdubdjNZSruIg+/fME=;
        b=Zguc3jjAOhEhmp8zpG71kbRO5XFyuLHhgB/x8iq2ZLHbiPgdEAGRSo8amalEM9c1qI
         Uy34XkVoEpU/5cRPRjAbPSjKvstQbp5ID7H+VKza+1jFi4Pjn8GIyzDcb0Ftk/0gnOee
         EgAYzwTdp4PnONmGC6sJw9MHsAwXgZeU8vKz7XwLLNBeP42S2nDy4+0HF+AeheqEJZcE
         RYfo97xwYsZh4daZo1Jun/vC6ywC9MRwaWuDykYmYArqRUSD1B4ncy+4myPEUWi/azAi
         vBu+ON98hNdjXeM8mbZHB3H0axC3FXza0bVSaK3R+ZRP7tjbvGPryrp+q6hkw30WFvgK
         ipvw==
X-Forwarded-Encrypted: i=1; AL+hErHku3OKs3iq+b8XFHPrZ6S50ArXeTdvirmog21EEao4cVy2ngy+gbgTilMhcNExSpbomPUyXgy5/1xq@vger.kernel.org
X-Gm-Message-State: AB4q+uFEfcrXEqUM5wbejEiqG4ih3ohIoMOSLHvDE9AjXlGVL6MG4rSm
	JAYDlUBykDE664ZJEFBIXlQhEvD3VuzNgAXSEU5nCx6AlYY5LzpDa3PEVGpl3Xv575w=
X-Gm-Gg: AZFdTZeuUrAlJpDI6xtp7iTlo1SJPxMGBb49LQypErDlG7srjRvMKWB7dR22NoVsGhG
	iOD2zUFGCeeL5RGI1Ny3Y4K7i12Gp4DmfvmBsgxLwhtYGEaJLs2qBJvpWRTsL8gzFCJGLlJhe5y
	lo0lqePsN5Lx7vlvmbUxMIDbmeC3qixwSxxauvW6e5o1Z9zMfiTPHFlB4wdkvAyFQqjzXszLa/W
	TGICya0GM3Zp34s0PmTQ7aQtrDdK3aI+80u+lH+OLYHtNt8iRYA5eQVuRUB/QtnwEiTWzJXHhMD
	YWRuMLGEb8j4m9mauz0jkMvSjs1XsQ1xvbLzBQha5d7icF6Vc+YO6aaeIGamw0rxHDEnJ3bbSw7
	3nKZZkCuhaZyDkdT+Y/TSl1jkyFL+j3iPk9G7rTkbqY63hk7+aLqK7Nt0+9m5JnAC+7ZHPZpDCX
	VrHbpSCYNdJOA0j/docuOb4CEjbDqDsMdVAfzWQuERR+Vgtvcb1/xFS2RKM265arSE/fydjDlGx
	kQsHwTAGWPqQdPx5IFklAy9pDPixt5dyTH33J8Xh8uIh9NQfiujGe0e9s2hutX9TbI3qP1Vk/8Z
	JZwzS/n4QF7zsocS/lFhv5UY/oo9T0qVjphO/aedi4A27Ys6o3vuC1RWirEvHEzwvrSuUWaVVNj
	wAx6VdPOdpI+/JAAz/1G7yj8HH8Iz
X-Received: by 2002:a05:6000:2006:b0:4aa:5396:a7ad with SMTP id ffacd0b85a97d-4e046701c45mr10807497f8f.31.1796910412903;
        Thu, 10 Dec 2026 05:46:52 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b341sm13390628f8f.30.2026.12.10.05.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:46:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ceph: look up split inodes before taking snap_rwsem
Date: Thu, 10 Dec 2026 14:46:37 +0100
Message-ID: <20261210134637.2780469-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210134637.2780469-1-max.kellermann@ionos.com>
References: <20261210134637.2780469-1-max.kellermann@ionos.com>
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
target inode before taking s_mutex and snap_rwsem, and the inode stays
I_NEW until ceph_fill_trace() runs under snap_rwsem.  Likewise, since
commit 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode
for async create"), ceph_finish_async_create() holds I_NEW across
down_read(&snap_rwsem).

ceph_handle_snap() looks up the inodes listed in a realm split while
holding snap_rwsem for writing, and ceph_find_inode() waits for I_NEW
to clear.  If a split from one MDS names an inode that a reply from
another MDS is instantiating, both workers deadlock:

  ceph_handle_snap()  holds snap_rwsem (W), waits for I_NEW in ilookup5()
  handle_reply()      owns I_NEW, waits for snap_rwsem

All other MDS workers then block on snap_rwsem until the MDS evicts
the client.

The deadlock (and the eviction) look like this:

 INFO: task kworker/15:0:5852 is blocked on a mutex likely owned by task kworker/10:1:200.
 Showing all locks held in the system:
 1 lock held by khungtaskd/164:
  #0: ffffffff8fe5ee60 (rcu_read_lock){....}-{1:2}, at: debug_show_all_locks+0x2c/0xeb
 4 locks held by kworker/10:1/200:
  #0: ffff88811eae6958 ((wq_completion)ceph-msgr){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff88810e6b7cc0 ((work_completion)(&(&con->work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: mds_dispatch+0x1c61/0x6c20
  #3: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap_trace+0x93/0x6d0
 3 locks held by kworker/11:1/201:
  #0: ffff88811eae6958 ((wq_completion)ceph-msgr){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff88810e6bfcc0 ((work_completion)(&(&con->work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap+0x388/0xff0
 3 locks held by kworker/15:2/4552:
  #0: ffff8881001db358 ((wq_completion)events){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff888269857cc0 ((work_completion)(&(&mdsc->delayed_work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: delayed_work+0x37a/0x640
 3 locks held by kworker/15:0/5852:
  #0: ffff888192ac2d58 ((wq_completion)ceph-cap){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff888310fafcc0 ((work_completion)(&s->s_cap_release_work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: ceph_cap_release_work+0x24/0xb0
 1 lock held by stat/7173:
  #0: ffff888362e9b1d8 (&type->i_mutex_dir_key#7){....}-{3:3}, at: walk_component+0x2a5/0x500
 2 locks held by less/7760:
  #0: ffff8881d092a0a8 (&tty->ldisc_sem){....}-{0:0}, at: tty_ldisc_ref_wait+0x24/0x80
  #1: ffffc900068502f8 (&ldata->atomic_read_lock){....}-{3:3}, at: n_tty_read+0x37c/0x1230
 1 lock held by spawn/7761:
  #0: ffff888193a0f268 (&type->i_mutex_dir_key#9){....}-{3:3}, at: walk_component+0x2a5/0x500
 ceph: [85157a41-0d37-4e41-934e-bf96345b7ef6 74974529]: mds0 hung

Look up and pin the split inodes before taking snap_rwsem and drop
them after releasing it.  The realm changes are still applied in one
write-locked section; skipping I_NEW inodes instead would lose their
split update.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Fixes: 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode for async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 39 ++++++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 479ee2357870..c395023a993a 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1032,6 +1032,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
+	struct inode **inodes = NULL;
 	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1065,6 +1066,25 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_decode_skip_n(&p, e,
 			   array_size(num_split_realms, sizeof(*split_realms)), bad);
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
+		inodes = kvzalloc_objs(*inodes, num_split_inos, GFP_NOFS);
+		if (!inodes)
+			goto out;
+
+		/*
+		 * ceph_find_inode() waits for I_NEW, which may only clear
+		 * after its owner got snap_rwsem: look up before locking.
+		 */
+		for (i = 0; i < num_split_inos; i++) {
+			struct ceph_vino vino = {
+				.ino = le64_to_cpu(split_inos[i]),
+				.snap = CEPH_NOSNAP,
+			};
+
+			inodes[i] = ceph_find_inode(sb, vino);
+		}
+	}
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1092,11 +1112,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
 		for (i = 0; i < num_split_inos; i++) {
-			struct ceph_vino vino = {
-				.ino = le64_to_cpu(split_inos[i]),
-				.snap = CEPH_NOSNAP,
-			};
-			struct inode *inode = ceph_find_inode(sb, vino);
+			struct inode *inode = inodes[i];
 			struct ceph_inode_info *ci;
 
 			if (!inode)
@@ -1125,13 +1141,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 			ceph_get_snap_realm(mdsc, realm);
 			ceph_change_snap_realm(inode, realm);
-			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
-			continue;
 
 skip_inode:
 			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
 		}
 
 		/* we may have taken some of the old realm's children. */
@@ -1163,10 +1175,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
@@ -1174,6 +1186,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 out:
 	if (locked_rwsem)
 		up_write(&mdsc->snap_rwsem);
+	if (inodes) {
+		for (i = 0; i < num_split_inos; i++)
+			iput(inodes[i]);
+		kvfree(inodes);
+	}
 
 	ceph_dec_mds_stopping_blocker(mdsc);
 
-- 
2.53.0

