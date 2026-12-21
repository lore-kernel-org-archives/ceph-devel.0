Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839585;
	b=YJUhQ1fhBas0bwgjceL0VQ3iIiYEN1sZxGuD6lQfA/2xl/l7gVXY1qZEXqD80AC5fDS8
	 hYoB/jCllz4nn4pcmTIcEjttlSgXIIei6tAIWjWc/rstO63SKgJBsNuanwtqnJe5cjwRZ
	 oOXlRzGTxiHUgsa+c9D8elcIMMWixU9rU7giRL40+KTdZeD6JVztcqFVp7V7BKppA4+tG
	 38nuJLTjVcTnDfVa8ksEmfS7BbdyhWyg3jYAFu+sYiAOFvxv0PM3/P338g477Dwk1BFJC
	 MAKEOn1JOcJpWl+JXxado5kdh/9TVBhrcCfNY/RXtN2HnQJL0if+rzo+TdiRdmXoswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
	b=uDZ+dTz9nkmk0Nh6H0xQiOeRHEDNR1Y0nKJIaiYsy6PUMe04QlYGRKgPySGVk9T9bq4k
	 VpMkN317MztVKyLTEt3agGH/jC//qsnnCIeOV8I9AzOREKPhoQPkbRws/JTdmOFBFSBJA
	 9A5TFv6o3F16iE3olB4EnieJvIagKZXH6yDYK9E8cSZND05K1p5iiYYvEbOCVhLUlSOfj
	 2WZImL9NrGJFyE0NPxhxZHgRLPugJevwXiJVjQkBuWbW3ilnbCxJF+gkzP4G9WTmpVabP
	 c6l71Ubepc1cpl9L1AKn8BtF2oDx2ySOU9XSxGaInQZSAhL9BQcDALl6K9xQLyUhRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ByS2aO7b;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57986073DFD
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57986073DFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ByS2aO7b
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2940554f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839583; x=1798444383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
        b=ByS2aO7b6RiV1a3XuckfMdFzOnm4OXwgdmlJEoJpwTW634NWlc/7gF51sDYpqBrcSP
         RZK3VBn0XibGtqUX6k2ZVKjT0ImoEh0LEsmkpG+7JG62qP6p7JmJHE+x2AB/f9S1Rb3o
         GkhuHk8uwtTc8RZEm7BJNk8cplv83AX8GP1hpZ41y6ZLaU6R3WRIPzDjU/1itZvYoBSg
         AMe+uDLQdQP6mABJHotNq1/QQ3c+Oj/YOsYpPGte+J04NgHPf0BaeAJa3v+h2+zwc1xo
         gUa5DnSQoui4zz4ktkunLM1Rnakbwd6if/Tsd1K7suJQwqB73lszWheknEg06tPhbHtk
         tPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839583; x=1798444383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
        b=ul5D6EhblvnabYMN5fLp59oNcAzo1ZDJJ6lfNvWnp09FfIqgPHZwWRGHpkSGH1lNJy
         BlUhy94AJYfe9TWMsGz9u6ijDcvHg8k0/wcGSluMMfRgde6hFbyHHCLIyOjtjIYWu6On
         XTmlA046cJpDCWh3EDxVHZWHxf5aGWJDMNFYfNoYUv4RqqMtjQJU40619Ih20EN8BCcu
         wmgD5CrmC6bWVw+T9wd0PvsAtPMOl3Sp0pkncIZf2pq8Lg4CGfZ+AcA+3KnKMwvIDIOf
         dwrrlmkPS4NOnkfMd5uZc2+4cHbPadF13OYB1VSIpxyh3vnM9AYTQ8aQZRQnh2iPq/XG
         73qA==
X-Forwarded-Encrypted: i=1; AL+hErGDU3f6L+bwZdW8EvJpEYwkR+s8HHIQR72hL10EOajXVRrDbFEyjSMvVL9mikB82jSCiDG4jROc7KNr@vger.kernel.org
X-Gm-Message-State: AB4q+uHekyDpP8HvYAT7gmI7MXYNBjeZEbem60AnRoO75ZVJcKebFNVc
	f9e0xtpeOfdImqSx2/9BG1I4i+5bbeqXiY0/OdDIXUYa4US0AF5r8oQjbn2dAmswaxU=
X-Gm-Gg: AZFdTZfvxFeSXg+ykruWTLkWSCzBXhWHZNpVFQO6qJ/TWzopU4olUd33PAw8j4ZNEiJ
	MiVwhjKVM9yt59TKstRtvxctLLZNVYglG9yuLPWx7zHl/1WYqioPRoQ6M4X05ZB6dKSaeLFsQ03
	pAyIANFYGiczt79eyResmoKGUtMP30UX2Eopw/tpyYZQVKK3Lb2zujpDmg1TR0QGA+nx1gNXv7E
	sLsgDVpmPIKjy7LMKyts82rLV76yfHGaoXWrr5BMc09o6EpRKP3bWDHC0CnCv9gIY98HdcCs2oH
	iK3X5mKQ8nomiU19z0kLZFt1AkQH9Z/llaGA+hXVz4OLOCcxbdb46+8TlGEx+UeWlz1VEpBjGo/
	hps8HQ0rGXGhWBdu/MW6heoPzuBatE8VXNx5Gk7cLkzNC7HgV1y9uSwQm6V9KlRypN+1fUmi9kt
	CM0oO306eAW6VeSsoIHx5kfovkVHAIOepcdryydip0NK35eQ7oD5UXU9/x+l+RxgXEkLcjHHRVk
	z44Mjf/b+b5bvOwEw0ARdoxIzwibiAJdsdxsgEQr49T8LIosQ790cy+a3AWtMurX+Taeq7hEA3b
	u58ttIQGJY59PrAlt2VIQf5jtCvN2STRhsRcCMH/DKYQHkrbGOYm2rVEKI2kw3MG6sVYGaPBc3n
	mAKQHgPdCGzozakLc2iuWHc5aJrLt5md8I7SGsbft/OdX7c4NYg==
X-Received: by 2002:a05:6000:4206:b0:4e2:720d:e7fd with SMTP id ffacd0b85a97d-4eef7292d3cmr9511881f8f.45.1797839583294;
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 53/64] ceph: don't reopen the connection of an unregistered session
Date: Mon, 21 Dec 2026 08:51:58 +0100
Message-ID: <20261221075220.308494-54-max.kellermann@ionos.com>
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

send_mds_reconnect() checks that the session is registered, but
reopens its connection only later, after dropping mdsc->mutex.  A
teardown such as ceph_mdsc_close_sessions() may unregister the session
and close its connection in between, without s_mutex.  The connection
is then reopened, and its socket callbacks may use the freed session.

Recheck under mdsc->mutex, which __unregister_session() holds while
closing the connection, and reopen it there.  Abort if the session was
unregistered or closed meanwhile, or if the rank is gone from the MDS
map (ceph_mdsmap_get_addr() returns NULL).

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 03e4750e481e..03df4ec4f409 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5568,10 +5568,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5694,6 +5707,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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

