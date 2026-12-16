Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=0mRankUzvbVl+ibaoKvUPHQd3XNomn4G3eaD4OabnelNn6IBogmRMzoMcKmuuXxW6Dsb
	 RSTwnH94JsGwD0h1h5nx28Htl8CWjlEF8IkCdoZaLShd5OIpmbmgfb6JZVt4/Ecfy/8rJ
	 /gI3PPb/wZj2Gauzgz7HIjPvHVUlOCFDUq/anDJdE+4udl/UZkR5QVv3Iw/2UTQh5kCSs
	 sv4/mlGQs9euUQQkFY0XGnpYCNwi1SX/db+hgWAYgSLsKeE+q9eqxT27L5auCTqN+q4HF
	 +vRVTGDOryMOENUKP+CdmUu/oywSIeK+4OO9fFBrsAnnpqJmdaCAo7l8EBzoOZdBQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
	b=iRvvmQTT2ZQY9o2dFw5zsSMYBPKp5qO6EJ/JLzv40vvdoq5/LX6+aqQELK3MUYTXNI46
	 A9vq9MRZecIl8ua/g6VVhowXJ66K/kuypG0B7Y2wDi5606A5xYIcRoLVIJ0Ckq7bOAFf7
	 YjUsCx+qu/eHyDaOI0+8Aej0mlqqK7XibrObBfP6/VTib140rA4TevWtuNwdA6zyt5UUf
	 leZyxdAZ6gUVfy6l7bONQZgIZI3F7c3037Hu2RnVzgqG3CKPk4bnx1B/CConPmOm6n+KS
	 fvS504GJA2AI837XdKRK/Ey+5LpHGGXSiRBNGAKhqMRke3tND3YD7vSdaLM0jglNyLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7A27FLb;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91C5606A327
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7A27FLb
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1570641f8f.0
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441155; x=1798045955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
        b=a7A27FLbEefkLsp76UYAH/snMU/hrQMLyVJjyca8jL/vTcaz+i3RT8XMGhoDOhc6AP
         hoxdL8Jy24Lv8D1qTXJhqmZiSOmgR2N7Z/HdCa/12ttX0VDADr+1csHpGTORpp+FaJhc
         rZY6qr569DhEC9w3DUFCDvVe0d1ClGM0vGJxHejb6ayUSWuUOlb/viTd94XImRJPKRz1
         XbZufbPNL4ODC5f5DFNLGBO8sZRqSvRIoh0n0MCr0vdPipVGh3auwYLJAc++CRVcU4Oi
         PZX+ahwg/VLvHbHRp+XZrC53dZSJrVyt90Ojad+kuvEhDaxLgWkqBjjvZcwQoBbc2whl
         YIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441155; x=1798045955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
        b=dgt9VHPh29kPcf3sPhOqe3nJYZrbZBBXatz6K5xB3S+lxqObvR8bJu70IcfyWf3Ck4
         WMTIkDmehYrxh6svFdK30v3GmZaGSK0T/cWFPy42DnLUS4vJbelVQ7PSqJoWGzOJrbV+
         HzpB2OPt0OSVYFfxGznwQn8JIm9DEz0XHjCmuYMNE1pBwfbdkzhtpqO1q6yUyGiDJcUq
         BB7lWDaqN29GRf+hdu/+TYObVUPm43zPOI12sM2nK6k/HQvG88+o1dd3xf+YIgeO6niw
         Nh3JD6T/HRsVLXQ8xUm3CX0AtmjY7KsSBZcL7o3H3zfXPIQJhF+vHRmYS4ouEaVveTiN
         ws/A==
X-Forwarded-Encrypted: i=1; AL+hErHTHq6dlPga3wNNEGxByGU5T0uYc7C17rVauxLy+vbv23oG++bI8ZWaZYJZ7umny4lUDFQmY9ZoMA14@vger.kernel.org
X-Gm-Message-State: AB4q+uF7A2IEPgvQIMNCvHlQFi1XxDOuhORLm/n8rHlYiv9pGAkyPGGq
	6Eqr35V9620YGC2ATzr9dzGSVPlNI0QlGMu7lWHDP/TVukoGVzPiOXhBqmo9IOQ0Sys=
X-Gm-Gg: AZFdTZf01q72gO/c1xakmFQdVH6FuddB/yZcPnB/zii8Wv0Y2VWFgyzWom66yo6dKPE
	smd9kZR6VPws1KlDAU6bI45L6npxjU97TmXltvumiRLhuRM4fRrr/hn7Aw/7RybCnWNhzZyKQbn
	g1Xg7pm2z+wGoy8wQZ6m+euk8V/rrU3LuK1SQA8beLLpEokfFjueoRR602tOVteNjB6ICTfsTwf
	hLGe5sHpQ27JPRnOFR7TXQMULfPRh9zBcZtBt7iTNKwtTtnkKYOFC2psJPQZItw50i0l0MtCkVT
	AuPm/EAVI1Iu1c354amQNwp8ZqmbggUroASI9lD8o24h51heKx12p/qLlMDQdokMU4CFi8Nk/Cc
	zGHehvUQuzIgAGGGDjvGZ6BnpFdpkH7bD5rEHsiFxoeWfEcBWr7quCAdu97yoSNYXuIt7bnCGcO
	sIrJHbSKq/WzJ0k/+MeYVrqriJw42GjGHp4SvrRLanTlvM8xlskM/DDxGcjeAJNAOmbhhOd04ue
	2zU2fGQhJuOObe83rTd7FdlTy+PlEUArFQJ2H9XV+ksvLF8hIHzfvYv+r2cFSIzHdiS9b9ag518
	M3Lw8hqVIgZNFdZg9lzzaDPeT0kESTSnlOYwyes9qN2sgB9uvjhd2vrLXYIcBKbzFsbNm+fZPs/
	S+XzvnmyFl4CQt23XCdjRO3Y/8iN3c7e+lTMKlUW2SBDVnghZBA==
X-Received: by 2002:a05:600c:3d90:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd98d7bd8cmr16223955e9.24.1797441155189;
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 01/16] ceph: don't unregister a closed session twice
Date: Wed, 16 Dec 2026 18:12:09 +0100
Message-ID: <20261216171224.1546604-2-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..af41d9b2a813 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4687,6 +4687,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

