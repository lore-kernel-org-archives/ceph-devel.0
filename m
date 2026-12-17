Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526832;
	b=xqoIydXPrUldSX53TxnTD2tKVIz2u223Qmfr2H8eVr4XyzwNq3SIFtYxhsex2VPRvYHI
	 W0RKIV4ZLyJ5atTp9BF13pXfCel5N2ZH69589l1TLtvpBAd/K8PGVGwL1uxpOuSPdF7Km
	 xCz0y1TkZ9OEYbHxfqVdjmqNXa5jC6bO2uKb6DQPPTJvqGxEMaPVpA6C2Jo8Efw0bU1W9
	 FRuP88DNCjeukT5a0IvRfZ93k9v7uzt0hLMeeJTWzTzIvF9LM1BARPY3Az/2jDfTu2IdB
	 U4aDWwiou+br/CpwIbRigRCzLc4Oy5Jw64eOp9IB2aTdbLLvRAQ1wxcn1WtOogLXEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
	b=TDpDvXNu1hSKukBCQ4FzA27wawdUVZsF/4yAzzuG2yFwtnbU91QOH/9PMTOZ69+8IJOe
	 OohBdSZblWHRKFhi6C2ntCBfv0bOD9/OyM8CQpfHiLZotKKiubA0K2RgpKAnfoaWJKCH/
	 W0XiSyJKBt6IsNRVgNFQR0It7S3T9Bm4R9LISdPerOWVlbGIQwzlOrdKjtjmqKAnJWweC
	 aiTl4QiIJp2vwaPzQMAFeIpGkiJXC88fxMgRCcM5qr6k8koZUk2IgNLpWxSf13ZuJfUiN
	 H0kCay2nlYudILPm0cYS6kLOLpA/Ya6wYU2OUH/0f4McaAvtQYzp8i0OHq1wDfRSezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EHWyLc4f;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CEA606F926
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CEA606F926
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EHWyLc4f
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563157f8f.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526831; x=1798131631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
        b=EHWyLc4fhv7LnkYGZHswiD5DknhLlA2TaIKWrdKsHHOgAehF/W8lXWosbsOXzYaomb
         2p/e65TkLZuBKt0lZKXKZbOx0Kq42RaKkq3GjuEYlSwAVkwwSKpIXuRC4UWV+Ft38G0c
         6x5Ma49YRwvgBmftwCn2pM4rdg5t4f78xwmxiSHwylyoK3hIUaBpqUtira9OMS42FGLz
         T7ccUVeDpWb2ejp9p/CIXyNaaGcdC6mNHu2Uwt+PCyEUZN+loQpyyoJDlKYD+zQixeZu
         4BIgyQgpmJ27NOWR/Y0fPoNVuiiHLyfg8FmDXM4iOycyJceGdZ/020Flih5USmBtMLcJ
         y+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526831; x=1798131631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
        b=d5Za5KTOR9Oh81l7XfG/cB4DgSiGvQ3g11FSXJNfOaBnp9Izqo8L53XXoegfWxQ4ha
         d1P34yCcQ+hnsgjELQvxqhW0UvGxxyQqtx5hF1IiWTNhCsRc1julSDcGom/h6PwgP4U5
         rn/xEXQ6MQUJeCC398t81Klzt+ocziJz769VgqH8fcgct1S/Ei7Qxon8dlqMHGKOvy8n
         uFW9OtffHIJOCwxYRiHsCs/TnryfogeR/NOEH+1P8XUIcOiT1QUWb+BA5vNUnejjizr2
         htcAqvaAqBGYkoIrFozNGbQAA1q+bpE3QjCrwxLOfCtVeMkxVndKF6ggY9Yg8mTJO0Yp
         q0Bw==
X-Forwarded-Encrypted: i=1; AL+hErFXvjRolBpH9wOLcvNxy1RBufZR/nVmc0apEbC6giPTlAXay/rR8pIMI6NW+4JTa8WRnkajhiKgY8/3@vger.kernel.org
X-Gm-Message-State: AB4q+uGWIquIIY2XWXQB5OnaouutdjiLcUc3CHfmN+WHrHCFRRYrNd7W
	C0vuiWGQVJXuniagvkJOyEFjxGWhmMdbozneT8vod9GG84zsX5bys26qvrcWLpuvoXs=
