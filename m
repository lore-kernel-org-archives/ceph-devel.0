Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839573;
	b=AxS12KquytJqvsVFXHVqIFEmmlOC3f/Q40uSvmQELoB8opYL27DanWrt7L02/kzw3yQA
	 zT0TP6Th1Qh3y3OjjMTtpBKru99LHOf7sYRMFbMTD6xQSDRUg9FXHmwq9Xzut+tbQy5hM
	 C2V4EqLa0mIjJ2g/ILXkU9nRG9ngJCG8k2Vjr7XuEVJVi8NnIAoO6RPTiqDZtCHQAm4tZ
	 cAXVYnstJZB/WjXF6Ly8S6ck8r1043vVhoKyouw3CL7uhqWoqxPdhhqP8KSFOsEkpY0bF
	 plYw0FYbT93FgHE+jJos3qcvQiR9uKfwGWxA6qs2vQtWSga0osgPPcxb7QV4ZnDg5Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
	b=QEOlI9RalUGIPYTtvmm8kGDBzfhh/ZeY0Y8acm+1NKKamyP+KAdChBCCrAFEMhAKhhxp
	 3mwfNvL5uNjfd6kaeCRMwn0iP28ssf6njZd9UR5kUpmFvwGzbEyIyux358gvpmM61KsxY
	 Qau1amoGdHGzp2HW/6YfGpBR0UItug6IDK6rgrgG3B3um6OJx+S8FDrk0VsB/9rfQneNP
	 03bzArIbOJ5lEzv7MfAU1jUDKCjcZt070dLNI+AYRbqzKlN/IcqyxEQsHVQUv4qc0ejmS
	 Sk65KJ0kL5SRXSI/p1Qlzs4f09NqucaDAcsO2vopRF2fVZB2epaCQ8J4RqwFs4DqWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ve1f9GGY;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECAB60A5BCD
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AECAB60A5BCD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ve1f9GGY
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce28383aso468531f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839571; x=1798444371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
        b=Ve1f9GGYjO0nuw39HE5kSzyfLrfVr5LxcY+7lOYdwz5V6kbNdZSVy6HRyXmyTy7EcX
         7aClBgAcmaDOxymPHkzfmqBBMnE4HyEg5J2epK4fUHPrg/fPGhlYrmKytC1KOQPfFeqc
         hl/21gELI5lkOuJ63bYgJo0QdCuV+D5rWKWG+e5z6b8Ie98Pqmwy8RJWSf+wypih2Bp6
         fe2qo9nS7pZ5fDLYivScHH5k44TxTFSC4m7kbMTJvvvskJDU1kaoLjFUFZrifwxcTkhK
         Gp356X6vXoayxpgBEhEOqtswTUSZ9nx4gyrmhGLR8SNdUezGKirBhx5K3KbDZ3j7/wXB
         rnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839571; x=1798444371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
        b=qJOyCaX7dJXr1BoezpLmJebPCkLzF+xKA6oIMoG8gChmcWsxL3hqkSMsy7nbWG1R6d
         SfQ7Z0cPAiFkGQIQ0yEWNDlY0S9yCjxZK17tzZapiyboZ+XpH8BYBj24tz3iPRxNPNFv
         3AAvptvrfJuWs80F3nbX8Md7cKZzTDsvBezZzdBPC6ke/LYLKnfA1LpnG90lJFljFw9G
         cRttvqDOwHeFKmpQeQ5wbMdBgMqFtWN0t13OEVooeLRWhbyXK5/QVMlavjXFQycpOWfa
         rciw9+1RDmc48/tOV0Hih/B4VS0C3zAVFvbyUqXgwP/xjbcFUis8VRgpVkuSy0j2EHQG
         gOFw==
