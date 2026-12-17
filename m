Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=FcsE08tv1+G7r1mqSGrtlzSx0JEbU6P9tqofIHxAYRMdzjv+R6I6vrypLR9RWHmmtVpr
	 /0mifap3DiBilr681/c1XZfZrw8kQXEqePgXPMNK7uU+gLFkEmtoW7A+i5ndZQBX5LGV0
	 cAV8CNnJjY1IaI6DOB4/wvZCbsgsKCXCg4dlQqgJ+J6SwO3oTlotJfkaTytqzK9bKsv7S
	 mY00cor3CDuvLi00hALMCaMaOrsNKwjUu5/7KW4UYSgD+zZeEIVaIMGaXpuje7CkZPxKS
	 KMcibvxlVvJongAzSCN/sE/sqcVveiAHMZAxLTfMloXxGQxdyKFPoJndXxCujE1zJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h+uUsVMC73B5bDVhMeUidWQJzyOmlyhI8MBxaYD962M=;
	b=KRrhbIW6kQJNrwYMduZ01zCQ5oVmVrk+4evpYrUcrHW8rJ7lhY1ueZKjOekTPL+ku05y
	 kI6qevZs0g/ONLOFHTD9yxTA0kc3tGH2ys3ig+CSCpidkNWofsX0KLSdGmk3gbf+RIm+U
	 0fm8qdwu5bv1nEe7O9FTizDsN5jjcXBnsu4bl3Fzz6tLCkLptBDN/fcGqooMhmNU/n7Ic
	 EkxbEEblKx64M8uY0+Qe5l4k6j7RHviDKzyiuBfxzhUMNwpPoVzLtswnJd5/kZmMz+aQ3
	 Ds9m7e8nMmVjFRLgB/Y12e9iD6CxesqDtvnFRWr0gKPK7V+DQdMl1cK9fgS7xLniiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CAtj3VXP;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B592A60A261C
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B592A60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CAtj3VXP
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7434145e9.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526823; x=1798131623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+uUsVMC73B5bDVhMeUidWQJzyOmlyhI8MBxaYD962M=;
        b=CAtj3VXPs2UgRHgoQId51CjB/REHnjf61en8BD8STbRf8FPkFElOeqVKcnzgYK2Nlh
         xAj6ZIRb4683aRcDYs1l7gUAezK5ijCZusFHKMwZieVWlsvy6M33fuGvNcgyoqKkMuHa
         pKV6wV0qCH+JzDsz67OO93l9eYg9bKxn89O3zOGvp6ANE1CE4i3r2MZEi1/VOHBMVCSZ
         kLTKGzlYnROW2oddXFne0pLySW/djxeBwEi1q3Y0kl4xEJbz6K3wz0N1cczLqxJ0kuCX
         /l0vF1y5Pl468BI6HK0RCymQCFyVksKGdFEz3re4yqXg/ymYfMVrwHfBMQHlDzQ9E/gv
         1oFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526823; x=1798131623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+uUsVMC73B5bDVhMeUidWQJzyOmlyhI8MBxaYD962M=;
        b=X7SR/iGpHHTRfMIVpsxY6JFHCKz89DGlaNzkDbKf8aL3sWx0Ns3V2sKiLdleQ0ZHpH
         kEoA4NDT770e6XNL48qWwsl6V74JywXpdQ1rZcTUDPI82sru5AxzEpg90ierTuAMhNCf
         DmXUVA6uIpvQGuAVDq8ar2y6kF3px5mVzP35LXgmf4Ukr3/b3vtmHTGlWKMjOwH5j8DN
         9gaHxcmIbfZOZVHnTBuTlrt/us/QtcTcHaglL2LnXEshHRoRWsrl/6VeIw4W078roz5P
         7pmIBDcYFWJIzPj6I/M+LoOPxwI0braCGCe4C87+lZ46A54Wf72pHlHNdTD0OMy3TV/i
         sh1w==
X-Forwarded-Encrypted: i=1; AL+hErGPN86jslec38JvYGw58bnwxt3s0QXOXj08YZ/J4uW6i6jN+wKouHatbZQRY0J+kvBeKN/050h7yn2+@vger.kernel.org
X-Gm-Message-State: AB4q+uF17SL8eJzLD1J1Ls3rLG9/r7TQ2F8EERI2vKnP2c7aWnVsyUX8
	CA0+kYYEJuTnQWeiqK3kAr4l/fxPr49WcbZJCoj4q/rEJItzfszKjISeCsphpjaKR34=
X-Gm-Gg: AZFdTZdTlYA6sAI6v3gJGxA233alw1aE8Zf/hGKmQwIZHzOHgICHARWbg2NDpUscqVx
	kp4meyde4g+ijA9jSFQLrhWsyolehow1oGMXZWsYIeZlvKglYAL6aEFj0lekt63f7ZMpklcJhnh
	/MKZqqhfj5H+lNO4KAfrnfXRrHTxZgew0zsVJfP8f9QqNAvYfemDu2dFw47+u8bdXiauIV+rtmM
	GAonIndoCdvEbCz/E0bi3t1MLbsaVAy/RZxMC8BJrCO/Ntc0nhFhI8dSgw9ygSUeB7Appl9FDUG
	xW0GPV8nUe9DYJJbRyg0H3A50NL+5iv9R7eyM6g/5XB/s+XaRcwh7pNfVOpjhFmub/2ZKJUu/c/
	8ShI0l8IOPZcplctw6FU0MtJ+rOUMj16KsIAHlRzz0Y9NoUN1jCKAA/Og2clbUlbNpPlQTuitCy
	L7alzd73xtE0cDPSFVfkwiEUZaj1uANNb4c2xj9xdpyQnzOHWjnmrtFw/SZf99QLP8wYe3YzNOw
	8B8U1MySeET4RxJ6m4n7y5xgeL12DojV87HZrUY1roiWnLIDz0WD+Ckt5ciCEgB6IfMoPIKtefT
	Hg7vDVPvSlzlG02fSZeCfZTIE70LunAUIoonYWzGiEFQrvFXIU1sNtiPkpD5xuP7e0Hg/e2rRRF
	K0yeovPX6UJSKgcisS7tMUmNaPIU6fjEXC0TEuL8gK/vQMyGos6Q=
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd9e0b0e20mr42092745e9.6.1797526822261;
        Thu, 17 Dec 2026 09:00:22 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:22 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v4 22/43] ceph: assert s_mutex in ceph_iterate_session_caps()
Date: Thu, 17 Dec 2026 17:59:34 +0100
Message-ID: <20261217165956.2732454-23-max.kellermann@ionos.com>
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

The iteration keeps its position in s_cap_iterator, a single slot per
session, so only one may run at a time, and its callers must hold
s_mutex.  Let lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 025dc7e812b9..839c287f9bdc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1997,6 +1997,8 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	struct ceph_cap *old_cap = NULL;
 	int ret;
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(cl, "%p mds%d\n", session, session->s_mds);
 	spin_lock(&session->s_cap_lock);
 	p = session->s_caps.next;
-- 
2.53.0

