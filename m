Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853834;
	b=jTYV5tgLFYa6vqYjZvcuNn1ZMX7A0QS3cR1UonMfDQkIANhdY9caXb0mr1ZMaDJHcYME
	 +lrWpmFV0o3bzMLrQHQwwYuoJNBO2FZp5vxdYQQuNp9rXOw6sqJ3R+h3otxGOsrv8hAac
	 j057DrCepg8R48J+XnEKUV2omf7KWxtmmP/Xn1XoyuSpssJYP/FI8qx2uo3MdFqL35G2F
	 /3Jub7asoI4lOrM+cgrvdmb8T9URbvGxlBBZnS9CeezfjtvZBU9+QeN+V46l2AZ+74Vg6
	 RXBVzY6N0WWm7j5SPU/j0e9Dqqv3TRnKRzjnpAUnD7q4cf1Awf14xbZxtpFpgI8XmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NdxVMcv/OJSMjJ4z1TSSZjQBjLWEHDnuRHgbMwbHD98=;
	b=lL+6y3eVxN+zEAkFAw3mZ345lHYxMF1Z3SNGLHEpK1sETvRDWThNHfKFvN2vOMA+PLMt
	 9ZhDqw2P4K/JHh94qHQB1YVFyQJQSV/NR1JIXv8AChyF8Z8JcTAf2qF73zh++Di5nZal1
	 kaWjx4wSLkRkIJX5M7ehEsU2ja4W6onFCEwRSozHw0Abn/wGUdHoRzrb0xw/CmhX80MhZ
	 W2jeOLM8fY6EbKlZR2Qz23u8ag06+nUPe6XKtzJLTW463bB5LXvXrJpU2a7BaCVSAvomu
	 qgxeg0nONdqnST5UEejGDale4o2L8H90jO9qDtW9ITGV0JWhpbKENj+2pIVgd9g5Iug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="EkSz8/fv";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD3C606A690
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 11:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD3C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EkSz8/fv
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2446363f8f.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 03:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797853830; x=1798458630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NdxVMcv/OJSMjJ4z1TSSZjQBjLWEHDnuRHgbMwbHD98=;
        b=EkSz8/fvcFCJrN/7ywuElpxxNqSbRU/t4SC9KW537VJlljCVWvKWptF7pyHugP59Wc
         KnfSAn8ohytNIJYXyzL11ukJTy4YYg9f0P42qZEBu0a8294FK42suPXsRY2ttUD3uBHJ
         R94VdvhlTn6D4QyZpekDv/hqlOf/+NiFHFtSDMuLt+82MyPD3H/O0hIfKRIey71iHeVH
         VmbyASPZf1I7r/zTwSz19ohvP43VjUYuJifcsmKJGFQGjrsgHPyLi3yGZDW1w5aTZwsO
         0WqBCX08YOeAX21U3QrNK4zT8obrW23mBGh+EW6vUur3jzaT5exGAnRz+Mw6hO8Pmxtr
         9tTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853830; x=1798458630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdxVMcv/OJSMjJ4z1TSSZjQBjLWEHDnuRHgbMwbHD98=;
        b=eylqT/Y/F95qIrWMI1qsGLNE9BINZJfIsH3JJndzbeisSKrz1TyVJ1biw9KrVRCe6T
         wDwAZtsSvRytihPlIE/U5VVIKYz6Wo+VwS9W8ELNjq/0V8m40ZD40SgyxfAo1dq20I3B
         7zCWHOZwwQaVIkCi9RO2NPC4uZLe79LPWvXG80BsLGuVNLVNSlzeP7c9v3JkDBzdj9Ef
         QU0TI8qHLyRXkdN18JqaEzQ2/UgyMHxTtumcJ8ZA1JJB4XE3IRmJFGgajLBQ58BIBxMs
         otXPtP5EP8cPB70iMVRqRTlG5um470aDxcvO5WjedBbccYmHLJFxjO4j2Hwydpvb0ARO
         pTZg==
