Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526822;
	b=0jCQWJ+4E0/bmvob9bXucIGg1HU1gpk6fXDAm36USzeb/Y5b65Una6BNCtgAyXQHoI1g
	 3J7YXprvAhK70fZh854uZ2ReaV+CBUbNy9fWTP/xEDyIkORWlQkyWCSDu2X0SG6nOGd2w
	 uEZTF+WMtdrHoRAqIjs0JxoHQ4F7yk47YxtuQ5RGqw4Ks2xmOT1kHdcWux1P+Apoxau/T
	 hko7YczM92BX0aBhBt3Vm0LIdzSDJjova8G2tgHY4lBIb9RGvf/NW+KHLiNWTAuPp1eqH
	 WTB1YfpcmGDt+3fNp9MZzjgG9/me1xNTLHsUIpJco4cgCM3k4Qx6igKEH1WXhH93F6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
	b=km/ciT63a9662yBh7XvDTqemXoxZs5NzVlykNZ9ZFGOSoYY71Eqc/pXExorfKR00T1d8
	 snzhpdyJOdL0BeoPBVWEKEAHbaCIufRapz2W5+dV2nyhFHbAibcvEArZrXTvxq1+LFhZt
	 PdV+D4qngyjvQ02fGiuI2aHuVePyH0b6G4anyul9F4Dp8JgI2Cq4kQrEWiin2oIzAyMcl
	 nF7e0weDn5vy9liUvl6oqaRJvDnljBLG2nlMsY13ihoQ08RmOWU2mYfhDrJRz6blhgetV
	 zXYd4Axgg+kM3wr29ddj5XO4qjSYuaEk4X2CNP6rcoCCDv4+UfYFWXntnfGyRO1JHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LEUhl1wM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD2A606AFF2
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD2A606AFF2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LEUhl1wM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so754774f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526819; x=1798131619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
        b=LEUhl1wM/TrP1lhSuyXjzefyvwwLkJ2/Q+35YvS4ffOpd/0R+z/0ArVlQyWe2ihNW2
         d4N6edY3W7qoTjsMAgT6gilp8VH7uUhNq9Cc1+FRxYTxc4J2vSjihlPjDEHPxuTO5qd8
         Exx12/PuHJPsyNfAvlQqLlxaXur0DLmbgLcgRLflTz7ofwPDfS1VxkAR22lHLtog7KkY
         GERaHTj5HVjTq5XGLM6wszA8R/vHabpgwOADZq0azjY+mTgvtGLw/+EG740PsA+7i3NE
         4jmFLWJqo7SJ/Fc9ny1FTHb02OWoItYHirbfshl9HvudEpwzUjsi+mzBqbQk5RlMUUlI
         HhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526819; x=1798131619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
        b=CWfS1yvm7ak0qKiiOIEc9GjYORPruoP1P2vUaiWQXrBzxDzrYrwpIiglcm2DikB3zT
         McvN5BQC7deiGvJOIjhqQtPYtIjPLmCi8TuyPXT3p9Mj/O4TBrlwmEOu2aL/9Bq10A22
         m1V0+yunX+0F6+KYF0UhV2iFHrbLlCZ+2yOGdZcVvSmy3pL0DDoDTXy0cjJA8BRaVlZk
         fFjOUMkbU4SFefYvMm7SJHBJ8yLQrvXOdyZMCfI7IUACTj+hda+nMu8wv/QRLEteHmx2
         /QVpl3P2vEt7hiiluhHZHlpnKKdRscjeIANtJ9tZCOQVGRql2GkmVV1A6y8uWrq/avQ2
         KQvw==
X-Forwarded-Encrypted: i=1; AL+hErHCPo4SWNmRtMSLnoc2pFj2kfX9Ov9JHKsjuGroThBGiuiKOVEehToV0c3vENaFrl8kyukCdAXTIsGu@vger.kernel.org
X-Gm-Message-State: AB4q+uHElEYH3cohLWZxCi5hbLNylVg9K8WJJgh2xCzSz/ycsf30hCEd
	znl+P+g1zzGsi37vbzMrNOTDmS5WYcZLTgyjgwGLhBkyPWkjhK3BYtba4lLEkArBmsQ=
