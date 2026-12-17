Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526840;
	b=vFeuEf0qi27upleZMQCVATld5hmhH+tsEYtzPBtHtmCSldxgFiI3CYQmVIQakLe/psOC
	 kC7IRcSVonkDb2prMOomcdz+5fGNDabePs0/jceufYex1MvBDmAUgi2W/1kIwB3JAHzo0
	 9d8Bt7zk8LsaZNePyz/RUgFaVg/egpJfUtezVZJif6omImxBCTIVNDxGykKqR/caixyQC
	 pnst9+W+C3qBKBa1kHxaTU4+Ki/kHutInktqtFVGWIBsDTEpN567pP90DwHOqFbk8WmAO
	 Cc3TK45Dt3bDZ6ClxfReUtlwDLKFwRgeZuOSpdNTiroC2jhHkPFnAKmQu7kJZXCBYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3WcWyorYeao+fDmlb/H/yP1CvXeIGylbdcMiZ7W0eLE=;
	b=PN5afVcAa/1n6qnEuGsLulrIvYoNp7D3IERY8CPWJyQP3Q2lXRdpNsiwXn4iXJi9WvVg
	 PVca+L2y28hjq5aukc+7VPpfptIsHeu8FeRPmZuFz3IRlKV0d2DF3VPOi5fXNF3T4xO+y
	 j9be4wZMqsAzdWEXQ103PIigyjtG1vIq/fB8JZs3UAS7BEVAxoNJDGV5RpAVVxK2j1sR9
	 L+142NJXkHnQzexfZs9gRMVQLA1RCCHIjn2aTNzKFIT4Za5Dti4Nel/1TyczgYubwfTq3
	 sUgkCZm5zNRrQFNvNP7faVUpWbhj9hhGASH9fNySGPRvolxuPzl+4YBsiipR+uWPwuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PFtmaoi2;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D860A262C
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797D860A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PFtmaoi2
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so755082f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526839; x=1798131639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WcWyorYeao+fDmlb/H/yP1CvXeIGylbdcMiZ7W0eLE=;
        b=PFtmaoi2fceCzA7S7BfVKo5YtMQHM1k1yhzaYh7krJ5gWaTI6wKjDUOTvRQ5R119hN
         Gkh/mpnVyPs196JPe0o8ipji2jhVwSjDJ70dKMRSMhPj5ctq0kDFzHVOglmsMFx4NT17
         MidSNous0LK5ELdFoJw7XJzh6cPuYAQuZndU5hRab4t2ytILuyp9HGr0bZKQfQD9XnGB
         rtz2DDBcsTARJlyl4SUYjlYKIZynv5CorE+q6vdVCHgHNanFadKphnggcBUjY2sM4U0r
         nnjYWoCBQ8gNSuVz0x6rupY5mO6bsuREHWbKVEhBxfgF+wChFv3zgTNzSoDGVRdLOaoA
         VmMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526839; x=1798131639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3WcWyorYeao+fDmlb/H/yP1CvXeIGylbdcMiZ7W0eLE=;
        b=Kj4U+zhquXDJri+UMoNmIZqQT3Tr9Dor7USTMULxboHzjwHOOR5t4BTmByUe8Tsw09
         ZYcTgxY8VxUSw5HAGfBEMTQ7f62WYRhTE5c33SHDmHECu/Ww0uYieYzZw+kkvXgQdAnE
         Uoj0ps0cxCXSIp2Y+ROSJJ8G/lFOewybHTcCCXI1nXAaEos8s9FEuUJcMUfYhDMhxDFA
         iDNtPUWv+X+14+ViWpKiyqa2FplNmKNHm6ydsnYMgEE+uy/DAw6riBS2+bo3GdShoE3X
         1g2kYgQNaSKk10FFmMEx2uKM42byk2RkBXmHA7lCsXEeSa4e6kqhqMBWRiRwfztpcGvp
         BOPA==
X-Forwarded-Encrypted: i=1; AL+hErHMU1MhBJwrp/StrgTJlB7V6uz3hYaDUc+0iq7xhaSIxzD+fn6DZkhuXigfp/I8sXpg4jVm3elkzBTW@vger.kernel.org
X-Gm-Message-State: AB4q+uFqD6WSuMPtWVzkwlYdhihUD0bbvm0y40lrqAbCj7HpmIv03ApP
	5r7CHwU/8BkQrCjcBeY+HQqhH84VFyHzf8uh+F8IsC6kO2bpb3mDRITbbUa3vE3SiiA=