X-Forwarded-Encrypted: i=1; AL+hErED1mEC5Eu5bGit82N92E/F2bq0q9d8kKL7cevXw9C5DJf/nxyWBtbiJGjBzuiMRo4bE/OZLSj9nms4@vger.kernel.org
X-Gm-Message-State: AB4q+uF7bN6o8Z13bB6Lo2wY73v/4gRqHt5gGUDP8DtwtwABsEGihqPo
	s0RXhtWQDQGDwEOoz7lyKtTkNj1jGSFVBg/RAv1h3JswdAwoVuFzzGPZ3T76qqVSGMQ=
X-Gm-Gg: AZFdTZfyNuQ19DGvtItK6v3PFb6wVNItFFAOcrzHg6v9+Z1icr3LrCmFGJakMT6iswv
	IoLjPuZxVznwgqFZ3u2yuRD0+pvQVRwQSXG7/dKeXvHkWeZ2nRQLo8AZshJ1QhFXzguedtWeiUy
	UvMYy/0SwYNd035n4NdtiZRNL491ydvleNEHoggsvbaWsnwrJmFYVF8wYKj+1eG+3jSdQAbq45U
	q/u2b+/oXkam5/R62ACUEpnkJjYRLPTWg5hQ5uG7UV/zMACy8Ew3pdho9NpcGczr0PNx5Eq6vns
	ysFye6GcOwb1wuxePtfpCDRyNOGcl9oZ3FWFHKkFZBDFcXoFUfPKunJlaDWzRgrUE2Eozd9dD3a
	0bEXb10w/qTE0QEPqP25TBVjowDQ56ep+H/IbUk2K5S13oeipouOzrr000wwO3xmBeW9d89kD6m
	mjkvzKXo527hDqSwtJhTOVSJITuIhzySSkXLYsKvTkMufkWF5V5/aN1Om4xKoagmUdpOQ6Gvp4K
	hwaGpE3CUiWU1zLzaQ46VEcxf2uASWi5esprGBb+doFfIukWWsZ8XlXwrrJaV9YmSMqWysZdMLc
	YY1zFDLrj2HbPV2zEvGDZZ7TNJ/o1608lWbpqu/LFIOB3UaDEArBkAlpbtnid/xeYJ/QHuKTZR/
	HEVSRR3pyWObPS8j0wdkmD2l6nmD95WhG/ck5jziWNgNIQNO9YJg=
X-Received: by 2002:a5d:6f13:0:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4eef630b743mr10868424f8f.37.1797853830400;
        Mon, 21 Dec 2026 03:50:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm16683163f8f.16.2026.12.21.03.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:50:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	Mateusz Guzik <mjguzik@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] ceph: fix deadlock bugs by making iput() calls asynchronous
Date: Mon, 21 Dec 2026 12:50:27 +0100
Message-ID: <20261221115027.700069-1-max.kellermann@ionos.com>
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

The iput() function is a dangerous one - if the reference counter goes
to zero, the function may block for a long time due to:

- inode_wait_for_writeback() waits until writeback on this inode
  completes

- the filesystem-specific "evict_inode" callback can do similar
  things; e.g. all netfs-based filesystems will call
  netfs_wait_for_outstanding_io() which is similar to
  inode_wait_for_writeback()

Therefore, callers must carefully evaluate the context they're in and
check whether invoking iput() is a good idea at all.

Most of the time, this is not a problem because the dcache holds
references to all inodes, and the dcache is usually the one to release
the last reference.  But this assumption is fragile.  For example,
under (memcg) memory pressure, the dcache shrinker is more likely to
release inode references, moving the inode eviction to contexts where
that was extremely unlikely to occur.

Our production servers "found" at least two deadlock bugs in the Ceph
filesystem that were caused by this iput() behavior:

