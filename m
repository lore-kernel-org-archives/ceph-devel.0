Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839582;
	b=cunvI7LDZ2QQk0WnjjJqpLgHVdMkf8FMU0eCe5QFzlhHfeOjoDdDqmFezIfI4Y+YRxZC
	 qbZucu0UFsdLVD5GXWe8Nfd9wVkP5WmyRTQ4DYrqa5/Of/nwpjCnkVXp/vVwFNHxO2Y4h
	 71W3WGRJghtDbbsd4llK/LPxiG6uEsg2WrXfM2rGrpKHHsPxMKpkO6tpbVYXDvxQQTx8f
	 HbPY3Z6SYh6TUT4o0LCNraWF+E4GUnAkgVb0umYSLfsl4Eykl7QI/LJ0uz7BVNZ/BZmEr
	 uq/R8IDlIa+RBdGxH2T1OHhzb6E620naNt27RUm43VDxZmpGgAt9M6cH0d+Pkej6jDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
	b=yWFeDdBIPVfkZ9fcIJDJzSEaaMn89QPNDeUJ1dgp66iDP0to6ERoTAQMLtL+fp4IraZ+
	 w9sUHQv3Uur7OYB7VTmueQBmZuQJZLFx88d57GcQi/IjAQjLNvEO95hjIwu/jx851urnK
	 VYbAsle/t3nl2kkH1mwOXiLYO3F5XzX+3UaFHFvtY2ZoHL8qzv7vXMIskmYO1vj/N4R4q
	 IeNSl0X7mQTOYIlCpk/Am1BeSey5JEvy0xDQ2l0EYpL4zf4/+fPV7S0KZD7pGPwZsWzr7
	 7OPLg2DhK/3r6ycT5RdfZQIPHQTDFrLjLq7bRZZgjveqciE2k/UiSS6YffdjJtkwChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QJz7HBSb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024BE607331B
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024BE607331B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QJz7HBSb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27574545e9.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839580; x=1798444380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
        b=QJz7HBSbmxL4UQT+5xBRHd7gc554a2H1BVK0mjcW/JFsUm3phqqKmfk2D7+W8kBgiD
         UGh/MdoPvx66S0Ti7M38ns2eea6PiEw5q1zfVu+l+CNyHGFgnkB8rS9nJ4PnZn5xpqeZ
         hkNRqg+4I9PvsvwX8R32Wt5u0zDe3gSO6DY2ucWC3IcaLAfjJE6BPf5J9w4gvgcyo8MA
         yDUAYBSNlwGgCDIGqGNgQ8UpAhEycaVqBxvpy2NHbBGWuF1sdBnqwaCIve7b/ayX7hYO
         PMz+R5chp/Rhfv9XAzySlJAdLWwRhIj1nniPoNaWrR2HrmKzk1YeWusYjfkPlWHteHWP
         jqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839580; x=1798444380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
        b=SjdpMJ6BUv/CC7mj4/UzMuG7pfywBP5R+ENnFju76pC7w3AkOdblA4UEVERTcdaIQb
         joouDpsStTI69X7cRhqSL7suFU2bWLz0DUyJkbdepVy7lH+t/RUMyHqoqLs9UpRojlsh
         mvTChsc3enTgfayZQ5KpPSWBQdZvtrNehscL6k24XqH7DNIfLjdGk3C/GZkDIy4PskiN
         OvdAfrbk5Hex6rf9Ah0AyAV2NUmfAAz0CvUN62e2YCTBcgnitC6CuHd097o84kdJ7Hal
         +ggQ7BZQQZkMlLfJxtkAs7+ciweDPCHLCFuD7GZ4nqyaLEwa/miffANtSZhKVs3gUflP
         x14w==
X-Forwarded-Encrypted: i=1; AL+hErEq7TnQl9/oGP+XMS/ydXc51v9CjGS4UvCNHRdl8Rfx2VZqGpFDOffRBrNqt9W5qphXwGnpoc1j1kRg@vger.kernel.org
X-Gm-Message-State: AB4q+uHW5qjP3AGLhxjf0er4z6NFcl//p6V6bvv4AXv2m0ypM6W5vLAS
	//qKohcUXokuB/fxHrMAGs4fKlDEUvdqKifgflUG8p1M9pWmiK4Vfzr0U6EQAAfcWUQ=
