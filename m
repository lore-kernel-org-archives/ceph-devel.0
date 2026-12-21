Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839575;
	b=FjXQvhfDoBKhjvvJtWq2+Du3EJ1YwiU/zvqYoi3eYFRM0V6r29RPws2Ro/uHwLoTzILr
	 sB8PohHuBuLv5UVOvgqMKWmuYiJND0DCrGGpFivTYkMo8URvKmLEhDVauc0/sypsdyBDD
	 0USWG3ROhA0hZ8CJyoQBukOQKbRHlk/ui/21MzqKYaJrsOBuArh4oSbK6dgJrx8+i+qLQ
	 zQSoLlJ2++wrkOLLNu245LzvM2JyqRnBlQAfKvTcM4NT8e+UxfXtwJigh/kMyIhX+eGcs
	 jJrMqMkGtFNXHmV79hRX/r/N22Pz14ZXbbOan5LkxQGmFjloEvdnsNlye8UqiX5dXRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w22BQhrvEBFqOWo8hSWpS7S3e/NXemKyVwSRo2mA1l8=;
	b=STFDwghNNNZ9w2Dw4Z4MPG7qtZRtOhqx7OmiOKCDQBy16o8SE09sPm1JZcvy/Gi5FXex
	 hrOdcMPwgypgC32B2gypfsWV9QjMBnoEWj6lbZkAYRdd2vWU+MJeB9muXwLrrKwEkfOP2
	 RqvPi16Rh8ePNkBOkLcoZkBgj+NH9rn1ABDPDOhzL4ARgB9ahu5hP7/WzZrNZvYvvrl+V
	 eU+MsBacCLaehiAxjaujyDsGhKmgiHgpluUbGLV5B7ywAfWyPjDUNtO+1q9tJgB4ctpSI
	 TNcRV41zZTUHW+RQ+OFIH8J4VdcIGsAR3OfNwes4qZR+UWkeAq4uCsC5HTAzzH6B6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=P8hpxZcg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC41560710C2
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC41560710C2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=P8hpxZcg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1174442f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839573; x=1798444373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w22BQhrvEBFqOWo8hSWpS7S3e/NXemKyVwSRo2mA1l8=;
        b=P8hpxZcgESzDvCB0FjuAgxApgYo7ieesGkAEmMd9UUDoQOG9HeEAbQi+TgQZ8RRf3A
         IJD+FFvvmE7b9xwjD2tVKlFXp/+1NQafXNcwrCHaS1L9L2y3sUoEjmZW1Ena/GSRuLjS
         LthlHSMoc4gvKpBQK7r2j8vT23WQ20OY6FYhbAKqc1sx3q8KpPEM3awb5K0HvV4o79XJ
         yZq2ADWyPU1UVWJEses10YuLBsEbo/ShbrebU7xrsFvWqIzoKTk4gULQlaavXYYBGP+W
         /624L+kfB1OUhKJtNXrrIeJbTF4atgQIq4vWrGVADeELQSde6hka4gFdsh72CJQdjq9k
         1cuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839573; x=1798444373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w22BQhrvEBFqOWo8hSWpS7S3e/NXemKyVwSRo2mA1l8=;
        b=qicvzR+IgskWY2gKaQe4ztmFpYhlV8ELc7zS2XkxjvUS174g96BYiLCKDwj4aMDiJy
         OL+O35BLd8U/KbjGZblwQE3ZOo6lUCEsa7zr7PLbGOl5gwtxYg8x+JHK+fYTyguzUOXj
         SJDt3pnD5/jDbuj295/UKP5wnMkZ7LpoImnRqIjxNFw6aEhptbFl2Gx/B8M2UwpnGsHT
         cbcK4xjQQ11cOOGzE2PB6+0c9JpMYbQeFYVOHxpg17+756RqHtslNjoxuMQIW0ZgRquD
         QbsROvH/prWf7iYS6i6DBOOwyBukSRowgeZWItoS+lQEfC+W8L1ODXWn/7MuJofuoB4t
         gluQ==
X-Forwarded-Encrypted: i=1; AL+hErFtiHW3W78K7gEuQrTy1LVZQon7MmUcFbA7UAX/8X82j+UlC68ojQndFFwfYF9DknWam7UsJBzb91LI@vger.kernel.org
X-Gm-Message-State: AB4q+uEOVLIQiOHowZRK6jANp+/T3Ca4/5CR5Op1QoDFqg2DBdm3gQKt
	wK1w+kOBGeQIxz2KPP2WiFHh3FeutD5HNUUwHTGJpwl77fBsJNIZCut7U+rjwME7Nk4=
X-Gm-Gg: AZFdTZc47aNwwkzNkTdfWBXGsdjObkXNP6fmwsLgaNgxkjsfJQDpGbB+UQq81+ioxRZ
	xt/p3QGVDaiAMTuwdiK0zSjMGnrgzFE9kFL5BbewwVyvDGUAtes1gENxzLyG6kGOuiILnuIMAq9
	I3eJB/t7Nc0y7R7k93NpMkHjYOgBALNg9B4ibiIUBegDZM3H5NmIGX/9Lap2vNW0DJFcgA80Jjg
	wMJOMWEQhckW8J9PBXYOyHeRung0WvW86sqMC0r4VMZayWfGK5jd7nKg8Qwtx3XMYawfnivQkW7
	tPmcS0eX5jh/xCNfCoudVTMUO9bVaujPVXqNBXds4cJI7KbFHUZOVmk/+z//WjS5oURQT/Ggxce
	HmCW4pZHmNcIJTdLp9BC96Hn4WxKPwgJH53HTun3+XdclNVrVnaNaW1JN17nC1POWvVwSMI+9gF
	bMwOIDlqLzyCx+m/LKVDNI+tbg4MW38MqMO75BrNcZ4pK44f7/5XeTUxp9RIIc+SvzxDXlwnX8j
	mCHE0HwXqtSWsVRvDPEGBwXB/2FApVs3zGWkXDiPS2uGCdkowIlBcTVXmrGLUSMzx3JDmzWkJsK
	lbTBTPPDqYOcmgdgWU96UuhpTWvhjpOlyHM3SESdb3GntRzVdiRflBsITRbYW9gUYiItKzGMrMc
	jYcsq4VrWcPlrOZj1Zx2foiIrJDIN59LnYzFWhJuYJM2cxJ4kmA==
X-Received: by 2002:a5d:5847:0:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4ef98362b13mr6865326f8f.35.1797839573329;
        Sun, 20 Dec 2026 23:52:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 39/64] ceph: assert s_mutex in ceph_iterate_session_caps()
Date: Mon, 21 Dec 2026 08:51:44 +0100
Message-ID: <20261221075220.308494-40-max.kellermann@ionos.com>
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

The iteration keeps its position in s_cap_iterator, a single slot per
session, so only one may run at a time, and its callers must hold
s_mutex.  Let lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 6e770602e889..a9e712ad8292 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2018,6 +2018,8 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	struct ceph_cap *old_cap = NULL;
 	int ret;
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(cl, "%p mds%d\n", session, session->s_mds);
 	spin_lock(&session->s_cap_lock);
 	p = session->s_caps.next;
-- 
2.53.0

