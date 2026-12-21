Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839557;
	b=DBesWU37fYZwxPQ5P2yVlh4dkwKYEHEE6QRL1wisIXDfYxLswmHQuiABsb5jyKzlPmmy
	 Ms0rEPvGvReF9TcjXBvVjzvSLc9+iKlsm2/+iiOp0TG40EHdqiKSh16bEgSDAIgZfsZuf
	 5EU6gKMKLyGNpgziaKnLtLjy203MeU8B68S9S01LsgEuRXHuSr4RGjOrynQpzX9PCAdsL
	 TEnua5PNtbXTP04kJYVFVwdEpwxAj9O2iqk1ad/skVbkFp9o37PIJQYM6MotahX2LjtOh
	 EpzRNnMh4lW48M8P11O7bRnezBZNRJtSfU7Wzz0XMvo3askjfXNr/G7j4caJtMWNzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2dF+znC1OyhiZcncdYRf3gbvIoUagSqiexgMeNqlwNA=;
	b=V84WkVM7dvoJQPgoxcMLJURWzNda0hSalqhjpmDfL8zu/aQwu5flew71//oikHtGr5wn
	 EnnVAHHa9brt54Z0Utom4qxvKeqKEUF5IL+iCFYXOUA7H8Mf5deajS7ILTNI65E08LXL9
	 W8uAOoI1E4cgK8y+gyue/Vkf3RTkAq7PC10CIdEhsrK009FiF5mMyKBoC/0pS1Zp/Ql7o
	 +u2BrY0Gyh46arLe3th+SiVh7sEPxLeLxwBHis0bGUbcveCcXPyV7pJlsa1kgkhohXdxb
	 3OOIbvjSlxUBu4ZGNaaVFyL+uU1gMYO8sJrVrwMhnU9DesGeEPsf3j2oubxStadhJBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="by/PRNIq";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A649C60A5BD2
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A649C60A5BD2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=by/PRNIq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso436830f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839555; x=1798444355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2dF+znC1OyhiZcncdYRf3gbvIoUagSqiexgMeNqlwNA=;
        b=by/PRNIqZdsEtALPBIuSt5PIGuLuWgB8YqmCFnInulucjrFn/1ku+T7zz08PwzoaoG
         TSrXZAIk7EhPhDm9twFWYvndyyQWGYp5bpDfItSnNYHapAbQ1ED2/Dv6raZeSpMOt26b
         YKSxbEDUTJxBLZr563CgAns/wD9mxWzW93+OduMy8EJZQX1Nm+8o6Ovf4FxlMQGXc9Gx
         CozIpvHk7bZOBOPReBkLkgfVWY34ZhafdBbfVcRsDsvLoQeHhtE1fDtiorvaFu7hngDQ
         qmxHz5ZYA1YMSO1XwS9vBQOCsqjSXb3a0zJvJJFD4gAEPekLlxWK6BzGvcXds/nSAhgO
         SdQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839555; x=1798444355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dF+znC1OyhiZcncdYRf3gbvIoUagSqiexgMeNqlwNA=;
        b=eowCEe4WU9gx4s/UsK2R4yg0m7ivfORjL2fqdo0HjT03vSn1wHDvv1//pL6errxpZ4
         2F365qYQXGc5nh/MGnXRsRKtyyi92sPLGVu0YpjOW6MQirLZRxIEimeuJr4+eAeH1Uc2
         rvZK1HjZIj09o9p0fa8/tfTGsyJhMr3zUwvSSd2/x6mH6aETWyVkXcC69zRnLxBAloWr
         2utClL+mPoNqzxRsxP1HD4xHJjbXHQBIYHq9TMzKs0jfksdKt4Ngd9vSkmcNig4rgiX1
         LSx7noRrDv6v2jHl9pM8B5WfQ4jDqRqhTV1jsC6d8wru9ay2pvpyAv6XcpwHAXH//O1g
         zOlA==
