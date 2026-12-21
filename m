Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839584;
	b=NQf33VM+i98dVPugYdSdN6gN9N79rX4XX0C37XYT1LaCa9nTaMQZoYnnCVhrpJFPJ00x
	 EETo8Y0aVxJan/MqSP/sLiyQfZj69nTunVPvPGwjnfTR16zyjpMhxRfp9eL7RNR8wOhu8
	 x2/oYAK4leJozaFVn0+nGqUz5UtTZhR6bCN2YpwQHqxQ97HzdjjUpv5xCYDw/KmhyMXHG
	 pU1PTHvvW/NrhbHB60HpCsRDPMkX5Ez5TxZPlXj9mjGUqEbT/jAxWRLCW7VQ+ZDmmQQj9
	 6fcsy5XFfPfmCcFFwb2WlGGM2AJRlpW51KfQJhaiEtKSKBxlpkpqVkzUg5EZJWP3GiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
	b=LMORwpvxD5Sl+DtteihdGzTq5+tXbHjLWS07Ww9svNUx4OFyhqzj4uJn0SZ8JzpVyZcS
	 I8DceTK+6iLfZAlQRZM2/17kEd7Lid+kGpitW2e64fUO19EA0DOZeLOVpKH2UNtfX2Y8p
	 /l98njpPeD/QO4vWCGBpTrDSudCv69bDj/t0SgoZ9BuK/XMaeDTKyQqC0Sn2sIswphy59
	 tXsrjO5QofCFIQwpGHlLCjEMfwBNKDwAMqEVYGoEcKlJ3bYZJ+amIdpcn+yflQOBkmRIu
	 FFh+CUjzO3K4ImBh4L3z4MrfCpRnVMw0um9B/TNq+fwyODiF4jBZ4e8CPsTgsr0VuUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A1xZLR8+;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5086073DDF
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5086073DDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A1xZLR8+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1814179f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839582; x=1798444382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
        b=A1xZLR8+ed9vzvDUnkKRfF+w3ih7SUShP7IvQTI9apaKsAHytOd0OaYPWTIc6kMFeS
         Hs4Z1drNctNYUJ8Xwa86F6R30JXKyhaqPkWO8z0kSkVit8yZZdU9mZZYGPSzv6hHpCY6
         5ouC/OF2WrroftHfoL8nCkYaiAtDkBFPeX6WZuVy/wFoGVL39/UhlHQ/zJbsfdUnwsg+
         699PU7rs9dn5CW73Aaw2ZOt5XyvD/QtsgiXJ4vejBB/IltsQrEwGsuxxCjVlVW+sQpH1
         0oKG7sKGgcxDluYy2y+KLaFh1EP8VdOy+pRSPnBagSBGmcyHzaJTrZzw8aZuJ6WLs7jy
         GZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839582; x=1798444382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
        b=lo0cvYYxK2GPB9cU1PPWfvz7pkAgopwppdQjSe2ZKGkgnHglCL+Y2CRStWEAqew5SF
         WzeE4WlMC0XSnEeRF0T/BN/qgX1k9Sodj2mMZGOf5v1+B3ln7mqxGYmfTCCIE5T+CYs0
         yGbWSGJ9ZCxS007IKAxXPEr3dtqQgkbk1O1kI8P7h+F5QpK7PtbkEe/yGM1dRA7MS7vR
         B0YrmV+NQi1caKBxUW8u4iwYT2jkvpNEa3W4sBtkETK+B8XkSN8gSIu9lezM6TrSW7x4
         4MIJA90brexFxIvrDjyjK8PpfgP70vQn459L9t1NNVOulISkO31KXa8IRL97+nN0JAxS
         hWTw==
X-Forwarded-Encrypted: i=1; AL+hErH90mcDZUeP5Q3s7osg7A71WM/L0ae9DFgfHfG+t/TcmALVkkXBVxnvGzZQybBzHcHsDSzjdvRidnKM@vger.kernel.org
X-Gm-Message-State: AB4q+uGOXHSVj+uIuhr+ZLO0DVRRSvo62Ym1+GdZgoaxl+vbHHtrWs/X
	yrW4xd7cvPiGtP2R0u3RvjYKUcJ81nBkosKKOosJe5zMDZPsVvgfgBldUOITDyMbjYcFY5PlCiG
	2ucggrkg=
X-Gm-Gg: AZFdTZdAxFZogtT8nLwTS/xefTKs9TwYwT3eNgoOAu6WoiIsTmghL3jJOTX0OMIedap
	uEKWvB+ozAOaohqDRR1P2O07L59gnFj9TrfIxNGlFEOfLZiOOuEcJJa4xqCqZEyLD7SbfPRfa9a
	Ff5yVU9EaFulbdLmWvOeB0LFkDB0w+ueWrzksooAmZC4c1IN35Lj7EWLB1l0609h921xSzakv9+
	t/EhRGIrV/loMnE518HtaXUM2FutA8/8yo3B+hz4uIjMkwcDca1Au0ixWgjlcSX/oZlceXhuCCa
	MytSuW5Yh7nimFrrFS+kK/PrQVtbzkN3idXDvsqZtt361drnqDGnJSrgQQia65YdQ/8U+kByFgV
	GLhKY6R3GSAlyn0pvMl7f+vaACiPcS0i7zcVR22vPK0UXiniGhcoW0Yu4ZQn1WfZhQMg1Plmopp
	AHbb6X7H6eikGIaqRkR6PY+gXA1PCYDOF/u8FwGw8QEXX2JCjGREuA94/2r8KCnBHLhZEnwWl8L
	ZXdRj/3EuVxNeL9WpPrccbGz3Wtzi5YTBsBrWYWu95b4194wES1AQr+uNmPx/oHl9eUMHzzZ9cR
	8N4O/GQs87871uix1Knr4cLdnQm7LBORIDjbk91hcSZL5wsRE7tVDBZrFY2nCc3ipmcyzkpy5CI
	U4Neogvm1p5LUHtcZgw57NjIxYa4XC0enW3kTEBX4uOsFphkSbQ==
X-Received: by 2002:a05:6000:4d1:b0:4ef:b417:8a8f with SMTP id ffacd0b85a97d-4efb4179cb1mr4318024f8f.56.1797839582614;
        Sun, 20 Dec 2026 23:53:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 52/64] ceph: don't wait for closing sessions when the client is fenced
Date: Mon, 21 Dec 2026 08:51:57 +0100
Message-ID: <20261221075220.308494-53-max.kellermann@ionos.com>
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
Content-Transfer-Encoding: 8bit

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.  Wake a waiter when
the client gets fenced, e.g. a failed mount.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- wake a waiter when the client gets fenced
---
 fs/ceph/mds_client.c | 8 ++++++--
 fs/ceph/snap.c       | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 021b5b39d2e1..03e4750e481e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7129,11 +7129,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..5e406da276d3 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -930,6 +930,8 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	 * fixed in the MDS side.
 	 */
 	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	/* see done_closing_sessions() */
+	wake_up_all(&mdsc->session_close_wq);
 	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
 	if (ret)
 		pr_err_client(cl, "failed to blocklist %s: %d\n",
-- 
2.53.0

