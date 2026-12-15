Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297650;
	b=f8Ltf/DqsLKxgm98spVp4pcfz7XXnV2ACtVZIIpdXWpReMzblzfc3stusU9k1uhLnZSc
	 dWj3/fQTW/EtWQODugSWKaxey0nZJ7xNhrLEu6xdUmjclKtSuXjXj0zbXCekzHrdvs58G
	 4W6W/2mOjaE/4bdG2bnVH4yx4ErABYXX/mKvWI7gMjiZd1+2PVyvVo7zDMz+OgqWvQ/PR
	 dNCE1DahniloYpmIcywMKsudpgtYVgVusoQRM+nDzkexCkZQ3RdRzz/vGOquYOu9jDdT7
	 fyYvJAK9zh8vlj8L6u0l29wr8k0HHOdhj8ZQvkmXKsZSBqn8uqEJKDP3+uxxWtTE0ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AXeSxvd9qMksSfJI8T49XeF3vZNh7xRKq7Jrdsrd+Nk=;
	b=4XG7bHxDN3e0lsu4Rb143FX3s8LbTXPKnBDjOdT/ne2pYxz8133BDUq5fBtRQT8yjOcD
	 R76W+JNcTqYPe1oOSNE9k6nHLCdM0XETT/a8mMZYq5O7ce/7dWj6a16MIJWVHO2P28wU+
	 fi5zyLll10qwmZ6hCJDwl6hUn0b8rFTX0CpXCbaZDOYHbdqS3vnGsvWPz5nEyghi/dNcu
	 R05lfrJ1z71LkwFYIStrkWlevJWpLosEEsaqzs4KcYZip6MNy8MP2dEgZsGIplw8tSypF
	 HTsoq8vgyO7CORCGB99Zmn8iWCqWhzNuTIlQIdfyVq8HkXPUbjlscmwp5067fVGMGWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sppd7xY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9D8606A329;
	Tue, 15 Dec 2026 01:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sppd7xY7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297650;
	b=hvZ8XStlYW07XWXZ7ngtRKqAv3nS38IqK8OiJFpjc95hxktit0l1o78i7KzbtWrAiJWR
	 xjnYCHqmaOO6yRxspgX0MEuvsjRmSOMeuGdMv7fw2IPrWubOU3tg0ojW+6gwLs1oyOg23
	 9vEmDAD0xGAR6P03+fWvJ/sYE+YJG0LBd56rUwbpM3SfAqcjq+RY8Fm76el9uZGf7CXwP
	 eujmzq26Fi8U2SDXF6P+5r/4qT7xtn7M1ERmGJ2Kemwm8W06W1Cv8yOKL4/SJyAMdCdXv
	 nnKthuCY+852V97mDiP5OeQ7KDLpn5g59IYBnLOJw5egI6E05dqB+KEJRBx5jy/7wUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AXeSxvd9qMksSfJI8T49XeF3vZNh7xRKq7Jrdsrd+Nk=;
	b=jKgMD3mYawuiZDEASAcujKHEzZquyIM6slZDxXmeXxr0InOTxJt3nm+eJoTlTaWOb5gm
	 1qldSmzRDCqqV25ksI6lKeXgmfYvO3GbELpb74yCCgVAmVXU9PdIctx1mlGv6JvR2q9Gh
	 WB/xAqAEwouhaqUkJ6o/5Hns398CaKC+RV4FF+zg8G2U3LUdkPMawqpB60ccDQ1j0QE+c
	 Nq6holYdLpnPG8KJlLEtHmM3nqVU23eYwdtoAv1f+XFwhYpwRI6aVYzVlU6wW1Ftxqjt6
	 0K29tBdX4EBtnYrYj8klBzZuY5tRDHkk1/v88gQYssUt2cH/1RZpQLBNHW703QJkcvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C2BE1F01566;
	Tue, 15 Dec 2026 01:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297650;
	bh=AXeSxvd9qMksSfJI8T49XeF3vZNh7xRKq7Jrdsrd+Nk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sppd7xY7VtnCH0cosDwlBjaUCXoSF2q1ev6V/ocKcTL2soLjw+dvao7ZljnEscexk
	 p6qRhCArq65HpWp2wOMN4k+q3wifndc/hNPO8k2HyEMhAt3V0aJF2dUdjGkKDlKEUv
	 9YCPshEd7VZyWGaItO5mYdzcX/1IuppBPzT1qP6F5Axsnlm3PAo9PE8goCtSzds0vA
	 ZSHYuzB2RxNI6Mh32NPIJMy/kdLw3XZ87Bvw2jAlgdR9aTpSIvk+WVNHjWvwp/9ajj
	 aS681FEzD5m1eBii5gydNGfqMD2jeTqrWosp7xxXgzkS+gwjEv4q8ERlB5LiVFq0Si
	 y6SfqYry7GOyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2812953EEE;
	Tue, 15 Dec 2026 01:20:49 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 15 Dec 2026 02:20:37 +0100
