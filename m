Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590557;
	b=aV3ry5fF7trRN/g9wRuPYMkHhuZcW6XYTW6xLvnyi5DMzX66aFUJ/wLynrD8gDVF30lo
	 mMwk6hRqmFNI+dBt9iUKLYeI4ZbENwak/V6h0n/RlrcNvxjjfJmv7GM8HrPjUfup1Y2Im
	 R1EytqrkhWWo5eIPVsTeizeXaOgi6RpiMUmFPshaSxHyxybcC0QqutvkvvRj1J5ll1IuH
	 MhtqLJXc8P0ZJ4FasZtToDhKi4J3A78VX3PK/xTnWqfknupxT5Hd15v+FTJdeJ+Ukdz28
	 mzHkgMMpowTdlkIJj/KuZOjx/GpoQ3lC4m3B7DjR5d1mSwopqYZAWECZT4EmX2MlSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gZ/XYcGqObV+N/al9rNrYwk/rm9ICoqo9HIrKNkhwTc=;
	b=lgFYrtiZlFrHZFRWhqYD8ouNygKYUOLjDZ6hQs0fPh/XtBSW3T6vyZoCdIeOuS1k5E3g
	 9IAA1Z44r+cJGLbB6LaewMcvAL9wwm7Z/oIBlRXJG029f1QtjThhyNZk/xp7HYwIyDxi2
	 nQxG++pjICeG2JXSL/OsH03kK0wDOVighuwg3fvFlhmoTO1+2C4RXpk/2uEO4bXqLqAhJ
	 VSLqJh5A0JDhGg9m7eeFWVsM0Wu86CxbZC2LHV65ZKGYkja+2nQgv7Olzn8p6/sGSzrZI
	 ZwPhp3zXUgQ6A831DXoyW6tymIJic19Xp+ZiOmL/TOU6m3tT8HthciiQPxZpJtQfS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYNqeppn;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AA6606A31F
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYNqeppn
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2757445c88.0
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590556; x=1797195356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZ/XYcGqObV+N/al9rNrYwk/rm9ICoqo9HIrKNkhwTc=;
        b=nYNqeppnDbZzcFFjhpjG2LyUEtfUiMaWozakXGWy8FckbdZ/fNv37lW3wXtkSVchrC
         FUeKemjp/WdDexTzqZCtFcSqVRny0/iVPI9MyLjNtc5lL7C+FeiSyI7NDXHyx37TjbO3
         wbgwFPNB8RDHTLGCfhjLpNvRYPGFtRIM6ia/n2WgoMMb6dsjtEyGPdZ6KkwK5XSajsV1
         pSLMeMgwqx1J/HMrIhGJ42O1lNDb0Gq6but6fIN2Feqa9NsYDk/S2w013GqPF/fGJqWv
         lPSkaMFAq2vmPrklFhyH/+RQGH+qGXapNUWThps4KJQ2jm0jirPCJsPaVYFCyY4mE6k4
         WiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590556; x=1797195356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZ/XYcGqObV+N/al9rNrYwk/rm9ICoqo9HIrKNkhwTc=;
        b=yIzJwUO5S97ISsFqCDXS/dJxgk+pXg6/Th/7M7iBKdD56QBvE+CKIr7uzYbhaoM2yY
         lu6zAynlBpzlNxX6dw5VOvJC5M/khUBtERZKDKd9gfJIeJl7xsTd0Mpq9o3G2mH9/Hfk
         Gq+d2AIdZUCO3qV+XZEyGMbfG/66DSChxg/7bV9gPX6ZdRD1sT4IdqEISJTpVIaBT5j3
         vedQJldecuneO1ZQOC945nOaYkFrECZDQe8je089mN6oZdepm7YLPZFclM1813P4zZCO
         1fROkfQ5nFHEY85ERpdpe8/xD1gCA+qw0vIFwmKyFRmXo3i4csPTglWnKr8SM9Urqq7T
         W6PA==
