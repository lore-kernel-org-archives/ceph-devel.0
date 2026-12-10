Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863457;
	b=nU7s0U9B3/Zk/U0oRzNnXeuz33oq9B/hXZSxdOYZvicc7iF2cni/h6Kmf2w3TnuqS6zW
	 5b2+eG7B0FKNDS5+nOYjVG3+YwFjJmZxiHJJ3IHvI/XcOyPbVeYqfvhq+Vaf+eD3ghW9H
	 y9RwhP8Z7L3Qv5d1OuSZORsnMomrdBN8BZAZAyBmgj1OJw474a05e2JtOp+t7Rajy5AMU
	 gUhr3mkcQTmzpSHhBWVVwI8wIU1FMcakhb07ZZYzDfu3AmthlTpsCaD2azSnGfvgDnhJ3
	 KQzEVyOm2KCyv7JqiXCKYHxJFPSzZn+ICqujOOQ/IXn0LVvF+Eg/8Se1a/E0dO6GWAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5K/3pgRbs38VipDUKbMdNa86J9PZ6yTjHoTAOVaZWTg=;
	b=JT+bjdKnV51QauoptjtPmG4G1D5Abxc3//ZLPMAnmbQllShDp5E7t0PCUscdyR2cDSF4
	 igZlSZT7VRjiIXXi4dCNkD/ctgvdvErea9QrapHHy6f7QSAJ5VvbeqGCIvyUBD508rBaW
	 BeScttOzNg6RoiMyvnFssnXhNSuhNL4IQX3OWL7Z5j/qA/ikutH6QQqZubHfEovcShU7k
	 s3egVHX7iGwDNeeehNyVkT0taIAHZwwyHJzeHLzCZEWl7h/ryOGpI5lo3UlLQh+ueQuBj
	 7kG0sz5EiE7E+yMY27VhS/ZRAo0zAfFsansuJp9sGo669Hjc91lyRDPU/JDpOMcMLtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="klhOlHM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB17606A31D;
	Thu, 10 Dec 2026 00:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klhOlHM/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796863456;
	b=V9UqoueSEdUYmWw7zUM570yNEuctZV2hVatwRU4JxLupT4nKKybvBzEviJf8/UjyiUd3
	 WRvHktD/UDvEE+VWZzPHtYT7Qb890BgECRWnOPw+/R26P3SucdzVJw2vqLgYV+m6cIU1R
	 zgPMA7IqHATCVQnDADGkK3pHZK595PF/k0QZSmro02C41zD8DOCxqL+/Fj4MPqr6ZBBuQ
	 OWyFarU/ClOU1MYr29iYZEUkCifKNuYDzu8vUVr0eu2KKzpNYQ/mQ4NuY9syxG9aO3g3s
	 nnY2+P3/lMNpZby7VJX7Y8JlPgkp0+c2fZZOQn+S9ZzYrrjQ0bh5/3l5X1dM/i81Htg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796863456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5K/3pgRbs38VipDUKbMdNa86J9PZ6yTjHoTAOVaZWTg=;
	b=nf6tMX5E2IH6t3JTQx4UIRupAesrHs9tMXeF8Ecxt/g/73DQZI7hZwWaFzxTTtdnv6in
	 Y+JWtgH1ACumsP7uh/NkWlxUMhu++qzsRIfC0OJFjaRLfNez+2gAX5zZC7ZucK61UUpTg
	 qvHOZqcoQTpBzJPKqBbW2ZTuJSUjDZflHd2gvTBeii8kY9CXkOudOfe91kIiOf/YH6d/p
	 XKq8I1rkN6h9Fu5yXGWGJyCrSn3crC+V0fLGFEvVgrz/GEPnN5HRqEjYKRK42pN4AzWTs
	 a9P6ZrP0+7SAdtSiNimGmxzIVHYCCcOqekY48w7R2X618QgKbFpy5BIfr4enSzs/lig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEA861F0092B;
	Thu, 10 Dec 2026 00:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863456;
	bh=5K/3pgRbs38VipDUKbMdNa86J9PZ6yTjHoTAOVaZWTg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=klhOlHM/iZRs5KjpwGXc6WWYavYsLwuq07CUVKDVj8K1EkDzZRwOwRID1ZJH8dArI
	 U9eshbE7t1V1muBnwzJpWb2Lx7/q7gHhAkqyalGQ+ieSE+oi+6AAqhzfaN6Tch1kzn
	 npANTOmrF8GnD7mWsijXo9gDvdxm+LXK35h0oRB9ERS2bvSALfxt+b7p/hPxPjKUfc
	 D/iq/BUBYYpXQAElZ2uAHzrJ6VVuUBrFoUKWfItLHd6sVsCYwX5VR08nqPRNYU/ty4
	 P3XUxTdtZpZMEpmfBK/IRsfncFuBWpwbuIODiLPjWIO7/uEpia/+NCplyiW2HeHvDd
	 +OssPHFqhT6eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D68351C78;
	Thu, 10 Dec 2026 00:44:15 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 01:44:10 +0100
