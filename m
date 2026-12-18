Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596762;
	b=yrA05DHCirokLaSKATklIqGm4eUWIXngNu9QSXGibGFbD12LQEZpcNX2ncrj+MujVEAx
	 cUmY5pYHYAY16doNdmIjVekauGhC6eqIQHDHn+6anc5jyKtIstOBOmj8fEtO6pLT5y/wO
	 EOTYoPVIPjVknOZjPv96Bmkfpy55KjQc4059fiS/ZmZkw50lndevM5No9Gpp7JQwMZPM8
	 4+AZ1nUhxX789chhbz680Fezhj34Gw2riUvIhno10FlAdsCBwA+tus2e+22ReSCXEWsKd
	 EfLj0hnhslbiYPN7k4RfQx5I642ojnM3nL7l1IpwADNN+7u/ia+sHV3lDVP3Q4luFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
	b=gdIVkkP/sqSy5B30rsqhDR5vOlvMl6pcxdhUibt5tXGzOSj0T2eFla+jkikmz/RrNASt
	 do/7XYYlH8YrsniaipUZ9tcRbxUYJHjnVa9X6unslG7i81FvUDJupN5WO1TRhBUU54Mdw
	 ao4wC5Isfu7sOsHptJzLwT/j0HoWvBBR5Z3zoZEctoxOxqPvDLcHewdWn0z4RDgpHBVka
	 0HHWnzC2g5zZUub8kkDYs5BkYqHQILaBl5L/mJqLp3YtU3VVRRagz3eRJZrUFMMtry1gh
	 s78PcWcoeH0HFBUAwUWBTgabKcbvni7kN9+LzTXKKPO1KckUyFeM1N2LqKol1Sc35tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Oh7Hgtam;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D4660A383D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D4660A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Oh7Hgtam
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so18776805e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596761; x=1798201561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
        b=Oh7HgtamO89Fui0glqtlLsTllz84bs3zI68FTWx4o0Urb4u5WDjQd3XMo0z67wAFBE
         Yn3N8FSjsy/XKlpaefzn1LzpwkssF9Ey8G2y4OO9oKokMA/L1sQg/S9TMz6eekCfrhlO
         GNRXBDMOTN5dOWmQzpUH7EFHJdLqVqovdd1UmwmkGu6Nh6hk3nOCNIChfVErUVX3Pgtc
         rBoDEGrgwUBJXTcenZETsi2xcqXT+B1eiXYrvDG+xjHVyrcvHIi3vSm6FE3cjOZ9q4C2
         DZBzrLAohCJgF100StoZm71sdXc/jEoTcbQtTD9VgunCc3reAW/mMHAAQvX1j5FlnT9A
         CKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596761; x=1798201561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
        b=gqHqhnQ1cD7tV5TX9/CbCCV0hZm81D9+nv5kubTs9XSj/cbeVq2JpW4Cr1jAz8nc7q
         z8Ap4O7LsLLQpsAr7Rdd274UPqYidkCxB7qeHd/Z1t77hPxNFish65nECrhU/s4ddbZY
         x8Pv9l24tp34ZJdy57CdC6LBgMj67Y7hgXboSqsA56EGDvfXTv1W83mB3HRe8EDzWkF1
         kOQQvGLRAyGD2EgFZKDMN0hItPxav2cHGWafJyoGdCVO15gLggAFqU9WTuh1ECCRfL+J
         p5cMxzuB+UKlbEh0Ud5dtqLP12nQy8qHzxbe59FVrx8TA9tGwYeV2qN0nXYZEP4sN4tp
         Shxw==
X-Forwarded-Encrypted: i=1; AL+hErHshU7nPxJk3jxz5nM0wK8TVdTomlzH7/sM3JnR95C0Uup9xCrcd64WNWnze8Pjb5xgHPUU4TgUH4Y7@vger.kernel.org
X-Gm-Message-State: AB4q+uEHYBv5lB3eAknU+MoZP/Af19ZBczJugp2DqKVcI8XaizhNA7w1
	z8kQSE50aXp/y+lVz76GgaRJ3iYktkLGJx5xtDW5b9/BrNKs6yCUYpmxeCF/djhs1Os=
X-Gm-Gg: AZFdTZcDiG9opBz2OwCVWI2znYFOHRSw/0qaeZM0l4peIZ4c47BLNPk1M3afL4fDJq9
	raS4qM/SxxiFlw31mjzgUGwlWkaW47rI4t1xz6vEYL2zKhcxE8NxhKkKtqwsSU0/CP3ZWj94+iS
	p+vaMXD1Awg/riSl+Sn9DvqNxfvlx13ShgMGTZ4vbg1j+VnrT/dWJwtZOcLIhiDCHR2xw9eOgLG
	USpkqWsqgZKmwIPmSr3qd3nDBdYgd1BOfUFqOKta+gYn8oWeSOOwtnMox/7+HOAy/3Yizh0pSzR
	y824MER3ZOB0As81BTNFIYLixRYAYz+WLNmXcdhp7rlarNDMirq9Bh+36ClyVrNNFfb3MKehk9Z
	S9s382AgTyAGvP74l5ucFwA94J1hfg94pBRq/hGKk4ZHl4AwPYB7faVkf/NB6xnugxCblRVx/P+
	UhE2xKJp7e7CFqvd/SII91cWZxUqchFQ5fbQF17A8l9Hzm+VWeLNxDOMYrVM63yIjrl3GH9bnLs
	GnUGvEv/Yu5fUBN0YYV1MPgrSxC7TKKk073WTK5h+Vbt9SHRcW+gWW4kCPTgPI7PmzVT4999FZW
	bLvkwegTb1MhkxpWNYY2pwe7C5hBbGclrRdyMikgWljfUvFjRLQs1vrmLjKTq0yVvVRgJGAvHq3
	UKEiCf5iMO8jmQUKtFBl1zV2lS6BLQvqdXWUwTwpi5d8/68pKk5M=
X-Received: by 2002:a05:600c:628d:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bd9e0dfc90mr91326545e9.35.1797596760974;
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 39/51] ceph: fail the requests of sessions that are torn down
Date: Fri, 18 Dec 2026 13:25:13 +0100
Message-ID: <20261218122526.3429257-40-max.kellermann@ionos.com>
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

When ceph_mdsc_close_sessions() stops waiting and tears down the
remaining sessions, it removes their caps but leaves their requests
alone.  Unlike after a CLOSE reply, nothing resends or fails them, and
with the connection closed, no reply arrives, so the callers wait
forever unless the request has a timeout.  Since commit a68e564adcaa
("ceph: blocklist the kclient when receiving corrupted snap trace"),
this also happens while the filesystem is in use.

Do what handle_session() does for a CLOSE reply: clean up the
session's requests, then wake and kick them, so they are resent or,
with the client fenced, fail with -EIO.  Wake the requests waiting
for an MDS map as well, like ceph_mdsc_force_umount() does, as they
have no session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 10088bfe64da..c49e5bec33a9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7149,12 +7149,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			cleanup_session_requests(mdsc, session);
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
-			ceph_put_mds_session(session);
 			mutex_lock(&mdsc->mutex);
+			/* like for a CLOSE reply */
+			__wake_requests(mdsc, &session->s_waiting);
+			kick_requests(mdsc, i);
+			ceph_put_mds_session(session);
 		}
 	}
+	/* these have no session */
+	__wake_requests(mdsc, &mdsc->waiting_for_map);
 	WARN_ON(!list_empty(&mdsc->cap_delay_list));
 	WARN_ON(!list_empty(&mdsc->cap_idle_delay_list));
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

