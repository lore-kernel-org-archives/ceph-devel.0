Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838302;
	b=LD+TwFtTgEuG1S8AnHgo+doSpiwVhRQ3QHNO+He3N+6PVaP6n1/onsFDAtVFP8M9ibCq
	 HTVBxDrxz2xVn0ovCcoYh4vG4RNTy24EYYM4T+IfXhBGkhyMGcpgrbipMn1ZL4iORmecK
	 nXFILb/LjzIi2Xz5Uxn4LB5FjMxUXz/2KN7B0pq6kHad7172eFxNRniPW2ITSrwQLM0nm
	 KOOPQw27YLTWYYEXYv3RvwlM2BdHCHxna19RpfHG14rvz9QJyVVIq4wBwNCy0kd1PZIsW
	 AJQGCHFMJXvQAUukAtM1PGkmdXki4wf55ZAeYVnRSyTG1ImBHwrhWM58wY22fXg7USA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K9pzfUrRlqaQLjOjRIOQ38ZyeTuykASEBft4GRKqm4c=;
	b=Pq0aF799vEY7OT0psEDyDCx5ONnXn+Lg7JAJxfi7jmjhcD6TbQZnFkOyPq4XzOv14IFG
	 F0iTQ5n12L4URwYwkNhrTF7pmF5WujCjutqQycmn0+gnzUNk30NeZl/mB3159IMdTdVs1
	 GKVBPbumN8uJv2d6qI7GldGFLg7GK1jWujBju9FTj1nWxemrxk0P/kBJBR/x0QBMu+E/8
	 FphL2dMGqHqPbLIDZutjj262hJ0FbFbqLqKiD1AgI0aztAReCrlGifwoZGBb6VIV6G1zf
	 zwpucf56YgLVF9qYv3RT4M4v584KANrOPZwVcA6lnzjDrj6BJDhr4EK8UTyfW0CV6gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai5tbAAe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1CB606A6BC;
	Mon, 21 Dec 2026 07:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai5tbAAe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838302;
	b=Bo7W/KYaktg7dHdCePVRrPOjXOi3u1Cnme7xyUpbvi1h9p+LLIC/F+d6Cjs6OpUuiUeP
	 Ja1olRYsW3LfKS1CFNsb5+Rt634HuEDDNETdVHl27F+kDd0G8TB0OiCS9s3ypgLG6XJnA
	 zhUS9oTYtuBEgc5SPRj2pm5VkxElVLpH1+yHmSZHCBzyRd97KG5UoOHzzLlugRUCwblf7
	 8f2wGQGRj9ihRHzIhe6qxLMu4cahN8bwe6tJaDurOBIfinkK5O2hgHp940gpIflpiXr2Y
	 LbRt/3LkMIAAuNb0zkBYp+7VNJ5pB19KaHzhMXEnOPF72lXRvHdkMBRm9VyKpiqZ/5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838302;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K9pzfUrRlqaQLjOjRIOQ38ZyeTuykASEBft4GRKqm4c=;
	b=NjrAcfykTNtGVbi7FMxPnmquswoTBFaqW7uvypFnN7q9lX5H3Cjq5+HRirT5e5g0AnHe
	 hvT6oilNm3q+WyZBHyhb+MWRDmE+p4BwvTedp+SXUbs4hT9rUOvl64ojVUxs35B0YId1X
	 jSO5uy0kGerO+X1rITL3YGagHWhR8p9LDiy8dxvvGSsK9MH9+QbWbMlhfKLea/AZZCY4E
	 Bn1GkKO8T1WstsnpOW6hE9x6rn0vC/noh78zHyl+xPx6Wz8t7TZEhaEj8X7J6jWEMXy9u
	 2YQV8ttYDiIF7CtELoiYbZ6U+stvIs7KDLT2C3vledBl6M6fUGfLbwJOULcA2lj+20A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15E751F00AE9;
	Mon, 21 Dec 2026 07:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838302;
	bh=K9pzfUrRlqaQLjOjRIOQ38ZyeTuykASEBft4GRKqm4c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ai5tbAAeUQVjLghYuz/xbMKzObCcxbmfXMWH7Y7wSQyLNsmwoHKCSoszKl8YsVyGl
	 tOuer9Gp+W01uPulpf/agDbz/0f8a7ce7MXAiw3+RJSihjCEXr1p0eCi00UfPmDtuB
	 Fd2kQ46qguvcE038crrjQYSIFKoUpsxH4Cmvt/F7tinOz4DsJ9St5FgyEiLudLWosP
	 vyTIfVyXESFpfyDfQVo/QHA7znzgm0bQcnbOAGHI207BZkjNCftEgj85LfAzs8oCuh
	 plKK6/0aHPO2qjJimApBo2q5bShA+BClxf4zKfbeGov6IglTfVi8LjYljQoFpLf0+k
	 ycCecgAmCl20w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F0505601B;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 08:31:20 +0100