Subject: [PATCH v2 2/2] ceph: hold the session reference until its last use
 in check_new_map()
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
Message-Id: <20261215-b4-ceph-capfix-session-close-v2-2-b87824aad2be@clyso.com>
References: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
In-Reply-To: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797297646; l=4176;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=ZALD2YSZVoBJzZ4d1rga7E0qfcbBgpNrtUZ3wuyleY8=;
 b=oJjX0zZyRr6e22QiZQofNZH/Rpt5eEKUKMRx33JsYVE9LZEfhXrESdJJyTMxG2KOyCMz4VQJd
 qQ9EMRmORPAA2PBDwgvCcc6Qb1Ee6J+giAHd+0lwuEcU+z5sPoYOw/N
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

check_new_map() drops mdsc->mutex to take a session's s_mutex when the
MDS address changed, when it sends a reconnect, and when the MDS went
active.  It takes a reference on the session first, but puts it right
after retaking the locks and then goes on using the session: it closes
its connection and moves it to RESTARTING, or kicks its flushing caps.
A session reset or a SESSION_CLOSE can tear the session down and
unregister it meanwhile.  The put can then drop the last reference,
and the session is used after it is freed; or, if someone else still
holds a reference, a session that was already torn down is moved from
CLOSED back to RESTARTING.

Keep the reference until the session is no longer used, and after
retaking the locks go on only if the session is still registered and
not CLOSED.  A session that was torn down meanwhile is left alone: the
teardown kicks the requests of that MDS itself.

Tested with a delay injected where check_new_map() has dropped
mdsc->mutex for an MDS whose address changed (mds fail), and a manual
session reset run in that window (KASAN + lockdep kernel, 2 active
MDSs):

  base and with the previous patch only:
    session closed and unregistered when the locks are retaken,
    then moved to RESTARTING ("now restarting, registered 0")
  with this patch:
    the torn-down session is skipped; reconnect goes to the new
    session, file system usable, no KASAN/lockdep report

The use-after-free itself did not show in these runs: another
reference to the session was still held when check_new_map() put its
own.

Fixes: b52861897be8 ("ceph: add client reset state machine and session teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c0ce56cc6fa9..f5e034795be0 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6028,6 +6028,20 @@ int ceph_mdsc_schedule_reset(struct ceph_mds_client *mdsc,
 }
 
 
+/*
+ * Whether a session that was looked up before mdsc->mutex was dropped is
+ * still registered and has not been torn down meanwhile.
+ *
+ * called under mdsc->mutex.
+ */
+static bool __session_is_live(struct ceph_mds_client *mdsc,
+			      struct ceph_mds_session *s)
+{
+	return s->s_mds < mdsc->max_sessions &&
+	       mdsc->sessions[s->s_mds] == s &&
+	       s->s_state != CEPH_MDS_SESSION_CLOSED;
+}
+
 /*
  * compare old and new mdsmaps, kicking requests
  * and closing out old connections as necessary
@@ -6094,10 +6108,16 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&s->s_mutex);
 			mutex_lock(&mdsc->mutex);
-			ceph_put_mds_session(s);
+			if (!__session_is_live(mdsc, s)) {
+				/* torn down while mdsc->mutex was dropped */
+				mutex_unlock(&s->s_mutex);
+				ceph_put_mds_session(s);
+				continue;
+			}
 			ceph_con_close(&s->s_con);
-			mutex_unlock(&s->s_mutex);
 			s->s_state = CEPH_MDS_SESSION_RESTARTING;
+			mutex_unlock(&s->s_mutex);
+			ceph_put_mds_session(s);
 		} else if (oldstate == newstate) {
 			continue;  /* nothing new with this mds */
 		}
@@ -6118,6 +6138,11 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 					       "mds%d reconnect failed: %d\n",
 					       i, rc);
 			mutex_lock(&mdsc->mutex);
+			if (!__session_is_live(mdsc, s)) {
+				/* torn down while mdsc->mutex was dropped */
+				ceph_put_mds_session(s);
+				continue;
+			}
 			ceph_put_mds_session(s);
 		}
 
@@ -6135,10 +6160,12 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&s->s_mutex);
 			mutex_lock(&mdsc->mutex);
-			ceph_put_mds_session(s);
-			ceph_kick_flushing_caps(mdsc, s);
-			wake_up_session_caps(s, RECONNECT);
+			if (__session_is_live(mdsc, s)) {
+				ceph_kick_flushing_caps(mdsc, s);
+				wake_up_session_caps(s, RECONNECT);
+			}
 			mutex_unlock(&s->s_mutex);
+			ceph_put_mds_session(s);
 		}
 	}
 

-- 
2.53.0


