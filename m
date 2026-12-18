Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596749;
	b=xcUZ51Gy1oLryeIHW91mZyvTPr6pMSF4RTMqP0KSGFj6AKCfX2cPKfUoLYXyvlo/FXgp
	 lj+/8O8p3XgtoxxSICub03Xoj/U4YLMwNDSd8b8fGszUzpJSiGTlIsF9QHH/o8433SXDO
	 JHCoWRZ7r1PLvzCkiUgo9Z4d0ibJOKFiSuJRJx3+E3IppwFQ3fU42UieloOfV/HT2dNna
	 xlYXl1+DzzshEnGV0btztETUQYbi/pH2IakEm8zMgxRDrcvvSBZ5v3Q9N7iaC+2zNkltm
	 BBSQ8xrIhzWjF17S6lhn/YKZ3gJmLunI674oVdgZX4qOvdCMnjNZqBcd9NmlEdejUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
	b=Kl6kU2HmnAePsre115W6UYI6nnbhenGEFzuLb6ZxoKqbDOMEyu5mZYOnlSEGAd/tpTuy
	 HcLiIyHy9zhz4XWRXr8FvFY2lhsqTf2f9AYKaCqTVsgLAuOh5uiNeLBAns5mc+UTQUdNS
	 OQnoCZ1rHPj2ZS+SVUI7ZRy0M4tldAqp5G//MTtSUxz4FK/kf0NnBE4taw3K1/t6m5exQ
	 AqOBAZ+8lEACiNc86uxUCSqWSph9G9QQflKPAWfouiWSKm5WC4SPbPBh+uJH6BLos3/JN
	 ZOF11IHuS722vhnSAZukcZ+R7exZRuAzKWTmbD3l8CerztAP551zshPBd7Sbyo2nxvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cG18O2Oy;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021C0606B8A0
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021C0606B8A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cG18O2Oy
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14941095e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596747; x=1798201547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
        b=cG18O2Oy3gC5kZw1d2QnCnPSqzdi3aHdxD7t9GjUkNl+49+34EFv6ESUfjS6o3d7vU
         M4p2YK1+dpVm68ogBRh5/TLzqMhYk4ZehrJ8gitxbubBiuU1R/UCDNHWkxOviTdZs51B
         V1cnTlLIiFvtrEPW61B0LWFBEj+WYlPPDt71FkztoWp0+jNF8hpsRXHn3oSzByCLKMqR
         1wuyxSLnaLXlYdVeUEOu2wSfMobQ63OL24MWJ6VeEQwvJguR7fAMnte2ytZpjqjPsqIY
         iuTAfH2Tz8db/Xe3w2A+Y06OcdDyDd1sKpYHgmoVA//1FM0jfgylqUfimgMeuGDWHxxg
         ZNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596747; x=1798201547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
        b=bmZzo01PW+FeaRQgAVBqwoZMe9qfGrGfAvMicxS9gi8OxxjbpTg2P2EEwHP0fSNAOP
         2dypgzNg8EdENiaLbONNID+2GCsg/CUEDtlV4q4QtXzbHS4Y2P773qMkujD10mDuA5oQ
         mTCIHU7vG6eo+znM6b/X/OV/chga1ga/KGTdRrZHOdt9upKipUweaW766I3cZ2z8Trgh
         9BE4lwnJo+1jkXQdL38zddxf7+vEGF3x1SBOkZlj6s7YyZQ3rxA958Mo38WqInQmd9IK
         eExwRwNZUUtBc8pGYqHx9RKFWaCQk51T5ouI2Blv7KXRw30PEgibd+0eAXjkRlxhKMBx
         qZkQ==
X-Forwarded-Encrypted: i=1; AL+hErE94vSDYuKk3Xb214oRg2tu+BqF+PHC39UUdlIKbLleh65u83J1DawrDStrfjWXjmHtBucqDrHzZlpt@vger.kernel.org
X-Gm-Message-State: AB4q+uHspXNjdOOH0TKgYe3SJYGusm0Kb87dSshcMa78hdTbPRQK37y1
	pRU9K8cL8DhoCFNqYDff+OlmLgcnTl+AWXq6kuY2CZWIRj7LySQEvh7d4qfWe/ODE9yI4qe8Nka
	86rBi3Kc=