1. Writeback may lead to iput() calls in Ceph (e.g. from
   ceph_put_wrbuffer_cap_refs()) which deadlocks in
   inode_wait_for_writeback().  Waiting for writeback completion from
   within writeback will obviously never be able to make any progress.
   This leads to blocked kworkers like this:

    INFO: task kworker/u777:6:1270802 blocked for more than 122 seconds.
          Not tainted 6.16.7-i1-es #773
    task:kworker/u777:6  state:D stack:0 pid:1270802 tgid:1270802 ppid:2
          task_flags:0x4208060 flags:0x00004000
    Workqueue: writeback wb_workfn (flush-ceph-3)
    Call Trace:
     <TASK>
     __schedule+0x4ea/0x17d0
     schedule+0x1c/0xc0
     inode_wait_for_writeback+0x71/0xb0
     evict+0xcf/0x200
     ceph_put_wrbuffer_cap_refs+0xdd/0x220
     ceph_invalidate_folio+0x97/0xc0
     ceph_writepages_start+0x127b/0x14d0
     do_writepages+0xba/0x150
     __writeback_single_inode+0x34/0x290
     writeback_sb_inodes+0x203/0x470
     __writeback_inodes_wb+0x4c/0xe0
     wb_writeback+0x189/0x2b0
     wb_workfn+0x30b/0x3d0
     process_one_work+0x143/0x2b0
     worker_thread+0x30a/0x450

2. In the Ceph messenger thread (net/ceph/messenger*.c), any iput()
   call may invoke ceph_evict_inode() which will deadlock in
   netfs_wait_for_outstanding_io(); since this blocks the messenger
   thread, completions from the Ceph servers will not ever be received
   and handled.

It looks like these deadlock bugs have been in the Ceph filesystem
code since forever (therefore no "Fixes" tag in this patch).  There
may be various ways to solve this:

- make iput() asynchronous and defer the actual eviction like fput()
  (may add overhead)

- make iput() only asynchronous if I_SYNC is set (doesn't solve random
  things happening inside the "evict_inode" callback)

- add iput_deferred() to make this asynchronous behavior/overhead
  optional and explicit

- refactor Ceph to avoid iput() calls from within writeback and
  messenger (if that is even possible)

- add a Ceph-specific workaround

After advice from Mateusz Guzik, I decided to do the latter.
ceph_iput_async() drops a reference that is not the last one right
away.  The last one is donated to a per-filesystem lockless list,
which a work item hands over to the existing per-inode work_struct of
ceph_queue_inode_work(): ceph_inode_work() calls iput() at the end,
and slow evictions still run in parallel.  If that work is already
queued, it holds its own reference, so ours is put again
asynchronously.  The unmount and reconnect paths flush the list before
waiting for the inode work.

This patch adds ceph_iput_async() and converts lots of iput() calls to
it - at least those that may come through writeback and the messenger,
and those under snap_rwsem or the MDS client mutexes.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
Cc: Mateusz Guzik <mjguzik@gmail.com>
Cc: stable@vger.kernel.org
---
Link to v1: https://lore.kernel.org/ceph-devel/20250917124404.2207918-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20250917135907.2218073-1-max.kellermann@ionos.com/

v3:
- donate the last reference to a per-filesystem lockless list, from
  which a work item hands it to the inode work; queueing the inode
  work directly failed if ceph_queue_inode_work() had queued it
  already, which leaked the reference
- flush that list before the inode workqueue, until both are empty,
  and drain them before kill_anon_super() and in ceph_mdsc_stop()
- also defer the iput() calls in the quota checks, in
  ceph_fill_trace(), the readdir prepopulation, ceph_fname_to_usr()
  and create_request_message(), which run under snap_rwsem or MDS
  client locks

v2:
- use atomic_add_unless() instead of atomic_dec_and_test() to avoid
  letting i_count drop to zero, which may cause races (thanks Mateusz
  Guzik)
---
 fs/ceph/addr.c       |  2 +-
 fs/ceph/caps.c       | 16 ++++-----
 fs/ceph/crypto.c     |  2 +-
 fs/ceph/dir.c        |  2 +-
 fs/ceph/inode.c      | 77 +++++++++++++++++++++++++++++++++++++++++---
 fs/ceph/mds_client.c | 39 +++++++++++++---------
 fs/ceph/quota.c      |  8 ++---
 fs/ceph/snap.c       | 10 +++---
 fs/ceph/super.c      | 10 ++++--
 fs/ceph/super.h      | 15 +++++++++
 10 files changed, 138 insertions(+), 43 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..4a19fb74a6c0 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -521,7 +521,7 @@ static void finish_netfs_read(struct ceph_osd_request *req)
 	subreq->error = err;
 	trace_netfs_sreq(subreq, netfs_sreq_trace_io_progress);
 	netfs_read_subreq_terminated(subreq);
