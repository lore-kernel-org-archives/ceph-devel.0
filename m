Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526831;
	b=USlw/gnF+EH3DKcnzTjVWthWnsw3jYm9x2WySFutQ3k33wEZIe5e5P5jhLOixWEyJPmw
	 HXRCSXv8GwS/Lf+uMvfzoet4XiCfs43QXyAFyxdGPZprUUjfPU9EXXC9rLUHCKLmMirst
	 8GkTCKhr6xc08phvegjpwLpymnEkk4JhWpf5KyNLulnLkHmBv4wT5kMWz6QuLKz98qQVb
	 Omx4aPOdPHqurR571nR7/vB03vooJiEnDvw9wVUgKl1q5MHoqqqT9w0cTadBpP+8unx/w
	 CBTQw4jvrKAHpBdBtGlWY8Q0jOHH4rkQ4b58Kj+Ko0BiRL6YKq6t8HBmIaBu/Q4Xz1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
	b=LmEQ6AAVFjVvebxeHnjOz5O4KZ52ONouS7V6Ju1HBLjKlv0jg6dr9T2+SkCkgvF75En7
	 gjfPDCgApZIb8Kuczs8YbwJTpRkLiFbe+WXDEDtyhVi5BsV+vcK1vNcyFGi6P/bwA0JdD
	 WDstjZN7S6HaMolvjoMTx54Zu8Y8w37+TVacVd7cswVrgGl/EVpvRgBqivr7FBgXsO0HN
	 o/ktAd0iswntEvDKF3UyjIwNqvhd4PWRktT9RL+IzkkwokOubFJvH4ELyGg9IS6dodoHN
	 /XkdMqrTZCzPXmeIULFwTH0hCDrmZDkw7x/nE63vdnoVbEzrgCy6XBoc0REg8rA+JoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ifsiW2mU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2508C606A68F
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2508C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ifsiW2mU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso9627755e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
        b=ifsiW2mUVfQjqS7LiFs4SuwuduMpzsZ6WOmOYlauBkwSCRG2q1DFYz8Akqs6JvR8MQ
         w3rAKVsEil9RWI0KEQfi5eoyX3td6u22jUoCzMRCPNzc0grigbohj7oRlMZtPXmFWkmQ
         nISZLfVpT1ZCwWUiEHONsG9hIHBdT6Rn6QxwtxBg4iRONE2Huysl+oZomBt9bu7JrPZk
         qSwGg4s/72vJxkdq2ykkBOpVkEFBADsA0ymaIHUnTqD4zdphhD9Tm2KHsOIFrr40tJyb
         rPceiSCYyl84UxhBR+UYMNpGTK0LPGdybNBtSaqNRlJ/BPz7LR7ZfWTkVcwcDuyzTlu/
         FwjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
        b=qFNULEiHqRDVubdRPcBWDT6FthNoxC7YAwqLBJNCteYd0Zvas6AhC2N9NZ5FtMSjrZ
         mENAz0q1N3Wdec8gI0I+m0tVtaZq3qNU5KdL2p+ptu64s73Fj5u3nN9q/Cjx5v6Rmj68
         YJrw3Y2WtrYLXXvGL/faXtve6X891WZjKZm6ozumtoPqAm1SB3QOmuMhDTNPQQKdBchM
         bhZ+QKYYaK1tpnG4hS1s5+TFOUnzyTP/U7Hsg0CqZb71BpufAecLT121Si6DP053PVIH
         ZWmQoLdbaD46RVRx5aixzxb2MwSGThz9NT/1rd/4DO4fKtQJPWDBSxudORd5GB+MfHTu
         5JVA==
X-Forwarded-Encrypted: i=1; AL+hErElWULhb+nK+rxKnGBcV+SLfQTwOFg2IjN3NoEqWDIh8q89WC+6yZEr2VPtUR5XOKZpgWkBqX+wSfQo@vger.kernel.org
X-Gm-Message-State: AB4q+uF4VIulqL2kLIFMSt24yBYUzdKqy/Ekw3ukBU92ii5ac3SfVwTl
	+xQ+UhwsH2qFNFV7isfnhVl7XbchEQ5L+7svWwISxViH3B79AxmXqEtOTroQsO/iQCE=
X-Gm-Gg: AZFdTZewn9EFabNLN4BODA7l9jqVDzWLdgWQ/ckWzuoYBbJ7KGRYiH/fLlyk1smnNJ9
	2g6qJQCI5jpUfYPgstBzQso04ev74uLK2Zt8BvGYAJg8umFOQXqJ4AL7PLDxchNYjzQShppe1rt
	JwQI1EbcV9qskGc+XGQyOxSz8iZYZ7y+zv8FEXECZgPHsmUDFp3g2cDS8Or4Mrx948V7TgYgOgI
	n1EUII8ubLgRV9ouAlPY0by74P4LcubVnWeu4GnSMAVIPwXGS375ILIWWNq9X9xs3HbvBe4efg3
	YXL65wwepSbpyHzH7JFwHlJej2NbuoYayONrJjFWotlI0iSkUIkW9g22tbcpQvMRZe7NEnZowbI
	rVvdqsuCy9G0tXRH7BsWxkhJw4/Gw2NR5/+xZZUilqJBWEJWtu+i7+xffrjJCAxcgIIXP/h/x43
	7vmf8AfJTXdLrd2FB21lwNw6GntoytoHCxKnrYsnUw4KF2P6OJSq0UsSpw/oKQvZovbTKpUYPEL
	kRmrvDGezqYN9QQovMut2igFU9Lj3FLOwLmeg2+B+TSXmEDiv/HJPEgPNOG1DmA4Vblzd69sun1
	grwgwNKa4xVbAH3LumtNZzpDH7D/tVo7BQcepfLPAcvnOje6i68AQo6PO4zwGPmRi4h5Zpyy7e4
	+e8ifbdpMDeVXms/pGQ4hTTp6vfzzG6kypbMLSJWlMYJ8oRLHuegTmFcxNsSiHecC2OVFIJjS
X-Received: by 2002:a05:600c:4193:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd98febcedmr56995845e9.6.1797526829577;
        Thu, 17 Dec 2026 09:00:29 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 31/43] ceph: fail the requests of sessions that are torn down
Date: Thu, 17 Dec 2026 17:59:43 +0100
Message-ID: <20261217165956.2732454-32-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index c9b368f3e3a2..84dc0bc8d6f4 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7126,12 +7126,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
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

