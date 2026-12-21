Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839559;
	b=4SRetPUsKMIb68FZfG4EMWswDUlbC+lkl+Xd1OeZF/HDHw/J5IxJZJAeUWmC4dCmhGSe
	 +ymuM7NaA8ry3j/1FiHndQEPR5AQWJRhCKqo3mwnNCUWc1xYiyom+irvScN2lFd4yE2Wb
	 QjTVW2eIEz6wSYfkVOml/fjo0gZ4BcMD7gTo9kn23tDuxMXHMCotjlXff1V4egtWNYDAV
	 raMuwo0YxDLBuMRGz40nAvziaRA3Xc+H1sanGj4osbkMaCptPGqliPYhtG3G21zxD3Sim
	 sE3SWL0B/dHqiXUZZamX6mgIOvSSKT+dNSWPGZlWd1lHxVhDQfwnlVEuHR+Kz8pzdVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
	b=jeP/gyx9xV4C7GgFlGLeBGw+m2SVS+bs7ky90MVpeiYik2zTEgokM/nO9QYv2U+KDf1+
	 P9fms5vgzEJ2kW0SgRxUifyl01JTLDuaJn3QYPDglYKe45K0WqHdU5MGD+FCK2Iy3Lz6y
	 EWhexbm4BpL1RllKlFq/a44/ssSsotcNFDk6fe9JfnToqn2InMZMS3j1d0alrUH0Fx9UF
	 nZ/inCUZsxAK5src0xjMyaN8cEbaRHvOSla04wBVU8KDixbQTSdIP6Gbh2VANUGt2DOXH
	 vJplA4YX9gwnP2NquoKOZdPt5eIHWcqq2DS6Sn4FkbcJXLXBtWI+t2AwqJuG+jG+KLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="V0nyU/Yd";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA559606AA50
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA559606AA50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V0nyU/Yd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760175f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839557; x=1798444357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
        b=V0nyU/YdCMVHMwoa5cC1SVZf7MakeL9xvhnN9cZbuQ8JnuT49EVtDSd+4z5jSyv1n1
         dzu1pyIU7dKnWGlhJPd8EIJK6cDuxrBJa1vcLxP/zt9i0EiG+5Oxmt1FJJscH9aAqgZY
         5tqn3MpPoN5gV4dgKbGigu7/qfCIKb5f3d2p94cad1w+sVpx0apGZ/Ms0c4QXHa+yBdR
         VBEuGYtrqYeOzeNwjmGg61T/q8y+iW/BiD+tbWC2hGpGOdM6FTmgDHqpcylhHobG49lW
         kmmT91P4gfdDKgWwoa8b38upuqAerodJAwKZExqF16puWYz9Oxb4XfoIU4eRxs8a8bwL
         puYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839557; x=1798444357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
        b=rdbnUw0FqqkMQa4IWEP53MCohCfdm50cLz6tBpBHYsI0G6U8Sl7ARA8MLqTwl95bQ5
         3dH3x1Q2BT6Q75TOfy5AtJvp6dvoeaO5HwRoZLMCbrNJdYTbOmel0j6GBFwEPhZlolDN
         TDl7WEq1yOOPFaR+gXxpz/3SukzSYwMDTQRJyt1IJU7cFc0OHSHBJ3h/5FnM33kjwvTs
         iwtQ4J5PG+qp6/gDmmOA40B1snBcyzW573guUz1ghEHNSGQuyQMm/yw1w8U0J/XhfxZh
         HjAncM+OmsS6api1gfL/S7PbdARk86fLvQgpE2Ds8PUObSKYHKXsUx9dJKhfSeUgWIQ4
         gk8A==
X-Forwarded-Encrypted: i=1; AL+hErGwWsAxvQKbdscDuC1oWXKhlBgarCvFOhL9VRMTEbG4HxlbdgiT4bcYnXQLXnnRh22j8tT36g0YLQqK@vger.kernel.org
X-Gm-Message-State: AB4q+uFU3X+l+lRA5bWd1g+yZlqFWGq+qdF+weyDuJ0pftaKsF81+wpT
	doV0uQnn9rLGYPFROy3DdUu/YbRj+HYjZj4iGc1+3YvsntjedjwxKOa3ZnHaWgsgFqc=
X-Gm-Gg: AZFdTZf6mc93FNnYwpVHM+Bdfljw+LtP/Rz0tHRbxRcV9+d3ljMESkhX1xQ1Nygd39x
	w15smFYjYdZi7Qbajr2e/sQ80U76Q7WDM/y4eQaXRJmc7TQbRG+z2DyXPNWTlnsGAiV1zQLVEi9
	Piu31wuCJGHXOMs02Xg+fHOlz7ZsBKr+Iz2ltz8KuWEClz/ZJIFi5KsqmxBPZune2DMBFwmfCSk
	j9Aq0kFezexCX7bJ/qyGSDdUPxilDt6hor9Kc0G+NhjcNfdo21OeuNQhA8ZdwdnhAPbNrhxbWdJ
	r63iGfvgeFi/3HQ6P7dYncvRmugapXnCWlhfkGaFg1CMECLZcQ9EHq75+aTnPTF52LopVLR24mG
	heBKaE2XHhRvlaz8l692qGqKkjlrBvrwCKmTctRJIfwGRb3uXhIFVgpfALO49z9quhQUUCL/JGE
	XE0jme2iCw7pjB70WcfL7I1Rw8GxMMHHp2dxXrr8wcSEG8St/DrT5MHlIDpeQXDhY63L9TrktlK
	1/04fqdOcnBfBJcXxRlS1IbCx3dk34Ywwb4m4Q0gsuQci8lp+kVgX4A+dCw97YTge170kkTRaB3
	yCjjR/mjMrJwc4KyhG7A5yno2Y/qHJZjaQX4YCA8vRhUx0i/4zMFkW7GW1efazIx+NieEmW/mxP
	denPsgBNH+tZJbREn9EwVQqYILZ+OJx/yiXbdI6IP34emEj67GQ==
X-Received: by 2002:a05:6000:491e:b0:4ef:f2c6:e434 with SMTP id ffacd0b85a97d-4eff2c6e720mr612151f8f.11.1797839557161;
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 16/64] ceph: continue a snapshot name lookup with the name the MDS sent
Date: Mon, 21 Dec 2026 08:51:21 +0100
Message-ID: <20261221075220.308494-17-max.kellermann@ionos.com>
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

__get_snap_name() continues listing the snapshots of a directory after
the last name of the previous reply.  It takes that name from the
reply entries, which are decrypted in place for an encrypted
directory, and sends it unchanged.  The MDS can't find a decrypted
name, so the listing starts over, and the snapshot may not be found.

Send the last name as the MDS sent it, which the reply parser saves
since the previous patch.

Fixes: af9ffa6df7e3 ("ceph: add support to readdir for encrypted names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..bc88dcd9bede 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -533,9 +533,10 @@ static int __get_snap_name(struct dentry *parent, char *name,
 			break;
 
 		BUG_ON(rinfo->dir_nr <= 0);
-		rde = rinfo->dir_entries + (rinfo->dir_nr - 1);
 		next_offset += rinfo->dir_nr;
-		last_name = kstrndup(rde->name, rde->name_len, GFP_KERNEL);
+		/* as sent, before it was decrypted in place */
+		last_name = kstrndup(rinfo->dir_last_name,
+				     rinfo->dir_last_name_len, GFP_KERNEL);
 		if (!last_name) {
 			err = -ENOMEM;
 			goto out;
-- 
2.53.0

