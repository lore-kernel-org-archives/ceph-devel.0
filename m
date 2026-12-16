Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=xtrN9RdK6xBsZ7UdM2Y86E7ysk1KIidMTmAoF99DsCpxR3fTmAT/j42vwC7FMWlRMfAu
	 ouOXB6yJYwxfPPtGVzS1j29hrfc9Vt1c7NgCHLfSRAJSJ9nro6TSxhg2WKccZ+r31h/6u
	 SXuP63voSCfHK5KuXB3L/sXdzcO701QsevLeYAEM9u8Rtsm5//AfA6PLshihsdBDDi63z
	 WXZMZturG7LoLgQ/ZvaTvaZ+FCsMFEv0esbbgSUejDo5a+lAH55L/GO4HmpfYa3svnYg/
	 3vkvxYS3tmUayOkMO9ejkz3mCnMuio0vXpfjIaQR/iXynqCDsJgUoUt7qd4TQtsaM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
	b=ZecyVrSXQzO7UWkDrMQ0eMrQZK+hrVnQYbsnci1mVhDOgXqCkYInlK0DoSud7MrgeRzj
	 YcuWr+lcx/m6efQIyWP0FQU5ycSf5autYYqc8ikGX4t8pUlSWnxq4mCjSOx8xoHCyV1Yp
	 Tmi4x0Ppk3kPWFVjkdGwM7uQNI6oW4q+WG4KKEFh76xMJ0AQtQQRJcm55p/GXXqgF4coU
	 q82sUdguDHKeSfJMV1c1rfsZrce0pMLS+EYmgI9Rom8EC/7HJZOiwHzwKUIiAViLflhRG
	 Tfs2BeVEQz0yynEUsO8lcn+l40GMcG9YqvxbRU1PC4DV2Cp6Uv02QyZT8R8jN0TqtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c2QAuu++;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CAC60A6F5F
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CAC60A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c2QAuu++
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd81927addso19419925e9.2
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441164; x=1798045964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
        b=c2QAuu++QCn698S6yZQNiuZH5BzMlPpwpn5smePvJdhkPxtfkWIzIBX42clHjrdPOy
         /DqvuRSGKKukV2P1w9VR87OdNlElE4UwaqidgvVfm/V+3rPjntU1ga+0EfIYE0T96eUV
         h4oP4YElTp75/Rz0cCEOA4gHbzT/svBDVBWnARkTyxEIkY3b0jskxGxBgC/judydk8P8
         U9xSESaO1Vmy8iZ46NmKtuS4vh8aeBiJWUglINA+UjT58tKnQedazNt5Yy73R/0e8z4r
         Wu5ZJer+283GNyyPu9xSxOxPs2vTWRaTRKao3ekswSnBK6OsELMkt8KOch0DfcWcxmlp
         nAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441164; x=1798045964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
        b=mIgvdrx3J3pgQf2eixDI41VlRm14PQDJeFCKoAGkv4tCNEktmLhJ/b44kv7CtDXEux
         /lMlzxbruuE7coDI4PLTzyjeGMumx5Y4k9kWcb0HtN7WMcR6YszI3eN9JexGQ3cD8p5q
         YumKn35Z/3Ce7br93dBNnRH6XcOXFgr2Uaf4Tjn8QQ9gVdEPLIQsuNvLIP2WsIBLNkMA
         WoCBC6GVUn2EwivgRpuLn7QPiOd3eY5LjZUkZXl/ZBIBPej4d5vNp+Febi49y2n9Hjy4
         JCYxe+lv/kR411J4h4gbJYzdHodzwMw5Fisxf9Eb1ZRM+rpSv8TQ39ZZOP8W6H0pkeRg
         BtYQ==
X-Forwarded-Encrypted: i=1; AL+hErEymHWzQxMnVbFrxrn5S66ZhvBdG0uDkaHevRgzIVshUY2XW/J3CnKElnEmWC+RMprUDLjv23+4Z6wJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEwZsMZIbu2PJqRil/X/JFkiuDidiL83o0dW3N/IZg+UQAt5doT
	zG3j63IzSSiAmg1x8Y3HdwgoGUBf4i3b1n1SO7HWkfWKLfPMuRzOZqdSJpbLsncsMqY=
X-Gm-Gg: AZFdTZdZq7zYg7nc/9wtCc50HgNHc4ZqzIs0qffiXk3N25aGs9v1qPe3Fbbx7Q5K0HX
	AMaq5WtVct0zcAMkWZCtb5uuWvY56vp1Qcha/kz5j82lTJT4UANT24GaE5GeAZ/wQa+ZpaEZ5C8
	QrxogrTHdOWJ2l3YKh/N0v33+e06V9h8+6LNrJQs++SIBzeEEkPWUGMCuUdyiJ/kzggQ+j/riGT
	tl0LFWPPduTb7eiTOx3RiWy07ZGAE8tCjsZ+EVkieu8wPmMDgA6xjlPwYAT957b8tKNr2vDy7Pl
	TEljgFjeYGoidZfCgAxWlJUAd+TyR/3C5MV0cFyEqszJo9XZ1iSniPx4bTJgoRvqVp/hFAAanPP
	6I4in/iSffzZFD/OSQglRHqnbGbu9Kx8iHUIRO+wVzac0vf0G16A2RZvxrh13jivc2AIhGignQY
	WWG8bSgwh4+PeQE9HMfSbCVDh4ljUYlpjoxSZTvgm923fhKq8FnoqL6TMZajvGf4bxWsN9LndWL
	IbyR2QnyVdYcwCHAIvhFFpyWQ24y1mN8VaGJyCMHGZ6YAWgUIVDZ2BGvTrgTX7PLzUFcf5OM8w7
	jwiV1gHHL8tFiC4ZAPg/NXfiZ814z9CgMmT9nAr3yCtfw+MdRZFtcaSBhBEvZwuTdfsfjZdVjn6
	m3PGs9pLNyYI6J+IT2zJ98Nk8CCByaopOLxw7H245M/5egNEe918=
X-Received: by 2002:a05:600c:6209:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd92d3d67cmr63518335e9.12.1797441164322;
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 13/16] ceph: check the trace length of snap messages
Date: Wed, 16 Dec 2026 18:12:21 +0100
Message-ID: <20261216171224.1546604-14-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 7374ae8d70f4..e71843704536 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1038,7 +1038,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1064,7 +1064,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1080,6 +1080,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

