Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596764;
	b=X44v1DQVVRtMCS1BahWngDOyz8b0LlaSRwD66FRuSm0qz8puXI2aIl6X7G7Rl45Rs7kR
	 U7XeM/u0iBnY8ahTFVM5NS4PO/ENg/nE4QDJRd7v315Tpc1XilYvxwGqiUU15XBlsgGw/
	 H8kic5zLu4tkLPMvldodkGx9vvXOf4ODWzCQgFcO3Q/g+gV+INpTkvWojSYIOfPkW2nb0
	 t08SCHyZWaQhRq+s/cYKZMQmVjuWLHqxNw7BxbqXpUox+9JWBpOzOAk8EcUCbMek7Y8QH
	 rZSyYc27aZP1ce4z4AxMS8tRjVvFnZX9FgOX/WlNbCVrepgwkb2G2L1SSPK9VqwnQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
	b=VwpOmZWNXAfta0u+CcpqS+6Xax2Y5vhb/HF88GDYTZmMsHjHNVMy9ujlyAwKl4uji6BL
	 TSyZ1N8Y2MYd3QDPdVN0eI/Z5yVNDoCr4Ymkmt8xPWOx1/4KT4u6wiZwHJTAQ8tSvMZX7
	 akz2zjF7ahwNrKHq5bEvpNI7QKIhkzBsAqaHP8aeOeOyfjCAF3mSAifANy3rIw0PmB4qk
	 qRvwu9fG+AogP8uzu0DTQDOpwdyKz+y2Dbfbp0tLCHuUxFcqPTluGnYIhrqaQ/DR/kvkP
	 pArtf7xMmH7Top1/HwoEY2p+laPmNSaBX/qi+bfAmFmV4CjYplreD8ofP2XshG3K/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A22HqgsJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29DC606AF71
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29DC606AF71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A22HqgsJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12402385e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596762; x=1798201562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
        b=A22HqgsJZjQWhJCpDytVGJ5qfGtr37UcdLIKThqnv7JhoLi8KbV/TKmKbU1nV12B9A
         27PYW6w8WDrPEImw0xagn50H5SF30hU/JHkNZr0ZYLQVo0Yuzw2VUQGxhXjTjh9s1P0Z
         2lf0YN0cNvZ9gtEBRm2+Z/xLPAY47TCWL8mO1UXjBvUR7kQQo8hCIZJbbBwl1F/pv41D
         k+6ZEX4dU6x5bgDY73HTo/5c2gLuatQZob20665uGcklbZ+uEjmyT7O/wgRS8tDQbtS+
         7Uk0mj8qZmb7lvEhTtPocrCA8a4IUQwv8OuGbJLZ32A92/4qokXo19Czf1QEyaqI26d7
         40ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596762; x=1798201562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
        b=HPZCQdvdoxtn2ogtw9qlxGXd7NXmKBFPkTIiroqRvvcietjKyA84WrbhA/KJKayUij
         sEvp5mflFpil9lzxxtVG5isGB/8WHMMHfygcoCAwDFE6olm9kXT5HWpiYcVrBwL8J9JB
         VsDnQxVp9CzfMBC8xImhuJNAc4v55mO3gXBufPdDiTF7GJZQ0OeA8NhEwvy5Bq6ctY6Z
         55rpc0QhgV90EzuRgUBxW9DDfbdpX4B8efg7XxCHdwSukSAIdeqWHqw9hOD0EXxZ5+57
         taYp27cS+5ckbcF4fbiE+UbnCBuRDe4u0RU7CbD8Un28/nboT4iXDnissfJlO7sNiLd7
         LlqA==
X-Forwarded-Encrypted: i=1; AL+hErGMo6NfTS/fPyRy8CcqtSbm2szEb68EypganZ5tbvU+VT1ic+JvjoOypNXuH/x72A+a6G93NZJRh6bo@vger.kernel.org
X-Gm-Message-State: AB4q+uE5jZV//NbgDHpbyJeBxUDYUcZXVh/tNBVx+Qn+7rX+cNMWTRXo
	5rNlzU0BVotBOjwSzWVOuG1rCTH9WY6eGNENF+Qr4r37s0FMdQMARwIJAjlyuUtYlxU=
X-Gm-Gg: AZFdTZff6vtM+RMn6edzgj3cc3XsxT/wMi6IFaalDWq10pb52Amll53WxE7QSDLiOcG
	pqlKxL3YlBeXZM9oBTeBnyJ+NCxIz7XNjb53gcKNR1fLvx8N9iOKZvi1FulsV2LDUusgqzaANXl
	ye8e2Y3E5kX2YJnzu8OQgWe5bWiTfYbLrAgvVqCEezZud+86siHo23pyGQt/WcXgawsRcegJZAb
	oXncAXKakArVFvbBbrI8kanvyfbWbLkfapixYPuLZVrxsyO7PjsQOhvyZ1u98JaLXaOifhrz8+n
	/wLg+vzM5kgKDI0PikRJKP2B1CGhyXTKbG5ooq3sqZaAvEL4XsJLZq86tkGw1m6K8KV49Nnicmn
	FhdyjhS/WSbic0RTOsfdY/9tP+Gxpu0icTG5cEZnWPh1XgkhNlCkJUfi9S8EkZ3IylNF4wd+puQ
	KavFt4/SfIgU2U0+vGSzDc28t/0iQ4b+dAcGwSk/lNrm4fFrJ1MVGmFXbixbkvEyLK1BQLhrNJu
	Heo1y97GUfhnJVMKYFlajMd6ZIzfBweTEPT/7N5iIv/4t1kpwrAitx4ZDHd0uzjgyAZAOa5nsIl
	fu2w0+nYBDYU7tWYNWAJVtbj+6EtJ6YF3qIRcx+kTL2r4VaEBD1KjNLOnbkGu2Nm+sZl3CUIAzx
	0Dg4wvViEGTdTFp9/WgoBZTKjZFPdW+F8GzBXpRxBc1LaHHuvKv0=
X-Received: by 2002:a05:600c:474a:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bd9e0cdd55mr86567325e9.20.1797596762284;
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 41/51] ceph: don't reopen the connection of an unregistered session
Date: Fri, 18 Dec 2026 13:25:15 +0100
Message-ID: <20261218122526.3429257-42-max.kellermann@ionos.com>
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
index e1a606fca949..88fef3436ab3 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5538,10 +5538,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5664,6 +5677,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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