X-Forwarded-Encrypted: i=1; AL+hErFrtckF67NoAeSwN3fMepAuihk0HI26zo5pH3KYe15QY1ZFOJQ5OlYaElD2Ci1DxysLPQnuKCEub7N7@vger.kernel.org
X-Gm-Message-State: AB4q+uHKZvhH3sqC7AHC99bp0hpekEjek1H/O09c8UhJPjehS2h8MMZy
	hLYId4xiYJAG44jk4gj53L5CayiaDJf0wi5n5tQyMABNurlE+tK+13UN
X-Gm-Gg: AZFdTZf/AiDTYwFCDhOCtwHlY2OKbX1MVxSxSEqqRKzYcNrD4r5UDT996ymQW8I/jOr
	88iPtt/CSY5624CTTyEl19Oj4MsYEjxe+EqGs0c3182OP49AqmuNJYSa7OER06tnpLIZYVJbaa3
	sTp9+WDkkhetMwys5L2Vr7h+PDWH8EA2I9H5XRlYRwtf0jRMSoVSlCaB3+Cgo6iFS170+9hfUH+
	6geGWnxyC+6rJOc5TJbMt4teDxaZ3J/KMtU55QPtRIBAwtF1hYfH2ijAAUdNX+tjb2z25fiBqSD
	WXkdPvpg7UzLzBxAY/WETVC7hWndLIxykJXlFjOc6+ZyfnW/eBfJILl8dGkFH91g16I4+6NxvqC
	1I5F3FUejGMgkHjWDWNM3x/sw8V5PyWaqH8E+Di+lGbPPHk4rxBKrGiQk2LVH7L3MwPILtEJs24
	eo6SSD9EsAUucOfBHmyZwydopcOB7beBNLYttuwOfYff1Iiv1NKf6u3xVFPKfftgizA7+Qanbq8
	eftyCoEE39pXkJ1qASPoupavZ3zlhe0JAl19G7lwWQ65xpRcdakMHGJ6OYq8awK3cSVdwSQd3Hv
	HG0NjqYvNnHZ+gUiPwdCeYD6DHIXsX9Loghhtn7SDC61KX/WtKrdZFd5oojzgzy27eHxTsnoTsf
	D
X-Received: by 2002:a05:7301:106:b0:384:d59d:199c with SMTP id 5a478bee46e88-38751fc30d4mr8819917eec.1.1796590555940;
        Sun, 06 Dec 2026 12:55:55 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm38011848eec.14.2026.12.06.12.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:55:55 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/4] ceph: reject mismatched parent dir and unlock new reply dir inodes
Date: Mon,  7 Dec 2026 04:55:46 +0800
Message-ID: <20261206205549.1573571-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205549.1573571-1-zong.carry@gmail.com>
References: <20261206205549.1573571-1-zong.carry@gmail.com>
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
   a malicious or corrupt MDS reply to crash the client.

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

Reproduced against an unpatched v7.4-rc5-gd14d00a5fea1 (KASAN) kernel by
mutating the directory snapid in a lookup reply:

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
non-aborted parent mismatches immediately without WARN_ONCE or extra
inode allocation), replace the BUG_ON() checks on dvino with -EIO,
unlock a newly allocated parent_dir after ceph_fill_inode(), and release
any remaining I_NEW parent_dir or req->r_target_inode with iget_failed()
on error exits in both ceph_fill_trace() and handle_reply() (leaving
non-I_NEW pre-allocated async-create target inodes untouched).

Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Fixes: 355da1eb7a1f ("ceph: inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/inode.c      | 46 ++++++++++++++++++++++++++++++++++++++++----
 fs/ceph/mds_client.c |  5 +++++
 2 files changed, 47 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 9bd117ce4c7c..71bed072026a 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1683,6 +1683,28 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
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
@@ -1700,6 +1722,9 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 					      &req->r_caps_reservation);
 			if (err < 0)
 				goto done;
+			if (parent_dir != req->r_parent &&
+			    (inode_state_read_once(parent_dir) & I_NEW))
+				unlock_new_inode(parent_dir);
 		} else {
 			WARN_ON_ONCE(1);
 		}
@@ -1830,8 +1855,11 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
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
@@ -1963,9 +1991,19 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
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
index 3791fc627714..f8b011005296 100644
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