-	iput(req->r_inode);
+	ceph_iput_async(req->r_inode);
 	ceph_dec_osd_stopping_blocker(fsc->mdsc);
 }
 
diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..7e6e8d7a64df 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -1951,7 +1951,7 @@ void ceph_flush_snaps(struct ceph_inode_info *ci,
 	spin_unlock(&mdsc->snap_flush_lock);
 
 	if (need_put)
-		iput(inode);
+		ceph_iput_async(inode);
 }
 
 /*
@@ -3605,7 +3605,7 @@ static void __ceph_put_cap_refs(struct ceph_inode_info *ci, int had,
 	if (wake)
 		wake_up_all(&ci->i_cap_wq);
 	while (put-- > 0)
-		iput(inode);
+		ceph_iput_async(inode);
 }
 
 void ceph_put_cap_refs(struct ceph_inode_info *ci, int had)
@@ -3706,7 +3706,7 @@ void ceph_put_wrbuffer_cap_refs(struct ceph_inode_info *ci, int nr,
 	if (complete_capsnap)
 		wake_up_all(&ci->i_cap_wq);
 	while (put-- > 0) {
-		iput(inode);
+		ceph_iput_async(inode);
 	}
 }
 
@@ -4340,7 +4340,7 @@ static void handle_cap_flush_ack(struct inode *inode, u64 flush_tid,
 	if (wake_mdsc)
 		wake_up_all(&mdsc->cap_flushing_wq);
 	if (drop)
-		iput(inode);
+		ceph_iput_async(inode);
 }
 
 void __ceph_remove_capsnap(struct inode *inode, struct ceph_cap_snap *capsnap,
@@ -4431,7 +4431,7 @@ static void handle_cap_flushsnap_ack(struct inode *inode, u64 flush_tid,
 			wake_up_all(&ci->i_cap_wq);
 		if (wake_mdsc)
 			wake_up_all(&mdsc->cap_flushing_wq);
-		iput(inode);
+		ceph_iput_async(inode);
 	}
 }
 
@@ -5011,7 +5011,7 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 done:
 	mutex_unlock(&session->s_mutex);
 done_unlocked:
-	iput(inode);
+	ceph_iput_async(inode);
 out:
 	ceph_dec_mds_stopping_blocker(mdsc);
 
@@ -5099,7 +5099,7 @@ static unsigned long check_delayed_caps_list(struct ceph_mds_client *mdsc,
 			doutc(cl, "on %p %llx.%llx\n", inode,
 			      ceph_vinop(inode));
 			ceph_check_caps(ci, flags);
-			iput(inode);
+			ceph_iput_async(inode);
 			spin_lock(&mdsc->cap_delay_lock);
 		}
 
@@ -5163,7 +5163,7 @@ static void flush_dirty_session_caps(struct ceph_mds_session *s)
 		spin_unlock(&mdsc->cap_dirty_lock);
 		ceph_wait_on_async_create(inode);
 		ceph_check_caps(ci, CHECK_CAPS_FLUSH);
-		iput(inode);
+		ceph_iput_async(inode);
 		spin_lock(&mdsc->cap_dirty_lock);
 	}
 	spin_unlock(&mdsc->cap_dirty_lock);
diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..429b6e5a50a5 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -452,7 +452,7 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 		if ((inode_state_read_once(dir) & I_NEW))
 			discard_new_inode(dir);
 		else
-			iput(dir);
+			ceph_iput_async(dir);
 	}
 	return ret;
 }
diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..6cb73109b9c1 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1310,7 +1310,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 		ceph_mdsc_free_path_info(&path_info);
 	}
 out:
-	iput(req->r_old_inode);
+	ceph_iput_async(req->r_old_inode);
 	ceph_mdsc_release_dir_caps(req);
 }
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..8123c1d74ef0 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1834,7 +1834,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 			if (inode_state_read_once(in) & I_NEW)
 				discard_new_inode(in);
 			else
-				iput(in);
+				ceph_iput_async(in);
 			goto done;
 		}
 		if (inode_state_read_once(in) & I_NEW)
@@ -2014,7 +2014,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 		if (inode_state_read_once(parent_dir) & I_NEW)
 			iget_failed(parent_dir);
 		else
-			iput(parent_dir);
+			ceph_iput_async(parent_dir);
 	}
 	doutc(cl, "done err=%d\n", err);
 	return err;
@@ -2059,7 +2059,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			unlock_new_inode(in);
 		}
 
-		iput(in);
+		ceph_iput_async(in);
 	}
 
 	return err;
@@ -2267,7 +2267,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 					ihold(in);
 					discard_new_inode(in);
 				}
-				iput(in);
+				ceph_iput_async(in);
 			}
 			d_drop(dn);
 			err = ret;
@@ -2280,7 +2280,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (ceph_security_xattr_deadlock(in)) {
 				doutc(cl, " skip splicing dn %p to inode %p"
 				      " (security xattr deadlock)\n", dn, in);
-				iput(in);
+				ceph_iput_async(in);
 				skipped++;
 				goto next_item;
 			}
@@ -2353,6 +2353,73 @@ void ceph_queue_inode_work(struct inode *inode, int work_bit)
 	}
 }
 
+void ceph_iput_work(struct work_struct *work)
+{
+	struct ceph_fs_client *fsc = container_of(work, struct ceph_fs_client,
+					       iput_work);
+	struct llist_node *head;
+
+	while ((head = llist_del_all(&fsc->iput_list))) {
+		struct ceph_inode_info *ci, *next;
+
+		llist_for_each_entry_safe(ci, next, head, i_iput_node) {
+			/* hand off the reference so slow evictions can run in parallel */
+			if (!queue_work(fsc->inode_wq, &ci->i_work)) {
+				/*
+				 * Pending work may finish before we put our reference.
+				 * Defer again if ours has become the last one.
+				 */
+				ceph_iput_async(&ci->netfs.inode);
+			}
+
+			cond_resched();
+		}
+	}
+}
+
+void ceph_flush_inode_workqueue(struct ceph_fs_client *fsc)
+{
+	/* the inode work may defer more puts */
+	do {
+		/* submit pending iput() calls */
+		flush_work(&fsc->iput_work);
+
+		/* ... and the inode work they have queued */
+		flush_workqueue(fsc->inode_wq);
+	} while (!llist_empty(&fsc->iput_list));
+}
+
+/*
+ * Queue an asynchronous iput() call in a worker thread.  Use this
+ * instead of iput() in contexts where evicting the inode is unsafe.
+ * For example, inode eviction may cause deadlocks in
+ * inode_wait_for_writeback() (when called from within writeback) or
+ * in netfs_wait_for_outstanding_io() (when called from within the
+ * Ceph messenger).
+ */
+void ceph_iput_async(struct inode *inode)
+{
+	struct ceph_fs_client *fsc;
+	struct ceph_inode_info *ci;
+
+	if (unlikely(!inode))
+		return;
+
+	if (likely(atomic_add_unless(&inode->i_count, -1, 1)))
+		/* somebody else is holding another reference -
+		 * nothing left to do for us
+		 */
+		return;
+
+	fsc = ceph_inode_to_fs_client(inode);
+	ci = ceph_inode(inode);
+	doutc(fsc->client, "%p %llx.%llx\n", inode, ceph_vinop(inode));
+
+	/* donate our reference to the iput_list */
+	if (llist_add(&ci->i_iput_node, &fsc->iput_list))
+		queue_work(fsc->inode_wq, &fsc->iput_work);
+}
+
 static void ceph_do_invalidate_pages(struct inode *inode)
 {
 	struct ceph_client *cl = ceph_inode_to_client(inode);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..cede91d6291a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1240,14 +1240,14 @@ void ceph_mdsc_release_request(struct kref *kref)
 		ceph_msg_put(req->r_reply);
 	if (req->r_inode) {
 		ceph_put_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
-		iput(req->r_inode);
+		ceph_iput_async(req->r_inode);
 	}
 	if (req->r_parent) {
 		ceph_put_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
-		iput(req->r_parent);
+		ceph_iput_async(req->r_parent);
 	}
-	iput(req->r_target_inode);
-	iput(req->r_new_inode);
+	ceph_iput_async(req->r_target_inode);
+	ceph_iput_async(req->r_new_inode);
 	if (req->r_dentry)
 		dput(req->r_dentry);
 	if (req->r_old_dentry)
@@ -1261,7 +1261,7 @@ void ceph_mdsc_release_request(struct kref *kref)
 		 */
 		ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
 				  CEPH_CAP_PIN);
