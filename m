Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526833;
	b=mch5wUi9CeaqtyrU04RGuyKaBM13eP2phbjIh+WHn2RHRfw0Y5OXrpT3lFw+/96mid+2
	 VA3QlAntV1wtisr935LjMqc0QW8peDNtrTJuviTTvma530HSBQOO3me+OcpFGQ/NVHn79
	 gs1psvnHQYxwj6Z+rlQLfqxymlJtLNvH1DrdpyAWvFapzD11+ZNfAknhgdwbcoIQGtcCI
	 4oLmyaSSeRMuSaxGItgtUEZLBuIwIU6FyOnRFZJzoCuOi9FEHvCKrbCoX23IoE45pTy/Q
	 bq36fkyQQ09wR/qsg+3P6kygXLvuVQH3wtTyIagrUHIKTmz6nn89Ic7OwNjpXhm7ANA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
	b=Y/9Ut3dew8aPrTBQW+fUNBuriLsf8bl+ZSE+xvP57/tsmINo2xpXKt/nRNJANWYZ5EcA
	 ZwZTE5CXQ5AojWzFJEo2UhGRqqh3YE03PpBV4ac9td4GVU35MEBBb0IKvVuNq47lQrzHP
	 rocq3wjxuYBt0R5UvE9ceJdRiVTRe9PedDh92LYWlkZSXUhXy+ffHIeOFfyQDakX/tqVW
	 iIU4t+teOu+cER+00q7HwR4vefrtPTKvukww8zMJpz8fi6Qc/7Ek55qAot+gNDbFxt4HV
	 6qNexcGVRwi1SMKJHzCyQj0+lLYrx8bWVdfipd5ZiXf2YOt1g0sJWsnDbfqqJrbECMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KDh+xew5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3254B6070546
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3254B6070546
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KDh+xew5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so617500f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526832; x=1798131632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
        b=KDh+xew5jPx8EfQdOuoOplvLvfIxsvrBEeV+ubCeA5UjqTdxTn6cyaYKbI9X748NBP
         wx6sP0i1M605QXf9mqhoj3LdNXQnaymfi0g2MfQyo3D5S/23j1ztfazI0HwVMMD8kWNl
         24kQtZ95sol/tUnhOkgnDazPZrzEjvxSHG+qy5xTeqQhqcf55C06bTZqYcvxCKaAxg+h
         nz9xNFi7XOdpQ5+U0r4hZN/izNyMrzMxrKCuF4dCdIp+UEPYyh0DV93aTZgWH1RXJ62i
         JkcTZWleHdD1DiBkrYYL5HAGF9JbPVv2Kgz/M7d28Zd7S5fCFdAJqqUQ2m4qSm2hmoVP
         PuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526832; x=1798131632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
        b=fqxfVHWmHNOPr51xGlxEUBsvLtsAnjL+a9IXNXmwV3GsmZwzLV2HMUo1ewq9XuaGJ3
         bVvizj3rP0hTy5IoJ77ZQWtDwK6eKPLFLAROQxNtqHWrWtJtQQcat68S6MOf0Ez1E8Qy
         +yE/4ItZvqB+bDNzIIkDTAcduvoFruZE+Ax/brxemJRuMwN3fqdyGky8r3XPS38lFZwZ
         IK10FMBtSMAIQac96/11MFBYYszF3aqKqVsWRK8LD1ahjosby3u/7Ci1U191Mit7Ns2Z
         JP+Jz2F+JCyfqWx6EFkucpRwGDMVkW2LooUMsRf2ykfsEVI8S7Cmeww0eaUk8ICsU0zc
         MOqA==
X-Forwarded-Encrypted: i=1; AL+hErGcy3HvgxGi+UNksK5S/JgI7RZbwrknlOOXm66IdJ5IiyFdjEZokTNVOc0pWDiBeY6YrLP8+pl4hnrp@vger.kernel.org
X-Gm-Message-State: AB4q+uHxP32S1Gso8X1lo+E/dzrNtkC+A48OWsaOkGZFiqVrLKODHw0p
	6NBInCyVlPADU0seXFka8eU7trEi2ZVkEV9pcoPOhG6R6lqIEJgdVWk833JRTLQwMHPJqlgr8qw
	6BZ3Gj38=
X-Gm-Gg: AZFdTZfoRmFVI4yyluCdSyBHMsPmIR/ugMpoi1kXqZZ5vyTXO/qLuwa6SzVH2t7l3Vt
	/CMHvhUgHC/nDWzYikvTkyuZoSUKJ+OP0Gw1BPqlC3vxaVvaOEz3QH4PpXheEoiT8jV1itw/F2c
	uPwuiIiVttmFlXUPlxB7QlsYaGiT6c+phHD3zHMk4AYoLCSGbELNcsDoajYGgh2MXCFUXMep6Pr
	QdG7M9eVZqlLd9oYMxAhYBNWhRzwDk1JvG2NgVp2RoeY6TqN1oprr+kPbTVkp//5D/hvx6NBTZe
	C2Rjyns7PnI3WJsYJlJDFVt7rNtDgWq1B64cVRPN+SPvoomSUHCzyGxndoW16MJk6M/jgHfoX6e
	sceMylOHM4ZKiPQ9gFOQaMIPsQFmybDjjC4HHbgf2D8y0zDsaaJzIV+aQjsjJ9yfB32oEnqqjyN
	gkbDAD9YWZsN39fBR/C29hbNGMgKXuOZhJ5ZQ4UVaTAnpF3F2p6B9bKISy7iW/o3sKwWQRpJJ/b
	2snMrxdKXhFNEjxnuzGhCXpp0su6qd86UwruwSriBIbdEWv46IJOhicNIO9dbGjjYt9xfwxGdr0
	fPWXTPr6//99uSkS8oD49u85mfubGvBlGFQxtLf+L54RvEkQ+LFHOqcA3DX9RnngdXducga959T
	aUg8P+e9ke6gVN7ELSGGSHIF3dgHzFjQ7Wg7MbpKX93b4i2WmsOY=
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr5456656f8f.39.1797526831587;
        Thu, 17 Dec 2026 09:00:31 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 34/43] ceph: don't reconnect sessions when the client is fenced
Date: Thu, 17 Dec 2026 17:59:46 +0100
Message-ID: <20261217165956.2732454-35-max.kellermann@ionos.com>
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

check_new_map() reconnects the sessions of restarting MDS ranks even
if the client is fenced (CEPH_MOUNT_FENCE_IO): it has been blocklisted,
and ceph_mdsc_close_sessions() is tearing the sessions down.

Don't start a reconnect if the client is fenced, and abort it if the
client got fenced before the connection is reopened.  If that happens
afterwards, the teardown closes the connection when it unregisters the
session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3af299939841..8e2b8859597f 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5475,10 +5475,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5519,7 +5520,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
-- 
2.53.0

