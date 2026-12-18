Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596736;
	b=o2O9TEda1npbXx56BfI2S6VCEZC4gsACV4GnF3fPQxBbpKlb2cPPef+5odpQdNnFJvd+
	 fo9ScB07WRqA3YSIriGt7SiEwpWmz28ydJC8Md/Uw7hT5NSchFaGruqg3xSnhimPGQFX4
	 9nKW4VgPlouBsE1UxVvBGnnirLnE+8Hei4SPz5HjTtVsqrm2fxWDZE56ftjmSjqJVqgLR
	 dGtI6qhNNdJSYA37ushu3F7OlfNjP5VUFAQAsA1rneNtQAWLk51QqJjYE9sCFBKqFuhlg
	 bRZw9fth19g2Su221OM7N6b60yyqbCaopC2Dei1OVLaIW2BBtcOOUGvKY3kJH/jsQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
	b=NQWnR8YA+MWCZ638InPdwjIZwFTINN/T4wp6KzvAC6DP3PZPhlLqi/ygyXND6bHlb3HY
	 1nQgWP35o891nMTBjbsVjgvDL3ekvEAczsKQVs8zlilIQH78AmovYgkp3UjCmdkqywNkg
	 TSlQgWX9T7hkmpngzriJSIjdoLAtoWRl4nx3P5+u/Ap+EsdWDD3RwAqOY6P5mZpcFSlZI
	 haR2J6AvtbD4F6rlq6t3R+romZqk8T1upv9vmSHv81TYHjyRkixXCMmm0gaq99aVR84B+
	 52s/4Hur+3SDifOfrc7cAVSMjXtfdxyLHUqXuqdtTMRBG+eQUzMIcFhuP/Bt1PglZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RXErMbbD;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FB6606A331
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FB6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RXErMbbD
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1211988f8f.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596734; x=1798201534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=RXErMbbDhZXNQvfMtn1g7Ysxlhpsm4RSEqorRAbHR1xD7eoB0Ea7Vqp23jf77ODVtk
         TZpsbwdpMf0bTzHYOCWRUSqH3KWmOY49y0AMlaPeQ6wdztmHlsC8enrGCX4VQCyvi1jr
         Ke7HXIneKgAJ26BK5X7JpKdGAAjIeYMfQlIpBlTKUvx4kRBfB59KCB0AqkCfgiqw0Jvs
         2Bb0FQuGFZRg8vlD8j2qmyxklpB5FK6B9mXXhhAi0WmF1dSfc7+SuHMt4kNinUC/64Bq
         PLbST3YENFWy2uxA9sTkcOWxoaBRVasmv6fzXz48AYZcngT92voyWT0o0Kf1RciKPO8v
         6Qmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596734; x=1798201534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=MQdgh+ovqt4gtHcuiZGuPsWOxI6/7uLNmFo3kpQIyvIJGYs1bPItdtve52W5vcT62V
         KUfPcTCVkLEfvmo7k1YbSVpeSBN5ufMn0GD8kJKAXVH3UVtfqgB+/XtZpNYbop1+6fDT
         y++ifUh/V4pEoQ7B5A9DApZMYNwd6mHXFsBaFOmFyMwA5MS0CLQU33JPCxogzaPDMvtd
         Zq92gnJQAIUaAoMozeKubR8u0q17Pqv20Mcl9Ll+QzZJBSr3kWQbhhQDs9NzJ9dbsIy7
         m5XHsLnzgA4YlIj7OOrBVNxAzQxaPLYXOLe+rLfcqBQda4//wjr3ni393/v77JAn7vaM
         IKQg==
X-Forwarded-Encrypted: i=1; AL+hErEfANcy0av8C7t+3/LucD27rc0i6pJdSxqchLUF4yDk1AI8XtUgkZ7jWGDh+qYfuZ6uWW3RKW/v3tEU@vger.kernel.org
X-Gm-Message-State: AB4q+uEIQidDJWGn6cGROnIyM3tBYNoVcNc1jmYm/Ie9yzKWyZsTWz3U
	CF0gkpLhsd63eEuZgunB9KmjaA+OrGxbdzL/EMU670LC/UonCdsAYZVic9zmOBWqKcRxi6txlaX
	cxUwBwJ4=
X-Gm-Gg: AZFdTZdpUEutLzfRdNPtW/OiTd21d/L22JZ3ufCM1GruDf/sdtcnyjEanjkO+d8fTN5
	EgxmWztY9eYYu1MpuZx+5PHVL8y2qHV+xT0/dtCPJofplx+pvjdg8poP8afy74AuQ6k01N9C6g8
	Vi+bma3MCRooqhCP5M1vWCnl4O4CnXcL+UkqAfpYDNKNsaeUNxEToRzhu8RpEL+zT5nd5zWijrr
	lteIDNMX4BA/8FPhRGGj+An2zLTsKO2igb9Z3xnuYAuirBipfj1lnSbKZyUk5sB7EFE0QcaNRkj
	XBGYrf1D6fGCdVFQyTtpTRFajPgiYTdG0LHAt6dvwencWyZZ8Nl9qAKgB4MJXOSSjAxNPcIAtjQ
	FtqyhoRsf+HFU8PY1+94xtu0NntImo5RrLREscWia5O/mmpoVIYbGUGv962t6GzhB2PJq/Ymqxl
	98LmqopSZJFGMFI1j69NEn03BHYUDgfIfCoN7KngPXKYYmUgyYCfpEJj8nt0z404QtBTMX20LUJ
	t1EW9dr4jLUWvrMz3vm4DgIpnGgVBt1x85gYVZusFNUaeliZfZu+kXucX6jflZ3lLEFeUQlOl8s
	zR0aWVezQZ5G2bMYsOcFsvQmQvhd1+LHG9CBYTrjxWqptqhA6EF+a1etWRiprUN0byDCBqs1Wik
	QpR2niB92simt458SYPuCipQ3goJo/phCjQvoC1Zr11NnnYYnXdQ=
X-Received: by 2002:a05:600c:83c8:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9df4b3d9mr79122175e9.3.1797596734189;
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 01/51] ceph: assert mdsc->mutex in __verify_registered_session()
Date: Fri, 18 Dec 2026 13:24:35 +0100
Message-ID: <20261218122526.3429257-2-max.kellermann@ionos.com>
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

Its callers must hold mdsc->mutex, and this series adds several.  Let
lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..1e704151c675 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1091,6 +1091,8 @@ static bool __have_session(struct ceph_mds_client *mdsc, int mds)
 static int __verify_registered_session(struct ceph_mds_client *mdsc,
 				       struct ceph_mds_session *s)
 {
+	lockdep_assert_held(&mdsc->mutex);
+
 	if (s->s_mds >= mdsc->max_sessions ||
 	    mdsc->sessions[s->s_mds] != s)
 		return -ENOENT;
-- 
2.53.0