-		iput(req->r_old_dentry_dir);
+		ceph_iput_async(req->r_old_dentry_dir);
 	}
 	kfree(req->r_path1);
 	kfree(req->r_path2);
@@ -1383,7 +1383,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 	}
 
 	if (req->r_unsafe_dir) {
-		iput(req->r_unsafe_dir);
+		ceph_iput_async(req->r_unsafe_dir);
 		req->r_unsafe_dir = NULL;
 	}
 
@@ -1556,7 +1556,7 @@ static int __choose_mds(struct ceph_mds_client *mdsc,
 		cap = rb_entry(rb_first(&ci->i_caps), struct ceph_cap, ci_node);
 	if (!cap) {
 		spin_unlock(&ci->i_ceph_lock);
-		iput(inode);
+		ceph_iput_async(inode);
 		goto random;
 	}
 	mds = cap->session->s_mds;
@@ -1565,7 +1565,7 @@ static int __choose_mds(struct ceph_mds_client *mdsc,
 	      cap == ci->i_auth_cap ? "auth " : "", cap);
 	spin_unlock(&ci->i_ceph_lock);
 out:
-	iput(inode);
+	ceph_iput_async(inode);
 	return mds;
 
 random:
@@ -1989,7 +1989,7 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 		spin_unlock(&session->s_cap_lock);
 
 		if (last_inode) {
-			iput(last_inode);
+			ceph_iput_async(last_inode);
 			last_inode = NULL;
 		}
 		if (old_cap) {
@@ -2022,7 +2022,7 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	session->s_cap_iterator = NULL;
 	spin_unlock(&session->s_cap_lock);
 
-	iput(last_inode);
+	ceph_iput_async(last_inode);
 	if (old_cap)
 		ceph_put_cap(session->s_mdsc, old_cap);
 
@@ -2052,7 +2052,7 @@ static int remove_session_caps_cb(struct inode *inode, int mds, void *arg)
 	if (invalidate)
 		ceph_queue_invalidate(inode);
 	while (iputs--)
-		iput(inode);
+		ceph_iput_async(inode);
 	return 0;
 }
 
@@ -2092,7 +2092,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			spin_unlock(&session->s_cap_lock);
 
 			inode = ceph_find_inode(sb, vino);
-			iput(inode);
+			ceph_iput_async(inode);
 
 			spin_lock(&session->s_cap_lock);
 		}