X-Forwarded-Encrypted: i=1; AL+hErFNzsbtPR0LNqV0KQqBE6qyLmKz1iklpXJkLqtRrTJJLfY6M8CmNbkz8ieIjl4NP/h3rmtvxIwO8sx8@vger.kernel.org
X-Gm-Message-State: AB4q+uEdTWhv95HtuHAtaJaBEpxPGG4zmuJIRSfftuNlfoRmzTrAH4Qu
	hnfuKsEpwzMrDZ6JqgNJef/FSyOGMmc5A/083rPGl0IeSHBK1CZvs9VKQot6fLkU5lU=
X-Gm-Gg: AZFdTZftHE0VEazfKLzCJvTFarIFPlEs1GftpkLjp8KqAjIk+eM139ofa6pYJOa4OdH
	j6N9xgyY7SJ8la3IfnqLTP7Qiniimoi/dKTzdlsykZSCE3rnZkV5jpC2QW5cAD0dFvejBMFqMu8
	LguU4A5TrZ3GjW2J8Zs52cbp5C1yRIUHBG0oA5ESe3iXICtleT4ULOqTKxls3bog4qAmbSm2ZeM
	JReiDNpIozpZFtNLyNzcAreZypiJPkEthnJD0pP0WbHjCqD7UTPdZd3cafyaXDvVOtlIzV/t/lz
	SxCdLktPZGRm1g7LDA3EiMQDvlrhSW9jfB0kkZAuMkiSJPVTtPd8ZGarx6kbMmOHjI1t+4ZQGxK
	Bu7lwXJU2Z9IFjdpoaspifG/K8i+mMAsr3Mvtpj9LITEjR5MWQBEp4mzD8C8zNVUG0/Zugs4aw/
	lPQmDcJ2qRQcisMu9Toecnjri83XD9TzV11spZA8ooT8RjGPyz+3H6BW07/zIGRHPMVOQ8RZ7W0
	jO8M4J6Mktplx3ORpSGi94I8Vrw3eWVZsY6Qis3wR9cjokn5kfop26qVPFrh43Ll5k88AXatbqK
	S/vetFkT9VEuUdrsnx7C8aadBPVCbwiZ62Ou3x1x024YbJQVZzgfCf3Ti9qNtuuxD0kqPelMvdI
	r5LBF/hspfBgAZbLXzfLGCT5tV8kDVO5aNVM1zIQdMAsNeYXjEw==
X-Received: by 2002:a5d:588c:0:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4ee5221607dmr15090933f8f.10.1797839555137;
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 13/64] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Mon, 21 Dec 2026 08:51:18 +0100
Message-ID: <20261221075220.308494-14-max.kellermann@ionos.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  ceph_get_inode() waits for I_NEW, but the worker
instantiating that inode may need snap_rwsem for writing to apply the
snap trace of its reply.  This becomes more likely now that
create_request_message() leaves a stale r_parent alone if the dentry
was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the dentry was moved meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again; an async create, whose parent is not locked, fails
even if the MDS created the file.  As the reply directory can't be
I_NEW any more, drop the code for that.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop the handling of an I_NEW reply directory, which can't happen
  any more
---
 fs/ceph/inode.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..6c0cf7e57fd1 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
@@ -1761,9 +1768,6 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 					      &req->r_caps_reservation);
 			if (err < 0)
 				goto done;
-			if (parent_dir != req->r_parent &&
-			    (inode_state_read_once(parent_dir) & I_NEW))
-				unlock_new_inode(parent_dir);
 		} else {
 			WARN_ON_ONCE(1);
 		}
@@ -2043,12 +2047,8 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 	}
 	/* Drop extra ref from ceph_get_reply_dir() if it returned a new inode */
 	if (!IS_ERR_OR_NULL(parent_dir) &&
-	    unlikely(parent_dir != req->r_parent)) {
-		if (inode_state_read_once(parent_dir) & I_NEW)
-			iget_failed(parent_dir);
-		else
-			iput(parent_dir);
-	}
+	    unlikely(parent_dir != req->r_parent))
+		iput(parent_dir);
 	doutc(cl, "done err=%d\n", err);
 	return err;
 }
-- 
2.53.0

