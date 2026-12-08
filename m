Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718554;
	b=iPj08oLEEnqwVeeqrLxHeVY4GwavMEmFZWtCtnBFVFUCvaPnYB5xvRp8bTxM1ZcEyVTT
	 1B1Lt8sffuw5rfelNkCqirvRn6KIg/n/foDmNwTpg0hPmkjzrgw8p9nqUk3j63FPieBnf
	 UB7/ZYpAuh2xCuIgsnh3byfeodxBRdWwA+HfHeEEn2R5mHfCqpd7kgMhxNN4MEvTzE3um
	 a9MPpr0ssBOl/UfPVY3YzTy+hJWQAe4lRrk7RYTUTrB27p97lHaAlfby+z39Aby3GYxTm
	 yrAi1GTY5pCCNVDNrm45SkzZM9Vdqy0HUUpsUkSy3YzUb3IW+9EZr5t6u1M8F6Ujixw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718554;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CnNjqZbILwMV7JdqExZ4evEKBJtnPY9ehfyTePQusHE=;
	b=nS9dflno5zT02PnnNUjvh+xwfZ1LE1hO7rJT6fnffnsOfCgECV/mX8KQLYMK3MXIutza
	 ZDckfwki+DN1n+WO9t/CkuNStRuxVxqZckXtZdh3LaUZyQ67b/McmKLuhSdhnEtfdQ5Vn
	 sfK892+VoMhAONOdPGAL4O2lEpCDTLOWNbf1V8bTj+NzzrPoH5tdYhyzRuuzcyg1k0CKT
	 Rlv2FvPjXH25I5/zpKJXMy5YcNAUzX08dAmVx5QE0CSISPGQsOanBXc3bUexW18LNdR3i
	 j/l8s7QCTIWVRcH7fQajNxPH2GLtRnXtAyl7DKZ73I54MZ7Q0IhbGzK8xxB6uQO9ATw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H43Am+ZQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7493C606A699;
	Tue,  8 Dec 2026 08:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H43Am+ZQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796718554;
	b=zjPIoyZmjw1eIQkxkgQ0B68rBstAuWrX0K2R72FKcRcKjnrAsm3EUomJ6YHX2uAoMxKp
	 a8w8WtkbiO0mubG9sOk+yYGNbk1YWNqj6A2/O38TkZCtf51QT5IcEAeBcSpxPuhe4rS81
	 Cp6DoUSXzsF/EOZ0q6+ltd8vtHusqSXoDFViuOF7FZB1OT06WzR2fZwWZAr/LhEwa+DpE
	 S4p1KHnCEuVL7840s1XqUb7vKyVriaXiavXx5mr+veqBrx9reSRk1iMyg0p97hNxFWBHp
	 Ji86pqxokqQ1fSta0RjNbP6syrhjNs1GOGpdSmyXU2lRxGkMq1s0psKkBtXdzEsA1bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796718554;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CnNjqZbILwMV7JdqExZ4evEKBJtnPY9ehfyTePQusHE=;
	b=FDsLg0CzM23UHyTHjIWqdFkToDxQtIEpUWXpmMFb3oIMDqxozetrAI/zidlJkUYi+I7t
	 THG1YA7RUH3y6iGYfisKGiQDfD03+nPUGvR+ilC7E2QSLkrdiaK1XCX2e06dwrVxJ//yY
	 PBuzufdrqixI9hypuc4CAq+a/1+y+uz5pi63fYL2VjJHVhsgAC8ZFARJ2MZHfijPFCUfS
	 DKfJkyGk2Rn3iDg5z5ljx/iDMJf395EDScSZ7RTEDRcZA5LSLyuDh/h7Obm0g9wLsigIo
	 v0C7y04uo3TXoDXE3A+p4LJ2lj+ZdB62eTURZXf01z5LP2bGsRuTevLqhKuhp42tGhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D87411F0092B;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718554;
	bh=CnNjqZbILwMV7JdqExZ4evEKBJtnPY9ehfyTePQusHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H43Am+ZQEBIIMznuxpOov4wLekGmc/FLHavcLsQ/CCqo6NFfwrggsBiOQaS6OS6G1
	 9WuvQ3ckbTdkhsol3+P7fReBEmiISEFDkS+/u2DgYdw5uc8tXiz3ipMQyjzy+EcauE
	 etVrvP3JWjQa9DBWszDas/FZGoji5eQc+RWTaBn3PqWzzKhEbmECLCdrJghuK0diF6
	 uHMYumEknavkXPVzfouaACqpUP9a02DTkIB9+I+779dvKK+rvBhgeMk0KtDWufBpfj
	 BYBfDY9qxdmhw1pURJqCTGYB5kqMqEh4d18NeA0EeNOPp1aZTqosXJ3GXnCiQEgLB1
	 aZ7xlyeDAt89Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66AA65120E;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 08 Dec 2026 09:29:04 +0100
