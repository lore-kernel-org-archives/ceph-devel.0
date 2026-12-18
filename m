Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596752;
	b=5A3NOGn9RJdDPS4Xg6R2DhdIxKJd2dx4kS53fmQj8Rzz1hBtP9cn6GhfK9/0g87rZtHb
	 EGhXno9pOoAcMo3aRoWu5L0XCo6uB6fqBGMwr+EPLfm5kIty66Ck1936hMGCOTw3QB5yy
	 hGx5ZDH9HJoEaoqi45nplttF4pTY+q+BwjDj6xD15wdpIniH8n0wIxXV8e4aqtX1uPOGn
	 0UAfv0KhQH3RX79RYivz2p1piNaKb2Hpduxji1dPbOk3hXq3NJoc97V+N2O4wEHkgJldP
	 gtBfr4Y7Mof14flZd4ZxucGwcpY+hxVuAQc5ZmrOFMe9SJnt7teNWLSog8yLY7q21RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
	b=HsuMgGiWgRoIQe6ayOLNqxN7Ma2YBI3g6KwZzANqxjHkJOw/i00qr1Op3BLLjY9rlQzW
	 MsUIsamK0B7YVc8dnXhZJ8C26HVmpPUO6UrI3J/WNKmUF98gdPHWOHBO7oK9GrWsQavvB
	 qXya6JP1rpoQgOg99C/aaGfIdtgaWBTwPvdIVhvljGwLz2gPMswQaY9hqB1QWzENH3piY
	 +vymUbBHFlBwxW0V51Wgla5ax0L2dPYd6Q2U1K+3Zi4n5IZrxRnlz5WrtfsKWR7CCL0pL
	 ApCBC8jFw0Pym5bQI4Qure9uXT5LGheVxirg+Xpo2UEp3vKuAYxXeyr7tuMuV/ZYDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=JMxkXQm9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5359A606C957
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5359A606C957
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=JMxkXQm9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso453532f8f.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596751; x=1798201551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
        b=JMxkXQm9ghYJs6aahGTdF9cG7fPwOiA/NlNyOH9ZN+1z1RzVYTCxXqVj4EUFekwdCG
         g9uIB9Ag0bkWoqfMuUEzpVKyyfCAGldm0Zp/3uhflOSABzSS1n44taWxroqs9mRghKhp
         VcnFLW8rqSiL0P4+4KbdfirYs3nS36dlWTxmf68D7mnckeQWuVaOYYncgtdWQq7daAKo
         YT5GRpQIoMDJiyZqxPd+AzBc2Pp4aoRKubD9XrmWSHIHI3gDtBYppFhe+AhyUx6m23IJ
         VWBuuua0Ru/TYUUOO/usC+GycQi8yPYZsEV4EHGV9BctMvJqcE8EjtgEc59QMREUcQ8w
         jqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596751; x=1798201551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
        b=YUkIJ7KOlcNBd2rOgE5ufw7o+a1G/twVyEMAbNJMWkqY++2/JOhnHORsS2c/9bY1hH
         bKc8tuunzE2soAogndhjL8K8xgUUp2BrvtrKxkBg12jQ/uLckVNPRzXyzdXCEnhpk5Mr
         MFys1hLPc3oyXGwXJPa2RppsU3UlnMz8hGgo6B+a3aWYmpYej0bJo/ICp2VPrGvJybk8
         PRsqWny/Zkq5VbWpixdK7KQ5CGdDPUCFiu0dSTFMPcZ0780bqaN+8G2PSmfOrvL5VYAc
         qp+n1W1kmFl6+zwNA1fW19ZcruJuTgA2rMmhLVFcEsbqhsJlPkAZLkX2N6PobkEVFN8F
         qk/A==
X-Forwarded-Encrypted: i=1; AL+hErGYtojMNcne0WiBICN3ebUN/oUgIgVJQCpgHJtkZf0nIsSAgsmqtJXl34mScPwrxcXLAPjRZVEBpHnr@vger.kernel.org
X-Gm-Message-State: AB4q+uE2K9hO2fHuXx92EeoYhew4SOccR7Byi3G34HiY/nSCio4FHf94
	5fjazvcyTew4JBKiMuIiPJGAiJnKgk/TowrYuSAJhOGUldlvMwB97Ced78oKYVUYXFM=
X-Gm-Gg: AZFdTZerCVWB4A34ddi5YRugd8j37sqGI66mUane2JNfCcETnR9W3TDLyIPLbHpzXr8
	jfFiezXIu+d76xOFO58+M3qSfLqq3RLKeq13xMo1CFbY9xMNLfURq8zQgGlU8kN9JATcqMw6xtU
	mYbghtazmYVy/Lq1CvK05PHlgU8/edGOeTrZsHlglmFEM5QN+Q+La990YB5RAb/TjjA29SMTnNf
	mr40zsxFncA3UAVnPVWA3GmfAee37IFDsk1O1B/4xd9vmLengdrTlGnr9Nk4LhtxDvNJnpzxdvQ
	Cjs9r8CWjwER4ZRza1yDUF/ylNnkMBJaWzFhma4R306e8GZBlCSWDCd+rtysJU3zSU5VVn9yiTW
	VinSMQ6JdCTAUKdKgBUlg90RPxrr8s1zqs3lMaygZwQGkDNXNM0rGvGtQAGgQk96UsoTamPG51S
	jU8nB5meWpBMyn0zdQWAid3b9EuTUFIpspR72czqgpbKzzMkdyXe36DfKS3/B5aGjP+zFgc4uFS
	8dFK64f+/FvIHBN1ibXucpffyseefiPZ/UmA7zwZpOAbFIzYBJLcWBRfa1KZ8RHf4WpgcXfAw6w
	Q5RRyhfh34UNtjuXxwqhj/lOUnJEkBZoaZp+9xjXuO5vJ0ECrKMqbveNcRBOYn/1thFcdpan0hd
	Cpat/eBw9ou02xZOZlOQlQBMpgQDKqxQv6IwCzsjvbHy/ljmhOys=
X-Received: by 2002:a05:600c:3510:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd9e0698f7mr89611055e9.1.1797596750754;
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 24/51] ceph: ignore stale OPEN replies
Date: Fri, 18 Dec 2026 13:24:58 +0100
Message-ID: <20261218122526.3429257-25-max.kellermann@ionos.com>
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
index b0716db87ad0..95bb6d408835 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4584,6 +4584,23 @@ static int __decode_session_metadata(void **p, void *end,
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
@@ -4790,7 +4807,15 @@ static void handle_session(struct ceph_mds_session *session,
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

