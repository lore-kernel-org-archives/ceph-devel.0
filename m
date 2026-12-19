Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687633;
	b=vYgW4XQm6Aod6MvUZh7lPiFXzyxM2knC5kwTt1E11Xji7yMzMdPXxwt7g3+EnJjRSKrL
	 p00U4+0P8+LreF8B5wuZlxaJjaXV8eALZuyZl/e4VD1otmbHPWi2RDu7n0a9G4w/hWjpV
	 rIthckc0iS5JHSbHircIaVAOsjFSLUUutIaWvYGoy13N2XUi0LhTO9Ph3MHbazH2ezR7L
	 LiDJlx34iJRlPh/ghQdz7mIsGuPghIZhEfPLVicwv61NBgKJoAv/shkqt8jLCmdjtUehp
	 40VDeoHWyjAeUkUAl3Su5KKj6EgQDRsVZLK2mnq2DnpelSdP0/UBAN66+uk/2t5agaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zm8/IdQ1aX2nq/VSRSzuXAt18XHbI7y92C+/ymSO2tc=;
	b=tHBzaRTJGs/sfkF12uAGcJf/cZN4IOmddkI/ulMGvUxrGP5GFUHB6mxDPAFKyfm6UmHU
	 BIqkgaRjzCcEmjZzJtkV9lvOAFeVNvDmjMnB4B4BVziS3snE5SLgykWpbmfJ9Ah+9OwVT
	 APjsTPnvAZiyvNKnHUFkOML9ibqfAXoXb7+3tmL9r6ieY7/YxG6G42qBG0gjHlVeQzfcu
	 5LiPD1HwSKuOUBxK0ubx2XsZISqGEKhCH7HYWYKuZgj6B8n7UL8qEjTktViXdovnKWZt0
	 9boGJ+/A0EAb7zMQCOqnv8blTSc1npI/tNvGhU3i96ofo5RQmBnD6JAszLSRhgY6fUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwYQP1G;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71565606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71565606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwYQP1G
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f05bc71e01so16784875ad.0
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687633; x=1798292433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm8/IdQ1aX2nq/VSRSzuXAt18XHbI7y92C+/ymSO2tc=;
        b=DwwYQP1GTSNRgd1nrLHhE+cL7vHGXaBztKEGsfsvqVV/eGORxnL0OyThItURxNR+Lb
         Av2rRKF0iN/r77gTmFNa3t6jaZ2FJltv7Hgf0k7KDU8IBTPUqngnsHpqex1kVSWCJdHv
         bJzMpe4MADOIMRAobiDoT5wiNQAJ9SyRF7ukfxnZnCS6Kf5WYujG/H1B1YVS7DKq6lpc
         E0AIR9CVyoHWowV1zB989nVX7rUrFvG04brvp2OqOQ0JGZ70tWjGZjaSsiNdOhyCUnMy
         xkIwQ8FZ/6RgIB1cJuY0yq209KIJ2Lw/ivEX/V5D0ZhotulxXTftyesZIzJWWTHJtcG4
         GdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687633; x=1798292433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm8/IdQ1aX2nq/VSRSzuXAt18XHbI7y92C+/ymSO2tc=;
        b=rK7mhHLa2KnAw62XffrmLnuMaGkhzSy2u2Xx3gwM6gqnCjM6AABC1VvGO1JzUa5YZF
         sh8QJJO6jlgF3ffxEKsmiMMTRx1wBvJUjVgU/sjJ4O5P1B+UxjafYbh4wEmc5eGN6m4O
         xMpbaZrXY/JC1fSOCLrXfqGNAY/qX1ye/eWPy1NzROf0KUPG9BI+8y2h+zw6IE6dJt3q
         EkaKboc196MVvdK+6FWBXtNGV4pKhXxJqTVaQEjPvZyuAcXNV+d4BMwDxvFBN1Rgco1b
         ZrjTdDNg+gCLyUM8S1TNO7lXlO+c3OrwxzihwKzNQoeFbubV3rJxoZnUr3sqhcSjU+Im
         qaxw==