X-Gm-Gg: AZFdTZfNs5Bq5eUmczFwk67heSabO8aNKeqw5O0DuNFlFppIAiifdCqS8Vq5OV43hmm
	W7EMnCDi2Oqo6qH8i9+poe5GJvfW1/tkmkFUNiVigIXCKGOVCORPorplKmQrMHth025+OGm2q3A
	TAesmyO7MVOi5bxH1v/7GiByBs+lBXwZWp4vV2sdDRM/9f7DnSMM/hO/wshmuDNcQsPUE+I2NDO
	hBzSSM/anG79FKVF89laCXPu0QcqNuByveWCQsnkPrZcukJ25yjW1VW6pMAxaX1Di7wBG69ofkn
	PfdLSUkpCBHV9sfLIbUA/1+sRJRgOfytcavcX76zD0rhZY2VdMK0i5Jss4U4aVZhseWaFCHG8cm
	WM3Mi/RifCdKS5bLqZnSCz/D/BEeHiA3Vo2562kYUOtHa4PLiDf4cMvO4AdBwf7uRe8zVxEWKcV
	njgMD6rLbmxD9cFZ0k9lfRgGnnHCjeCvzYBka8foJL18YZadUfIc6mwgcmmGTtgkJDhz3dqXxlf
	oka6ZkdSmcFof/326VJ8O4M9wSSHucSmwf8gUHjGwEOSJb3gDH+h44/ZqS++nos01Wk10hX4kv+
	W8j3xQmoAqb1MJ3XbqOQaTp/F4p1cwsD9qdn/UR9lrIC363qgi699GZTTIwfxFDs1bdfaMQlF/u
	ZBEy3JoidT7aFYq2dux+whNnzeo6ymidS9AWcpb4lecM2kvXWsmM=
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr4561078f8f.25.1797526830915;
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 33/43] ceph: don't reopen the connection of an unregistered session
Date: Thu, 17 Dec 2026 17:59:45 +0100
Message-ID: <20261217165956.2732454-34-max.kellermann@ionos.com>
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

send_mds_reconnect() checks that the session is still registered, but
reopens its connection only much later, after releasing mdsc->mutex.
ceph_mdsc_close_sessions() unregisters sessions, which closes their
connections, without holding s_mutex, so this can happen in between.
The connection then stays open after the session was torn down, and
the socket callbacks may use the session after it is freed.

Check the registration again under mdsc->mutex, like
__unregister_session(), before reopening the connection, and abort the
reconnect if the session is gone or was closed meanwhile.  Also check
that the rank still has an address in the current MDS map, as
ceph_mdsmap_get_addr() returns NULL for a rank that is no longer
present.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 10bcc614f86c..3af299939841 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5515,10 +5515,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	if (mdsc->fsc->sb->s_root)
 		shrink_dcache_parent(mdsc->fsc->sb->s_root);
 
+	/* unregistered or closed meanwhile, or gone from the MDS map? */
+	mutex_lock(&mdsc->mutex);
+	if (mdsc->sessions[mds] != session ||
+	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+		/* not if it was closed meanwhile */
+		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
+			session->s_state = old_state;
+		mutex_unlock(&mdsc->mutex);
+		err = -ENOENT;
+		goto fail_reopen;
+	}
 	ceph_con_close(&session->s_con);
 	ceph_con_open(&session->s_con,
 		      CEPH_ENTITY_TYPE_MDS, mds,
 		      ceph_mdsmap_get_addr(mdsc->mdsmap, mds));
+	mutex_unlock(&mdsc->mutex);
 
 	/* replay unsafe requests */
 	replay_unsafe_requests(mdsc, session);
@@ -5641,6 +5654,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		      err, mds);
 	return err;
 
+fail_reopen:
+	spin_lock(&session->s_cap_lock);
+	session->s_cap_reconnect = 0;
+	spin_unlock(&session->s_cap_lock);
+	mutex_unlock(&session->s_mutex);
+	ceph_msg_put(reply);
 fail_return:
 	/*
 	 * Early-exit path for expected concurrent-teardown races
-- 
2.53.0

