Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596736;
	b=uV378T+RbVVw6DHgjaBISBYT2SwhUZYHA0Y4dZmhE6OyTUeghpOEpxp8HmXIzEMcgFO8
	 TQp8uwba9j1SZF3xcA3O3tuJWdYIqtvY4zFYSd7MM1XIxzg9IcssoqdLM2BSlKDihfdPO
	 +UvJiQTwOwHpGxfh6rFKIbeWeFGlSTaod9rdn/gjseZAF9oiT76+lKYvAiInzQQAhFccY
	 D2/ztB9+g5TlzxFo5mrscqmXiiuw8UjdzC38WExmJ7yIySmM1ErvpE8OkgBkcgVITfszc
	 SjU9M75oqwOy2tUxn+T0CdXMIxnlvFA1iXn1K1Zre0u9WzypBZZmwzJQt/+g0/L3edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
	b=ByR3eS5IeO/1dW2lm4rlksoX++f1g33O35Nt2AxUURFTzQx71izyQSoq+2J02GB9GOyQ
	 /+n0n0VtsjeXbajnXnFA7jXFNijIbfPaDagOPpWTOEt8RdoduopR6F3BDQrKBWIVNf1Qg
	 HPOiGTE36h49TPokpyiOLG+DMG50P6kC0NJ4QXBkWHjyCgxom1U4a7fjwVdwVNg6X0fie
	 AulJhs1y0viMADu4z2zroPCF98P767A4tHiGExDr49njgxI6aBLrp7X4ZI35gPp2O/ORq
	 jim+jHqBpeMF4Z66IMV+Ft3z681nVq966EmsBM3pJA6hFi54QKGOOZtcDDg/cNMS1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hkUlZKAx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB93606A33A
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB93606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hkUlZKAx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5155375e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596735; x=1798201535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=hkUlZKAxkEDFRxz1qQ1U5oX9hbzTNUM+zSvmlXYWwqIsOfq2JiS4HLgsE3+xcL8O+o
         LEOyPA5yPXGzKnE6z3ibBmobLoK1gJnylRSUBXuwsYA+qDKl2z0f+jriXDFpfenjpq+9
         +poDBax5dx6aIb9DOaBg9Y3YYXibun6qLx59zvSyQsXBNAMgLjC4NhHPagSeFv7V5SDC
         8ncHqLoCxK9b7TcJurL+eEAZXyn/cEF/Ce85OVUC4i9j6NFzzA2cMTuVw19OYuYU+4JF
         yJuHpjdLizlSyyWQD8lYbCVSpXz/CfjXusWsECbysJAAvwUypRB5F/nYY89fPRuJvb46
         vDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596735; x=1798201535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=eL5kn/Sa67bdEtvgj7LIrT9bekyxfORBQXLbCGAcor3FS41cXS49IGn/M7U5HCCQKE
         BAuiIYXypGaAWnBqZTRfpykZTtGZr9PPy5UWnz+69ARfjS1j62uHznjDgP3PYv7wrWVZ
         oNr157XLf1tL2mPVtBmqyHx5IUiCcK0Xkocdv31/Jy8VNIWsH7++d1f2kLPstY3SFy0i
         L/59fSL6oJX/B48lUvIW78s0CtYB69dforxcPFeRsTzVUvSTBJntVqnpDxTBOU+tnyAO
         AN4+bQeV+OptLxztjXUSPJ+oUanP0C/7McL7Fy1YIMofvYRwlL20UQmpRhnmb1q8kE4D
         iUdg==
X-Forwarded-Encrypted: i=1; AL+hErH91TeKKo28N3QSV4TJBf5kJTtOpOachFBV+GCrkjQkuBnmXe0+SvuxwUDC+XWaimbETpmwYN7KsZcW@vger.kernel.org
X-Gm-Message-State: AB4q+uH54EHJ/dTTaMMkzfNpahAP5dsXWxZI+h1v+tmwDzDucDnKox9z
	GJ1QXGBAmSTpyehVyrC2x9NdUo+SbxcEpwwZDN3k6rsPhy5yUyTFlLfbL4VXKGz9KMU=
X-Gm-Gg: AZFdTZfLQg258lo/QdwFB6fSAOlPpG8IHVdF8a1sok8XMvUfx/z59uVIJPTSaj8aU7R
	uMFAZmhCOe+lo+OYwvOADHRPrxcA72+VCOXRBHwB3p/B3d0pyGdfPdhc4tiStk4XG40f99rLrbx
	DJtgrDuCJSGw5haIpGfEgqKxC0eQvw2JX4tunSiCSV7WejvZV4edyGZQipIpk7cG9gmv/65hwzN
	bl/sBS7c5WD3t8a06GxS32N+L/pMArJIddJgFRaHcECpPV/fwpVYNZ7634kxjrqWUbGk/fv5pAs
	UzOz6dC7x4PE6QxeizeK9hIH+0AVdakqgSkLyFKL/RMDlXJ0Ep8onq6djBn9MS1JbSRFyldN306
	ZmFb18jOU/ZU3+NpBpesOPEoYDgaH4u5xZDoKKig60URiHf9cC5q5LRgaeKHFCLHOL8lhuIEkhD
	ktoGpatnmMapM0MFHpycTm6Tqvd7ArtCZYcnc8oZojB/ckMg9Sudh81xcCda5hagYSTvBz8ZAW8
	ypDMhHpIpnj6JAlS5fK4jh7TlzdKWoGLSsiG0gpsmzKcabVLrCb7yncYDf2UVr9daxdlJUxo8D/
	XpQnh2dj29YgbbkJe83s/Ydcgh5z5YKgl0wHeKDA09Rc5R4h8SrMqcmyLFKzKFKYsXL9I3fdmej
	nCiUk70SX2AtPw1pB+h42U4krUYhIiQeXaqCkkORwyDSgVeM8C3E=
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr93799885e9.6.1797596734894;
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 02/51] ceph: don't unregister a closed session twice
Date: Fri, 18 Dec 2026 13:24:36 +0100
Message-ID: <20261218122526.3429257-3-max.kellermann@ionos.com>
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
index 1e704151c675..63cfdc9a9846 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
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

