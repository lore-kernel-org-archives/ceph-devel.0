Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441162;
	b=DMp+HtqUch/c7N2+jl6Xny8LVlv1CCH4oGdVYmameONw1PgM3NKMsobzOoudPnEV4wZ2
	 ewhXdsG9DsRXtkHif2sFQf0G8E7brrdfK0tZekZjTgMUr7yPv2Gtzox5PVWQCOryixBQR
	 kyK4oPmDtl8hHciWedjH6rad+3uOtUHtTW8JNBasRRiVxfa43PehFzAvHLhBmJCykQ069
	 vZZHI4kw92cX0y7e76UkiNYDlc4W1ETxptEvRsGlw6b5/Hh84kHf8xkeJXsoXRHG0gsIn
	 kVzN6z78NAkoO0i6df+vTSIyKkVo/p12+bZi6kp7+p9bJcXU9ipnBExNwJ5LZyXT4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
	b=YjRssh98oYLCZv31Z00nVl7Ya2whBrae5BLLn8ak1IYCBWlSg9lV4m5rIi9Fp25VCof8
	 VRy6haX0lR+H9oHSGkTFxh6i7RUx/2mbzorHdYNxrS1Sv7CgbuRaU2wfkOIbimZFFFJyo
	 uI1KhngIZ6XP7fzVV67uLdoMOD3PeJ6wmXJ6N+0FRB8HnlLl8MyECQsKHyAc16pxeMFs3
	 y2xNK/krchmHn9fqKe1kpgswGS0a6N1AG1kt+/Vl+R3N7yUa9t3/bI/0gBOKh3bX+XsXu
	 n6icvYquiRLGfXzuPhIkNwJxtB/SE0PvdbCkuDeLLrbtCIdCqATsL5gLUtsbti7PSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QiYKOJ+4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0F060A3820
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0F060A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QiYKOJ+4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so22284085e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441160; x=1798045960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
        b=QiYKOJ+4rCLKSx/3Qa0GeWdBTMRExGEqNb00nIo7zWG098un5zIEZ2cZ//aeI4WaZ9
         so+1MFZPvj49kxr/SjmOItGdTiW12NvoAc+31pwj94LL+3cCUWlKevoDps6W9rpNgUFD
         H0ZXjIHM0nib0wjns5tREC+XSqiOBIxbC0Nzfda0MskQCBqtt3iUGsfOyGtiiCcC5Lkn
         KdMwOeO6FXtfm0P+4Uj0DknxQbrEVMzbfbosr/cI2D0MEv5w/ZDqNH1r0THzPMHqejMQ
         sUMW2qMpYeg1dWAx5wTrjYLfUG8HLIDLnZ9GOua/gbGGNnEs6lZIur5fXvyEMjFdmKhw
         UO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441160; x=1798045960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmDAC4N3xOAR81osXDaDOywUItJrkhbWcIBj8QVzdYw=;
        b=sykfRWEemgpBZwOQZPAlw2gydv7L3JRlK1V3pV3qMM1CRqYZ6E6KZwTmp1l6lWwOZJ
         SFiBDYdJ1FhDSFZ+W3RilZHcadGh489hKGwuNHNSBNxO1uEcY7CrI6vpzZdqPqN9miZP
         CkLI6T4pVhi92inZ/8WP2A0dCKmrVx8PpAsXhzSVL1QjsJVxhsb7djELzZyK4GM/L/Uy
         p1FtbRqUBvW+hIF49xjmFDauq6A2UiyXaTV7b62Evo1XxT1mhYoekCzdu9iplR9Gyead
         RUCMFH7fdEKh0i4sX9FxIrpNPz2YL/SKRi0jMXuIhWBiY8KMJ5/WcYChTILodTGekVrp
         jIlw==
X-Forwarded-Encrypted: i=1; AL+hErE8zCnVIWM8zLfg5ha1rlf3yH1ZHt8+D52wp1aWbn3+50i+f8tAGtzPJZ3FV4w1jR/bTVgJ7Y7n+RNr@vger.kernel.org
X-Gm-Message-State: AB4q+uFXKulAvqvWIuEZ+lwwVdd2HtJf6M4AgWgLDfJ21/rsvFWAdMQh
	lpnYTzx7asBJ8B/iT6TMU50KvxkdNfOzYSs67ajujMS0ZVb/LauBO49xqLUhNumIjV0=
X-Gm-Gg: AZFdTZdFlJ1TiJXZqxGYBpmAybJe4KZf+EaZ4JISJN6FREolMtrmAkcl2xsjz+tDrHR
	ZUsR2ITV7KQp092GbzV6u+zrhxVj4E1oEFjfD49w9Y11IbsXCQu0tqkC2HC1A1yIz9JzG2EK/nI
	Ks1q4Vuj2gA/ZSw6m0e7T+p2BzmX1zyvBVgFTRo2okNltB1nHYBR9DzxhcmvELrOujTkHEGVTQr
	3oS49U86d7OnPka6MyvcVf9AeECWJaoas3Qqq52D6oZ8ZclcWtnqpPfFb1uEi4FL5Uqic/KPaVE
	wKVT8ZxuCfsg2nkyRGoOwklyPTcpu8lOogw5NZFxkICYqAeyuULAhZVSnXPgZo2SlPkNgriv6pJ
	VoXik7Y0ympfZxyL0NhoNo2iS8QfsJ94D3YZMSOXv6adJuOETcgmMrUEM1kfHdWinpbkYaNzpER
	OR5K4eQeQfO2wOuWXT22C1H9oR0e8Z7gyJb8Y38rl5gswVlrHhPxEgf0js9uolKP5UK5GKT/DAs
	I3Xzhstl36+y+vWENuzY10ZAQG/6KQ0Wb7fZYNdRyylTBAmUMxfQCfutWerBHHpU0LG3oqnLh8z
	tt5wpoCTsxAzOyGsgUTnEz5N8Wu9EO62jpl3JVuCuyXSwa9XU65hoXxB52AjTwmPrh5jHpItwTi
	9PgYbnf0QITsTYQMZiKnJaFIuNKIPqqHZ/WxpT8l/UyiaaHUlhA==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bd93488a84mr56173385e9.1.1797441160259;
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 07/16] ceph: fail the requests of sessions that are torn down
Date: Wed, 16 Dec 2026 18:12:15 +0100
Message-ID: <20261216171224.1546604-8-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 62be4288e109..16e30179505d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6987,12 +6987,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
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

