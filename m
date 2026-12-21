Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839583;
	b=C7wG9SHKwP/bGGxUfdrG7/Qi2gHAjJDwDdnnTrzYarrUvFjUxpOI2AGVdt6lePBthp7D
	 s2eqcgiailRPpQduuFPX8/A0Rm9v6D1NJq+BV6w7n3vjZb1i6Jz4qGGcU9KBJ38iObeGF
	 cX8d4NSfxGKPwp27K2WsLQ+ez7LrTMlWhlyEI57rFlX/PzEyb/X5eVlnOOy3AOJ3Xno8u
	 myLPVVA0DzjzllCX7J3PVTsZH7KyuZoAb2tXAbBeN5OxVNrVsfO45GKhW3ptTZeWpQgx7
	 ihNgu7g+cJUrZQDWla6FA5STmWzjRmNUk3Y3QKeRTkFfXBccd6y8X4gHCAsWO4+l3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
	b=J17EAcNI0mRGsmk3U5m1rUlYsVhSC0genL2H+jmGYGN0MZ8ADAR1yDdHoG5JHKwGt/ns
	 5/8pssZlIPX8ytvStxShiw4tDlBhHsuF4DYd97P7lg0jV+1jFovg2xgIOvufnjeN30Qlu
	 LG3WSUyTgL80YtcCS05Q5oXKm1q482LbuWqD0skfmNlwOL1vFfXTNzJ45vnrhzY03GUcQ
	 ku66zovDPdeZTuoVkkOck8Okdg+SxZpbY9A9cQ6fybvBM3MPEZUtVD7CPFBIF19ahhIjn
	 QS121+n3OXhbQWp1eEFX5jOLQLGHL0oQcZr0BP+jEsgQVYdfxWh17UmiV9P+9OF2faA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SC3soALQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF01A6073339
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF01A6073339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SC3soALQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471423f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839581; x=1798444381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
        b=SC3soALQt4P2gN77g2u7On9LJS0I2ukv/+YDM5sZwRU1RP/cVwA8jpmhdmzxqz1idy
         5q41ZEf9Ik51TTQHVVoAimnSf57PA+yloQ7aqhYg5amAg/wXv2BMVr0OJxWGv1NBjQM1
         vJt+khQjZHRU3cPKIMm+5QJQguHUolJcAj2WctgbCYXRKThfgIuuzF4W0EVhT40bnhoY
         P5wBeUiuWmB8QBuQ0lTzzpFaEiMyBY38lH8TSU2PRpNBTneaKZMGwSmA6W/DRHBIRe6L
         kMvVFf455wicl542WAa74sgih2Okcc7rYl6sU4EVHEhPpju7+nZ0hwnbN5/VDWBNXRbb
         lpvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839581; x=1798444381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
        b=SQLns9txVitEC+uM+hQtZmhiFhqYtqrSKl3oBbBICHI2YmZWVmwEp1GKdRAa28NlAE
         oTaKbKIfvnREPrQ6x+cDKHqyZiexxKB57wsJYB8w8sziHgVrrZRyEoiJG2ONa/+oEsYK
         hrGXlBoO4hfnsQHRnLpjrs7yb1Myp8DBUO4+1reHxcWyIfAe2TK+WgN5wtsKZ3kTFjHD
         +3AuCnri34hOeLZEG+mZY8TbmZNlLYNmNlyn+R0LUsoiKp4w45jeLFIwLz2FjuSkZiWW
         laVZrFHiKfm6/oSTwqlhoIFJCRODsCo6sVm1MMGCYEUhzOZu/IuMw8UMziuAu+AJoVlQ
         oAfA==
X-Forwarded-Encrypted: i=1; AL+hErEITk1kHghoF/h4mqAZUmqW4ThO9zGDJCINTk41eSLJsJZsCabA0g7fKVxA8LY2UWiJ/AgNogTjaA+H@vger.kernel.org
X-Gm-Message-State: AB4q+uHHFmffT9WyiYTwO6QvYDnuGlDZJ9sLaJ3mkeyY/9DoM6869TnQ
	PoGqs97LWJo+GwUe6tLMyXEnG8Jv2AJw25jsWcckfUs/+gJ1UoTckvxSgmQzAj+Uk5M=
X-Gm-Gg: AZFdTZcJorOC3+ceFcJ6Wzyt6CGNomefIOclR6yXhrxZK6aK6qBHXNmn6vcgIRehTc1
	pzsoOo3MsO+JX10WcX61hAYviIXGvfqRkbFeCIrFUIpxbUjcY4qMcl3mGrl71c/GLtjOOBA0y9O
	vstf0wwU1HdVkZA8yk13aun20XI4WXbKyVj+dtku7Aaq1z9EliNJPCwCK8wo6l8w9jBtpWh4xTW
	NU+kznnXdd52Sb8qgqUoryewoQoXawWN5ASPn5prkcNgfOrs49c0p740Hw2Vj0G7/GJYWAx0+5c
	WyGGUg3EEvadYnGIZKdW/BL2D7b4d0ArfbqN3AsTJae/uKo4LXfD+ymrJL0GYWsfD2RAb6tB4/n
	JnRwYNACTlWWGeNmya+oaoG2cK5UtD6pz4RWL2TyrApv24b9C8d6EkGagQKNuh5CQP5qzQtGNsd
	dfPKH/hH+uh0xwXia04YK/ihXsKgPJBnbP7WF1tofXzqHGBCy7bgXsN8DBzMdfi9iWaItLXS8bW
	dJD50jGNLIkABVARr5yBpK5+ZxH/hbCHRTH1v4e4xG8BjZiAaEtpyBZ9+v660DSDPSHtAjaxy4f
	NQ8n1SvqpXWKxtIIym53B7tE8vH3ZgCiG+EUPouh1mKaTkNInMFrD+BsgwtjNpiSGOSot00reph
	QoLDicZ1xoaCrTVdxpfvhS5egsMBOShU6QEYQvadpw3Hj29TDwQ==
X-Received: by 2002:a5d:5d85:0:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4eef748167emr10248727f8f.36.1797839581112;
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 50/64] ceph: reset r_attempts only for the requests of the cleaned up session
Date: Mon, 21 Dec 2026 08:51:55 +0100
Message-ID: <20261221075220.308494-51-max.kellermann@ionos.com>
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

cleanup_session_requests() resets r_attempts of all requests of the
MDS rank, but a replacement session for the same rank may have been
registered meanwhile: handle_session() unregisters the session before
cleaning up its requests.  The requests already sent on the new
session are then sent again by kick_requests().

Reset only the requests of the session that is cleaned up.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 19dc0cb1941a..bc29fb8e62c7 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1995,8 +1995,7 @@ static void cleanup_session_requests(struct ceph_mds_client *mdsc,
 	while (p) {
 		req = rb_entry(p, struct ceph_mds_request, r_node);
 		p = rb_next(p);
-		if (req->r_session &&
-		    req->r_session->s_mds == session->s_mds)
+		if (req->r_session == session)
 			req->r_attempts = 0;
 	}
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