X-Gm-Gg: AZFdTZewujkLoZBI3v4xVYzahmypoTEg5nSRBeWEJvMn3U289Vwq2Z6YzSGDQn9bqO8
	6GrDogdn2NVV8MsQQKrdsmb5roWrgTKM1csAfYsbG4VPtw3v8/wDEwAW/fpD7wDK/gI964ehI6r
	6ecrE7pAdVWMVYIPinUqLJc6ZJC3deerx/TX27rE/Vir/7IgymsD2A1NWPpadsEYDNP7CubrXwE
	Yiw8QJYZgyRpXcCjaieEk3dB9zfYDqCOL7vuJJnbxL1peE2lXtx/Y3GiDXXYzbpZV6i9gLqlCb0
	HfaHILuipij5PFcPiiTX+ZUoIf/EV5UVo4JHK19qCVyQ251Y7oiu0OdwwUVQUiRbsNJ8KsN7nWi
	/rGPN9pD91SYzU+Ud5u2WUY8BNJ8XC0L++62n/9qF+ePp1M3s8MoKnEpGIsBz/8NkyPtBVJIhLy
	+crrMn12iO8s77GnC0wLIlx27Zq8kWXa3b2iI8hoVcs+4iL4FWkLpCN0gChn4WlqqtfFFqRrqJD
	AuzedYM/ZWEmt62xyPc/qapBYSKvDEEf4DEBJWaCyuRFMi1+hdJKeN5u/P+SvHD0JFcxhUuoOzQ
	FsH1fJPsdMBlXImNP9WDqPAa+JSWAi/5Y5U45hLSIfKH2/xmddG7on2vx5tsdMW2MuXnuWudZjX
	hyTbWmmsfJYX+2MhV3tu/USBV6I+fmDZbclGa2Wj/2Tva9pYyLN0=
X-Received: by 2002:a05:600c:524d:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bd9e13a7ccmr89143965e9.35.1797596747413;
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 19/51] ceph: drop cap messages of sessions that were torn down
Date: Fri, 18 Dec 2026 13:24:53 +0100
Message-ID: <20261218122526.3429257-20-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered, but
ceph_handle_caps() takes s_mutex only after decoding the message and
looking up the inode.  If ceph_mdsc_close_sessions() tears the session
down in between, it has already removed the session's caps, and e.g.
an IMPORT then adds a new cap to the dead session.  The cap does not
pin the session, which may be freed while the cap still points to it.
The same happens if the session is rejected meanwhile: handle_session()
removes its caps, and ceph_mdsc_force_umount() later unregisters the
rejected session without removing its caps again.

Check under s_mutex that the session is still registered and neither
closed nor rejected, like handle_reply() checks the registration, and
drop the message otherwise.

Fixes: fcff415c9421 ("ceph: handle CEPH_SESSION_REJECT message")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  6 ++++++
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 fs/ceph/mds_client.h |  2 ++
 3 files changed, 27 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..2302cef28c70 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4908,6 +4908,12 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/* the session may have been torn down, closed or rejected */
+	if (!ceph_mdsc_session_alive(mdsc, session)) {
+		doutc(cl, " mds%d session is gone\n", session->s_mds);
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 85512a9a5d23..eda5b6c53ee6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1099,6 +1099,25 @@ static int __verify_registered_session(struct ceph_mds_client *mdsc,
 	return 0;
 }
 
+/*
+ * Called under s_mutex: whether the session still has its caps.  Its
+ * teardown, CLOSE and REJECT remove them under s_mutex.
+ */
+bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+			     struct ceph_mds_session *s)
+{
+	bool alive;
+
+	lockdep_assert_held(&s->s_mutex);
+
+	mutex_lock(&mdsc->mutex);
+	alive = __verify_registered_session(mdsc, s) == 0 &&
+		s->s_state != CEPH_MDS_SESSION_CLOSED &&
+		s->s_state != CEPH_MDS_SESSION_REJECTED;
+	mutex_unlock(&mdsc->mutex);
+	return alive;
+}
+
 /*
  * create+register a new session for given mds.
  * called under mdsc->mutex.
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 030238d3e62e..a1bf966b1aff 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -634,6 +634,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

