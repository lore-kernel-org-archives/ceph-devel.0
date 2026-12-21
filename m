Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839564;
	b=GmzEvOd2ZFeB50iUmBiJq/HZM7gGOgL2hY/O6uQf2BrPXRuUU092d7UQgICPGbeJKscf
	 S5adxJlfEPRC4dI42wohLUFO5bkq0zMt1o/t5D0IfNj9DZeLMLCggMP4LkZG2R2wupTFR
	 3e6lvPjvb7s50thc5jZ9hxtV74apZlathSHBOJSrntPOdYO30Wp9PlzCd//8Kn+MK+emc
	 RDS2svMimdUCkL+zmmb8N2qN7NX5iuGdmnAer7DoixlM8UrrtMG0YK3pT9kkHWYf8c/pG
	 lUq4HF6Sn1lc0zPlNjPUQEpAW1HX0sGpovHfeoP1O09TCx/csyYfjEaR/FcWKC1UEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
	b=l+H4hIX4xtC/8Oox1LFRfrQi+JVWNcPWPryRzc5f1o1sVS1c/4fkPbbiykz0PSQS2mKl
	 bZYcDzrbJ4eMgLnVyLWM0CrZMqFo8bnb6bCzi348Au50AUZYWsTWOgsQRmQnQdHkKphq9
	 hree/ULOYYZg1CMuQunkJRHg1nGydEjSBH5NsVWDObAVQfURGUWh8HURuUM6014uFskY7
	 ZASGGVs4dbNNYLTbiZjVrebdiameeueGtwUEex0VgLHYSFDR7ZMPEakSrrPrYetuIucMA
	 pZ1awcDhM3TQoBv8wHPOa8ey6BMKB3UBxEbHKoGeFmdNUjImOIVCjXGI74m+pVjIeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YxM3cNsk;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5482D60A3802
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5482D60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YxM3cNsk
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso847321f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839563; x=1798444363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
        b=YxM3cNskoVO+rK+j6Z/l5wCYZgbzEbP/0e5UefahJLEL6UUEfewDSh/LunRZaDQnmc
         D+yg3crk2nYLN7lTPFiqpK7kEg3nxiYpbdhG95EMleC7ZZozpiVmgrYSmvDzOIU4/koc
         HBnk1Iyw2FZH+P9pHfCp0kkLFYEhV3tNLdaVFTilru6lU3Xw9oaTicHWtw3bxyUMzLk5
         +YoJNf9m+gBTbHWdfsvK9iw3pSZtxRSJCL+k6DcrFyNOcQllyku1dJeBUI6m55WGCqEW
         eUSSUaeYZYjew8ZSqL2BnCUvO654H50WUme9AE/ENS7tVuc69fiHGJLmgXmDrdNWdH9e
         ilGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839563; x=1798444363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
        b=n11bdccr9dxuhnNhqxPL1rRz/P2CMmoAr7cvMobeZ5VaMYEgOJisUzarzQ75xj8A9m
         i9fqRi9mtJCy+ijSlP+q+n2ZRSSOE1CY6fN5rwEIgZKQMrmcQpgoFGs35b/aQWqEdPd+
         87nRGGvI6+jmIKIxGqHJs+zmoN5ynGmEnBRz9Dh5tGZJ1YBgCRP0sXWRaKa1rXBV1EV4
         l5Yy3o6pj5fOdNxRc6yWUiH/2Nkom0BlRlDsdFI3VO2PL1/52QhSfngpGMcx5yYWQ1r/
         3jCxQKSAjVWciC+nBEG+LgzHbXRl4Mob/x+Pz/r5VDRgLp4f6CqvDDYm2kwsALp/khgk
         UMDg==
X-Forwarded-Encrypted: i=1; AL+hErHjEZnQwoLgepViKsmhibX6CFi98v5QN6rrmMVVEb07PAMiPr57gHq1Qz1eLNGb0ofsVvX6YE6wQeC0@vger.kernel.org
X-Gm-Message-State: AB4q+uEpwh6Pg+a9NavXqc3i2BMFCfT5oGgnfhLYc8X7zmhmsWeleb0V
	ZnAMedk38sGdQzjq8tDu/hJWUaqqEJVGffhJ+iewlV5Fj666a74uuqN3vOpBKMAovCA=
X-Gm-Gg: AZFdTZetTsvsm4SEm1NZoKDWjdUz9Dy9EOwuPWnmj5wb9OyQWED23shnz9BSfgjXDr9
	R0UNVyjnD7dFxO4bNMZZ2bokaUD8jozpxg/1cKKZtjtTunadBN1Bxohh0+c/cO39KcW4FoF+GRK
	uF8O803f+efyBuFcdswVo7VNKZMekJjhINkeQe/YpVkwVpZEqO3ob49V3iJyRPd8Pqp3Z0VI2WG
	2qd9zpuly8+KBZLvqTp+JBE5iI1n0F/QH1xwiQj3QcT0nVZoas64hNwlCZ2dvMI1fAXmL5mxUfi
	6VWm0X+Pq1b4I2I5ACczD1KrB7+J+3cEPKsT5I1B6yXHHioKWzbYCx8XnsSNiEKZ0+s/vL0dl4f
	WqAuxHvHoQSRvd5qCQetWCpJ0tFeRIkyi4nJ3SIT8C7xhK6pIpXA3Xw+ctXaa/jIjY77o5nLL3e
	TguUbTeIrKFbHw+uu6+9BH40J+VouYem6AZukvZ9zf8ls58F75/Syq8LlMS37m1HYfNJ+p6wx+3
	UbzEROkEVqyTz/j+Ul5Vf/iiP/homJUIHvygIsTZeFysieMK4j6tFJCC44HRiPIidv5vFLcdUK0
	KBDGAHfUDmYoIpp12/yr8nuFHv+sJ/HBzDDDc5/97KcRDMPRt7tgIG4y8OgsR/RoYv+3wcnoY9N
	cyvcApgpUCW8F1pANG4CSf+jlWJSUaVVroNi2wv+GWqnCMQE/AIYJuG6hvDFy8XNXUFVK4U0=
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr9855365f8f.22.1797839562858;
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 24/64] ceph: don't export caps when the client is fenced
Date: Mon, 21 Dec 2026 08:51:29 +0100
Message-ID: <20261221075220.308494-25-max.kellermann@ionos.com>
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

handle_cap_export() takes both session mutexes only after looking up
the export target session.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may remove the caps of the target session
first; the placeholder cap is then added anyway and keeps pointing to
the session after it is freed.  If the client is already fenced,
opening the target session fails, which triggers a warning and
removes the source cap.

Give up in both cases, and after a forced unmount (which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN): the teardown removes
the caps.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- move the helper to super.h for the reconnect checks
---
 fs/ceph/caps.c  |  8 ++++++++
 fs/ceph/super.h | 11 +++++++++++
 2 files changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..7519fdf7e2a7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4592,7 +4592,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_sessions_torn_down(mdsc->fsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 01ef9f778040..3fa785e567a4 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1287,6 +1287,17 @@ static inline bool ceph_inode_is_shutdown(const struct inode *inode)
 	return (flags & CEPH_I_SHUTDOWN) || state >= CEPH_MOUNT_SHUTDOWN;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static inline bool ceph_sessions_torn_down(struct ceph_fs_client *fsc)
+{
+	int state = READ_ONCE(fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /* xattr.c */
 int __ceph_setxattr(struct inode *, const char *, const void *, size_t, int);
 int ceph_do_getvxattr(struct inode *inode, const char *name, void *value, size_t size);
-- 
2.53.0

