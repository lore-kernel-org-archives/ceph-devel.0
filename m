Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838302;
	b=YgGS8lhHzwalfZFnSJ9iIbP21L7jeR1KwlP/zLKgvs1DFW+85DNl5cOW9jncz47m+gcr
	 JlmdUkmdkPT8G+seJanlJOqMDO6MpJwS8qCHC3UPmQHpzFrDDyQqpaqJNGtJD4zUscPZN
	 d2ZoKkM+yipte00R3x89lPwQkdty0fuXzjPOECVbAcU+fM+nkzmvmMvPgCb7AN1IlAnni
	 OcWiyMnDxb/Ok8X9WqINzfFeo1zunK52zavIsy8INKcjBIe8BpkoZ/9EzCf9zbcC55NdA
	 FGqBCLzm7BBwqZpFcgycQwhFg0xhZAEcAtNVv/5mn7A4mFnr/Js4TZF+7w9mDrFjkbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6wIiywihMt9+0HmNYwqTq+wqU/cx2AeR6r8UVPhZK60=;
	b=xIU7Fty9snkDqTK0NNRR/0wEHDbaRWQlY95ptOsQC++5dWW5l+zbKmntEVrPX3I929PJ
	 PqmOMvE5W4bnURPwSghGN26+dPAmFrflSmwjmc+X0eOSli7qpIziZUmlHE2N/XlFon5Up
	 auybgnnWF3rOh7MArB7DJcNDoTNvgS0+12JgpsgH6qKlDHwvjgC0GJ/Ge7bZu+iQgYsbs
	 C5GE7fKA+tdTa15+ymJDRyzpXXmKHqCPhCfxDPE4TW0fGTV5IVY28d//U7/9zAilgBerj
	 yG23EnvBb8QCPVcfGIFLUrR5aSiaWyt7I3lwfV/O2xxK3qhNqj8xbJa6kYSXCCpNvOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxlYu48+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AD2606A6BA;
	Mon, 21 Dec 2026 07:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxlYu48+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838301;
	b=qruVEJ/osrPAvpS0rZ09+2OxklXV702X6Wz9snBxt4RnDVo9f9viuyjXqA5jojb2lOZs
	 cmjLMvljHp1bp5RLf6A/h9hCgLzzFruzydp5gGupk+jVl1L4zR13J8bnT7/BkvDwyN3Ki
	 oeZJ+nSVut9i/t8zVBj3brtNrf2BOERtcGlEZZ9VAOg5g3GC9AP0SmBbjhPxyFmPkYXnv
	 BPIT5QEMIVUAzE1HDLEzQKj+7z9Be+47wrtnBCiriOIDqMB0bXcqAdqSdeB1vFwAk890l
	 XhDPVDV4v7ZIegSym6cMDy03dwKC0peCIuQXjDHtoVcqFWncuLSWARllKNVsPrxdsIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838301;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6wIiywihMt9+0HmNYwqTq+wqU/cx2AeR6r8UVPhZK60=;
	b=y8yoAzDvJbmFCqL4bQy897xBEc0Uabpd7i0OAFXu74ZxSc48cdPdkUxq7XSr2lKehs2Q
	 j34gyQ2CGyyOAltcjGt1Jmv7S0Q2dhO/vlADASLpkFSY3tF97ph7bwXgnnUGHetClZSfA
	 7X7hwAGw8lYxGvf1VESgDbevFXnpBBuVu53AnPPQpSnVe0EaJB29RgqCwFGiqqe2PDcU8
	 KxJGFIn6CfucmoFYPu/vWi3WKreiGs8tbqTQywwLC2YztJptwd9NLJNwuFp/tdnDQn0C6
	 3hy4eI0J5Uc9Svy+W+I/JmEc668U8bZehFqaqGuSha0I9+QnRbetshurjQRjJC2ichA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97AC01F008B4;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838301;
	bh=6wIiywihMt9+0HmNYwqTq+wqU/cx2AeR6r8UVPhZK60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZxlYu48+eGPlhMDTH78NPJGppjtmeI97Rx44SXM9a3MB3TBPPQyNRkBG12PHuslZV
	 UvkTFC55ywOFEoIkHLe8cCok9Hfdvkwkf8QGjmfqYV7mZpAcMaBcyyROiruxD09iFQ
	 u7lp08d+B7UCCU8nt8wn0wOglxUlSipN+TvET7mQk6YO8v98GNIDJr9wlCVQPMLwpx
	 iNQvQ5Tzy+60BgLpP2NUZTzCwqwnkCxLlKIdM9u15yiLShVFZbF9WfN5PLwz1ZMpou
	 9xeZaR8gXSvn+62cOYbkVvkgbVVMnzyf5JfAtxeQYlvbe5eKUnoHLsGO8bz6hFgxSk
	 QiJ/c4bLCTDFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A80656015;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 08:31:18 +0100
Subject: [PATCH v4 6/9] ceph: don't leave a session in OPENING when its
 open can't be built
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
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-6-6c17ad3aa2de@clyso.com>
References: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
In-Reply-To: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=2200;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ge2zyAr5nXoiJPfcSm3KWda0F2DmtVe/i+mtF5JUOOc=;
 b=GkArSkIPq6X0j3C2sOp89ZKr8f5snL2HXpJq2hRBZ0VUkGZ8TlwItPthZGQC952FlOxCs1xil
 mhceQV5f7+dARlF+U1YkyBIRiDFFzpav2DP96vgItmZHqcOyqX0+wVk
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__open_session() sets the session to OPENING before it builds the
REQUEST_OPEN.  If the build fails for want of memory, the session stays
OPENING with nothing sent: __do_request() opens only a NEW or CLOSING
session, so every later request for the rank waits on s_waiting
forever, and umount with them.

Build the message first and change the state only once it is ready; a
failed open leaves the session NEW, and the next request opens it.

Tested with two active ranks and a test-only hook failing the next
REQUEST_OPEN build of a client that has no session with rank 1; its
first ls of a directory on rank 1 fails the open, a second one follows:

  +--------+---------------+--------------------+-----------+
  | kernel | session after | second ls          | umount    |
  +--------+---------------+--------------------+-----------+
  | before | opening       | timed out (60 s)   | hung      |
  | after  | open          | 0.05 s             | ok        |
  +--------+---------------+--------------------+-----------+

A cap export recovered before too: the importing MDS sends its own
OPEN.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index fd958048ee03..f8ea0329c989 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1861,14 +1861,17 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	mstate = ceph_mdsmap_get_state(mdsc->mdsmap, mds);
 	doutc(mdsc->fsc->client, "open_session to mds%d (%s)\n", mds,
 	      ceph_mds_state_name(mstate));
-	session->s_state = CEPH_MDS_SESSION_OPENING;
-	session->s_renew_requested = jiffies;
 
-	/* send connect message */
+	/*
+	 * Build the message first: in OPENING with no open on its way,
+	 * nothing would ever open the session.
+	 */
 	msg = create_session_full_msg(mdsc, CEPH_SESSION_REQUEST_OPEN,
 				      session->s_seq);
 	if (IS_ERR(msg))
 		return PTR_ERR(msg);
+	session->s_state = CEPH_MDS_SESSION_OPENING;
+	session->s_renew_requested = jiffies;
 	ceph_con_send(&session->s_con, msg);
 	return 0;
 }

-- 
2.53.0