X-Gm-Gg: AZFdTZdhZhc/KOlfzYRTbfHP0G4v8Dah2QHrDmJN9OVMiclnACwk/cNEovlPsqN6l7S
	5CfbV58kvIhgpKYCNB3DnJloT4Fo7Q437X8fzRf+Lo1Q2xYq/69AqlVLbY60QLAV/BNpvJS/Dpb
	h22vR1h+kDubzbGm0dNko25HRpiLWAiwul38/MW5AFsmNROgwTCN3TnlqcOft9dgAprqmNssXaz
	bT0L3FmSmDYVxJjjy5VhKqSUFCPqhIphdBhMkSgE3MqsuYEm9tZmIa8ZaBCwQfk0BsCB5pPpUuB
	nPc1coN9cEHI/0lE+vhm5Sh8+c217M9yEwYE7EOGDZp/6M0zxsFS8Qlx3c9AaULpNFtXsX8VSrX
	Xg5+JlQofGKEoMQuE5gIYYs/R9nm5hsjUxA5zeMi/Qva7jQWFS179c4lXwlGz/0u0BMhgLEKaXF
	ls/4Hv/GH48gOOf174fArXEJUZ9OeihS/OS2mCphzYSyzON+H+x5HsdNGutcYqVKN3DRU8KjL20
	lFvjEMZIBrRL74oCRMWmh7N3rhfZa19px9NDG9j1+gi2cLWZ6rBOtbuQqXULqezS0n1daIgI8uM
	/5hlewAn0YrdcmYWWo4WPepTypghl27NyuNgZ69yoVvglZeSwhoelxQrqM/8IyRWZ3zRPkZUk+S
	qM+FJ0zjy2JypqRmdAkGZ2Vz8J4a1HKIQ4ogBYrNE9fYTg5xddxQ=
X-Received: by 2002:a05:6000:2c05:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4ec2001b1cdmr4874999f8f.39.1797526819549;
        Thu, 17 Dec 2026 09:00:19 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:19 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 18/43] ceph: ignore stale OPEN replies
Date: Thu, 17 Dec 2026 17:59:30 +0100
Message-ID: <20261217165956.2732454-19-max.kellermann@ionos.com>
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

handle_session() marks the session open on any OPEN reply that is not
a duplicate, even if the session was torn down and unregistered,
closed or rejected meanwhile, or is restarting, and wakes its
requests.

Accept it only for a registered session that is opening, reconnecting
or closing, and check and change the state under mdsc->mutex.  The
authorization info, TTL and features of the session are still updated
before that.  A later patch relies on this to admit caps again only
after a valid OPEN reply.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index ccc7ee162fab..71778ed6387e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4576,6 +4576,23 @@ static int __decode_session_metadata(void **p, void *end,
 	return -1;
 }
 
+/*
+ * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
+ * expected, i.e. the session is registered and opening, reconnecting or
+ * closing.
+ */
+static bool __session_open_expected(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s)
+{
+	lockdep_assert_held(&s->s_mutex);
+	lockdep_assert_held(&mdsc->mutex);
+
+	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
+		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
+		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+	       !__verify_registered_session(mdsc, s);
+}
+
 /*
  * handle a mds session control message
  */
@@ -4782,7 +4799,15 @@ static void handle_session(struct ceph_mds_session *session,
 			pr_notice_client(cl, "mds%d is already opened\n",
 					 session->s_mds);
 		} else {
+			mutex_lock(&mdsc->mutex);
+			if (!__session_open_expected(mdsc, session)) {
+				mutex_unlock(&mdsc->mutex);
+				doutc(cl, "mds%d stale open ignored\n",
+				      session->s_mds);
+				break;
+			}
 			session->s_state = CEPH_MDS_SESSION_OPEN;
+			mutex_unlock(&mdsc->mutex);
 			renewed_caps(mdsc, session, 0);
 			if (test_bit(CEPHFS_FEATURE_METRIC_COLLECT,
 				     &session->s_features))
-- 
2.53.0

