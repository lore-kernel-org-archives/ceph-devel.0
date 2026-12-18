Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596755;
	b=jNWkpXeuHqGse75qXsBibmC7Z3gwfRkkl5eCelATB0XL+i/INTk9HdWVZNSgymYijtz2
	 Pi8AtSg3H7QfKTpMityJKmsNPY2j/5FIvVj7i6f1xXyguFuNeDj8JVq3HrIOh2oYwc2vW
	 bVXyAA9FwZF6HqSWTtbO5h+f+QTAjj8YdmkfCSBC6PDAGDz1knMpWSRodGHm+e4KoJJiC
	 rgPKTLRYr4RfZ9ykmJNo+KoQxOcfAuEv4BlMS1hPbf6LQqskezik/sCrwpfT0nGvuL6Cm
	 KUoz/DkhnvCm7lZ4tzmJNHqxQKLMl2NndihqqtunOb/5upVOFJ18rhQGGARZyWVYKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c9a+VEcU75TUX+Gr2Jv9BHXwqjG25mF/NARcjeeWLW4=;
	b=zTYfeQ2tE3pPy+Wce8qZFt+ewz59qlDPZwBu/dZWKG17cpnveLAQ5QDwT2xhnB9nmExF
	 8pzfzbXNIvKJpGmmQG9UL3Jrtye1CQLlJuGJOp1lZ4BTxaqfbJUFVVKnyCzA6nzMGzsht
	 7FEjUQqQi1R6uaypAlkToEDskYpnbKEcj59KijTVHZCtWF43mLV4AbhLGN9Gk+491Tqgm
	 f8cQpNkjNbijFNx3s6WEqIF5CcwBCyfaLy/eq2ilTV4n2TnxNqT5iKxyoCqby4YIL6b7b
	 pyDMibe0TxKhjYL4RCYPacV3K7mQHVHYVuGa/AW/NFHUpa3wFtVn/3SG1T2acRVewfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Fgy/7vPD";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38735606E1D1
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38735606E1D1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Fgy/7vPD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12806115e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596754; x=1798201554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9a+VEcU75TUX+Gr2Jv9BHXwqjG25mF/NARcjeeWLW4=;
        b=Fgy/7vPDRDDUt/a01CXlvENvsa9T9678I8w1Bk7lZlfZWFv4t8eDkInLWQTm1mwEg+
         F0FOuwBdekTSVd1UyUBQJEBu8LRTG5bKgNoOHQMj9OD3rrayu2SgKIpDn9gqzo1/nUPK
         M8qBZjLtqNgmlmiKYbeuaY6ClWHfD5xGsfKEKWGGds8Lu4ui4EEBYiHC+1HFKdJxnORx
         lhk2CXBihXFR11r7G+vWcDGcm8WCJ2bS9t2jxrtfIm5gLmYlLuab5aDyj1ItmFIh7Hr8
         QptIiUuXg1xcy3LPVMlYDAV4IJCCP8/+H3y7YajX2zMVCiOW0GClXDujUCLNT3hW/hch
         3+tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596754; x=1798201554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9a+VEcU75TUX+Gr2Jv9BHXwqjG25mF/NARcjeeWLW4=;
        b=pZ7SfzfvvTZ7KkRBLSlJata/DYXKSXUevTQ8UnUTRSK5pGsj+Lo0XuA4pTvwIGnbpc
         ra+9pGQracz2AFlXo4zfnOqypwbq2NOQ9yU4uJsXiaZUgNP9zXXfoMTZtYMc0u4vuTGA
         LqRpgOTtlLRfmLY3Ixp49VuMPT4Crgi9rH7nZHvrBMHjfORL2Y3mwTZZ9Y1ReZCSg9xa
         CykzZcBOPlaYV6suKnh4iT0u/gp9DYlzanY4SmC6gFcG4NzvYenEyCWUe9jyOQKP3pbN
         Vo9jwP/K3WXO6P+TLad8TkAJvo1n1WSX0p1HZDVAH4GpC6aN62EbpbvQI14x/88Nzvc9
         HzKg==
X-Forwarded-Encrypted: i=1; AL+hErGtPAR60kZj++1rq3VHH53Pr+tTaVKayhUwmuTX3c1VH51GUVq17WdX/nQdDcVtp9banl40kUJQKmrY@vger.kernel.org
X-Gm-Message-State: AB4q+uGWHNe1EwlkgC1aAOyq43DJoS5n+WhpricsXuhTezwZa87I7Hv0
	XX65jxIvUkJq/wb+vw5mvlvHTzXKx8h9jpNqdDeyP8Vyz/Dmrt0G8WG/noxixFDFp+k=
X-Gm-Gg: AZFdTZcx2agNN2bpn6pVt8Gf6fcKxcjBmv0IDtgd/lGErd9Tysh5dQG4fmhDUjmeS9Z
	I/VPj8R5M9RGJ+oxph28OJJ9Ap41Xa20LJQeav+Lv9fBN5POeeiBQQpItIJd1L8n4S9s7T8tEh7
	Xcc57RuurabZmm/vnOpLhrlFGGXW0Ck48xwKrElBvDC/2qNV3ztKaJSihxAGtvLY/j2+tZNx7at
	CcgWqlG/SPnq+txYErOnPaNR5YVK60eaadaCemGukFCQtO3kUtxmoOSN21XiEJoU3q0yz2ji8SP
	0eWqrud+XTftenTNC9EiQwi2//nySch8oLpXTGT+/FfKkkN3P9jf/IadfLAy2qAV5btZjFp9uOF
	BM+9HEUs46M1q56G7KOwQDxUBrYrFTyDKGgK5oiUJ+6282F+OYApqWl1Y+xZkTDMtWaPz2aIWFG
	5y5OqTV1YbqrGkY8uBIfKuHqWA3m5cSuqmI6vcTyMKkBbQg3E2/XFz7y7oBc+awVIcr3+myEWx7
	geL+lb651hDodx2dQlQaOwK8W7Dnq4mYT/t2UaNaOK+7rdJOazGQPBjF2SxMY3yVlhUc5+I6Z0g
	SuIhMOIQDXmB8wAv6u8prmYFdR+gSbfytIUTbNNpLEpQqrpUaczC4+v2/UvNbaP7lobrn2T2sud
	0sUQ/Re0/tvNbTAgrP4/DcPc05QokEWGXCeFHqP8Mg2/CMB1y5PBCKaJMvorL0VFiv6EZZr4f
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr94032055e9.26.1797596753713;
        Fri, 18 Dec 2026 04:25:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 28/51] ceph: assert s_mutex in ceph_iterate_session_caps()
Date: Fri, 18 Dec 2026 13:25:02 +0100
Message-ID: <20261218122526.3429257-29-max.kellermann@ionos.com>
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

The iteration keeps its position in s_cap_iterator, a single slot per
session, so only one may run at a time, and its callers must hold
s_mutex.  Let lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e5a96096a2d..f82abbb5572b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2007,6 +2007,8 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	struct ceph_cap *old_cap = NULL;
 	int ret;
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(cl, "%p mds%d\n", session, session->s_mds);
 	spin_lock(&session->s_cap_lock);
 	p = session->s_caps.next;
-- 
2.53.0

