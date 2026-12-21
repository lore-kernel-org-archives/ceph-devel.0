Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839549;
	b=qwLnxx302vVfB/fBqZK25uOWLK1tmxpNIBgharFud5b9uFza8XOEMrFZlJqL03TGC2YR
	 pd4PDCIiYJ8qrvNJkJL9Q7/hP1BJAFWaAw9LAQFliqBXtWbb2j3Gpf4sPsKICSO2X/FVs
	 K+xZcSTCdbktzXMd+MIjiEeBdnNLqcgjcqCkrQ+zyJMgOlejh8ZUA0XzsRwG5e1XrFdxS
	 cnaqdI88ATd1GdMJaPuB8s6/QwtdAtD9uSN2GjDZ3+Oqb/F5PbQqp77D0lbmNtLZy0Vy/
	 w0fpFujS5TRHzt2l7xH0gGj8WShIehDPNWXO58GAOqZXwLaHtGmvntFTWNBm6SZtBkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
	b=2QaQJhHFnp30z7XINCfGc3prDIyINQjJciKaZCryuJd8/roMc7os4CjguVh/ktST+ag/
	 k47PnDozHHROKj6qA8f7SKQ9VAHdhmsqkYSpsOuvMAs0b+bdRp1ZcQWRPm2c9BChDUWJu
	 tTsS4oTMKf0oJI7aIPb6dCx7xOTikAnFyQbQTdYMxKycSGr8ZAXJC9gAx9zOE8adscSwP
	 BleCqadavuD7QOh77eRJX7Vm7FWNdsAyLI6AjT0d16EroBuzRtwlk4NOk4IpjcnvQ8mSv
	 LHuTr6UdFsjC0wHsBfuom8KmJO2leuhfjT3j55meorbKfUqNwR5RTF+/exp8ysXNxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F5Rkj77X;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74F6606A33B
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74F6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F5Rkj77X
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so458014f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839547; x=1798444347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
        b=F5Rkj77XJBWcYzbdifd/5co9mM1DCRDYr1bkL5XnIjVoBMe6rs9H7yW6+Go4lDQyi0
         s6DbFSZ3uoORDf/pnwOWrn1lhd/wEb67nU0arSpOJuBsjg7HEFnL7QRkM8np86icUKdu
         GONREBjDlpuSmk/PbT4UgiAUJOKk4DvPDYS6rc7Y89lohqDS/qxfKsk1uiLECcaKp9j9
         s8yUcDhw5Tm6xC2KaeOzJkanNzsYZBPWe73JUWZFmZNIZZaSS056+lweZaFeSa+YnuDA
         JuiOUL2MAfn3KsO8U7wMHQreb1JJF0Dab7Bw+S5e+0X3JCB7qx6zhBbP1XZ/w3RKswJX
         diLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839547; x=1798444347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
        b=IawMv9b0VOon9iUx8AxLcbrSdq/ajVpK6XLTRcODD6/KIEhWE7SP+XvrqQjLYcBpnc
         QAu/dMq0Oh0pSaytGFvnDPXZLJocjaJ37YgaN36blplFX/HrsiOGqrAfKtbXDHfdhTVR
         1lnjdtNdTnMOIi/9g3+eMOJuAfsfJ9RR7IhCICBUp1rmO3pQ4sMNJY7w5IZyJuYp7S/K
         8xkKbXQXOhuH6xSp4AfuVlTZCCro+nBFPfOBZSrFcbqgaKFqOPU4E80kLJhpXsoJQcXq
         3bbXhzTAepFikVSs3FnfKAmq9wveJbbjrXGqICUwfeblQh2UAGFZ9JwvL95cv92DM1eq
         o4Hw==
X-Forwarded-Encrypted: i=1; AL+hErFL1yDcA33l9nFBNgyLHqg4yQ0iPFoksVLp6eRjSWi8WI7QiGQWY50E3AehOFFEEE6gqmkxZjniPs5z@vger.kernel.org
X-Gm-Message-State: AB4q+uHx0whs+OgzryvV/sNWszj5gtjvYc/vW0IwY78KP879bv+YJq6Q
	U9RvbsWO+jvOp5bVZ8VzDuHNTJ7NJ2GbbEc75vlC3O0gbO8sH7Cl/TLHAfyt4hUZS00=
X-Gm-Gg: AZFdTZd90oEPlLTYCECREzLZJ2dJpfjFbnGff3YGs1W1Ro+qGjfD/1ERdMhx3Mgj20R
	4ldNbfJOFWpgZjXST6ApPFuCZBmezjJIbffcNJi/dmeu6Y7X5q26Pu9+K1PIymTyC6pmQd3yRo6
	nPMO/0YMbmzMG0dV6QqpJ9ytepqQlZtX/BbADGY1XNZHHAEWEqtN+4USZ3mA5P0H+AFHm375UNK
	9yUSEeuiWNa+i//OZZCc6OzHL/JKWBeYbKubLw2iUdOMvV09CcgqWC808VSlWzpydWf8z84KiT3
	iSek9wY4KVXv8xRZq3iWVHjMXV8D6hV/zwz6L+ssyQb802h4Sn3C0OMvHWEYXo/KiRBAx3J9AZQ
	BC6/6Ar0RyWQ5ERvwDBHc/jCtKdLOdwwu9DbTmsC5ey2kXbYKA6CmASv2NMC1Pt4iiKY6AfrbI3
	8sBZCBfl9HEdFYxkuYIAHo+iwRo6Lmrx3gsSf+SZNL6MCpFttlzY+tC2A7WrFJq0kVTBh/H8gy5
	xTOTxVIIs3M+86DPJHbyIhGolFFtix3M3A+GlSs4WEJnd7qBv54uduH660tS77JS0Apt+3jJYN2
	FLKLFFV33wtklAy7yUSmotbw9lKM1ErrnLDseCV2nvdcuhG0IijAtDZaebAQBjiEwpTPlgphdc8
	9UQwb4S9vBhpDuZXZA7VEhmdx2tgK0oOrFrvYjjZZC4VOOpvKvQ==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4ef75642939mr8090876f8f.54.1797839547290;
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 02/64] ceph: don't unregister a closed session twice
Date: Mon, 21 Dec 2026 08:51:07 +0100
Message-ID: <20261221075220.308494-3-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If the session is
unregistered meanwhile, e.g. by ceph_mdsc_close_sessions(),
check_new_map() or a client reset, a CLOSE reply unregisters it a
second time and triggers the BUG_ON() in __unregister_session().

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
index 1e704151c675..6f9c555ef229 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* may have been unregistered since mds_dispatch() checked */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

