Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839571;
	b=g7QdZ+CMEg8c6N08WrjZ7Ewc7jZJNg8lHrg9GlKN1tyM/aGeN5NtFAWvhcFQuBfQtJ0Q
	 VTDKB/q3wak3TEc+tb/lB8eTN3052zNwKc+T5qFX49fJEETiStcH9F/EUn4/zQOFTmM94
	 K9A9ZD48s8YyoTW6OT0+l3wsI8YQhnOoEjgpbLwaDN6jmv72XCxFAsgEj0umQ8/mzXg2R
	 GwjAhXa8FisuVeKNrYFcHaNXOLdh0LsRBvo/CQtEFYtvgrlvI/540FxvlLrIyCcGiiKBI
	 FGVPW1zdpLU8XiC00ksDOjfV4dCMOFuVuyUWlq5Vdu63VJRAcOWcUvf/xvEyLd2r7zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
	b=3kV0P40uHe+x5XPUUHsD3j7Dl4b90IUETURXXszNeCqzQ7hOvt4nGPb/abKqy5VDukDV
	 6bPOMwEPihzlKP0xz5/CktRQEy9bSnPUfzRvae5P3okc8MvqwRuaF5qeciI2DEaeT1G+f
	 YZwlzXUhxKq4rRpiC19BC7K9r1NSEy2AERhw26jWwzpEbRRVcVM9Vx2SnsUGS/KJ4D3aZ
	 SCDPWd/CCEEVt7+o5cZKUxYzIO29vc1FKDRjCOWTX90IHTxSCcbVMu+nF5KT3i8JMsYBo
	 7yfmtxi7m4tVtCWfdevmb4x/d6mh6EaX0mF0u65CRKaDNo62F32l5KvPYWW3YJ9nFeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Y7L6fen1;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AAE606F890
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AAE606F890
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Y7L6fen1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706838f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839570; x=1798444370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
        b=Y7L6fen18/yIiiGHceyGQmNZwY9xMcOMc3Lrmb5MRHW43L5OPVzNg2nCYOf3dTi7gk
         nZ7KC7JJLjnrCSj2/xBzh+s5F9UoeV4P/7CFDrTOlfmY2wV5QvTiCH347oij36PF3gDp
         WT3RkAL7tUJLq+0NHiD2dmkmGsp71euOuW0FduB5IC4yCDQc1lCj35o6Gq1kJvyx1ASh
         IKJY5IrnN4eCRspqjdEbHHDeQ8OeuztM85Bd9TNjMZWjNya3m4IREiyXOj2cKvpT9bLP
         b0tv0FCp0YAaj1sPXbvLS/cni63iFYUeDlNsOZ3XeMs6f4bz/4MWgPUJQi6NXADdhcfW
         OIzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839570; x=1798444370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
        b=Vet8RvZ5ErHWybPlilpybrzzPGVvi1WuO/3zp9G+K08ItXgHiVzAXt7OPffgTmIvC7
         NPrhDg/A6+YAv+C2FlhlrFOxK0V2BFr/MAYNmwyz2Tn1xPmruAXzVxJsK91P5McWEziT
         dJ6l3kHwt+JlsGELbnJDIgdlG3HAl5ULNW5NWxFI6yn5uV7q7lj43knndiOBWf30Dyjk
         WVfCIl7KLKWLmS39YoZd/3LVPc3uaXg9MFpgXSqzSCXwjkSwDd9sjJ+a0hb0JHbqSYRQ
         xpXtr5rHMoGScsZ8+hY1+QeXRXCufh3wjPMpTzAdAthWbChdPOjDYUCzNPuOsl/qsk00
         mprg==
X-Forwarded-Encrypted: i=1; AL+hErFj7m48/b1YY6BM+0pZeGarTHisF9DXM+s4l15ZNLNk5uULhwp+5Kp7JHVqvKia1rx++G9wzmVeRc7i@vger.kernel.org
X-Gm-Message-State: AB4q+uEXeQPslCq4Kqe8VFN6hPBtrQFNz9FZRX6IbOccN/wci5UjFuie
	UO7re/2bGIXSKHeE/2+RcmNC4XnPNhIhVInN4k+Q5VOQViE9+xc1CWRdsRuRefnZCK0=
X-Gm-Gg: AZFdTZe1ccEmq/iDB7Yis43lAc1a2RyQkOK5I4+ivlWgq2F2N2VV0Gf4OrjhBxwdi1+
	WAjiPUpAPSjGKJoy2Nnf5LgWIyCsLlLUditk+msqgkR1fcbz2ou59wNSMZ0e2SdrLi4ph4bRUHv
	6krzjslfguBA5ge1IBckHhFzKhnM6aOkYKh1PRJqMSTB7MdHjjam+koFgRLQ65RJbDL3+Lc/26E
	/rQmcz5D/I3wbvBgVGL3cZp5WmAd97ohQAvJrO+w5xMxxk06Dgz7GD2qvCLqv/o8AAbr9AzTRJg
	/+wFsZ+5f9+jAt0wM1qWxJNQ21epmpAwAqKvQi/bFc7aJfLOic/0c0gL7t3a35/FrOK6oZgKQmn
	2BPq5kfFFNq3oqwvcz6scTBIgnT0S5I/VsgH8XAxfhWkbSL6ejXjHVGlrYRltsPxUWh6cpwP3aq
	chRujHkseF4BLCQiZUXgu6y86w7EDH5Up9PCgXPFGOn4mSB8WpxC3/FAq5XcVdJ47lEn/49lIt1
	KUL6BAhyUGsE79xcCC/oREUiK8QAoHsCpxPUaJXnIVybZQR4LUS78ndgX1JDy4zQTF+3oLyJmnO
	vNqssQFq19QoysZZwbV0n1A2bi+W22UzpxyGieYIhcmZFtIecS5H7tkQ2W8RtxTUw1HP0nKehGL
	WB0Jl1q268A8v9hvTJs3Vgr7RCcgdDmkKU0K+2xys1qoqKPBDkh4=
X-Received: by 2002:a05:6000:22c4:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4eee37bf6c0mr9028457f8f.43.1797839569874;
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 34/64] ceph: mark a session opening only after allocating its OPEN message
Date: Mon, 21 Dec 2026 08:51:39 +0100
Message-ID: <20261221075220.308494-35-max.kellermann@ionos.com>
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

__open_session() sets the session to OPENING before it allocates the
OPEN message.  If the allocation fails, the session stays OPENING
although no OPEN was sent: the next __open_export_target_session() or
__do_request() for it waits for an OPEN reply that never comes instead
of trying again.

Change the state only once the message is allocated, right before it
is sent.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c1faeb532d14..dedfe575486d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1858,14 +1858,14 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	mstate = ceph_mdsmap_get_state(mdsc->mdsmap, mds);
 	doutc(mdsc->fsc->client, "open_session to mds%d (%s)\n", mds,
 	      ceph_mds_state_name(mstate));
-	session->s_state = CEPH_MDS_SESSION_OPENING;
-	session->s_renew_requested = jiffies;
 
 	/* send connect message */
 	msg = create_session_full_msg(mdsc, CEPH_SESSION_REQUEST_OPEN,
 				      session->s_seq);
 	if (IS_ERR(msg))
 		return PTR_ERR(msg);
+	session->s_state = CEPH_MDS_SESSION_OPENING;
+	session->s_renew_requested = jiffies;
 	ceph_con_send(&session->s_con, msg);
 	return 0;
 }
-- 
2.53.0