Subject: [PATCH v2 4/4] ceph: check the caps of a closed file the MDS
 thinks we read sooner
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
Message-Id: <20261208-ceph-drop-stale-wanted-v2-4-b18e1efea946@clyso.com>
References: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
In-Reply-To: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796718549; l=2875;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=vAjQSelHIxEI0do4/eb6qa+84wNNWu+2sA0wTdt75/s=;
 b=oq6aciKjkKQJK//iPNM8AWK4YbNjiCqDOjL4IA9UME3+phQbcCftq7Mt6fPKbY4Vdw6DYeW0/
 9AO85jrcuvoBC6YzAPsqRxRL2RkGT5jAV4wOEVzek3oll3hdhb7/OnL
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 8bit

From: Xiubo Li <xiubo.li@clyso.com>

A file closed after reading is checked again at caps_wanted_delay_max
only: the earlier check at caps_wanted_delay_min is for files that
hold write caps.  Until then the MDS still has Fr in our 'wanted'
mask, so if another client is writing the file, the filelock stays
in MIX and that writer has no Fb for up to 60 s after a single "tail"
of the file here.

Queue a closed regular file for the check at caps_wanted_delay_min
also when we hold no Fc and the MDS has Fr or a write cap in the
'wanted' mask of one of its caps: the files for which "ceph: tell the
MDS when a closed file no longer wants Fr or Fw" sends a message.
The check then sends the one cap message that tells the MDS we no
longer want them; it would send the same message at
caps_wanted_delay_max anyway.  A file opened without asking the MDS
(caps already issued) is not affected.

Same test as in that patch:

  +--------------+---------------+----------------------------------+
  |              | before "tail" | after "tail"                     |
  | kernel       | ops/s         | ops/s                            |
  +--------------+---------------+----------------------------------+
  | before       | ~120,000      | ~85, as long as the test ran     |
  | that patch   | ~120,000      | ~110,000, from 60 s after "tail" |
  | this patch   | ~115,000      | ~120,000, from 10 s after "tail" |
  +--------------+---------------+----------------------------------+

Reported-by: PATRICK BÉGOU <patrick.begou@univ-grenoble-alpes.fr>
Link: https://tracker.ceph.com/issues/83627
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 8f863db9c4c9..ca58607f865a 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5316,10 +5316,20 @@ void ceph_put_fmode(struct ceph_inode_info *ci, int fmode, int count)
 		 * the exclusive caps from us first when another client
 		 * looks at the file, e.g. stats a file we just created.
 		 * Check again after caps_wanted_delay_min instead.
+		 *
+		 * The same goes for a file the MDS still thinks we read:
+		 * it keeps the filelock in MIX, and a writer on another
+		 * client has no Fb, until ceph_check_caps() tells it we
+		 * don't (see mds_wants_unused_file_caps()).
 		 */
-		if (S_ISREG(ci->netfs.inode.i_mode) &&
-		    (__ceph_caps_issued(ci, NULL) & CEPH_CAP_ANY_WR))
-			__cap_delay_requeue_idle(mdsc, ci);
+		if (S_ISREG(ci->netfs.inode.i_mode)) {
+			int issued = __ceph_caps_issued(ci, NULL);
+			int mds_wanted = __ceph_caps_mds_wanted(ci, false);
+
+			if ((issued & CEPH_CAP_ANY_WR) ||
+			    mds_wants_unused_file_caps(issued, mds_wanted, 0))
+				__cap_delay_requeue_idle(mdsc, ci);
+		}
 	}
 	spin_unlock(&ci->i_ceph_lock);
 }

-- 
2.53.0


