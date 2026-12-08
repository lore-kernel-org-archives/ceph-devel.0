Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728506;
	b=bQJ4J+K3jTYcNhaMfpeErEqJgVTgPmDH/cws2WV83XMalwO+1mY0Vwm/bYW9/BD4s4QD
	 I80s2rklepUPi/1C/fGLkkg00YNZy5HciozHV1G8VZQTdhYtahjYnXaPHB/59135RTQbc
	 JYAv8vzG5lUDR7GerE3F99JgC6Z3V5f+uVFBmL3mJ7tZSTVlMHi7knVR1tP2V6opQStcF
	 IsF0sajIrzGmnUuF3Cz43l/32Steu2R8vSUaBa7WlA4MEvB7SYcW1x/jgL287wYpWep1x
	 5og+qM/+WN12K4y66I/euvsltWWOZ0EKm1L+o+wjZ90e6SXfn9X8ymbdq1hL+9Qw7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uzIae5Vu2ZHoVas9otSxz0+zd/ldYrJ3uzbcjHVKwME=;
	b=URVT8f5jkxw0RpC9FhninVlltrJcqlnwPKryslrXkm1vWyq6rLmZ1QTmg8/hCVdhBXcz
	 0JzAa98hrZIp/9sqX02UjukR7Cw9G+rqGxdmXy5fyH3diFBJNt9EvwEpQZ7OrC0+/pIZJ
	 eTYZDtCjeYzFK4L0Noce9Hz8y1Jpt4W+MtF6FItQCenPFL1QEUWGZhX39c5+db9TS+CZn
	 MohLkJD/2sY7ZONerMlB4rbnmjX5765Qv+y2kmYEc97NHcQIvqVv5ubQxP34vH6z2Ta66
	 3zgF1KG5fBVpFmfUjnbjbSTqFaNoEJWrsDFvy1mP47FAVh63oJ14C9d9kKPi4UcmejQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6zDRltz;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D13A606A333
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 11:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D13A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6zDRltz
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04ad2c46dso3969035ad.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 03:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728505; x=1797333305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzIae5Vu2ZHoVas9otSxz0+zd/ldYrJ3uzbcjHVKwME=;
        b=v6zDRltzSCPrdrgGCgE73kd/JEOg/ST/LifKnnZ2oa8GP57m4d7+nL7TpxV+2DqpFO
         OmFwKvWG9CuCPRqBOjD+6IAlWhfYhTJVlUVK3yCyPm4Kn8r/Mf0z4sHSiikyepK46w0k
         d/QMeEWEV6XOY7G8kBA0/VNjq09rJVw+U1KJIrgL7YizF7XqhrOdBW2DDO/aggmVCb88
         piwR9UCYKjXr7HbJ5WglTGm1B7UBt0ZRuFb3XZ6kVOAAPBSRRkxXhP+xOI8lyJMw+uSn
         7AoP7uhG4reOmYRlv7xMMpYy7tpPFkjGNdY7M3phaUoyS36EiHhR6NBlFgUt45gYo7Ti
         i+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728505; x=1797333305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzIae5Vu2ZHoVas9otSxz0+zd/ldYrJ3uzbcjHVKwME=;
        b=la6gJDul88NB4PYY8tocayOdMlK93ZC3UzuITpBSsy3iHXN+EN9PcTi6l80oc7A3Jl
         zJgVvcxbmER7kvcROsAojGa1nR8Bg4hGXxjrcCav5K4awoYbowNlQbD/oivX0/q8tUbV
         ubHMg5BzCkCi9AFPUuPjvgABpYHm+/UTYT8QVp7EsyXr0OqLQsvUaeqRW7Dp56WGeH0a
         phinEtaTPxQxRXWQsSHCXNtMpxKavf2rrajSVo4v2VFbyOdUalMHkP3DACzTEs+64rHC
         +pqAbNjlhlJVlO6Sx7aIaWzcHe2SJImtA/bQ0mQwdHJuY8Y++08xQojSgRyzHZ4IIOz8
         OiaA==
X-Forwarded-Encrypted: i=1; AL+hErE51DDi0gyg3H/dx9Ujh5vxVk4d434jdD1sa5ZRYCy0cOvZ969P5Hf66rhljR1HtvqF7jRRrMfzTzPP@vger.kernel.org
X-Gm-Message-State: AB4q+uGu9QK1PNR14Qy7nqCjtXkRsTdhJtce+SlprusNgNwghPb9jt/b
	Yk5isNrBaR1DpNn4SBK7zHKx1I6JI3oa0NIC7tXoqr8seoq7OED8I+EZaQV4ckBr