@@ -2786,7 +2786,7 @@ static void ceph_cap_unlink_work(struct work_struct *work)
 			doutc(cl, "on %p %llx.%llx\n", inode,
 			      ceph_vinop(inode));
 			ceph_check_caps(ci, CHECK_CAPS_FLUSH);
-			iput(inode);
+			ceph_iput_async(inode);
 			spin_lock(&mdsc->cap_delay_lock);
 		}
 	}
@@ -3313,7 +3313,7 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 			 * The pin was taken earlier in ceph_mdsc_submit_request().
 			 */
 			ceph_put_cap_refs(ceph_inode(old_parent), CEPH_CAP_PIN);
-			iput(old_parent);
+			ceph_iput_async(old_parent);
 			req->r_parent = correct_dir;
 			ceph_get_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
 		}
@@ -4287,7 +4287,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    !req->r_reply_info.has_create_ino) {
 			/* This should never happen on an async create */
 			WARN_ON_ONCE(req->r_deleg_ino);
-			iput(in);
+			ceph_iput_async(in);
 			in = NULL;
 		}
 
@@ -6262,7 +6262,7 @@ static void handle_lease(struct ceph_mds_client *mdsc,
 
 out:
 	mutex_unlock(&session->s_mutex);
-	iput(inode);
+	ceph_iput_async(inode);
 
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
@@ -7033,6 +7033,13 @@ static void ceph_mdsc_stop(struct ceph_mds_client *mdsc)
 	 */
 	flush_delayed_work(&mdsc->delayed_work);
 
+	/*
+	 * normally idle after a clean unmount, but just in case,
+	 * finish any late inode puts while their MDS dependencies are
+	 * still alive
+	 */
+	ceph_flush_inode_workqueue(mdsc->fsc);
+
 	if (mdsc->mdsmap)
 		ceph_mdsmap_destroy(mdsc->mdsmap);
 	kfree(mdsc->sessions);
diff --git a/fs/ceph/quota.c b/fs/ceph/quota.c
index 02d7a3062f2d..5ae8d4028390 100644
--- a/fs/ceph/quota.c
+++ b/fs/ceph/quota.c
@@ -76,7 +76,7 @@ void ceph_handle_quota(struct ceph_mds_client *mdsc,
 		            le64_to_cpu(h->max_files));
 	spin_unlock(&ci->i_ceph_lock);
 
-	iput(inode);
+	ceph_iput_async(inode);
 out:
 	ceph_dec_mds_stopping_blocker(mdsc);
 }
