Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725770;
	b=ExvNVwjGz87QsedDwJFY3nQQioumnH5YFGVhL43575zibBQB29i0hkwunRE/e/PlbnmY
	 rsTP1MH60y5Yf8Cb/PL0aRzqagDEj8Qt0DWdNosE58nAXK74+Uu4WJhVf2KcXebNMC7nL
	 GrnxKmzBzy0zCDA7i5Z+Z91CWPuKhD4evyar9+/82pNTUzf1ac4L/GeSGJuawiVrfdgGG
	 /YmODsYKaQQslfO60J963fjSQ61x0uaibLmGS7XNWkPZCq6ndfyc4p4dHfb2pI2iDFGSK
	 V8hwZgoInxX5oTL6uje7rF/EFcajgqvwL68vSzPZKm7aVknMhN7loysmxDTsJXX/GoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9ftdqjtS78uMnj8GQJOTBTg7ElL+sKQoLKZ5OcjaPuI=;
	b=VuSN2M458PvrtFasJYSzN6BV5SxihEkiGSRaX/eK4J0I3cQWtSJ9uf56l/Hul7NDGsYZ
	 yw1oMkA/txEQ1ZNbu3gO91IzCLv4yMFQpA1FAAEl7QC8sugN8IjrOIQoNiTUUkBOVDMkJ
	 YbSXRGFqDdv/c5p/YOGfFIHNgFt8Z0xNO7UwuDi42LPUW7fWD/+sbq2SaRNeOAzIwmmew
	 LgrYJTJNfDWJMD8+iB/5ux6/cxmdL2L+P03e4MCtEvMdSQlQSGqnoSjpFZqpWnmcoZLey
	 /nziTNzx+4Q4C5ZPsErgkknxbNXJZkdbV7XVJS53OMoNq7OEYUqJ0ZkT/cmkeZY9dmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maE9BCzC;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D62B606A68B
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D62B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maE9BCzC
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14634f546so895957a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725766; x=1797330566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ftdqjtS78uMnj8GQJOTBTg7ElL+sKQoLKZ5OcjaPuI=;
        b=maE9BCzCzlhi7bJ+W2O2Puwf4ZJ8ww+7HnLxSwrdJkiU1Cob+0q+3VpVd/N87y0kKG
         XD+aPO6yaroDOPktAbxLOdDu6boDSKagBhnMfLtRg51D29rbi2rbMlxGQaI15Jv4ZHBU
         5+9q1kCf5mcWRhnQI8YWTHnPlimhHwUMwEPvSgpkVJJI5HTx7YAVM4/7CWf6aSjjr8pP
         XTULZ8f8tPyo0kcdNp2oxb49eMQlpNjzMyAEiv6or8uBuvp7s7hf3Rdcr8tzxZO0vz3x
         NPBvJUf+j1Ju3QRri8MAn5tavoN2Dc0PlYnePIyjoATo/zCAkBxwyFj45YuDAmz7AYBW
         k8OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725766; x=1797330566;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ftdqjtS78uMnj8GQJOTBTg7ElL+sKQoLKZ5OcjaPuI=;
        b=irSr6PJG98lgmM42Gkvp6OpnNzAkD/9qAot+VZblLTng9zDTCNhuhcVvXYL1qJ6E14
         xvrzRNAZis5xtDtj0+1G/lWmeECvsfv4H/GHSIx6rhr5TZAP4Ubw4fu1N0oH1bkeE4Pa
         BD5o7hiKD+jKcGGvkVVTMXioU4jaH845w8oYWcAD0LqkO96BBzxDY5QCrRdjn1QiuxSk
         h9gJKQvZ5kNQmzPjyxl1a2SnxyHkK0zA2MVSr0SHE2q8VpUnCA4H//w9rGAEq/L5hJPE
         lzgEnUNYhfFof9thzKrVIUzkd/LFUD0czqxz+Ks9mMW+neC+YOwA4P3h/hthxhkgiedJ
         zdAw==
