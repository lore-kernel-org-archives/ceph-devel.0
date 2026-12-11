Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972610;
	b=DmYmDjUzILpAVnAuievExr0+IRI27XSfFulBnwLguSqzkU/IkKSsT20kVW3KYsBzF2pw
	 7gUBfi784RV0Quyji7EBGg24EBuLTm3HEeehvTcr05euTn1Mlv1Ocmky1GZFHkbdpcsdp
	 ubgEmgUcmMNVoPpQacZ67zg2TFSGZ5u2c3PCXfcU8lUjqZ50gNWKtMX42EqOPwbKVmBhA
	 hKRIlszlU10OM3KeRPdLDkgkh4XBg0qH4MDpolmcTTlseJ/SRYsTW3+GzFyEfNkCGBono
	 IqQv3pVZuHb0o0cCzc/GrT6p3ThNgNbDup8h69uPzN32jasNLRYdKtGu9oSS9wYHRKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972610;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6I0OWj5yKlEo7Povvis4a4+2+LWUwwfEkhNqWSVckMw=;
	b=JN8bOpgHfshf78msFVnvUDU7P42b7P/PHiSBc2cAilPklMrbFHHp45uWaiWpXQa6P4SZ
	 6dC9F7inpwRwGwvkD+IPZz9TFsPAivlRRsXdwp48zP4Vyn+cK9B6720VPQ/1xetCkSp/q
	 VjzYQxGoCLbIP5esAu0zWTIdJVKdf0KykdwotI3OhsYVcA3M/ki6VPvVvDZyyZROWqz7u
	 DCcZhDHJVtSvQ126lkBxMd+ZEyM9kSteyXJKuJuwZCxfrez6aXKFvqOGfLceFnzRJZRZy
	 YhmYjWcJMracFI/HI5dba/PwEvUpkuO4icilH0Tt2VBEhYv/i3H/n4ZSOohWbSBoO1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHD8zboL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3D6606A32D;
	Fri, 11 Dec 2026 07:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHD8zboL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972610;
	b=JHdPB9JTpoyOWSMbr+nFni2C6vq1PWAcKuXw0C4Cb+9fn8YxmBPZYfm3VcRjt3FHAze3
	 hEza1asA4HTICTOqtmiju3lnLE07sudqyZ5+FC5N+3WKxAra8Kh+iNbbkvn/fFN5OqZDZ
	 Yrx7Xz6fJlMXpmJtosjcLilvI+tTUsDBqC24cIjMugeFKaFMx8wV6wzHy2pxKtR8xsNfp
	 DmZ0pZlZ6ywV3LwNsHA3L2TSxPYqMuAeZLwob+FnIRnl+jY+2QtIfvlnRAYkuL83Zzv9t
	 s4tYTwxDsyo9Evom8MVL04dTbzsGmT/b8FVJAjVH33vj+01YgEbuBrg4ZK0QAFVLAIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972610;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6I0OWj5yKlEo7Povvis4a4+2+LWUwwfEkhNqWSVckMw=;
	b=Z283XvaHiP/hfr/UFqpMhkqEWnulyZIpUMNDHw2vKMuUPnfXjKa4rd5iR5NO4ZjglDTj
	 9aghL3/7ucHUFguLPe7Q15VCqIrRBfXhoAhViNlBuPwAml61vXzA8JLELZICMbWj0Tj8J
	 t3Uku4SdcFVGG8Y5o3IcIdlVYbGzxZxGnNi8RXUaDwU0iM1SkHlT3FMPZVhUomf416JDi
	 2ch5FGDCMEy+B/9AZXZu73ew8LO2nYMehxqtuKycVhHEMEv66J04lGxO9fVbrMIYesuGr
	 g0YB5T6NDN04zhd6yin7qaAtMf24T7mtOxfJ1uVQn26vG7nsWae09ScIoyhn/VaY1jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A6E11F00A07;
	Fri, 11 Dec 2026 07:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972610;
	bh=6I0OWj5yKlEo7Povvis4a4+2+LWUwwfEkhNqWSVckMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kHD8zboLxU4FqDwk5dJPqbAY6Sxfq7uGG5RLbIPEsBT1x5p70dvtP6/X2PMSnEL40
	 Lug/07dBmKXg8m62kf7z8u3F4JLXfwFtr4bSIhxRoMFSSckmhWuSRrOSbPbRTwnBAK
	 vhCZDYGFOCOPZPcBzBjYceO9aZoRCPTaISuCp38qAxNuWPlHAVa0KCwLSCb/us4dFe
	 6vxZz/TGh0n9zfhee89kfOZxugMaUE54NYHv62LK0OAG0x/ftuQP7AxrpThLrLoL6K
	 0siITvJHdYTxCJHvHYqjMukIWXdZ3rbYfD5iwdn4LUzjo8Rh8jv4vqNk+RdTNv7lhP
	 wHFw+X1XA3xSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B98F525CE;
	Fri, 11 Dec 2026 07:03:29 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 11 Dec 2026 08:03:14 +0100