X-Gm-Gg: AZFdTZcQZ2DYAmw5WHgziJR8X4VVra4ob0QYPt5MBY0Od63e1QSICoWT29BRXC0c1R5
	pvyP7rwQ2jLZjqApEXxgjJyA01fjpD8T5dbNNtI6FGL/hRxn0zfk3eW4GkuPl4xeWizk9KcZ8ul
	Xaz13026NXnHjS+VJLG/Y8FTpbP+KATuwiev2P22ToC8NMrneVGL8V8W6mvvDll0fahE3rq4jGF
	7otIp4A4ssxDFJRf+8DT2p/3yMBPMF3YUvsoA3c6aH9GhWpQDpCGZfnrB15N4Lvg8yhfapKujar
	K5RgHWowx5SdtWSCvPmdHnWjetP94kaNgT0pfptoNtt2QXlAf/ooj3MLS8GPUgQwYKCYA7ucl5o
	8mHKpfbb5h5dj48YYwoRBlWCZ5MfHSwuflFZ08kD7u0D2+uY5mo02nkD+FFCAe/DSOfcT7LBRqM
	0wniq3nWo3DPPq7QcZ70BA8dTmgn9lNU1lP4gpVwLW4L52e+BMpSY/9woEzYq+T3EmE4eynA4gn
	0Yn5BbC8IOkkX3HYcleq43jWrM0dxO45i2PwKFFOZnJPb7L2yUEgWELAl7CsIQAFZRIioY1A598
	yu1uDycSsP9qmdZDItT4w7bKE15TthU3VNcafyXxDnbucxRI3VXrVU+NGqHPhc5X07G40sV3qZD
	tFNtl3zYU4n8+Sz4k75JzWlAEReVZnPj7c7j4nxi8xbbrb2ncVg==
X-Received: by 2002:a05:600c:34d5:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdb28a73b4mr106307825e9.20.1797839580443;
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.59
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
Subject: [PATCH v6 49/64] ceph: fail the requests of sessions that are torn down
Date: Mon, 21 Dec 2026 08:51:54 +0100
Message-ID: <20261221075220.308494-50-max.kellermann@ionos.com>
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

When ceph_mdsc_close_sessions() stops waiting and tears down the
remaining sessions, it removes their caps but leaves their requests
alone.  Unlike after a CLOSE reply, nothing resends or fails them, and
with the connection closed, no reply arrives, so the callers wait
forever unless the request has a timeout.  Since commit a68e564adcaa
("ceph: blocklist the kclient when receiving corrupted snap trace"),
this also happens while the filesystem is in use.

Do what handle_session() does for a CLOSE reply: clean up the
session's requests, then wake and kick them, so they are resent or,
with the client fenced, fail with -EIO.  Wake the requests waiting
for an MDS map as well, like ceph_mdsc_force_umount() does, as they
have no session.

handle_reply() must then drop a reply if the session is gone when it
looks up the request, before an unsafe reply links the request on the
unsafe list of the session: if cleanup_session_requests() has already
been through that list, the request would stay registered forever.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop a reply if the session is gone when the request is looked up,
  so that an unsafe reply can't keep its request registered forever
---
 fs/ceph/mds_client.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4ea5982ccb2b..19dc0cb1941a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4330,6 +4330,12 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/* torn down?  The teardown resends or fails the request. */
+	if (__verify_registered_session(mdsc, session) < 0) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
@@ -7168,12 +7174,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			cleanup_session_requests(mdsc, session);
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
-			ceph_put_mds_session(session);
 			mutex_lock(&mdsc->mutex);
+			/* like for a CLOSE reply */
+			__wake_requests(mdsc, &session->s_waiting);
+			kick_requests(mdsc, i);
+			ceph_put_mds_session(session);
 		}
 	}
+	/* these have no session */
+	__wake_requests(mdsc, &mdsc->waiting_for_map);
 	WARN_ON(!list_empty(&mdsc->cap_delay_list));
 	WARN_ON(!list_empty(&mdsc->cap_idle_delay_list));
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