X-Forwarded-Encrypted: i=1; AL+hErEdT8TxQjWPyeUNS2/EqGB6TVhfuI3JIEuamQNAbgBA/ZoK8m+wxe2btQ9fMtyKR5TRjdDZ/XpfrpDh@vger.kernel.org
X-Gm-Message-State: APuU4Z+xlC5jXtoA80ozdKd/Ricoi1VMfr2EtXg11ikftsevEo5Yxxv0
	lXxwu+CxntgAfobHR2GcagyZMWbgZTyuh0tXQ90OpqXMZrtl9obMDnK+
X-Gm-Gg: AZFdTZd0q+HY3fip2YK4JXuQKRGJ0jxlSAFeUCGPaDbqjqHagRn0lCGL7pkljqpQJvx
	HU/0tnMYxaMdCyc4B7bFKFRn7I4LjJGpm65Du212JBy3ojRrWkfb7EmdezGukRAiwWzJ4kGVYVC
	V0jeyPchJ9z8VnxnSiOV0OJy108sU7f36i3pYSyBIA97TBPaUBdN0nmEk3lH/Ytl777JeWFVrI+
	iz0/xTmnHa7alO/iX3k9U8DbYG2HqvVAito0f8+wTBUq4z7Nm9Zj6POZuBnjOyi66rj0y5D9bf/
	ZCtMzEgNNkk9GFvH5/T+YqUpnGoXlP2T0+1fg6mpztKV318+QQGz21UGQr4qIMmNM3UBsCy/sKK
	LzAqpu50CiWzQOkvo0pL3xrGN7aaU0xwGapEiGRu6p5YBqzSRQFTcdbPIq41WzNG3gWijEeavK7
	JVUcwK0N0JXeKVq5GIHnLSZhOEBWNh0h8m0iYKKmFcV+dchss0P4t00Bv1ZQT6k56RKpp7g4wUI
	nT1nz7o7YUK/tevBSd3AOhv8hW4ykYy6XtbD5ZGQyixGRrJ6tsjl+TZKKRuaucIgV9/TlTYX5Dx
	QX2uzN13NpJAQ8COLrOLWmXV0MjvJXqR/IcGEUn2Z60hHV+qcb3DCyk=
X-Received: by 2002:a05:6300:67c1:b0:3e1:a4ac:2d5b with SMTP id adf61e73a8af0-41561f2cd53mr14490599637.41.1796725766131;
        Tue, 08 Dec 2026 02:29:26 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564cc0sm6678951a12.10.2026.12.08.02.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:25 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2 1/4] ceph: reject mismatched parent dir and unlock new reply dir inodes
Date: Tue,  8 Dec 2026 18:29:16 +0800
Message-ID: <20261208102919.1635404-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261208102919.1635404-1-zong.carry@gmail.com>
References: <20261208102919.1635404-1-zong.carry@gmail.com>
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

In ceph_fill_trace(), commit bec324f33d1e ("ceph: fix race condition
where r_parent becomes stale before sending message") introduced
ceph_get_reply_dir() to look up the reply's directory inode when
rinfo->diri.in does not match req->r_parent.  Three bugs remain on this
path:

1. When CEPH_MDS_R_PARENT_LOCKED is set (and the request has not been
   aborted), req->r_parent is locked by the VFS and cannot legitimately
   move.  Even after ceph_get_reply_dir() warns on a mismatch,
   ceph_fill_trace() reaches BUG_ON(ceph_ino(dir) != dvino.ino) or
   BUG_ON(ceph_snap(dir) != dvino.snap) against req->r_parent, allowing
   a malicious or corrupt MDS reply to crash the client.  Furthermore,
   for requests without CEPH_MDS_R_PARENT_LOCKED (such as LOOKUP from
   ceph_d_revalidate()), a rewritten diri hits WARN_ONCE() inside
   ceph_get_reply_dir(), which crashes kernels running with
   panic_on_warn.

2. If an MDS reply supplies an uncached directory vino that also equals
   the target inode vino (already inserted with I_NEW by handle_reply()),
   calling ceph_get_reply_dir() -> ceph_get_inode() on the same
   ceph_con_workfn worker deadlocks waiting for __I_NEW while holding
   s_mutex, snap_rwsem, and r_fill_mutex.

3. When ceph_get_reply_dir() looks up an uncached directory vino via
   ceph_get_inode(), the returned inode has I_NEW set.  ceph_fill_trace()
   neither unlocks parent_dir after ceph_fill_inode() nor fails it out on
   error, so the cleanup at the done label passes an I_NEW inode to
   iput(), triggering WARN_ON(i_state & I_NEW) in fs/inode.c.  Similarly,
   early error exits in handle_reply() or ceph_fill_trace() can leave an
   I_NEW req->r_target_inode unreleased until request teardown.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) kernel