Subject: [PATCH v2 1/4] libceph: let a dispatcher tell whether its
 connection was closed since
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
Message-Id: <20261211-ceph-mdsmap-dispatch-stall-v2-1-34a0793914af@clyso.com>
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
In-Reply-To: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972606; l=3923;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=2sUGcdAoXJRdnQ6BYwIZatfyhqOzyuRa7LX1C74Ly90=;
 b=TeS3a7COCJqbMD5QwEfiyD437rnPfQRPCxDdXuTEKB6bba9dIYYksUBw3kCGDfKuBpnmiHmkK
 NzCdj+8ZBdyBy+/sO8TUVSkFfbHJ7hI5CnuJBWArd5IhANe0Ieg1Pk1
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The connection worker drops con->mutex before it hands a message to
ops->dispatch(), or a peer reset to ops->peer_reset().  A
ceph_con_close() (and ceph_con_open() to a new address) can run in
that window, and the callback cannot tell that the message it is
handling belongs to the session that close ended.

CephFS needs this once the MDS reconnect is no longer done from the
monitor dispatch: a reply or cap message from the old MDS daemon must
not be applied after the reconnect to the new one was built.

Count the closes in con->gen, under con->mutex, and record the count
in con->dispatch_gen when a message or reset is taken for dispatch.
ceph_con_dispatch_stale() compares the two.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/messenger.h | 19 +++++++++++++++++++
 net/ceph/messenger.c           |  2 ++
 net/ceph/messenger_v1.c        |  1 +
 net/ceph/messenger_v2.c        |  1 +
 4 files changed, 23 insertions(+)

diff --git a/include/linux/ceph/messenger.h b/include/linux/ceph/messenger.h
index 37ac7c21a922..52d96f5a6893 100644
--- a/include/linux/ceph/messenger.h
+++ b/include/linux/ceph/messenger.h
@@ -497,6 +497,15 @@ struct ceph_connection {
 
 	struct mutex mutex;
 
+	/*
+	 * Bumped by ceph_con_close() under #mutex.  #dispatch_gen is the
+	 * value it had when the message (or peer reset) being handed to
+	 * ops->dispatch (->peer_reset) was received: the connection worker
+	 * runs one at a time, so it's stable while that callback runs.
+	 */
+	u32 gen;
+	u32 dispatch_gen;
+
 	/* out queue */
 
 	/**
@@ -615,6 +624,16 @@ extern void ceph_con_open(struct ceph_connection *con,
 			  struct ceph_entity_addr *addr);
 extern bool ceph_con_opened(struct ceph_connection *con);
 extern void ceph_con_close(struct ceph_connection *con);
+
+/*
+ * Called from ops->dispatch or ops->peer_reset: true if the connection
+ * was closed (and perhaps reopened) after the message or reset was
+ * received, i.e. it is from the session that ceph_con_close() ended.
+ */
+static inline bool ceph_con_dispatch_stale(struct ceph_connection *con)
+{
+	return READ_ONCE(con->gen) != con->dispatch_gen;
+}
 extern void ceph_con_send(struct ceph_connection *con, struct ceph_msg *msg);
 
 extern void ceph_msg_revoke(struct ceph_msg *msg);
diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
index 71def09ff362..726bcfe1b137 100644
--- a/net/ceph/messenger.c
+++ b/net/ceph/messenger.c
@@ -611,6 +611,7 @@ void ceph_con_close(struct ceph_connection *con)
 	ceph_con_reset_protocol(con);
 	ceph_con_reset_session(con);
 	cancel_con(con);
+	WRITE_ONCE(con->gen, con->gen + 1);
 	mutex_unlock(&con->mutex);
 }
 EXPORT_SYMBOL(ceph_con_close);
@@ -1460,6 +1461,7 @@ void ceph_con_process_message(struct ceph_connection *con)
 		con->peer_name = msg->hdr.src;
 
 	con->in_seq++;
+	con->dispatch_gen = con->gen;
 	mutex_unlock(&con->mutex);
 
 	dout("===== %p %llu from %s%lld %d=%s len %d+%d+%d (%u %u %u) =====\n",
diff --git a/net/ceph/messenger_v1.c b/net/ceph/messenger_v1.c
index 97834245321f..64f1bd51134f 100644
--- a/net/ceph/messenger_v1.c
+++ b/net/ceph/messenger_v1.c
@@ -886,6 +886,7 @@ static int process_connect(struct ceph_connection *con)
 		prepare_read_connect(con);
 
 		/* Tell ceph about it. */
+		con->dispatch_gen = con->gen;
 		mutex_unlock(&con->mutex);
 		if (con->ops->peer_reset)
 			con->ops->peer_reset(con);
diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index 3e57db6e3e69..a2a6a46ad09f 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -2843,6 +2843,7 @@ static int process_session_reset(struct ceph_connection *con,
 		ceph_pr_addr(&con->peer_addr));
 	ceph_con_reset_session(con);
 
+	con->dispatch_gen = con->gen;
 	mutex_unlock(&con->mutex);
 	if (con->ops->peer_reset)
 		con->ops->peer_reset(con);

-- 
2.53.0