X-Gm-Gg: AZFdTZeTnrpMv69nF790teXVXbzwL/Km+kdrM8EpeQKi3w1WNixVK0PxoxmM/rBEGt7
	oZrzPvHaWN3mBTanuVbVA5FcQoEzsQDGfh2HekCUzrt6xasHnyUpFulz1YYmfcvIpjh4HySgLcd
	IU1FemRHpWkQyUbWQke/8HbPUhrTMCq4cJxGOVxfwU5X08hsN051VqB0gcmIEGX7D2qUXomA96+
	Y/ZN0F+xIKe4XjKrYVRxW4mxRBxkCbWPcbLo2jSscwLcX2JMkMd8EvEOeJIFHfxfqzRJNxDGsNU
	oy9uemX0TGMRcJfKU5+7PAXlDPwyVJD6Sjhdw4qouNNfk6S6aiZAQyVHWVTfFU54C5/MFJZWgsH
	/EuKHpNsiI+zrXcJOPArDd3Il7RqPmFCY7LYPeX6y3KwnscD8GDWV43OCO3awlOLW8mP7moKQwe
	0oYcG+LubJcUmlmYs06StNHQf9naaVEMoQseEtHcVrklyNRGwrhSSGcv8uppe+4MjAyeDjLcVra
	guUnY3KINl+9yE2jA3ZoTseQgXsf7kZlirNGxqdFxXtu3p+/GPxHdFdfRVDtPLqw34ZsDOxHb0M
	unCcM3InWh9YsJ016ShzsJ7XklLDRmjwevPM/fZ+JrDLfQEIC+vUcD57NrZ95rePPEkJTXKSziJ
	O
X-Received: by 2002:a17:90b:4a48:b0:3b4:1352:6ae with SMTP id 98e67ed59e1d1-3b5e06a2473mr12602116a91.30.1796728505395;
        Tue, 08 Dec 2026 03:15:05 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm858174b3a.41.2026.12.08.03.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:05 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Zong Cao <zong.carry@gmail.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH] libceph: check ac->ops before dereferencing in __ceph_auth_get_authorizer()
Date: Tue,  8 Dec 2026 19:15:00 +0800
Message-ID: <20261208111500.1702925-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <CAOJNxR+b8zus1nmoUvB_h6mUwyGcQSa_8ZWmgYf5LGTd3FhDeQ@mail.gmail.com>
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com> <20261206205626.1574955-1-zong.carry@gmail.com> <CAOJNxR+b8zus1nmoUvB_h6mUwyGcQSa_8ZWmgYf5LGTd3FhDeQ@mail.gmail.com>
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

Hi Xiubo,

Thank you for setting up the fake legacy monitor reproducer, catching
both the follow-on unchecked ac->ops dereferences in ceph_build_auth()
and ceph_auth_handle_bad_authorizer() as well as the root-cause
ac->ops->destroy() ticket loss in ceph_handle_auth_reply(), and
runtime-testing the is_supported_protocol() recovery path.

I have sent [PATCH v2] "libceph: validate auth protocol before teardown
and guard ac->ops" addressing all of your points:

  1. Reject unsupported protocols in ceph_handle_auth_reply() via
     is_supported_protocol() before destroying the active ac->ops
     handler, preserving active cephx state and tickets across
     AUTH_REPLY messages with an unsupported protocol, which in your
     test let the mon/MDS/OSD sessions recover.
  2. Guard ac->ops against NULL in ceph_build_auth(),
     __ceph_auth_get_authorizer(), and ceph_auth_handle_bad_authorizer()
     so an -ENOMEM or missing-secret init_protocol() failure after a
     protocol switch cannot NULL-dereference ac->ops.  I kept -EINVAL as
     you noted; with the protocol check preserving the active handler,
     the monitor session recovers cleanly so the backoff loop ends.
  3. Update the changelog to describe the exact ceph_auth_reset() ->
     ceph_handle_auth_reply() -> init_protocol() sequence leaving
     ac->ops NULL while OSD/MDS sessions remain live, and explicitly
     note that v2 is compile-tested only on my side with a Link to your
     review.
  4. Add Fixes: 464691bd52b4 ("libceph: ceph_build_auth() doesn't need
     ceph_auth_build_hello()") alongside the existing Fixes tags, plus
     Suggested-by: Xiubo Li (noting under --- that the ceph_build_auth()
     check overlaps with patch 1/2 of Yiming Zhu's series and
     complements patch 2/2).

v2: https://lore.kernel.org/ceph-devel/20261208111455.1702648-1-zong.carry@gmail.com/

Best regards,
Zong Cao