by mutating the directory snapid in a lookup reply:

  ceph: reply dir mismatch (parent valid 1.fffffffffffffffe reply 1.ffffffffffffffff)
  WARNING: fs/ceph/inode.c:107 at ceph_fill_trace+0x3cc/0x2f00, CPU#1: kworker/1:3/131
  ...
  kernel BUG at fs/ceph/inode.c:1834!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ceph_fill_trace+0x27e3/0x2f00
  Call Trace:
   mds_dispatch+0x2057/0x77e0

Validate the reply's diri vino before calling ceph_get_reply_dir() (both
to reject identical diri/targeti vinos with -EIO and to fail locked,
non-aborted parent mismatches immediately without calling
ceph_get_reply_dir()).  In ceph_get_reply_dir(), replace WARN_ONCE() with
pr_warn_ratelimited_client() so a mismatched reply on an unlocked
request (such as a d_revalidate LOOKUP) no longer trips a WARN there.
Also replace the second BUG_ON(ceph_ino(dir) != dvino.ino) and
BUG_ON(ceph_snap(dir) != dvino.snap) pair in the locked dentry-linkage
block with -EIO as defence in depth (that block is only entered with
PARENT_LOCKED set and ABORTED clear, with dir == req->r_parent, so the
early check already rejects any mismatch).  Finally, unlock a newly
allocated parent_dir after ceph_fill_inode(), and release any remaining
I_NEW parent_dir or req->r_target_inode with iget_failed() on error
exits in both ceph_fill_trace() and handle_reply() (leaving non-I_NEW
pre-allocated async-create target inodes untouched); iget_failed() is
used rather than discard_new_inode() (which nearby target/readdir fill
error paths use) because make_bad_inode() unhashes the inode so a bogus
MDS-supplied vino does not remain cached.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1) (v2
ceph_get_reply_dir() rate-limited warning change compile-tested).

