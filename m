Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=GJH22Zmu4L9b6peA2M4wFRN2xsuvL2IcbXQBiKfCzOn8ghzgSf5VP0C56FfDcFPirapF
	 DiTd0WU6C31jdIQmtCxYBSqWdFWPm2bydijZQhS25KdD16BI21heBwIfjnxynWnyvRnsv
	 tHumqedWlfMdzyR67aHx0Ek1vCfjNNgzBCZD84W/McxwpZtpgzD2R/zekKKYktIaLTKgx
	 b1h6HGwLk03qYSxJ3N+Xc233xhJCkj5C+nO9JvYTvitzDuf0f6lKnYMOH5n5QtXoWXbOr
	 ZGcvwr1aKTGKyh1j+n09hZIb+ltP6Vbphv4rFOfWpK1AoowOxM4mguogv2dNeZTFkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
	b=TL70n5EwIgWGqtl9BDX5sjWQI/+m4JvQtSBSQ2+LststuVdEoKTVLF2wAqUk5+CI4Rgp
	 VxYkuO1Ulxx5qr1F/+92k2lFHvBU0md2b83y0lOLEVtREm02NO3hN9uA/Ci6UODgSUeXj
	 bquFEnZdiJ2/VvAGMzD38borfV7oidImbHF/VyDlb+agb3eax9X2Hxjudl2FacEKKUiO4
	 Wo2YQpdsTHF2d7o7Xa54F45m6TiOMlk/ePdwhpkMPghwHB53rZT17HSynidKyB5sCxdA/
	 LqY/hEH4YSS5Hh0dymPBspDb0umoz/PboY1VxoiZ2Wn8P2X3Xfe/Gp3GK3yvra5cmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AbVf20hM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFE0606CC56
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFE0606CC56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AbVf20hM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so614346f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526824; x=1798131624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
        b=AbVf20hMxv3Qb4TDDW6ie0EPX1oEz9CGpgsiy0WGE2qyZmDH1dx5W0D4p8Pr5opY8M
         ssEqMHT1aEJcW/C8BDCIwRUqTnvziwgM8tklmxmFcTZlEWwy0kY+9kMHQ+eXIqs7Af7C
         nfAl3ZeiY+6D6agD7lpRO45MwWcQ9ileuWgr+BqB4+Ho7r0cd1bwuSVft6srcwWlezCB
         hYMf/W5aiUM5rRYyw5pvs2RAj5Z+I6+fxgMAsrePzJRyg+aPF4gP7ndNdL+RRLiHXBsm
         QaV18ViVutueINiD0Hrzj80P/m5Qcptk9dmRWMB479fmGrpnU1yZ9Gtifd2s6glKRizL
         +LRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526824; x=1798131624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
        b=h/FWPCONeTbKeaPdbFI2qccNWJc751njlek943qJ7MfDjCaq9JNMbtadkJ8AhM/Y5P
         yNgTHwEq/7xwpAYDwFuhT98DegseXHR13AKafnwXLCfQDeuGRvrUGqqUUVXSpmI1UyZo
         W1mhiN8TxrTAb79zf87NJMPr8TmWYvyhbrXuhqugBf6sx0OFlYOSVCHBKDEds9sPTsQN
         XvwIkNzJhFKU7DDL/y7Oh3PQ6CMyaSydAevoAef1Q+3455CwstGrhrtbUsYhTPXMTRp3
         GdIBl2KdgqhQVBjtErjGBMlsragI325rNzXI0XBnxnpV4K9YNt4P9YruHNEZX7r6NBaq
         GyeA==
X-Forwarded-Encrypted: i=1; AL+hErHCBrRnuDz8t4EAz/deSx/3Tt/1fr+qxecr6/4OHJQZMWUstpXpw7Oq2ynYtgl92UCHf1NZXFgw+wYd@vger.kernel.org
X-Gm-Message-State: AB4q+uHpweYbjxzi+P9qjDFAWrNzcCcqZyNjlqiSNTPNOfP/oQ7VY74+
	vr/4hELxLmHPx2oQqIeQKUcs3UTFprEpPU/Gz5EvJS/z5FuLHo2YoCjNX01E7zo2X1k=
X-Gm-Gg: AZFdTZdBgp+tHvQ/3+6DPbi6TJdvl1jaul1Y1X6KlLVeXQntgE6mD+0V9x/wA5ocv0g
	B98OP2YrjFbT4v+Wi5iEwyVBPcHbDMxYzBcugBjIu2SuX9AWv/1xMVmPYHj9NOfK2RaBFWvOo1Z
	kasADwsxsEut8IFvYIThBObGESzFDLxfOcVSGGDQ4Kn4u2u3CiI61iv6aC01iqnDAmaL1w432L5
	yYoU5NsYx10mbUkvV6YDAWzwzcN1poG3RZRFwFXRz1VTSNjtuMyGFypV/kiu0jfI0m4M4tAXwP7
	wvxTGudU14v9qwkoyUG1vmFhXxltUzWVFUYJdxGFmLl/QcvpE+pJV4mSM6XS9X8fI4tOnUp4VtW
	stkBOqUB97MZknN6XGRs9erAycxFjunZZhxRvjb1FG40Xf1n2PY/QMF2Xbeu8xvhqdRtYUoijb+
	ThGVZTI0RxJXNLydIaUdzJznKG604KvwJKXFytmmZ2mGNaJEqGRK4CnwSKUa80cKwUqJOB9Lq8P
	palp+xTZCjF+vBG3o0VL/6rGeul+b6106KIbwGsWUL5GYQl971rk3RU24ERwMcvXHBgmmISL2RU
	QctOAqkHVODFEPdeVsJudsqz/Q8XC/MoqqgO7DKH3PUAxGJcOS99eYfbjSNWKcyMbNsetcmB3Ai
	3J2r/KaypVxgYp9o7pB06r5uC3uoIiXrONx4bECLL9JOAOQHNtbA=
X-Received: by 2002:a05:6000:1a86:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4ec1e424c50mr4474670f8f.42.1797526823855;
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 24/43] ceph: don't move the cap of an async create to a torn-down session
Date: Thu, 17 Dec 2026 17:59:36 +0100
Message-ID: <20261217165956.2732454-25-max.kellermann@ionos.com>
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

__do_request() checks that the session of a forwarded async create is
open before moving the auth cap of the new inode to it, but a forced
unmount closes and tears down sessions without mdsc->mutex.  If the
cap is moved after remove_session_caps() has iterated over the
session, the cap stays and the BUG_ON() there triggers.

Move the cap with both s_cap_locks held, and only if the caps of the
new session have not been removed.  Only these moves take two
s_cap_locks, and they are serialized by mdsc->mutex.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d6b3cc7ef0fd..c9b368f3e3a2 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3782,8 +3782,16 @@ static void move_async_create_auth_cap(struct inode *inode,
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
 
-		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
+		spin_lock_nested(&session->s_cap_lock, SINGLE_DEPTH_NESTING);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			spin_unlock(&cap->session->s_cap_lock);
+			goto out;
+		}
+
+		/* Remove the auth cap from old session */
 		cap->session->s_nr_caps--;
 		/* keep the position of an iteration */
 		if (cap->session->s_cap_iterator == cap) {
@@ -3797,13 +3805,13 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Add the auth cap to the new session */
 		cap->mds = mds;
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		session->s_nr_caps++;
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		spin_unlock(&session->s_cap_lock);
 
 		change_auth_cap_ses(ci, session);
 	}
+out:
 	spin_unlock(&ci->i_ceph_lock);
 }
 
-- 
2.53.0

