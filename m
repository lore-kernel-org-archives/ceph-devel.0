Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839548;
	b=x9W92u+4aU+/d7QG4wvI6zEQvyBWOm3wwC+c7FXO6ttBNf7ITbJugnactLJ83h0xNmiO
	 z3FgCLZCk4npzqTk3E33gJ+h6PWzgSHB5Q+cy5r36OCYM7qKzLmmprpo51VX9o1SRhmqt
	 30deqfBW/rUAw24CtUssCXQqoX+I882+nk1A/a0vwyD+LOsRgS8sx8YLUS1EiSLWALfuF
	 NozXjm4Pf0pLU2qitEn7882lBWIVZtKRzSCkiVd3vaFFfbUaFxkvDUU3QVwx+FhyZ2ACr
	 nIG5RBAJD3TXCTqZ5ZrgPXkdh+AK3dexTcjUp+7Oobitu6zFPVECau9GegBffx0C2pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
	b=uM6jeHKB6efmEFJ3N1qijJ2+jfYIFECt7INi9m6J/2WynNmFat4Dlpc9wldr68E9kkjP
	 MLzHaK7mICoC/6PkoBtVrMFC7AR4oMeqbKfMKvcTp59GovehpwDByVodWLkMjAs2RNQDK
	 AyZDUVvEJLR5D1cZhgA7/uaISG/g7lqW0YU/0F4VWKkKdlZ9DMkyrGZ35r+3uvEIAcqFh
	 s9300k32Kp9GI48lkBMxxDXPVdl76JDdyFAS2iFArJDWF1GHe3t+REk6GQK1F/t2WppUf
	 Ytzzh8LVV5IzqVF6rqtQODqbCMpxEKPR0C055JUoLZU+R/pUGwOnNxFEiWiRSzTF4SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aYU3TuR7;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3A6606A336
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3A6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aYU3TuR7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1913454f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839546; x=1798444346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=aYU3TuR7+49d1N5L1URSglxSFmozuOOFlsCrAnlvhSYSsbjV/jR8vFHPnwl3fmlUY9
         gF+VeXlr/GU92aidEsFqRqCydM/uUnrD3rqWQt8WzCxKIUuutlPlJyNP3bzA9REfjmRp
         NsoEm5U1tvy2kRYav+Iz1c6HTpzhdmW34n76gjeFf6Qm814P3+3B/nbxgy8dE/Tvdu+k
         QNHKg9ijFFWucfx/UpikRhCRiCuClI24BVFcupTRdyZYLg4VOLPSpPgY71z/pyxS35AW
         2BEeLGPf5jtVM41DjxugFjCiEBln9y8eQfP0rBcy8oCVe2J7c4aBf/bYXfwq21VAaCKf
         044A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839546; x=1798444346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=o93YEVk+xKOcaZbeQ/ckKDJnpMRARwMjLq9Uh5e0PIkETyhiy4mE09eHr6PhQKcZXY
         x4rPoBLiICPnfsCwTIPu45neJadR6/UxZxBtU74QDb494FjsDwwXcU17o7lZFfO5GoGD
         JKWTogKZnbqoSzog0VIRCk7YZ3BJeaip0TWiVKA0YCgRmMrlv8VAqjv9OteiEhXV3s/X
         YJMokIXmFIbk8E891PmCgRQf1MX+LOazea7b6JfGv6bngZcUcQa1vnnZWZjZ8Gzzc46O
         U/2f0OUpEPLnRUtKbxm7yWF4HVjNtZdIMou0onQlYm4oVoU6/4UfTTg8k1KhLhRvSyil
         jISQ==
X-Forwarded-Encrypted: i=1; AL+hErFMDXT5/+OCE3cCzJ4B30EXwfTy3ESzn9vjUYik/aJmqnugcmujtQywNu4qORaoxFIicNeF1vKu1OPI@vger.kernel.org
X-Gm-Message-State: AB4q+uHEqZ+WeaekznrBzBpNtor8i9OwomLiEOsCnMqXhKIY00ZKBr3Q
	x+tR74YczxOIhE2AiCQFa7b+Suea8DTOws7S7aV7t9cLddCakzfkjd65iXMh/XHgKdk=
X-Gm-Gg: AZFdTZderkzNiAV7DBJGsO3C9EI1/DQAtZfZ/hEd+VBLXBCe6ZZIHGdAYHEXW6S1O8V
	tB1tcLHWtuWATeEuZTiwSB88QITV1GvFZ9P0I+xMwVsliz4do2hst37WYV66rAICVuaLxCxM4V5
	s+DPMpVig/vHghojjuS3OY7OY8+WCW3Zf5Gr10/kAW0lPPuqUGgTB86ZAlYl1ZQLk/zEj9p4Anu
	M9PoI6oe+oql8TxPyaEgd9YvtsISYZ84prMZpv42PayvIudP8N90lt2oqL6fbaE0m5+Zw9JyoRg
	rO6Rwe8ZtDGsqdPAcvHOHyJusbpqff23+H/qh7SbTd1AA6oL9DJHAQY7jaGOz8AaTD2H716kLba
	OKhZ7d0o7mQtBmDuC0vDNycAhOeWf9XWGwfM0iMU7ZHqEVnwqgIcYrFNUuYVpL+6VNzxye9ZVhb
	iHC3VNm7PPQkyYpsYXm2YcZds7fYwLtxUEsDUav65DkfIJfLluh+sBNsPQVfHI/IehMqeJ1Dbhg
	HLqTIzrj274ZtQGp8oJpJxGfgV9tKPwtoJW73zC9LPNmwQDQHb6QdyJTsMLRIKDcImyVOWRfoqJ
	Cfq1pIY0SFzDmMxHwDLw4UjkFdzvKQyBFnEAvPP4nE3zSkZozRAzHt1mziRMAPMYojXTCKHxLrN
	TW6htJk0OkNVqKOuxGe609jkGwXtZubF+jMsljMXuMWVhlD2UfA==
X-Received: by 2002:a05:6000:4504:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4eee2670b19mr7184668f8f.15.1797839546580;
        Sun, 20 Dec 2026 23:52:26 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:26 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 01/64] ceph: assert mdsc->mutex in __verify_registered_session()
Date: Mon, 21 Dec 2026 08:51:06 +0100
Message-ID: <20261221075220.308494-2-max.kellermann@ionos.com>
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

