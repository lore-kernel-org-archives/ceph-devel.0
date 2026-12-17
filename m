Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526838;
	b=tDN7ZmdDvCSA/dbZvBv0RXctTMi18ta0BFN7kAuIXSJtqsV3Fr0NuAWgBjVIDt29IY55
	 JmiLlYyCOpH7Dzh7wqnXCiZZu3FxZ8iJE4/Uy+vGh6qAp8OITFN4DuCHrm7SjmAqEOPkC
	 XDK8ZCdzg2eYEl2DIWrdGGyY2M277BOFzbOioIaqhJhQe1A8ruZQIda5uPOeCLle7w5jj
	 x9S1gJND150Jfd6/L2K0BRlHNVWtfJQS/FGL0QFGN0uLNGuPSy+iksi7NABCVpef6X6Er
	 zbZLesj4ZyHpBuPAkhwgtv2J1f5FXEASXrxbNGCo2+ztreE3o44NtUM/YMrLV26UABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
	b=Kcq1WR7z6ZHlxP+JGU6ZgT5P9nbGwlNxvrfH5zmTUaUw98nFMPyD9HXIMK3u7+WQW4Y1
	 39cRsZEbOv9S3f9fsrYu3KqZuE6rF1qz7p0tP8QTf3ViIsb6WIngnT4cbzlNKx8OGVPPj
	 C6JRrnvaock7/NML0l5L5eMSDYer3S7HbSbmjtaGqxCg2rHKLbZ5o1NtwhdnqThoD1mUO
	 9D47ttptoL8gIwENJnm8GA7pA+ZkOFkshjYcUz7g4MUPbcqBIyTZoyMSxQxXoROOMg/H7
	 Q6HrFN1imlrSIetMfBuvFJs2Ug40ptFlLXI13apQkqT5ZhXXrouPUxPwTgC3VerOhEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CJajoLMf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECAE60A3820
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECAE60A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CJajoLMf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so754756f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526837; x=1798131637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=CJajoLMf0k1NVQFbPMuUt1kl6rE5sX0bNb7jPw57JU1hlxzBSgJLd3WPdVpuggMz1C
         cNLW2YLfwJuaZixyhZqWMXymFEvnZ0yD+F3oL965RpKLMDX/Lq0pLP+C6fM8JlPQ4wZ7
         HRKwbz9J3ELqkuCJBqiBN7N/PMjJBwuqTzrhvLly1twuaIqfZFkku+JwGbGqjyzp8d8L
         fDoUn8yob4y2GlxdNGBKC2CEH2ZRJDbCuCu1osUaAheb4Y7tVU0+8jOWIBZESTvyajZO
         xFM2QmhijhtnmiahPXLagLslki/BoTOTckCZBXNyY+2xc3OWqt2kElrpNO/WOIuLf7fJ
         sWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526837; x=1798131637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=Z9p7efzDd2KRrzf6ccOqBwyVA/IUWKDDlk7aKR8KHK3UCEoAUxE18jtdtBn8UIe69I
         mExqBpMZQJ6N3hYr3DyIloyndGxy7xLt0JqEyGHDeuNBNLC3CXaiLI2EimJVxPsQRfo9
         k/A5F8aTqsh7z/L+uSzzSvMMw19pIdM2R7Mr+LUso/8ETT6N7ZjieGrT3vk9Tdt9DJ0i
         oTdphyoQgv0ofN1r2b38m9Di089v3qPQeIVDnAU/jVg6BkVcU9X4H708GphYzUFVBisQ
         ECKj1sL4pAbH7bgiC2SkXuV+AlOlYr688zDrH43V2p1DutLXvKD2YaJVBvIuBYgBeIzI
         3dlQ==
X-Forwarded-Encrypted: i=1; AL+hErFHwzhBWRbwWcTrgCvT9+wMBStaf7/biWxi8U0zh7daZ7o9ui8Upetnnlb2OLsvCWO+38JxfvlDiYqn@vger.kernel.org
X-Gm-Message-State: AB4q+uGvlDBPodNP0s03BXAJSOurTbpRwoEsFyQCJeS3L7Dm34GppW51
	nWfSun17HVw/gDwGhPjzFtkGE7aOZSDCB4DKZwdlH/o1o52lzTgv+BdeEzXV4E96m78=
X-Gm-Gg: AZFdTZeu6mlp/MI6r0z93pd3oyZjZ/lOPrwU5ZFd6MhZSYNijrh9PYrbPX2YYGXJVw/
	d4skpBon1eKXDWYFN3URY7P6kj7ep23o/MslcPfIhkfUmRroYGINujh+of285g2i6DkaadU1hE/
	A5xNPeXxvLmTB52oo0oqMVdvFjadeVWsK9gVDiyw06HmUKBSZ1f0wQIBLlv4/G88dfGt5f2Q4dc
	y2NmJ9kOFJBRdkCn96M6+HiLawJkugsaZpJ9fuodvxb99FOwI5Vxw1ecnWoquFmTadcoxPaQaoo
	bToxpJAh6HLsnNfqZQcVQ6AhbRw5SYVqwd+kzjtGWZEyqsP2ZapTBi4ebO3eT5jW8tI/+wyZOV8
	crCy4Ry2jD6z4w19Al+U0G3gsUnxowVoYsQLrlzR0OoeTRPkqH99vCeQs1+SRGPEpCOMGp5aWJI
	KX65hng4k3GK9bDeBGN6u9ITdzFtRYxuYeFY97Dph7q4tApT01gVybxQ2xk/AntyEzRxXhTGYzl
	wFmgRsJvNXbN60vU7UxmyQeToJypkOWrGiMz7xD4IZmqeUdZk5UrZvmleGM4sRuptbUmDoKiaPf
	n28fj6hJE4QuiemorQS30TrfitlvI1qqaO//Np2/rgHMklSytRPW1HvP5CFQsMyPxTZkb6qbRDX
	9FZcsG00ToxPx5ma6EnuJsEH7egfc1cqj0Cud
X-Received: by 2002:a5d:5f92:0:b0:4e1:fecf:e00a with SMTP id ffacd0b85a97d-4ec1e422145mr4710880f8f.39.1797526836862;
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 42/43] ceph: put the split realm if the snap trace is bad
Date: Thu, 17 Dec 2026 17:59:54 +0100
Message-ID: <20261217165956.2732454-43-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index ce9e6597a47d..0eb5cfe7f50c 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1181,6 +1181,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