Subject: [PATCH] ceph: remove a closed session's caps before unregistering
 it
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
Message-Id: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQrCMBCE4auUfXYhSdWiVxEfku1oV6QNWZVC6
 d1N9fGHmW8hQ1EYnZuFCj5qOo01/K4hGeJ4B2tfm4ILRx+847RnQR5YYr7pzAbbLizPycDtKXT
 O9/EgqaNK5II6+vGX67/tnR6Q12bSun4BojxNYIAAAAA=
X-Change-ID: 20261210-b4-ceph-capfix-session-close-392701da5cb7
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796863453; l=6422;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=UQ7lhEYkkNIiztWvmLdLhP29/taTVI2K3JG01VHGPuc=;
 b=uD9VkHxjaNYyWcagJwGVXdLyhqpXdLuDwzNmSoZYwTjQLGq8RhrotgJddkppURBgd3/fp+ajQ
 UiWVphROrvIC+sDFeb1ic9Vu+Hc+vdwgWWCCf3r6+B3+LTF5I94Dj2z
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

handle_session() unregisters a session on CEPH_SESSION_CLOSE before it
calls remove_session_caps(), and the manual reset teardown does the
same.  Once the session is unregistered, a request to the same MDS
opens a new session.  Caps are looked up by MDS rank, so a reply on the
new session that finds a cap of the old one makes ceph_add_cap() move
that cap onto the new session's list without fixing either s_nr_caps:
the WARN_ON(cap != ci->i_auth_cap) in ceph_add_cap() fires, and
remove_session_caps() of the old session then hits
BUG_ON(session->s_nr_caps > 0) with s_cap_lock held.

Seen on a two-active-MDS stress run with manual session resets, MDS
failovers and fsstress, with and without the mdsc->mutex series.

Remove the session's requests and caps first, under s_mutex, and
unregister it afterwards.  Until then the session stays registered in
the CLOSED state and requests to that MDS wait on s_waiting; they are
woken once it is unregistered.  The reset teardown closes the
connection before removing the caps, as unregistering did before, so
that no reply adds a cap to the session behind remove_session_caps(),
and a cap export does not add its placeholder cap to a target session
that is being torn down.  send_mds_reconnect() already skips a session
that is no longer registered.

Fixes: b52861897be8 ("ceph: add client reset state machine and session teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
A session that the MDS closes, or that a manual session reset tears
down, is unregistered before its caps are removed.  A new session to the
same MDS can then take over a cap of the old one, and
remove_session_caps() hits BUG_ON(session->s_nr_caps > 0) with
s_cap_lock held; the other CPUs then spin on that lock and the machine
locks up.

Tested on a KASAN + lockdep + DEBUG_LIST kernel with two active MDSs,
MDS failovers, dir pin flips, manual session resets and fsstress
(15 minute runs, 10 resets each): without this patch the BUG_ON hits
within minutes; with it the runs show no BUG, KASAN or lockdep report
and no requests left at the end.  One run printed
"ceph_add_cap: couldn't find snap realm 0x1" once after both sessions
had been closed; that is not addressed here.
---
 fs/ceph/caps.c       | 13 ++++++++++++-
 fs/ceph/mds_client.c | 36 ++++++++++++++++++++++++++++++------
 2 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..c1eaf7463278 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4570,7 +4570,18 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
-		new_cap = ceph_get_cap(mdsc, NULL);
+		if (tsession->s_state == CEPH_MDS_SESSION_CLOSED) {
+			/*
+			 * Being torn down: its caps are being removed, so
+			 * don't add the placeholder to it.
+			 */
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			tsession = NULL;
+			target = -1;
+		} else {
+			new_cap = ceph_get_cap(mdsc, NULL);
+		}
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..a590549ca5eb 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4671,10 +4671,8 @@ static void handle_session(struct ceph_mds_session *session,
 			     &session->s_features))
 			ceph_metric_bind_session(mdsc, session);
 	}