An AI assistant was used to help draft this patch and changelog.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Fixes: 355da1eb7a1f ("ceph: inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
v2 (per Xiubo Li's review):
  - Convert WARN_ONCE() in ceph_get_reply_dir() to
    pr_warn_ratelimited_client() so unlocked mismatched replies no
    longer trip a WARN there.
  - Clarify in the changelog that the second dvino check in the locked
    dentry block is defence in depth behind the early check.
  - Explain in the changelog why iget_failed() is used instead of
    discard_new_inode().

 fs/ceph/inode.c      | 58 ++++++++++++++++++++++++++++++++++++++------
 fs/ceph/mds_client.c |  5 ++++
 2 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 9bd117c..0e1f7f2 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -103,9 +103,15 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 	if (likely(ceph_vino_matches_parent(parent, vino)))
 		return parent; /* matches – use the original reference */
 
-	/* Mismatch – this should be rare.  Emit a WARN and obtain the correct inode. */
-	WARN_ONCE(1, "ceph: reply dir mismatch (parent valid %llx.%llx reply %llx.%llx)\n",
-		  ceph_ino(parent), ceph_snap(parent), vino.ino, vino.snap);
+	/*
+	 * Mismatch - should be rare.  Warn (rate-limited, as a hostile
+	 * MDS can trigger this on unlocked lookups) and obtain the
+	 * reply's inode.
+	 */
+	pr_warn_ratelimited_client(ceph_inode_to_client(parent),
+				   "reply dir mismatch (parent valid %llx.%llx reply %llx.%llx)\n",
+				   ceph_ino(parent), ceph_snap(parent),
+				   vino.ino, vino.snap);
 
 	return ceph_get_inode(sb, vino, NULL);
 }
@@ -1683,6 +1689,28 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 	}
 
 	if (rinfo->head->is_dentry) {
+		if (rinfo->diri.in) {
+			dvino.ino = le64_to_cpu(rinfo->diri.in->ino);
+			dvino.snap = le64_to_cpu(rinfo->diri.in->snapid);
+			if (unlikely(rinfo->head->is_target &&
+				     rinfo->targeti.in &&
+				     le64_to_cpu(rinfo->targeti.in->ino) == dvino.ino &&
+				     le64_to_cpu(rinfo->targeti.in->snapid) == dvino.snap)) {
+				err = -EIO;
+				goto done;
+			}
+			if (unlikely(req->r_parent &&
+				     test_bit(CEPH_MDS_R_PARENT_LOCKED,
+					      &req->r_req_flags) &&
+				     !test_bit(CEPH_MDS_R_ABORTED,
+					       &req->r_req_flags) &&
+				     !ceph_vino_matches_parent(req->r_parent,
+							       dvino))) {
+				err = -EIO;
+				goto done;
+			}
+		}
+
 		/*
 		 * r_parent may be stale, in cases when R_PARENT_LOCKED is not set,
 		 * so we need to get the correct inode
@@ -1700,6 +1728,9 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 					      &req->r_caps_reservation);
 			if (err < 0)
 				goto done;
+			if (parent_dir != req->r_parent &&
+			    (inode_state_read_once(parent_dir) & I_NEW))
+				unlock_new_inode(parent_dir);
 		} else {
 			WARN_ON_ONCE(1);
 		}
@@ -1830,8 +1861,11 @@ retry_lookup:
 		dvino.ino = le64_to_cpu(rinfo->diri.in->ino);
 		dvino.snap = le64_to_cpu(rinfo->diri.in->snapid);
 
-		BUG_ON(ceph_ino(dir) != dvino.ino);
-		BUG_ON(ceph_snap(dir) != dvino.snap);
+		if (unlikely(ceph_ino(dir) != dvino.ino ||
+			     ceph_snap(dir) != dvino.snap)) {
+			err = -EIO;
+			goto done;
+		}
 
 		/* do we have a lease on the whole dir? */
 		have_dir_cap =
@@ -1963,9 +1997,19 @@ retry_lookup:
 					    &dvino, ptvino);
 	}
 done:
+	if (unlikely(err < 0 && req->r_target_inode &&
+		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
+		iget_failed(req->r_target_inode);
+		req->r_target_inode = NULL;
+	}
 	/* Drop extra ref from ceph_get_reply_dir() if it returned a new inode */
-	if (unlikely(!IS_ERR_OR_NULL(parent_dir) && parent_dir != req->r_parent))
-		iput(parent_dir);
+	if (!IS_ERR_OR_NULL(parent_dir) &&
+	    unlikely(parent_dir != req->r_parent)) {
+		if (inode_state_read_once(parent_dir) & I_NEW)
+			iget_failed(parent_dir);
+		else
+			iput(parent_dir);
+	}
 	doutc(cl, "done err=%d\n", err);
 	return err;
 }
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3791fc6..f8b0110 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4316,6 +4316,11 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	if (unlikely(err && req->r_target_inode &&
+		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
+		iget_failed(req->r_target_inode);
+		req->r_target_inode = NULL;
+	}
 	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
-- 
2.49.0

