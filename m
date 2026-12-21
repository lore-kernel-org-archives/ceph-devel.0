Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839581;
	b=Q7G+nG4h52In7MuRUuOKmE8+bwEBHaOsjiEiTOL6NOrEfqcLQV8Moxe/crzoxK4mwmnj
	 SutUtVS6jjgejufowh+2zygBZFcGFolFWL+1aoM/MdSZZAAbmFz94HHhKpW4y3aZanT/I
	 QL2FmKfJMj1/RnNLh/xxfqkTXy/J1GPsAw81X5geG9axZuX3heBXkB/vXpMMHdY/zpvpl
	 DhqJHkv6nRpo6i8admSRZfWhuSvXd2Cl+2/ZbkR/4uQzx3xvG8jh8ahyA45AhksYAp+xi
	 pZF7nsOkUigvTDZzTid7tGZkYXjANUX7W2Ev2VPVXsHJR09MDq6axO3mkos78TtY/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
	b=f9/e0G8ENTTfZUIxEPsfZYy+uTzMSAz7YXnEmr3jfcodC90BV1TdAw6i90d11o/qpzH1
	 unBbX8KwE5Y890LZpg8G7WZ4jmVttGZmMc1Ocz0Git7lb4+Sdc2NJu7HhW8/nxB6So41D
	 caYDAxJjOPEaLWisPlHOX+N2R4w49aidueXyAZJXtWs0PlC1ldCmblic3AHE/z585w2Mu
	 UJDuzMvYK+q8V0QAHW+seuJyg0tY/SxUJPgltyZ5NAp4JatsyI3FQ4tzwmqe9r0AhsW4T
	 GE67+uIFMYLYeIzJX6sAzHk8SjnLlxU3RsURG7S7OAUSx70h/arngt+C33QSAlVxOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QNsGWelG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199B260A6F69
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199B260A6F69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QNsGWelG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471396f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839580; x=1798444380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
        b=QNsGWelGZ2wSOHDZABNKE9YdzqPFe0eVe/WTI1SNVjjt/xHrKvN3KiO1GWNqreWemq
         Dfqwscnm3SJES+HN0Fkm6Qzo4fLTOYHGypvIj/JLf9irnpWogoHLy7d1mhxcE6KjCDhc
         guOqVvGaaMGxw4pLcqIFF/4MVM/2cQoVBp5/cbzuJwvDz3ZHRtRp/LScqyDPWtIawnPt
         o43C8c02AaJ+flv7KiMusXkFEeM8VDuMLj9kRI0AJgKNY/FyRpNpNW9j50VQIDVvpFTD
         i8dwR8VEKuF6r/mSXxqCChajUbW68B0WmNENZx58p28imP8c/UW80igsW0H0kzovkxYZ
         sN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839580; x=1798444380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
        b=am9wKZjPqiQN2g2NGIU5bvtE1DoAV6+AGU0pvvLa+4VKxQwh8wIrhibwD23gC7NxdN
         HYhK1wmZfYkQLpZ2lAxCS1OPmSFi/rhfSVqNi3dCV8RNXP8uQ5ZPT/mtJ/RQJ/zCCWmI
         iPIPicqdciD8ttlLKjSCAsdjLPPzK3SLvxShRoTdj4jw9xjiwCYd/628ndMpRa2b9nGr
         w8p1OPdk1KGANxhLXake9qZihIVDvRXAgFcU/owEJwZVcQFRYYon18ObZkUTULYF2yZj
         WiH1v/NbAd9x4jFK3R24ahJaauNP6AMZy33lcWUE5RrEuDjMrkKnocqeDzKeLl2AaCti
         ZgYQ==
X-Forwarded-Encrypted: i=1; AL+hErGLncdt0fyR8QO+PYsY2w65ChQTXkWNo844BLi0aA5+Rqy0BCavgqukfHJuDvHwiEvv7UrpppyFUTZD@vger.kernel.org
X-Gm-Message-State: AB4q+uHW2+XdvrEqf7RCtV5wpBENMzobJrcFSU713AY1Y5VzDbxf1O5h
	I2lcu7oJxrCO8A3vCE/+TbO0vkGfLEsH3M18Z37eGd7caWXJdXmab+Eaur5oS2pM0P0=
X-Gm-Gg: AZFdTZehicZ7MdE4fbwNMAy8/0WG8aGaXb4vg1dqpCjLGlp186O6uXHcWTFrerITqgc
	y8xtKCoPxL0DQFV4aFZfEfREn43p2RXyVe+PDa7Mhp/hN33GpdL9ZxdLCjOB+NHGi6YLQzFOcMp
	wTcpMIDEBbhsNKqbT1iUrZ/DLj1pJl5FmkM7d1MaSUegGERXA3ZXyo/kq0Vi3s3wU1qVQJ2XDeP
	sfSv00f0Ou5OTxpD5+HTUOupteyO9YFc4Oq7UQazpVV9V8uZGPrDuII0WAjDEV1dMpZzsGkH+7q
	N75xNz86oGiuPAThXQPyM4YrWXoNNmTj4NUvSOmFkP3e6vO5ySbo3F9jRNG0wt30ISgxCXp89mF
	HNzPRNa6ss7ejn0VdIKJxOwYvgj0B+xTiKpc6VWe8+jPMaC+CvDVlVG4/u9gaECCjA+REYhDuG4
	C5bKXo1PhOxW3QgsdbPtPZMv5kBDCondFb/o382zFKpfv4YcTNp+WZhwrzCWk61CwiMwGdmcxQj
	xyKz8znnNggni+fc/VgGSq/wx+l1tHRoYrTxC4jl3Fb+MmJ2NYQT3eZVZx04t7vWr6uiPG6AfhC
	WjDhwyF0zn//A6htKW3cTnp4fTX8k921+3jC02njvOHS9+oL8fcFSq/NTEca43AtHnUnW2cq5AE
	g5ZENXcMciN+9Tdv4njIr8Xa/8+B8fbB8x8DlCz+gxH6nbs1G8Q==
X-Received: by 2002:a05:6000:22ca:b0:4ed:5611:6f99 with SMTP id ffacd0b85a97d-4eef68e7adamr9143717f8f.19.1797839579710;
        Sun, 20 Dec 2026 23:52:59 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:59 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 48/64] ceph: reject delegated inode ranges that wrap around
Date: Mon, 21 Dec 2026 08:51:53 +0100
Message-ID: <20261221075220.308494-49-max.kellermann@ionos.com>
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

ceph_parse_deleg_inos() rejects a delegated range that starts below
CEPH_INO_SYSTEM_BASE, but not one that wraps past U64_MAX.  A range
starting just below U64_MAX then delegates 0, 1 and the other reserved
inode numbers, and async creates with them fail.

Reject such a range, too.

Fixes: d48464878708 ("ceph: decode interval_sets for delegated inos")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c9ebdeba0595..4ea5982ccb2b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -705,7 +705,7 @@ static int ceph_parse_deleg_inos(void **p, void *end,
 		ceph_decode_64_safe(p, end, len, bad);
 
 		/* Don't accept a delegation of system inodes */
-		if (start < CEPH_INO_SYSTEM_BASE) {
+		if (start < CEPH_INO_SYSTEM_BASE || len > U64_MAX - start) {
 			pr_warn_ratelimited_client(cl,
 				"ignoring reserved inode range delegation (start=0x%llx len=0x%llx)\n",
 				start, len);
-- 
2.53.0

