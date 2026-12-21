Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861006;
	b=xvA9Y98O4SuKwUCTM8bIs5crwH9QdRON3aIHo1owCVy+wULhl284qQJteAZGIe9r1aln
	 hpV3GLI+xEVLXViJHb4cOcPvyjnH+14wZim+bs4S+BGN03T/PSA31Eg3XNTd8WKvb1agT
	 T0KbO9nqeVyNd8X2bDW1MolKTzDOpKDyKmRNe5bXOmTjxIpz8throN8SCeO8NX2Bz9t0S
	 7Chdy6ZaDnL0uWj0Eezhvk6A5TLvH1jU+TmUc5h5FipYvXwDm2CNR9EWWUXvugIuJDlN4
	 2WbYcCgXhiTzZw/MAFvLpW7PHEwMxwR56Gyl5TwJAKQ4nVZYB0D6q1fbOMde4Eo5rTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=StHG79A6nfwHJsy76SntY3VKZ4V/X9aM4l1kzBCJaAQ=;
	b=4BwNlU2HHCnIJ6tliCJ5M+mNzfJEyaLhYhKwWkidVN34ETAAVStE8AvQyoDYsNO/bYPG
	 Tffx649ozOGv/vLTLbmOHGoeLctA8g2OFzpu8NQ7YAJZEmnFNtAlbDPoNU023EiRsYZVu
	 60tIhZoPY6Ohww4l0iQeriwEQr/ikkluim9UY9cJr/OySIX6ATs+nkK/dk2ODMo+UZB1+
	 upnZPIa2qGkbyWVyER17YsjmpxlyvcjZubiNSjWrVAkLJUGN7JxMXq2iONtntLHMC+b5c
	 iV+4zGl1tZ+5dvPo2kttff1ttO3uH1ViKqSOmjyoEHpyY5l08SXx2kCX9xcPpuJfz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ibpKmx6K;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B759606A333
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B759606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ibpKmx6K
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so5425795e9.2
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861004; x=1798465804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=StHG79A6nfwHJsy76SntY3VKZ4V/X9aM4l1kzBCJaAQ=;
        b=ibpKmx6KoLS70oVBq0Ea/WGpa1Bc8xQZrd+UhieRjPq75PFIQDU3gmykJG3Okptu5x
         2+wtfKu0Xfirx7YN+TUq4fWrLESeY8Pz69DESwwDuEGQg+sKLfFx4h+Oxwn5JiwOOyhp
         GoXK4/fIOfDA1oEaZc/in6bALOfRtqQJplS1elQON+JIEd9MWaiwbW+dSLNMDpZ/e8xu
         mZC8hpE+Dvlihzv9+B2ur33WKvG93ly+uYfiI8mKzQTyP66MX1QGO3zMAjS6RmbBswkX
         2XPM1cX3UGOE1BvQE/OmSZPKT/y2Q61KKsHr6sMGVf6LBEDXxP1xR9cy7kfujj2zD60T
         CffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861004; x=1798465804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StHG79A6nfwHJsy76SntY3VKZ4V/X9aM4l1kzBCJaAQ=;
        b=z8TkAK9ElVoqs74E1gUeQiPTT9QkmjU/yGj/KQpHqPd8j5YX3wPqQNoKWk7PzyxGt4
         MpIyaQ9EqmKTITYVEXHc5j7IMxK90L4VfvdLDtzjJ6EnSZ2zzxBubENmqy5EOPa5yFoX
         NMAsppQUigam03qc68gtvCq8PPfVt9Ll7a5gJqD/mOOQ2Zh8PxohjhOiF9RCRgoS0yKm
         DFDByQL0uiM9JWUrLMTuAzbR9byqhKCEx/UM2lgvkRWW+0AFlzwlKwumWJuaJ9doMHXA
         s7qGL7kHqqz+z7F8oI90sC2jz7yyPNvNwYgXyt0gFhrlYpJx+5Vyi2Vs+lhT1C3yXV7l
         p8oA==
X-Forwarded-Encrypted: i=1; AL+hErHigUUYrMnQWvhqezMYnTh/+oFXk6YtpJ1eKgg213vb3qykyN9C7+Zqga0ys3ZIi7/9mSXJH/fO0fFb@vger.kernel.org
X-Gm-Message-State: AB4q+uHE4CZg/pRtYJMRNsiiH7xSIluvnSb9Q6ar6lnubgb92KbNUMDy
	69ZN5jyzWBeqhuP2N084ltPxs7UvaTbVRTVStcuV8e9S44grYPODQbLqpoM8WUmzhR0=
X-Gm-Gg: AZFdTZeG0m56B2Ea1hF8SpofQBFR6d+6daiRI5OZd2yBsdJSPYFMv7XQjmRZoPoFeOv
	qyi5StB2BGaU4BBNPLL3CqdW4SH9wT7K61d713kGm7W4hI2zZVHq+wiHDuGL3kbjen8R76CrImo
	PNF08CPUR9s8FZM4yn6hXmoYVanjENVE9CvilMjEc4Y7AXTsFIVXkrCIvc/w1bVPy5jJd/hF4H4
	mWwgYGJtozrV6ArojiXALBCkShE5rfvFnJ701bapIoHXBB6/NMutO9qjOJs/V1ooNRiPzXyBB3r
	ySSkwClPG63HCuVD60iw6Z7FZy1Jq+TvvjUMc4/UjCrNUsMJCyC/UxAD6qmnB8uYy5/6nbRWrlR
	NqbJMPLuKSBxQveGEbCWg3wKXGz5XGeBNvduHCl7Dk8yx6Th7h9lmcHr/SbIiPx576mNSxYCSpf
	usT+IQQN9ruCM1lzZEeO2BHzz/P6oM1dYmNA8+dxWxuLAnPC1L69Bfb8yUCIPdnNCRkI7HpinjN
	PRU8MAnHjAW3HOq6CBlcF9CI62/1fPJCtTe5t06VKxSO+ADQbrbUudVCrvG40zFtuIaV+YRWqMU
	eP+sIQMoNETUSIdfp8luQC/qJJIp8jaBb+UZGJZZGGD529MQc90R+gPulw6Ck5X9/hTVanXHxp/
	iTRkAF58PWkiqIZxdlXcCF0iyQUVwEkLSuJESxl4TMMWhST41b1M=
X-Received: by 2002:a05:600d:1b:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdb2e49a36mr92597055e9.14.1797861004422;
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH 0/3] ceph: clamp the MDS reply result in the async callbacks
Date: Mon, 21 Dec 2026 14:49:55 +0100
Message-ID: <20261221134958.810317-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

The async unlink and create callbacks pass the server-controlled reply
result to mapping_set_error() unchecked, so a bogus value from the MDS
triggers the WARN in errseq_set().  The first patch moves the errno
range check of ceph_mdsc_wait_request() to a helper, the other two use
it in the callbacks.

Max Kellermann (3):
  ceph: move the MDS reply result clamp to a helper
  ceph: clamp the MDS result in ceph_async_unlink_cb()
  ceph: clamp the MDS result in ceph_async_create_cb()

 fs/ceph/dir.c        |  3 +--
 fs/ceph/file.c       |  3 +--
 fs/ceph/mds_client.c | 10 +---------
 fs/ceph/mds_client.h | 14 ++++++++++++++
 4 files changed, 17 insertions(+), 13 deletions(-)

-- 
2.53.0

