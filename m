Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526832;
	b=d6vKDV2GG0NulIwZac+dajYbfiPskoCJjUc0UxUviyXQi5SeowMRZM70Smst3Ohb+jae
	 ximaNacDtg6mdu/dojSvo1Pp3ISqmq+UIExH9Jg8l0n7DSaeVMV/Mv1EV/61T9wl1aoQY
	 LIWWmzpcZ3rq4V/9p28dB3xN1EYxaoX02g2eHEjiKFNDjiPzOwjJZEi+3wMJ7Zuo5+aix
	 s4KlQzqOmNVBbAFCm9vZyodYvchb6vXSNC44QKR+jggmpgwSx+RJjMeaGlQ2H+y6nWuRQ
	 pWh49LJerNPGnm/78+d7YB6NrAMG14yxXG3LhMKxQsbLD79XRiwA0kF0QiahJxK9yUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
	b=XRJNK4Kz7jeGiIf2w6+PVcZdoLTmUqRFUH21lJne79lNCfVnQ1SbzVmDqrxI/A7D5FpV
	 Z2ZYSMks1whb1+U5c3aWS+oTHW6EhOM/DpJAtyzel4H7wUvoQtomPXmbZIKzQrtcWilYo
	 VDY4IWwLoSzMO4s4woYkp7Q8ug5eXgBhK2HUNSifTilFjg7zlUVh1g/4YFynKVF3xzjKy
	 pXZL4suUTZnYMs5G/xBECPH0cRmm2hLGgE3uBofd/AtgXD1ohaL100rhT29e7OI8ol+2k
	 1a0/UOkh7L49R7oewMRZlABXIAKfwUPqqMOQMwAEWpVrmPa2PE/sGWhxNpjw1rmTJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X16r8FfN;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96EF606A6A5
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96EF606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X16r8FfN
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8241325e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526830; x=1798131630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
        b=X16r8FfNH24mfrZA9fEaeBJoq6BUgs2dcZJTB0Fxm0hpUUGGIZV9/vITOjinYFG14y
         2upfD4Dnu7DLsH07hvyLUEfZ3N+dRtw/tfd6mmRlMPIgvyBRAPcG3c1x3LIbWJa+Nndg
         NTu6LN/LRJM2rZfKk9DOBggFSMe1hl30uzs8oWBWj2EO0ss6cm0OlWpxkZtJC4e+1Y0X
         nfpQei6VOwtLqQXPoP6HBXdxtvQw/GxUIGXMURnsBMKC94L5io3jDXWe9gwO/p4X3xgl
         8aNcVygjc2nJGGwYxu7ZAgVqnKKfUDBQiqKFdJtC1axUCH5G6TUGf88xEFlzRlFxzaJq
         hJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526830; x=1798131630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
        b=1kR4tItfhHa4Q19W5yBU1J1tlLQqkyopPXoxOFB+t9hQu8Jkv9CcNjWma4AC8whCkJ
         FPwpHhHh6ioYQDabh2TjrsqHAjdQTqXhzUn39EnoFqPJ/AnDXmSQ20RErc0ZdB2oR6BD
         jmfkVuLjdHLGhRlU6FHSpDus8/cGctqeyE+IpxVNUJiuK8sTNf36QId3MKIDO8z359tL
         zYB2cKdgg3sXBQKkdwMSQrQ03H3gq8k7GnvWqNGyrNercn6EEtbDltgJXfy/htY7zZNO
         fvS0/2gJIh4JbtsqUjls1EZaDRsMrKdQ5PHclK3y8aUXgJ6J849dhVKsIn8gJtWOpW9Z
         F6BQ==
X-Forwarded-Encrypted: i=1; AL+hErExvffLYXiuCtFBcvOZBkpzDgGeq734sOlRJRukf1cSMMJCOsgCpuLds1W0/riPG82lMmiKmv/sCgN5@vger.kernel.org
X-Gm-Message-State: AB4q+uE8lckx1IBlDHVW9reFcC4i7qCMzwLwafRc3dtj1i9q9OwhzA/6
	g962p5ihABWsyJuzXVqqZU9YRqrSk1OQULRTxg2r09J2zjY6N3OTnwsowifF0+koHFs=
X-Gm-Gg: AZFdTZc5YByA+Fe4FDE8dDj5kTcd0hzGUp1xwdAypXD8KeSgWjclM0gsnJrOTvilIqX
	jTw5OsFR15ibkFsDrYDQsFAtX9YKMR4J6P2z4+eBYTobe9XGU2qvZdbWpEs1hKIGlDGT2PCLuku
	NjYbXHQZ+3lq2JuIkcWj48fvOFR8jFxxw/tp6MtwhL5xEtmCBZG63eBmqPt8t8SRlIGUPSvocjm
	xEbFInCplXkG+n0U04DDDgotBLb4JHhBkzfFThbN9C3y1+xBZszo9dx78tUYWw1sYrnsZfTIOmC
	AeZrvHEPDfmqwLXiwISvKeFz9rQGmYcSOU3ccfYQq8iFw3pSOOAhQjHBeqPOmPVIGZ6d+lIas36
	wkiF/25WzO4D0NFmzExOi09ZBQGiLW88Rb6uChbl+OQAZ32TC84Ux51oTRbfo9a6W/ROcgzUq0n
	fyw+rQpLTtlOGsBONcXJlb2KPQZUFV1Q3AV+V1zJoi9NUIo8FaH8K/JW540+1JGZmUDhnGm1aah
	MpAFmZvh7N86f8x0W/1Tk2d3rAZySmkv0rjf1cRwmC3QAR+xYK2hisjxzGUxAccJblzbZpErogh
	q2o881DDljHNinkK/QaSkltEBLMgO+FGzBrYaALFjHWmB4XuO2hqqDJCmKTnrKzbE4LIqx1HDj9
	C2xGXYsYujyG8F0HTqMgxYZIzkcruLXDHOpHDqt3cAFJCkQFLoGI=
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr20074635e9.6.1797526830236;
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 32/43] ceph: don't wait for closing sessions when the client is fenced
Date: Thu, 17 Dec 2026 17:59:44 +0100
Message-ID: <20261217165956.2732454-33-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 84dc0bc8d6f4..10bcc614f86c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7075,11 +7075,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
-- 
2.53.0

