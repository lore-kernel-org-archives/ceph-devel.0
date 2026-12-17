Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526828;
	b=qcZMq8owdXDqKbAWBhZkJ0nyz4T8xBUxXstm/kk6ZgWO5KurB7G0Nx8bnsbSFBvRfiHB
	 qlgNdXsetRaqjjPBwov6TCqwVTAmWuM4bO2J4YsMnwB3Mj4cgCBbEU8zen2W3Gl8QHLrt
	 ytYR7+clkA7UpU5HYujauxHgx6n4GtFWdSeYEiiXQTIiyIezRcjx9wF7Gqz+JYwXGZGD6
	 QOj95W5yqz8jkHvWlF2yiREOisGhvNx8ZHLMGe5UDHi85ncsqzZAtTTj4WUKnoUzOKmPG
	 o2D5TyUcmvUxtOjtquhIXN+dlhwb0vN9rSBs8GYgVV+zncSeSdImTPcJMrvKMXgMXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
	b=XRFo1TcMAlauZArNa+w+agw7CLW4enIgEQKebihqg4BgGVxL9sV2mQN49XfMNdn3mLTg
	 o6f8NSrELpBFJbz4rpWfDh75Prjg8OP3OCOLBCfwyLPCd+1tbXR7yuFxhNy0bwNrTHhMD
	 BFeTHNFt2rgu0b3AGtCj2y2SCN9lvxiniaAK9nHiWLBfBdw/wRQ/PreniAl8xv8uEqy2B
	 pFbKWfQc5mxJEIZeGdtVgNCt9F6weWssZo6RbRVm9WTZ8cQjka78t/vElAesfja1Hud8h
	 nIQjfcvd01W0u7pWQ/PkUgCfg89LiPm4S+GFjoSRxqrkzSHzdOCXoRIpinIHh+/Q7fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bt5K2SDV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5E1606A84D
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5E1606A84D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bt5K2SDV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so658726f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526826; x=1798131626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
        b=bt5K2SDV8OqZUL7Qb5MQPBJ+xOH0aoKiYWLC+/0n7Ae6t3zKBKY+4VYrPhcjBDyZPa
         NSP2DmGN13ApkHG0NGT3ei74RcMEmJXs4AWD/Hjl78FfJ3eXWu+xysm3rLdRmnFq3CqV
         C/zEks+C1pwHA+V2BRH96KyBN/X4SCBwFCLN1n/MGDQFDmL6SGHK/r1EIJ13Xv3PQOMJ
         DG/AktcUfN1lq6h7HWmLwMp9x+/NZtNHy6+9B/daaa4VhVIkkjI2UHrA98dDlTe2xlv3
         DvcRwk/yCT48TpDeybuO1ukN12nrsNvwqfXp0NHWauIadA8jQyDRp/N2H0qF3bbDLVaj
         rnEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526826; x=1798131626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
        b=IAP9+c6OAXaIrHGAJ44Q9HysUUWY+ZSh26zgcHI7gj4/VCl55ncMLnjWkWvLOFtdKk
         Gc0BQ/THjuDVrXXSRY6GFr8rHXabbclKGN9P48GTC7EJaBgDS+oBAwwxs7OgpHfjMXiu
         3ViOLQp8pcfee3lCP/33qQ1fd9Rh/BCFm3L942HDod9Bjqg1lv5cpKu0Fu+oeFEBDNQL
         F17lRtuOrYPTBP4VF7OBIFk0ft24YA3lTro8jZ/DjDI9hwB40CJJsgUtrIYpJPBDDh4e
         MQyFL78HCwm7O5ZdLnLbiM4YJY9bWWRy5WE71v/IrMfEvTUhmC8msy79aGXY2w/BhPes
         ryYg==
X-Forwarded-Encrypted: i=1; AL+hErHF0//+pv9xummj/LMT8Kxx/C6J6OsgNUBrb8hFeCq0UK1NYpgT+ZZYcyLzT0LZ/MMq+gUDnmfxvy+P@vger.kernel.org
X-Gm-Message-State: AB4q+uEIw+GJdoNnl3fwJKxWN1O2gQNaUYZlsZ1qlJnisVDDT6dIZHDA
	20VGpOqPxR0xgamBgwXA3F0NfqXJs9zLy9DROFRxnR/tDhgahLBWsRm59zuGgXH5wSs=
X-Gm-Gg: AZFdTZeOCsQogtGmxDRGsRtIl2+7xtaOT5YbGaYVidc/K2e8TtKtUM/0CgwCjpXDqF3
	WFFt6WVZbArTBIhUrlcIMPPNxYrErMPa7SwkyUQ/dV8bOzryYSTKBX0XtUwlGxYaaEOWP4WWH8g
	UpU0VsF0rtXrnH8RCsubXJhZVFAU/O2UBpdDMs1mFvw1JaLOHYswVjL0Rf2i19OtOp8vWkIBKp8
	cY9Vu1yuRsPWAbv/macwq0WVZ5U4g4OrHGb/gT3tOJJSkL8/yNmeQHlqhvuJvLl5hRN5sGdwwEJ
	21opCPFmVGIXpt1jw7/sMa6zd7gaJydJO0WTFg4TfG/Vr2OPwgguDjMZQxIkNLAUA2nFiSA8mdx
	Wf/GMZCcllWWTKrutAZuIDe/J/EAHq598dfXUGWPgKZMdD1PeIWQ3Qv/cKHsfc5VLLdoovAl/4D
	3XDikZs9QX2IhNo6Blsg9ADVJULoKEVZZqz99JqBOHidXuQOAHz6EAOmDffhXKKjFUsQnwd5aGA
	H193W6/53M9+71LyahVzQgSAsLc627SK1gHP6GiykIpDj9wkZU0P+KGC9iieE4mXQE5vfrM8Idp
	Sl4LbpssfT1iozzY9t7eTUUQ4ja9sKTDvF/X8wyNyxZI3qRUZ2rwH6JXtYQSjU9UJesxHoo+8VJ
	+I+IIdpemTvWtJmQPSJBMGKnY24V1KQ1qDYnywgTfc4u5NvU1020=
X-Received: by 2002:a05:6000:24c8:b0:488:7787:469d with SMTP id ffacd0b85a97d-4ec1cdfb29emr5517121f8f.25.1797526825926;
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 26/43] ceph: don't dereference a cleared snap realm in async creates
Date: Thu, 17 Dec 2026 17:59:38 +0100
Message-ID: <20261217165956.2732454-27-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index f81995ed622d..6d0a563b107f 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0

