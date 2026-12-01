Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086127;
	b=XubhfL8+k1WMCLST8hDHZdrxkoltPXra/nyb8V4xUGViy3kdbR7NlQKEAXmcv+4DtB/m
	 z23wtB5juT5Qj3Bn8XEg2DkvoEZn0zSHyfSdt2/fuXcc6jLGipxoAZnYu35xCr3sUo/XG
	 KuWeoL9r3yLXlNNk07BUg0p8sLhUYetepiHDLa/top2YA6+8qQsJUbUERR1j+/VeGQ9RT
	 cd0sSFVWpiGE44bnSIE0KptVsvw3Vq9cFcjIONnl8NFiy4qHYruFY/mk3FENHDmg9L55H
	 28RNx2Kwka8QAazYpxGsczev0FjLOTMxQM45T4+/MxORFGe7sj8Z4PSuOb8kZpHCSXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086127;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hB4bUAIrm9z2iN6Bvrs4edcY1SOiBLGVMDTNon3m2uw=;
	b=4z/6rY0+t6ehE4xd94orkFMWhd7hiCgHJBBG8JUWZfzxA2kNA5OsvV6drySdHPh9pIAn
	 6nlzLmBRqeo6xaZaeWHV1kaMLACAQOwvf5mDCBpLEAbnixKL7HiZYJaXyx6/E1uo8kpp7
	 7zQljTmgxP9vyippyGFmHLnlcUDFR7ZOo3ZOqJcoXWtio28LfIZl7MtEqxTLkgTYCv6LZ
	 lPNJ5V137bmrgKOzRZZiMT9bRbg8boWTfBRDRkoLFGg3txyLxKuGJVKAHdCvEhHkYwk6Q
	 jXIPT1Zogzl2bC2DccvXS5wbtjQX25OYtKKDBHWhVU8d9+jkfQwXC7GM0bZwEDcf0EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ya/lFCaY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1D8606A31A;
	Tue,  1 Dec 2026 00:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya/lFCaY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796086126;
	b=CIP9D9k8uUYAfbGK04g92GH0RZuq28s26yOFyR32mQZDWW1TBZlh61oMPd7wyy5+CsDY
	 g26Ov4n6//fm3uVWVzIBYmxtgN5J0LZdKK20FCJDcaBACrz68sxecXshhN8j5VRqiU/nu
	 Lxag9uEruzs9rKHg2t1GR0nzVVKDcIVX5R6Ej5huio8uRtkJLNlIpasNXMxkOoYO1Q671
	 GunleAbisAHjn1KP1icym+Nhs2zjAb7DoizpbaTD4a/HQzWm+Cpqh+08gnSbgm5jOPgAP
	 nVOdiACyKunB4NKs3L3eQqPPEuLO6YYvtDN3/UXwWl8omutdS+uV4zPo+IyqjMge9PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hB4bUAIrm9z2iN6Bvrs4edcY1SOiBLGVMDTNon3m2uw=;
	b=k/HBOiJToAryK3+nWSX8hVCYf7CQ1q4xlHCfJaQFYjZH0K9w8blUDdkhaB3WTJCKf5JG
	 j9Si3VfICPF+QjP/rXKuqQ8tSMkwLJDSkd6XxIxDddqW2s8pKnOMPs3f1WBZ1yGl1XNRF
	 5c65w/Ls+imI2KHE5lV7vg56xZCNEsrk5QceBEpxnG2OBNxZcAw05x9YHVwKHq47F1Sn7
	 mCcTFeKUFM8ij3qr21Hpn+RjBANhtSBq2B3CvT3A10+TVWg1qLOskaCPzaK1kreuVsdR4
	 n1kxvaGGSiXYQEMM4wuS0WkcyW0V0ws0+vNGWMTqzqaVLhbFDS0hD+UpvEpVVmgSdNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12CCD1F00898;
	Tue,  1 Dec 2026 00:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796086126;
	bh=hB4bUAIrm9z2iN6Bvrs4edcY1SOiBLGVMDTNon3m2uw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ya/lFCaY2UgM2vKTgQjuRiTyI+4hJ5mDHO2qlfBgui4tQAE1oxc+l7poE+bJx4hHu
	 4Q+cbRDxX380518lahIQ2pGV/lyCbxMBUBIuUk3RfC00WgYL/L6+cm22jzzmwHiUO1
	 xxX3l4DP1/MqhaUhFJ45pi+cNOa6TH85EDTcJLO4rlT/p+VGHCrGT1l43f6B5LIjDh
	 fle9KlMIPVlBcJqwJl04G2CGcUTK65UUMSuOpb01orksw7MPec+F7m19tDIRWDGJiZ
	 SlEzl/02UzDNuyV0/Ru0uRxJe417kRy4uRLkKch5p9k9BPFDThC6A5kaNdOU7+RRWq
	 k6Fq4SEjxW8kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67B004EB28;
	Tue,  1 Dec 2026 00:48:45 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 01 Dec 2026 01:48:39 +0100