X-Forwarded-Encrypted: i=1; AL+hErEByZNkqwYcOSSv0UnQMuRWAjfWVnAQxzn35DVhYVA76fx4tuMP8kzcCP4gPQIo6AJ81ejnvroFpWQs@vger.kernel.org
X-Gm-Message-State: AB4q+uEApxr9GAQayjHe2I5KVIhIDDmxiJPtQc1Z7TilwErC0ZW2Ngct
	3Is9p0vS7Pv+oWwFCElWxi+i5EnLDosgfpbqO0J5rNLg+ZNtqkkUKWe0
X-Gm-Gg: AZFdTZdGQFV1gxvGC5kKzRjXhpRi0kiJPwIdY2vxpA/L9RDVyAl6RuiYo4ccBmf+w5P
	G4SWiXeYg6YiCHJXPifjkfpL2qAGyeV6zAQxMfBfiQGQZeRWuTH+XwNuTkN1SjRxVCl8bElYC0l
	iaWDpmIzzf2M21N1c3vJVvGZVbUKyLO934rdXhrh3wA/mTo9DWy7Yb++LSqSrgCgTKP7MqApG9B
	jF2EiO+us7zvnQ6+0jm/8ywVGd/zZZYD5bwG0yQNjZi6WFNPKGW84TzICvZPRdom8ZXq3M39fxJ
	FHpjjXIfHIbbd2XSQvp8VaE6y/ly+rwjkfcJCeT+WLxtjfvzWdefK+eYTKiwuSAaWBMqUGkTFuO
	Q/36WrliLHWwia784PYR7tE57RvNlVPCVSwhCEj5b5FV15Oh8jMVarpumBxtwJQZacJDcNyudvc
	j2RLzhqeqgERQAAkN8yOqOvbBdbLdvh6PeVgmHNe/6mA2UBcaCx9R/atZsD4hsQI3E1YBg0TuBq
	Ehfo8gmYenN/ll2VyDQWazUCB3MOKg302HBtv4Py0GjeX7nScRLb7fCbJoJbFBq8O7+XjNKyhg4
	bO+I4eWIMKnIoiyn/wRqUhYfAByq8UOClBkLDjKCTxztg5MJHOgRwk8eG6jgZT0RD23T/G+DT4M
	=
X-Received: by 2002:a17:903:1a2f:b0:2f5:6ad4:e292 with SMTP id d9443c01a7336-2f590d7b122mr15136545ad.31.1797687632516;
        Sat, 19 Dec 2026 05:40:32 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212433sm11760475ad.15.2026.12.19.05.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:32 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] ceph: fix cap flush UAFs across i_ceph_lock drops
Date: Sat, 19 Dec 2026 21:40:25 +0800
Message-ID: <20261219134027.3862820-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series fixes two use-after-free hazards across ci->i_ceph_lock
drops in the cap flush paths, based on ceph-client testing
(52117d176e39):

  1. Restart the list walk from the head of ci->i_cap_flush_list after
     relocking in __kick_flushing_caps() instead of caching @next
     across the unlock, where a concurrent FLUSH_ACK or FLUSHSNAP_ACK
     can free @next as well as @cf.  Commit 7af4c4f01305 was
     backported to the maintained stable branches, so this patch is
     kept minimal for clean backports.
  2. Snapshot cap->mseq into a local variable before dropping
     ci->i_ceph_lock in __ceph_flush_snaps() and
     __kick_flushing_caps().

Each patch was assisted by an AI coding assistant in root-cause
analysis and patch drafting, and has been reviewed and verified by the
submitter.  Patch 1 was reproduced on v7.4-rc5+ (d14d00a5fea1, KASAN);
the series is compile-tested on ceph-client testing (52117d176e39) with
KASAN and -Werror.

Zong Cao (2):
  ceph: restart cap flush walk after relocking in __kick_flushing_caps()
  ceph: read cap->mseq under i_ceph_lock before sending FLUSHSNAP

 fs/ceph/caps.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)


base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