X-Forwarded-Encrypted: i=1; AL+hErHJxepdQ7CeQyDaGW+RCQoKI6dSqGPmbqsDYiDS+EvhYuQWKGY4UWrJ0R1XE5wjdJBMvdOx9km0P0kH@vger.kernel.org
X-Gm-Message-State: AB4q+uF1yy+Lv2enFf4WOnj5p/lpzPWntfA+Hzsn/ukN+eFFgLG019h1
	TRU4MLT9Qb3UR+aWGxjCWOyrF+EuYIUhXcnSzZkAv8sUATUslyv9KvbRdjjdTeVzkwOYwPEbh5e
	OK1H7gEc=
X-Gm-Gg: AZFdTZcm+ffGEbuI1qdSXkizSqmJr9kJoFS4amB70aUN+AZz5E2+opCjmT1QWxlYA1D
	ScXzTQbdokx52/BxP5MiAnTXVqsI+OgI7EdWD7AusUO2se3qroB4P1vG4P1li9nqPRpZPH+Cbdh
	PsiSQHWp3loAQfanWUjE1t+SQW4w5caYaJtvxQxXhjZO5SwPLnTNeENndDfsTYFSYIDsmC7nZa/
	IITkuXeMIVnbEhfoE54z6RDQBYxUZFT7epixOiDwB9n+KjtLUFRrpd4q0BlE256Zzb7k4zafCo3
	BOY49pS5NiJ2a+G1ECr/PQRx/UrCOGMSApBV9dkAtlcvoOoQPHODBSbYp4EjOYpE1vhZTXCO5PP
	mUOFfdEh7a1VvnWbq2Oy5XxJPYTmLMsj3H80tMXctWDSPjYQTy4R3B+qwR2ROJ2xx8pajJS0FBy
	spdJybaG+jlaUEA20qX1E/cb4VeT8iYro+LSVIG/F0vxbpi6VrWxG5nW8/wQ7wAZXcq9Rds8Z5S
	pZRr453Ug597eQLAucijgS9lwVbbLq037DVB4kAYQ9usf7a2Tuvdxk20DSL2He2dSUsQOoK8SV+
	4PFCXdMytzlaNg6kryikaEJ7pXJGzr8coiriH2Ni6QR9gZw09x0d2vwvxvJ7d86Mkmg6xFbXn7c
	MXPFLK8G34gfXsFYMbZlFxnZu4SFUQBSy1HUz6hapin7qP8l4OKk=
X-Received: by 2002:a05:6000:460f:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4eff30f31acmr133727f8f.26.1797839571255;
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 36/64] ceph: mark a session hung only if it is still open
Date: Mon, 21 Dec 2026 08:51:41 +0100
Message-ID: <20261221075220.308494-37-max.kellermann@ionos.com>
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

check_session_state() marks an OPEN session HUNG once its TTL has
expired.  It runs under mdsc->mutex or with no lock at all (metrics
worker), while teardowns such as a forced unmount or a CLOSE from the
MDS change the state under s_mutex only.  If a teardown runs after
check_session_state() has read OPEN, the torn-down session becomes
HUNG: __do_request() sends requests to it again and may move the cap
of a forwarded async create to it.

Change the state with cmpxchg(), only if it is still OPEN.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dedfe575486d..8aeab0d2550b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6492,10 +6492,11 @@ bool check_session_state(struct ceph_mds_session *s)
 
 	switch (s->s_state) {
 	case CEPH_MDS_SESSION_OPEN:
-		if (s->s_ttl && time_after(jiffies, s->s_ttl)) {
-			s->s_state = CEPH_MDS_SESSION_HUNG;
+		/* not after a teardown changed it meanwhile */
+		if (s->s_ttl && time_after(jiffies, s->s_ttl) &&
+		    cmpxchg(&s->s_state, CEPH_MDS_SESSION_OPEN,
+			    CEPH_MDS_SESSION_HUNG) == CEPH_MDS_SESSION_OPEN)
 			pr_info_client(cl, "mds%d hung\n", s->s_mds);
-		}
 		break;
 	case CEPH_MDS_SESSION_CLOSING:
 	case CEPH_MDS_SESSION_NEW:
-- 
2.53.0