Subject: [PATCH] ceph: only check the caps of a clean file early after its
 last close
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBBFr1Jm7cCkBRGvIi7G8WsjIQ2JilJ69
 0519Xl/8d5MDTWi0bGbqeIdW5yyQ9h1ZKPmOzhenamXfh8kCBvKyKbF/wSuSNAGNp/MU05fHkQ
 1HFSCDkquKRW3+PklTuc/t9flAXtuXlqWFbpnNaSEAAAA
X-Change-ID: 20261010-ceph-cap-idle-release-clean-only-30aa18a01a3a
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796086123; l=3953;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ShSGIfa7LGCLX3D78Pr0r2Khql3jKezdS5HO5todwMw=;
 b=zBtvV/cDIZkqnzz+uF8z/dNKi6ZABrLaIR1jmHMOXzzRbmZ8TmWnK0hK1vUKivtyBWAf8W6LD
 292bft8ed8HCZyk7d/iw24uRDafJMIqr+8C8BnOnJBJet+pEkETwxzq
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Commit 2377544a8ffe ("ceph: check the caps of a closed file after
caps_wanted_delay_min") queues every regular file that still holds
exclusive or write caps for a cap check caps_wanted_delay_min after its
last close.

Leave out a file with dirty data or dirty caps.  Its caps get checked
anyway when its writeback completes (ceph_put_wrbuffer_cap_refs()),
which flushes and gives them back in one message, 30-35s after the
write with the default dirty_expire_centisecs.  An earlier check has to
flush them first, a second cap message and a second inode update in the
MDS journal for every such file.

That extra cost hits any workload that writes files and closes them
soon after.  Measured with mdtest on bare metal: 1 MDS, 2 BlueStore OSDs
on NVMe, 4 kernel mounts, 16 processes.  "small files" creates files in
one shared directory and writes 3901 bytes to each, "empty files"
creates empty files, a directory per process.  Medians of 2 runs.  Caps
messages are the ones the MDS handles, journal events the ones it logs,
both per file:

  +-------------+-----------------+--------+-------+
  | workload    |                 | before | after |
  +-------------+-----------------+--------+-------+
  | small files | kops/s          |   6.64 |  7.87 |
  |             | caps msgs/file  |   1.98 |  1.09 |
  |             | journal ev/file |   2.98 |  2.09 |
  | empty files | kops/s          |  10.15 | 10.31 |
  |             | caps msgs/file  |   1.00 |  0.99 |
  |             | journal ev/file |   1.99 |  1.98 |
  +-------------+-----------------+--------+-------+

The early check made writing small files 13% slower (from 7.66 kops/s);
with this it is back to where it was.  Empty files still give their
caps back early.

Checking such files after a fixed delay instead does not help.  With
10s or 20s writing small files is as slow as before (6.65, 6.66), with
30s it is half way (7.36), and from 40s on it is the same as with this
change (7.81, 7.88): by then writeback has given the caps back.

Fixes: 2377544a8ffe ("ceph: check the caps of a closed file after caps_wanted_delay_min")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
A follow-up to "ceph: check the caps of a closed file after
caps_wanted_delay_min", which is already in the testing branch: v1
also checks the caps of files with dirty data early, which costs the
MDS a second cap message and journal event per file and made writing
many small files 13% slower in mdtest.  This brings it back, see the
numbers in the commit message.

Link to v1 of that patch: https://patch.msgid.link/20261008-ceph-cap-idle-release-v1-1-86e7a8bf36d0@clyso.com
---
 fs/ceph/caps.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..fe76da4fe69d 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5246,9 +5246,16 @@ void ceph_put_fmode(struct ceph_inode_info *ci, int fmode, int count)
 		 * the exclusive caps from us first when another client
 		 * looks at the file, e.g. stats a file we just created.
 		 * Check again after caps_wanted_delay_min instead.
+		 *
+		 * Only a clean file, though.  One with dirty data gets its
+		 * caps checked anyway when its writeback completes, and
+		 * that check flushes and gives them back in one message.
+		 * Checking it earlier would cost a second cap message and
+		 * a second inode update in the MDS journal.
 		 */
 		if (S_ISREG(ci->netfs.inode.i_mode) &&
-		    (__ceph_caps_issued(ci, NULL) & CEPH_CAP_ANY_WR))
+		    (__ceph_caps_issued(ci, NULL) & CEPH_CAP_ANY_WR) &&
+		    !ci->i_wrbuffer_ref && !__ceph_caps_dirty(ci))
 			__cap_delay_requeue_idle(mdsc, ci);
 	}
 	spin_unlock(&ci->i_ceph_lock);

---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261010-ceph-cap-idle-release-clean-only-30aa18a01a3a

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


