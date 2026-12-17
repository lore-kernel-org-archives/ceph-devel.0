Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526807;
	b=HiYG4TY/Wg52WYAO4HZ+lVkuk4bdT52y06FZHNwoUIUp9REVCAX+lfvXgLllZA78XNLS
	 KgdyCA1LyX50Ss9kKr4VFzvHRg/pj5JQ7QcLPkeYDH1+tsYrFCop3vLW5YuMEUu6aOZf+
	 19GTxXtKMycdDLq4++Px4Gg6L4vZSIzKjtL2OF4QzKdMS1EZg9CH5Uz5QNVKndGC83f16
	 DlOUWfhI5sneGwfwVqg728FsRaoo+pGqCtdwqDbm3C2yTaXuAyT1lKDWwy3b5gFGZLwK7
	 OKt2hDzLOsiOsa2ncmycb5G42F3mT4gjcf6JHR1p+PxZ/THmZMA+e4xWmuKVB13imvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
	b=IAVb2lR4thLEiKKGQNnIdoZW4IddJ1ZUwhIDBCmCogVCFeoSsDFJud0TT0o2TptvMB80
	 gG81hbykwjaHBdMHrDsrebBi2cRyIRfJzEmIbJVyEUVdh1KF6QKgsyfKZjDMab+vPmxIp
	 DyT5lANSi9RpQiTcQxcSQ2Ayh/Z7ZSL2d96qapewxgG1iFXUeQDAvAllz0ONr3Wk/61Tr
	 X1QB1aDCFqsraB7OUtOd0Prit8Or/MtpvOpbPQlyw68qiHDI7q67g8ae5N1zfctAwkKY+
	 woNomWd+vU2hKYKiXzCp8+KI1V70gwL1CX2kafMmj4yn1PAiz+j0fnSW7DjSn6I3D5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R+7pposs;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC73606A33B
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC73606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R+7pposs
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7431225e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526805; x=1798131605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=R+7ppossfgcToJcbPXdhY8NoDJRYbh2aDC+uTABoDPiIFyvrQBIb9bqiH5BAXyTzJx
         1Vge51+EW9+tHQ348gOKNcB3UwXvVroFHz1DVUM63tdruO+TU6jdHojhXb3lfn9hGwsx
         QedxgKMlFIFTHbJJRDnBK/FSO+q7bwJ93I00d98I2swoHCXzn+hHXyEOlOU0YMc4oH50
         3wIbe0i11fpvtfxG5BV+XjvmjRnHvPlEI4XJYva+/hz0ymUX53xUOOyhpTwcbRuiUtX9
         uwC2SJxTWApnL3oX30AEbaimqi5gvEU6n613q0smU52pMbUP69jWb9yyOKx6eFjIdkhY
         jQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526805; x=1798131605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=Kvq1XLRuP5di4NF9XFHNfqX48cRNG5Hd0BU4vXJNJ/FCYcO/1C57FGO+miN4XKBt3r
         LlDdGeVbjbFljMecZIimYutFWzj0ATzp9/AfWfTdf/XdBTKATidcODt/zZYcXQQzZmXf
         hVJLnKHi7Wtv/81GMUjNFh+Jm9DAJ8IWmGQX2vimmF3K4UpQCoJ30HG89HMJ1Q6MtoCD
         2ZZpJJLWP7Mj87QAK6uDAG3dv9lju99wbNROMVkTBAX40a5i84DQVjHICrsJPli13Vk5
         J5qjvupFBTEWiRnHTMvZI9f2K5qk0j2mODxXq1hTgOuIgQQhiI/KqNpVUsEWMHxn9Ycu
         dH+g==
X-Forwarded-Encrypted: i=1; AL+hErF7cAOwKcAx+Eu86X9Mnc87/QpB3huEZMTFF6X542SJVPD9P1Pv3Yb6qgEowmd/EVab5Xr4MU/ym2jA@vger.kernel.org
X-Gm-Message-State: AB4q+uHwm5TQvWM5FqIFKoUMs2HrME5l7xTN5S1oTz0RB65c7CTa+GJC
	k0wMNcW1CD9vSuCzNJ9o7ofxGmLWWjEQ57jc9NsYLmq6SBthcGqw58a5T2UZM4UbA/w=
X-Gm-Gg: AZFdTZfQgtYcZ09RdiARY+9GGv2OJ9qWK6SJ/7Syg8q+ledTVT5gFg6agPksSm2T58i
	LWz4mwVpCiRo1Tqay4pBOCvO9r0amgfEy3tmsduBqVK/dEJR1E67zI5t3VX0k54Ie/tDjO/IpFM
	rO/TYnJ8v3CsRCkgDeTtC9sMfUaEoh33DrEwPHBncqCJ6unkxJctTA+aLdcVWwbUpZkvKQcRHHr
	TVNiHUBG9Wwpud4EoiIYb5HTVIJhSdKi2xE9+eqcF7zC+EbqV0lJG0/vEOOOuVLb1XqUDdSNlkO
	i1c/tlHhm/gYnZDnyV/+fRbQkau1LQZRzvjG06HwOYEKXRAsS24hXqdAhUZr80vKKWPG4nBM40k
	nRp1wsjLC9p0oF3rWfqKhLpF3QS6FKgsa7VA8JZ16LCeR1fc/hR2BOL8TKFalh8nIi0xW/gV9SI
	mkQc85IgeymCemxyHKe9vHWqm9Ti67UdXAwZc80P/bah6L0JgRUZ00rKXxyWHYHOu4tdU28xqZS
	VbMd8irlz2O23NhCh8VN6AvwsuKCciTeXU65rAl3STvMq02W/bfWQE1U/g2/+hNGFBHRzB/HPSr
	rySJVbTzK7NQuUH0rnFquspO5TUpHrbiZaZm80V9L4DSXUl9daARIRuAd4/JwXODQ9Fbr2miz5J
	dQ32JXM48oeuqXQNrNowD0V5U4vrO/3ULZoAlTG4JuOep+C3Gvl4=
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr40290685e9.15.1797526804517;
        Thu, 17 Dec 2026 09:00:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 02/43] ceph: don't unregister a closed session twice
Date: Thu, 17 Dec 2026 17:59:14 +0100
Message-ID: <20261217165956.2732454-3-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e704151c675..63cfdc9a9846 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