@@ -190,7 +190,7 @@ void ceph_cleanup_quotarealms_inodes(struct ceph_mds_client *mdsc)
 		node = rb_first(&mdsc->quotarealms_inodes);
 		qri = rb_entry(node, struct ceph_quotarealm_inode, node);
 		rb_erase(node, &mdsc->quotarealms_inodes);
-		iput(qri->inode);
+		ceph_iput_async(qri->inode);
 		kfree(qri);
 	}
 	mutex_unlock(&mdsc->quotarealms_inodes_mutex);
@@ -264,7 +264,7 @@ static int get_quota_realm(struct ceph_mds_client *mdsc, struct inode *inode,
 
 		ci = ceph_inode(in);
 		has_quota = __ceph_has_quota(ci, which_quota);
-		iput(in);
+		ceph_iput_async(in);
 
 		next = realm->parent;
 		if (has_quota || !next) {
@@ -412,7 +412,7 @@ static bool check_quota_exceeded(struct inode *inode, enum quota_check_op op,
 			pr_warn_client(cl, "Invalid quota check op (%d)\n", op);
 			exceeded = true; /* Just break the loop */
 		}
-		iput(in);
+		ceph_iput_async(in);
 
 		next = realm->parent;
 		if (exceeded || !next)
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..4e3855d2fc42 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -744,7 +744,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 		if (!inode)
 			continue;
 		spin_unlock(&realm->inodes_with_caps_lock);
-		iput(lastinode);
+		ceph_iput_async(lastinode);
 		lastinode = inode;
 
 		/*
@@ -771,7 +771,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 		spin_lock(&realm->inodes_with_caps_lock);
 	}
 	spin_unlock(&realm->inodes_with_caps_lock);
-	iput(lastinode);
+	ceph_iput_async(lastinode);
 
 	if (capsnap)
 		kmem_cache_free(ceph_cap_snap_cachep, capsnap);
@@ -967,7 +967,7 @@ static void flush_snaps(struct ceph_mds_client *mdsc)
 		ihold(inode);
 		spin_unlock(&mdsc->snap_flush_lock);
 		ceph_flush_snaps(ci, &session);
-		iput(inode);
+		ceph_iput_async(inode);
 		spin_lock(&mdsc->snap_flush_lock);
 	}
 	spin_unlock(&mdsc->snap_flush_lock);
@@ -1138,12 +1138,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			ceph_get_snap_realm(mdsc, realm);
 			ceph_change_snap_realm(inode, realm);
 			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
+			ceph_iput_async(inode);
 			continue;
 
 skip_inode:
 			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
+			ceph_iput_async(inode);
 		}
 
 		/* we may have taken some of the old realm's children. */
diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..595e7643f930 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -918,6 +918,8 @@ static struct ceph_fs_client *create_fs_client(struct ceph_mount_options *fsopt,
 
 	atomic_long_set(&fsc->writeback_count, 0);
 	fsc->write_congested = false;
+	init_llist_head(&fsc->iput_list);
+	INIT_WORK(&fsc->iput_work, ceph_iput_work);
 
 	err = -ENOMEM;
 	/*
@@ -954,8 +956,10 @@ static struct ceph_fs_client *create_fs_client(struct ceph_mount_options *fsopt,
 
 static void flush_fs_workqueues(struct ceph_fs_client *fsc)
 {
-	flush_workqueue(fsc->inode_wq);
+	ceph_flush_inode_workqueue(fsc);
 	flush_workqueue(fsc->cap_wq);
+	/* cap unlink work can add more inodes to iput_list */
+	ceph_flush_inode_workqueue(fsc);
 }
 
 static void destroy_fs_client(struct ceph_fs_client *fsc)
@@ -1693,6 +1697,8 @@ static void ceph_kill_sb(struct super_block *s)
 	}
 
 	mdsc->stopping = CEPH_MDSC_STOPPING_FLUSHED;
+	/* drain inode references from last message/IO handlers */
+	flush_fs_workqueues(fsc);
 	kill_anon_super(s);
 
 	fsc->client->extra_mon_dispatch = NULL;
@@ -1722,7 +1728,7 @@ int ceph_force_reconnect(struct super_block *sb)
 
 	/* Make sure all page caches get invalidated.
 	 * see remove_session_caps_cb() */
-	flush_workqueue(fsc->inode_wq);
+	ceph_flush_inode_workqueue(fsc);
 
 	/* In case that we were blocklisted. This also reset
 	 * all mon/osd connections */
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..773a17438cc2 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -21,6 +21,7 @@
 #include <linux/netfs.h>
 #include <linux/fscache.h>
 #include <linux/hashtable.h>
+#include <linux/llist.h>
 
 #include <linux/ceph/libceph.h>
 #include "crypto.h"
@@ -172,6 +173,13 @@ struct ceph_fs_client {
 	struct workqueue_struct *inode_wq;
 	struct workqueue_struct *cap_wq;
 
+	/*
+	 * points to ceph_inode_info.i_iput_node; each pending inode
+	 * put owns one inode reference
+	 */
+	struct llist_head iput_list;
+	struct work_struct iput_work;
+
 	DECLARE_HASHTABLE(async_unlink_conflict, CEPH_ASYNC_CREATE_CONFLICT_BITS);
 	spinlock_t async_unlink_conflict_lock;
 
@@ -543,6 +551,9 @@ struct ceph_inode_info {
 	struct work_struct i_work;
 	unsigned long  i_work_mask;
 
+	/* hook for ceph_fs_client.iput_list */
+	struct llist_node i_iput_node;
+
 #ifdef CONFIG_FS_ENCRYPTION
 	struct fscrypt_inode_info *i_crypt_info;
 	u32 fscrypt_auth_len;
@@ -1250,6 +1261,10 @@ static inline void ceph_queue_flush_snaps(struct inode *inode)
 	ceph_queue_inode_work(inode, CEPH_I_WORK_FLUSH_SNAPS);
 }
 
+void ceph_iput_async(struct inode *inode);
+void ceph_iput_work(struct work_struct *work);
+void ceph_flush_inode_workqueue(struct ceph_fs_client *fsc);
+
 extern int ceph_try_to_choose_auth_mds(struct inode *inode, int mask);
 int __ceph_do_getattr(struct inode *inode, struct folio *locked_folio,
 		      int mask, bool force);
-- 
2.53.0