Subject: [PATCH v4 8/9] ceph: drop a session on a forced close when a
 reconnect is owed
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
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-8-6c17ad3aa2de@clyso.com>
References: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
In-Reply-To: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=2826;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=OrBtXf1bfT7Smuzhu2vYkpbnCPZ6SIMDzK0R/N4UWw4=;
 b=B13pF45cA/x/P1lMdj83f6eeoztftWw5murZEtMLt3fpItVfeA3vrITshB1lSK0pae7WyityF
 TYWDvzKn7NMDdLcHRvmz/ZLrLYzW5i4pNdkahuf7/fNmGk8DivajJZT
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When a rank moves to a new daemon, check_new_map() closes the session's
connection and marks a reconnect owed.  A forced close (umount -f, or
recover_session=clean after blocklisting) before that reconnect goes
out, with the new daemon still in up:replay, say, sends the
REQUEST_CLOSE on the closed connection, where it is dropped.  The
session stays CLOSING, no reconnect follows (the session isn't
RESTARTING any more, and the close cleared the owed reconnect), and the
next REQUEST_OPEN is dropped the same way: requests and umount wait
until the rank restarts.

If a reconnect is owed at a forced close, nothing has gone out on the
connection since the move or a failed build: unregister the session, as
a CLOSE would, so that the requests open a new one.

Tested with recover_session=clean and a test-only hook that has the
client act as blocklisted: the forced close comes while the new rank 0
daemon is held in up:replay (both standbys stopped), and a mkdir with a
60 s timeout follows once rank 0 is active, twice:

  +--------+---------------------------+---------+--------+
  | kernel | session after the close   | mkdir   | umount |
  +--------+---------------------------+---------+--------+
  | before | CLOSING, then OPENING     | timeout | hangs  |
  | after  | dropped, opened anew      | ok      | ok     |
  +--------+---------------------------+---------+--------+

"before" is the same with and without the earlier patches of this
series.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 87c56d05ec58..44ad954d25de 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7754,9 +7754,23 @@ void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc)
 			 * ignored, nor a reconnect sent.  Unless a new map
 			 * has moved the rank meanwhile (RESTARTING): that
 			 * daemon is owed one.
+			 *
+			 * One that was owed already went with a connection
+			 * that a move closed, or that carries nothing since:
+			 * the REQUEST_CLOSE is dropped or not answered, and
+			 * an open would be too.  Drop the session as a CLOSE
+			 * would; the requests open a new one.
 			 */
 			mutex_lock(&mdsc->mutex);
 			if (session->s_state == CEPH_MDS_SESSION_CLOSING) {
+				if (test_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
+					     &session->s_recover_flags) &&
+				    mdsc->sessions[mds] == session) {
+					__unregister_session(mdsc, session);
+					session->s_state =
+						CEPH_MDS_SESSION_CLOSED;
+					wake_up_all(&mdsc->session_close_wq);
+				}
 				clear_bit(CEPH_MDS_SESSION_NEED_RECONNECT,
 					  &session->s_recover_flags);
 				clear_bit(CEPH_MDS_SESSION_RECONNECT_FAILED,

-- 
2.53.0