-	if (op == CEPH_SESSION_CLOSE) {
+	if (op == CEPH_SESSION_CLOSE)
 		ceph_get_mds_session(session);
-		__unregister_session(mdsc, session);
-	}
 	/* FIXME: this ttl calculation is generous */
 	session->s_ttl = jiffies + HZ*mdsc->mdsmap->m_session_autoclose;
 	mutex_unlock(&mdsc->mutex);
@@ -4737,6 +4735,18 @@ static void handle_session(struct ceph_mds_session *session,
 		session->s_state = CEPH_MDS_SESSION_CLOSED;
 		cleanup_session_requests(mdsc, session);
 		remove_session_caps(session);
+		/*
+		 * Unregister the session only now that its caps are gone.
+		 * Caps are looked up by MDS rank, so a new session to the
+		 * same MDS must not be opened while this one still has
+		 * caps: a reply on it would take over a cap of this
+		 * session and leave s_nr_caps out of sync.  Until then,
+		 * requests to this MDS wait on s_waiting.
+		 */
+		mutex_lock(&mdsc->mutex);
+		if (mdsc->sessions[mds] == session)
+			__unregister_session(mdsc, session);
+		mutex_unlock(&mdsc->mutex);
 		wake = 2; /* for good measure */
 		wake_up_all(&mdsc->session_close_wq);
 		break;
@@ -5853,6 +5863,7 @@ static void ceph_mdsc_reset_workfn(struct work_struct *work)
 
 		pr_info_client(cl, "mds%d resetting session\n", mds);
 
+		mutex_lock(&sessions[i]->s_mutex);
 		mutex_lock(&mdsc->mutex);
 		if (mds >= mdsc->max_sessions ||
 		    mdsc->sessions[mds] != sessions[i]) {
@@ -5860,19 +5871,32 @@ static void ceph_mdsc_reset_workfn(struct work_struct *work)
 				       "mds%d session already torn down, skipping\n",
 				       mds);
 			mutex_unlock(&mdsc->mutex);
+			mutex_unlock(&sessions[i]->s_mutex);
 			ceph_put_mds_session(sessions[i]);
 			sessions[i] = NULL;
 			continue;
 		}
 		sessions[i]->s_state = CEPH_MDS_SESSION_CLOSED;
-		__unregister_session(mdsc, sessions[i]);
-		__wake_requests(mdsc, &sessions[i]->s_waiting);
 		mutex_unlock(&mdsc->mutex);
 
-		mutex_lock(&sessions[i]->s_mutex);
+		/*
+		 * Close the connection first, so that no more replies or
+		 * cap messages add caps to this session, and remove the
+		 * caps before unregistering it, so that no new session to
+		 * this MDS is opened while this one still has caps (see
+		 * handle_session()).
+		 */
+		ceph_con_close(&sessions[i]->s_con);
 		cleanup_session_requests(mdsc, sessions[i]);
 		remove_session_caps(sessions[i]);
+		mutex_lock(&mdsc->mutex);
+		if (mdsc->sessions[mds] == sessions[i])
+			__unregister_session(mdsc, sessions[i]);
+		mutex_unlock(&mdsc->mutex);
 		mutex_unlock(&sessions[i]->s_mutex);
+		mutex_lock(&mdsc->mutex);
+		__wake_requests(mdsc, &sessions[i]->s_waiting);
+		mutex_unlock(&mdsc->mutex);
 
 		wake_up_all(&mdsc->session_close_wq);
 

---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261210-b4-ceph-capfix-session-close-392701da5cb7

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