X-Gm-Gg: AZFdTZeCi1pqVJVx0iT6AEc4ORtJx94QlPmYC+l2247eQAwMY7YQA9edwbs2KtEjQ5r
	Mnwsdfq2XTzw9jVzDHJwspSNrAlCjK4bG3DcWuKUpKUSf8j+EilHAy43sA0MD8IreTM0nd7D2Oo
	dFCK65aPbQfGj3IJEjXIjy2DqxtAQetwrJouzeaMSVr5injRjjXqzFfKUkZrHzK1lYPtCAW3wwM
	nlUwqJRsEXSIyxZzYLWeBqJNt8D6sr5sfJymqi7SYlgqgAGWbRpWlTrLLzIyNCe6RA0rbbsZNSL
	1xEPkg/vsfEKBwF/z7AhQXieHlW6Idj2hMug2RpSlGML0ioAXJYnFQnakpi/HE3se35V5LtoPff
	ZGBjgbLgYHkbM92FVGKBAzr0omUmoFbF4H7LKRdWkWVF+idGZlqDfxmBStbVEbzSCHiYvYC9CSc
	Wigy++KfOZ7sZSq9OerQkYjn6IZENoWEwzms8wZm8MWZvGcMV0AFkJD+y8F7x1D21zlMcCgv6gB
	eHOBT76IeJ4pFke/nnov/0OsLsvp/vWJGk7kjRIxXrSKy+kYzWv7lTfjxHOZufmGfvmVQDv/hTh
	HKgBH2WX8+JZivOZ59qY6gHwyauSJx58yRidzQY37ujrog40kNjwEQxqIVoLzEhFmgkQ0Q3RMNz
	gokPtH24zxJOXrCKofBiB3uKl/NIBY6Ztf/Aayb6XpEwxJnWGK3JH
X-Received: by 2002:a05:600c:4f51:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bd9e0ddc31mr41805695e9.27.1797526837546;
        Thu, 17 Dec 2026 09:00:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 43/43] ceph: look up split inodes before taking snap_rwsem
Date: Thu, 17 Dec 2026 17:59:55 +0100
Message-ID: <20261217165956.2732454-44-max.kellermann@ionos.com>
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

Other MDS workers that need snap_rwsem then block until the MDS evicts
the client.

The deadlock (and the eviction) look like this on a downstream kernel,
where handle_reply() takes snap_rwsem in ceph_handle_snap_trace():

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
split update.  Inodes instantiated after the lookup are looked up
again under snap_rwsem; if one is still I_NEW, release snap_rwsem,
wait for it and retry, so it cannot be filled with the old realm after
the split.  If its instantiation failed, it is looked up again.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Fixes: 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode for async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- look up missing inodes again under snap_rwsem without waiting for
  I_NEW, so inodes instantiated during the lookup are still moved
- allocate the inode array with __GFP_NOFAIL instead of dropping the
  SPLIT silently on failure
v3:
- wait for inodes that are still I_NEW after looking them up again,
  with snap_rwsem released, and retry instead of skipping them; look
  up again inodes whose instantiation failed meanwhile
- check the realm info before allocating and looking up inodes
v4:
- skip reserved inode numbers again in the second lookup
---
 fs/ceph/snap.c | 83 ++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 71 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 0eb5cfe7f50c..78e88845c698 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1051,6 +1051,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
+	struct inode **inodes = NULL;
 	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1090,11 +1091,35 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (trace_len != e - p)
 		goto bad_lists;
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
+		/* the realm info is peeked at below */
+		ceph_decode_need(&p, e, sizeof(struct ceph_mds_snap_realm),
+				 bad_lists);
+
+		inodes = kvzalloc_objs(*inodes, num_split_inos,
+				       GFP_NOFS | __GFP_NOFAIL);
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
+retry:
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
 	if (op == CEPH_SNAP_OP_SPLIT) {
 		struct ceph_mds_snap_realm *ri;
+		bool wait = false;
 
 		/*
 		 * A "split" breaks part of an existing realm off into
@@ -1102,12 +1127,49 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
 		ri = p;
 
+		/* look up inodes instantiated since the lookup above */
+		for (i = 0; i < num_split_inos; i++) {
+			struct ceph_vino vino = {
+				.ino = le64_to_cpu(split_inos[i]),
+				.snap = CEPH_NOSNAP,
+			};
+			bool isnew;
+
+			if (inodes[i] || ceph_vino_is_reserved(vino))
+				continue;
+			inodes[i] = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						    ceph_ino_compare, &vino,
+						    &isnew);
+			if (inodes[i] && isnew)
+				wait = true;
+		}
+
+		if (wait) {
+			/*
+			 * Not filled yet, and its owner may need
+			 * snap_rwsem: wait unlocked and retry, or it
+			 * might get the old realm after the split.
+			 */
+			up_write(&mdsc->snap_rwsem);
+			locked_rwsem = 0;
+			for (i = 0; i < num_split_inos; i++) {
+				if (!inodes[i])
+					continue;
+				wait_on_new_inode(inodes[i]);
+				/* instantiation failed: look it up again */
+				if (inode_unhashed(inodes[i])) {
+					iput(inodes[i]);
+					inodes[i] = NULL;
+				}
+			}
+			goto retry;
+		}
+
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
@@ -1121,11 +1183,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1154,13 +1212,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1194,10 +1248,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 bad_lists:
 	fence_client(mdsc, -EIO);
@@ -1208,6 +1262,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

