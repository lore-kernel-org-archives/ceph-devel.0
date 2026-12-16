Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441163;
	b=uXEDMN9spuUfak5SDflz6ZuQAfQJUqg2tdX0b6H3v0HTBI78wQXt66eWdx8vXYO3Wfyv
	 GpbEPG4C51Vv4BsRG1Mm3A6zFcSPIDY64j9KF1dz8p/b+TvC/rwJTCokNbz8t30BHkTSs
	 JbWvCwUil4fFJ0tYcTgLiuFLHOM3vU2FB9vDWbTaKHoJiEKn/bse+Te9Tb5UrOovTYI7t
	 Y4o8DgjHH9rlxNfLd4PHO0yNHAhBHu/RZrSSAN39fDNARcwlWpw0zxtdGi60gw6UxqgjP
	 bwrzHrmmVpOtnaP5K8/4H74T6/AIv10P9f+96zIMGvq00iKF14iZWYeLj/iow7pm9Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
	b=bPi79nLCgh9+fjIBfyOtOk/zo/SXRxIXO/MJaZsG1qruHAwIxSTkdaOlTvPU8KWHJuNA
	 Ph+PQoeTz3jlEM3H63l6qtoHE06PtFQAAFFXevY5w7r9Dv6LP2TNKv5SW2kolW8tkJ6+M
	 BkpKxgPQRGKX/d6CVIk6oyrr0bwbK/R1dmYv0fD1Yw+a02u2GPRFllj7n5PiF3kVZKCKi
	 gyH2VZt0L7QdgT1Sn8K9lrDnRWUEht18d5OnLO3RxmnOMkFhDVOnelNZOvTo6ZXzbRxAa
	 olJWtKKJO0UnT8hAgt8np0qFx8+mqzH5b/YeHHDdvGwntRaQeZxZ3B8eGhAXaZy9mog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hPTfC1wq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868B5606A68B
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868B5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hPTfC1wq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16680055e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441161; x=1798045961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
        b=hPTfC1wqmGNwCS7LopXb4j7mp7kEG+5enuWSF9ZdruyVgSb3qXpoS4cMnRZb3/Plsu
         QkmxXR2EV1Y2vbRcEx0CcwaDtjd8qo14eh2rWyIdf11R8Cr9TcS67OUbeaKPetOrL4B+
         qG2VQsXYOoXSDYRHGzOlyfvTu9tjN39Map+5CIo5pwalUkbYQm0CbnQR02ZyJhqez7ut
         C0LyI4bE9Ddef3x7vwG8laFCd1clByy1CbRbG7TfqdSqrrRv1AeyOTejU/cCr36Qsraa
         50B0Z17/IrIr5BMW1D0a6pMZXu6x8gqwiEmbxVvodAutzLTqYNBYFu+0qw1reZam1d3m
         w52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441161; x=1798045961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
        b=Br5CDIVE9XI2RM/nkjTVZRp9ZfIruE418dLUHsuy6E4PGabYl3fU4JMOpaP59vvGWw
         n+zY6o6rMYt4oOTlIvYr/ga6jUxu/qgqmhVus0YgMELunVC+aikiP35DQBBC9PmhWyQC
         cEaEexi2G8nGzA/smjm9wDh3PW0reS2pSjFg4TST5ihvaWJt1nG++CWqjNi0hyKnUVov
         AIaZU3ChVq4jSD3i+i0qNd4Zz+XbZ9NKkhcsfyeEMjwRZMZDyNRhQbul4E5TMBpAL42D
         vboY0qBNQ+O8HL5WZIX2+JnDTCpPNF5yMpVHsscmWqpY4ZZXwPLIf+cyP8lk2zQ5SbGy
         LA3w==
X-Forwarded-Encrypted: i=1; AL+hErE6AmoSFgqN3AZCCLUI16VIybkeCyi+mUIRLcxrBqs4xxQXv2tLb/zHiWPQSs/Zsgy6/SDAdlzKQC9w@vger.kernel.org
X-Gm-Message-State: AB4q+uF053B28k4GkFxeDNDW82acmWQeDZYpsQMPSN+3XVFB/3b6ZgAP
	kJ6I4sBc+MQQ3AuXvtej1ZGpmCkm9/DAaKJHfoS501ULPQpEPV/ISv65jtLOHP6vitOAA4V/mRa
	FfzvbzkQ=
X-Gm-Gg: AZFdTZfZMrFymyiYP2vb/I9JXq8hOQg8jum/ghzY5fbWqagYFP9zhFgta67N9CVJcB0
	zes3Bz5bsQucRTXQd64kTt20dj/RfpN0e61W5IyF5vXtV1zHVgsu7It4Xj3ZBAMuEvOlxWPMnnR
	/U7AqmPf5A2pQZ8rGTv165CN4C9iS6P2v08N+5nlJEv1dZA/iidYT8Zjtf5B5CtNrbtCaoUuGOE
	z7EF/PQ+D6ad9fRreaOBKsqckzJBVHZ5f+TngPF+6GaW0Qv6F66WuIGmifX/RRZeo34MjHl/1BY
	/93RDwOqGmTVhHAX6gK8SDZE/34zzRewXE6sVzy4Si37zgrzKle3fyAbouUK3JPTumHjpYDwKcv
	NE1k7Yj/b7EKE6BvwrHO59Py3/KduYOtLeQ/dw97WCP61HD4C+JKNGolpYnx3hConHX6Rpv9opC
	5bTPoq4DU0nbJOZP2LyDsiSRy7AM+NOeQYKeG9JZA+VyXVJsUUY2hzeu15igOmdIsPjtdHqDVkT
	PeoHsdm8IM0GHlnkRLYeTaQX2P9aciBVMHmSjPvBqr1i9oV85od6gQGuQtXBwAD7upOOYXo2cKE
	LA8V4YdMHxqB9XOz7SlMChHAsPHp7lqSdnmKL1MYO3n7n6tJ7kslEufEHAvUhsup0nxa1VRcNAG
	+Lg0cgNG3eE8EKggzLsaUYRUiFOo5m9AWeiMDo1Xg9eBk592xSQ==
X-Received: by 2002:a05:600d:2:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bd936d124emr49108135e9.27.1797441160875;
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 08/16] ceph: don't wait for closing sessions when the client is fenced
Date: Wed, 16 Dec 2026 18:12:16 +0100
Message-ID: <20261216171224.1546604-9-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 16e30179505d..12f7711b0e9c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6936,11 +6936,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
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
-- 
2.53.0

