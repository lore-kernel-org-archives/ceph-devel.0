Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596764;
	b=qYwYAuM3Xs5HiRaRr8VrvG0MfnuzrQp2ImI8iIBeIeoleAlOEtiUSi6yh661g/byoyVf
	 DFcyuVXPW2T2W+Fl8YrwQCdpFnM7Lv/SYLe89AQFJe424J5XUr3Elv5usa8e6F5j6wpI6
	 psqNMs8cjtIBtqU8zdgUXTwvBqXegHYvY98jiAFd/xE4ZeCgJmfLypjH4joQuAuHuq4Aq
	 C/fQ6awDFfwsTFZjH8dz5Sdl9Yp76w0egrpuMI3N4P5up6N1R0m1r8m4FPhfYXyegH1Yi
	 SIyz9FQof8XCgmzF8RPDCeYcGZ/siFCMbw5iJuWxF0NSXuTKbLTcxvhJM8IW1DJiMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
	b=vmeS/kM+cTpup5nziVtKLuXRpOmwqWtjLtNYNYMQ2eIG09b7eILmovKYaU4py444G6/l
	 8b8tAxO2mmxYpU+JPkKOXfJVFWX6K4ghAV7YlyLAIeAve3e7BPNHeAEs92OMA9Y3/m8EA
	 HCho18rRvULlQoKwhW78e+BeNFJDVnKP8mGBcEneapBLKO/5qx1XK98FAOmIJjNkXjtuf
	 bQir13HT4GHORSH5/9KUahMdcomMdN4ez0y1RnSV6mThEH4FVulU3oYVxGwiz0E0HNHKG
	 G0iy+ijD7jFKr9o7Ge+HyLKt7M+TBwiLlvSIc7RWrjLkAZk9zqlvdEArLRID6TlvkDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MP+kvXZS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862856071A80
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862856071A80
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MP+kvXZS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso916354f8f.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596763; x=1798201563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
        b=MP+kvXZS9OJxkg6hrVd9DHW1IZY5L2FBzLetXnQPGoLUhgBDHo8w5YXEHUx4XbqtBB
         VmR8OUCN0mlCO8utJlABbEcNV9lluchhCGwV3PL8OIEfosq1hno7i925D22adZ2pdKbZ
         Zml1THFMzBgCX33Wk1UnNt+MzZufq6jLXUbydw+er24NcKQZoVswEG1s2UDGsRrMLjcY
         7VMqFSdWXsAOMnbbjpwpnVie4ZukttL/fm39P9r3CueEZVyONvbVtvO2dZ3ZaFzy6DAW
         Azfhf2To+RXvdXRHme98m2VLiezCm8Z4bTPsXGtqdgLWatT1xJkKs0Or53OoIWv75Xur
         Lqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596763; x=1798201563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
        b=PpObEfYv5fBQRobvUc2FLta8CXvPuopnc+j2o0a5dA3GOsRZiQ4dz7Dn0da3gE2DVX
         SIBLu0mWL3CvrSAP3vhQkHMlyEnd1SqI1GvM9rdyhiVZjfZEjr8aRbjYKcrrIYbyEjpS
         lmkJniz9Dr4JQDSQqde+XUMfISAwAc+nQt4q6XyOA+9ZQrUKjl+TiZIwOq8k0FiimS91
         DvOz2sEfrg6VtXxssZ5JLktL8+6xyrnt8xDjsUwbiCNS16toQDoSeEDubVIK0wHfJDeY
         RyToa7WrzWtdmj3TFbBVw1xCBlRATVLOKXwZtCEKaib90NPj+n6CrU3rYbP8vPwLAmUu
         dpDA==
X-Forwarded-Encrypted: i=1; AL+hErEpIhbq1U68B+MgCDpVqFmyADztwmjMsHLavmAXLKV1vt+L2xjJJe/E4f1dSDXGdcULmpv4QI5SWRgH@vger.kernel.org
X-Gm-Message-State: AB4q+uEiVMvUtA6Y9dECBq5h1AID4ZVjLOmkbW9rnFwLnQvqKZrHNjWs
	knCE91kXNnbZdR2bKW34iR3c7STCyHL4QE04ftqvvmmFvDldK8qkHKwjLTpLYFoL4jc=
X-Gm-Gg: AZFdTZcXtDSBIKideRVdikR8hZkL9Itxd2iURwAF2hklk2mSTvVpGieICw/ufvHSE2c
	l+yP8hORkh+KguoD1EKSm/b8JuqiT6piK595d8t0g4WmHa06pub6d2RGGhv38M03zRHHHJOiEsE
	BvU4WI7xKzTP6uBtgcsWuskVNulGiBWu7pxV9pUer+a3cxwB43ja7zFSmv8zpKAQmSpVbxr5Aye
	wB94pXQFyJKP0wJg8pePTawg7w1uD2+WvZimE/UFCy8+hc/rOiitksTteoesr4iNNlqN/8pb9Nd
	dEDJGG+lzwXfhcs8Pb6OlRmEAHcIe62T7ySlDrcumEN6c3MKTmQAbjrKpZq7WIaDfqNFTmUV/Dy
	v1b7oJwelLhhX/TJNHu4cFp6a/C8bq0KzMShW61XGwUnkyex+iS/qhroZCl/JdKRVdsshACgvPl
	Gubq29GKIEpXRAOYxEWPk63O7Z8OunXmYDTM00vK6dYcMj3246kADIWao0RiiSeh6uCkplyvb3D
	D2fi+eN+eYBplble3QQW3MPUNxt+kGSkWiBslv1p3lsEm1hdnppVCf8u4TEyCefZXsFbjqt2Rmr
	y7IQPVNPHRHH+ut8QPJ9gv0OgYwfLL4XuQsIt0zPNaRWgQdtrmlddwDUjtafCiQDzIO03S2V/6q
	/9MXa935eCFNoLyVsOxNo5m1IUUdPu/SOkTvE/e2AC/wf3kssZfA=
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr32704225e9.9.1797596762958;
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 42/51] ceph: don't reconnect sessions when the client is fenced
Date: Fri, 18 Dec 2026 13:25:16 +0100
Message-ID: <20261218122526.3429257-43-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

check_new_map() reconnects the sessions of restarting MDS ranks even
if the client is fenced (CEPH_MOUNT_FENCE_IO): it has been blocklisted,
and ceph_mdsc_close_sessions() is tearing the sessions down.

Don't start a reconnect if the client is fenced, and abort it if the
client got fenced before the connection is reopened.  If that happens
afterwards, the teardown closes the connection when it unregisters the
session.

The same applies after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN and leaves registered
sessions in CLOSING.  Check for both states, also in mds_peer_reset().

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- also after a forced unmount, and in mds_peer_reset()
---
 fs/ceph/mds_client.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 88fef3436ab3..3113b5409e56 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5498,10 +5498,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5542,7 +5543,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
@@ -7471,7 +7473,7 @@ static void mds_peer_reset(struct ceph_connection *con)
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
+	if (ceph_sessions_torn_down(mdsc->fsc) ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
 		return;
 
-- 
2.53.0

