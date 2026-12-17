Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526816;
	b=u0eg6OTU+62x8yF4PWke0teFjrTx4WyfB7F0vmisBK1wDj8ejYBkKuPjfbDbH0OVjst5
	 ZvUC4UwUi5u7r9GTqWUPIn0fAOmRKirGRcckslgTPyh/cng2VcGTxs2gsrlW+r0vwVLSE
	 jYBK3tLbfTsrPSNXyEpNZ7SHGiyY3OtHrEIlLT044ysPbEz3VrwfxWjK+2xkXfGDXS+nE
	 tNBbP8hbiS5/a2/vZdQepIL2lArTaxMp/LXgDfkU24HD5Mo3FIjR4QPsbJ3IGQhtmuoAF
	 7Uk5xkrJRMW2S4HxYU8Re4rHxt8ApbcKyXsHikbyH/tc/MXSWiwY0EeyzKNaRFsedOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
	b=t6rfI2901kgKjjJIYaaLUiNLQI62LyD8AQSJGoN6fvhEDBkUfxlND2+Cuf0vNVMetK6D
	 i8jSS6ANyM0aSWkMpLI3LIQc5vgyHWUF5PKmlO77ELNX9hOG8GHwjSF5qlIoL4gelmCDp
	 omgvxTRVHyxZVvktZVg+1ol1iMZznsPn7yZU64N8jUEAll7sVflSFjKK8ZVC0TaqO3kfd
	 eM1+pRaQABDoGj6m6zecpdPlrMOjL34w8Nh3ZHEzCsMa34mOt+nyMkAe6edttj/aE3rN1
	 7qdDFSZ7Wgx0LcHauvrvMaSbRJIu7Ic71kl9hD7JqqSrBKL7JIASPV+W0sJiK/eg+kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TEt5rfX+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC6760A6F53
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC6760A6F53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TEt5rfX+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so10035385e9.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526814; x=1798131614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
        b=TEt5rfX+y2cezIdm/gAXyxBmPMmZlaLRq0ZxPnU9rEmofL0Z452jTCA4Va054J8sNu
         mi0QEwW01CoXNZZZtMM+LYNRrr9lFPb3ZR1IJ1VYjLcnBGXaOrAXrr1hCU20JqdId+kY
         dpUCkV+sdJa3uKgn9FfOssslS6zcNh/IUe54Rm1mJDqffrZH3nb4Rle0Q+Kw9qf5OJpz
         TxJKuRLNFWoxzULjRmHuaOb+RHQXPpwyRPKoyclSAfvWf48Fe6AreVFG2YOaNJkBDpCr
         aNxdKAfFuqu+Xq6Lp2nW51nY7stOU9fjVK5i3emL7dW+cTOo8mCEUJjj64oPYo7A96IE
         d+Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526814; x=1798131614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
        b=f4QF2Xu/AAp0A1EBkixRD7AL1ZKXdeanq5nS0gDxu8Xhjcp0jR1qsnHkeDZq5gW+d4
         kphs8YiYuqpm4/65S42u7pzAxazQVbafVQnB+0Xe/p6qfHjsw3w01w59co27OslgRlYW
         wCqKJrvLFQiMi1GM+q07weUdbmAur/DsGUwCgLkxCkI0SJMZMoMBT/P3Ao5rsY1+6/mJ
         UEHOWaikatgh9FGW2vMJqxrUhlcnc8ZJCiGyWsy1JLXQaGeoqu52tSlP5devku/UY38r
         Dsk7G2SmOhTzK2vc/FF74/zaFlF2nJUjuxCAARRTM4ijRmkfT1l0GuEWR8CVlup4wNZc
         Qx1Q==
X-Forwarded-Encrypted: i=1; AL+hErGfh0LD4yN2i/tCY+7ajiM2nAIayXNuhk3eH39xkPiHt//jHlJdKuOUbVAtXFFqSiXo3DNkhQvQbTPj@vger.kernel.org
X-Gm-Message-State: AB4q+uHgJqAf4tf3N0XtV6bwKsdHqX7nkN2Qe0o7A+ChcYjoPd8wDw/D
	jBeJMmOc3T2HvHB0GbB2xC7ac04w4Topa3mNCb3pK5LLqCbpm5chv30XNdJnx7bcb9o=
X-Gm-Gg: AZFdTZdfAgtsa6O9FZAFlfZdGwCSFkg6xB344aAJjXgoA4CZmd+rH9mvp3F/SxwLVE9
	BOu1luXKDUJC4dSVT7jyOMSeDcY9dY940JdSbemxxovX8FPXlbR5B1spVQS0YCRbuuMq8sg/xIN
	i9WzgF7xt9eGKeCH8UWWT8rCCMsrq5BWBlE2PIzP08017vuUvrUwSAv7U8dXYCCZMQTDyyBSr5N
	xxvj+Jb0T9CFsEem9UgewytUceZ6HMaIn6L3SugRYAbGGc0PZlMSrGSVpl5IXOqC1NkV0LsaNMY
	PkEXhL+N9al7k2NQcF2QcFRuWqm05jbkxSu5/TuwSsq1am0EtlHee2d6qlY8jSnn6zKFeYDswLj
	iGD8I3J581SM9n0Iehiw36UyDnF6Iz8c184dZYERe1eRRkzKQtWuhTn7FGv/t09YTABaCzh5xWY
	12CaTr1BJRzCtSaEss51j/rGZDEczX9QbMqdVy2o7vBHgZIPZdojLFf01OZuDeWNEoRXoiUV8n2
	KuvMdfhDJfPJNM8h6e5tC41+A8sIXYzvjVXpqP7UJVwirxF6cQ9cIBD4nv/IYDqiBCRxDh7PRSh
	22U4VNIV65cL9Xa2rEGWU5x6Pt0YTyYjel3clfPOMBPDrYuKkh/2NkcItqB2aCr3BPjsvdT63dM
	MKTP8seNN1QodIxI0a+6pNiFaCp4PTEav3bgRa7ixPJHHsdVamx8=
X-Received: by 2002:a05:600c:c173:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bd9e0b4a18mr36644375e9.17.1797526813895;
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 13/43] ceph: drop cap messages of sessions that were torn down
Date: Thu, 17 Dec 2026 17:59:25 +0100
Message-ID: <20261217165956.2732454-14-max.kellermann@ionos.com>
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
index 09af6e8ed0f9..7bd1af393a0e 100644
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
index ff9ba09f3b59..ca2814c29638 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -633,6 +633,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

